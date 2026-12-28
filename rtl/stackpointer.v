`timescale 1ns / 1ps

module stackpointer(
    input clk,
    input rst,
    input [2:0] sp_op,
    output [7:0] write_addr,
    output [7:0] read_addr
    );
    
    reg [7:0] address;
    assign write_addr = address;
    assign read_addr = write_addr + 1;
    
    always @(posedge clk) begin
        if(rst) begin
            address <= 8'hFF;
        end else begin
            case (sp_op)
                3'b001: begin
                    address <= address - 1;
                    end
                3'b010: begin
                    address <= address + 1;
                    end
                3'b011: begin
                    address <= address - 1;
                    end
                3'b100: begin
                    address <= address + 1;
                    end
                default: begin
                    address <= address;
                    end
            endcase
        end
    end
endmodule