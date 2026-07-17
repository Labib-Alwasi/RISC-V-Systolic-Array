`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.02.2026 23:09:53
// Design Name: 
// Module Name: pe_dataflow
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


module pe_dataflow #(
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 24
)(
    input  logic clk,
    input  logic rst_n,
    input  logic load_weight,
    input  logic clear_acc,
    
    // Data Inputs
    input  logic [DATA_WIDTH-1:0]  matrix_B_in,
    input  logic [DATA_WIDTH-1:0]  matrix_A_in,
    input  logic [ACCUM_WIDTH-1:0] carry_in,
    
    // Registered Outputs
    output logic [DATA_WIDTH-1:0]  matrix_B_out,
    output logic [DATA_WIDTH-1:0]  matrix_A_out,
    output logic [ACCUM_WIDTH-1:0] sum_out
);

    // This is the "Stationary" part: the internal memory for Matrix B
    logic [DATA_WIDTH-1:0] local_data;
    
    // We need to calculate the math result to pass it to the next PE
    logic [ACCUM_WIDTH-1:0] mac_value_accum;
    
//    mac mac_inst(
//        .matrix_A(matrix_A_in),
//        .matrix_B(local_data), // Uses the saved weight
//        .carry_in(carry_in),
//        .sum_out(mac_value_accum) 
//    );
    // Standard MAC: (A * W) + Psum_In
    // Intermediate wire for the product
    logic [DATA_WIDTH*2-1:0] product;
    logic [ACCUM_WIDTH-1:0] mac_result;
    
    assign product = matrix_A_in * local_data;
    assign mac_result = ACCUM_WIDTH'(product) + carry_in;
    
//    assign sum_out = product + carry_in;
    //flip flop always block
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            local_data <= '0;
            matrix_A_out    <= '0;
            matrix_B_out <= '0;
            sum_out   <= '0;
        end else begin
            // if load_weight = 1, upload stationary weight, and pass down matrix_B
            if (load_weight) begin
                local_data <= matrix_B_in;
            end

            
            // Step the data forward by one PE
            matrix_A_out <= matrix_A_in;
            matrix_B_out <= matrix_B_in;
//          sum_out      <= mac_value_accum;
            
            if (clear_acc || load_weight)
                sum_out <= '0;
            else
                sum_out <= mac_result;
        end
    end
endmodule
