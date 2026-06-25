module Adder4Bit (
    // Inputs for Operand A
    input a0,
    input a1,
    input a2,
    input a3,

    // Inputs for Operand B
    input b0,
    input b1,
    input b2,
    input b3,

    // Carry input
    input c_in,

    // Outputs for Sum
    output s0,
    output s1,
    output s2,
    output s3,

    // Carry output
    output c_out
);

    // Concatenate the individual wires internally to use the efficient '+' operator
    assign {c_out, s3, s2, s1, s0} = {a3, a2, a1, a0} + {b3, b2, b1, b0} + c_in;

endmodule