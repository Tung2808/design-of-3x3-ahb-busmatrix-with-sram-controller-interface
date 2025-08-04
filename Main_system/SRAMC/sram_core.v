//sram_bank;
//32K = 8k*4;
module sram_core(
    clk,
    sram_csn,
    sram_we,
    sram_wdata,
    sram_addr,
    sram_rdata
    // sram_q0,
    // sram_q1,
    // sram_q2,
    // sram_q3,
 
);

input wire clk;
input wire [3:0] sram_csn;
input wire sram_we;
input wire [31:0] sram_wdata;
input wire [12:0] sram_addr;
// output wire [7:0] sram_q0;
// output wire [7:0] sram_q1;
// output wire [7:0] sram_q2;
// output wire [7:0] sram_q3;
output wire [31:0] sram_rdata;

    wire [7:0] sram_q0;
    wire [7:0] sram_q1;
    wire [7:0] sram_q2;
    wire [7:0] sram_q3;
    
//instance sram_bank0;
sram u0_sram_bist(
    .clk(clk),
    .ce(sram_csn[0]),
    .we(sram_we),
    .addr(sram_addr[12:0]),
    .din(sram_wdata[7:0]),
    .dout(sram_q0)
);
sram u1_sram_bist(
    .clk(clk),
    .ce(sram_csn[1]),
    .we(sram_we),
    .addr(sram_addr[12:0]),
    .din(sram_wdata[15:8]),
    .dout(sram_q1)
);
sram u2_sram_bist(
    .clk(clk),
    .ce(sram_csn[2]),
    .we(sram_we),
    .addr(sram_addr[12:0]),
    .din(sram_wdata[23:16]),
    .dout(sram_q2)
);
sram u3_sram_bist(
    .clk(clk),
    .ce(sram_csn[3]),
    .we(sram_we),
    .addr(sram_addr[12:0]),
    .din(sram_wdata[31:24]),
    .dout(sram_q3)
);

assign sram_rdata = {sram_q3, sram_q2, sram_q1, sram_q0};

endmodule
