import uvm_pkg::*;
`include "uvm_macros.svh"

class tx extends uvm_sequence_item;
  rand bit [31:0] addr;
  rand bit [31:0] data;
  rand bit        write; // 1 = Write, 0 = Read

  `uvm_object_utils_begin(tx)
    `uvm_field_int(addr, UVM_ALL_ON)
    `uvm_field_int(data, UVM_ALL_ON)
    `uvm_field_int(write, UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "tx");
    super.new(name);
  endfunction
endclass
