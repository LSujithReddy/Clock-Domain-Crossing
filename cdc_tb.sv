`include"cdc.sv"
module cdc_testbench;

// Clock generation
logic clk_a, clk_b;
logic rst_n;
logic data_in;
logic unsafe_sync, safe_sync;

// Instantiate DUT
cdc_comparison DUT (
    .clk_a(clk_a),
    .clk_b(clk_b),
    .rst_n(rst_n),
    .data_in(data_in),
    .unsafe_sync(unsafe_sync),
    .safe_sync(safe_sync)
);

// Clock A: 100 MHz (10ns period)
initial begin
    clk_a = 0;
    forever #5 clk_a = ~clk_a;
end

// Clock B: 83.33 MHz (12ns period) - Different frequency!
initial begin
    clk_b = 0;
    forever #6 clk_b = ~clk_b;
end

// Test stimulus
initial begin
    // Initialize
    rst_n = 0;
    data_in = 0;
    
    // Reset release
    #20 rst_n = 1;
    
    // Test pattern: Toggle data_in to see CDC behavior
    #30  data_in = 1;
    #50  data_in = 0;
    #40  data_in = 1;
    #25  data_in = 0;    // Short pulse
    #15  data_in = 1;
    #70  data_in = 0;
    #35  data_in = 1;
    #45  data_in = 0;
    
    // End simulation
    #100 $finish;
end

initial begin
    
    // Monitor outputs
    $monitor("Time=%0t: clk_a=%b clk_b=%b data_in=%b unsafe=%b safe=%b", 
             $time, clk_a, clk_b, data_in, unsafe_sync, safe_sync);
end

endmodule
