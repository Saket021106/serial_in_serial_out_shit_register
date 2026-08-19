module serial_in_serial_out (
    input wire clk,
    input wire s_in,
    output wire s_out
);

    reg [3:0] q;

    always @(posedge clk) begin
        q <= {q[2:0], s_in}; 
    end

    assign s_out = q[3];

endmodule
