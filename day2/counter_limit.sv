module counter_enable
#(
    parameter WIDTH = 4,
    parameter LIMIT = 10
)
(
    input  logic clk,
    input  logic rst,
    input  logic enable,

    output logic [WIDTH - 1:0] count
);

  always_ff @(posedge clk) begin
    if (rst)
        count <= 1'b0;   
    
    else if (enable) begin
      if (count == LIMIT - 1)
        count <= '0;
      else 
        count <= count + 1'b1;      
    end
end

endmodule