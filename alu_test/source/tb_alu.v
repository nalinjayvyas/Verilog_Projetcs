`timescale 1ns/1ps
module tb_alu;

    parameter WIDTH = 4;

    reg [WIDTH-1:0] a, b;
    reg a_signed, b_signed;
    reg op_code;
    wire [WIDTH-1:0] alu_out;
    wire overflow;

    wire [2:0] cmp_flag ;
    assign cmp_flag =  alu_out [WIDTH - 1 : WIDTH - 3] ;

    // Instantiate ALU
    alu #(WIDTH) uut (
        .a(a), .b(b),
        .a_signed(a_signed), .b_signed(b_signed),
        .op_code(op_code),
        .alu_out(alu_out),
        .overflow(overflow)
    );

    // Dump waveform for GTKWave
    initial begin
        $dumpfile("alu_test.vcd");
        $dumpvars(0, tb_alu);   // Dump all signals
        
        
    end

    // Stimulus and display
 initial begin
    $display("-------------------------------------------------------------");
    $display("| Time |   A  |   B  | A_signed | B_signed | OpCode | ALU_Out | Overflow | CMP FLAGS (>,<,=)");
    $display("-------------------------------------------------------------");
    
    // Test 1: Unsigned addition 3 + 2
    a = 4'b0011; b = 4'b0010; a_signed = 0; b_signed = 0; op_code = 0;
    #10;
    $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    // Test 2: Unsigned addition 7 + 2
    a = 4'b0111; b = 4'b0010; a_signed = 0; b_signed = 0; op_code = 0;
    #10;
    $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);          

    // Test 3: Signed addition -3 + 2
    a = 4'b0011; b = 4'b0010; a_signed = 1; b_signed = 0; op_code = 0;
    #10;
   $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    // Test 4: Signed addition -7 + -2 (overflow expected)
    a = 4'b0111; b = 4'b0010; a_signed = 1; b_signed = 1; op_code = 0;
    #10;
    $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    // Test 5: Unsigned comparison 2 < 3
    a = 4'b0010; b = 4'b0011; a_signed = 0; b_signed = 0; op_code = 1;
    #10;
    $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

     // Test 6: Unsigned comparison 4 > 3
    a = 4'b0100; b = 4'b0011; a_signed = 0; b_signed = 0; op_code = 1;
    #10;
    $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    // Test 7: Signed comparison -3 == -3
    a = 4'b0011; b = 4'b0011; a_signed = 1; b_signed = 1; op_code = 1;
    #10;
   $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    // Test 8 : Signed comparision -2 > -3          
    a = 4'b0010; b = 4'b0011; a_signed = 1; b_signed = 1; op_code = 1;
    #10;
   $display("| %4t | %4b | %4b |    %b     |    %b     |   %b    |  %4b   |    %b    |   %3b ", 
              $time, a, b, a_signed, b_signed, op_code, alu_out, overflow, cmp_flag);

    $display("-------------------------------------------------------------");

        $finish;
    end

endmodule
