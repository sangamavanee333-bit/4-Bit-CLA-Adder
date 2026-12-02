module cla_4bit_registered_tb;

    reg clk;
    reg [3:0] A, B;
    reg Cin;

    wire [3:0] Sum;
    wire Cout;

    cla_4bit_registered uut(
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(Sum),
        .Cout(Cout)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        $dumpfile("cla_4bit_registered.vcd");
        $dumpvars(0, cla_4bit_registered_tb);

        A = 4'b0000;
        B = 4'b0000;
        Cin = 0;
        #20;

        A = 4'b0010;
        B = 4'b0011;
        Cin = 0;
        #20;

        A = 4'b0111;
        B = 4'b0001;
        Cin = 0;
        #20;

        A = 4'b1111;
        B = 4'b0000;
        Cin = 1;
        #20;

        A = 4'b1111;
        B = 4'b0000;
        Cin = 0;
        #20;

        A = 4'b1111;
        B = 4'b1111;
        Cin = 0;
        #20;

        A = 4'b1010;
        B = 4'b0101;
        Cin = 1;
        #40;

        $finish;

    end

    initial begin
        $monitor("Time = %0t | clk = %b | A = %b | B = %b | Cin = %b | Sum = %b | Cout = %b", $time, clk, A, B, Cin, Sum, Cout);
    end

endmodule
