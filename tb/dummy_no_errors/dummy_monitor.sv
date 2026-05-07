class dummy_monitor extends uvm_monitor;

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_component_utils(dummy_monitor)

  //Interfaz virtual para acceder a las señales del DUT, apunta a una interfaz real.
  virtual dummy_if vif;

  //El analysis port crea un puerto de salida para enviar transacciones a otros componentes UVM,
  //de tipo broadcast, solo realizara transacciones de tipo dummy_mon_item, y se llama ap.
  uvm_analysis_port #(dummy_mon_item) ap;

  //Contructor para el monitor, primero construye al padre y luego construye el 
  //analysis port y configura la jerarquía de componentes
  function new(string name, uvm_component parent);
    super.new(name, parent);
    ap = new("ap", this);
  endfunction

  //Comprueba que la interfaz virtual este conectada correctamente antes de que comience la 
  //simulacion.
  virtual function void build_phase(uvm_phase phase);
    if (!uvm_config_db#(virtual dummy_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "No virtual interface")
  endfunction

  virtual task run_phase(uvm_phase phase);
    dummy_mon_item item;

    forever begin
      @(posedge vif.clk);

      // Iniciamos la transacción para marcar el inicio de la captura de datos. 
      //Esto es útil para herramientas de visualización y para sincronizar con otros componentes.
      //void'(this.begin_tr(item));

      // Cada iteracion genera un objeto nuevo e independiente
      item = dummy_mon_item::type_id::create("item");
      // Lógica de captura. En el flanco de subida del reloj, recolectamos el dato
      item.clk_out = vif.clk_out;
      // Enviamos la transacción por el analysis port "ap" en broadcast.
      ap.write(item);

      // Finaliza la transacción después de un ciclo de reloj
      //@(posedge vif.clk) void'(this.end_tr(item));

    end
  endtask

endclass