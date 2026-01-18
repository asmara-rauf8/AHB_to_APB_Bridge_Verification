class apb_monitor extends uvm_monitor;
  `uvm_component_utils(apb_monitor)
  virtual apb_if vif;
  uvm_analysis_port#(tx) mon_ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    mon_ap = new("mon_ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", vif);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.clk);
      // Capture when Transfer completes (PENABLE + PREADY + PSEL)
      if(vif.psel && vif.penable && vif.pready) begin
        item = tx::type_id::create("item");
        item.addr = vif.paddr;
        item.write = vif.pwrite;
        item.data = (item.write) ? vif.pwdata : vif.prdata;
        mon_ap.write(item);
      end
    end
  endtask
endclass
