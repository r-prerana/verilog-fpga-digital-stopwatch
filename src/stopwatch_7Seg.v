// Digital Stopwatch (00:00 to 59:59) with Start, Stop, Reset
// Displays on 4-digit multiplexed 7-segment display and 4-bit BCD LEDs
// Source: DSD Course Project — Team 7 (Gouri V K, Rekha D, Vasundhara G, R Prerana)

module stopwatch_7Seg(
    input clk,                  // 50 MHz FPGA clock
    input reset,                // Active-high reset
    input start,                // Start counting
    input stop,                 // Pause counting
    output reg [7:0] segments,  // Seven-segment cathode outputs (a..g, dp)
    output reg [3:0] enable,    // Digit enable outputs (EN1 to EN4, active-low)
    output [3:0] led_sec_ones,  // BCD LED output: seconds (ones)
    output [3:0] led_sec_tens,  // BCD LED output: seconds (tens)
    output [3:0] led_min_ones,  // BCD LED output: minutes (ones)
    output [3:0] led_min_tens   // BCD LED output: minutes (tens)
);

    // Clock divider (~6 Hz pulse from 50 MHz input via bit 22)
    reg [22:0] clk_div;
    wire clk_pulse;
    assign clk_pulse = clk_div[22];

    always @(posedge clk)
        clk_div <= clk_div + 1;

    // Stopwatch state control
    reg running = 0;
    always @(posedge clk_pulse or posedge reset) begin
        if (reset)
            running <= 0;
        else if (start)
            running <= 1;
        else if (stop)
            running <= 0;
    end

    // BCD Time counters (00:00 to 59:59)
    reg [3:0] sec_ones = 0, sec_tens = 0;
    reg [3:0] min_ones = 0, min_tens = 0;

    always @(posedge clk_pulse or posedge reset) begin
        if (reset) begin
            sec_ones <= 0; sec_tens <= 0;
            min_ones <= 0; min_tens <= 0;
        end else if (running) begin
            if (sec_ones < 9)
                sec_ones <= sec_ones + 1;
            else begin
                sec_ones <= 0;
                if (sec_tens < 5)
                    sec_tens <= sec_tens + 1;
                else begin
                    sec_tens <= 0;
                    if (min_ones < 9)
                        min_ones <= min_ones + 1;
                    else begin
                        min_ones <= 0;
                        if (min_tens < 5)
                            min_tens <= min_tens + 1;
                        else
                            min_tens <= 0;
                    end
                end
            end
        end
    end

    // Assign binary BCD LED outputs
    assign led_sec_ones = sec_ones;
    assign led_sec_tens = sec_tens;
    assign led_min_ones = min_ones;
    assign led_min_tens = min_tens;

    // Display multiplexing (~1 kHz refresh rate)
    reg [15:0] refresh_div;
    wire scan_clk;
    assign scan_clk = refresh_div[15];

    always @(posedge clk)
        refresh_div <= refresh_div + 1;

    reg [1:0] scan_sel = 0;
    always @(posedge scan_clk)
        scan_sel <= scan_sel + 1;

    wire [3:0] current_digit =
        (scan_sel == 2'd0) ? sec_ones :
        (scan_sel == 2'd1) ? sec_tens :
        (scan_sel == 2'd2) ? min_ones :
                             min_tens;

    always @(*) begin
        enable = 4'b1111;
        enable[scan_sel] = 0;
    end

    // Seven-segment BCD decoder
    always @(*) begin
        case (current_digit)
            4'd0: segments = 8'b11111100; // 0
            4'd1: segments = 8'b01100000; // 1
            4'd2: segments = 8'b11011010; // 2
            4'd3: segments = 8'b11110010; // 3
            4'd4: segments = 8'b01100110; // 4
            4'd5: segments = 8'b10110110; // 5
            4'd6: segments = 8'b10111110; // 6
            4'd7: segments = 8'b11100000; // 7
            4'd8: segments = 8'b11111110; // 8
            4'd9: segments = 8'b11110110; // 9
            default: segments = 8'b00000010; // -
        endcase
    end

endmodule
