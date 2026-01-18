class ahb_driver extends uvm_driver#(tx);
  `uvm_component_utils(ahb_driver)
  virtual ahb_intf vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if(!uvm_config_db#(virtual ahb_if)::get(this, "", "ahb_vif", vif))
      `uvm_fatal("DRV", "No AHB interface found")
  endfunction

  task run_phase(uvm_phase phase);
    vif.htrans <= 0; // IDLE
    forever begin
      seq_item_port.get_next_item(req);
      // AHB Address Phase
      @(posedge vif.clk);
      vif.haddr <= req.addr;
      vif.hwrite <= req.write;
      vif.htrans <= 2; // NONSEQ
      
      // AHB Data Phase
      @(posedge vif.clk);
      if(req.write) vif.hwdata <= req.data;
      vif.htrans <= 0; // IDLE (Simulating single transfer)

      // Wait for Bridge to be ready
      while(vif.hready === 0) @(posedge vif.clk);
      
      req.data = vif.hrdata; // Capture read data
      seq_item_port.item_done();
    end
  endtask
endclass
