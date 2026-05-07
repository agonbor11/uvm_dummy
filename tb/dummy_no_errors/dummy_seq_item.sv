class dummy_seq_item extends uvm_sequence_item;

  rand bit [2:0] div_value;

   // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_object_utils(dummy_seq_item)

  function new(string name = "dummy_seq_item");
    super.new(name);
  endfunction

  function string convert2string();
    return $sformatf("div_value=%0d", div_value);
  endfunction

endclass