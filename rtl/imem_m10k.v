
module imem_m10k #(
    parameter INIT_FILE = "program.hex"
)(
    output reg [31:0] q,
    input [5:0] read_address,
    input       re,
    input 	    clk
);
    // force M10K ram style
    reg [31:0] mem [63:0] /* synthesis ramstyle = "no_rw_check, M10K" */;
    initial $readmemh(INIT_FILE, mem);

    always @ (posedge clk) begin
	if (re) begin
            q <= mem[read_address];
        end
    end
endmodule
