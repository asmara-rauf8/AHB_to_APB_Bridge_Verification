////////////////////////////////////////////////////////////////////////////////
//
// Filename : env_scb.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

`uvm_analysis_imp_decl(_ahb)
`uvm_analysis_imp_decl(_apb)

class env_scb extends uvm_scoreboard;

  `uvm_component_utils(env_scb)
  
  function new(string name="env_scb",uvm_component parent);
    super.new(name,parent);
  endfunction

  uvm_analysis_imp_ahb #(ahb_item, env_scb) ahb_export;
  uvm_analysis_imp_apb #(apb_item, env_scb) apb_export;
  
  ahb_item ahb_q[$];

  function void write_ahb(ahb_item item);
    ahb_q.push_back(item);
  endfunction

  function void write_apb(apb_item apb_item);
    ahb_item ahb_item;
    
    if (ahb_q.size() == 0) begin
      `uvm_error("SCB", "APB transaction without corresponding AHB master request!")
      return;
    end
    
    ahb_item = ahb_q.pop_front();
    
    // Check Address
    if (ahb_item.addr != apb_item.addr)
      `uvm_error("SCB", $sformatf("Addr Mismatch: AHB=%h, APB=%h", ahb_item.addr, apb_item.addr))
      
    // Check Data
    if (ahb_item.write) begin
      if (ahb_item.wdata != apb_item.wdata)
        `uvm_error("SCB", "Write Data Mismatch!")
    end else begin
      if (ahb_item.rdata != apb_item.rdata)
        `uvm_error("SCB", "Read Data Mismatch!")
    end
  endfunction
endclass
