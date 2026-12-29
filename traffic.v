// Traffic light controller using FSM
// Highway gets priority unless car is present on normal road

module trafficlight(
    input        clock, in,     // in = car on normal road
    output [2:0] hwy, normal    // {red, green, yellow}
);

parameter s0 = 3'd0, s1 = 3'd1, s2 = 3'd2, s3 = 3'd3, s4 = 3'd4;
parameter red = 3'b100, green = 3'b010, yellow = 3'b001;

reg [2:0] state = s0;

always @(posedge clock)
    case (state)
        s0: if (in)  state <= s1;
        s1:          state <= s2;
        s2:          state <= s3;
        s3: if (!in) state <= s4;
        default:     state <= s0;
    endcase

assign hwy    = (state == s0) ? green : (state == s1) ? yellow : red;
assign normal = (state == s3) ? green : (state == s4) ? yellow : red;

endmodule
