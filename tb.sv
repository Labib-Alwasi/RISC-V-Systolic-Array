`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.07.2026 00:15:59
// Design Name: 
// Module Name: tb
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

module tb_axis;
    parameter N = 4, DATA_WIDTH = 8, ACCUM_WIDTH = 24;
    logic aclk, aresetn;
    logic [N*DATA_WIDTH-1:0] s_axis_weight_tdata, s_axis_data_tdata;
    logic s_axis_weight_tvalid, s_axis_weight_tready, s_axis_weight_tlast;
    logic s_axis_data_tvalid, s_axis_data_tready, s_axis_data_tlast;
    logic [N*ACCUM_WIDTH-1:0] m_axis_result_tdata;
    logic m_axis_result_tvalid, m_axis_result_tready, m_axis_result_tlast;

    systolic_axis_wrapper #(.N(N), .DATA_WIDTH(DATA_WIDTH), .ACCUM_WIDTH(ACCUM_WIDTH)) dut (
        .aclk(aclk), .aresetn(aresetn),
        .s_axis_weight_tdata(s_axis_weight_tdata), .s_axis_weight_tvalid(s_axis_weight_tvalid),
        .s_axis_weight_tready(s_axis_weight_tready), .s_axis_weight_tlast(s_axis_weight_tlast),
        .s_axis_data_tdata(s_axis_data_tdata), .s_axis_data_tvalid(s_axis_data_tvalid),
        .s_axis_data_tready(s_axis_data_tready), .s_axis_data_tlast(s_axis_data_tlast),
        .m_axis_result_tdata(m_axis_result_tdata), .m_axis_result_tvalid(m_axis_result_tvalid),
        .m_axis_result_tready(m_axis_result_tready), .m_axis_result_tlast(m_axis_result_tlast)
    );
    
    //invert clk every 5 
    initial aclk = 0;
    always #5 aclk = ~aclk;

    logic [DATA_WIDTH-1:0] B[N][N], A[N][N];
    integer i, j;

    task axis_send_weight(int row);
        logic [N*DATA_WIDTH-1:0] beat;
        for (j = 0; j < N; j++) beat[(j+1)*DATA_WIDTH-1 -: DATA_WIDTH] = B[row][j];
        s_axis_weight_tdata <= beat;
        s_axis_weight_tvalid <= 1;
        s_axis_weight_tlast <= (row == N-1);
        @(posedge aclk);
        while (!s_axis_weight_tready) @(posedge aclk);
        #1;
    endtask

    task axis_send_data(int col);
        logic [N*DATA_WIDTH-1:0] beat;
        for (j = 0; j < N; j++) beat[(j+1)*DATA_WIDTH-1 -: DATA_WIDTH] = A[j][col];
        s_axis_data_tdata <= beat;
        s_axis_data_tvalid <= 1;
        s_axis_data_tlast <= (col == N-1);
        @(posedge aclk);
        while (!s_axis_data_tready) @(posedge aclk);
        #1;
    endtask

    initial begin
        A[0][0]=1;A[0][1]=0;A[0][2]=0;A[0][3]=0;
        A[1][0]=0;A[1][1]=1;A[1][2]=0;A[1][3]=0;
        A[2][0]=0;A[2][1]=0;A[2][2]=1;A[2][3]=0;
        A[3][0]=0;A[3][1]=0;A[3][2]=0;A[3][3]=1;
        B[0][0]=1;B[0][1]=2;B[0][2]=3;B[0][3]=4;
        B[1][0]=5;B[1][1]=6;B[1][2]=7;B[1][3]=8;
        B[2][0]=9;B[2][1]=10;B[2][2]=11;B[2][3]=12;
        B[3][0]=13;B[3][1]=14;B[3][2]=15;B[3][3]=16;

        aresetn = 0;
        s_axis_weight_tvalid = 0; s_axis_weight_tlast = 0;
        s_axis_data_tvalid = 0; s_axis_data_tlast = 0;
        m_axis_result_tready = 1;
        repeat(3) @(posedge aclk);
        aresetn = 1;
        @(posedge aclk); #1;

        for (i = 0; i < N; i++) axis_send_weight(i);
        s_axis_weight_tvalid <= 0;

        for (i = 0; i < N; i++) axis_send_data(i);
        s_axis_data_tvalid <= 0;

        wait (m_axis_result_tvalid);
        $display("internal result_reg (bypassing the array-port limitation) = %0d,%0d,%0d,%0d",
            dut.core.result_reg[0], dut.core.result_reg[1], dut.core.result_reg[2], dut.core.result_reg[3]);
        for (i = 0; i < N; i++) begin
            @(posedge aclk);
            $display("beat %0d: tdata=%0d,%0d,%0d,%0d tlast=%0b", i,
                m_axis_result_tdata[1*ACCUM_WIDTH-1:0*ACCUM_WIDTH],
                m_axis_result_tdata[2*ACCUM_WIDTH-1:1*ACCUM_WIDTH],
                m_axis_result_tdata[3*ACCUM_WIDTH-1:2*ACCUM_WIDTH],
                m_axis_result_tdata[4*ACCUM_WIDTH-1:3*ACCUM_WIDTH],
                m_axis_result_tlast);
        end

        repeat(5) @(posedge aclk);
        $finish;
    end

    initial begin #5000; $finish; end
endmodule