module async_fifo #(
    parameter DATA_WIDTH = 8,
    parameter ADDR_WIDTH = 3
)(
    input  wire                    wr_clk,
    input  wire                    rd_clk,
    input  wire                    rst,

    input  wire                    wr_en,
    input  wire                    rd_en,

    input  wire [DATA_WIDTH-1:0]   din,

    output reg                     full,
    output reg                     empty,
    output reg [DATA_WIDTH-1:0]    dout
);

    localparam DEPTH = (1 << ADDR_WIDTH);

       reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

        reg [ADDR_WIDTH:0] wr_ptr_bin;
    reg [ADDR_WIDTH:0] rd_ptr_bin;

        reg [ADDR_WIDTH:0] wr_ptr_gray;
    reg [ADDR_WIDTH:0] rd_ptr_gray;

       reg [ADDR_WIDTH:0] wr_ptr_sync1;
    reg [ADDR_WIDTH:0] wr_ptr_sync2;

    reg [ADDR_WIDTH:0] rd_ptr_sync1;
    reg [ADDR_WIDTH:0] rd_ptr_sync2;

       wire [ADDR_WIDTH:0] wr_ptr_bin_next;
    wire [ADDR_WIDTH:0] rd_ptr_bin_next;

    wire [ADDR_WIDTH:0] wr_ptr_gray_next;
    wire [ADDR_WIDTH:0] rd_ptr_gray_next;

    assign wr_ptr_bin_next = wr_ptr_bin + (wr_en && !full);
    assign rd_ptr_bin_next = rd_ptr_bin + (rd_en && !empty);

    assign wr_ptr_gray_next = (wr_ptr_bin_next >> 1) ^ wr_ptr_bin_next;
    assign rd_ptr_gray_next = (rd_ptr_bin_next >> 1) ^ rd_ptr_bin_next;

        always @(posedge wr_clk or posedge rst) begin
        if (rst) begin
            wr_ptr_bin  <= {ADDR_WIDTH+1{1'b0}};
            wr_ptr_gray <= {ADDR_WIDTH+1{1'b0}};
        end
        else begin

            wr_ptr_bin  <= wr_ptr_bin_next;
            wr_ptr_gray <= wr_ptr_gray_next;
        end
    end

    always @(posedge wr_clk) begin
    if (wr_en && !full)
        mem[wr_ptr_bin[ADDR_WIDTH-1:0]] <= din;
end

        always @(posedge wr_clk or posedge rst) begin
        if (rst) begin
            rd_ptr_sync1 <= {ADDR_WIDTH+1{1'b0}};
            rd_ptr_sync2 <= {ADDR_WIDTH+1{1'b0}};
        end
        else begin
            rd_ptr_sync1 <= rd_ptr_gray;
            rd_ptr_sync2 <= rd_ptr_sync1;
        end
    end

        always @(posedge wr_clk or posedge rst) begin
        if (rst)
            full <= 1'b0;
        else begin
            full <= (wr_ptr_gray_next ==
                    {~rd_ptr_sync2[ADDR_WIDTH:ADDR_WIDTH-1],
                      rd_ptr_sync2[ADDR_WIDTH-2:0]});
        end
    end

        always @(posedge rd_clk or posedge rst) begin
        if (rst) begin
            rd_ptr_bin  <= {ADDR_WIDTH+1{1'b0}};
            rd_ptr_gray <= {ADDR_WIDTH+1{1'b0}};
            dout        <= {DATA_WIDTH{1'b0}};
        end
        else begin
            if (rd_en && !empty)
                dout <= mem[rd_ptr_bin[ADDR_WIDTH-1:0]];

            rd_ptr_bin  <= rd_ptr_bin_next;
            rd_ptr_gray <= rd_ptr_gray_next;
        end
    end

        always @(posedge rd_clk or posedge rst) begin
        if (rst) begin
            wr_ptr_sync1 <= {ADDR_WIDTH+1{1'b0}};
            wr_ptr_sync2 <= {ADDR_WIDTH+1{1'b0}};
        end
        else begin
            wr_ptr_sync1 <= wr_ptr_gray;
            wr_ptr_sync2 <= wr_ptr_sync1;
        end
    end

        always @(posedge rd_clk or posedge rst) begin
        if (rst)
            empty <= 1'b1;
        else
            empty <= (rd_ptr_gray_next == wr_ptr_sync2);
    end

endmodule
