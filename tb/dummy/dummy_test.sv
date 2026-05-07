class dummy_test extends uvm_test;

  // Registro de la clase en la fábrica (factory) de UVM para permitir overrides
  `uvm_component_utils(dummy_test)

  // Instancia del entorno (environment) de verificación
  dummy_env env;

  // Constructor estándar de UVM
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction

  // Fase de construcción: se encarga de configurar e instanciar los 
  //componentes del entorno de verificación
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = dummy_env::type_id::create("env", this);
  endfunction

   // Fase de ejecución: donde ocurre la magia de la simulación
   virtual task run_phase(uvm_phase phase);
    dummy_sequence seq;

    // Levanta una objecion para evitar que la simulacion termine prematuramente
    phase.raise_objection(this);

    // Crea e inicia la secuencia sobre el sequencer del agente
    seq = dummy_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);

    // Tiempo de espera adicional (drain time) para procesar los últimos datos
    #1000ns;

    // Baja la objeción para permitir que la simulación finalice
    phase.drop_objection(this);
  endtask

endclass