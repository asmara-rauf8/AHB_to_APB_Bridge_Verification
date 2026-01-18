class ahb_monitor extends uvm_monitor;
  `uvm_component_utils(ahb_monitor)
  virtual ahb_if vif;
  uvm_analysis_port#(tx) mon_ap;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    mon_ap = new("mon_ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual ahb_if)::get(this, "", "ahb_vif", vif);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.clk);
      // Simple monitoring logic: Capture when HREADY is high and HTRANS was active
      if(vif.hready && vif.htrans == 2) begin
        item = tx::type_id::create("item");
        item.addr = vif.haddr;
        item.write = vif.hwrite;
        // Data is sampled in the NEXT cycle for AHB, but for simplicity here:
        @(posedge vif.clk); 
        item.data = (item.write) ? vif.hwdata : vif.hrdata;
        mon_ap.write(item);
      end
    end
  endtask
endclass
