`timescale 1ns/1ps
module top_ai (
    input clk,
    input reset,
    input start,
    output done,
    output [3:0] class_out
);

    neural_engine core (
        .clk(clk),
        .reset(reset),
        .start(start),
        .done(done),
        .class_out(class_out)
    );

endmodule