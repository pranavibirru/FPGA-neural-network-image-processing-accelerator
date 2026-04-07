`timescale 1ns/1ps

module tb_top;
    reg clk;
    reg reset;
    reg start;
    wire done;
    wire [3:0] class_out;

    top_ai uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .done(done),
        .class_out(class_out)
    );

    // 100MHz Clock (10ns period)
    always #5 clk = ~clk;

    initial begin
        // Initialize everything
        clk = 0;
        reset = 1;
        start = 0;

        // Hold reset for 100ns
        #100 reset = 0;

        // Brief Start Pulse
        #50 start = 1;
        #10 start = 0;

        // Wait until 'done' is triggered
        wait(done == 1);

        // Add extra delay to reach the 35us mark in your screenshot
        #8000; 

        $display("Final Class Output: %d", class_out);
        $finish; // This will stop the simulation at the 35us mark
    end
endmodule