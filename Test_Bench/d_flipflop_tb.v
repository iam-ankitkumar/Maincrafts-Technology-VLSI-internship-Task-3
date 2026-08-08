
`timescale 1ns/1ps

module d_flipflop_tb;

    reg clk;
    reg D;
    wire Q;


    d_flipflop uut (
        .clk(clk),
        .D(D),
        .Q(Q)
    );


    always #5 clk = ~clk;


    initial begin

        $dumpfile("d_flipflop.vcd");
        $dumpvars(0, d_flipflop_tb);

        clk = 0;
        D = 0;

        #10 D = 1;
        #10 D = 0;
        #10 D = 1;
        #10 D = 0;

        #10 $finish;
    end

 
    initial begin
        $monitor("Time = %0t | CLK = %b | D = %b | Q = %b",
                 $time, clk, D, Q);
    end

endmodule
