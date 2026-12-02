module axis_horizontal_edge #(
    parameter integer R_LSB = 16,
    parameter integer G_LSB = 8,
    parameter integer B_LSB = 0
) (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        edge_enable,
    input  logic [7:0]  threshold,
    input  logic [23:0] s_axis_tdata,
    input  logic        s_axis_tvalid,
    output logic        s_axis_tready,
    input  logic        s_axis_tuser,
    input  logic        s_axis_tlast,
    output logic [23:0] m_axis_tdata,
    output logic        m_axis_tvalid,
    input  logic        m_axis_tready,
    output logic        m_axis_tuser,
    output logic        m_axis_tlast
);
    logic [15:0] weighted;
    logic [7:0] luminance, previous, difference, active_threshold;
    logic start_of_line, frame_edge, use_edge;
    logic [7:0] use_threshold;

    assign weighted = 16'd77 * s_axis_tdata[R_LSB+:8] +
                      16'd150 * s_axis_tdata[G_LSB+:8] +
                      16'd29 * s_axis_tdata[B_LSB+:8];
    assign luminance = weighted[15:8];
    assign difference = luminance >= previous ? luminance - previous : previous - luminance;
    assign use_edge = s_axis_tuser ? edge_enable : frame_edge;
    assign use_threshold = s_axis_tuser ? threshold : active_threshold;
    assign s_axis_tready = rst_n && (!m_axis_tvalid || m_axis_tready);

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            m_axis_tvalid <= 1'b0;
            m_axis_tdata <= '0;
            m_axis_tuser <= 1'b0;
            m_axis_tlast <= 1'b0;
            start_of_line <= 1'b1;
            previous <= '0;
            frame_edge <= 1'b0;
            active_threshold <= '0;
        end else if (s_axis_tready) begin
            m_axis_tvalid <= s_axis_tvalid;
            if (s_axis_tvalid) begin
                m_axis_tuser <= s_axis_tuser;
                m_axis_tlast <= s_axis_tlast;
                previous <= luminance;
                start_of_line <= s_axis_tlast;
                if (s_axis_tuser) begin
                    frame_edge <= edge_enable;
                    active_threshold <= threshold;
                end
                if (use_edge)
                    m_axis_tdata <= (!start_of_line && !s_axis_tuser && difference > use_threshold)
                                   ? 24'hffffff : 24'h000000;
                else
                    m_axis_tdata <= s_axis_tdata;
            end
        end
    end
endmodule
