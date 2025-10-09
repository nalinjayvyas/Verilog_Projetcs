module input_formatter #(parameter WIDTH = 4 )(
				input [WIDTH -1: 0] a,
				input [WIDTH -1: 0] b,
				input a_signed,
				input b_signed,
				output reg [WIDTH -1: 0] a_fmtd,
				output reg [WIDTH -1: 0] b_fmtd
				);

				
always @(*) begin
	if (a_signed) begin 
		a_fmtd = ~a + 1'b1;
	end
	else a_fmtd = a;
    if (b_signed) begin
		b_fmtd = ~b + 1'b1;
	end
    else b_fmtd = b;
end

endmodule