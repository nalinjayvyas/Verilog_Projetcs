module out_mux #(parameter WIDTH = 4) (
    input [WIDTH -1 : 0] sum,
    input a_eq_b, a_gt_b, a_lt_b,
    input op_code,
    output [WIDTH - 1: 0] alu_out 
);

assign alu_out = (op_code == 0) ? sum : {a_gt_b, a_lt_b, a_eq_b,{(WIDTH-3){1'b0}}}; // ><= in this order cmp flags

endmodule