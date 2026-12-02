module cla_4bit_dso_top(
    input wire clk,
    output wire [15:0] led,
    output wire [4:0] ja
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

    reg [3:0] A_test;
    reg [3:0] B_test;
    reg Cin_test;

    always @(*) begin
        case (test_step)
            3'd0: begin A_test = 4'b0000; B_test = 4'b0000; Cin_test = 1'b0; end
            3'd1: begin A_test = 4'b0010; B_test = 4'b0011; Cin_test = 1'b0; end
            3'd2: begin A_test = 4'b0111; B_test = 4'b0001; Cin_test = 1'b0; end
            3'd3: begin A_test = 4'b1111; B_test = 4'b0000; Cin_test = 1'b1; end
            3'd4: begin A_test = 4'b1111; B_test = 4'b0000; Cin_test = 1'b0; end
            3'd5: begin A_test = 4'b1111; B_test = 4'b1111; Cin_test = 1'b0; end
            3'd6: begin A_test = 4'b1010; B_test = 4'b0101; Cin_test = 1'b1; end
            3'd7: begin A_test = 4'b1001; B_test = 4'b0110; Cin_test = 1'b0; end
            default: begin A_test = 4'b0000; B_test = 4'b0000; Cin_test = 1'b0; end
        endcase
    end

    wire [3:0] sum_out;
    wire cout_out;

    cla_4bit_registered u_cla4(
        .clk(clk),
        .Cin(Cin_test),
        .A(A_test),
        .B(B_test),
        .Sum(sum_out),
        .Cout(cout_out)
    );

    assign led[3:0] = sum_out;
    assign led[4] = cout_out;
    assign led[15:5] = 11'b0;

    assign ja[0] = sum_out[0];
    assign ja[1] = sum_out[1];
    assign ja[2] = sum_out[2];
    assign ja[3] = sum_out[3];
    assign ja[4] = cout_out;

endmodule
