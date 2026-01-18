`uvm_analysis_imp_decl(_ahb)
`uvm_analysis_imp_decl(_apb)

class scb extends uvm_scoreboard;
  `uvm_component_utils(scb)
  
  uvm_analysis_imp_ahb#(bridge_item, scb) ahb_imp;
  uvm_analysis_imp_apb#(bridge_item, scb) apb_imp;

  bridge_item ahb_q[$];

  function new(string name, uvm_component parent);
    super.new(name, parent);
    ahb_imp = new("ahb_imp", this);
    apb_imp = new("apb_imp", this);
  endfunction

  // Receive from AHB Monitor
  function void write_ahb(bridge_item item);
    ahb_q.push_back(item);
  endfunction
  
  // Receive from APB Monitor and Compare
  function void write_apb(bridge_item item);
    bridge_item expected;
    if(ahb_q.size() == 0) begin
      `uvm_error("SCB", "APB received transaction but AHB queue is empty!")
      return;
    end
    
    expected = ahb_q.pop_front();
    
    if(expected.addr == item.addr && expected.data == item.data && expected.write == item.write)
      `uvm_info("SCB", $sformatf("MATCH! Addr:%0h Data:%0h", item.addr, item.data), UVM_LOW)
    else
      `uvm_error("SCB", $sformatf("MISMATCH! AHB Addr:%0h vs APB Addr:%0h", expected.addr, item.addr))
  endfunction

  // Macros for multiple Analysis Imps require a bit of typedef magic or `uvm_analysis_imp_decl`
endclass
