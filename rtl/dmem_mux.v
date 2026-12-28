`timescale 1ns / 1ps

module dmem_mux(
    input wire [7:0] a,
    input wire [7:0] b,
    input wire [7:0] c,
    input wire [2:0] op,
    output reg [7:0] out
    );
    
        always @(*) begin 
        case (op) 
            3'b001:
                out = a;
            3'b010:
                out = b;
            3'b011:
                out = a;
            3'b100:
                out = b;
            default:
                out = c;
        endcase
    end
endmodule
