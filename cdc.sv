// Clock Domain Crossing (CDC) Examples
// Topic: Single-flop vs Two-flop Synchronizer

module cdc_comparison (
    input  logic clk_a,           // Source clock domain
    input  logic clk_b,           // Destination clock domain  
    input  logic rst_n,           // Reset (active low)
    input  logic data_in,         // Input from clock domain A
    output logic unsafe_sync,     // UNSAFE: Single-flop synchronizer
    output logic safe_sync        // SAFE: Two-flop synchronizer
);

// UNSAFE METHOD - DON'T USE IN REAL DESIGN

always_ff @(posedge clk_b or negedge rst_n) begin
    if (!rst_n)
        unsafe_sync <= 1'b0;
    else
        unsafe_sync <= data_in;   // RISKY! Can cause metastability
end

// SAFE METHOD - Two-Flop Synchronizer

logic sync_ff1, sync_ff2;

always_ff @(posedge clk_b or negedge rst_n) begin
    if (!rst_n) begin
        sync_ff1 <= 1'b0;
        sync_ff2 <= 1'b0;
    end else begin
        sync_ff1 <= data_in;      // First FF: May go metastable
        sync_ff2 <= sync_ff1;     // Second FF: Stable output
    end
end

assign safe_sync = sync_ff2;

// Additional CDC Techniques (for learning)


// Pulse Synchronizer (for single clock pulses)
logic pulse_sync_ff1, pulse_sync_ff2, pulse_sync_ff3;
logic pulse_out;

always_ff @(posedge clk_b or negedge rst_n) begin
    if (!rst_n) begin
        pulse_sync_ff1 <= 1'b0;
        pulse_sync_ff2 <= 1'b0; 
        pulse_sync_ff3 <= 1'b0;
    end else begin
        pulse_sync_ff1 <= data_in;
        pulse_sync_ff2 <= pulse_sync_ff1;
        pulse_sync_ff3 <= pulse_sync_ff2;
    end
end

// Edge detection for pulse
assign pulse_out = pulse_sync_ff2 & ~pulse_sync_ff3;

endmodule
