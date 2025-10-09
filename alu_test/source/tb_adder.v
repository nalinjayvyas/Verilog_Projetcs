`timescale 1ns/1ps
module tb_adder;

    reg  [3:0] a_fmtd, b_fmtd;
    wire [3:0] sum;
    wire overflow;

    // Instantiate adder
    adder #(4) uut (
        .a_fmtd(a_fmtd),
        .b_fmtd(b_fmtd),
        .sum(sum),
        .overflow(overflow)
    );

    initial begin
        // Test cases
        $display("Time\t a_fmtd  b_fmtd  sum  overflow");

        // Case 1: 3 + 2 = 5, no overflow
        a_fmtd = 4'b0011; // 3
        b_fmtd = 4'b0010; // 2
        #10 $display("%0t\t %b   %b   %b     %b", $time, a_fmtd, b_fmtd, sum, overflow);

        // Case 2: 7 + 2 = overflow
        a_fmtd = 4'b0111; // 7
        b_fmtd = 4'b0010; // 2
        #10 $display("%0t\t %b   %b   %b     %b", $time, a_fmtd, b_fmtd, sum, overflow);

        // Case 3: -3 + -6 = overflow
        a_fmtd = 4'b1101; // -3 in 2's comp
        b_fmtd = 4'b1010; // -6
        #10 $display("%0t\t %b   %b   %b     %b", $time, a_fmtd, b_fmtd, sum, overflow);

        // Case 4: -2 + 3 = no overflow
        a_fmtd = 4'b1110; // -2
        b_fmtd = 4'b0011; // 3
        #10 $display("%0t\t %b   %b   %b     %b", $time, a_fmtd, b_fmtd, sum, overflow);
    $dumpfile("adder_test.vcd");   // waveform file
    $dumpvars(0, tb_adder); 
    #300 $finish;

    end

endmodule