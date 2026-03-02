////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_intf.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

interface apb_intf(input logic clk, input logic rst_n);
  //in
  logic [31:0] prdata;
  //out
  logic [31:0] paddr;
  logic [31:0] pwdata;
  logic        pwrite;
  logic [2:0]  psel;
  logic        penable;
  logic        pready;
endinterface
