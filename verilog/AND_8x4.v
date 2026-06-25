module AND_8x4 (
  input  i_0,
  input  i_1,
  input  i_2,
  input  i_3,
  input  i_4,
  input  i_5,
  input  i_6,
  input  i_7,
  
  output o_0,
  output o_1,
  output o_2,
  output o_3
);

assign o_0 = i_1 && i_0; 
assign o_1 = i_3 && i_2; 
assign o_2 = i_5 && i_4; 
assign o_3 = i_7 && i_6; 

endmodule