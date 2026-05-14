module my_vectors(
    input  logic [7:0] data,

    output logic [3:0] low,
    output logic [7:4] high,
    output logic bit0
);

  assign low = data[3:0];
  assign high = data[7:4];

  assign bit0 = data[0];
endmodule