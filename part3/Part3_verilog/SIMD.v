module simd_8bit_registered(
    input clk,
    input [7:0] A, B,
    input Cin, SIMD_MODE,
    output reg [7:0] Sum,
    output reg Cout0, Cout1
);

    reg [7:0] A_reg, B_reg;
    reg Cin_reg, SIMD_MODE_reg;

    wire [3:0] P0, G0, C0, Sum0_wire;
    wire Cout0_wire;

    wire [3:0] P1, G1, C1, Sum1_wire;
    wire Cout1_wire, Carry_between;
    wire [7:0] Sum_wire;

    always @(posedge clk) begin
        A_reg <= A;
        B_reg <= B;
        Cin_reg <= Cin;
        SIMD_MODE_reg <= SIMD_MODE;
    end

    assign P0 = A_reg[3:0] ^ B_reg[3:0];
    assign G0 = A_reg[3:0] & B_reg[3:0];

    assign C0[0] = Cin_reg;
    assign C0[1] = G0[0] | (P0[0] & Cin_reg);
    assign C0[2] = G0[1] | (P0[1] & G0[0]) | (P0[1] & P0[0] & Cin_reg);
    assign C0[3] = G0[2] | (P0[2] & G0[1]) | (P0[2] & P0[1] & G0[0]) | (P0[2] & P0[1] & P0[0] & Cin_reg);

    assign Cout0_wire = G0[3] | (P0[3] & G0[2]) | (P0[3] & P0[2] & G0[1]) | (P0[3] & P0[2] & P0[1] & G0[0]) | (P0[3] & P0[2] & P0[1] & P0[0] & Cin_reg);
    assign Sum0_wire = P0 ^ C0;

    assign Carry_between = (SIMD_MODE_reg == 1'b0) ? Cout0_wire : 1'b0;

    assign P1 = A_reg[7:4] ^ B_reg[7:4];
    assign G1 = A_reg[7:4] & B_reg[7:4];

    assign C1[0] = Carry_between;
    assign C1[1] = G1[0] | (P1[0] & Carry_between);
    assign C1[2] = G1[1] | (P1[1] & G1[0]) | (P1[1] & P1[0] & Carry_between);
    assign C1[3] = G1[2] | (P1[2] & G1[1]) | (P1[2] & P1[1] & G1[0]) | (P1[2] & P1[1] & P1[0] & Carry_between);

    assign Cout1_wire = G1[3] | (P1[3] & G1[2]) | (P1[3] & P1[2] & G1[1]) | (P1[3] & P1[2] & P1[1] & G1[0]) | (P1[3] & P1[2] & P1[1] & P1[0] & Carry_between);
    assign Sum1_wire = P1 ^ C1;

    assign Sum_wire = {Sum1_wire, Sum0_wire};

    always @(posedge clk) begin
        Sum <= Sum_wire;
        Cout0 <= Cout0_wire;
        Cout1 <= Cout1_wire;
    end

endmodule