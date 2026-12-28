`timescale 1ns / 1ps

module topzybo(
    input wire clk100,
    input wire [3:0] sw,
    input wire btn0,
    output wire [3:0] led
    );
    
    wire clk;
    wire [7:0] gpo;
    
    frequency_divider freq (
        .clk(clk100),
        .overflow(clk)
    );
    
    cputop cpu (
        .clk(clk),
        .rst(btn0),
        .gpi({4'b0000, sw}),
        .gpo(gpo)
    );
    assign led = gpo[3:0];    
endmodule