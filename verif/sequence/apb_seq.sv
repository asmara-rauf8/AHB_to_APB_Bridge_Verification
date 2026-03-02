////////////////////////////////////////////////////////////////////////////////
//
// Filename : apb_seq.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////


class apb_seq extends uvm_sequence #(apb_item);

  // factory registration
  `uvm_object_utils(apb_seq)

  // constructor
  function new(string name="apb_seq");
    super.new(name);
  endfunction

  // declarations
  apb_item  req;
  
  // main task of the sequence
  task body();
    req = apb_item::type_id::create("req");
    start_item(req);
    req.rdata = $urandom;
    finish_item(req); 
  endtask

endclass

