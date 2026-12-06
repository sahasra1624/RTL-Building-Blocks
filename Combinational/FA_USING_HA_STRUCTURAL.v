module FA_USING_HA_STRUCTURAL(
    input A,
    input B,
    input C,
    output S,
    input Cout
    );
    wire S1, C1, C2;
    HA_GATE_LEVEL ha1 (
    .A(A),
    .B(B),
    .S(S1),
    .C(C1)
    );
    
     HA_GATE_LEVEL ha2(
     .A(S1),
     .B(C),
     .S(S),
     .C(C2)
     );
     
     or(Cout, C1,C2);
endmodule
