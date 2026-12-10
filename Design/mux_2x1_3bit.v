module mux_2x1_3bit(
    input [2:0] x,
    input [2:0] y,
    input s, 
    output [2:0] m,
    output sLED
    );

assign sLED = s;

mux_2x1_simple M0 (x[0], y[0], s, m[0]);
mux_2x1_simple M1 (x[1], y[1], s, m[1]);
mux_2x1_simple M2 (x[2], y[2], s, m[2]);

endmodule
