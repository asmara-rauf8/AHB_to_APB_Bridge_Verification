class apb_driver extends uvm_driver#(tx);
  `uvm_component_utils(apb_driver)
  virtual apb_if vif;

  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db#(virtual apb_if)::get(this, "", "apb_vif", vif);
  endfunction

  task run_phase(uvm_phase phase);
    vif.pready <= 1; // Always ready for this example
    vif.prdata <= 0;
    forever begin
      @(posedge vif.clk);
      // If Bridge selects us and enables, we respond
      if(vif.psel && vif.penable) begin
        if(!vif.pwrite) begin
          vif.prdata <= 32'hDEAD_BEEF; // Return dummy data on read
        end
        vif.pready <= 1;
      end else begin
        vif.pready <= 0;
      end
    end
  endtask
endclass
