`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Create Date: 27.02.2026 23:09:53
// Design Name: Systolic Array 
// Module Name: pe_dataflow
// Project Name: 
// Target Devices: Zybo (xc7z010) Xilinx motherboard 
// Tool Versions: Vivado 2025.2 and Vitis 2025.2
// Description: Processing Element(PE) implementation of a weight stationary systolic array.
// Each PE computes one multiplicatio-accumulation and streams the partial sums across the other PE
// On every clock edge, an activation value (matrix_A_in) flows in from the
// left edge (left neighbour) and a partial sum (carry_in) flows in from the
// upper edge (upper neighbour) of the instantiated PE grid. .
// Dependencies: systolic_array.sv , systolic_axis_wrapper.sv
// 
// Revision:
// Revision 1.0 - File Created
// Additional Comments: Final Version For portfolio submission
// 
//////////////////////////////////////////////////////////////////////////////////
module pe_dataflow #(
    parameter DATA_WIDTH = 8, //bit width of a single matrix element
    parameter ACCUM_WIDTH = 24 // bit width of runing partial sums with (16 bits + 8 guard flow bits for edge cases)
)(
    input  logic clk, //clk
    input  logic rst_n, //active-low reset
    input  logic load_weight, // pulses high when a real weight beat is accepted for this row
    input  logic swap_weight, // pulses high once, wrapper-driven, to commit shadow -> active
    input  logic clear_acc, //pulses high to clear the local accumulator 
    input  logic [DATA_WIDTH-1:0] matrix_B_in, //weight element in
    input  logic [DATA_WIDTH-1:0] matrix_A_in, //activation element in
    input  logic [ACCUM_WIDTH-1:0] carry_in, //partial sum in
    output logic [DATA_WIDTH-1:0] matrix_B_out, //weight element streamed onwards (down)
    output logic [DATA_WIDTH-1:0] matrix_A_out, //activation element streamed onwards (right)
    output logic [ACCUM_WIDTH-1:0] sum_out // partial sums flowing down
);
    /* Double-buffered weight: a new weight can be loaded into
     * shadow_data while active_data (the weight actually used in the
     * MAC this cycle) stays stable for the current compute pass. Only
     * on swap_weight does shadow_data become the active weight -- this
     * avoids corrupting an in-flight computation if a new weight
     * starts arriving before the previous compute pass has fully
     * drained through the array. */
    logic [DATA_WIDTH-1:0] active_data; //current weight value
    logic [DATA_WIDTH-1:0] shadow_data; //newly-loaded weight staged until called
    logic [DATA_WIDTH*2-1:0] product; //multiplication
    logic [ACCUM_WIDTH-1:0] mac_result; //mac output
    
    //ACCUM_WIDTH'() added here during debugging to figure out why resultant matrix in Vitis was incorrect
    assign product = matrix_A_in * active_data; //mac product component
    assign mac_result = ACCUM_WIDTH'(product) + carry_in; //mac output
    
    //sequential logic
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin //clear all
            active_data <= '0;
            shadow_data <= '0;
            matrix_A_out <= '0;
            matrix_B_out <= '0;
            sum_out <= '0;
        end else begin
            // Load into the shadow register
            if (load_weight) begin
                shadow_data <= matrix_B_in;
            end
            //Commit shadow register data into acitve
            if (swap_weight) begin
                active_data <= shadow_data;
            end
            //to revert to a simple PE logic without double buffers, uncomment this and comment out shadow register logic
//            if (load_weight) begin
//                active_data <= matrix_B_in;
//            end
            //PE grid streaming matrix elements
            matrix_A_out <= matrix_A_in;
            matrix_B_out <= matrix_B_in;
            //accumulator 
            if (clear_acc)
                sum_out <= '0;
            else
                sum_out <= mac_result; //pass mac output as new partial sum
        end
    end
endmodule