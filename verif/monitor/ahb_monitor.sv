////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_monitor.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class ahb_monitor extends uvm_monitor;

  `uvm_component_utils(ahb_monitor)
  
  function new(string name="ahb_monitor",uvm_component parent);
    super.new(name,parent);
  endfunction 
  
  uvm_analysis_port#(ahb_item) analysis_port;
  virtual ahb_intf vif;
  ahb_item item;

  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.hclk);
      if (vif.hready_out && (vif.htrans > 1)) begin  //vif.hsel
        item = ahb_item::type_id::create("item");
        item.addr  = vif.haddr;
        item.write = vif.hwrite;
        
        // Wait for Data Phase (Bridge inserts wait states here)
        do begin @(posedge vif.hclk); end
        while (!vif.hready_out);
        
        if (vif.hwrite) item.wdata = vif.hwdata;
        else            item.rdata = vif.hrdata;
        analysis_port.write(item);
      end
    end
  endtask
endclass
