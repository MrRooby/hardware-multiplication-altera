module Rejestr_PISO (
    // Parallel Inputs
    input d3,
    input d2,
    input d1,
    input d0,

    // Control Inputs
    input wr,
    input clk,

    // Outputs
    output reg q3,
    output reg q2,
    output reg q1,
    output reg q0
);

    always @(posedge clk) begin
        if (wr) begin
            // Parallel load
            q3 <= d3;
            q2 <= d2;
            q1 <= d1;
            q0 <= d0;
        end else begin
            // Serial shift right (q3 gets 0 or maintains state, data moves down to q0)
            q3 <= 1'b0; 
            q2 <= q3;
            q1 <= q2;
            q0 <= q1;
        end
    end

endmodule