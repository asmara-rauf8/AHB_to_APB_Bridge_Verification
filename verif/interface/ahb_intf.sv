////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_intf.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////


interface ahb_intf(input logic clk, input logic rst_n);
  //in
  logic [31:0] haddr;
  logic [31:0] hwdata;
  logic        hwrite;
  logic [1:0]  htrans; 
  logic        hready_in;
  //out
  logic [31:0] hrdata;
  logic        hready_out;
  logic [1:0]  hresp;
endinterface
