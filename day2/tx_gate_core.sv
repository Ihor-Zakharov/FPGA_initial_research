module counter_enable
#(
    parameter WIDTH = 32,
)
(
    input  logic clk,
    input  logic rst,
    input  logic m_axis_valid,
    input  logic m_axis_ready,
    input  logic m_axis_last,

    output logic tx_gate,
    output logic [WIDTH - 1:0] N_PULSE,
    output logic [WIDTH - 1:0] N_PRI,
    output logic [WIDTH - 1:0] sample_idx
);

  assign handshake = m_axis_valid & m_axis_ready;

  always_ff @(posedge clk) begin
    tx_gate = 1;

    if (rst)
      sample_idx <= 1'b0;   
    
    else if (handshake) begin
      if (sample_idx >= N_PRI-1)
        sample_idx <= '0;
        tx_gate = 0;
      else if (m_axis_last)
        sample_idx <= '0;
        tx_gate = 0;
      else 
        sample_idx <= sample_idx + 1'b1;      
    end
end

endmodule