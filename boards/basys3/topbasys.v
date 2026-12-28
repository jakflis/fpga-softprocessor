`timescale 1ns / 1ps

module topbasys(
    input wire clk,
    input wire btnC,
    input wire [3:0] sw,
    output wire [3:0] led
    );
    
    wire clk1;
    wire [7:0] gpo;
    
    frequency_divider freq (
        .clk(clk),
        .overflow(clk1)
    );
    
    cputop cpu (
        .clk(clk1),
        .rst(btnC),
        .gpi({4'b0000, sw}),
        .gpo(gpo)
    );
    
    assign led = gpo[3:0];  
endmodule
