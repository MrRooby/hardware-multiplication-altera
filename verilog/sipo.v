module Rejestr_SIPO (
    input Shift,    // Shift enable control
    input In,       // Serial input data
    input Clk,      // Clock signal

    output reg Q3,  // Parallel output bit 3
    output reg Q2,  // Parallel output bit 2
    output reg Q1,  // Parallel output bit 1
    output reg Q0   // Parallel output bit 0
);

    always @(posedge Clk) begin
        if (Shift) begin
            // Shift the data bits right (or left depending on preference).
            // This cascades the inputs down individual wires without using a bus.
            Q3 <= In;
            Q2 <= Q3;
            Q1 <= Q2;
            Q0 <= Q1;
        end
    end

endmodule