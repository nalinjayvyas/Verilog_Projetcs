
module simple_memory #(parameter WIDTH = 4)(
    input clk,
    input we,                 // write enable
    input [WIDTH -1 :0] addr,         // 16 locations => 4-bit address
    input [WIDTH -1 :0] data_in,
    output reg [WIDTH -1 :0] data_out
);

    reg [WIDTH -1 :0] mem [0:15];     // 16 x 8-bit memory

    always @(posedge clk) begin
        if (we)
            mem[addr] <= data_in;  // write
        data_out <= mem[addr];      // read
    end
endmodule
