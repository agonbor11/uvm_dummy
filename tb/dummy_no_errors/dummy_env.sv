class dummy_env extends uvm_env;

  // Registro en la factory para permitir overrides de configuración
  `uvm_component_utils(dummy_env)

  // Declaración del agente (que maneja el bus) y el scoreboard (que valida datos)
  dummy_agent      agent;
  dummy_scoreboard scoreboard;

  // Constructor estándar de UVM
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Fase de construcción: se instancian los componentes de alto nivel
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Creación de la instancia del agente y el scoreboard
    agent      = dummy_agent::type_id::create("agent", this);
    scoreboard = dummy_scoreboard::type_id::create("scoreboard", this);
  endfunction

  // Fase de conexión: une las piezas para el flujo de datos de análisis
  virtual function void connect_phase(uvm_phase phase);
    agent.monitor.ap.connect(scoreboard.analysis_export);
  endfunction

endclass