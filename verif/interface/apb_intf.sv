interface apb_intf(input logic clk, input logic rst_n);
  logic [31:0] paddr;
  logic [31:0] pwdata;
  logic [31:0] prdata;
  logic        pwrite;
  logic        psel;
  logic        penable;
  logic        pready;
endinterface
