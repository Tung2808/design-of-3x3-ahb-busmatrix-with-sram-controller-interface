
// module AHB_CONTROLLER(
//   input HCLK,
//   input HRESETn,
//   input HSEL,
//   input [31:0] HADDR,
//   input HWRITE,
//   input [2:0] HSIZE,
//   input [2:0] HBURST,
//   input [1:0] HTRANS,
//   input HREADY,
//   input [31:0] HWDATA,
//   output reg HREADYOUT,
//   output reg HRESP,
//   output reg [31:0] HRDATA,

//   // using for SRAM controller
//   // input [31:0] sram_rdata,
//   // output reg sram_ce,
//   output reg sram_we,

//   output wire [12:0] sram_addr,
//   output wire [31c :0] sram_wdata,

//   output wire [3:0] sram_csn, //sram_csn
//   // input [7:0] sram_q0,
//   // input [7:0] sram_q1,
//   // input [7:0] sram_q2,
//   // input [7:0] sram_q3

//   input [31:0] sram_rdata
  
// );

// //--------------------------
// // using for SRAM controller
// reg [31:0] haddr_r;
// reg [31:0] hwdata_r;

// wire [1:0] Sel_sramBEn;
// reg [3:0] sram_BEn;
// reg sram_ce;

// reg [2:0] hsize_reg;
// reg [3:0] sram_BEn_FF;


// //----------------------------------------------------------------------
// // The definitions for intern registers for data storge
// //----------------------------------------------------------------------
// //----------------------------------------------------------------------
// // The definition for state machine
// //----------------------------------------------------------------------
// reg [2:0] state; 
// reg [2:0] next_state;
// localparam idle = 3'b000, s1 = 3'b001, s2 = 3'b010;

// parameter BIT8  = 3'b000;
// parameter BIT16 = 3'b001;
// parameter BIT32 = 3'b010;

//   // slave_active: Slave enabled by master selection (HSEL) and bus readiness (HREADY)
//   wire slave_active = HSEL && HREADY;

// //----------------------------------------------------------------------
// // The state machine
// //----------------------------------------------------------------------

// //---------------STATE_MEMORY-------------------------------------------
// always @(posedge HCLK, negedge HRESETn) begin
//   if(!HRESETn) begin
//     state <= idle;
//   end
//   else begin
//     state <= next_state;
//     sram_BEn_FF <= sram_BEn;
//   end
// end

// //--------------------END----------------------------------------------

// //------------------NEXT_STATE_LOGIC--------------------------------
// always @(*) begin
//   case(state)
//     idle: begin
//     case (HTRANS)
//         2'b00: next_state = idle; // IDLE      
//         2'b01: next_state = idle; // BUSY
//         2'b10: begin              // NONSEQ
//           if (slave_active)  begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s2;
//       end
//       end
//           else next_state = idle;
//         end
//         2'b11: next_state = idle; // SEQ không h?p l? ? idle
//       endcase
//     end

//     s1: begin 
    
//     if (slave_active) begin
//         case (HTRANS)
//           2'b00: next_state = idle; // IDLE
//  //         2'b01: next_state = s2;   // BUSY: Ch? trong burst
//           2'b10: 
//            begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s2;
//       end
//       end   // NONSEQ: Giao d?ch m?i
//           2'b11: next_state = s1;   // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
//              // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
//         endcase
//       end else begin
//         next_state = idle;
//       end

//     end
    

           
//     s2:begin
//         if (slave_active) begin
//         case (HTRANS)
//           2'b00: next_state = idle;
//           2'b10: 
//           begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s2;
//       end
//       end 
//           2'b11: next_state = s2; // SEQ: Quay l?i s1 ?? l?y HADDR
//         endcase
//       end else begin
//         next_state = idle;
//       end
//     end

              
//       default: begin
//         next_state = idle;
//       end
//       endcase
//       end
// //------------------------END---------------------------------

// //----------------OUTPUT_LOGIC--------------------------------
// always @(state or posedge HCLK) begin
//   // sram_ce = 1'b1;
//   // sram_we = 1'b0;
//     case(state)
//       idle: begin
//         HREADYOUT = 1'b1;
//         HRESP     = 1'b0; 
//         sram_ce = 1'b1;
//         sram_we = 1'b0;
//         //  HRDATA = {32{1'b0}};
//       end

//       s1: begin
//         haddr_r = HADDR;
//         HREADYOUT = 1'b1;
//         HRESP     = 1'b0; 

//         sram_ce = 1'b0;  // enable SRAM
//         sram_we = 1'b0;  // write enable
        
        
        
//       end


//       default: begin
//         HREADYOUT = 1'b1;
//         HRESP = 1'b0;
//       end
//     endcase
//   end
// //---------------END------------------------------------------------------




// // //---------------REGISTER-------------------------------------------


// always @(HWDATA) begin
//   if (state!= idle) hwdata_r = HWDATA;
//   end

// always @(next_state or HADDR) begin
//     case (next_state)
//       s2: begin 
//         haddr_r = HADDR;
//         sram_ce = 1'b0;  
//         sram_we = 1'b1;

//         HREADYOUT = 1'b1;
//         HRESP     = 1'b0; 
//       end

    
//     endcase
//   end



// //-------------------------------------------

// assign Sel_sramBEn = haddr_r[1:0];


// //----------------------------------------------------------------
// always @(*) begin
  
//     if (hsize_reg==BIT32) begin
//         sram_BEn = 4'b0000;
//         if (state==idle) 
//            HRDATA = {32{1'bx}};
           
//         else if (state==s2) 
//           // if(HTRANS[1]) HRDATA = {sram_q3, sram_q2, sram_q1, sram_q0};
//           if(HTRANS[1]) HRDATA = sram_rdata;
//     end
//     else if (hsize_reg==BIT16) begin
//         if (!Sel_sramBEn[1]) begin     //big_endian;
//         sram_BEn = 4'b1100;

//         if (state==idle)
//            HRDATA = {32{1'bx}};
//         else if (state==s2)
//           // if(HTRANS[1]&& sram_BEn_FF == 4'b1100) HRDATA = {8'b0, {8{1'b0}}, sram_q1, sram_q0};   
//           if(HTRANS[1]&& sram_BEn_FF == 4'b1100) HRDATA = {8'b0, {8{1'b0}}, sram_rdata[15:8], sram_rdata[7:0]};   
//         end
//         else if (Sel_sramBEn[1]) begin
        
//         sram_BEn = 4'b0011;

//         if (state==idle)
//            HRDATA = {32{1'bx}};
//         else if (state==s2)
//           if(HTRANS[1]&&sram_BEn_FF == 4'b0011) HRDATA = {sram_rdata[31:24], sram_rdata[23:16], {8{1'b0}}, {8{1'b0}}};
        
//         end
        
//     end
//     else if (hsize_reg==BIT8) begin
//         case (Sel_sramBEn)
//             2'b11:begin
//                     sram_BEn = 4'b0111;
                    
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s2)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b0111) HRDATA = { sram_rdata[31:24], 8'b0, 8'b0,8'b0};
//             end
//             2'b10:      
//             begin
//                     sram_BEn = 4'b1011;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s2)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1011) HRDATA = {8'b0, sram_rdata[23:16], 8'b0, 8'b0};
//             end
//             2'b01:      
//             begin
//                     sram_BEn = 4'b1101;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s2)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1101) HRDATA = {8'b0, 8'b0 , sram_rdata[15:8],8'b0};
//             end
//             2'b00:      
//             begin
//                     sram_BEn = 4'b1110;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s2) 
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1110) HRDATA = {8'b0, 8'b0,8'b0, sram_rdata[7:0]};
//             end
//             default:    sram_BEn = 4'b1111;
//         endcase
//     end
//     else begin
//         sram_BEn = 4'b1111;
//     end
  
// end



// always @(HTRANS or HSIZE)  
// if (HTRANS[1]) hsize_reg = HSIZE;
 


// //--------------------- using for SRAM controller ---------------------

// //haddr -> sram_addr;
// // assign sram_addr = haddr_r[12:0];
// assign sram_addr = haddr_r[14:2];

// // data path
// assign sram_wdata = hwdata_r;
// // assign HRDATA = sram_rdata;

// // assign HRDATA = {sram_q3, sram_q2, sram_q1, sram_q0};
// assign sram_csn = (!sram_ce)?sram_BEn:4'b1111;
// // assign hsize_reg = (!HTRANS[1])? hsize_reg : HSIZE;



// //--------------------------------------------------------------

 
// endmodule

// // --------------------------------------------------------------------
// //---------------SRAM Controller 2 write state------------------------
// //--------------------------------------------------------------------
// module AHB_CONTROLLER(
//   input HCLK,
//   input HRESETn,
//   input HSEL,
//   input [31:0] HADDR,
//   input HWRITE,
//   input [2:0] HSIZE,
//   input [2:0] HBURST,
//   input [1:0] HTRANS,
//   input HREADY,
//   input [31:0] HWDATA,
//   output reg HREADYOUT,
//   output reg HRESP,
//   output reg [31:0] HRDATA,

//   // using for SRAM controller
//   // input [31:0] sram_rdata,
//   // output reg sram_ce,
//   output wire sram_we,
  

//   output wire [12:0] sram_addr,
//   output wire [31:0] sram_wdata,

//   output wire [3:0] sram_csn, //sram_csn
//   input [31:0] sram_rdata
  
// );

// //--------------------------
// // using for SRAM controller
//  reg sram_we1;
//   reg sram_we3;
//  reg [31:0] haddr_r3;

// reg [31:0] haddr_r;
// reg [31:0] hwdata_r;

// wire [1:0] Sel_sramBEn;
// reg [3:0] sram_BEn;
// reg sram_ce;
// reg sram_ce3;

// reg [2:0] hsize_reg;
// reg [3:0] sram_BEn_FF;


// //----------------------------------------------------------------------
// // The definitions for intern registers for data storge
// //----------------------------------------------------------------------
// //----------------------------------------------------------------------
// // The definition for state machine
// //----------------------------------------------------------------------
// reg [2:0] state; 
// reg [2:0] next_state;
// localparam idle = 3'b000, s1 = 3'b001, s2 = 3'b010, s3 = 3'b011;

// parameter BIT8  = 3'b000;
// parameter BIT16 = 3'b001;
// parameter BIT32 = 3'b010;

//   // slave_active: Slave enabled by master selection (HSEL) and bus readiness (HREADY)
//   wire slave_active = HSEL && HREADY;

// //----------------------------------------------------------------------
// // The state machine
// //----------------------------------------------------------------------

// //---------------STATE_MEMORY-------------------------------------------
// always @(posedge HCLK, negedge HRESETn) begin
//   if(!HRESETn) begin
//     state <= idle;
//   end
//   else begin
//     state <= next_state;
//     sram_BEn_FF <= sram_BEn;
//   end
// end

// //--------------------END----------------------------------------------

// //------------------NEXT_STATE_LOGIC--------------------------------
// always @(*) begin
//   case(state)
//     idle: begin
//     case (HTRANS)
//         2'b00: next_state = idle; // IDLE      
//         2'b01: next_state = idle; // BUSY
//         2'b10: begin              // NONSEQ
//           if (slave_active)  begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s3;
//       end
//       end
//           else next_state = idle;
//         end
//         2'b11: next_state = idle; // SEQ không h?p l? ? idle
//       endcase
//     end

//     s1: begin 
    
//     if (slave_active) begin
//         case (HTRANS)
//           2'b00: next_state = idle; // IDLE
//  //         2'b01: next_state = s2;   // BUSY: Ch? trong burst
//           2'b10: 
//            begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s2;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s3;
//       end
//       end   // NONSEQ: Giao d?ch m?i
//           2'b11: next_state = s2;   // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
//              // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
//         endcase
//       end else begin
//         next_state = idle;
//       end

//     end
    
//     s2: begin
//       if (slave_active) begin
//         case (HTRANS)
//           2'b00: next_state = idle; // IDLE
//  //         2'b01: next_state = s2;   // BUSY: Ch? trong burst
//           2'b10: 
//           begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s3;
//       end
//       end   // NONSEQ: Giao d?ch m?i
//           2'b11: next_state = s1;   // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
//         endcase
//       end else begin
//         next_state = idle;
//       end
//     end
           
//     s3:begin
//         if (slave_active) begin
//         case (HTRANS)
//           2'b00: next_state = idle;
//           2'b10: 
//           begin 
//         if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
//         next_state = s1;
//       end
//       else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
//         next_state = s3;
//       end
//       end 
//           2'b11: next_state = s3; // SEQ: Quay l?i s1 ?? l?y HADDR
//         endcase
//       end else begin
//         next_state = idle;
//       end
//     end

              
//       default: begin
//         next_state = idle;
//       end
//       endcase
//       end
// //------------------------END---------------------------------

// //----------------OUTPUT_LOGIC--------------------------------
// always @(state ) begin

//   // sram_ce = 1'b1;
//   // sram_we = 1'b0;
//     case(state)
//       idle: begin
//         HREADYOUT = 1'b1;
//         HRESP     = 1'b0; 
//         sram_ce = 1'b1;
//         sram_we1 = 1'b0;

//         //  HRDATA = {32{1'b0}};
//       end

//       s1: begin
//         HREADYOUT = 1'b1;
//         HRESP     = 1'b0; 

//         sram_ce = 1'b0;  // enable SRAM
//         sram_we1 = 1'b0;  // write enable
//         haddr_r = HADDR;
        
        
//       end

//       s2: begin
//             HREADYOUT = 1'b1;
//             HRESP     = 1'b0; 

//             sram_ce = 1'b0;  // enable SRAM
//             sram_we1 = 1'b0;  // write enable
//            haddr_r = HADDR;
          
    
//           end

//       default: begin
//         HREADYOUT = 1'b1;
//         HRESP = 1'b0;
//       end
//     endcase
//   end
// //---------------END------------------------------------------------------




// // //---------------REGISTER-------------------------------------------


// always @(HWDATA) begin
//   if (state!= idle) hwdata_r = HWDATA;
//   end

// always @(next_state or HADDR) begin
//     sram_we3 = 1'b0;
//     case (next_state)
//       s3: begin 
//         haddr_r3 = HADDR;
//         sram_ce3 = 1'b0;  
//         sram_we3 = 1'b1;


//       end
//     endcase
//   end



// //-------------------------------------------

// assign Sel_sramBEn = (!sram_we)? haddr_r[1:0]:(sram_we3)?haddr_r3[1:0]:haddr_r[1:0];


// //----------------------------------------------------------------
// always @(*) begin
  
//     if (hsize_reg==BIT32) begin
//         sram_BEn = 4'b0000;
//         if (state==idle) 
//            HRDATA = {32{1'bx}};
           
//         else if (state==s3) 
//           if(HTRANS[1]) HRDATA = sram_rdata;
//     end
//     else if (hsize_reg==BIT16) begin
//         if (!Sel_sramBEn[1]) begin     //big_endian;
//         sram_BEn = 4'b1100;

//         if (state==idle)
//            HRDATA = {32{1'bx}};
//         else if (state==s3)
//           if(HTRANS[1]&& sram_BEn_FF == 4'b1100) HRDATA = {8'b0, {8{1'b0}}, sram_rdata[15:8], sram_rdata[7:0]};   
//         end
//         else if (Sel_sramBEn[1]) begin
        
//         sram_BEn = 4'b0011;

//         if (state==idle)
//            HRDATA = {32{1'bx}};
//         else if (state==s3)
//           if(HTRANS[1]&&sram_BEn_FF == 4'b0011) HRDATA = {sram_rdata[31:24], sram_rdata[23:16],{8{1'b0}}, {8{1'b0}}};
        
//         end
        
//     end
//     else if (hsize_reg==BIT8) begin
//         case (Sel_sramBEn)
//             2'b11:begin
//                     sram_BEn = 4'b0111;
                    
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s3)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b0111) HRDATA = {  sram_rdata[31:24],8'b0, 8'b0,8'b0};
//             end
//             2'b10:      
//             begin
//                     sram_BEn = 4'b1011;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s3)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1011) HRDATA = {8'b0, sram_rdata[23:16], 8'b0, 8'b0};
//             end
//             2'b01:      
//             begin
//                     sram_BEn = 4'b1101;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s3)
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1101) HRDATA = {8'b0, 8'b0 , sram_rdata[15:8],8'b0};
//             end
//             2'b00:      
//             begin
//                     sram_BEn = 4'b1110;
//                     if (state==idle)
//                     HRDATA = {32{1'bx}};
//                     else if (state==s3) 
//                       if(HTRANS[1] && sram_BEn_FF == 4'b1110) HRDATA = {8'b0, 8'b0,8'b0, sram_rdata[7:0]};
//             end
//             default:    sram_BEn = 4'b1111;
//         endcase
//     end
//     else begin
//         sram_BEn = 4'b1111;
//     end
  
// end



// always @(HTRANS or HSIZE)  
// if (HTRANS[1]) hsize_reg = HSIZE;
 


// //--------------------- using for SRAM controller ---------------------

// //haddr -> sram_addr;
// // assign sram_addr = haddr_r[12:0];
// assign sram_addr = (sram_we3)? haddr_r3[14:2]:(!sram_we1)?haddr_r[14:2]:haddr_r[14:2];

// // data path
// assign sram_wdata = hwdata_r;
// // assign HRDATA = sram_rdata;

// // assign HRDATA = {sram_q3, sram_q2, sram_q1, sram_q0};
// assign sram_csn = ((!sram_ce)|(!sram_ce3))?sram_BEn:4'b1111;
// // assign hsize_reg = (!HTRANS[1])? hsize_reg : HSIZE;

// assign sram_we = (sram_we3)?1'b1:(!sram_we1)?1'b0:1'b0;            //sram_we (0read/1write)



// //--------------------------------------------------------------

 
// endmodule

//-------------------------------------
// SRAM CONTROLLER OF SYSTEM
//--------------------------------------
module AHB_CONTROLLER(
  input HCLK,
  input HRESETn,
  input HSEL,
  input [31:0] HADDR,
  input HWRITE,
  input [2:0] HSIZE,
  input [2:0] HBURST,
  input [1:0] HTRANS,
  input HREADY,
  input [31:0] HWDATA,
  output reg HREADYOUT,
  output reg HRESP,
  output reg [31:0] HRDATA,

  // using for SRAM controller
  // input [31:0] sram_rdata,
  // output reg sram_ce,
  output reg sram_we,

  output wire [12:0] sram_addr,
  output wire [31:0] sram_wdata,

  output wire [3:0] sram_csn, //sram_csn
  // input [7:0] sram_q0,
  // input [7:0] sram_q1,
  // input [7:0] sram_q2,
  // input [7:0] sram_q3

  input [31:0] sram_rdata
  
);

//--------------------------
// using for SRAM controller
reg [31:0] haddr_r;
reg [31:0] hwdata_r;

wire [1:0] Sel_sramBEn;
reg [3:0] sram_BEn;
reg sram_ce;

reg [2:0] hsize_reg;
reg [3:0] sram_BEn_FF;


//----------------------------------------------------------------------
// The definitions for intern registers for data storge
//----------------------------------------------------------------------
//----------------------------------------------------------------------
// The definition for state machine
//----------------------------------------------------------------------
reg [2:0] state; 
reg [2:0] next_state;
localparam idle = 3'b000, s1 = 3'b001, s2 = 3'b010;

parameter BIT8  = 3'b000;
parameter BIT16 = 3'b001;
parameter BIT32 = 3'b010;

  // slave_active: Slave enabled by master selection (HSEL) and bus readiness (HREADY)
  wire slave_active = HSEL && HREADY;

//----------------------------------------------------------------------
// The state machine
//----------------------------------------------------------------------

//---------------STATE_MEMORY-------------------------------------------
always @(posedge HCLK, negedge HRESETn) begin
  if(!HRESETn) begin
    state <= idle;
  end
  else begin
    state <= next_state;
    sram_BEn_FF <= sram_BEn;
  end
end

//--------------------END----------------------------------------------

//------------------NEXT_STATE_LOGIC--------------------------------
always @(*) begin
  case(state)
    idle: begin
    case (HTRANS)
        2'b00: next_state = idle; // IDLE      
        2'b01: next_state = idle; // BUSY
        2'b10: begin              // NONSEQ
          if (slave_active)  begin 
        if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
        next_state = s1;
      end
      else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
        next_state = s2;
      end
      end
          else next_state = idle;
        end
        2'b11: next_state = idle; // SEQ không h?p l? ? idle
      endcase
    end

    s1: begin 
    
    if (slave_active) begin
        case (HTRANS)
          2'b00: next_state = idle; // IDLE
 //         2'b01: next_state = s2;   // BUSY: Ch? trong burst
          2'b10: 
           begin 
        if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
        next_state = s1;
      end
      else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
        next_state = s2;
      end
      end   // NONSEQ: Giao d?ch m?i
          2'b11: next_state = s1;   // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
             // SEQ: Quay l?i s1 ?? l?y HADDR ti?p theo
        endcase
      end else begin
        next_state = idle;
      end

    end
    

           
    s2:begin
        if (slave_active) begin
        case (HTRANS)
          2'b00: next_state = idle;
          2'b10: 
          begin 
        if((HWRITE == 1'b1) && (HREADY == 1'b1)) begin
        next_state = s1;
      end
      else if((HWRITE == 1'b0) && (HREADY == 1'b1)) begin
        next_state = s2;
      end
      end 
          2'b11: next_state = s2; // SEQ: Quay l?i s1 ?? l?y HADDR
        endcase
      end else begin
        next_state = idle;
      end
    end

              
      default: begin
        next_state = idle;
      end
      endcase
      end
//------------------------END---------------------------------

//----------------OUTPUT_LOGIC--------------------------------
always @(state or posedge HCLK) begin
  // sram_ce = 1'b1;
  // sram_we = 1'b0;
    case(state)
      idle: begin
        HREADYOUT = 1'b1;
        HRESP     = 1'b0; 
        sram_ce = 1'b1;
        sram_we = 1'b0;
        //  HRDATA = {32{1'b0}};
      end

      s1: begin
        haddr_r = HADDR;
        HREADYOUT = 1'b1;
        HRESP     = 1'b0; 

        sram_ce = 1'b0;  // enable SRAM
        sram_we = 1'b0;  // write enable
        
        
        
      end


      default: begin
        HREADYOUT = 1'b1;
        HRESP = 1'b0;
      end
    endcase
  end
//---------------END------------------------------------------------------




// //---------------REGISTER-------------------------------------------


always @(HWDATA) begin
  if (state!= idle) hwdata_r = HWDATA;
  end

always @(next_state or HADDR) begin
    case (next_state)
      s2: begin 
        haddr_r = HADDR;
        sram_ce = 1'b0;  
        sram_we = 1'b1;

        HREADYOUT = 1'b1;
        HRESP     = 1'b0; 
      end

    
    endcase
  end



//-------------------------------------------

assign Sel_sramBEn = haddr_r[1:0];


//----------------------------------------------------------------
always @(*) begin
  
    if (hsize_reg==BIT32) begin
        sram_BEn = 4'b0000;
        if (state==idle) 
           HRDATA = {32{1'bx}};
           
        else if (state==s2) 
          // if(HTRANS[1]) HRDATA = {sram_q3, sram_q2, sram_q1, sram_q0};
          if(HTRANS[1]) HRDATA = sram_rdata;
    end
    else if (hsize_reg==BIT16) begin
        if (!Sel_sramBEn[1]) begin     //big_endian;
        sram_BEn = 4'b1100;

        if (state==idle)
           HRDATA = {32{1'bx}};
        else if (state==s2)
          // if(HTRANS[1]&& sram_BEn_FF == 4'b1100) HRDATA = {8'b0, {8{1'b0}}, sram_q1, sram_q0};   
          if(HTRANS[1]&& sram_BEn_FF == 4'b1100) HRDATA = {8'b0, {8{1'b0}}, sram_rdata[15:8], sram_rdata[7:0]};   
        end
        else if (Sel_sramBEn[1]) begin
        
        sram_BEn = 4'b0011;

        if (state==idle)
           HRDATA = {32{1'bx}};
        else if (state==s2)
          if(HTRANS[1]&&sram_BEn_FF == 4'b0011) HRDATA = {sram_rdata[31:24], sram_rdata[23:16], {8{1'b0}}, {8{1'b0}}};
        
        end
        
    end
    else if (hsize_reg==BIT8) begin
        case (Sel_sramBEn)
            2'b11:begin
                    sram_BEn = 4'b0111;
                    
                    if (state==idle)
                    HRDATA = {32{1'bx}};
                    else if (state==s2)
                      if(HTRANS[1] && sram_BEn_FF == 4'b0111) HRDATA = { sram_rdata[31:24], 8'b0, 8'b0,8'b0};
            end
            2'b10:      
            begin
                    sram_BEn = 4'b1011;
                    if (state==idle)
                    HRDATA = {32{1'bx}};
                    else if (state==s2)
                      if(HTRANS[1] && sram_BEn_FF == 4'b1011) HRDATA = {8'b0, sram_rdata[23:16], 8'b0, 8'b0};
            end
            2'b01:      
            begin
                    sram_BEn = 4'b1101;
                    if (state==idle)
                    HRDATA = {32{1'bx}};
                    else if (state==s2)
                      if(HTRANS[1] && sram_BEn_FF == 4'b1101) HRDATA = {8'b0, 8'b0 , sram_rdata[15:8],8'b0};
            end
            2'b00:      
            begin
                    sram_BEn = 4'b1110;
                    if (state==idle)
                    HRDATA = {32{1'bx}};
                    else if (state==s2) 
                      if(HTRANS[1] && sram_BEn_FF == 4'b1110) HRDATA = {8'b0, 8'b0,8'b0, sram_rdata[7:0]};
            end
            default:    sram_BEn = 4'b1111;
        endcase
    end
    else begin
        sram_BEn = 4'b1111;
    end
  
end



always @(HTRANS or HSIZE)  
if (HTRANS[1]) hsize_reg = HSIZE;
 


//--------------------- using for SRAM controller ---------------------

//haddr -> sram_addr;
// assign sram_addr = haddr_r[12:0];
assign sram_addr = haddr_r[14:2];

// data path
assign sram_wdata = hwdata_r;
// assign HRDATA = sram_rdata;

// assign HRDATA = {sram_q3, sram_q2, sram_q1, sram_q0};
assign sram_csn = (!sram_ce)?sram_BEn:4'b1111;
// assign hsize_reg = (!HTRANS[1])? hsize_reg : HSIZE;



//--------------------------------------------------------------

 
endmodule