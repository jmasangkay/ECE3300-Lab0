module mux_2x1_simple (
    input x,
    input y,
    input s, 
    output m
);

assign m = ~s & x | s & y;

endmodule