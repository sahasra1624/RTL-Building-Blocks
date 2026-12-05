module FA_GATE_LEVEL(
    input A,
    input B,
    input C,
    output S,
    output Cout
    );
    wire P,Q,R;
    xor(S,A,B,C);
    and(P,A,B);
    and(Q,B,C);
    and(R,C,A);
    or(Cout,P,Q,R);
endmodule
