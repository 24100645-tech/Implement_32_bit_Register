//REG32
module REG32_BEH_MODEL # (
  parameter [31:0] P_RST_VAL = 32'hA5B9
)(
  
  input CLK, LOAD, RESET, //input
  input [31:0] D,
  output reg [31:0] Q //output co reg
 //gia tri khoi tao
);
  always @ (posedge CLK or negedge RESET) begin
    
    if (~RESET) //reset == 0
      
      Q <= P_RST_VAL; //tất cả 32 bit cùng được gán 1 lúc không cần vòng lặp giống ARCH
    
    else if (LOAD) //Load==1
      
      Q <= D;
  end
  
endmodule