////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_driver.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class ahb_driver extends uvm_driver#(ahb_item);

  `uvm_component_utils(ahb_driver)
  
  function new(string name="ahb_driver",uvm_component parent);
    super.new(name,parent);
  endfunction

  virtual ahb_intf vif;
  ahb_item item;
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase); 
    forever begin
      seq_item_port.get_next_item(item);
      drive_transfer();
      seq_item_port.item_done();
    end
  endtask

  task drive_transfer();
  // Address phase
    @(posedge vif.hclk);
    vif.haddr  <= item.addr;
    vif.hwrite <= item.write;
    vif.htrans <= item.trans; // NONSEQ
    
    // Wait for Bridge to accept Address Phase
    do begin @(posedge vif.hclk); end 
    while (!vif.hready_out); 

    // Data Phase
    if (item.write) vif.hwdata <= item.wdata;
    else item.rdata = vif.hrdata; 
    
    // End of Data Phase
    vif.htrans <= 2'b00; // IDLE
  endtask
endclass
