// Counter sampler with a write-only AXI4 master, Verilog-2001.
// One outstanding, single-beat write; repeatedly overwrites BASE_ADDR.
// Set BASE_ADDR from THIS master's Address Editor map before implementation.
// BASE_ADDR must be aligned to DATA_WIDTH/8 bytes; the full beat must fit BRAM.
// All inputs must be synchronous to aclk. No CDC or sample FIFO is included.
// enable=0 stops new samples but finishes any write already launched.
// Before DFX: disable, wait for busy=0, then isolate/reset the RP.
// Never reset/reconfigure this master while it has an outstanding transaction.
module counter_axi_writer #(
    parameter integer ADDR_WIDTH = 64,
    parameter integer DATA_WIDTH = 128,
    parameter integer SAMPLE_WIDTH = 5,
    parameter [ADDR_WIDTH-1:0] BASE_ADDR = {ADDR_WIDTH{1'b0}},
    parameter integer SAMPLE_INTERVAL_CYCLES = 1000000
)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 aclk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF M_AXI, ASSOCIATED_RESET aresetn" *)
    input wire aclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 aresetn RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *)
    input wire aresetn,
    input wire enable,
    input wire [SAMPLE_WIDTH-1:0] sample_data,
    output wire busy,
    output reg write_done,
    output reg error_sticky,
    output reg [1:0] last_bresp,

    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWID" *)
    (* X_INTERFACE_PARAMETER = "PROTOCOL AXI4, READ_WRITE_MODE WRITE_ONLY" *)
    output wire [0:0] m_axi_awid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWADDR" *)
    output wire [ADDR_WIDTH-1:0] m_axi_awaddr,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWLEN" *)
    output wire [7:0] m_axi_awlen,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWSIZE" *)
    output wire [2:0] m_axi_awsize,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWBURST" *)
    output wire [1:0] m_axi_awburst,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWLOCK" *)
    output wire m_axi_awlock,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWCACHE" *)
    output wire [3:0] m_axi_awcache,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWPROT" *)
    output wire [2:0] m_axi_awprot,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWQOS" *)
    output wire [3:0] m_axi_awqos,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWVALID" *)
    output reg m_axi_awvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI AWREADY" *)
    input wire m_axi_awready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI WDATA" *)
    output reg [DATA_WIDTH-1:0] m_axi_wdata,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI WSTRB" *)
    output wire [DATA_WIDTH/8-1:0] m_axi_wstrb,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI WLAST" *)
    output wire m_axi_wlast,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI WVALID" *)
    output reg m_axi_wvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI WREADY" *)
    input wire m_axi_wready,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI BID" *)
    input wire [0:0] m_axi_bid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI BRESP" *)
    input wire [1:0] m_axi_bresp,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI BVALID" *)
    input wire m_axi_bvalid,
    (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 M_AXI BREADY" *)
    output wire m_axi_bready
);
    function integer clog2;
        input integer value;
        integer v;
        begin
            v = value - 1;
            clog2 = 0;
            while (v > 0) begin
                v = v >> 1;
                clog2 = clog2 + 1;
            end
        end
    endfunction

    localparam [1:0] IDLE = 2'd0, SEND = 2'd1, RESPONSE = 2'd2;
    localparam [2:0] AXI_SIZE = clog2(DATA_WIDTH/8);
    reg [1:0] state;
    reg [31:0] interval_count;

    assign m_axi_awid = 1'b0;
    assign m_axi_awaddr = BASE_ADDR;
    assign m_axi_awlen = 8'd0;       // One beat per write.
    assign m_axi_awsize = AXI_SIZE; // Full data-bus width.
    assign m_axi_awburst = 2'b01;   // INCR; one beat only.
    assign m_axi_awlock = 1'b0;
    assign m_axi_awcache = 4'b0000;
    assign m_axi_awprot = 3'b000;
    assign m_axi_awqos = 4'b0000;
    assign m_axi_wstrb = {(DATA_WIDTH/8){1'b1}};
    assign m_axi_wlast = 1'b1;
    assign m_axi_bready = (state == RESPONSE);
    assign busy = (state != IDLE);

    always @(posedge aclk) begin
        if (!aresetn) begin
            state <= IDLE;
            interval_count <= 0;
            m_axi_awvalid <= 1'b0;
            m_axi_wvalid <= 1'b0;
            m_axi_wdata <= {DATA_WIDTH{1'b0}};
            write_done <= 1'b0;
            error_sticky <= 1'b0;
            last_bresp <= 2'b00;
        end else begin
            write_done <= 1'b0;
            case (state)
                IDLE: begin
                    if (!enable || error_sticky) begin
                        interval_count <= 0;
                    end else if (interval_count == SAMPLE_INTERVAL_CYCLES-1) begin
                        interval_count <= 0;
                        // Capture once. WDATA remains stable through backpressure.
                        m_axi_wdata <= {{(DATA_WIDTH-SAMPLE_WIDTH){1'b0}}, sample_data};
                        m_axi_awvalid <= 1'b1;
                        m_axi_wvalid <= 1'b1;
                        state <= SEND;
                    end else begin
                        interval_count <= interval_count + 1'b1;
                    end
                end
                SEND: begin
                    // AW and W can be accepted in either order.
                    if (m_axi_awvalid && m_axi_awready)
                        m_axi_awvalid <= 1'b0;
                    if (m_axi_wvalid && m_axi_wready)
                        m_axi_wvalid <= 1'b0;
                    if ((!m_axi_awvalid || m_axi_awready) &&
                        (!m_axi_wvalid || m_axi_wready))
                        state <= RESPONSE;
                end
                RESPONSE: begin
                    if (m_axi_bvalid) begin
                        last_bresp <= m_axi_bresp;
                        // Non-exclusive writes expect OKAY; halt on any other response.
                        if (m_axi_bresp != 2'b00)
                            error_sticky <= 1'b1;
                        else
                            write_done <= 1'b1;
                        state <= IDLE;
                    end
                end
                default: state <= IDLE;
            endcase
        end
    end

    // Simulation checks only; supported DATA_WIDTH values match common AXI IP.
    // synthesis translate_off
    initial begin
        if (DATA_WIDTH != 32 && DATA_WIDTH != 64 && DATA_WIDTH != 128 &&
            DATA_WIDTH != 256 && DATA_WIDTH != 512) begin
            $display("ERROR: DATA_WIDTH must be 32, 64, 128, 256, or 512");
            $finish;
        end
        if (SAMPLE_WIDTH < 1 || SAMPLE_WIDTH > DATA_WIDTH ||
            SAMPLE_INTERVAL_CYCLES < 1 || ADDR_WIDTH < 12) begin
            $display("ERROR: Invalid sample width, interval, or address width");
            $finish;
        end
        if ((BASE_ADDR % (DATA_WIDTH/8)) != 0) begin
            $display("ERROR: BASE_ADDR must be aligned to DATA_WIDTH/8 bytes");
            $finish;
        end
    end
    // synthesis translate_on
endmodule
