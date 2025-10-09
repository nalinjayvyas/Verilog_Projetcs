module comparator #(parameter WIDTH = 4) (
    input [WIDTH -1 :0] a_fmtd,b_fmtd,
    input a_signed, b_signed,
    output reg a_gt_b, a_lt_b, a_eq_b
);

always @(*) begin
        if (a_signed && b_signed) begin
            // Both signed
            a_gt_b = $signed(a_fmtd) > $signed(b_fmtd);
            a_lt_b = $signed(a_fmtd) < $signed(b_fmtd);
            
        end
        else if (!a_signed && !b_signed) begin
            // Both unsigned
            a_gt_b = a_fmtd > b_fmtd;
            a_lt_b = a_fmtd < b_fmtd;
        end
        else if (a_signed && !b_signed) begin
            // a signed, b unsigned
            a_gt_b = (a_fmtd[WIDTH-1]) ? 0 : a_fmtd > b_fmtd; // if a negative, cannot be greater
            a_lt_b = (a_fmtd[WIDTH-1]) ? 1 : a_fmtd < b_fmtd;
        end
        else begin
            // a unsigned, b signed
            a_gt_b = (b_fmtd[WIDTH-1]) ? 1 : a_fmtd > b_fmtd; // if b negative, a > b
            a_lt_b = (b_fmtd[WIDTH-1]) ? 0 : a_fmtd < b_fmtd;
        end

        a_eq_b = (a_fmtd == b_fmtd);
    end
endmodule