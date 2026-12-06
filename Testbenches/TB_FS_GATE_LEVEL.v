module TB_FS_GATE_LEVEL;
reg A,B,Bin;
wire D,Bout;

FS_GATE_LEVEL uut (
.A(A),
.B(B),
.Bin(Bin),
.D(D),
.Bout(Bout)
);

initial begin 
    A = 0; B = 0; Bin = 0; #10;
    A = 0; B = 0; Bin = 1; #10;
    A = 0; B = 1; Bin = 0; #10;
    A = 0; B = 1; Bin = 1; #10;
    A = 1; B = 0; Bin = 0; #10;
    A = 1; B = 0; Bin = 1; #10;
    A = 1; B = 1; Bin = 0; #10;
    A = 1; B = 1; Bin = 1; #10;
    end
    
endmodule
