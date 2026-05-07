class dummy_mon_item extends uvm_sequence_item;

  bit clk_out;
  //lo que quiera monitorear del dut por ejemplo el div_register, pues lo creo aqui y el monitor se 
  //encarga de llenarlo con los datos que observa en el dut. y luego el scoreboard se encarga de recibirlo
  // y compararlo con el modelo de referencia.

   // Registro de la clase en la fábrica (factory) de UVM

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_object_utils(dummy_mon_item)

  //Constructor estándar de UVM
  function new(string name = "dummy_mon_item");
    super.new(name);
  endfunction

endclass