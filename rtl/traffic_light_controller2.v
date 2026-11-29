
module traffic_light_controller(
    input clk,
    input reset,
    input timer_done,

    output reg [2:0] road_A,
    output reg [2:0] road_B,
    output reg [3:0] duration
);

    localparam A_GREEN  = 2'b00;
    localparam A_YELLOW = 2'b01;
    localparam B_GREEN  = 2'b10;
    localparam B_YELLOW = 2'b11;

    reg [1:0] present_state, next_state;

    always @(*) begin
        case (present_state)

            A_GREEN:
                if (timer_done)
                    next_state = A_YELLOW;
                else
                    next_state = A_GREEN;

            A_YELLOW:
                if (timer_done)
                    next_state = B_GREEN;
                else
                    next_state = A_YELLOW;

            B_GREEN:
                if (timer_done)
                    next_state = B_YELLOW;
                else
                    next_state = B_GREEN;

            B_YELLOW:
                if (timer_done)
                    next_state = A_GREEN;
                else
                    next_state = B_YELLOW;

            default: next_state = A_GREEN;

        endcase
    end

    always @(posedge clk) begin
        if (reset)
            present_state <= A_GREEN;
        else
            present_state <= next_state;
    end

    always @(*) begin
        case (present_state)

            A_GREEN: begin
                road_A = 3'b001;
                road_B = 3'b100;
                duration = 4'd10;
            end

            A_YELLOW: begin
                road_A = 3'b010;
                road_B = 3'b100;
                duration = 4'd3;
            end

            B_GREEN: begin
                road_A = 3'b100;
                road_B = 3'b001;
                duration = 4'd10;
            end

        B_YELLOW: begin
                road_A = 3'b100;
                road_B = 3'b010;
                duration = 4'd3;
            end

            default: begin
                road_A = 3'b100;
                road_B = 3'b100;
                duration = 4'd10;
            end

        endcase
    end

endmodule


// MODULE 2: TRAFFIC TIMER

module traffic_timer(
    input clk,
    input reset,
    input [3:0] duration,
    output timer_done
);

    reg [3:0] count;

    assign timer_done = (count == duration - 1'b1);

    always @(posedge clk) begin
        if (reset)
            count <= 4'd0;

        else if (timer_done)
            count <= 4'd0;

        else
            count <= count + 1'b1;
    end

endmodule


// MODULE 3: TOP-LEVEL SYSTEM

module traffic_system(
    input clk,
    input reset,
    output [2:0] road_A,
    output [2:0] road_B
);

    wire [3:0] duration;
    wire timer_done;

    traffic_timer timer1(
        .clk(clk),
        .reset(reset),
        .duration(duration),
        .timer_done(timer_done)
    );

    traffic_light_controller controller1(
        .clk(clk),
        .reset(reset),
        .timer_done(timer_done),
        .duration(duration),
        .road_A(road_A),
        .road_B(road_B)
    );

endmodule
