////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_item.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class apb_item extends uvm_sequence_item;
  rand bit [31:0] rdata;
  bit write;       // 1 = Write, 0 = Read
  bit [31:0] addr;
  bit [2:0] selx; // 
  bit enable;    // 
  bit [31:0] wdata;
  
  function new(string name = "apb_item");
    super.new(name);
  endfunction

  `uvm_object_utils_begin(apb_item)
  `uvm_field_int(rdata, UVM_ALL_ON)
  `uvm_object_utils_end
  
endclass
