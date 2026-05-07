module full_adder_2b(A,B,S);
    // ports
    input  [1:0] A;
    input  [1:0] B;
    output [2:0] S;
    wire   W;
    // half-adder instance
    half_adder ha(
    .sum(S[0]),
    .carry(W),
    .A(A[0]),
    .B(B[0])
    );
    // full-adder instance
    full_adder fa(
        .sum(S[1]),
        .cout(S[2]),
        .A(A[1]),
        .B(B[1]),
        .cin(W)
        );
endmodule