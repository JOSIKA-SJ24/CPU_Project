module dmem_m10k #(
    parameter INIT_FILE = "data.hex"
)(
    output reg [15:0] q,
    input [15:0] d,
    input [5:0] write_address, read_address,
    input we, re, clk
);
    // force M10K ram style
    reg [15:0] mem [63:0] /* synthesis ramstyle = "no_rw_check, M10K" */;
    initial $readmemh(INIT_FILE, mem);

    always @ (posedge clk) begin
        if (we) begin
            mem[write_address] <= d;
        end
        if (re) begin
            q <= mem[read_address]; // q doesn't get d in this clock cycle
        end
    end
endmodule
