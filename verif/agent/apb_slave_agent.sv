////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_slave_agent.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////


class apb_slave_agent extends uvm_agent;

  `uvm_component_utils (apb_slave_agent)

  function new (string name="apb_slave_agent",uvm_component parent);
    super.new (name,parent);
  endfunction

  apb_driver  drv;
  uvm_sequencer #(apb_item) sqr;
  apb_monitor  mon;
  virtual apb_intf  vif;
  
  function void build_phase(uvm_phase phase);
    sqr = uvm_sequencer#(apb_item)::type_id::create("sqr",this);
    drv = apb_driver::type_id::create("drv",this);
    mon = apb_monitor::type_id::create("mon",this);

    if (!(uvm_config_db #(virtual apb_intf)::get(this,"","vif",vif))) begin
      `uvm_fatal("APB AGENT","unable to get interface")
    end
   
    uvm_config_db #(virtual apb_intf)::set(this, "drv", "vif", vif);
    uvm_config_db #(virtual apb_intf)::set(this, "mon", "vif", vif);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("APB AGENT","Starting connect phase",UVM_NONE)
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction

endclass

