`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: systolic_axis_wrapper
//
// UPDATED to match the redesigned systolic_array, which now captures a
// SEPARATE result row per activation column automatically (N cycles
// after that column is accepted), instead of one shared result vector
// captured once. Changes here:
//   1. core no longer has result_valid_in/results_ready -- those drove
//      the old single-shot capture, which is gone. Instead, core has a
//      new output_sel input selecting which captured row to present.
//   2. S_DRAIN_PULSE/S_DRAIN_WAIT are replaced with a simple N-cycle
//      wait (S_DRAIN_LATENCY) after the LAST activation column is
//      accepted -- this is exactly the pipeline depth, guaranteeing
//      that column's result has actually landed in result_matrix
//      before draining begins. Draining without this wait would read
//      out a not-yet-captured (stale/zero) last row.
//   3. S_DRAIN_STREAM now drives output_sel = out_cnt, so each beat
//      streams a genuinely different captured row instead of the same
//      static result_out[] every time.
//////////////////////////////////////////////////////////////////////////////////
//////////////////////////////////////////////////////////////////////////////////
// Create Date: 03.07.2026 00:27:37
// Design Name: Systolic Array 
// Module Name: systolic_axis_wrapper
// Project Name: MM_Project_AXI
// Target Devices: Zybo (xc7z010) Xilinx motherboard 
// Tool Versions: Vivado 2025.2 and Vitis 2025.2
// Description:  
// Dependencies: systolic_array.sv , systolic_axis_wrapper.sv
// Revision:
// Revision 1.0 - File Created
// Additional Comments: Final Version For portfolio submission
// 
//////////////////////////////////////////////////////////////////////////////////


module systolic_axis_wrapper #(
    parameter N = 4,
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 24
)(
    //AXI Core global ports
    input  logic aclk, //main clk
    input  logic aresetn, //active-low reset
    
    //AXI Stream handshake rules
    //tdata: payload through data bus -> N * DATA_WIDTH 
    //tvalid: handshake checker
    //tready: handshake accepted
    //tlast: last packet sent
    //transfer only occues when tvalid and tready is high on same rising edge
    
    
    
    //carries weights matrix into accelerator
    //active : S_LOAD states
    input  logic [N*DATA_WIDTH-1:0] s_axis_weight_tdata,
    input  logic s_axis_weight_tvalid, //driven by external mod.
    output logic s_axis_weight_tready, //driven by FSM
    input  logic s_axis_weight_tlast,

    input  logic [N*DATA_WIDTH-1:0] s_axis_data_tdata,
    input  logic s_axis_data_tvalid, //driven by external mod.
    output logic s_axis_data_tready, //driven by FSM
    input  logic s_axis_data_tlast,

    output logic [N*ACCUM_WIDTH-1:0] m_axis_result_tdata,
    output logic m_axis_result_tvalid, //driven by FSM
    input  logic m_axis_result_tready, //driven by external mod.
    output logic m_axis_result_tlast
);
    typedef enum logic [3:0] {
        S_IDLE, //waiting for payload
        S_LOAD_FIRST, //first row of weights arrived
        S_LOAD_PULSE, //first row weights latched
        S_LOAD_REST, //other rows processed
        S_COMPUTE, //activation columns arrive on data_tdata
        S_DRAIN_LATENCY,   // replaces S_DRAIN_PULSE/S_DRAIN_WAIT -> results are latched and propogated
        S_DRAIN_STREAM //results ready
    } state_t;

    state_t state;  //state register of FSM
    
    //counters
    //min bits needed to count up to N
    logic [$clog2(N+1)-1:0] row_cnt, col_cnt, out_cnt;
    logic [$clog2(N+1)-1:0] latency_cnt;   //pipeline drain wait
    //control pulses for systolic array core -> held weight, clear accumulator, commit from shdow to active register
    logic load_weight, clear_acc, swap_weight;
    
    //4 seperate N wires unpacked 
    logic [DATA_WIDTH-1:0]  a_in [N];
    logic [DATA_WIDTH-1:0]  b_in [N];
    logic [ACCUM_WIDTH-1:0] a_out [N];
    logic [ACCUM_WIDTH-1:0] result_out [N];

    genvar gi;
    generate
    //unpack incoming weight beat into b_in[]
        for (gi = 0; gi < N; gi++) begin : unpack_b
            assign b_in[gi] = s_axis_weight_tdata[(gi+1)*DATA_WIDTH-1 -: DATA_WIDTH];
        end
        //unpack incoming beat into a_in
        for (gi = 0; gi < N; gi++) begin : unpack_a
            assign a_in[gi] = s_axis_data_tdata[(gi+1)*DATA_WIDTH-1 -: DATA_WIDTH];
        end
        //pack the core's result row out to the data bus for the rest of the hardware design
        for (gi = 0; gi < N; gi++) begin : pack_result
            assign m_axis_result_tdata[(gi+1)*ACCUM_WIDTH-1 -: ACCUM_WIDTH] = result_out[gi];
        end
    endgenerate

    //output_sel: which captured column's row to present at S_DRAIN_STREAM,
    //systolic array instantiation
    systolic_array #(.N(N), .DATA_WIDTH(DATA_WIDTH), .ACCUM_WIDTH(ACCUM_WIDTH)) core (
        .clk(aclk), .rst_n(aresetn),
        .load_weight(load_weight), .clear_acc(clear_acc), .swap_weight(swap_weight),
        .s_axis_weight_tvalid(s_axis_weight_tvalid),
        .s_axis_weight_tready(s_axis_weight_tready),
        .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_data_tready(s_axis_data_tready),
        .output_sel(out_cnt[$clog2(N)-1:0]),
        .a_in(a_in), .b_in(b_in), .a_out(a_out), .result_out(result_out)
    );
    //axi handshaking ouputs
    assign s_axis_weight_tready = (state == S_LOAD_PULSE) || (state == S_LOAD_REST); //accepts beats while loading weights 
    assign s_axis_data_tready = (state == S_COMPUTE); //accept beats while in compute state
    assign m_axis_result_tvalid = (state == S_DRAIN_STREAM); ////accept valid results when in streaming state
    assign m_axis_result_tlast = (state == S_DRAIN_STREAM) && (out_cnt == N-1); ////final beat signals all data streamed

//Finite State Machine logic
always_ff @(posedge aclk or negedge aresetn) begin
    if (!aresetn) begin
        state <= S_IDLE;
        row_cnt <= '0;
        col_cnt <= '0; 
        out_cnt <= '0; 
        latency_cnt <= '0;
        load_weight <= 0; 
        clear_acc <= 0; 
        swap_weight <= 0;
    end else begin
        load_weight <= 0;
        clear_acc <= 0;
        swap_weight <= 0;
        //fsm
        case (state)
            S_IDLE: begin
                //wait for first weight beat
                if (s_axis_weight_tvalid)
                    state <= S_LOAD_FIRST;
            end

            S_LOAD_FIRST: begin
                //pulse load_weight for row 0
                //move to load_pulse state
                load_weight <= 1;
                state <= S_LOAD_PULSE;
            end

            S_LOAD_PULSE: begin
                //row zero is not needed anymore
                row_cnt <= 1;
                state <= S_LOAD_REST;
            end

            S_LOAD_REST: begin
                //accept and load weights
                if (s_axis_weight_tvalid) begin
                    load_weight <= 1;  //pulse for EVERY row
                    if (row_cnt == N-1) begin
                        //LAST WEIGHT ROW INPUTTED
                        clear_acc   <= 1;
                        swap_weight <= 1;
                        state <= S_COMPUTE;
                    end else begin
                        //keep going deeper N rows
                        row_cnt <= row_cnt + 1;
                    end
                end
            end

            S_COMPUTE: begin
                //stream in activation columns now
                if (s_axis_data_tvalid) begin
                    if (col_cnt == N-1) begin
                        //LAST ACT. COLUMN INPUTTED
                        //wait for pipeline latency to process
                        col_cnt <= '0;
                        latency_cnt <= '0;
                        state <= S_DRAIN_LATENCY;
                    end else begin
                        //keep going deeper N columns
                        col_cnt <= col_cnt + 1;
                    end
                end
            end

            S_DRAIN_LATENCY: begin
                //wait N cycles for core to compute matrix multiplication
                //then stream
                if (latency_cnt == N-1) begin
                    state <= S_DRAIN_STREAM;
                end else begin
                    latency_cnt <= latency_cnt + 1;
                end
            end

            S_DRAIN_STREAM: begin
                //stream out N captured results rows when AXI signals its ready
                if (m_axis_result_tready) begin
                    if (out_cnt == N-1) begin
                        //all data streamed out, return to idle state
                        out_cnt <= '0;
                        row_cnt <= '0;
                        state <= S_IDLE;
                    end else begin
                        out_cnt <= out_cnt + 1;
                    end
                end
            end
            //default state
            default: state <= S_IDLE;
        endcase
    end
end

endmodule