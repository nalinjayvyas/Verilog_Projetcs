`timescale 1ns/1ps
module tb_out_mux;

    parameter WIDTH = 4;

    // Inputs
    reg [WIDTH-1:0] sum;
    reg a_eq_b, a_gt_b, a_lt_b;
    reg op_code;

    // Output
    wire [WIDTH-1:0] alu_out;

    // Instantiate the module
    out_mux #(WIDTH) uut (
        .sum(sum),
        .a_eq_b(a_eq_b),
        .a_gt_b(a_gt_b),
        .a_lt_b(a_lt_b),
        .op_code(op_code),
        .alu_out(alu_out)
    );

    initial begin
        $display("Time\top_code\tsum\t> < ==\talu_out");

        // Case 1: opcode = 0 -> sum selected
        sum = 4'b1010; // 10
        a_gt_b = 0; a_lt_b = 0; a_eq_b = 0;
        op_code = 0;
        #10;
        $display("%0t\t%b\t%b\t%b %b %b\t%b", $time, op_code, sum, a_gt_b, a_lt_b, a_eq_b, alu_out);

        // Case 2: opcode = 1 -> comparator flags selected
        sum = 4'b1111; // ignored
        a_gt_b = 1; a_lt_b = 0; a_eq_b = 1;
        op_code = 1;
        #10;
        $display("%0t\t%b\t%b\t%b %b %b\t%b", $time, op_code, sum, a_gt_b, a_lt_b, a_eq_b, alu_out);

        // Case 3: opcode = 1, different flags
        a_gt_b = 0; a_lt_b = 1; a_eq_b = 0;
        sum = 4'b0100;
        #10;
        $display("%0t\t%b\t%b\t%b %b %b\t%b", $time, op_code, sum, a_gt_b, a_lt_b, a_eq_b, alu_out);

        $finish;
    end

endmodule
