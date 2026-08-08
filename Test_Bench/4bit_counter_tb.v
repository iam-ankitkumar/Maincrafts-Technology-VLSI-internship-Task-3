`timescale 1ns/1ps
module counter4_tb;
    reg clk;
    reg reset;
    wire [3:0] count;
    counter4 uut (
        .clk(clk),
        .reset(reset),
        .count(count)
    );
    always #5 clk = ~clk;
    initial begin
        $dumpfile("counter4.vcd");
        $dumpvars(0, counter4_tb);
        clk = 0;
        reset = 1;
        $monitor("Time = %0t | CLK = %b | RESET = %b | COUNT = %b (%d)",
                 $time, clk, reset, count, count);
        #10; reset = 0;
        #160; reset = 1;
        #10; reset = 0;
        #40;$finish;    
    end
endmodule
