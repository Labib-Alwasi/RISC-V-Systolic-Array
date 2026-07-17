module systolic_array #(
    parameter N = 4,
    parameter DATA_WIDTH = 8,
    parameter ACCUM_WIDTH = 24
)(
    input logic clk,
    input logic rst_n,
    input logic load_weight,
    input logic clear_acc,
    input logic result_valid_in,
    output logic results_ready,

    input logic [DATA_WIDTH-1:0] a_in[N],
    input logic [DATA_WIDTH-1:0] b_in[N],
    output logic [ACCUM_WIDTH-1:0] a_out[N],
    output logic [ACCUM_WIDTH-1:0] result_out[N]
);
    logic [DATA_WIDTH-1:0] a_wire [N][N+1];
    logic [DATA_WIDTH-1:0] b_wire [N+1][N];
    logic [ACCUM_WIDTH-1:0] d_wire [N+1][N];
    
       genvar rows, cols;
    logic [N-1:0] done_sr;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            done_sr <= '0;
        else
            done_sr <= {done_sr[N-2:0], result_valid_in};
    end

    logic [ACCUM_WIDTH-1:0] result_reg [N];

    generate
        for (cols = 0; cols < N; cols++) begin : capture
            always_ff @(posedge clk or negedge rst_n) begin
                if (!rst_n)
                    result_reg[cols] <= '0;
                else if (done_sr[cols])
                    result_reg[cols] <= d_wire[N][cols];
                end
        end
    endgenerate

assign results_ready = done_sr[N-1];
    // load_weight_sr: SAME AS BEFORE, no changes here
    logic [N-1:0] load_weight_sr;
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            load_weight_sr <= '0;
        else
            load_weight_sr <= {load_weight_sr[N-2:0], load_weight};
    end

 
    generate
        for (rows = 0; rows < N; rows++) begin : input_matrix
            assign a_wire[rows][0] = a_in[rows];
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
                    .load_weight (load_weight_sr[rows]),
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
//            assign result_out[cols] = d_wire[N][cols];
            assign result_out[cols] = result_reg[cols];  // was d_wire[N][cols]
        end
    endgenerate
endmodule
