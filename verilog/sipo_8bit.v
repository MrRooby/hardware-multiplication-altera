module Rejestr_SIPO_8bit (
    input Shift,    // Shift enable control
    input In,       // Serial input data
    input Clk,      // Clock signal

    output reg Q7,  // Parallel output bit 7
    output reg Q6,  // Parallel output bit 6
    output reg Q5,  // Parallel output bit 5
    output reg Q4,  // Parallel output bit 4
    output reg Q3,  // Parallel output bit 3
    output reg Q2,  // Parallel output bit 2
    output reg Q1,  // Parallel output bit 1
    output reg Q0   // Parallel output bit 0
);

    always @(posedge Clk) begin
        if (Shift) begin
            // Shift the data bits right without using a bus.
            // Input data enters at MSB (Q7) and cascades down to LSB (Q0).
            Q7 <= In;
            Q6 <= Q7;
            Q5 <= Q6;
            Q4 <= Q5;
            Q3 <= Q4;
            Q2 <= Q3;
            Q1 <= Q2;
            Q0 <= Q1;
        end
    end

endmodule