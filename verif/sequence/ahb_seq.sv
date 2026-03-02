////////////////////////////////////////////////////////////////////////////////
//
// Filename : ahb_seq.sv
// Author : Asmara Rauf
// Creation Date : 01/15/2026
//
// ///////////////////////////////////////////////////////////////////////////////


class ahb_seq extends uvm_sequence #(ahb_item);

  // factory registration
  `uvm_object_utils(ahb_seq)

  // constructor
  function new(string name="ahb_seq");
    super.new(name);
  endfunction

  // declarations
  ahb_item  req;
  
  // main task of the sequence
  task body();
    req = ahb_item::type_id::create("req");
    start_item(req);
    req.randomize() with {req.write == 1;};
    finish_item(req); 
  endtask

endclass

