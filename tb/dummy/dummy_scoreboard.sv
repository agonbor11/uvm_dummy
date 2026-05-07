class dummy_scoreboard extends uvm_scoreboard;

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_component_utils(dummy_scoreboard)

  // Puerto de análisis que recibe transacciones 'dummy_mon_item'. 
  // Al usar 'uvm_analysis_imp', se establece que esta clase (dummy_scoreboard) 
  // es el destino final y DEBE implementar obligatoriamente el method 'write' 
  // para procesar los datos recibidos desde el monitor.
  uvm_analysis_imp #(dummy_mon_item, dummy_scoreboard) analysis_export;

  //Contructor para el monitor, primero construye al padre y luego construye el 
  //analysis port y configura la jerarquía de componentes
  function new(string name, uvm_component parent);
    super.new(name, parent);
    analysis_export = new("analysis_export", this);
  endfunction

  //Esta funcion se llama cada vez que el monitor envía una transacción a través del analysis port "ap".

  // Función write: Se ejecuta automáticamente cada vez que el monitor envía una transacción (t)
  // Aquí es donde normalmente se comparan los datos reales con el modelo de referencia

  virtual function void write(dummy_mon_item t);
    `uvm_info("SCOREBOARD",
      $sformatf("clk_out observed = %0b", t.clk_out),
      UVM_LOW)
  endfunction

endclass