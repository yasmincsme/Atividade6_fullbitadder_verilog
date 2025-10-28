`timescale 1ns / 1ps

module halfadder_tb;

    reg A, B;
    wire carry, SUM;

    halfadder UUT(.A(A), .B(B), .carry(carry), .SUM(SUM));

    initial begin
        $dumpfile("wave/halfadder.vcd");
        $dumpvars(0, halfadder_tb);
        $monitor("Tempo: %0t | A: %b | B: %b | CARRY = %b | SUM: %b", $time, A, B, carry, SUM);

        #10 A = 1'b0; B = 1'b0;
        #10 A = 1'b0; B = 1'b1;
        #10 A = 1'b1; B = 1'b0;
        #10 A = 1'b1; B = 1'b1;
        #10 $finish;
    end

endmodule