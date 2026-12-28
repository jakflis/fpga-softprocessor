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
    
    task check(input [7:0] exp_addr, input [7:0] exp_val);
        reg [7:0] value; 
        begin
            value = dut.dmem_unit.data_memory[exp_addr]; 
            if(value !== exp_val) begin
                $display("ERROR: value:%h | exp_val:%h", value, exp_val);
                errors = errors + 1;
            end 
        end
    endtask

    initial begin
        reset();
        repeat (4) @(negedge clk);
        check(8'h1F, 8'h04);
        repeat (5) @(negedge clk);
        check(8'h1F, 8'h0A);
        
        repeat (8) @(negedge clk);
        if(errors == 0) begin
            $display("OK");
        end else begin
            $display("ERRORS: %0d", errors);
        end
        $finish;
    end 
endmodule
