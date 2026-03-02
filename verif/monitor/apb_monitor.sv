////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_monitor.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class apb_monitor extends uvm_monitor;
  
  `uvm_component_utils(apb_monitor)
  
  function new(string name="apb_monitor",uvm_component parent);
    super.new(name,parent);
  endfunction 
  
  virtual apb_intf vif;
  uvm_analysis_port #(apb_item) analysis_port;
  apb_item item;

  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.hclk);
      if (vif.psel && vif.penable) begin // Strobe cycle
        item = apb_item::type_id::create("item");
        item.addr  = vif.paddr;
        item.write = vif.pwrite;
        if (vif.pwrite) item.wdata = vif.pwdata;
        else            item.rdata = vif.prdata;
        analysis_port.write(item);
      end
    end
  endtask
endclass
