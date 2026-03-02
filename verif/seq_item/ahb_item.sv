////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_item.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////

class ahb_item extends uvm_sequence_item;
  rand bit [31:0] addr;
  rand bit [31:0] wdata;
  rand bit write;       // 1 = Write, 0 = Read
  rand bit [1:0] trans; // 00: idle, 01: busy, 10: non-sequential, 11: sequential
  rand bit ready_in;    // 1 = prev transfer is complete
  bit ready_out;
  bit [31:0] rdata;
  bit [1:0] resp;      // okay, error, retry, split
  
  function new(string name = "ahb_item");
    super.new(name);
  endfunction
  
  constraint valid_haddr {
    addr inside {[32'h8000_0000 : 32'h8BFF_FFFF]};
  }

  `uvm_object_utils_begin(ahb_item)
  `uvm_field_int(addr, UVM_ALL_ON)
  `uvm_field_int(wdata, UVM_ALL_ON)
  `uvm_field_int(write, UVM_ALL_ON)
  `uvm_field_int(trans, UVM_ALL_ON)
  `uvm_field_int(ready_in, UVM_ALL_ON)
  `uvm_object_utils_end
  
endclass
