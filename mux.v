module mux(
    input [1:0] Sel,
    input [7:0]A, [7:0]B, [7:0]C, [7:0]D, Enable,
    output [7:0]Y
);

assign Y = Enable ? (Sel == 'b00 ? A : // If 0, then... else
           Sel == 'b01 ? B : // If 1, then... else
           Sel == 'b10 ? C : D) : 'b0000;

endmodule
