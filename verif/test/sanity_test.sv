class sanity_test extends uvm_test;
  `uvm_component_utils(sanity_test)
  bridge_env env;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = bridge_env::type_id::create("env", this);
  endfunction

  task run_phase(uvm_phase phase);
    bridge_item req;
    phase.raise_objection(this);
    
    repeat(5) begin
      req = bridge_item::type_id::create("req");
      env.ahb_seqr.start_item(req);
      assert(req.randomize());
      env.ahb_seqr.finish_item(req);
    end
    
    #100;
    phase.drop_objection(this);
  endtask
endclass
