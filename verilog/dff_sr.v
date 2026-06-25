module dff_sr (
    input clk, d, s, r,
    output reg q
);
    always @(posedge clk or posedge s or posedge r) begin
        if (r)      q <= 1'b0;      // Asynchronous Reset
        else if (s) q <= 1'b1;      // Asynchronous Set
        else        q <= d;         // Normal D-input
    end
endmodule