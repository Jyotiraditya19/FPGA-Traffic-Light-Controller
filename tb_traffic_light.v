`timescale 1ns / 1ps

module tb_traffic_light;

    // Inputs
    reg clk;
    reg rst;
    reg emergency;

    // Outputs
    wire [2:0] light_NS;
    wire [2:0] light_EW;

    // Instantiate the Unit Under Test (UUT)
    traffic_light_controller uut (
        .clk(clk), 
        .rst(rst), 
        .emergency(emergency), 
        .light_NS(light_NS), 
        .light_EW(light_EW)
    );

    // Clock Generation (10ns period = 100MHz)
    always #5 clk = ~clk;

    initial begin
        // Initialize Inputs
        clk = 0;
        rst = 1;
        emergency = 0;

        // Wait 100 ns for global reset to finish
        #100;
        rst = 0;
        
        $display("--- Simulation Start: Normal Operation ---");
        // Let it run through a full cycle (Green -> Yellow -> Red)
        // Since CLKS_PER_SEC is 50 in code, and period is 10ns:
        // 1 sec sim time = 50 * 10ns = 500ns. 
        // 4 seconds (Green) = 2000ns.
        
        #4000; 

        $display("--- Testing Emergency Override ---");
        // Activate Emergency
        emergency = 1;
        #1000;
        
        // Deactivate Emergency
        emergency = 0;
        $display("--- Returning to Normal Operation ---");
        
        #3000;
        $stop;
    end
      
endmodule