module fullbitadder(
    output SUM, carry,
    input A, B, CIN
);

    xor u0(w0, A, B);
    xor u1(SUM, w0, CIN);
    and u2(w1, A, B);
    and u3(w2, w0, CIN);
    or u4(carry, w1, w2);

endmodule