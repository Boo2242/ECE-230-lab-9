module dLatch8Bit(
    input Enable,
    input [7:0]Data,
    output reg [7:0]Q,
    output [7:0]NotQ
    );
    
    always @(Enable, Data) begin 
        if (Enable)
            Q <= Data;
    end

    assign NotQ = ~Q; 

endmodule