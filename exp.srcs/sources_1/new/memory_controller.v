`timescale 1ns/1ps
module memory_controller (
    input clk,
    input [7:0] img_addr,
    input [11:0] weight_addr,
    output reg signed [7:0] pixel,
    output reg signed [7:0] weight
);
    (* ram_style = "block" *) // Forces Vivado to use BRAM hardware
    reg [7:0] image_mem [0:255];
    reg [7:0] weight_mem [0:2559];

    initial begin
        $readmemh("image.mem", image_mem);
        $readmemh("weights.mem", weight_mem);
    end

    always @(posedge clk) begin
        pixel  <= image_mem[img_addr];
        weight <= weight_mem[weight_addr];
    end
endmodule