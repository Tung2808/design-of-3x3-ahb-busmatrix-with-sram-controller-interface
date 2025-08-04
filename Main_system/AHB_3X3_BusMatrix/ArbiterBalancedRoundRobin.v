
module ArbiterBalancedRoundRobin (
  clk,
  rst_n,
  req,
  grant
  );

  input  clk;
  input  rst_n;
  input  [2:0] req;
  output reg [2:0] grant;

  reg [2:0] busreq0, busreq1, busreq2;
  //
  integer busreq0_12, busreq0_21, busreq1_20, busreq1_02, busreq2_01, busreq2_10;

  wire [2:0] prioritySel;
  wire [8:0] reqOut;
  reg [8:0] reqOutVector;

  wire [2:0] nextGrant;

  reg [5:0] pReg ;     // Sequential pReg (register)


  //Interface Block
      assign prioritySel[0]    = (pReg[1:0] == 0);
      assign prioritySel[1]    = (pReg[3:2] == 0);
      assign prioritySel[2]    = (pReg[5:4] == 0);


// Bus req Block
always @(*) begin
  busreq0 = 3'b000;
  busreq1 = 3'b000;
  busreq2 = 3'b000;
  busreq0_12 = 0;
  busreq0_21 = 0;
  busreq1_20 = 0;
  busreq1_02 = 0;
  busreq2_01 = 0;
  busreq2_10 = 0;
  //module 0
  if (pReg[1:0] == 0) begin 
          if (pReg[5:4]>pReg[3:2]) begin
          busreq0 = {req[2],req[1], req[0]};
          busreq0_12 = 1;
          busreq0_21 = 0;
          end
          else begin busreq0 = {req[1], req[2], req[0]};
          busreq0_12 = 0;
          busreq0_21 = 1;
          end
  end

  //module 1
  else if (pReg[3:2] == 0) begin

          if (pReg[1:0]>pReg[5:4]) 
          begin
            busreq1 = {req[0], req[2], req[1]};
            busreq1_20 = 1;
            busreq1_02 = 0;
          end
          else begin
            busreq1 = { req[2], req[0], req[1]};
            busreq1_20 = 0;
            busreq1_02 = 1;
          end

  end
//module2
  else if (pReg[5:4] == 0) begin

          if (pReg[3:2]>pReg[1:0]) begin 
            busreq2 = {req[1], req[0], req[2]};
            busreq2_01 = 1;
            busreq2_10 = 0;
          end
          else begin
            busreq2 = {req[0],req[1], req[2]};
            busreq2_01 = 0;
            busreq2_10 = 1;
          end
  end


end


  // priority Logic Blcok

  priorityLogic priorityLogic0 (
       .Sel(prioritySel[0]),
       .reqIn({busreq0}),
       .reqOut(reqOut[2:0])
       );

      //Note: Can NOT declare instance array priorityLogic[j] -> Can NOT synthesize
      //Must declare priorityLogic[j:j]
      priorityLogic  priorityLogic1 (
       .Sel(prioritySel[1]),
       .reqIn({busreq1}),
       .reqOut(reqOut[5:3])
       );
        priorityLogic  priorityLogic2 (
       .Sel(prioritySel[2]),
       .reqIn({busreq2}),
       .reqOut(reqOut[8:6])
       );



  //khoi sap xep thu tu nguon

  always @ (*) begin
if(busreq0_12)  reqOutVector[2:0] = reqOut[2:0];
else if (busreq0_21) reqOutVector[2:0] = { reqOut[1], reqOut[2], reqOut[0]};
else reqOutVector[2:0] = 3'b0;

if (busreq1_20) reqOutVector[5:3] = {reqOut[4:3], reqOut[5]};
else if (busreq1_02) reqOutVector[5:3] = {reqOut[5], reqOut[3], reqOut[4]};
else reqOutVector[5:3] = 3'b0;

if (busreq2_01) reqOutVector[8:6] = {reqOut[6],  reqOut[8:7]};
else if (busreq2_10)  reqOutVector[8:6] = { reqOut[6], reqOut[7], reqOut[8]};
else reqOutVector[8:6] = 3'b0;

end


  //Or gate Block       to generate grant signal for sources
      assign nextGrant[0] = reqOutVector[0] | reqOutVector[3] | reqOutVector[6];
      assign nextGrant[1] = reqOutVector[1] | reqOutVector[4] | reqOutVector[7];
      assign nextGrant[2] = reqOutVector[2] | reqOutVector[5] | reqOutVector[8];



    //Encoder for generate Busmaster No
wire [2:0] activeReq = req[2:0] & grant[2:0]; // Yêu cầu đang hoạt động
wire NoActiveReg = ~|activeReq;


always @ (posedge clk, negedge rst_n) begin
  if (~rst_n)
    grant[2:0] <= {3{1'b0}};
  else if (NoActiveReg) // Nếu không có yêu cầu nào đang hoạt động
    grant[2:0] <= nextGrant[2:0];
  else
    grant[2:0] <= grant[2:0]; // Giữ grant hiện tại
end

 // priority storage block
 always @ (posedge clk, negedge rst_n) begin
  if (~rst_n) begin
    pReg[1:0] <= 0;
    pReg[3:2] <= 1;
    pReg[5:4] <= 2;
  end
  else if (NoActiveReg) begin
        if (nextGrant == 3'b001) begin // grant0
            pReg[1:0] <= 2; // Set to lowest priority
            pReg[3:2] <= (pReg[3:2] >= pReg[1:0]) ? pReg[3:2] - 1 : pReg[3:2];
            pReg[5:4] <= (pReg[5:4] >= pReg[1:0]) ? pReg[5:4] - 1 : pReg[5:4];
        end else if (nextGrant == 3'b010) begin // grant1
            pReg[3:2] <= 2; // Set to lowest priority
            pReg[1:0] <= (pReg[1:0] >= pReg[3:2]) ? pReg[1:0] - 1 : pReg[1:0];
            pReg[5:4] <= (pReg[5:4] >= pReg[3:2]) ? pReg[5:4] - 1 : pReg[5:4];
        end else if (nextGrant == 3'b100) begin // grant2
            pReg[5:4] <= 2; // Set to lowest priority
            pReg[1:0] <= (pReg[1:0] >= pReg[5:4]) ? pReg[1:0] - 1 : pReg[1:0];
            pReg[3:2] <= (pReg[3:2] >= pReg[5:4]) ? pReg[3:2] - 1 : pReg[3:2];
        end else begin
        pReg[1:0] <=  pReg[1:0];
        pReg[3:2] <=  pReg[3:2];
        pReg[5:4] <=  pReg[5:4];
  end
  end
end



endmodule 



module priorityLogic (Sel, reqIn, reqOut);

  input Sel;
  input [2:0] reqIn;
  output wire [2:0] reqOut;
  //
  assign reqOut[0] = Sel? reqIn[0]: 1'b0;

    
    assign reqOut[1] = Sel? (reqIn[1] & ~|reqIn[0]): 1'b0;
    assign reqOut[2] = Sel? (reqIn[2] & ~|reqIn[1:0]): 1'b0;
  
endmodule 
