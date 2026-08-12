`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Create Date: 27.02.2026 23:09:53
// Design Name: Systolic Array 
// Module Name: tb_axis
// Project Name: MM_Project_AXI
// Target Devices: Zybo (xc7z010) Xilinx motherboard 
// Tool Versions: Vivado 2025.2 and Vitis 2025.2
// Description: this testbench is for RTL verification
// Dependencies: systolic_array.sv , systolic_axis_wrapper.sv
// 
// Revision:
// Revision 1.0 - File Created
// Additional Comments: Final Version For portfolio submission
// 
//////////////////////////////////////////////////////////////////////////////////

module tb_axis;
    parameter N = 4, DATA_WIDTH = 8, ACCUM_WIDTH = 24;
    logic aclk, aresetn;
    //AXI Strea, signals
    logic [N*DATA_WIDTH-1:0] s_axis_weight_tdata, s_axis_data_tdata;
    logic s_axis_weight_tvalid, s_axis_weight_tready, s_axis_weight_tlast; 
    logic s_axis_data_tvalid, s_axis_data_tready, s_axis_data_tlast; 
    logic [N*ACCUM_WIDTH-1:0] m_axis_result_tdata;
    logic m_axis_result_tvalid, m_axis_result_tready, m_axis_result_tlast;
    
    //Device Under test instantiation
    systolic_axis_wrapper #(.N(N), .DATA_WIDTH(DATA_WIDTH), .ACCUM_WIDTH(ACCUM_WIDTH)) dut (
        .aclk(aclk), .aresetn(aresetn),
        .s_axis_weight_tdata(s_axis_weight_tdata), 
        .s_axis_weight_tvalid(s_axis_weight_tvalid),
        .s_axis_weight_tready(s_axis_weight_tready), 
        .s_axis_weight_tlast(s_axis_weight_tlast),
        .s_axis_data_tdata(s_axis_data_tdata),
        .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_data_tready(s_axis_data_tready),
         .s_axis_data_tlast(s_axis_data_tlast),
        .m_axis_result_tdata(m_axis_result_tdata),
        .m_axis_result_tvalid(m_axis_result_tvalid),
        .m_axis_result_tready(m_axis_result_tready),
        .m_axis_result_tlast(m_axis_result_tlast)
    );
    //clk, shift every 50% duty cycle
    initial aclk = 0;
    always #5 aclk = ~aclk;
    //test matrices 
    logic [DATA_WIDTH-1:0] B[N][N], A[N][N];
    integer i, j;
    //send weights row into AXI-Stream as a beat
    task axis_send_weight(int row);
        logic [N*DATA_WIDTH-1:0] beat;
        //pack row into a single beat 
        for (j = 0; j < N; j++) 
            beat[(j+1)*DATA_WIDTH-1 -: DATA_WIDTH] = B[row][j];
        
        s_axis_weight_tdata <= beat;
        s_axis_weight_tvalid <= 1;
        s_axis_weight_tlast <= (row == N-1); //last row received
        
        @(posedge aclk);
        while (!s_axis_weight_tready) @(posedge aclk);
        #1; //delay this to avoid racing with next posedge sampling
        s_axis_weight_tvalid <= 0; //hold tvalid high and wait until DUT asserts tready
    endtask
    //similar process as above
    task axis_send_data(int col);
        logic [N*DATA_WIDTH-1:0] beat;
        //pack column into a single beat
        for (j = 0; j < N; j++) 
            beat[(j+1)*DATA_WIDTH-1 -: DATA_WIDTH] = A[j][col];
        s_axis_data_tdata <= beat;
        s_axis_data_tvalid <= 1;
        s_axis_data_tlast <= (col == N-1);
        
        @(posedge aclk);
        while (!s_axis_data_tready) @(posedge aclk);
        #1;
        s_axis_data_tvalid <= 0; //hold tvalid until DUT asserts tready
    endtask

    initial begin
        
        //MATRIX A: ACTIVATION MATRIX(IDENTITY MATRIX)
        
        A[0][0]=1;  A[0][1]=0;  A[0][2]=0;  A[0][3]=0;
        A[1][0]=0;  A[1][1]=1;  A[1][2]=0;  A[1][3]=0;
        A[2][0]=0;  A[2][1]=0;  A[2][2]=1;  A[2][3]=0;
        A[3][0]=0;  A[3][1]=0;  A[3][2]=0;  A[3][3]=1;

        //MATRIX B: WEIGHT MATRIX
        
        B[0][0]=1;  B[0][1]=2;  B[0][2]=3;  B[0][3]=4;
        B[1][0]=5;  B[1][1]=6;  B[1][2]=7;  B[1][3]=8;
        B[2][0]=9;  B[2][1]=10; B[2][2]=11; B[2][3]=12;
        B[3][0]=13; B[3][1]=14; B[3][2]=15; B[3][3]=16;
        
        //initlise inputs to a know state and hold reset
        aresetn = 0;
        s_axis_weight_tvalid = 0;
        s_axis_weight_tlast = 0;
        s_axis_data_tvalid = 0; 
        s_axis_data_tlast = 0;
        m_axis_result_tready = 1;
        repeat(3) @(posedge aclk);
        aresetn = 1;
        @(posedge aclk); #1;
        //output to tocl console
        $display("Sending Weight Matrix (row by row)");
        for (i = 0; i < N; i++) axis_send_weight(i);
        $display("All weights sent\n");

        $display("Sending Activation Matrix (identity)");
        for (i = 0; i < N; i++) axis_send_data(i);
        $display("All activations sent\n");

        $display("Waiting for results");
        wait (m_axis_result_tvalid);

        $display("\nActual output:");
        for (i = 0; i < N; i++) begin
            @(posedge aclk);
            $display("beat %0d: tdata = %0d, %0d, %0d, %0d  |  tlast = %0b",
                i,
                m_axis_result_tdata[0*ACCUM_WIDTH +: ACCUM_WIDTH],
                m_axis_result_tdata[1*ACCUM_WIDTH +: ACCUM_WIDTH],
                m_axis_result_tdata[2*ACCUM_WIDTH +: ACCUM_WIDTH],
                m_axis_result_tdata[3*ACCUM_WIDTH +: ACCUM_WIDTH],
                m_axis_result_tlast);
        end

        $display("\n=== Simulation Complete ===\n");
        repeat(5) @(posedge aclk);
        $finish;
    end

    initial begin #5000; $finish; end
endmodule