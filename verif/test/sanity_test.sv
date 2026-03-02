////////////////////////////////////////////////////////////////////////////////
//
// Filename : sanity_test.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class sanity_test extends uvm_test;

  `uvm_component_utils(sanity_test)

  function new(string name="sanity_test", uvm_component parent);
    super.new(name, parent);
  endfunction
  
  environment env;
  ahb_seq hseq;
  apb_seq pseq;

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = environment::type_id::create("env", this);
    hseq = ahb_seq::type_id::create("hseq", this);
    pseq = apb_seq::type_id::create("pseq", this);
  endfunction

  task run_phase(uvm_phase phase);    
    phase.raise_objection(this);
    
    repeat(1) begin
      hseq.start(env.ahb_agent.sqr);
      pseq.start(env.apb_agent.sqr);
    end
    
    #100;
    phase.drop_objection(this);
  endtask
endclass
