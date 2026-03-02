////////////////////////////////////////////////////////////////////////////////
//
// Filename : environment.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
//////////////////////////////////////////////////////////////////////////////////


class environment extends uvm_env;
  
  //factory registration 
  `uvm_component_utils(environment)

  //constructor
  function new(string name="environment",uvm_component parent);
    super.new(name,parent);
  endfunction

  //declarations
  ahb_master_agent ahb_agent; 
  apb_slave_agent  apb_agent;
  env_scb scb;

  // build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ahb_agent = ahb_master_agent::type_id::create("ahb_agent",this);
    apb_agent = apb_slave_agent::type_id::create("apb_agent",this);
    scb = env_scb::type_id::create("scb",this);
  endfunction

  //connect phase
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);   
    ahb_agent.mon.analysis_port.connect(scb.ahb_export);
    apb_agent.mon.analysis_port.connect(scb.apb_export);
  endfunction

endclass
