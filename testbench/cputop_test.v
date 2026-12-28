`timescale 1ns / 1ps

module cputop_test();

    reg clk, rst;
    reg [7:0] gpi;
    wire [7:0] gpo;
    integer errors = 0;
    
    cputop dut (
        .clk(clk),
        .rst(rst),
        .gpi(gpi),
        .gpo(gpo)
    );
    
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    task reset();
        begin
            rst = 1'b1;
            gpi = 8'b0;
            repeat (2) @(negedge clk);
            rst = 1'b0;
        end
    endtask
    
    task check_val(input [7:0] exp_addr, input [7:0] exp_val);
        reg [7:0] value; 
        begin
            value = dut.dmem_unit.data_memory[exp_addr]; 
            if(value !== exp_val) begin
                $display("ERROR: value:%h | exp_val:%h", value, exp_val);
                errors = errors + 1;
            end 
        end
    endtask
    
     task check_sp(input [7:0] exp_sp);
        reg [7:0] act_sp; 
        begin
            act_sp = dut.sp_unit.address; 
            if(act_sp !== exp_sp) begin
                $display("ERROR: act_sp:%h | exp_sp:%h", act_sp, exp_sp);
                errors = errors + 1;
            end 
        end
    endtask

     task check_pc(input [7:0] exp_pc);
        reg [7:0] act_pc; 
        begin
            act_pc = dut.pc_addr; 
            if(act_pc !== exp_pc) begin
                $display("ERROR: act_pc:%h | exp_pc:%h", act_pc, exp_pc);
                errors = errors + 1;
            end 
        end
    endtask
    
    task check_reg(input [2:0] reg_idx, input [7:0] exp_val);
        reg [7:0] act_val;
        begin 
            case (reg_idx)
                3'd0:
                    act_val = dut.reg_unit.r0;
                3'd1:
                    act_val = dut.reg_unit.r1;
                3'd2:
                    act_val = dut.reg_unit.r2;
                3'd3:
                    act_val = dut.reg_unit.r3;
                3'd4:
                    act_val = dut.reg_unit.r4;
                3'd5:
                    act_val = dut.reg_unit.gpi;
                default: begin
                    $display("WRONG REGISTER");
                    errors = errors + 1;
                    disable check_reg;
                end             
            endcase
            if(act_val !== exp_val) begin
                $display("ERROR: act_val:%h | exp_val:%h | reg_idx:%h", act_val, exp_val, reg_idx);
                errors = errors + 1;
            end
        end
    endtask
    
    initial begin
        errors = 0;
        reset();
        
        repeat (4) @(negedge clk);
        check_pc(8'h04);
        check_sp(8'hFD);
        check_val(8'hFF, 8'h0B);
        check_val(8'hFE, 8'h16);
        check_reg(3'd0, 8'h0B);
        check_reg(3'd1, 8'h16);
        
        repeat (2) @(negedge clk);
        check_pc(8'h06);
        check_reg(3'd0, 8'h21);
        check_reg(3'd1, 8'h2C);
        
        repeat (2) @(negedge clk);
        check_pc(8'h08);
        check_sp(8'hFF);
        check_reg(3'd0, 8'h16);
        check_reg(3'd1, 8'h0B);
        
        repeat (6) @(negedge clk);
        check_pc(8'h12);
        check_sp(8'hFC);
        check_val(8'hFF, 8'h0B);
        check_val(8'hFE, 8'h05);
        check_val(8'hFD, 8'h10);
        check_reg(3'd1, 8'h0A);
        check_reg(3'd2, 8'h03);
        
        repeat (5) @(negedge clk);
        check_pc(8'h0C);
        check_sp(8'hFF);
        check_val(8'h1F, 8'h0D);
        check_reg(3'd1, 8'h05);
        check_reg(3'd3, 8'h0D);
        
        repeat (2) @(negedge clk);
        check_pc(8'h0C);
        check_sp(8'hFF);
        check_val(8'h1F, 8'h0D);
        check_reg(3'd1, 8'h05);
        check_reg(3'd3, 8'h0D);
        
        if (errors == 0) begin
            $display("OK");
        end else begin
            $display("ERRORS: %0d", errors);
        end
        $finish;
    end

endmodule
