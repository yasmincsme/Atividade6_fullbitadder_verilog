`timescale 1ns / 1ps

module fullbitadder_half_tb;

    reg A, B, CIN;
    wire SUM, carry;

    fullbitadder_half UUT(.SUM(SUM), .carry(carry), .A(A), .B(B), .CIN(CIN));

    initial begin
        $dumpfile("wave/fullbitadder_half.vcd");
        $dumpvars(0, fullbitadder_half_tb);
        $monitor("Tempo: %0t | A = %b | B = %b | CIN = %b | CARRY = %b | SUM = %b", $time, A, B, CIN, carry, SUM);

        #10 A = 1'b0; B = 1'b0; CIN = 1'b0;
        #10 A = 1'b0; B = 1'b0; CIN = 1'b1;
        #10 A = 1'b0; B = 1'b1; CIN = 1'b0;
        #10 A = 1'b0; B = 1'b1; CIN = 1'b1;
        #10 A = 1'b1; B = 1'b0; CIN = 1'b0;
        #10 A = 1'b1; B = 1'b0; CIN = 1'b1;
        #10 A = 1'b1; B = 1'b1; CIN = 1'b0;
        #10 A = 1'b1; B = 1'b1; CIN = 1'b1;
        #10 $finish;
    end

endmodule