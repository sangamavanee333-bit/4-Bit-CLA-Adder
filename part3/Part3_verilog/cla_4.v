module cla_4bit_registered(
    input clk, Cin,
    input [3:0] A, B,
    output reg [3:0] Sum,
    output reg Cout
);

    reg [3:0] A_reg, B_reg;
    reg Cin_reg;

    wire [3:0] P, G, C, Sum_wire;
    wire Cout_wire;

    always @(posedge clk) begin
        A_reg <= A;
        B_reg <= B;
        Cin_reg <= Cin;
    end

    assign P = A_reg ^ B_reg;
    assign G = A_reg & B_reg;

    assign C[0] = Cin_reg;
    assign C[1] = G[0] | (P[0] & Cin_reg);
    assign C[2] = G[1] | (P[1] & G[0]) | (P[1] & P[0] & Cin_reg);
    assign C[3] = G[2] | (P[2] & G[1]) | (P[2] & P[1] & G[0]) | (P[2] & P[1] & P[0] & Cin_reg);

    assign Cout_wire = G[3] | (P[3] & G[2]) | (P[3] & P[2] & G[1]) | (P[3] & P[2] & P[1] & G[0]) | (P[3] & P[2] & P[1] & P[0] & Cin_reg);

    assign Sum_wire = P ^ C;

    always @(posedge clk) begin
        Sum <= Sum_wire;
        Cout <= Cout_wire;
    end

endmodule
