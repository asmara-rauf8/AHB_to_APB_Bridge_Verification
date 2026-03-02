////////////////////////////////////////////////////////////////////////////////
//
// Filename : tb_top.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

module tb_top;
  logic clk;
  logic rst_n;

  ahb_intf ahb_vif(clk, rst_n);
  apb_intf apb_vif(clk, rst_n);
  
  import uvm_pkg::*;
  import pkg::*;


  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  initial begin
    rst_n = 0;
    #20 rst_n = 1;
  end

  // DUT
  Bridge_Top dut(
  .Hclk(clk),
  .Hresetn(rst_n),
  .Hwrite(ahb_vif.hwrite),
  .Hreadyin(ahb_vif.hready_in),
  .Hwdata(ahb_vif.hwdata),
  .Haddr(ahb_vif.haddr),
  .Htrans(ahb_vif.htrans),
  .Prdata(apb_intf.prdata),
  .Penable(apb_intf.penable),
  .Pwrite(apb_intf.pwrite),
  .Pselx(apb_intf.psel),
  .Paddr(apb_intf.paddr),
  .Pwdata(apb_intf.pwdata),
  .Hreadyout(ahb_vif.hready_out),
  .Hresp(ahb_vif.hresp),
  .Hrdata(ahb_vif.hrdata)
  );

  initial begin
    uvm_config_db #(virtual ahb_intf)::set(null, "*", "ahb_vif", ahb_vif);
    uvm_config_db #(virtual apb_intf)::set(null, "*", "apb_vif", apb_vif);
  end
  
  // run test
  initial begin
    run_test();
  end

  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars;
  end

endmodule
