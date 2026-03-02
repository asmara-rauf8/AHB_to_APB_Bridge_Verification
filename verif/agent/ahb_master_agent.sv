////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_master_agent.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////


class ahb_master_agent extends uvm_agent;

  `uvm_component_utils (ahb_master_agent)

  function new (string name="ahb_master_agent",uvm_component parent);
    super.new (name,parent);
  endfunction

  ahb_driver  drv;
  uvm_sequencer #(ahb_item) sqr;
  ahb_monitor  mon;
  virtual ahb_intf  vif;
  
  function void build_phase(uvm_phase phase);
    sqr = uvm_sequencer#(ahb_item)::type_id::create("sqr",this);
    drv = ahb_driver::type_id::create("drv",this);
    mon = ahb_monitor::type_id::create("mon",this);

    if (!(uvm_config_db #(virtual ahb_intf)::get(this,"","vif",vif))) begin
      `uvm_fatal("AHB AGENT","unable to get interface")
    end
   
    uvm_config_db #(virtual ahb_intf)::set(this, "drv", "vif", vif);
    uvm_config_db #(virtual ahb_intf)::set(this, "mon", "vif", vif);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    `uvm_info("AHB AGENT","Starting connect phase",UVM_NONE)
    drv.seq_item_port.connect(sqr.seq_item_export);
  endfunction

endclass

