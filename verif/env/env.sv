class env extends uvm_env;
  `uvm_component_utils(env)
  
  ahb_driver    ahb_drv;
  ahb_sequencer ahb_seqr;
  ahb_monitor   ahb_mon;
  
  apb_driver    apb_drv; // Slave
  apb_monitor   apb_mon;
  
  bridge_scoreboard scb;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    ahb_drv = ahb_driver::type_id::create("ahb_drv", this);
    ahb_seqr = ahb_sequencer::type_id::create("ahb_seqr", this);
    ahb_mon = ahb_monitor::type_id::create("ahb_mon", this);
    
    apb_drv = apb_driver::type_id::create("apb_drv", this);
    apb_mon = apb_monitor::type_id::create("apb_mon", this);
    
    scb = bridge_scoreboard::type_id::create("scb", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    ahb_drv.seq_item_port.connect(ahb_seqr.seq_item_export);
    ahb_mon.mon_ap.connect(scb.ahb_imp);
    apb_mon.mon_ap.connect(scb.apb_imp);
  endfunction
endclass
