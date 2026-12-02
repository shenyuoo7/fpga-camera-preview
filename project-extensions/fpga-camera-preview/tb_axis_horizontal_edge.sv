module tb_axis_horizontal_edge;
    bit clk = 0;
    always #5 clk = ~clk;
    logic rst_n = 0, edge_enable = 1;
    logic [7:0] threshold = 8'd20;
    logic [23:0] s_axis_tdata;
    logic s_axis_tvalid = 0, s_axis_tuser, s_axis_tlast;
    wire s_axis_tready;
    wire [23:0] m_axis_tdata;
    wire m_axis_tvalid, m_axis_tuser, m_axis_tlast;
    logic m_axis_tready = 0;
    int count = 0;
    axis_horizontal_edge dut (.*);

    task check_output(input logic [23:0] data, input bit sof, input bit eol);
        if ({m_axis_tvalid,m_axis_tdata,m_axis_tuser,m_axis_tlast} !== {1'b1,data,sof,eol})
            $fatal(1, "pixel %0d: got %h/%b/%b expected %h/%b/%b",
                   count, m_axis_tdata, m_axis_tuser, m_axis_tlast, data, sof, eol);
    endtask

    task pixel(input logic [23:0] data, input bit sof, input bit eol,
               input logic [23:0] expected, input int stall_cycles);
        @(negedge clk);
        s_axis_tvalid = 1;
        s_axis_tdata = data;
        s_axis_tuser = sof;
        s_axis_tlast = eol;
        m_axis_tready = 0;
        @(posedge clk);
        if (!s_axis_tready) $fatal(1, "empty output register cannot accept");
        #1;
        check_output(expected, sof, eol);
        @(negedge clk);
        s_axis_tvalid = 0;
        repeat (stall_cycles) begin
            @(posedge clk);
            if (s_axis_tready) $fatal(1, "stall did not propagate");
            #1;
            check_output(expected, sof, eol);
        end
        @(negedge clk);
        m_axis_tready = 1;
        @(posedge clk);
        #1;
        if (m_axis_tvalid) $fatal(1, "output was not drained");
        count++;
    endtask

    initial begin
        repeat (2) @(posedge clk);
        @(negedge clk);
        rst_n = 1;
        pixel(24'hffffff, 1, 0, 24'h000000, 3);
        pixel(24'h000000, 0, 0, 24'hffffff, 1);
        pixel(24'h141414, 0, 1, 24'h000000, 0); // Difference exactly equals threshold.
        pixel(24'hff0000, 0, 0, 24'h000000, 2); // New line has no left neighbour.
        threshold = 8'd255; // Takes effect at the next frame.
        pixel(24'h00ff00, 0, 0, 24'hffffff, 4);
        edge_enable = 0;
        pixel(24'h0000ff, 0, 1, 24'hffffff, 0);
        pixel(24'h234567, 1, 0, 24'h234567, 0);
        pixel(24'haabbcc, 0, 1, 24'haabbcc, 2);
        edge_enable = 1;
        pixel(24'h000000, 1, 0, 24'h000000, 0);
        pixel(24'hffffff, 0, 1, 24'h000000, 1); // New threshold prevents edges.
        @(negedge clk);
        rst_n = 0;
        @(posedge clk);
        #1;
        if (m_axis_tvalid || s_axis_tready) $fatal(1, "reset did not clear handshake");
        $display("PASS: %0d pixels with AXIS boundary and backpressure checks", count);
        $finish;
    end
endmodule
