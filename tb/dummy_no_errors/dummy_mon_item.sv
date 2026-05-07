class dummy_mon_item extends uvm_sequence_item;

  bit clk_out;

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_object_utils(dummy_mon_item)

  //Constructor estándar de UVM
  function new(string name = "dummy_mon_item");
    super.new(name);
  endfunction

endclass