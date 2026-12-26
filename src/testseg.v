// Testbench for stopwatch_7Seg
// Simulates reset, start, run, and stop transitions at 50 MHz

module testseg;
    reg clk = 0, reset = 0, start = 0, stop = 0;
    wire [7:0] segments;
    wire [3:0] enable;
    wire [3:0] led_sec_ones, led_sec_tens, led_min_ones, led_min_tens;

    stopwatch_7Seg uut (
        .clk(clk),
        .reset(reset),
        .start(start),
        .stop(stop),
        .segments(segments),
        .enable(enable),
        .led_sec_ones(led_sec_ones),
        .led_sec_tens(led_sec_tens),
        .led_min_ones(led_min_ones),
        .led_min_tens(led_min_tens)
    );

    // Generate 50 MHz clock (20 ns period)
    always #10 clk = ~clk;

    initial begin
        $display("Starting Stopwatch Test...");
        $monitor("T=%0t | EN=%b SEG=%b | %d%d:%d%d",
                 $time, enable, segments,
                 led_min_tens, led_min_ones,
                 led_sec_tens, led_sec_ones);

        // Initial reset
        reset = 1; #100;
        reset = 0;

        // Start stopwatch
        start = 1; #50;
        start = 0;

        // Run simulation
        repeat (6) #20000000;

        // Stop stopwatch
        stop = 1; #50;
        stop = 0;

        // Hold stopped state
        repeat (2) #20000000;
        $finish;
    end
endmodule
