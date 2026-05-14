module my_wire(
    input  logic a,
    input logic b,

    output logic and_out,
    output logic or_out,
    output logic not_out,
    output logic xor_out
);
  assign and_out = a & b;
  assign or_out = a | b;
  assign not_out = ~a;
  assign xor_out = a ^ b;
endmodule