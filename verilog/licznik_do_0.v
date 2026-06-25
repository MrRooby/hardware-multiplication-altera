module Counter #(
    parameter WIDTH = 8
) (
    input clk,
    input clr,                      // Synchronous clear
    input ld,                       // Load / Preset enable
    input [WIDTH-1:0] in,          // Parallel input data for preset
    input dir,                      // Direction: 1 = up, 0 = down
    input en,                       // Count enable

    output reg [WIDTH-1:0] out,    // Counter output
    output reg ovf                  // Overflow / Underflow flag
);

    always @(posedge clk) begin
        if (clr) begin
            out <= {WIDTH{1'b0}};
        end else if (ld) begin
            out <= in;
        end else if (en) begin
            if (dir) begin
                out <= out + 1'b1;
            end else begin
                out <= out - 1'b1;
            end
        end
    end

    // Combinational overflow/underflow detection
    always @(*) begin
        if (en && !ld && !clr) begin
            if (dir && (out == {WIDTH{1'b1}})) begin
                ovf = 1'b1; // Overflow at max value when counting up
            end else if (!dir && (out == {WIDTH{1'b0}})) begin
                ovf = 1'b1; // Underflow at zero when counting down
            end else begin
                ovf = 1'b0;
            end
        end else begin
            ovf = 1'b0;
        end
    end

endmodule