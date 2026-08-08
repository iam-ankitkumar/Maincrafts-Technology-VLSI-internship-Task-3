`timescale 1ns/1ps
module jk_flipflop_tb;
    reg clk;
    reg j;
 reg k;
    wire Q;
jk_flipflop uut (
        .clk(clk),
        .j(j),
        .k(k),
        .Q(Q)
    );
    always #5 clk = ~clk;
     initial begin 
     $dumpfile("jk_flipflop.vcd");
     $dumpvars(0, jk_flipflop_tb);
     end 
    initial begin
        clk = 0;
        j = 0;
        k = 0;
        $monitor("Time = %0t | clk = %b | J = %b | K = %b | Q = %b",
                 $time, clk, j, k, Q); 
        #10;  j = 0;  k = 0;    
        #10; j = 0; k = 1;
        #10;  j = 1; k = 0;
        #10;  j = 1; k = 1;
        #10; j = 1;  k = 1;
        #10; $finish;
    end
endmodule
