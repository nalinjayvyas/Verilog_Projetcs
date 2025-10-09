`timescale 1ns/1ns
module test;
reg  [3:0] a,b ;
reg  a_signed, b_signed;
wire [3:0] a_fmtd, b_fmtd;

input_formatter uut (
    .a(a),
    .b(b),
    .a_signed(a_signed),
    .b_signed(b_signed),
    .a_fmtd(a_fmtd),
    .b_fmtd(b_fmtd)
    );

initial begin 
    a = 4'b0010; b = 4'b0001; a_signed = 0; b_signed = 1; // a = 2 , b = -1 , expected res, b = 1111;
    #80 ;
    a = 4'b0011; b = 4'b0001; a_signed = 1; b_signed = 0; // a = -3 , b = 1 , expected res, a = 1101;
    #80;
    $dumpfile("input_test.vcd");   // waveform file
    $dumpvars(0, test); 
    #300 $finish;
end


endmodule