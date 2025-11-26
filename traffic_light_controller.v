module traffic_light_controller(
    input clk,              // System Clock
    input rst,              // Active High Reset
    input emergency,        // Priority switch (1 = Emergency Vehicle)
    output reg [2:0] light_NS, // North-South Lights (Red, Yellow, Green)
    output reg [2:0] light_EW  // East-West Lights (Red, Yellow, Green)
    );

    // --- State Encoding ---
    localparam S0_NS_GO = 2'b00; // NS Green,  EW Red
    localparam S1_NS_YL = 2'b01; // NS Yellow, EW Red
    localparam S2_EW_GO = 2'b10; // NS Red,    EW Green
    localparam S3_EW_YL = 2'b11; // NS Red,    EW Yellow

    // --- Light Color Encoding (R, Y, G) ---
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    // --- Timing Parameters ---
    // Change this value based on your context!
    // For Simulation: Use 50
    // For 100MHz Board: Use 100000000
    parameter CLKS_PER_SEC = 50; 
    
    // Duration for lights (in seconds logic)
    parameter GREEN_TIME = 4; // 4 seconds
    parameter YELLOW_TIME = 2; // 2 seconds

    reg [1:0] state, next_state;
    reg [31:0] counter;      // Counter for one second
    reg [31:0] time_count;   // Counter for state duration

    // --- 1. Timer Logic ---
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            counter <= 0;
            time_count <= 0;
        end else if (emergency) begin
            // Reset timers during emergency
            counter <= 0;
            time_count <= 0;
        end else begin
            if (counter < CLKS_PER_SEC - 1) begin
                counter <= counter + 1;
            end else begin
                counter <= 0; // 1 second has passed
                time_count <= time_count + 1;
            end
        end
    end

    // --- 2. State Transition Logic (FSM) ---
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= S0_NS_GO; // Reset to NS Green
        end else if (emergency) begin
            state <= S0_NS_GO; // Emergency priority: Force NS Green
        end else begin
            // State switching based on time
            case (state)
                S0_NS_GO: if (time_count >= GREEN_TIME) begin
                              state <= S1_NS_YL;
                              time_count <= 0; // Reset time for next state
                              counter <= 0;
                          end
                S1_NS_YL: if (time_count >= YELLOW_TIME) begin
                              state <= S2_EW_GO;
                              time_count <= 0;
                              counter <= 0;
                          end
                S2_EW_GO: if (time_count >= GREEN_TIME) begin
                              state <= S3_EW_YL;
                              time_count <= 0;
                              counter <= 0;
                          end
                S3_EW_YL: if (time_count >= YELLOW_TIME) begin
                              state <= S0_NS_GO;
                              time_count <= 0;
                              counter <= 0;
                          end
                default: state <= S0_NS_GO;
            endcase
        end
    end

    // --- 3. Output Logic ---
    always @(*) begin
        case (state)
            S0_NS_GO: begin
                light_NS = GREEN;
                light_EW = RED;
            end
            S1_NS_YL: begin
                light_NS = YELLOW;
                light_EW = RED;
            end
            S2_EW_GO: begin
                light_NS = RED;
                light_EW = GREEN;
            end
            S3_EW_YL: begin
                light_NS = RED;
                light_EW = YELLOW;
            end
            default: begin
                light_NS = RED;
                light_EW = RED;
            end
        endcase
    end
endmodule