module mux_2x1_behav(
    input x, 
    input y, 
    input s,
    output reg m 
    );
    
always @(*) begin
    if (s) 
        m = y;
    else 
        m = x;
end

endmodule
