module RCA_4BIT(
    input [3:0] A,
    input [3:0] B,
    input C0,
    output Cout,
    output [3:0] S
    );
    wire C1, C2, C3;
    
    FA_DATA_FLOW fa0(
    .a(A[0]),
    .b(B[0]),
    .c(C0),
    .s(S[0]),
    .cout(C1)
    );
    
    FA_DATA_FLOW fa1(
    .a(A[1]),
    .b(B[1]),
    .c(C1),
    .cout(C2),
    .s(S[1])
    );
    
      FA_DATA_FLOW fa2(
      .a(A[2]),
      .b(B[2]),
      .c(C2),
      .cout(C3),
      .s(S[2])
      );
      
      FA_DATA_FLOW fa3(
      .a(A[3]),
      .b(B[3]),
      .c(C3),
      .cout(Cout),
      .s(S[3])
       );
         
endmodule
