`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 31.05.2026 23:15:27
// Design Name: 
// Module Name: tb_sys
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


`timescale 1ns / 1ps
module tb_sys;

    // Parameters
    parameter N           = 4;
    parameter DATA_WIDTH  = 8;
    parameter ACCUM_WIDTH = 24;

    // DUT signals
    logic clk;
    logic rst_n;
    logic load_weight;
    logic clear_acc;

    logic [DATA_WIDTH-1:0]  a_in [N];
    logic [DATA_WIDTH-1:0]  b_in [N];

    logic [ACCUM_WIDTH-1:0] c_out      [N];
    logic [ACCUM_WIDTH-1:0] result_out [N];

    // DUT instantiation
    systolic_array #(
        .N          (N),
        .DATA_WIDTH (DATA_WIDTH),
        .ACCUM_WIDTH(ACCUM_WIDTH)
    ) dut (
        .clk        (clk),
        .rst_n      (rst_n),
        .load_weight(load_weight),
        .clear_acc  (clear_acc),
        .a_in       (a_in),
        .b_in       (b_in),
        .a_out      (c_out),
        .result_out (result_out)
    );

    // Clock: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    // Expected result - computed manually / via python for verification
    // A = identity matrix, B = simple known matrix
    // A:               B:
    // 1 0 0 0          1 2 3 4
    // 0 1 0 0          5 6 7 8
    // 0 0 1 0          9 10 11 12
    // 0 0 0 1          13 14 15 16
    // Expected result_out (A x B) = B (since A is identity)
    // result_out[col 0] = [1, 5, 9,  13]
    // result_out[col 1] = [2, 6, 10, 14]
    // result_out[col 2] = [3, 7, 11, 15]
    // result_out[col 3] = [4, 8, 12, 16]

    // Weight matrix B columns - fed top to bottom each load cycle
    // B col 0: 1,5,9,13  col1: 2,6,10,14  col2: 3,7,11,15  col3: 4,8,12,16
    logic [DATA_WIDTH-1:0] B [N][N];
    logic [DATA_WIDTH-1:0] A [N][N];

    integer i, j, cycle;

    task apply_reset;
        rst_n      <= 0;
        load_weight<= 0;
        clear_acc  <= 0;
        for (i = 0; i < N; i++) begin
            a_in[i] <= '0;
            b_in[i] <= '0;
        end
        @(posedge clk); #1;
        @(posedge clk); #1;
        rst_n <= 1;
        @(posedge clk); #1;
    endtask

//    task load_weights;
//        // load_weight high for N cycles
//        // each cycle feeds one row of B into b_in columns
//        load_weight <= 1;
//        for (i = 0; i < N; i++) begin
//            for (j = 0; j < N; j++)
//                b_in[j] <= B[i][j];  // feed row i of B into columns
//            @(posedge clk); #1;
//        end
//        load_weight <= 0;
//        // one idle cycle for local_data to settle
//        @(posedge clk); #1;
//    endtask

//    task compute;
//        // stream A rows in for N cycles
//        for (i = 0; i < N; i++) begin
//            for (j = 0; j < N; j++)
//                a_in[j] <= A[i][j];  // feed row i of A into rows
//            @(posedge clk); #1;
//        end
//        // flush remaining pipeline - wait N more cycles for results to drain
//        for (i = 0; i < N; i++) begin
//            for (j = 0; j < N; j++)
//                a_in[j] <= '0;
//            @(posedge clk); #1;
//        end
//    endtask
//task load_weights;
//    load_weight <= 1;
//    for (i = 0; i < N; i++) begin
//        // feed row i of B - b_in[col] gets B[row][col]
//        for (j = 0; j < N; j++)
//            b_in[j] <= B[i][j];
//        @(posedge clk); #1;
//    end
//    load_weight <= 0;
//     // wait for shift register to finish propagating to last row
//    repeat(N) @(posedge clk); #1;
//endtask
task load_weights;
    // setup cycle: B row 0 on b_in, load_weight still 0
    for (j = 0; j < N; j++)
        b_in[j] <= B[0][j];
    @(posedge clk); #1;

    // pulse load_weight for cycle 0
    load_weight <= 1;
    @(posedge clk); #1;
    load_weight <= 0;

    // feed remaining N-1 rows of B
    for (i = 1; i < N; i++) begin
        for (j = 0; j < N; j++)
            b_in[j] <= B[i][j];
        @(posedge clk); #1;
    end

    @(posedge clk); #1;
endtask
//task compute;
//    for (i = 0; i < N; i++) begin
//        // feed row i of A - a_in[row] gets A[row][i] 
//        // all rows simultaneously, one column of A per cycle
//        for (j = 0; j < N; j++)
//            a_in[j] <= A[j][i];
//        @(posedge clk); #1;
//    end
//    for (i = 0; i < N; i++) begin
//        for (j = 0; j < N; j++)
//            a_in[j] <= '0;
//        @(posedge clk); #1;
//    end
//endtask

//task compute;
//    for (i = 0; i < N; i++) begin
//        for (j = 0; j < N; j++)
//            a_in[j] <= A[i][j];
//        @(posedge clk); #1;
//    end
//    // flush: wait 2*N cycles for results to drain down all rows
//    for (i = 0; i < 2*N; i++) begin
//        for (j = 0; j < N; j++)
//            a_in[j] <= '0;
//        @(posedge clk); #1;
//    end
//endtask
task compute;
    // feed one column of A per cycle to all rows simultaneously
    for (i = 0; i < N; i++) begin
        for (j = 0; j < N; j++)
            a_in[j] <= A[j][i];  // row j gets element from column i
            $display("cycle %0d: result_out = %0d,%0d,%0d,%0d", i, result_out[0], result_out[1], result_out[2], result_out[3]);
        @(posedge clk); #1;
    end
    // flush: wait 2*N cycles for partial sums to drain down all rows
    for (i = 0; i < 2*N; i++) begin
        for (j = 0; j < N; j++)
            a_in[j] <= '0;
        @(posedge clk); #1;
        $display("flush %0d: result_out = %0d,%0d,%0d,%0d", i, result_out[0], result_out[1], result_out[2], result_out[3]);
    end
endtask

    task check_results;
        $display("---- result_out (bottom edge) ----");
        for (j = 0; j < N; j++)
            $display("result_out[%0d] = %0d", j, result_out[j]);

        $display("---- c_out (right edge A passthrough) ----");
        for (i = 0; i < N; i++)
            $display("c_out[%0d] = %0d", i, c_out[i]);
    endtask

    initial begin
        // Define A - identity matrix
        A[0] = '{8'd1, 8'd0, 8'd0, 8'd0};
        A[1] = '{8'd0, 8'd1, 8'd0, 8'd0};
        A[2] = '{8'd0, 8'd0, 8'd1, 8'd0};
        A[3] = '{8'd0, 8'd0, 8'd0, 8'd1};

        // Define B
        B[0] = '{8'd1,  8'd2,  8'd3,  8'd4 };
        B[1] = '{8'd5,  8'd6,  8'd7,  8'd8 };
        B[2] = '{8'd9,  8'd10, 8'd11, 8'd12};
        B[3] = '{8'd13, 8'd14, 8'd15, 8'd16};

        // Reset
        apply_reset;

        // Clear accumulator before first tile
        clear_acc <= 1;
        @(posedge clk); #1;
        clear_acc <= 0;

        // Load weights (B)
        load_weights;

        // Stream A through
        compute;
        
        // extra wait for bottom edge to settle
        repeat(10) @(posedge clk);   
        #1;

        // Read results
        check_results;

        // Second test - all ones matrix
        $display("\n---- Test 2: A=all ones, B=all ones ----");
        // Expected: each result_out = N (4 ones summed per column)
        for (i = 0; i < N; i++)
            for (j = 0; j < N; j++) begin
                A[i][j] = 8'd1;
                B[i][j] = 8'd1;
            end

        apply_reset;

        clear_acc <= 1;
        @(posedge clk); #1;
        clear_acc <= 0;

        load_weights;
        compute;
        // extra wait for bottom edge to settle - increase significantly
repeat(10) @(posedge clk);
#1;

        check_results;

        $display("\nSimulation complete.");
        $finish;
    end

    // Timeout watchdog
    initial begin
        #10000;
        $display("TIMEOUT - simulation hung");
        $finish;
    end

    // Waveform dump
    initial begin
        $dumpfile("tb_systolic_array.vcd");
        $dumpvars(0, tb_sys);
    end

endmodule
