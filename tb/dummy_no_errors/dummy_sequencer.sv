class dummy_sequencer extends uvm_sequencer #(dummy_seq_item);

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_component_utils(dummy_sequencer)

  // Constructor estándar de UVM 
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

endclass