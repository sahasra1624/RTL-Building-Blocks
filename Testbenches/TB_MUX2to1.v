module TB_MUX2to1;
reg a, b, sel;
wire y;
MUX2to1_DATAFLOW uut(a, b, sel, y);

initial begin
    a=0; b=0; sel=0;#10;
    a=1; b=0; sel=0;#10;
    a=0; b=1; sel=1;#10;
    a=1; b=1; sel=1;#10;
    $finish;
end