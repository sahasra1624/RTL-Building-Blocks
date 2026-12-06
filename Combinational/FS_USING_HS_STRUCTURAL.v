module FS_USING_HS_STRUCTURAL(
    input A,
    input B,
    input Bin,
    output D,
    output Bout
    );
    
    wire D1, B1, B2;
    
    HS_DATA_FLOW fs1 (
    .A(A),
    .B(B),
    .D(D1),
    .Br(B1)
    );
    
     HS_DATA_FLOW fs2 (
     .A(D1),
     .B(Bin),
     .D(D),
     .Br(B2)
     );
     
     or(Bout, B1, B2); //assign Bout= B1|B2;
     
endmodule
