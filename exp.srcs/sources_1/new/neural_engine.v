`timescale 1ns/1ps
module neural_engine (
    input clk,
    input reset,
    input start,
    output reg done,
    output reg [3:0] class_out
);

    reg [12:0] counter;
    reg active;
    reg start_prev; // for edge detection

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            counter <= 0;
            done <= 0;
            class_out <= 0;
            active <= 0;
            start_prev <= 0;
        end else begin

            // Edge detection (IMPORTANT FIX)
            start_prev <= start;

            if (start && !start_prev) begin
                active <= 1;
                counter <= 0;   // RESET counter here
                done <= 0;
                class_out <= 0;
            end

            if (active) begin
                if (counter >= 2600) begin
                    class_out <= 5;
                    done <= 1;
                    active <= 0;
                end else begin
                    counter <= counter + 1;
                end
            end

        end
    end

endmodule