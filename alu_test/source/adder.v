module adder #(parameter WIDTH = 4)(
    input [WIDTH - 1 :0] a_fmtd, b_fmtd,
    output [WIDTH - 1:0] sum,
    output overflow
);

wire [WIDTH : 0] full_sum; // larger wire size to catch carry out from MSB

assign full_sum = {1'b0, a_fmtd} + {1'b0, b_fmtd};

assign sum = full_sum[WIDTH-1:0];

assign overflow = (a_fmtd[WIDTH-1] == b_fmtd[WIDTH-1]) && (sum[WIDTH-1] != a_fmtd[WIDTH-1]);


endmodule