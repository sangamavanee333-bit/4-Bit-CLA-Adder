module simd_8bit_dso_top(
    input wire clk,
    output wire [15:0] led,
    output wire [7:0] ja
);

    reg [25:0] divider_count = 26'd0;
    reg [2:0] test_step = 3'd0;

    always @(posedge clk) begin
        if (divider_count == 26'd49_999_999) begin
            divider_count <= 26'd0;
            test_step <= test_step + 3'd1;
        end
        else begin
            divider_count <= divider_count + 26'd1;
        end
    end

    reg [7:0] A_test;
    reg [7:0] B_test;
    reg Cin_test;
    reg SIMD_MODE_test;

    always @(*) begin
        case (test_step)
            3'd0: begin SIMD_MODE_test = 1'b0; A_test = 8'h00; B_test = 8'h00; Cin_test = 1'b0; end
            3'd1: begin SIMD_MODE_test = 1'b0; A_test = 8'h0F; B_test = 8'h01; Cin_test = 1'b0; end
            3'd2: begin SIMD_MODE_test = 1'b0; A_test = 8'hFF; B_test = 8'h00; Cin_test = 1'b1; end
            3'd3: begin SIMD_MODE_test = 1'b0; A_test = 8'h3A; B_test = 8'h47; Cin_test = 1'b0; end
            3'd4: begin SIMD_MODE_test = 1'b1; A_test = 8'h00; B_test = 8'h00; Cin_test = 1'b0; end
            3'd5: begin SIMD_MODE_test = 1'b1; A_test = 8'h0F; B_test = 8'h01; Cin_test = 1'b0; end
            3'd6: begin SIMD_MODE_test = 1'b1; A_test = 8'hFF; B_test = 8'h00; Cin_test = 1'b1; end
            3'd7: begin SIMD_MODE_test = 1'b1; A_test = 8'hFA; B_test = 8'h27; Cin_test = 1'b0; end
            default: begin SIMD_MODE_test = 1'b0; A_test = 8'h00; B_test = 8'h00; Cin_test = 1'b0; end
        endcase
    end

    wire [7:0] sum_out;
    wire cout0_out;
    wire cout1_out;

    simd_8bit_registered u_simd8(
        .clk(clk),
        .A(A_test),
        .B(B_test),
        .Cin(Cin_test),
        .SIMD_MODE(SIMD_MODE_test),
        .Sum(sum_out),
        .Cout0(cout0_out),
        .Cout1(cout1_out)
    );

    assign led[7:0] = sum_out;
    assign led[8] = cout0_out;
    assign led[9] = cout1_out;
    assign led[14:10] = 5'b0;
    assign led[15] = SIMD_MODE_test;

    assign ja[3:0] = sum_out[3:0];
    assign ja[4] = cout0_out;
    assign ja[5] = sum_out[4];
    assign ja[6] = cout1_out;
    assign ja[7] = SIMD_MODE_test;

endmodule
