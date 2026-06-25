module Mnozarka_Potokowa (
    input clk,
    input start,
    input A3, A2, A1, A0,
    input B3, B2, B1, B0,
    output reg ready,
    output reg P7, P6, P5, P4, P3, P2, P1, P0
);
    wire [3:0] A = {A3, A2, A1, A0};
    wire [3:0] B = {B3, B2, B1, B0};

    // Stopień 1: Iloczyny częściowe + propagacja sygnału start
    reg [7:0] stage1_p0;
    reg [7:0] stage1_p1;
    reg [7:0] stage1_p2;
    reg [7:0] stage1_p3;
    reg       stage1_ready;

    // Stopień 2: Częściowe sumy + propagacja sygnału start
    reg [7:0] stage2_sum_half1;
    reg [7:0] stage2_sum_half2;
    reg       stage2_ready;

    always @(posedge clk) begin
        // --- STACJA 1: Generowanie iloczynów częściowych i przesunięcia bitowe ---
        stage1_p0 <= B[0] ? {4'b0000, A        } : 8'b0;
        stage1_p1 <= B[1] ? {3'b000,  A, 1'b0  } : 8'b0;
        stage1_p2 <= B[2] ? {2'b00,   A, 2'b00 } : 8'b0;
        stage1_p3 <= B[3] ? {1'b0,    A, 3'b000} : 8'b0;
        
        // Przekazanie bitu start do pierwszego stopnia
        stage1_ready <= start;

        // --- STACJA 2: Pierwszy poziom sumowania kaskadowego ---
        stage2_sum_half1 <= stage1_p0 + stage1_p1;
        stage2_sum_half2 <= stage1_p2 + stage1_p3;
        
        // Przekazanie bitu ready do drugiego stopnia
        stage2_ready <= stage1_ready;

        // --- STACJA 3: Finałowe sumowanie i przypisanie do wyjść ---
        {P7, P6, P5, P4, P3, P2, P1, P0} <= stage2_sum_half1 + stage2_sum_half2;
        
        // Wyjście gotowości synchronizuje się z pojawieniem wyniku obliczeń
        ready <= stage2_ready;
    end
endmodule