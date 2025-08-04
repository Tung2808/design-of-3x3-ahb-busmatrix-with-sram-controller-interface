
module sram(
    clk,
    ce,
    we,
    addr,
    din,
    dout
);




parameter mem_depth = 8192;
parameter mem_width = 8;
parameter mem_bitw = 13;

input wire clk;
input wire ce;
input wire we;
input wire [mem_bitw-1:0] addr;
input wire [mem_width-1:0] din;
output reg [mem_width-1:0] dout;

reg [mem_width-1:0] mem[0:mem_depth-1];

// wire  [mem_width-1:0] memreg0;
// wire  [mem_width-1:0] memreg1;
// wire  [mem_width-1:0] memreg2;
// wire  [mem_width-1:0] memreg3;
// wire  [mem_width-1:0] memreg4;
// wire  [mem_width-1:0] memreg5;
// wire  [mem_width-1:0] memreg6;
// wire  [mem_width-1:0] memreg7;


always @(posedge clk) begin
    if (!ce) begin
        if (!we) begin
            mem[addr] <= din;
        end
        else begin
            dout <= mem[addr];
        end
    end          
end

  
// assign memreg0 = mem[0];
// assign memreg1 = mem[1];
// assign memreg2 = mem[2];
// assign memreg3 = mem[3];
// assign memreg4 = mem[4];
// assign memreg5 = mem[5];
// assign memreg6 = mem[6];
// assign memreg7 = mem[7];


endmodule
