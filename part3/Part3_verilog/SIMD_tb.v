module simd_8bit_registered_tb;

    reg clk;
    reg [7:0] A, B;
    reg Cin, SIMD_MODE;

    wire [7:0] Sum;
    wire Cout0, Cout1;

    simd_8bit_registered uut(
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .SIMD_MODE(SIMD_MODE),
        .Sum(Sum),
        .Cout0(Cout0),
        .Cout1(Cout1)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin

        $dumpfile("simd_8bit_registered.vcd");
        $dumpvars(0, simd_8bit_registered_tb);

        A = 8'h00;
        B = 8'h00;
        Cin = 0;
        SIMD_MODE = 0;
        #20;

        A = 8'h12;
        B = 8'h23;
        Cin = 0;
        SIMD_MODE = 0;
        #20;

        A = 8'h0F;
        B = 8'h01;
        Cin = 0;
        SIMD_MODE = 0;
        #20;

        A = 8'hFF;
        B = 8'h00;
        Cin = 1;
        SIMD_MODE = 0;
        #20;

        A = 8'h7F;
        B = 8'h01;
        Cin = 0;
        SIMD_MODE = 0;
        #20;

        A = 8'h0F;
        B = 8'h01;
        Cin = 0;
        SIMD_MODE = 1;
        #20;

        A = 8'hFF;
        B = 8'h00;
        Cin = 1;
        SIMD_MODE = 1;
        #20;

        A = 8'hFF;
        B = 8'hFF;
        Cin = 0;
        SIMD_MODE = 1;
        #20;

        A = 8'hF0;
        B = 8'h10;
        Cin = 0;
        SIMD_MODE = 1;
        #20;

        A = 8'h3A;
        B = 8'h25;
        Cin = 1;
        SIMD_MODE = 1;
        #40;

        $finish;

    end

    initial begin
        $monitor("Time = %0t | clk = %b | A = %h | B = %h | Cin = %b | SIMD_MODE = %b | Sum = %h | Cout0 = %b | Cout1 = %b", $time, clk, A, B, Cin, SIMD_MODE, Sum, Cout0, Cout1);
    end

endmodule
