module REG32_ARCH_MODEL # (
  parameter [31:0] P_RST_VAL = 32'hA5B9 //gia tri khoi tao : 0000 0000 0000 0000 1010 0101 1011 1001
  //giá trị ở đây là cho bất kì nếu có design cụ thể thì cần có giá trị chi tiết khác
)(
  
  input CLK, LOAD, RESET, //input
  input [31:0] D,
  output [31:0]  Q //output co reg
  
);
  
  genvar i;
   
  generate
    for (i=0; i<32; i+=1) begin : for_loop
      
      if (P_RST_VAL[i] == 1'b0 ) //xét xem tại vị trí i đó giá trị bit là 1 hay 0 để so sánh
        
         REG1_ARCH_MODEL REG1_ARCH_MODEL_inst (.nR(RESET), .nP(1'b1), .Q(Q[i]), .D(D[i]), .C(CLK), .L(LOAD));
      
      else 
        
          REG1_ARCH_MODEL REG1_ARCH_MODEL_inst (.nR(1'b1), .nP(RESET), .Q(Q[i]), .D(D[i]), .C(CLK), .L(LOAD));  // trong generate tên instance được đặt trùng nhau, ngoài generate thì khoog được
    end
    
  endgenerate
  
endmodule