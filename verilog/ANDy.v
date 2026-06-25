module ANDy(
  input x_0,
  input x_1,
  input x_2,
  input x_3,
  
  input bit,
  
  output s_0,
  output s_1,
  output s_2,
  output s_3  
);

assign s_0 = bit && x_0;
assign s_1 = bit && x_1;
assign s_2 = bit && x_2;
assign s_3 = bit && x_3;

endmodule