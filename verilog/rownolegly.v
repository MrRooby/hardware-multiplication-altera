module Rejestr_Rownolegly (
    // Parallel Inputs
    input d3,
    input d2,
    input d1,
    input d0,

    // Control Inputs
    input wr,
    input clk,
    input reset,

    // Parallel Outputs
    output reg q3,
    output reg q2,
    output reg q1,
    output reg q0
);

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Asynchronous reset
            q3 <= 1'b0;
            q2 <= 1'b0;
            q1 <= 1'b0;
            q0 <= 1'b0;
        end else if (wr) begin
            // Synchronous load when Write is enabled
            q3 <= d3;
            q2 <= d2;
            q1 <= d1;
            q0 <= d0;
        end
    end

endmodule