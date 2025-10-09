`timescale 1ns/1ps
module tb_comparator;

    reg [3:0] a_fmtd, b_fmtd;
    reg a_signed, b_signed;
    wire a_gt_b, a_lt_b, a_eq_b;

    comparator #(4) uut (
        .a_fmtd(a_fmtd),
        .b_fmtd(b_fmtd),
        .a_signed(a_signed),
        .b_signed(b_signed),
        .a_gt_b(a_gt_b),
        .a_lt_b(a_lt_b),
        .a_eq_b(a_eq_b)
    );

    initial begin
        $display("Time\ta\tb\ta_signed\tb_signed\t>\t<\t==");

        // Both unsigned
        a_fmtd = 4'b0101; b_fmtd = 4'b0011; a_signed = 0; b_signed = 0; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);

        // Both signed
        a_fmtd = 4'b1101; b_fmtd = 4'b1011; a_signed = 1; b_signed = 1; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);

        // a signed, b unsigned
        a_fmtd = 4'b1110; b_fmtd = 4'b0100; a_signed = 1; b_signed = 0; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);

        // a unsigned, b signed
        a_fmtd = 4'b0110; b_fmtd = 4'b1100; a_signed = 0; b_signed = 1; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);

        // Equality test
        a_fmtd = 4'b0101; b_fmtd = 4'b0101; a_signed = 0; b_signed = 0; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);

        a_fmtd = 4'b1101; b_fmtd = 4'b1101; a_signed = 1; b_signed = 1; #10
        $display("%0t\t%b\t%b\t%b\t\t%b\t\t%b\t%b\t%b", $time, a_fmtd, b_fmtd, a_signed, b_signed, a_gt_b, a_lt_b, a_eq_b);
        
        $finish;
    end

endmodule