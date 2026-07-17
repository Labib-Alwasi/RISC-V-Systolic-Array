`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2026 00:27:37
// Design Name: 
// Module Name: systolic_axis_wrapper
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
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
    input  logic [N*DATA_WIDTH-1:0]  s_axis_weight_tdata,  
    input  logic                     s_axis_weight_tvalid, //driven by external mod.
    output logic                     s_axis_weight_tready, //driven by FSM
    input  logic                     s_axis_weight_tlast,
    //carries activation matric into accelerator
    //active : S_COMPUTE states
    input  logic [N*DATA_WIDTH-1:0]  s_axis_data_tdata,
    input  logic                     s_axis_data_tvalid, //driven by external mod.
    output logic                     s_axis_data_tready, //driven by FSM
    input  logic                     s_axis_data_tlast,
    //carries results matrix out of accelerator
    //active : S_DRAIN_STREAM
    output logic [N*ACCUM_WIDTH-1:0] m_axis_result_tdata,
    output logic                     m_axis_result_tvalid, //driven by FSM
    input  logic                     m_axis_result_tready, //driven by external mod.
    output logic                     m_axis_result_tlast
);
    //FSM states
    typedef enum logic [2:0] {
        S_IDLE, //waiting for payload
        S_LOAD_FIRST, //first row of weights arrived
        S_LOAD_PULSE, //first row weights latched
        S_LOAD_REST, //other rows processed
        S_COMPUTE, //activation columns arrive on data_tdata
        S_DRAIN_PULSE, //results need to be latched
        S_DRAIN_WAIT, //allow full propogation of data 
        S_DRAIN_STREAM //results ready 
    } state_t;

    state_t state; //state register of FSM
    
    //counters
    //min bits needed to count up to N
    logic [$clog2(N+1)-1:0] row_cnt, col_cnt, out_cnt;
    
    
    //start calling the systolic array module
    //internal control signals to core
    logic load_weight, clear_acc, result_valid_in, results_ready;
    //4 seperate N wires
    logic [DATA_WIDTH-1:0]  a_in [N];
    logic [DATA_WIDTH-1:0]  b_in [N];
    logic [ACCUM_WIDTH-1:0] a_out [N];
    logic [ACCUM_WIDTH-1:0] result_out [N];

    genvar gi;
    generate
        for (gi = 0; gi < N; gi++) begin : unpack_b
            assign b_in[gi] = s_axis_weight_tdata[(gi+1)*DATA_WIDTH-1 -: DATA_WIDTH];
        end
        for (gi = 0; gi < N; gi++) begin : unpack_a
            assign a_in[gi] = s_axis_data_tdata[(gi+1)*DATA_WIDTH-1 -: DATA_WIDTH];
        end
        for (gi = 0; gi < N; gi++) begin : pack_result
            assign m_axis_result_tdata[(gi+1)*ACCUM_WIDTH-1 -: ACCUM_WIDTH] = result_out[gi];
        end
    endgenerate

    systolic_array #(.N(N), .DATA_WIDTH(DATA_WIDTH), .ACCUM_WIDTH(ACCUM_WIDTH)) core (
        .clk(aclk), .rst_n(aresetn),
        .load_weight(load_weight), .clear_acc(clear_acc),
        .result_valid_in(result_valid_in), .results_ready(results_ready),
        .a_in(a_in), .b_in(b_in), .a_out(a_out), .result_out(result_out)
    );

    assign s_axis_weight_tready = (state == S_LOAD_PULSE) || (state == S_LOAD_REST);
    assign s_axis_data_tready   = (state == S_COMPUTE);
    assign m_axis_result_tvalid = (state == S_DRAIN_STREAM);
    assign m_axis_result_tlast  = (state == S_DRAIN_STREAM) && (out_cnt == N-1);

    always_ff @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            state <= S_IDLE;
            row_cnt <= '0; col_cnt <= '0; out_cnt <= '0;
            load_weight <= 0; clear_acc <= 0; result_valid_in <= 0;
        end else begin
            load_weight <= 0;
            result_valid_in <= 0;
            clear_acc <= 0;

            case (state)
                S_IDLE: begin
                    if (s_axis_weight_tvalid)
                        state <= S_LOAD_FIRST;
                end

                S_LOAD_FIRST: begin
                    load_weight <= 1;
                    state <= S_LOAD_PULSE;
                end

                S_LOAD_PULSE: begin
                    row_cnt <= 1;
                    state <= S_LOAD_REST;
                end

                S_LOAD_REST: begin
                    if (s_axis_weight_tvalid) begin
                        if (row_cnt == N-1) begin
                            clear_acc <= 1;
                            state <= S_COMPUTE;
                        end else begin
                            row_cnt <= row_cnt + 1;
                        end
                    end
                end

                S_COMPUTE: begin
                    if (s_axis_data_tvalid) begin
                        if (col_cnt == N-1) begin
                            col_cnt <= '0;
                            state <= S_DRAIN_PULSE;
                        end else begin
                            col_cnt <= col_cnt + 1;
                        end
                    end
                end

                S_DRAIN_PULSE: begin
                    result_valid_in <= 1;
                    state <= S_DRAIN_WAIT;
                end

                S_DRAIN_WAIT: begin
                    if (results_ready)
                        state <= S_DRAIN_STREAM;
                end

                S_DRAIN_STREAM: begin
                    if (m_axis_result_tready) begin
                        if (out_cnt == N-1) begin
                            out_cnt <= '0;
                            row_cnt <= '0;
                            state <= S_IDLE;
                        end else begin
                            out_cnt <= out_cnt + 1;
                        end
                    end
                end

                default: state <= S_IDLE;
            endcase
        end
    end

endmodule