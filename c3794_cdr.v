module c3794_cdr #(
    parameter integer OVERSAMPLE  = 16,
    parameter integer LOCK_EDGES  = 8,
    parameter integer LOST_TIMEOUT = 128
)(
    input  wire CLK16,       // 32.768 MHz reference clock
    input  wire RESET,       // Active-high reset
    input  wire RX_IN,       // Asynchronous serial input

    output wire RX_DATA,     // Synchronized serial input
    output wire RX_CE,       // One-cycle bit-sampling enable
    output reg  CDR_LOCK
);

    // Synchronizer for asynchronous input
    reg [1:0] sync_ff;
    reg rx_prev;

    wire edge_detected;
    assign RX_DATA = sync_ff[1];
    assign edge_detected = sync_ff[1] ^ rx_prev;

    // Phase counter
    reg [3:0] phase_count;
    reg [15:0] edge_count;
    reg [15:0] no_edge_count;

    // With this synchronizer and edge detector, the detected
    // transition arrives a few CLK16 cycles after the wire edge.
    // Sampling at phase 5 approximately compensates for that delay.
    localparam integer SAMPLE_PHASE = 5;

    // Generate a clock enable, not a separate fabric clock.
    assign RX_CE = CDR_LOCK &&
                   (phase_count == SAMPLE_PHASE);

    always @(posedge CLK16) begin
        if (!RESET) begin
            sync_ff      <= 2'b00;
            rx_prev      <= 1'b0;
            phase_count  <= 4'd0;
            edge_count   <= 16'd0;
            no_edge_count <= 16'd0;
            CDR_LOCK     <= 1'b0;
        end else begin
            sync_ff <= {sync_ff[0], RX_IN};
            rx_prev <= sync_ff[1];

            if (edge_detected) begin
                // Each transition is treated as a bit-boundary
                // timing reference.
                phase_count   <= 4'd0;
                no_edge_count <= 16'd0;

                if (edge_count < LOCK_EDGES)
                    edge_count <= edge_count + 1'b1;

                if (edge_count >= LOCK_EDGES - 1)
                    CDR_LOCK <= 1'b1;
            end else begin
                // Free-run at 16 clocks per serial bit.
                if (phase_count == OVERSAMPLE - 1)
                    phase_count <= 4'd0;
                else
                    phase_count <= phase_count + 1'b1;

                // Drop lock if transitions disappear too long.
                if (no_edge_count < LOST_TIMEOUT)
                    no_edge_count <= no_edge_count + 1'b1;

                if (no_edge_count >= LOST_TIMEOUT - 1) begin
                    CDR_LOCK      <= 1'b0;
                    edge_count    <= 16'd0;
                    phase_count   <= 4'd0;
                    no_edge_count <= 16'd0;
                end
            end
        end
    end

endmodule
