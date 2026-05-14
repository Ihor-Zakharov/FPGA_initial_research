module my_wire(
    input  logic a,
    input logic b,

    output logic x,
    output logic y
);
    assign x = a; 
    assign y = b;

endmodule