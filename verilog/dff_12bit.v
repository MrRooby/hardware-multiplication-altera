module dff_12bit (
    input clk,
    input D11, D10, D9, D8, D7, D6, D5, D4, D3, D2, D1, D0,
    output reg Q11, Q10, Q9, Q8, Q7, Q6, Q5, Q4, Q3, Q2, Q1, Q0
);
    always @(posedge clk) begin
        Q11 <= D11;
        Q10 <= D10;
        Q9  <= D9;
        Q8  <= D8;
        Q7  <= D7;
        Q6  <= D6;
        Q5  <= D5;
        Q4  <= D4;
        Q3  <= D3;
        Q2  <= D2;
        Q1  <= D1;
        Q0  <= D0;
    end
endmodule