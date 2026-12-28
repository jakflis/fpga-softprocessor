`timescale 1ns / 1ps

module i_mem (
    input  wire [7:0]  address, 
    output wire [31:0] data    
);
    reg [31:0] program [0:9];

    assign data = (address < 8'd10) ? program[address] : 32'd0;

    initial begin
        
        program[0]  = 32'b000000_00_00_11_0_110_1_110_0_100_00000001; // movi  R4, 0x01
        program[1]  = 32'b000000_00_00_11_0_110_1_110_0_011_00000011; // movi  R3, 0x03 
        program[2]  = 32'b000000_00_00_01_0_011_0_100_0_010_00000000; // add R2, R3, R4, 
        program[3]  = 32'b000000_00_00_11_1_110_1_010_0_110_00011111; // store R2, x1F
        program[4]  = 32'b000000_00_00_11_0_110_1_110_1_001_00011111; // loadi R1, 0x1F
        program[5]  = 32'b000000_00_00_11_0_110_1_110_0_100_00000100; // movi  R4, 0x04
        program[6]  = 32'b000000_00_00_11_0_110_1_110_0_011_00000110; // movi  R3, 0x06 
        program[7]  = 32'b000000_00_00_01_0_011_0_100_0_010_00000000; // add R2, R3, R4,
        program[8]  = 32'b000000_00_00_11_1_110_1_010_0_110_00011111; // store R2, x1F
        program[9]  = 32'b000000_00_00_11_0_110_1_110_1_001_00011111; // loadi R1, 0x1F
  
    end
endmodule
