`timescale 1ns / 1ps

module systolic_array #(
    parameter N = 4,
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 24
    )(
    input logic clk,
    input logic rst_n,
    input logic load_weight,
    input logic clear_acc,
    
    // pulsed by FSM for 1 cycle, 1 cycle after the last column of A is fed in
    input logic result_valid_in,
    // high once all N rows have captured their results
    output logic results_ready,
    //

    //matrix_a feed in
    input logic [DATA_WIDTH-1:0] a_in[N],
    //matrix_b or weights feed in
    input logic [DATA_WIDTH-1:0] b_in[N],
    //matrix_a or verification feed out
    output logic [ACCUM_WIDTH-1:0] a_out[N],
    //matrix_b or results feed out
    output logic [ACCUM_WIDTH-1:0] result_out[N]
    //
);
    //declare wire logic
    logic [DATA_WIDTH-1:0] a_wire [N][N+1]; //input matrix wire
    logic [DATA_WIDTH-1:0] b_wire [N+1][N]; //input weights wire
//    logic [ACCUM_WIDTH -1:0] c_wire [N][N+1]; //output matrix wire for verification purposes
    logic [ACCUM_WIDTH -1:0] d_wire [N+1][N]; //partial sum being passed down.
    
    // staggers load_weight one cycle per row
    logic [N-1:0] load_weight_sr;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            load_weight_sr <= '0;
        else
            load_weight_sr <= {load_weight_sr[N-2:0], load_weight};
    end
    
    // staggers result_valid one cycle per row -> diagonal capture wavefront
    logic [N-1:0] done_sr;

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            done_sr <= '0;
        else
            done_sr <= {done_sr[N-2:0], result_valid_in};
    end

    genvar rows, cols;

    generate
        for (rows = 0; rows < N; rows++) begin : input_matrix
            assign a_wire[rows][0] = a_in[rows];
            assign d_wire[rows][0] = '0;
//            assign c_wire[rows][0] = '0;
        end

        for (cols = 0; cols < N; cols++) begin : weights
            assign b_wire[0][cols] = b_in[cols];
            assign d_wire[0][cols] = '0;
        end
        
    endgenerate
    
    generate
        for (rows = 0; rows < N; rows++) begin : row_gen
            for (cols = 0; cols < N; cols++) begin : col_gen
                pe_dataflow #(
                    .DATA_WIDTH (DATA_WIDTH),
                    .ACCUM_WIDTH(ACCUM_WIDTH)
                ) pe_inst (
                    .clk         (clk),
                    .rst_n       (rst_n),
//                    .load_weight (load_weight),
                    .load_weight (load_weight_sr[rows]),  // staggered per row
                    .clear_acc   (clear_acc),
                    .matrix_A_in (a_wire[rows][cols]),
                    .matrix_A_out(a_wire[rows][cols+1]),
                    .matrix_B_in (b_wire[rows][cols]),
                    .matrix_B_out(b_wire[rows+1][cols]),
                    .carry_in    (d_wire[rows][cols]),
                    .sum_out     (d_wire[rows+1][cols])
                );
            end
        end
    endgenerate
    
    generate
        for (rows = 0; rows < N; rows++) begin : output_matrix
            assign a_out[rows] = a_wire[rows][N];
        end
        for (cols = 0; cols < N; cols++) begin : result_output
            assign result_out[cols] = d_wire[N][cols];
        end

    endgenerate

endmodule




    
