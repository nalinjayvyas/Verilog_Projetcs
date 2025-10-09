module alu #(parameter WIDTH = 4)(
    input op_code,
    input [WIDTH - 1:0] a, b,
    input a_signed, b_signed,
    output overflow,
    output [WIDTH -1:0] alu_out
    );

wire [WIDTH-1 :0] a_fmtd, b_fmtd, sum;
wire a_gt_b, a_lt_b, a_eq_b;

    input_formatter #(WIDTH) formatter_inst (.a(a), .b(b), 
    .a_signed(a_signed), .b_signed(b_signed), .a_fmtd(a_fmtd), .b_fmtd(b_fmtd));
    
    adder #(WIDTH) adder_inst (.a_fmtd(a_fmtd), .b_fmtd(b_fmtd), .sum(sum), .overflow(overflow));
    
    comparator #(WIDTH) cmp_inst (.a_fmtd(a_fmtd), .b_fmtd(b_fmtd), 
    .a_signed(a_signed), .b_signed(b_signed), .a_gt_b(a_gt_b), .a_lt_b(a_lt_b), .a_eq_b(a_eq_b));
    
    out_mux #(WIDTH) mux_inst (.sum(sum), .a_gt_b(a_gt_b), 
    .a_lt_b(a_lt_b), .a_eq_b(a_eq_b), .op_code(op_code), .alu_out(alu_out));

endmodule