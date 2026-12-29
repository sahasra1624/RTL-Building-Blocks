module MUX2TO1_GATELEVEL(
    input a,
    input b,
    input sel,
    output y
    );
    wire nsel, w1, w2;
    not (nsel, sel);
    and (w1, nsel, a);
    and (w2, sel, b);
    or (y, w1, w2);
    
    endmodule