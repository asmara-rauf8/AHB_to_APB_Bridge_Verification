interface ahb_intf(input logic clk, input logic rst_n);
  logic [31:0] haddr;
  logic [31:0] hwdata;
  logic [31:0] hrdata;
  logic        hwrite;
  logic [1:0]  htrans; // 0=IDLE, 2=NONSEQ
  logic        hready;
endinterface
