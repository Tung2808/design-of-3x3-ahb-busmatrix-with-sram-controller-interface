`timescale 1ns/1ns

module MAIN_SYSTEM_HBFM_TB;

    // Common AHB signals
    reg         HCLK;            // AHB System Clock
    reg         HRESETn;         // AHB System Reset

    // Inputs from master 0
    wire        HSEL0;          // Slave Select
    wire  [31:0] HADDR0;         // Address bus
    wire  [1:0] HTRANS0;        // Transfer type
    wire        HWRITE0;        // Transfer direction
    wire  [2:0] HSIZE0;         // Transfer size
    wire   [2:0] HBURST0;        // Burst type
    wire  [3:0] HPROT0;         // Protection control
    wire  [31:0] HWDATA0;        // Write data
    wire        HMASTLOCK0;     // Locked Sequence
    wire        HREADY0;        // Transfer done

    // Inputs from master 1
    wire        HSEL1;          // Slave Select
    wire  [31:0] HADDR1;         // Address bus
    wire  [1:0] HTRANS1;        // Transfer type
    wire        HWRITE1;        // Transfer direction
    wire  [2:0] HSIZE1;         // Transfer size
    wire   [2:0] HBURST1;        // Burst type
    wire  [3:0] HPROT1;         // Protection control
    wire  [31:0] HWDATA1;        // Write data
    wire        HMASTLOCK1;     // Locked Sequence
    wire        HREADY1;        // Transfer done


    // Inputs from master 2
    wire        HSEL2;          // Slave Select
    wire  [31:0] HADDR2;         // Address bus
    wire  [1:0] HTRANS2;        // Transfer type
    wire        HWRITE2;        // Transfer direction
    wire  [2:0] HSIZE2;         // Transfer size
    wire   [2:0] HBURST2;        // Burst type
    wire  [3:0] HPROT2;         // Protection control
    wire  [31:0] HWDATA2;        // Write data
    wire        HMASTLOCK2;     // Locked Sequence
    wire        HREADY2;        // Transfer done

    // Outputs to master 0
    wire [31:0] HRDATA0;        // Read data bus
    wire       HREADYOUT0;     // HREADY feedback
    wire       HRESP0;         // Transfer response

    // Outputs to master 1
    wire [31:0] HRDATA1;        // Read data bus
    wire       HREADYOUT1;     // HREADY feedback
    wire       HRESP1;         // Transfer response


    // Outputs to master 2
    wire [31:0] HRDATA2;        // Read data bus
    wire       HREADYOUT2;     // HREADY feedback
    wire       HRESP2;         // Transfer response


AHB_MASTER_BFM MASTER_0_BFM (

        // Common AHB signals
    .HCLK(HCLK),
    .HRESETn(HRESETn),

        // AHB Signals
    .HSEL(HSEL0),
    .HADDR(HADDR0),
    .HTRANS(HTRANS0),
    .HWRITE(HWRITE0),
    .HSIZE(HSIZE0),
    .HBURST(HBURST0),
    .HPROT(HPROT0),
    .HWDATA(HWDATA0),
    .HMASTLOCK(HMASTLOCK0),
    .HREADY(HREADY0),

    .HRDATA(HRDATA0),
    .HREADYOUT(HREADYOUT0),
    .HRESP(HRESP0)

);

AHB_MASTER_BFM MASTER_1_BFM (

        // Common AHB signals
    .HCLK(HCLK),
    .HRESETn(HRESETn),

        // AHB Signals
    .HSEL(HSEL1),
    .HADDR(HADDR1),
    .HTRANS(HTRANS1),
    .HWRITE(HWRITE1),
    .HSIZE(HSIZE1),
    .HBURST(HBURST1),
    .HPROT(HPROT1),
    .HWDATA(HWDATA1),
    .HMASTLOCK(HMASTLOCK1),
    .HREADY(HREADY1),

    .HRDATA(HRDATA1),
    .HREADYOUT(HREADYOUT1),
    .HRESP(HRESP1)

);

AHB_MASTER_BFM MASTER_2_BFM (

        // Common AHB signals
    .HCLK(HCLK),
    .HRESETn(HRESETn),

        // AHB Signals
    .HSEL(HSEL2),
    .HADDR(HADDR2),
    .HTRANS(HTRANS2),
    .HWRITE(HWRITE2),
    .HSIZE(HSIZE2),
    .HBURST(HBURST2),
    .HPROT(HPROT2),
    .HWDATA(HWDATA2),
    .HMASTLOCK(HMASTLOCK2),
    .HREADY(HREADY2),

    .HRDATA(HRDATA2),
    .HREADYOUT(HREADYOUT2),
    .HRESP(HRESP2)

);

MAIN_SYSTEM MAIN_SYSTEM_DUT(

    // Common AHB signals
    .HCLK(HCLK),
    .HRESETn(HRESETn),

        // Inputs from master 0
    .HSEL0(HSEL0),
    .HADDR0(HADDR0),
    .HTRANS0(HTRANS0),
    .HWRITE0(HWRITE0),
    .HSIZE0(HSIZE0),
    .HBURST0(HBURST0),
    .HPROT0(HPROT0),
    .HWDATA0(HWDATA0),
    .HMASTLOCK0(HMASTLOCK0),
    .HREADY0(HREADY0),

        // Inputs from master 1
    .HSEL1(HSEL1),
    .HADDR1(HADDR1),
    .HTRANS1(HTRANS1),
    .HWRITE1(HWRITE1),
    .HSIZE1(HSIZE1),
    .HBURST1(HBURST1),
    .HPROT1(HPROT1),
    .HWDATA1(HWDATA1),
    .HMASTLOCK1(HMASTLOCK1),
    .HREADY1(HREADY1),

    // Inputs from master 2
    .HSEL2(HSEL2),
    .HADDR2(HADDR2),
    .HTRANS2(HTRANS2),
    .HWRITE2(HWRITE2),
    .HSIZE2(HSIZE2),
    .HBURST2(HBURST2),
    .HPROT2(HPROT2),
    .HWDATA2(HWDATA2),
    .HMASTLOCK2(HMASTLOCK2),
    .HREADY2(HREADY2),


        // Outputs to master 0
    .HRDATA0(HRDATA0),
    .HREADYOUT0(HREADYOUT0),
    .HRESP0(HRESP0),

        // Outputs to master 1
    .HRDATA1(HRDATA1),
    .HREADYOUT1(HREADYOUT1),
    .HRESP1(HRESP1),

        // Outputs to master 2
    .HRDATA2(HRDATA2),
    .HREADYOUT2(HREADYOUT2),
    .HRESP2(HRESP2)
    );  

 
// generate clock
  initial begin
    HCLK = 0;
    forever #5 HCLK = ~HCLK; // Chu k? 10ns
  end

// using for debug
reg [31:0] read_data0, read_data1, read_data2;

reg [31:0] burst_incr_data_write [0:15];
reg [31:0] burst_incr_data_read [0:15];

reg [31:0] burst_incr_data_write1 [0:15];
reg [31:0] burst_incr_data_read1 [0:15];

reg [31:0] burst_incr_data_write2 [0:15];
reg [31:0] burst_incr_data_read2 [0:15];


reg [31:0] burst_wrap_data_write [0:15];
reg [31:0] burst_wrap_data_read [0:15];


initial begin

    //RESET
    $display("Start reset at Time=%0t",$time);
    HRESETn = 0;
    MASTER_0_BFM.reset_bfm();
    MASTER_1_BFM.reset_bfm();
    MASTER_2_BFM.reset_bfm();
    @(posedge HCLK);
    HRESETn = 1;
    @(posedge HCLK);
    $display("Finish reset at Time=%0t",$time);

// //------------------------------------------------------------------
// //TEST CASE 2: SINGLE TRANSFER OPERATION
// $display("------------------------------------------");
// $display("TEST CASE 2: SINGLE TRANSFER OPERATION");
// $display("------------------------------------------");
// //------------------------------------------------------------------
//     // TC2.1
//     $display("Start at Time=%0t: TC2.1: Single_Write_M0_S0",$time);
//     MASTER_0_BFM.single_write(32'h5000_0010, 3'b010, 32'hDEAD_BEEF);
//     $display("Finish at Time=%0t: TC2.1: Single_Write_M0_S0",$time);

//     // TC2.2
//     $display("Start at Time=%0t: TC2.2: Single_Read_M0_S0",$time);
//     MASTER_0_BFM.single_read(32'h5000_0010, 3'b010, read_data0);
//     $display("Finish at Time=%0t: TC2.1: Single_Read_M0_S0",$time);

//     // TC2.3
//     $display("Start at Time=%0t: TC2.3: Single_Write_Read_M1_S1",$time);
//     MASTER_1_BFM.single_write(32'h8000_0010, 3'b010, 32'hAAAA_AAAA);
//     MASTER_1_BFM.single_read(32'h8000_0010, 3'b010, read_data1);
//     $display("Finish at Time=%0t: TC2.3: Single_Write_Read_M1_S1",$time);

//     // TC2.4
//     $display("Start at Time=%0t: TC2.4: Single_Write_Read_M2_S2",$time);
//     MASTER_2_BFM.single_write(32'hC000_0010, 3'b010, 32'hBBBB_BBBB);
//     MASTER_2_BFM.single_read(32'hC000_0010, 3'b010, read_data2);
//     $display("Finish at Time=%0t: TC2.4: Single_Write_Read_M2_S2",$time);

//     // TC2.5
//     $display("Start at Time=%0t: TC2.5: Single_Write_Read_M0_S1",$time);
//     MASTER_0_BFM.single_write(32'h8000_0010, 3'b010, 32'hCCCC_CCCC);
//     MASTER_0_BFM.single_read(32'h8000_0010, 3'b010, read_data0);
//     $display("Finish at Time=%0t: TC2.5: Single_Write_Read_M0_S1",$time);

//      // TC2.6
//     $display("Start at Time=%0t: TC2.6: Single_Write_Read_M0_S2",$time);
//     MASTER_0_BFM.single_write(32'hC000_0010, 3'b010, 32'hDDDD_DDDD);
//     MASTER_0_BFM.single_read(32'hC000_0010, 3'b010, read_data0);
//     $display("Finish at Time=%0t: TC2.6: Single_Write_Read_M0_S2",$time);   

//     // TC2.7
//     $display("Start at Time=%0t: TC2.7: Single_Write_Read_M1_S0",$time);
//     MASTER_1_BFM.single_write(32'h4000_0010, 3'b010, 32'hEEEE_EEEE);
//     MASTER_1_BFM.single_read(32'h4000_0010, 3'b010, read_data1);
//     $display("Finish at Time=%0t: TC2.7: Single_Write_Read_M1_S0",$time);

//     // TC2.8
//     $display("Start at Time=%0t: TC2.8: Single_Write_Read_M1_S2",$time);
//     MASTER_1_BFM.single_write(32'hC000_0010, 3'b010, 32'hFFFF_FFFF);
//     MASTER_1_BFM.single_read(32'hC000_0010, 3'b010, read_data1);
//     $display("Finish at Time=%0t: TC2.8: Single_Write_Read_M1_S2",$time);

//     // TC2.9
//     $display("Start at Time=%0t: TC2.9: Single_Write_Read_M2_S0",$time);
//     MASTER_2_BFM.single_write(32'h4000_0010, 3'b010, 32'h1234_5678);
//     MASTER_2_BFM.single_read(32'h4000_0010, 3'b010, read_data2);
//     $display("Finish at Time=%0t: TC2.9: Single_Write_Read_M2_S0",$time);


//     // TC2.10
//     $display("Start at Time=%0t: TC2.10: Single_Write_Read_M2_S1",$time);
//     MASTER_2_BFM.single_write(32'h8000_0000, 3'b010, 32'h8765_4321);
//     MASTER_2_BFM.single_read(32'h8000_0000, 3'b010, read_data2);
//     $display("Finish at Time=%0t: TC2.10: Single_Write_Read_M2_S1",$time);

//     // TC2.11
//     $display("Start at Time=%0t: TC2.11: Single_Write_Read_Byte_M0_S0",$time);
//     MASTER_0_BFM.single_write(32'h4000_0000, 3'b000, 32'h0000_00FF);
//     MASTER_0_BFM.single_read(32'h4000_0000, 3'b000, read_data0);
//     $display("Finish at Time=%0t: TC2.11: Single_Write_Read_Byte_M0_S0",$time);

//     // TC2.12
//     $display("Start at Time=%0t: TC2.12: Single_Write_Read_Halfword_M1_S1",$time);
//     MASTER_1_BFM.single_write(32'h8000_0000, 3'b001, 32'h0000_ABCD);
//     MASTER_1_BFM.single_read(32'h8000_0000, 3'b001, read_data1);
//     $display("Finish at Time=%0t: TC2.12: Single_Write_Read_Halfword_M1_S1",$time);

// //------------------------------------------------------------------
// //TEST CASE 3: BURST INCR TRANSFER OPERATION
// $display("------------------------------------------");
// $display("TEST CASE 3: BURST INCR TRANSFER OPERATION");
// $display("------------------------------------------");
// //------------------------------------------------------------------ 


//     // TC3.1
//     burst_incr_data_write[0] = 32'h1111_1111;
//     burst_incr_data_write[1] = 32'h2222_2222;
//     burst_incr_data_write[2] = 32'h3333_3333;
//     burst_incr_data_write[3] = 32'h4444_4444;
//     $display("Start at Time=%0t: TC3.1: Burst_Write_INCR4_M0_S0_word",$time);
//     MASTER_0_BFM.burst_incr_write(32'h4000_0020, 3'b010, burst_incr_data_write, 4);
//     $display("Finish at Time=%0t: TC3.1: Burst_Write_INCR4_M0_S0_word",$time);

//     // TC3.2
//     $display("Start at Time=%0t: TC3.2: Burst_Read_INCR4_M0_S0_word",$time);
//     MASTER_0_BFM.burst_incr_read(32'h4000_0020, 3'b010, burst_incr_data_read, 4);
//     $display("Finish at Time=%0t: TC3.2: Burst_Read_INCR4_M0_S0_word",$time);

//     // TC3.3
//     burst_incr_data_write[0] = 32'h1;
//     burst_incr_data_write[1] = 32'h2;
//     burst_incr_data_write[2] = 32'h3;
//     burst_incr_data_write[3] = 32'h4;
//     burst_incr_data_write[4] = 32'h5;
//     burst_incr_data_write[5] = 32'h6;
//     burst_incr_data_write[6] = 32'h7;
//     burst_incr_data_write[7] = 32'h8;
//     burst_incr_data_write[8] = 32'h9;
   
//     $display("Start at Time=%0t: TC3.3: Burst_Write_INCR8_M1_S1_word",$time);
//     MASTER_1_BFM.burst_incr_write(32'h8000_0020, 3'b010, burst_incr_data_write, 8);
//     $display("Finish at Time=%0t: TC3.3: Burst_Write_INCR8_M1_S1_word",$time);

//     // TC3.3B
//     $display("Start at Time=%0t: TC3.3B: Burst_Read_INCR8_M1_S1_word",$time);
//     MASTER_1_BFM.burst_incr_read(32'h8000_0020, 3'b010, burst_incr_data_read, 8);
//     $display("Finish at Time=%0t: TC3.3B: Burst_Read_INCR8_M1_S1_word",$time);

//     // TC3.4
//     burst_incr_data_write[0] = 32'h1;
//     burst_incr_data_write[1] = 32'h2;
//     burst_incr_data_write[2] = 32'h3;
//     burst_incr_data_write[3] = 32'h4;
//     burst_incr_data_write[4] = 32'h5;
//     burst_incr_data_write[5] = 32'h6;
//     burst_incr_data_write[6] = 32'h7;
//     burst_incr_data_write[7] = 32'h8;
//     burst_incr_data_write[8] = 32'h9;
//     burst_incr_data_write[9] = 32'h10;
//     burst_incr_data_write[10] = 32'h11;
//     burst_incr_data_write[11] = 32'h12;
//     burst_incr_data_write[12] = 32'h13;
//     burst_incr_data_write[13] = 32'h14;
//     burst_incr_data_write[14] = 32'h15;
//     burst_incr_data_write[15] = 32'h16;
//     $display("Start at Time=%0t: TC3.4: Burst_Write_INCR16_M2_S2_word",$time);
//     MASTER_2_BFM.burst_incr_write(32'hC000_0020, 3'b010, burst_incr_data_write, 16);
//     $display("Finish at Time=%0t: TC3.4: Burst_Write_INCR16_M2_S2_word",$time);

//     // TC3.4B
//     $display("Start at Time=%0t: TC3.4B: Burst_Read_INCR16_M2_S2_word",$time);
//     MASTER_2_BFM.burst_incr_read(32'hC000_0020, 3'b010, burst_incr_data_read, 16);
//     $display("Finish at Time=%0t: TC3.4B: Burst_Read_INCR16_M2_S2_word",$time);  

//      // TC3.5
//     burst_incr_data_write[0] = 32'h0000_00AA;
//     burst_incr_data_write[1] = 32'h0000_BB00;
//     burst_incr_data_write[2] = 32'h00CC_0000;
//     burst_incr_data_write[3] = 32'hDD00_0000;
//     $display("Start at Time=%0t: TC3.5: Burst_Write_Read_INCR4_Byte_M0_S2",$time);
//     MASTER_0_BFM.burst_incr_write(32'hC000_0300, 3'b000, burst_incr_data_write, 4);
//     MASTER_0_BFM.burst_incr_read(32'hC000_0300, 3'b000, burst_incr_data_read, 4);
//     $display("Finish at Time=%0t: TC3.5: Burst_Write_Read_INCR4_Byte_M0_S2",$time);   

//      // TC3.6
//     burst_incr_data_write[0] = 32'h0000_1234;
//     burst_incr_data_write[1] = 32'h5678_0000;
//     burst_incr_data_write[2] = 32'h0000_9ABC;
//     burst_incr_data_write[3] = 32'h9DEF_0000;
//     $display("Start at Time=%0t: TC3.6: Burst_Write_Read_INCR4_Halfword_M1_S0",$time);
//     MASTER_1_BFM.burst_incr_write( 32'h4000_0300, 3'b001, burst_incr_data_write, 4);
//     MASTER_1_BFM.burst_incr_read( 32'h4000_0300, 3'b001, burst_incr_data_read, 4);
//     $display("Finish at Time=%0t: TC3.6: Burst_Write_Read_INCR4_Halfword_M1_S0",$time);   

//     // TC3.7
//     burst_incr_data_write[0] = 32'haaaa_bbbb;
//     burst_incr_data_write[1] = 32'hcccc_dddd;
//     burst_incr_data_write[2] = 32'heeee_ffff;
//     burst_incr_data_write[3] = 32'habab_bcbc;
//     burst_incr_data_write[4] = 32'hcdcd_dede;
//     burst_incr_data_write[5] = 32'hefef_eaea;
//     burst_incr_data_write[6] = 32'h1111_2222;
//     burst_incr_data_write[7] = 32'h3333_4444;
//     burst_incr_data_write[8] = 32'h5555_6666;
   
//     $display("Start at Time=%0t: TC3.7: Burst_Write_INCR8_M1_S1_half_word",$time);
//     MASTER_1_BFM.burst_incr_write(32'h8000_0020, 3'b001, burst_incr_data_write, 8);
//     $display("Finish at Time=%0t: TC3.7: Burst_Write_INCR8_M1_S1_half_word",$time);

//     // TC3.7B
//     $display("Start at Time=%0t: TC3.7B: Burst_Read_INCR8_M1_S1_half_word",$time);
//     MASTER_1_BFM.burst_incr_read(32'h8000_0020, 3'b001, burst_incr_data_read, 8);
//     $display("Finish at Time=%0t: TC3.7B: Burst_Read_INCR8_M1_S1_half_word",$time);

//     // TC3.8
//     burst_incr_data_write[0] = $random;
//     burst_incr_data_write[1] = $random;
//     burst_incr_data_write[2] = $random;
//     burst_incr_data_write[3] = $random;
//     burst_incr_data_write[4] = $random;
//     burst_incr_data_write[5] = $random;
//     burst_incr_data_write[6] = $random;
//     burst_incr_data_write[7] = $random;
//     burst_incr_data_write[8] = $random;
//     burst_incr_data_write[9] = $random;
//     burst_incr_data_write[10] = $random;
//     burst_incr_data_write[11] = $random;
//     burst_incr_data_write[12] = $random;
//     burst_incr_data_write[13] = $random;
//     burst_incr_data_write[14] = $random;
//     burst_incr_data_write[15] = $random;
//     $display("Start at Time=%0t: TC3.8: Burst_Write_INCR16_M2_S2_byte",$time);
//     MASTER_2_BFM.burst_incr_write(32'hC000_0020, 3'b000, burst_incr_data_write, 16);
//     $display("Finish at Time=%0t: TC3.8: Burst_Write_INCR16_M2_S2_byte",$time);

//     // TC3.8B
//     $display("Start at Time=%0t: TC3.8B: Burst_Read_INCR16_M2_S2_byte",$time);
//     MASTER_2_BFM.burst_incr_read(32'hC000_0020, 3'b000, burst_incr_data_read, 16);
//     $display("Finish at Time=%0t: TC3.8B: Burst_Read_INCR16_M2_S2_byte",$time);  


// //------------------------------------------------------------------
// //TEST CASE 4: PARALLEL ACCESS SHARED SLAVE 
// $display("------------------------------------------");
// $display("TEST CASE 4: PARALLEL ACCESS SHARED SLAVE ");
// $display("------------------------------------------");
// //------------------------------------------------------------------ 

// // TC4.1
//     burst_incr_data_write[0] = 32'd1;
//     burst_incr_data_write[1] = 32'd2;
//     burst_incr_data_write[2] = 32'd3;
//     burst_incr_data_write[3] = 32'd4;

//     $display("Start at Time=%0t: TC4.1: Arbiter_Conflict_M0_M1_S0",$time);
//     fork

//         begin
//             MASTER_0_BFM.burst_incr_write(32'h4000_0000, 3'b010, burst_incr_data_write, 4);
//         end

//         begin
//             MASTER_1_BFM.burst_incr_write(32'h4000_0010, 3'b010, burst_incr_data_write, 4);
//         end     

//     join
//     $display("Finish at Time=%0t: TC4.1: Arbiter_Conflict_M0_M1_S0",$time);   

// // TC4.2
//     burst_incr_data_write[0] = 32'h0000_000A;
//     burst_incr_data_write[1] = 32'h0000_000B;
//     burst_incr_data_write[2] = 32'h0000_000c;
//     burst_incr_data_write[3] = 32'h0000_000D;


//     $display("Start at Time=%0t: TC4.2: Arbiter_Conflict_M1_M2_S1",$time);
//     fork

//         begin
//             MASTER_1_BFM.burst_incr_write(32'h8000_0000, 3'b010, burst_incr_data_write, 4);
//         end

//         begin
//             MASTER_2_BFM.burst_incr_write(32'h8000_0010, 3'b010, burst_incr_data_write, 4);
//         end     

//     join
//     $display("Finish at Time=%0t: TC4.2: Arbiter_Conflict_M1_M2_S1",$time);   
    
// // TC4.3
//     burst_incr_data_write[0] = 32'h0000_1111;
//     burst_incr_data_write[1] = 32'h0000_2222;
//     burst_incr_data_write[2] = 32'h0000_3333;
//     burst_incr_data_write[3] = 32'h0000_4444;

//     burst_incr_data_write1[0] = 32'h1111_1111;
//     burst_incr_data_write1[1] = 32'h1111_2222;
//     burst_incr_data_write1[2] = 32'h1111_3333;
//     burst_incr_data_write1[3] = 32'h1111_4444;

//     burst_incr_data_write2[0] = 32'h2222_1111;
//     burst_incr_data_write2[1] = 32'h2222_2222;
//     burst_incr_data_write2[2] = 32'h2222_3333;
//     burst_incr_data_write2[3] = 32'h2222_4444;    

//     $display("Start at Time=%0t: TC4.3: Arbiter_Conflict_M0_M1_M2_S2",$time);
//     fork

//         begin
//             MASTER_0_BFM.burst_incr_write(32'hC000_0000, 3'b010, burst_incr_data_write, 4);
//         end

//         begin
//             MASTER_1_BFM.burst_incr_write(32'hC000_0010, 3'b010, burst_incr_data_write1, 4);
//         end  

//         begin
//             MASTER_2_BFM.burst_incr_write(32'hC000_0020, 3'b010, burst_incr_data_write2, 4);
//         end     

//     join

//     fork

//         begin
//             MASTER_0_BFM.burst_incr_read(32'hC000_0000, 3'b010, burst_incr_data_write, 4);
//         end

//         begin
//             MASTER_1_BFM.burst_incr_read(32'hC000_0010, 3'b010, burst_incr_data_write, 4);
//         end  

//         begin
//             MASTER_2_BFM.burst_incr_read(32'hC000_0020, 3'b010, burst_incr_data_write, 4);
//         end      

//     join
//     $display("Finish at Time=%0t: TC4.3: Arbiter_Conflict_M0_M1_M2_S2",$time);      

// //-----------------------------------
// // TEST CASE FOR WRAP
// //--------------------------------------
//     //-------------------------
//     burst_wrap_data_write[0] = 32'h1111_1111;
//     burst_wrap_data_write[1] = 32'h2222_2222;
//     burst_wrap_data_write[2] = 32'h3333_3333;
//     burst_wrap_data_write[3] = 32'h4444_4444;
    
//     //----------------------------

//     // TESTCASE 14: master 0 to slave 2, burst wrap 4, write transfer, 32 bit
//     $display("Start at Time=%0t: TESTCASE 14: master 0 to slave 2, burst wrap 4, write transfer, 32 bit",$time);     
//     MASTER_0_BFM.burst_wrap_write(32'hc000_0044, 3'b010, burst_wrap_data_write, 4);
//     $display("Finish at Time=%0t: TESTCASE 14: master 0 to slave 2, burst wrap 4, write transfer, 32 bit",$time); 

//     // TESTCASE 15: master 0 to slave 2, burst wrap 4, read transfer
//     $display("Start at Time=%0t: TESTCASE 15: master 0 to slave 2, burst wrap 4, read transfer, 32 bit",$time);     
//     MASTER_0_BFM.burst_wrap_read(32'hc000_0044, 3'b010, burst_wrap_data_read, 4);
//     $display("Finish at Time=%0t: TESTCASE 15: master 0 to slave 2, burst wrap 4, read transfer, 32 bit",$time); 

//     //-------------------------
//     burst_wrap_data_write[0] = 32'h1111_1111;
//     burst_wrap_data_write[1] = 32'h2222_2222;
//     burst_wrap_data_write[2] = 32'h3333_3333;
//     burst_wrap_data_write[3] = 32'h4444_4444;
//     burst_wrap_data_write[4] = 32'h5555_5555;
//     burst_wrap_data_write[5] = 32'h6666_6666;
//     burst_wrap_data_write[6] = 32'h7777_7777;
//     burst_wrap_data_write[7] = 32'h8888_8888;
//     burst_wrap_data_write[8] = 32'h9999_9999;
//     burst_wrap_data_write[9] = 32'haaaa_aaaa;
//     burst_wrap_data_write[10] = 32'hbbbb_bbbb;
//     burst_wrap_data_write[11] = 32'hcccc_cccc;
//     burst_wrap_data_write[12] = 32'hdddd_dddd;
//     burst_wrap_data_write[13] = 32'heeee_eeee;
//     burst_wrap_data_write[14] = 32'hffff_ffff;
//     burst_wrap_data_write[15] = 32'h1234_abcd;
//     //----------------------------

//     // TESTCASE 16: master 0 to slave 1, burst wrap 4, write transfer, 16 bit
//     $display("Start at Time=%0t: TESTCASE 16: master 0 to slave 1, burst wrap 16, write transfer, 16 bit",$time);     
//     MASTER_0_BFM.burst_wrap_write(32'h8000_0002, 3'b001, burst_wrap_data_write, 16);
//     $display("Finish at Time=%0t: TESTCASE 16: master 0 to slave 1, burst wrap 16, write transfer, 16 bit",$time); 

//     //  TESTCASE 17: master 0 to slave 1, burst wrap 16, read transfer, 16 bit
//     $display("Start at Time=%0t: TESTCASE 17: master 0 to slave 1, burst wrap 16, read transfer, 16 bit",$time);     
//     MASTER_0_BFM.burst_wrap_read(32'h8000_0002, 3'b001, burst_wrap_data_read, 16);
//     $display("Finish at Time=%0t: TESTCASE 17: master 0 to slave 1, burst wrap 16, read transfer, 16 bit",$time); 



//     //-------------------------
//     burst_incr_data_write[0] = 32'h0000_0011;
//     burst_incr_data_write[1] = 32'h0000_0022;
//     burst_incr_data_write[2] = 32'h0000_0033;
//     burst_incr_data_write[3] = 32'h0000_0044;

//     burst_wrap_data_write[0] = 32'h1111_1111;
//     burst_wrap_data_write[1] = 32'h2222_2222;
//     burst_wrap_data_write[2] = 32'h3333_3333;
//     burst_wrap_data_write[3] = 32'h4444_4444;


//     //----------------------------
// // TEST CASE 18: master 0 incr 4 write, master 1 wrap 4 to slave 2 write, 32 bit
//  $display("Start at Time=%0t: TEST CASE 18: master 0 incr 4 write, master 1 wrap 4 to slave 2 write, 32 bit",$time);
// fork
//         MASTER_0_BFM.burst_incr_write(32'hc000_0040, 3'b010, burst_incr_data_write, 4);
//         MASTER_1_BFM.burst_wrap_write(32'hc000_0020, 3'b010, burst_wrap_data_write, 4);       
// join

//  $display("Start at Time=%0t: TEST CASE 19: master 0 incr 4 read, master 1 wrap 4 to slave 2 read, 32 bit",$time);
// // TEST CASE 19: master 0 incr 4 read, master 1 wrap 4 to slave 2 read, 32 bit
// fork
//         MASTER_0_BFM.burst_incr_read(32'hc000_0040, 3'b010, burst_incr_data_read, 4);
//         MASTER_1_BFM.burst_wrap_read(32'hc000_0020, 3'b010, burst_wrap_data_read, 4);       
// join    


//     // TESTCASE 8: shared slave operaton:  master 0, master 1, master 2 to slave 2 single write transfer, 32 bit
//     $display("Start at Time=%0t:  TESTCASE 8: shared slave operaton:  master 0, master 1, master 2 to slave 2 single write transfer, 32 bit",$time); 
//     fork

//         begin
//             MASTER_0_BFM.single_write(32'hc000_0030, 3'b010, 32'h8000_0002);
//         end

//         begin
//             MASTER_1_BFM.single_write(32'hc000_0034, 3'b010, 32'h8111_0002);
//         end

//         begin
//             MASTER_2_BFM.single_write(32'hc000_0038, 3'b010, 32'h8222_0002);            
//         end

//     join
//     $display("Finish at Time=%0t:  TESTCASE 8: shared slave operaton:  master 0, master 1, master 2 to slave 2 single write transfer, 32 bit",$time); 

//     // TESTCASE 9: shared slave operaton:  master 0, master 1, master 2 to slave 2 single read transfer, 32 bit
//     $display("Start at Time=%0t: TESTCASE 9: shared slave operaton:  master 0, master 1, master 2 to slave 2 single read transfer, 32 bit",$time); 
//     fork

//         begin
//             MASTER_0_BFM.single_read(32'hc000_0030, 3'b010, read_data0);
//         end

//         begin
//             MASTER_1_BFM.single_read(32'hc000_0034, 3'b010, read_data1);
//         end

//         begin
//             MASTER_2_BFM.single_read(32'hc000_0038, 3'b010, read_data2);            
//         end
//     join

// //--------------------------------
// //------TESTCASE FOR REPORT-------
// $display("TESTCASE FOR REPORT");
// //--------------------------------

// // testcase for default slave 
//     $display("Start at Time=%0t: Testcase for default slave ",$time);
//     MASTER_0_BFM.single_write(32'h0000_0004, 3'b010, 32'h1234_5678);
//     $display("Finish at Time=%0t: Testcase for default slave",$time);

//     $display("Start at Time=%0t: Testcase_1: Single_Write_Read_M0_S0",$time);
//     MASTER_0_BFM.single_write(32'h4000_0004, 3'b010, 32'h1234_5678);
//     MASTER_0_BFM.single_read(32'h4000_0004, 3'b010, read_data1);
//     $display("Finish at Time=%0t: Testcase_1: Single_Write_Read_M0_S0",$time);


//     $display("Start at Time=%0t:  TESTCASE_2: shared slave operaton:  master 0, master 1, master 2 to slave 2 single write transfer, 1 byte",$time); 
//     fork

//         begin
//             MASTER_0_BFM.single_write(32'hc000_0000, 3'b000, 32'h0000_0012);
//         end

//         begin
//             MASTER_1_BFM.single_write(32'hc000_000C, 3'b000, 32'h0000_0034);
//         end

//         begin
//             MASTER_2_BFM.single_write(32'hc000_0004, 3'b000, 32'h0000_0056);            
//         end

//     join

//     fork

//         begin
//             MASTER_0_BFM.single_read(32'hc000_0000, 3'b000, read_data0);
//         end

//         begin
//             MASTER_1_BFM.single_read(32'hc000_000C, 3'b000, read_data1);
//         end

//         begin
//             MASTER_2_BFM.single_read(32'hc000_0004, 3'b000, read_data2);            
//         end
//     join
//     $display("Finish at Time=%0t:  TESTCASE 2: shared slave operaton:  master 0, master 1, master 2 to slave 2 single write transfer, 1 byte",$time); 



//     burst_incr_data_write[0] = $random;
//     burst_incr_data_write[1] = $random;
//     burst_incr_data_write[2] = $random;
//     burst_incr_data_write[3] = $random;

//     burst_wrap_data_write[0] = $random;
//     burst_wrap_data_write[1] = $random;
//     burst_wrap_data_write[2] = $random;
//     burst_wrap_data_write[3] = $random;

//  $display("----------------------------------------");
//  $display("Start at Time=%0t: TEST CASE 3",$time);
//  $display("----------------------------------------");

// $display("Start at Time=%0t:  master 0 incr4, master 1 wrap4 to slave 1 single write transfer, word",$time); 
// fork
//         MASTER_0_BFM.burst_incr_write(32'hA000_0000, 3'b010, burst_incr_data_write, 4);
//         MASTER_1_BFM.burst_wrap_write(32'hB000_0038, 3'b010, burst_wrap_data_write, 4);       
// join

// $display("Start at Time=%0t:  master 1 incr4, master 2 wrap4 to slave 1 single read transfer, word",$time); 
// fork
//         MASTER_1_BFM.burst_incr_read(32'hA000_0000, 3'b010, burst_incr_data_read, 4);
//         MASTER_2_BFM.burst_wrap_read(32'hB000_0038, 3'b010, burst_wrap_data_read, 4);       
// join   

//  $display("----------------------------------------");
//  $display("Finish at Time=%0t: TEST CASE 3",$time);
//  $display("----------------------------------------");

//     burst_incr_data_write[0] = $random;
//     burst_incr_data_write[1] = $random;
//     burst_incr_data_write[2] = $random;
//     burst_incr_data_write[3] = $random;

//     burst_wrap_data_write[0] = $random;
//     burst_wrap_data_write[1] = $random;
//     burst_wrap_data_write[2] = $random;
//     burst_wrap_data_write[3] = $random;
//     burst_wrap_data_write[4] = $random;
//     burst_wrap_data_write[5] = $random;
//     burst_wrap_data_write[6] = $random;
//     burst_wrap_data_write[7] = $random;

//  $display("Start at Time=%0t: TEST CASE 4: master 0 wrap8 write/read transfer to slave 2, master 2 incr4 write/read transfer to slave 0, word",$time);
// fork
//     begin
//         MASTER_0_BFM.burst_wrap_write(32'he000_0034, 3'b010, burst_wrap_data_write, 8);
//         MASTER_0_BFM.burst_wrap_read(32'he000_0034, 3'b010, burst_wrap_data_read, 8);         
//     end      

//     begin
//         MASTER_2_BFM.burst_incr_write(32'h6000_0038, 3'b010, burst_incr_data_write, 4);       
//         MASTER_2_BFM.burst_incr_read(32'h6000_0038, 3'b010, burst_incr_data_read, 4);   
//     end

// join
//  $display("Finish at Time=%0t:TEST CASE 4: master 0 wrap8 write/read transfer to slave 2, master 2 incr4 write/read transfer to slave 0, word, word",$time);

//---------------------
// backup testcase
//--------------------

// M0_S0_INCR16_HALF_WORD
    burst_incr_data_write[0] = 32'hadfe_aaaa;
    burst_incr_data_write[1] = 32'hbbbb_9020;
    burst_incr_data_write[2] = 32'h4029_cccc;
    burst_incr_data_write[3] = 32'hdddd_2194;
    burst_incr_data_write[4] = 32'h2381_eeee;
    burst_incr_data_write[5] = 32'hffff_2618;
    burst_incr_data_write[6] = 32'h2819_1111;
    burst_incr_data_write[7] = 32'h2222_2371;
    burst_incr_data_write[8] = 32'h1839_3333;
    burst_incr_data_write[9] = 32'h4444_adfc;
    burst_incr_data_write[10] = 32'h00aa_5555;
    burst_incr_data_write[11] = 32'h6666_8243;
    burst_incr_data_write[12] = 32'h0098_7777;
    burst_incr_data_write[13] = 32'H8888_0eaf;
    burst_incr_data_write[14] = 32'h9201_9999;
    burst_incr_data_write[15] = 32'h1f1f_3810;
   
    $display("Start at Time=%0t: TC1: Burst_Write_INCR16_M0_S0_half_word",$time);
    MASTER_0_BFM.burst_incr_write(32'h4000_0020, 3'b001, burst_incr_data_write, 16);
    $display("Finish at Time=%0t: TC1: Burst_Write_INCR16_M0_S0_half_word",$time);

    // TC3.7B
    $display("Start at Time=%0t: TC1B: Burst_Read_INCR16_M0_S0_half_word",$time);
    MASTER_0_BFM.burst_incr_read(32'h4000_0020, 3'b001, burst_incr_data_read, 16);
    $display("Finish at Time=%0t: TC1B: Burst_Read_INCR16_M0_S0_half_word",$time);

// M1_S2_WRAP16_BYTE
    burst_wrap_data_write[0] = $random;
    burst_wrap_data_write[1] = $random;
    burst_wrap_data_write[2] = $random;
    burst_wrap_data_write[3] = $random;
    burst_wrap_data_write[4] = $random;
    burst_wrap_data_write[5] = $random;
    burst_wrap_data_write[6] = $random;
    burst_wrap_data_write[7] = $random;
    burst_wrap_data_write[8] = $random;
    burst_wrap_data_write[9] = $random;
    burst_wrap_data_write[10] = $random;
    burst_wrap_data_write[11] = $random;
    burst_wrap_data_write[12] = $random;
    burst_wrap_data_write[13] = $random;
    burst_wrap_data_write[14] = $random;
    burst_wrap_data_write[15] = $random;
   
    $display("Start at Time=%0t: TC2: Burst_Write_WRAP16_M1_S2_byte",$time);
    MASTER_1_BFM.burst_wrap_write(32'hC000_0024, 3'b000, burst_wrap_data_write, 16);
    $display("Finish at Time=%0t: TC2: Burst_Write_INCR16_M1_S2_byte",$time);

    // TC3.7B
    $display("Start at Time=%0t: TC2B: Burst_Read_WRAP16_M1_S2_byte",$time);
    MASTER_1_BFM.burst_wrap_read(32'hC000_0024, 3'b000, burst_wrap_data_read, 16);
    $display("Finish at Time=%0t: TC2B: Burst_Read_WRAP16_M1_S2_byte",$time);

// TC4.3
    burst_incr_data_write[0] = 32'h0000_1111;
    burst_incr_data_write[1] = 32'h0000_2222;
    burst_incr_data_write[2] = 32'h0000_3333;
    burst_incr_data_write[3] = 32'h0000_4444;

    burst_incr_data_write1[0] = 32'h1111_1111;
    burst_incr_data_write1[1] = 32'h1111_2222;
    burst_incr_data_write1[2] = 32'h1111_3333;
    burst_incr_data_write1[3] = 32'h1111_4444;

    burst_incr_data_write2[0] = 32'h2222_1111;
    burst_incr_data_write2[1] = 32'h2222_2222;
    burst_incr_data_write2[2] = 32'h2222_3333;
    burst_incr_data_write2[3] = 32'h2222_4444;    

    $display("Start at Time=%0t: TC4.3: Arbiter_Conflict_M0_M1_M2_S2",$time);
    fork

        begin
            MASTER_0_BFM.burst_incr_write(32'hC000_0000, 3'b010, burst_incr_data_write, 4);
        end

        begin
            MASTER_1_BFM.burst_incr_write(32'hC000_0010, 3'b010, burst_incr_data_write1, 4);
        end  

        begin
            MASTER_2_BFM.burst_incr_write(32'hC000_0020, 3'b010, burst_incr_data_write2, 4);
        end     

    join

    fork

        begin
            MASTER_0_BFM.burst_incr_read(32'hC000_0000, 3'b010, burst_incr_data_write, 4);
        end

        begin
            MASTER_1_BFM.burst_incr_read(32'hC000_0010, 3'b010, burst_incr_data_write, 4);
        end  

        begin
            MASTER_2_BFM.burst_incr_read(32'hC000_0020, 3'b010, burst_incr_data_write, 4);
        end      

    join
    $display("Finish at Time=%0t: TC4.3: Arbiter_Conflict_M0_M1_M2_S2",$time);    

end
endmodule