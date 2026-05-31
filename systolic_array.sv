`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.05.2026 23:45:15
// Design Name: 
// Module Name: systolic_array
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
module systolic_array #(
    parameter N = 4,
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 24
    )(
    input logic clk,
    input logic rst_n,
    input logic load_weight,
    input logic accumulator,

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
    logic [ACCUM_WIDTH -1:0] c_wire [N][N+1]; //output matrix wire for verification purposes
    logic [ACCUM_WIDTH -1:0] d_wire [N+1][N]; //partial sum being passed down.

    genvar rows, cols;
    generate
        //which variables are affected vertically? -> input matrix due to partial sums passed down, 
        for(rows = 0; rows < N; rows++) begin: input_matrix
            assign a_wire[rows][0] = a_in[rows]; //link the left edge of systolic array with input matrix
            assign d_wire[rows][0] = '0; //initialise accumulator
        end
        //which variables are affected horizontally? -> weight matrix and output matrix , 
        for(cols = 0; cols < N; cols++) begin: weights
            assign b_wire[0][cols] = b_in[cols]; //link upper edge of systolic array with weight mstrix
        end
        for(rows = 0; rows < N; rows++) begin: output_matrix
            assign result_out[rows] = d_wire[rows][N]; //link right edge of systolic array
        end

    endgenerate 

    //
endmodule
