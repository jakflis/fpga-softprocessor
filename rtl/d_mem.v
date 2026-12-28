`timescale 1ns / 1ps

module d_mem
(
    input [7:0]address,
    input clk,
    input we,
    input rst,
    input [7:0] wdata,
    output [7:0]data
);

    reg [7:0]data_memory[0:255];
    
    initial begin
        data_memory[0] = 8'b00000001;
        data_memory[1] = 8'b00000010;
    end
    
    always @(posedge clk) begin
        if(we & ~rst) begin
            data_memory[address] <= wdata;
        end
    end

    assign data = data_memory[address];

endmodule