`timescale 1ns/1ps
module mac_relu (
    input clk,
    input reset,
    input enable,
    input clear,
    input signed [7:0] pixel,
    input signed [7:0] weight,
    output reg signed [31:0] out
);

    reg signed [31:0] acc;

    always @(posedge clk or posedge reset) begin
        if (reset)
            acc <= 0;
        else if (clear)
            acc <= 0;
        else if (enable)
            acc <= acc + pixel * weight;
    end

    always @(posedge clk) begin
        if (acc < 0)
            out <= 0;
        else
            out <= acc;
    end

endmodule