////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_driver.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class apb_driver extends uvm_driver#(apb_item);

  `uvm_component_utils(apb_driver)
  
  function new(string name="apb_driver",uvm_component parent);
    super.new(name,parent);
  endfunction   
     
  virtual apb_intf vif;
  apb_item item;
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase); 
    forever begin
    seq_item_port.get_next_item(item);
      @(posedge vif.hclk);
      if (vif.psel && !vif.penable) begin
        if (!vif.pwrite) begin
          vif.prdata <= item.rdata; 
        end
        @(posedge vif.hclk); 
      end
    seq_item_port.item_done();
    end
  endtask
endclass
