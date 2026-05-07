class dummy_agent extends uvm_agent;

  // Registro en la factory para facilitar el reemplazo de componentes
  `uvm_component_utils(dummy_agent)

  // Declaración de los componentes internos del agente
  dummy_sequencer sequencer;
  dummy_driver    driver;
  dummy_monitor   monitor;

  // Constructor estandar.
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Fase de construcción: instancia los submódulos.
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    sequencer = dummy_sequencer::type_id::create("sequencer", this);
    driver    = dummy_driver::type_id::create("driver", this);

    monitor   = dummy_monitor::type_id::create("monitor", this);
  endfunction

  // Fase de conexion: establece la comunicación entre componentes
  virtual function void connect_phase(uvm_phase phase);
    driver.seq_item_port.connect(sequencer.seq_item_export);
  endfunction

endclass