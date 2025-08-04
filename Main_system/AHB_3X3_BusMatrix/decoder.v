// module decoder (

//     // Common AHB signals
//     HCLK,
//     HRESETn,

//     // Signals from the Input stage
//     HREADYS,
//     sel_dec,
//     decode_addr_dec,
//     trans_dec,

//     // Bus-switch output 0
//     active_dec0,
//     readyout_dec0,
//     resp_dec0,
//     rdata_dec0,

//     // Bus-switch output 1
//     active_dec1,
//     readyout_dec1,
//     resp_dec1,
//     rdata_dec1,

//     // Bus-switch output 2
//     active_dec2,
//     readyout_dec2,
//     resp_dec2,
//     rdata_dec2,
//     // Output port selection signals
//     sel_dec0,
//     sel_dec1,
//     sel_dec2,

//     // Selected Output port data and control signals
//     active_dec,
//     HREADYOUTS,
//     HRESPS,
//     HRDATAS

//     );


// // -----------------------------------------------------------------------------
// // Input and Output declarations
// // -----------------------------------------------------------------------------

//     // Common AHB signals
//     input         HCLK;           // AHB System Clock
//     input         HRESETn;        // AHB System Reset

//     // Signals from the Input stage
//     input         HREADYS;        // Transfer done
//     input         sel_dec;            // HSEL input
//     input [31:30] decode_addr_dec;     // HADDR decoder input
//     input   [1:0] trans_dec;          // Input port HTRANS signal

//     // Bus-switch output MI0
//     input         active_dec0;        // Output stage MI0 active_dec signal
//     input         readyout_dec0;      // HREADYOUT input
//     input         resp_dec0;          // HRESP input
//     input  [31:0] rdata_dec0;         // HRDATA input

//     // Bus-switch output MI1
//     input         active_dec1;        // Output stage MI1 active_dec signal
//     input         readyout_dec1;      // HREADYOUT input
//     input         resp_dec1;          // HRESP input
//     input  [31:0] rdata_dec1;         // HRDATA input

//     // Bus-switch output MI2
//     input         active_dec2;        // Output stage MI2 active_dec signal
//     input         readyout_dec2;      // HREADYOUT input
//     input         resp_dec2;          // HRESP input
//     input  [31:0] rdata_dec2;         // HRDATA input

//     // Output port selection signals
//     output        sel_dec0;           // HSEL output
//     output        sel_dec1;           // HSEL output
//     output        sel_dec2;           // HSEL output

//     // Selected Output port data and control signals
//     output        active_dec;         // Combinatorial active_dec O/P
//     output        HREADYOUTS;     // HREADY feedback output
//     output        HRESPS;         // Transfer response
//     output [31:0] HRDATAS;        // Read Data


// // -----------------------------------------------------------------------------
// // Wire declarations
// // -----------------------------------------------------------------------------

//     // Common AHB signals
//     wire          HCLK;            // AHB System Clock
//     wire          HRESETn;         // AHB System Reset
//     // Internal address remapping control

//     // Signals from the Input stage
//     wire          HREADYS;         // Transfer done
//     wire          sel_dec;             // HSEL input
//     wire  [31:30] decode_addr_dec;      // HADDR input
//     wire    [1:0] trans_dec;           // Input port HTRANS signal

//     // Bus-switch output MI0
//     wire          active_dec0;         // active_dec signal
//     wire          readyout_dec0;       // HREADYOUT input
//     wire          resp_dec0;           // HRESP input
//     reg           sel_dec0;            // HSEL output

//     // Bus-switch output MI1
//     wire          active_dec1;         // active_dec signal
//     wire          readyout_dec1;       // HREADYOUT input
//     wire          resp_dec1;           // HRESP input
//     reg           sel_dec1;            // HSEL output

//     // Bus-switch output MI2
//     wire          active_dec2;         // active_dec signal
//     wire          readyout_dec2;       // HREADYOUT input
//     wire          resp_dec2;           // HRESP input
//     reg           sel_dec2;            // HSEL output


// // -----------------------------------------------------------------------------
// // Signal declarations
// // -----------------------------------------------------------------------------

//     // Selected Output port data and control signals
//     reg           active_dec;          // Combinatorial active_dec O/P signal
//     reg           HREADYOUTS;      // Combinatorial HREADYOUT signal
//     reg           HRESPS;          // Combinatorial HRESPS signal
//     reg    [31:0] HRDATAS;         // Read data bus

//     reg     [1:0] addr_out_port;     // Address output ports
//     reg     [1:0] data_out_port;     // Data output ports


// // -----------------------------------------------------------------------------
// // Beginning of main code
// // -----------------------------------------------------------------------------

// //------------------------------------------------------------------------------
// // Address phase signals
// //------------------------------------------------------------------------------

// // The address decode is done in two stages. This is so that the address
// //  decode occurs in only one process, p_addr_out_portComb, and then the select
// //  signal is factored in.
// //
// always @ (decode_addr_dec or trans_dec or data_out_port)
//   begin : p_addr_out_port_comb
//     if ( (decode_addr_dec == 2'b01) | ((data_out_port == 2'b01) & (trans_dec == 2'b00)) ) 
//       addr_out_port = 2'b01;  // MI0
//     else  if ( (decode_addr_dec == 2'b10) | ((data_out_port == 2'b10) & (trans_dec == 2'b00)) )  
//       addr_out_port = 2'b10;  // MI1
//     else  if ( (decode_addr_dec == 2'b11) | ((data_out_port == 2'b11) & (trans_dec == 2'b00)) )  
//       addr_out_port = 2'b11;  // MI2
//     else
//       addr_out_port = 2'b00;   // Select the default slave     
//   end // block: p_addr_out_port_comb

//   // Select signal decode
//   always @ (sel_dec or addr_out_port)
//     begin : p_sel_comb
//       sel_dec0 = 1'b0;
//       sel_dec1 = 1'b0;
//       sel_dec2 = 1'b0;

//       if (sel_dec)
//         case (addr_out_port)
//           2'b01 : sel_dec0 = 1'b1;
//           2'b10 : sel_dec1 = 1'b1;
//           2'b11 : sel_dec2 = 1'b1;
//           default : begin
//             sel_dec0 = 1'bx;
//             sel_dec1 = 1'bx;
//             sel_dec2 = 1'bx;
//           end
//         endcase // case(addr_out_port)
//     end // block: p_sel_comb

// // The decoder selects the appropriate active_dec signal depending on which
// //  output stage is required for the transfer.
//   always @ (
//              active_dec0 or
//              active_dec1 or
//              active_dec2 or
//              addr_out_port
//            )
//     begin : p_active_comb
//       case (addr_out_port)
//         2'b01 : active_dec = active_dec0;
//         2'b10 : active_dec = active_dec1;
//         2'b11 : active_dec = active_dec2;
//         default : active_dec = 1'bx;
//       endcase // case(addr_out_port)
//     end // block: p_active_comb


// //------------------------------------------------------------------------------
// // Data phase signals
// //------------------------------------------------------------------------------

// // The data_out_port needs to be updated when HREADY from the input stage is high.
// //  Note: HREADY must be used, not HREADYOUT, because there are occaisions
// //  (namely when the holding register gets loaded) when HREADYOUT may be low
// //  but HREADY is high, and in this case it is important that the data_out_port
// //  gets updated.

//   always @ (negedge HRESETn or posedge HCLK)
//     begin : p_data_out_port_seq
//       if (~HRESETn)
//         data_out_port <= 2'b00;
//       else
//         if (HREADYS)
//           data_out_port <= addr_out_port;
//     end // block: p_data_out_port_seq

//   // HREADYOUTS output decode
//   always @ (
//              readyout_dec0 or
//              readyout_dec1 or
//              readyout_dec2 or
//              data_out_port
//            )
//   begin : p_ready_comb
//     case (data_out_port)
//         2'b01 : HREADYOUTS = readyout_dec0;
//         2'b10 : HREADYOUTS = readyout_dec1;
//         2'b11 : HREADYOUTS = readyout_dec2;
//       default : HREADYOUTS = 1'bx;
//     endcase // case(data_out_port)
//   end // block: p_ready_comb

//   // HRESPS output decode
//   always @ (
//              resp_dec0 or
//              resp_dec1 or
//              resp_dec2 or
//              data_out_port
//            )
//   begin : p_resp_comb
//     case (data_out_port)
//         2'b01 : HRESPS = resp_dec0;
//         2'b10 : HRESPS = resp_dec1;
//         2'b11 : HRESPS = resp_dec2;
//       default : HRESPS = 1'bx;
//     endcase // case (data_out_port)
//   end // block: p_resp_comb

//   // HRDATAS output decode
//   always @ (
//              rdata_dec0 or
//              rdata_dec1 or
//              rdata_dec2 or
//              data_out_port
//            )
//   begin : p_rdata_comb
//     case (data_out_port)
//         2'b01 : begin
//           if (active_dec0)
//             HRDATAS = rdata_dec0;
//           else
//             HRDATAS = {32{1'bx}}; // Default value when not active
//         end 
//         2'b10 : begin
//           if (active_dec1)
//             HRDATAS = rdata_dec1;
//           else
//             HRDATAS = {32{1'bx}}; // Default value when not active
//         end
//         2'b11 : begin
//           if (active_dec2)
//             HRDATAS = rdata_dec2;
//           else
//             HRDATAS = {32{1'bx}}; // Default value when not active
//         end
//       default : HRDATAS = {32{1'bx}};
//     endcase // case (data_out_port)
//   end // block: p_rdata_comb


// endmodule

// // --================================= End ===================================--


//------------------------------------------------
// DECODER HAVE DEFAULT SLAVE
//------------------------------------------------
module decoder (

    // Common AHB signals
    HCLK,
    HRESETn,

    // Signals from the Input stage
    HREADYS,
    sel_dec,
    decode_addr_dec,
    trans_dec,

    // Bus-switch output 0
    active_dec0,
    readyout_dec0,
    resp_dec0,
    rdata_dec0,

    // Bus-switch output 1
    active_dec1,
    readyout_dec1,
    resp_dec1,
    rdata_dec1,

    // Bus-switch output 2
    active_dec2,
    readyout_dec2,
    resp_dec2,
    rdata_dec2,
    // Output port selection signals
    sel_dec0,
    sel_dec1,
    sel_dec2,

    // Selected Output port data and control signals
    active_dec,
    HREADYOUTS,
    HRESPS,
    HRDATAS

    );


// -----------------------------------------------------------------------------
// Input and Output declarations
// -----------------------------------------------------------------------------

    // Common AHB signals
    input         HCLK;           // AHB System Clock
    input         HRESETn;        // AHB System Reset

    // Signals from the Input stage
    input         HREADYS;        // Transfer done
    input         sel_dec;            // HSEL input
    input [31:30] decode_addr_dec;     // HADDR decoder input
    input   [1:0] trans_dec;          // Input port HTRANS signal

    // Bus-switch output MI0
    input         active_dec0;        // Output stage MI0 active_dec signal
    input         readyout_dec0;      // HREADYOUT input
    input         resp_dec0;          // HRESP input
    input  [31:0] rdata_dec0;         // HRDATA input

    // Bus-switch output MI1
    input         active_dec1;        // Output stage MI1 active_dec signal
    input         readyout_dec1;      // HREADYOUT input
    input         resp_dec1;          // HRESP input
    input  [31:0] rdata_dec1;         // HRDATA input

    // Bus-switch output MI2
    input         active_dec2;        // Output stage MI2 active_dec signal
    input         readyout_dec2;      // HREADYOUT input
    input         resp_dec2;          // HRESP input
    input  [31:0] rdata_dec2;         // HRDATA input

    // Output port selection signals
    output        sel_dec0;           // HSEL output
    output        sel_dec1;           // HSEL output
    output        sel_dec2;           // HSEL output

    // Selected Output port data and control signals
    output        active_dec;         // Combinatorial active_dec O/P
    output        HREADYOUTS;     // HREADY feedback output
    output        HRESPS;         // Transfer response
    output [31:0] HRDATAS;        // Read Data


// -----------------------------------------------------------------------------
// Wire declarations
// -----------------------------------------------------------------------------

    // Common AHB signals
    wire          HCLK;            // AHB System Clock
    wire          HRESETn;         // AHB System Reset
    // Internal address remapping control

    // Signals from the Input stage
    wire          HREADYS;         // Transfer done
    wire          sel_dec;             // HSEL input
    wire  [31:30] decode_addr_dec;      // HADDR input
    wire    [1:0] trans_dec;           // Input port HTRANS signal

    // Bus-switch output MI0
    wire          active_dec0;         // active_dec signal
    wire          readyout_dec0;       // HREADYOUT input
    wire          resp_dec0;           // HRESP input
    reg           sel_dec0;            // HSEL output

    // Bus-switch output MI1
    wire          active_dec1;         // active_dec signal
    wire          readyout_dec1;       // HREADYOUT input
    wire          resp_dec1;           // HRESP input
    reg           sel_dec1;            // HSEL output

    // Bus-switch output MI2
    wire          active_dec2;         // active_dec signal
    wire          readyout_dec2;       // HREADYOUT input
    wire          resp_dec2;           // HRESP input
    reg           sel_dec2;            // HSEL output


// -----------------------------------------------------------------------------
// Signal declarations
// -----------------------------------------------------------------------------

    // Selected Output port data and control signals
    reg           active_dec;          // Combinatorial active_dec O/P signal
    reg           HREADYOUTS;      // Combinatorial HREADYOUT signal
    reg           HRESPS;          // Combinatorial HRESPS signal
    reg    [31:0] HRDATAS;         // Read data bus

    reg     [1:0] addr_out_port;     // Address output ports
    reg     [1:0] data_out_port;     // Data output ports


    // Default slave signals
    reg           sel_default_slave;       // HSEL signal
    wire          readyout_default_slave;  // HREADYOUT signal
    wire          resp_default_slave;      // Combinatorial HRESPS signal


// -----------------------------------------------------------------------------
// Beginning of main code
// -----------------------------------------------------------------------------


default_slave default_slave(

  .HCLK(HCLK),
  .HRESETn(HRESETn),

  .HSEL(sel_default_slave),
  .HTRANS(trans_dec),
  .HREADY(HREADYS),

  .HREADYOUT(readyout_default_slave),
  .HRESP(resp_default_slave)

    );

//------------------------------------------------------------------------------
// Address phase signals
//------------------------------------------------------------------------------

// The address decode is done in two stages. This is so that the address
//  decode occurs in only one process, p_addr_out_portComb, and then the select
//  signal is factored in.
//
always @ (decode_addr_dec or trans_dec or data_out_port)
  begin : p_addr_out_port_comb

    if ( (decode_addr_dec == 2'b01) | ((data_out_port == 2'b01) & (trans_dec == 2'b00)) ) 
      addr_out_port = 2'b01;  // MI0
    else  if ( (decode_addr_dec == 2'b10) | ((data_out_port == 2'b10) & (trans_dec == 2'b00)) )  
      addr_out_port = 2'b10;  // MI1
    else  if ( (decode_addr_dec == 2'b11) | ((data_out_port == 2'b11) & (trans_dec == 2'b00)) )  
      addr_out_port = 2'b11;  // MI2
    else
      addr_out_port = 2'b00;   // Select the default slave     
  end // block: p_addr_out_port_comb

  // Select signal decode
  always @ (sel_dec or addr_out_port)
    begin : p_sel_comb
      sel_default_slave = 1'b0;
      sel_dec0 = 1'b0;
      sel_dec1 = 1'b0;
      sel_dec2 = 1'b0;

      if (sel_dec)
        case (addr_out_port)
          2'b00:  sel_default_slave = 1'b1;
          2'b01 : sel_dec0 = 1'b1;
          2'b10 : sel_dec1 = 1'b1;
          2'b11 : sel_dec2 = 1'b1;
          default : begin
            sel_default_slave = 1'b1;
            sel_dec0 = 1'bx;
            sel_dec1 = 1'bx;
            sel_dec2 = 1'bx;
          end
        endcase // case(addr_out_port)
    end // block: p_sel_comb

// The decoder selects the appropriate active_dec signal depending on which
//  output stage is required for the transfer.
  always @ (
             active_dec0 or
             active_dec1 or
             active_dec2 or
             addr_out_port
           )
    begin : p_active_comb
      case (addr_out_port)
        2'b00 : active_dec = 1'b1;
        2'b01 : active_dec = active_dec0;
        2'b10 : active_dec = active_dec1;
        2'b11 : active_dec = active_dec2;
        default : active_dec = 1'bx;
      endcase // case(addr_out_port)
    end // block: p_active_comb


//------------------------------------------------------------------------------
// Data phase signals
//------------------------------------------------------------------------------

// The data_out_port needs to be updated when HREADY from the input stage is high.
//  Note: HREADY must be used, not HREADYOUT, because there are occaisions
//  (namely when the holding register gets loaded) when HREADYOUT may be low
//  but HREADY is high, and in this case it is important that the data_out_port
//  gets updated.

  always @ (negedge HRESETn or posedge HCLK)
    begin : p_data_out_port_seq
      if (~HRESETn)
        data_out_port <= 2'b00;
      else
        if (HREADYS)
          data_out_port <= addr_out_port;
    end // block: p_data_out_port_seq

  // HREADYOUTS output decode
  always @ (
             readyout_default_slave or
             readyout_dec0 or
             readyout_dec1 or
             readyout_dec2 or
             data_out_port
           )
  begin : p_ready_comb
    case (data_out_port)
        2'b00 : HREADYOUTS = readyout_default_slave;
        2'b01 : HREADYOUTS = readyout_dec0;
        2'b10 : HREADYOUTS = readyout_dec1;
        2'b11 : HREADYOUTS = readyout_dec2;
      default : HREADYOUTS = 1'bx;
    endcase // case(data_out_port)
  end // block: p_ready_comb

  // HRESPS output decode
  always @ (
             resp_default_slave or
             resp_dec0 or
             resp_dec1 or
             resp_dec2 or
             data_out_port
           )
  begin : p_resp_comb
    case (data_out_port)
        2'b00 : HRESPS = resp_default_slave;
        2'b01 : HRESPS = resp_dec0;
        2'b10 : HRESPS = resp_dec1;
        2'b11 : HRESPS = resp_dec2;
      default : HRESPS = 1'bx;
    endcase // case (data_out_port)
  end // block: p_resp_comb

  // HRDATAS output decode
  always @ (
             rdata_dec0 or
             rdata_dec1 or
             rdata_dec2 or
             data_out_port
           )
  begin : p_rdata_comb
    case (data_out_port)
        2'b01 : begin
          if (active_dec0)
            HRDATAS = rdata_dec0;
          else
            HRDATAS = {32{1'bx}}; // Default value when not active
        end 
        2'b10 : begin
          if (active_dec1)
            HRDATAS = rdata_dec1;
          else
            HRDATAS = {32{1'bx}}; // Default value when not active
        end
        2'b11 : begin
          if (active_dec2)
            HRDATAS = rdata_dec2;
          else
            HRDATAS = {32{1'bx}}; // Default value when not active
        end
      default : HRDATAS = {32{1'bx}};
    endcase // case (data_out_port)
  end // block: p_rdata_comb


endmodule

// --================================= End ===================================--

