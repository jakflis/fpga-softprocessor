`timescale 1ns / 1ps

module cputop(
    input wire clk,
    input wire rst,
    input wire [7:0] gpi,
    output wire [7:0] gpo
    );
    
    wire [31:0] instr;
    wire [2:0] d_op, rx_op, ry_op, sp_op;
    wire [1:0] pc_op, alu_op;
    wire imm_op, rd_op, pc_jmp, cmp_res, dmem_we;
    wire [7:0] imm, pc_inc, pc_seq_jmp, pc_addr, sp_write_addr, pc_nxt, dmem_wdata, sp_read_addr, dmem_addr;
    wire [7:0] rx_data, ry_data, alu_res, alu_b, rd_data, dmem_rdata;
    
    assign imm = instr[7:0];
    assign d_op = instr[10:8];
    assign rd_op = instr[11];
    assign ry_op = instr[14:12];
    assign imm_op = instr[15];
    assign rx_op = instr[18:16];
    assign dmem_we = instr[19];
    assign alu_op = instr[21:20];
    assign pc_op = instr[25:24];
    assign sp_op = instr[28:26];
    
    stackpointer sp_unit (
        .clk(clk),
        .rst(rst),
        .sp_op(sp_op),
        .write_addr(sp_write_addr),
        .read_addr(sp_read_addr)
    );
    
    dmem_mux dmem_addr_mux (
        .a(sp_write_addr),
        .b(sp_read_addr),
        .c(alu_res),
        .op(sp_op),
        .out(dmem_addr)
    );
    
    mux dmem_wdata_mux (
        .a(ry_data),
        .b(pc_inc),
        .op(sp_op==3'b011), // SP CALL
        .out(dmem_wdata)
    );
    
    d_mem dmem_unit (
        .address(dmem_addr),
        .clk(clk),
        .we(dmem_we),
        .rst(rst),
        .wdata(dmem_wdata),
        .data(dmem_rdata)
    );
    
    mux rd_mux (
        .a(alu_res),
        .b(dmem_rdata),
        .op(rd_op),
        .out(rd_data)
    );
    
    assign pc_inc = pc_addr + 8'd1;
    mux pc_mux (
        .a(pc_inc),
        .b(alu_res),
        .op(pc_jmp),
        .out(pc_seq_jmp)
    );
    
    mux pc_ret_mux (
        .a(pc_seq_jmp),
        .b(dmem_rdata),
        .op(sp_op == 3'b100), // SP RET
        .out(pc_nxt)
    );
    
    jump jmp_unit (
        .cmp_res(cmp_res),
        .pc_op(pc_op),
        .jmp(pc_jmp)
    );
        
    mux imm_mux (
        .a(ry_data),
        .b(imm),
        .op(imm_op),
        .out(alu_b)
    );
    
    alu alu_unit (
        .a(rx_data),
        .b(alu_b),
        .alu_op(alu_op),
        .alu_res(alu_res),
        .cmp_res(cmp_res)
    );
    
    registers reg_unit (
        .clk(clk),
        .rst(rst),
        .rd_data(rd_data),
        .pc_nxt(pc_nxt),
        .d_op(d_op),
        .rx_op(rx_op),
        .ry_op(ry_op),
        .gpi(gpi),
        .pc_addr(pc_addr),
        .rx_data(rx_data),
        .ry_data(ry_data),
        .gpo(gpo)
    );
    
    i_mem imem_unit (
        .address(pc_addr),
        .data(instr)
    );
    
endmodule