
module MAIN_SYSTEM (

    // Common AHB signals
    HCLK,
    HRESETn,

    // Inputs from master 0
    HSEL0,
    HADDR0,
    HTRANS0,
    HWRITE0,
    HSIZE0,
    HBURST0,
    HPROT0,
    HWDATA0,
    HMASTLOCK0,
    HREADY0,

    // Inputs from master 1
    HSEL1,
    HADDR1,
    HTRANS1,
    HWRITE1,
    HSIZE1,
    HBURST1,
    HPROT1,
    HWDATA1,
    HMASTLOCK1,
    HREADY1,

   // Inputs from master 2
    HSEL2,
    HADDR2,
    HTRANS2,
    HWRITE2,
    HSIZE2,
    HBURST2,
    HPROT2,
    HWDATA2,
    HMASTLOCK2,
    HREADY2,


    // Outputs to master 0
    HRDATA0,
    HREADYOUT0,
    HRESP0,

    // Outputs to master 1
    HRDATA1,
    HREADYOUT1,
    HRESP1,

    // Outputs to master 2
    HRDATA2,
    HREADYOUT2,
    HRESP2

    );


// -----------------------------------------------------------------------------
// Input and Output declarations
// -----------------------------------------------------------------------------

    // Common AHB signals
    input wire         HCLK;            // AHB System Clock
    input wire         HRESETn;         // AHB System Reset

    // Inputs from master 0
    input wire        HSEL0;          // Slave Select
    input wire  [31:0] HADDR0;         // Address bus
    input wire  [1:0] HTRANS0;        // Transfer type
    input wire        HWRITE0;        // Transfer direction
    input wire  [2:0] HSIZE0;         // Transfer size
    input wire   [2:0] HBURST0;        // Burst type
    input wire  [3:0] HPROT0;         // Protection control
    input wire  [31:0] HWDATA0;        // Write data
    input wire        HMASTLOCK0;     // Locked Sequence
    input wire        HREADY0;        // Transfer done

    // Inputs from master 1
    input wire        HSEL1;          // Slave Select
    input wire  [31:0] HADDR1;         // Address bus
    input wire  [1:0] HTRANS1;        // Transfer type
    input wire        HWRITE1;        // Transfer direction
    input wire  [2:0] HSIZE1;         // Transfer size
    input wire   [2:0] HBURST1;        // Burst type
    input wire  [3:0] HPROT1;         // Protection control
    input wire  [31:0] HWDATA1;        // Write data
    input wire        HMASTLOCK1;     // Locked Sequence
    input wire        HREADY1;        // Transfer done


    // Inputs from master 2
    input wire        HSEL2;          // Slave Select
    input wire  [31:0] HADDR2;         // Address bus
    input wire  [1:0] HTRANS2;        // Transfer type
    input wire        HWRITE2;        // Transfer direction
    input wire  [2:0] HSIZE2;         // Transfer size
    input wire   [2:0] HBURST2;        // Burst type
    input wire  [3:0] HPROT2;         // Protection control
    input wire  [31:0] HWDATA2;        // Write data
    input wire        HMASTLOCK2;     // Locked Sequence
    input wire        HREADY2;        // Transfer done

    // Outputs to master 0
    output wire [31:0] HRDATA0;        // Read data bus
    output wire       HREADYOUT0;     // HREADY feedback
    output wire       HRESP0;         // Transfer response

    // Outputs to master 1
    output wire [31:0] HRDATA1;        // Read data bus
    output wire       HREADYOUT1;     // HREADY feedback
    output wire       HRESP1;         // Transfer response


    // Outputs to master 2
    output wire [31:0] HRDATA2;        // Read data bus
    output wire       HREADYOUT2;     // HREADY feedback
    output wire       HRESP2;         // Transfer response

// -----------------------------------------------------------------------------
// Signal declarations
// -----------------------------------------------------------------------------

    // Output Port AHB_SRAM 0
    wire         i_HSELM0;          // Slave Select
    wire  [31:0] i_HADDRM0;         // Address bus
    wire   [1:0] i_HTRANSM0;        // Transfer type
    wire         i_HWRITEM0;        // Transfer direction
    wire   [2:0] i_HSIZEM0;         // Transfer size
    wire   [2:0] i_HBURSTM0;        // Burst type
    wire   [3:0] i_HPROTM0;         // Protection control
    wire  [31:0] i_HWDATAM0;        // Write data
    wire         i_HMASTLOCKM0;     // Locked Sequence
    wire         i_HREADYMUXM0;     // Transfer done

    wire  [31:0] i_HRDATAM0;        // Read data bus
    wire         i_HREADYOUTM0;     // HREADY feedback
    wire         i_HRESPM0;         // Transfer response

    // Output Port AHB_SRAM 1
    wire         i_HSELM1;          // Slave Select
    wire  [31:0] i_HADDRM1;         // Address bus
    wire   [1:0] i_HTRANSM1;        // Transfer type
    wire         i_HWRITEM1;        // Transfer direction
    wire   [2:0] i_HSIZEM1;         // Transfer size
    wire   [2:0] i_HBURSTM1;        // Burst type
    wire   [3:0] i_HPROTM1;         // Protection control
    wire  [31:0] i_HWDATAM1;        // Write data
    wire         i_HMASTLOCKM1;     // Locked Sequence
    wire         i_HREADYMUXM1;     // Transfer done

    wire  [31:0] i_HRDATAM1;        // Read data bus
    wire         i_HREADYOUTM1;     // HREADY feedback
    wire         i_HRESPM1;         // Transfer response

    // Output Port AHB_SRAM 2
    wire         i_HSELM2;          // Slave Select
    wire  [31:0] i_HADDRM2;         // Address bus
    wire   [1:0] i_HTRANSM2;        // Transfer type
    wire         i_HWRITEM2;        // Transfer direction
    wire   [2:0] i_HSIZEM2;         // Transfer size
    wire   [2:0] i_HBURSTM2;        // Burst type
    wire   [3:0] i_HPROTM2;         // Protection control
    wire  [31:0] i_HWDATAM2;        // Write data
    wire         i_HMASTLOCKM2;     // Locked Sequence
    wire         i_HREADYMUXM2;     // Transfer done

    wire  [31:0] i_HRDATAM2;        // Read data bus
    wire         i_HREADYOUTM2;     // HREADY feedback
    wire         i_HRESPM2;         // Transfer response


// -----------------------------------------------------------------------------
// Beginning of main code
// -----------------------------------------------------------------------------

    BusMatrix_3x3 interconnect_matrix_3x3_bus(

            // Common AHB signals
        .HCLK(HCLK),
        .HRESETn(HRESETn),

            // Input port SI0 (inputs from master 0)
        .HSELS0(HSEL0),
        .HADDRS0(HADDR0),
        .HTRANSS0(HTRANS0),
        .HWRITES0(HWRITE0),
        .HSIZES0(HSIZE0),
        .HBURSTS0(HBURST0),
        .HPROTS0(HPROT0),
        .HWDATAS0(HWDATA0),
        .HMASTLOCKS0(HMASTLOCK0),
        .HREADYS0(HREADY0),

            // Input port SI1 (inputs from master 1)
        .HSELS1(HSEL1),
        .HADDRS1(HADDR1),
        .HTRANSS1(HTRANS1),
        .HWRITES1(HWRITE1),
        .HSIZES1(HSIZE1),
        .HBURSTS1(HBURST1),
        .HPROTS1(HPROT1),
        .HWDATAS1(HWDATA1),
        .HMASTLOCKS1(HMASTLOCK1),
        .HREADYS1(HREADY1),

            // Input port SI2 (inputs from master 2)
        .HSELS2(HSEL2),
        .HADDRS2(HADDR2),
        .HTRANSS2(HTRANS2),
        .HWRITES2(HWRITE2),
        .HSIZES2(HSIZE2),
        .HBURSTS2(HBURST2),
        .HPROTS2(HPROT2),
        .HWDATAS2(HWDATA2),
        .HMASTLOCKS2(HMASTLOCK2),
        .HREADYS2(HREADY2),

            // Output port MI0 (inputs from AHB_SRAM 0)
        .HRDATAM0(i_HRDATAM0),
        .HREADYOUTM0(i_HREADYOUTM0),
        .HRESPM0(i_HRESPM0),

            // Output port MI1 (inputs from AHB_SRAM 1)
        .HRDATAM1(i_HRDATAM1),
        .HREADYOUTM1(i_HREADYOUTM1),
        .HRESPM1(i_HRESPM1),

            // Output port MI2 (inputs from AHB_SRAM 2)
        .HRDATAM2(i_HRDATAM2),
        .HREADYOUTM2(i_HREADYOUTM2),
        .HRESPM2(i_HRESPM2),



            // Output port MI0 (outputs to AHB_SRAM 0)
        .HSELM0(i_HSELM0),
        .HADDRM0(i_HADDRM0),
        .HTRANSM0(i_HTRANSM0),
        .HWRITEM0(i_HWRITEM0),
        .HSIZEM0(i_HSIZEM0),
        .HBURSTM0(i_HBURSTM0),
        .HPROTM0(i_HPROTM0),
        .HWDATAM0(i_HWDATAM0),
        .HMASTLOCKM0(i_HMASTLOCKM0),
        .HREADYMUXM0(i_HREADYMUXM0),

            // Output port MI1 (outputs to AHB_SRAM 1)
        .HSELM1(i_HSELM1),
        .HADDRM1(i_HADDRM1),
        .HTRANSM1(i_HTRANSM1),
        .HWRITEM1(i_HWRITEM1),
        .HSIZEM1(i_HSIZEM1),
        .HBURSTM1(i_HBURSTM1),
        .HPROTM1(i_HPROTM1),
        .HWDATAM1(i_HWDATAM1),
        .HMASTLOCKM1(i_HMASTLOCKM1),
        .HREADYMUXM1(i_HREADYMUXM1),

            // Output port MI2 (outputs to AHB_SRAM 2)
        .HSELM2(i_HSELM2),
        .HADDRM2(i_HADDRM2),
        .HTRANSM2(i_HTRANSM2),
        .HWRITEM2(i_HWRITEM2),
        .HSIZEM2(i_HSIZEM2),
        .HBURSTM2(i_HBURSTM2),
        .HPROTM2(i_HPROTM2),
        .HWDATAM2(i_HWDATAM2),
        .HMASTLOCKM2(i_HMASTLOCKM2),
        .HREADYMUXM2(i_HREADYMUXM2),

            // Input port SI0 (outputs to master 0)
        .HRDATAS0(HRDATA0),
        .HREADYOUTS0(HREADYOUT0),
        .HRESPS0(HRESP0),

            // Input port SI1 (outputs to master 1)
        .HRDATAS1(HRDATA1),
        .HREADYOUTS1(HREADYOUT1),
        .HRESPS1(HRESP1),
            // Input port SI2 (outputs to master 2)
        .HRDATAS2(HRDATA2),
        .HREADYOUTS2(HREADYOUT2),
        .HRESPS2(HRESP2)
    );

    AHB_SRAM AHB_SRAM_0(

        .hclk(HCLK),
        .hrstn(HRESETn),

        //ahb input signals;
        .hsel(i_HSELM0),
        .htrans(i_HTRANSM0),
        .hsize(i_HSIZEM0),
        .hburst(i_HBURSTM0),
        .hwrite(i_HWRITEM0),
        .haddr(i_HADDRM0),
        .hready_in(i_HREADYMUXM0),
        .hwdata(i_HWDATAM0),

        //ahb output signals;
        .hready_out(i_HREADYOUTM0),
        .hresp(i_HRESPM0),
        .hrdata(i_HRDATAM0)
            
    );

    AHB_SRAM AHB_SRAM_1(
        
        .hclk(HCLK),
        .hrstn(HRESETn),

        //ahb input signals;
        .hsel(i_HSELM1),
        .htrans(i_HTRANSM1),
        .hsize(i_HSIZEM1),
        .hburst(i_HBURSTM1),
        .hwrite(i_HWRITEM1),
        .haddr(i_HADDRM1),
        .hready_in(i_HREADYMUXM1),
        .hwdata(i_HWDATAM1),

        //ahb output signals;
        .hready_out(i_HREADYOUTM1),
        .hresp(i_HRESPM1),
        .hrdata(i_HRDATAM1)
            
    );    

    AHB_SRAM AHB_SRAM_2(
        
        .hclk(HCLK),
        .hrstn(HRESETn),

        //ahb input signals;
        .hsel(i_HSELM2),
        .htrans(i_HTRANSM2),
        .hsize(i_HSIZEM2),
        .hburst(i_HBURSTM2),
        .hwrite(i_HWRITEM2),
        .haddr(i_HADDRM2),
        .hready_in(i_HREADYMUXM2),
        .hwdata(i_HWDATAM2),

        //ahb output signals;
        .hready_out(i_HREADYOUTM2),
        .hresp(i_HRESPM2),
        .hrdata(i_HRDATAM2)
            
    );   

endmodule

