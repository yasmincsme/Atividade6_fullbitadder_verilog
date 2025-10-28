module fullbitadder_half(
    output SUM, carry,
    input A, B, CIN
);

    halfadder u0(.SUM(w0), .carry(w1), .A(A), .B(B));
    halfadder u1(.SUM(SUM), .carry(w2), .A(CIN), .B(w0));
    or u2(carry, w1, w2);

endmodule