// Definición del entorno (env), que agrupa los componentes de verificación
class av_env extends uvm_env;
	
	int num_seqs = 4; // Variable para controlar el número de secuencias a ejecutar
	
	// Declaración de los componentes del entorno
	uvm_sequencer #(packet) my_sequencer; // Encargado de arbitrar los items de transacción
	my_seq my_sequence;                  // La secuencia que genera los datos
	my_drv my_driver;                    // El driver que aplica los datos al DUT
	my_mon my_monitor;                   // El monitor que observa la actividad del bus
	
	// Registro en la fábrica (factory) de UVM y habilitación de campos para automatización
	`uvm_component_utils_begin(av_env)
		`uvm_field_int( num_seqs, UVM_ALL_ON )
	`uvm_component_utils_end

	// Constructor estándar de UVM
	function new(string name, uvm_component parent = null);
		super.new(name, parent);
		uvm_top.enable_print_topology = 1; // Muestra la estructura de componentes en la consola
		my_sequencer = new("my_sequencer", this); // Instanciación directa del sequencer
	endfunction
	
	// Fase de construcción: Se instancian los componentes usando la factory (type_id::create)
	virtual function void build_phase(uvm_phase phase);
		super.build_phase( phase );
		my_monitor = my_mon::type_id::create("my_monitor", this);
		my_driver = my_drv::type_id::create("my_driver", this);
		my_sequence = my_seq::type_id::create("my_sequence", this);
	endfunction

	// Fase de conexión: Se establece el enlace TLM entre el driver y el sequencer
	virtual function void connect_phase(uvm_phase phase);
		my_driver.seq_item_port.connect(my_sequencer.seq_item_export);
	endfunction
	
	// Fase de ejecución: Donde ocurre la simulación principal
	virtual task run_phase(uvm_phase phase);
		// Levanta una objeción para evitar que la simulación termine prematuramente
		phase.raise_objection(this);
		
		// Ejecuta la secuencia el número de veces especificado
		for ( int i = 0; i < num_seqs; ++i )
			// Nota: Verifica si 'my_sqr' debería ser 'my_sequencer' según tu declaración anterior
			my_sequence.start(my_sqr, null); 
		
		`uvm_info("av_env", "Environment done with the sequence", UVM_MEDIUM)
		
		// Baja la objeción: permite que la simulación finalice si no hay otros componentes ocupados
		phase.drop_objection(this);
	endtask

endclass
