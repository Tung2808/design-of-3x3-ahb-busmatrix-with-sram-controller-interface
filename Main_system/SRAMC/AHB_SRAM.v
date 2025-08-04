module AHB_SRAM(
    //ahb input signals;
    hclk,
    hrstn,
    hsel,
    htrans,
    hsize,
    hburst,
    hwrite,
    haddr,
    hready_in,
    hwdata,

    //ahb output signals;
    hready_out,
    hresp,
    hrdata
            
);

//input&output define;
input wire hclk;
input wire hrstn;
input wire hsel;
input wire [1:0] htrans;
input wire [2:0] hsize;
input wire [2:0] hburst;
input wire hwrite;
input wire [31:0] haddr;
input wire hready_in;
input wire [31:0] hwdata;
output wire hready_out;
output wire hresp;
output wire [31:0] hrdata;

// sram signals 
  // wire [7:0] sram_q0;
  // wire [7:0] sram_q1;
  // wire [7:0] sram_q2;
  // wire [7:0] sram_q3;
  // wire [3:0] bank0_csn;
  // wire sram_ce_internal;
  wire sram_we_internal;
  wire [12:0] sram_addr_internal;
  wire [31:0] sram_wdata_internal;
  wire [31:0] sram_rdata_internal;
  wire [3:0] sram_csn_internal;
  
//instance 8K*8 sram;
sram_core sram(
.clk(hclk),
// .bank0_csn(bank0_csn),
.sram_csn(sram_csn_internal),
.sram_we(sram_we_internal),
.sram_wdata(sram_wdata_internal),
.sram_addr(sram_addr_internal),


.sram_rdata(sram_rdata_internal)
// .sram_q0(sram_q0),
// .sram_q1(sram_q1),
// .sram_q2(sram_q2),
// .sram_q3(sram_q3)
);

//instance ahb_slave_inf;
AHB_CONTROLLER AHB_CONTROLLER(
    .HCLK(hclk),
    .HRESETn(hrstn),
    .HSEL(hsel),
    .HADDR(haddr),
    .HWRITE(hwrite),
    .HSIZE(hsize),
    .HBURST(hburst),
    .HTRANS(htrans),
    .HREADY(hready_in),
    .HWDATA(hwdata),
    .HREADYOUT(hready_out),
    .HRESP(hresp),
    .HRDATA(hrdata),

    // .bank0_csn(bank0_csn),
    // .sram_q0(sram_q0),
    // .sram_q1(sram_q1),
    // .sram_q2(sram_q2),
    // .sram_q3(sram_q3),
    
      // using for SRAM controller
    .sram_we(sram_we_internal),
    .sram_addr(sram_addr_internal),
    .sram_wdata(sram_wdata_internal),
    .sram_csn(sram_csn_internal),
    .sram_rdata(sram_rdata_internal)
);


endmodule

