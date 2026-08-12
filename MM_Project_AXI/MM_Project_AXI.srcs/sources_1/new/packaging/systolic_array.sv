`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Create Date: 27.02.2026 23:09:53
// Design Name: Systolic Array 
// Module Name: systolic_array
// Project Name: MM_Project_AXI
// Target Devices: Zybo (xc7z010) Xilinx motherboard 
// Tool Versions: Vivado 2025.2 and Vitis 2025.2
// Description: This is the systolic array core module.
// A N x N weight staitionry systolic arryy, built from N X N pe_dataflow processing elements (PEs)
// weights are loaded row-by-row from top (b_wire[0][*] and streams down array
// Once a weight has reached its intended row, load_weight_ssr stops that row from continuing onwards
// Activation enter left from a_wire[row][*] and shifts right. 
// Each row is delayed by a few cycles such that the diagonally-aligned matrix elements 
// computes with its correct pair. 
// Dependencies: systolic_array.sv , systolic_axis_wrapper.sv
// 
// Revision:
// Revision 1.0 - File Created
// Additional Comments: Final Version For portfolio submission
// 
//////////////////////////////////////////////////////////////////////////////////

module systolic_array #(
    parameter N = 4, //array dimension
    parameter DATA_WIDTH = 8, //bit width of matrix element 
    parameter ACCUM_WIDTH = 24 //bit widht of partial sums (16 + 8 guards bit edge case)
)(
    input logic clk, //clk
    input logic rst_n, //active-low reset
    input logic load_weight, //loads weight element
    input logic clear_acc, //reset accumulator
    input logic swap_weight, //for double buffers
    
    //AXI4-Stream handshaking protocols
    input logic s_axis_weight_tvalid, //weight beat is detected
    input logic s_axis_weight_tready, //array ready to accept
    input logic s_axis_data_tvalid, //activation beat is detected
    input logic s_axis_data_tready, //array ready to accept 

    input logic [$clog2(N)-1:0] output_sel, //selects which capture row to present on result out
    
    //data ports, self explanatory
    input logic [DATA_WIDTH-1:0] a_in[N], //activation element/row
    input logic [DATA_WIDTH-1:0] b_in[N], //weight element/column
    output logic [ACCUM_WIDTH-1:0] a_out[N], //activation elements have finsihed streaming
    output logic [ACCUM_WIDTH-1:0] result_out[N] //selected capture row results row
);
    //internal wires (
    logic [DATA_WIDTH-1:0] a_wire [N][N+1]; //activation values input wires
    logic [DATA_WIDTH-1:0] b_wire [N+1][N]; //weight values input wires
    logic [ACCUM_WIDTH-1:0] d_wire [N+1][N]; //partial summ 

    genvar rows, cols;
    //handshake logic to simplify calls
    //a beat is when BOTH tvalid and tready agree with each other
    logic weight_beat_accepted;
    logic data_beat_accepted;
    assign weight_beat_accepted = s_axis_weight_tvalid && s_axis_weight_tready;
    assign data_beat_accepted = s_axis_data_tvalid && s_axis_data_tready;

    
    logic [ACCUM_WIDTH-1:0] result_matrix [N][N];
    logic [N-1:0] data_delay; //skewing logic depends on this, this can bne understood as a shift register operation
    logic [$clog2(N+1)-1:0] capture_col_idx; //which row of result_matrix to write into next, needed for skewing logic and accumulator purpose
    

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_delay <= '0;
            capture_col_idx <= '0;
            //clear captured results
            for (int c = 0; c < N; c++)
                for (int k = 0; k < N; k++)
                    result_matrix[c][k] <= '0;
        end else begin
            // Delay line: shift data_beat_accepted by N cycles
            data_delay <= {data_delay[N-2:0], data_beat_accepted};

            // Capture when a beat has propagated through the entire pipeline
            //it should now be avaiable at accumulator
            if (data_delay[N-1]) begin
                for (int k = 0; k < N; k++)
                    result_matrix[capture_col_idx][k] <= d_wire[N][k];
                capture_col_idx <= capture_col_idx + 1'b1;
            end
        end
    end

    // Output mux - output_sel selcted results_matrix rows 
    generate
        for (cols = 0; cols < N; cols++) begin : output_mux
            assign result_out[cols] = result_matrix[output_sel][cols];
        end
    endgenerate

    // load_weight_sr shifts EVERY cycle, not gated by weight_beat_accepted
    logic [N-1:0] load_weight_sr;
        always_ff @(posedge clk or negedge rst_n) begin
            if (!rst_n)
                load_weight_sr <= '0;
            else
                 // Shift EVERY cycle, exactly like b_wire does.
                // The raw load_weight pulse is captured on the same cycle it arrives.
                load_weight_sr <= {load_weight_sr[N-2:0], load_weight};
//                load_weight_sr <= {load_weight_sr[N-2:0], load_weight && weight_beat_accepted}; //not needed
        end
    //activation skewing logic chain and inputs 
    generate
        for (rows = 0; rows < N; rows++) begin : skew_activation
            //skewing logic, activarion row "r" needs to be delayed by "r"
            if (rows == 0) begin : no_delay_needed
                //row r = 0, @ the edges
                assign a_wire[0][0] = a_in[0];
            end else begin : delay_chain_gen
                //rows needed to be dealyed by chain of rows ie element N + r must be reached 
                logic [DATA_WIDTH-1:0] delay_chain [rows];
                
                //only advance when a beat has occcured, otherwise, chain will shift on NO DATA INPUT
                always_ff @(posedge clk or negedge rst_n) begin
                    if (!rst_n) begin
                        for (int k = 0; k < rows; k++)
                            delay_chain[k] <= '0;
                    end else if (data_beat_accepted) begin
                        //skew chain meets new activation
                        delay_chain[0] <= a_in[rows];
                        for (int k = 1; k < rows; k++)
                            delay_chain[k] <= delay_chain[k-1];
                    end
                end
                //last delay row is fed
                assign a_wire[rows][0] = delay_chain[rows-1];
            end
        end
 
        for (cols = 0; cols < N; cols++) begin : weights
            assign b_wire[0][cols] = b_in[cols]; //first row of weight matrix fed 
            assign d_wire[0][cols] = '0; //need to intilise accumulator apparently
        end
    endgenerate
    //processing element instantiation
    generate
        for (rows = 0; rows < N; rows++) begin : row_gen
            for (cols = 0; cols < N; cols++) begin : col_gen
                pe_dataflow #(
                    .DATA_WIDTH (DATA_WIDTH),
                    .ACCUM_WIDTH(ACCUM_WIDTH)
                ) pe_inst (
                    .clk (clk),
                    .rst_n (rst_n),
                    .load_weight (load_weight_sr[rows]),  // ← FIXED: no double-gating
                    .swap_weight (swap_weight),
                    .clear_acc (clear_acc),
                    .matrix_A_in (a_wire[rows][cols]),
                    .matrix_A_out (a_wire[rows][cols+1]),
                    .matrix_B_in (b_wire[rows][cols]),
                    .matrix_B_out (b_wire[rows+1][cols]),
                    .carry_in (d_wire[rows][cols]),
                    .sum_out (d_wire[rows+1][cols])
                );
            end
        end
    endgenerate
    //this is actually not needed, but still included to flush out the horizontal data streaming on 
    generate
        for (rows = 0; rows < N; rows++) begin : output_matrix
            assign a_out[rows] = a_wire[rows][N];
        end
    endgenerate
endmodule