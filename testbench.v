// Testbench for traffic light controller
`include "traffic.v"

module tb1;
    reg clock, in;              // clock and car input
    wire [2:0] hwy, normal;     // {red, green, yellow}

    // DUT
    trafficlight DUT(clock, in, hwy, normal);

    // clock: rising edges at 10, 30, 50 ...
    always #10 clock = ~clock;

    initial begin
        $dumpfile("traffic.vcd");
        $dumpvars(0, tb1);
        $monitor($time, " clock=%b, in=%b, hwy=%b, normal=%b",
                 clock, in, hwy, normal);

        clock = 0;
        in = 0;

        // first car (stays for a while)
        #40  in = 1;    // t = 40
        #100 in = 0;    // t = 140

        // second car (leaves early)
        #160 in = 1;    // t = 300
        #40  in = 0;    // t = 340

        #60  $finish;   // t = 400
    end
endmodule
