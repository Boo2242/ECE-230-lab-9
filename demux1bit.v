module demux1bit(
    input In,
    input [1:0] Sel,
    input Enable,
    output Y1,
    output Y2,
    output Y3,
    output Y4
);

    assign Y1 =(Enable && Sel == 'b00 ? In : 0);
    assign Y2 =(Enable && Sel == 'b01 ? In : 0);
    assign Y3 =(Enable && Sel == 'b10 ? In : 0);
    assign Y4 =(Enable && Sel == 'b11 ? In : 0);

endmodule