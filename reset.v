module reset #(
    parameter integer CLK_FREQ_HZ = 50_000_000,
    parameter integer RESET_TIME_MS = 20,
    parameter integer COUNT_MAX =
        (CLK_FREQ_HZ / 1000) * RESET_TIME_MS
)(
    output reg  rst,
    input  wire clk
);

    localparam [1:0]
        FS_RESET_START  = 2'b00,
        FS_KEEP_LOW_RST = 2'b01,
        FS_RST_END      = 2'b10;

    localparam integer COUNT_WIDTH =
        (COUNT_MAX <= 1) ? 1 : $clog2(COUNT_MAX);

    reg [1:0] state = FS_RESET_START;
    reg [COUNT_WIDTH-1:0] count = {COUNT_WIDTH{1'b0}};

    initial begin
        rst = 1'b0;
    end

    always @(posedge clk) begin
        case (state)

            FS_RESET_START: begin
                rst   <= 1'b0;
                count <= {COUNT_WIDTH{1'b0}};
                state <= FS_KEEP_LOW_RST;
            end

            FS_KEEP_LOW_RST: begin
                rst <= 1'b0;

                if (count == COUNT_MAX - 1) begin
                    count <= {COUNT_WIDTH{1'b0}};
                    rst   <= 1'b1;
                    state <= FS_RST_END;
                end else begin
                    count <= count + 1'b1;
                end
            end

            FS_RST_END: begin
                rst   <= 1'b1;
                state <= FS_RST_END;
            end

            default: begin
                rst   <= 1'b0;
                count <= {COUNT_WIDTH{1'b0}};
                state <= FS_RESET_START;
            end

        endcase
    end

endmodule
