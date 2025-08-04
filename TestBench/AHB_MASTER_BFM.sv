`timescale 1ns/1ns
module AHB_MASTER_BFM (

    // Common AHB signals
    HCLK,
    HRESETn,

    // AHB Signals
    HSEL,
    HADDR,
    HTRANS,
    HWRITE,
    HSIZE,
    HBURST,
    HPROT,
    HWDATA,
    HMASTLOCK,
    HREADY,

    HRDATA,
    HREADYOUT,
    HRESP

    );

// -----------------------------------------------------------------------------
// Input and Output declarations
// -----------------------------------------------------------------------------

    input         HCLK;            // AHB System Clock
    input         HRESETn;         // AHB System Reset

    // AHB Signals
    output reg         HSEL;          // Slave Select
    output reg  [31:0] HADDR;         // Address bus
    output reg   [1:0] HTRANS;        // Transfer type
    output reg         HWRITE;        // Transfer direction
    output reg   [2:0] HSIZE;         // Transfer size
    output reg   [2:0] HBURST;        // Burst type
    output reg   [3:0] HPROT;         // Protection control
    output reg  [31:0] HWDATA;        // Write data
    output reg         HMASTLOCK;     // Locked Sequence
    output wire         HREADY;        // Transfer done

    input [31:0] HRDATA;        // Read data bus
    input        HREADYOUT;     // HREADY feedback
    input        HRESP;         // Transfer response


   assign HREADY = HREADYOUT;


//----------------------------------------------------------
//RESET
//----------------------------------------------------------
task reset_bfm();
    begin
        HSEL      = 0;
        HADDR     = 32'h0;
        HTRANS    = 2'b00; // IDLE
        HWRITE    = 0;
        HSIZE     = 3'b000;
        HBURST    = 3'b000;
        HPROT     = 4'b0000;
        HWDATA    = 32'h0;
        HMASTLOCK = 0;
    end
endtask

//------------------------------------------------------------
// Task write
//------------------------------------------------------------
task single_write; //Nonseq -> idle
  input  [31:0] address;
  input  [2:0]  size;
  input  [31:0] data;
  begin
  @ (posedge HCLK);
  while (HREADYOUT!=1'b1) @ (posedge HCLK);
  HSEL    <= #1 1'b1;
  HADDR   <= #1 address;
  HPROT   <= #1 4'b0000; //`HPROT_DATA
  HTRANS  <= #1 2'b10;  //`HTRANS_NONSEQ;
  HBURST  <= #1 3'b000; //`HBURST_SINGLE;
  HWRITE  <= #1 1'b1;   //`HWRITE_WRITE;
  case (size)
  0:  HSIZE <= #1 3'b000; //`HSIZE_BYTE;
  1:  HSIZE <= #1 3'b001; //`HSIZE_HWORD;
  2:  HSIZE <= #1 3'b010; //`HSIZE_WORD;
  default: $display($time,, "ERROR: unsupported transfer size: %d-byte", size);
  endcase
  @ (posedge HCLK);
  while (HREADYOUT!=1) @ (posedge HCLK);
  HSEL    <= #1 1'b1;
  HADDR  <= #1 32'b0;
  HPROT  <= #1 4'b0000; //`HPROT_OPCODE
  HTRANS <= #1 2'b0;
  HBURST <= #1 3'b0;
  HWRITE <= #1 1'b0;
  HSIZE  <= #1 3'b0;
  HWDATA <= #1 data;
  @ (posedge HCLK);
  while (HREADYOUT!=1) @ (posedge HCLK);
  if (HRESP!=1'b0) //if (HRESP!=`HRESP_OKAY)
  $display($time,, "ERROR: non OK response write");
  HWDATA <= #1 0;
  @ (posedge HCLK);
  end
endtask


task burst_wrap_write; 
    input  [31:0] start_addr;
    input  [2:0]  size;
    input [31:0] data_write [0:15];
    input  integer beats;   

    reg [2:0] burst;
    reg [31:0] addr;
    reg [31:0] base_addr;
    reg [31:0] wrap_boundary;
    integer i;
    integer j;

    begin
        i = 0;
        j = 0;
        addr = start_addr;
            // Burst incr type 
        if (beats == 4)  burst = 3'b010;
        else if (beats == 8)  burst = 3'b100;
        else if (beats == 16) burst = 3'b110;
        else $display("Error: Unsupported burst length: %0d", beats);

        wrap_boundary = (beats << size); // 4 * 2^size bytes //xác định kích thước của boundary
        base_addr = start_addr & ~(wrap_boundary - 1); // Địa chỉ cơ số căn chỉnh

        fork
            // Address Phase
            begin
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HSEL    <= #1 1'b1;
                    HADDR   <= #1 addr;
                    HPROT   <= #1 4'b0000; //`HPROT_DATA
                    HBURST  <= #1 burst; //`HBURST_SINGLE;
                    HWRITE  <= #1 1'b1;   //`HWRITE_WRITE;
                    HMASTLOCK <= #1 1'b0;
                    HSIZE <= #1 size; 

                    if (i == 0) HTRANS <= #1 2'b10;
                    else HTRANS <= #1 2'b11;

                    i = i + 1;
                    addr = base_addr + ((start_addr + (i << size)) & (wrap_boundary - 1));

                end
                @(posedge HCLK);
                while (HREADYOUT!=1) @ (posedge HCLK);                
                HSEL    <= #1 1'b0;
                HADDR   <= #1 0;
                HPROT   <= #1 4'b0000; 
                HBURST  <= #1 3'b000; 
                HWRITE  <= #1 1'b0;  
                HMASTLOCK <= #1 1'b0;
                HSIZE   <= #1 0; 
                HTRANS <= #1 2'b00;
            end

            // Data Phase 
            begin
                @(posedge HCLK); 
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HWDATA <= #1 data_write[j];
                    j = j + 1;
                end
                @(posedge HCLK);  
                while (HREADYOUT!=1) @ (posedge HCLK);
                HWDATA <= #1 0;
            end
        join

        @(posedge HCLK);
        while (HREADYOUT!=1) @ (posedge HCLK);
        if (HRESP != 1'b0) $display("Burst INCR write failed: HRESP = %b", HRESP);
    end
    endtask


task burst_incr_write; 
    input  [31:0] start_addr;
    input  [2:0]  size;
    input [31:0] data_write [0:15];
    input  integer beats;   

    reg [2:0] burst;
    reg [31:0] addr;
    integer i;
    integer j;

    begin
        i = 0;
        j = 0;
        addr = start_addr;
            // Burst incr type 
        if (beats == 4)  burst = 3'b011;
        else if (beats == 8)  burst = 3'b101;
        else if (beats == 16) burst = 3'b111;
        else $display("Error: Unsupported burst length: %0d", beats);
        fork
            // Address Phase
            begin
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HSEL    <= #1 1'b1;
                    HADDR   <= #1 addr;
                    HPROT   <= #1 4'b0000; //`HPROT_DATA
                    HBURST  <= #1 burst; //`HBURST_SINGLE;
                    HWRITE  <= #1 1'b1;   //`HWRITE_WRITE;
                    HMASTLOCK <= #1 1'b0;
                    HSIZE <= #1 size; 

                    if (i == 0) HTRANS <= #1 2'b10;
                    else HTRANS <= #1 2'b11;

                    i = i + 1;
                    addr = start_addr + (i<<size); 
                end
                @(posedge HCLK);
                while (HREADYOUT!=1) @ (posedge HCLK);                
                HSEL    <= #1 1'b0;
                HADDR   <= #1 0;
                HPROT   <= #1 4'b0000; 
                HBURST  <= #1 3'b000; 
                HWRITE  <= #1 1'b0;  
                HMASTLOCK <= #1 1'b0;
                HSIZE   <= #1 0; 
                HTRANS <= #1 2'b00;
            end

            // Data Phase 
            begin
                @(posedge HCLK); 
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HWDATA <= #1 data_write[j];
                    j = j + 1;
                end
                @(posedge HCLK);  
                while (HREADYOUT!=1) @ (posedge HCLK);
                HWDATA <= #1 0;
            end
        join

        @(posedge HCLK);
        while (HREADYOUT!=1) @ (posedge HCLK);
        if (HRESP != 1'b0) $display("Burst INCR write failed: HRESP = %b", HRESP);
    end
    endtask


//------------------------------------------------------------
// Task read
//------------------------------------------------------------

task single_read; //Nonseq -> idle
  input  [31:0] address;
  input  [2:0]  size;
  output  [31:0] data;
  begin
  @ (posedge HCLK);
  while (HREADYOUT!=1'b1) @ (posedge HCLK);
  HSEL    <= #1 1'b1;
  HADDR   <= #1 address;
  HPROT   <= #1 4'b0000; //`HPROT_DATA
  HTRANS  <= #1 2'b10;  //`HTRANS_NONSEQ;
  HBURST  <= #1 3'b000; //`HBURST_SINGLE;
  HWRITE  <= #1 1'b0;   //`HWRITE_WRITE;
  case (size)
  0:  HSIZE <= #1 3'b000; //`HSIZE_BYTE;
  1:  HSIZE <= #1 3'b001; //`HSIZE_HWORD;
  2:  HSIZE <= #1 3'b010; //`HSIZE_WORD;
  default: $display($time,, "ERROR: unsupported transfer size: %d-byte", size);
  endcase
  @ (posedge HCLK);
  while (HREADYOUT!=1) @ (posedge HCLK);
  HSEL    <= #1 1'b1;
  HADDR  <= #1 32'b0;
  HPROT  <= #1 4'b0000; //`HPROT_OPCODE
  HTRANS <= #1 2'b0;
  HBURST <= #1 3'b0;
  HWRITE <= #1 1'b0;
  HSIZE  <= #1 3'b0;
  @ (posedge HCLK);
  while (HREADYOUT!=1) @ (posedge HCLK);
  data = HRDATA; // must be blocking
  if (HRESP!=1'b0) //if (HRESP!=`HRESP_OKAY)
  $display($time,, "ERROR: non OK response read");
  @ (posedge HCLK);
  end
endtask


task burst_incr_read; 
    input  [31:0] start_addr;
    input  [2:0]  size;
    input [31:0] data_read [0:15];
    input  integer beats; 

    reg [2:0] burst;
    reg [31:0] addr;
    integer i;
    integer j;

    begin
        i = 0;
        j = 0;
        addr = start_addr;
            // Burst incr type 
        if (beats == 4)  burst = 3'b011;
        else if (beats == 8)  burst = 3'b101;
        else if (beats == 16) burst = 3'b111;
        else $display("Error: Unsupported burst length: %0d", beats);

        fork
            // Address Phase
            begin
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HSEL    <= #1 1'b1;
                    HADDR   <= #1 addr;
                    HPROT   <= #1 4'b0000; //`HPROT_DATA
                    HBURST  <= #1 burst; //`HBURST_SINGLE;
                    HWRITE  <= #1 1'b0;   //`HWRITE_READ;
                    HMASTLOCK <= #1 1'b0;
                    HSIZE <= #1 size; 

                    if (i == 0) HTRANS <= #1 2'b10;
                    else HTRANS <= #1 2'b11;

                    i = i + 1;
                    addr = start_addr + (i<<size); 
                end
                @(posedge HCLK);
                while (HREADYOUT!=1) @ (posedge HCLK);                
                HSEL    <= #1 1'b0;
                HADDR   <= #1 0;
                HPROT   <= #1 4'b0000; 
                HBURST  <= #1 3'b000; 
                HWRITE  <= #1 1'b0;  
                HMASTLOCK <= #1 1'b0;
                HSIZE   <= #1 0; 
                HTRANS <= #1 2'b00;
            end

            // Data Phase 
            begin
                @(posedge HCLK); 
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    data_read[j] = HRDATA; // must be blocking
                    j = j + 1;
                end
            end
        join

        @(posedge HCLK);
        while (HREADYOUT!=1) @ (posedge HCLK);
        if (HRESP != 1'b0) $display("Burst INCR write failed: HRESP = %b", HRESP);       
    end
    endtask   


task burst_wrap_read; 
    input  [31:0] start_addr;
    input  [2:0]  size;
    input [31:0] data_read [0:15];
    input  integer beats; 

    reg [2:0] burst;
    reg [31:0] addr;
    reg [31:0] base_addr;
    reg [31:0] wrap_boundary;
    integer i;
    integer j;

    begin
        i = 0;
        j = 0;
        addr = start_addr;
            // Burst incr type 
        if (beats == 4)  burst = 3'b010;
        else if (beats == 8)  burst = 3'b100;
        else if (beats == 16) burst = 3'b110;
        else $display("Error: Unsupported burst length: %0d", beats);

        wrap_boundary = (beats << size); // 4 * 2^size bytes //xác định kích thước của boundary
        base_addr = start_addr & ~(wrap_boundary - 1); // Địa chỉ cơ số căn chỉnh

        fork
            // Address Phase
            begin
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    HSEL    <= #1 1'b1;
                    HADDR   <= #1 addr;
                    HPROT   <= #1 4'b0000; //`HPROT_DATA
                    HBURST  <= #1 burst; //`HBURST_SINGLE;
                    HWRITE  <= #1 1'b0;   //`HWRITE_READ;
                    HMASTLOCK <= #1 1'b0;
                    HSIZE <= #1 size; 

                    if (i == 0) HTRANS <= #1 2'b10;
                    else HTRANS <= #1 2'b11;

                    i = i + 1;
                    addr = base_addr + ((start_addr + (i << size)) & (wrap_boundary - 1));
                end
                @(posedge HCLK);
                while (HREADYOUT!=1) @ (posedge HCLK);                
                HSEL    <= #1 1'b0;
                HADDR   <= #1 0;
                HPROT   <= #1 4'b0000; 
                HBURST  <= #1 3'b000; 
                HWRITE  <= #1 1'b0;  
                HMASTLOCK <= #1 1'b0;
                HSIZE   <= #1 0; 
                HTRANS <= #1 2'b00;
            end

            // Data Phase 
            begin
                @(posedge HCLK); 
                repeat (beats)
                begin
                    @(posedge HCLK);
                    while (HREADYOUT!=1) @ (posedge HCLK);
                    data_read[j] = HRDATA; // must be blocking
                    j = j + 1;
                end
            end
        join

        @(posedge HCLK);
        while (HREADYOUT!=1) @ (posedge HCLK);
        if (HRESP != 1'b0) $display("Burst INCR write failed: HRESP = %b", HRESP);
    end
    endtask  



endmodule 
