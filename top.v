module top (
    input [15:0]sw,
    input btnC,
    output [15:0]led
);
    
    dLatch dLatch (
        .Enable(btnC),
        .Data(sw[0]),
        .Q(led[0]),
        .NotQ(led[1])
    );
    
    wire [7:0] signal0;
    wire [7:0] signal1;
    wire [7:0] signal2;
    wire [7:0] signal3;
    
    wire [7:0] output0;
    wire [7:0] output1;
    wire [7:0] output2;
    wire [7:0] output3;
    
    wire enable0;
    wire enable1;
    wire enable2;
    wire enable3;
    
    demux demux (
        .In(sw[15:8]),
        .Sel(sw[7:6]),
        .Enable('b1),
        .Y1(signal0),
        .Y2(signal1),
        .Y3(signal2),
        .Y4(signal3)
    );
    
    demux1bit demux1bit (
        .In(btnC),
        .Sel(sw[7:6]),
        .Enable('b1),
        .Y1(enable0),
        .Y2(enable1),
        .Y3(enable2),
        .Y4(enable3)
    );
    
    dLatch8Bit dLatchByte0 (
        .Enable(enable0),
        .Data(signal0),
        .Q(output0)
    );
    
    dLatch8Bit dLatchByte1 (
        .Enable(enable1),
        .Data(signal1),
        .Q(output1)
    );
    
    dLatch8Bit dLatchByte2 (
        .Enable(enable2),
        .Data(signal2),
        .Q(output2)
    );
    
    dLatch8Bit dLatchByte3 (
        .Enable(enable3),
        .Data(signal3),
        .Q(output3)
    );
    
    mux mux (
        .A(output0),
        .B(output1),
        .C(output2),
        .D(output3),
        .Sel(sw[7:6]),
        .Enable('b1),
        .Y(led[15:8])
    );
    
    
endmodule