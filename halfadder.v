module halfadder (
    input A, B,
    output carry, SUM
);

    and u0(carry, A, B);
    xor u1(SUM, A, B);

endmodule