class dummy_driver extends uvm_driver #(dummy_seq_item);

  // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_component_utils(dummy_driver)

  //Interfaz virtual para acceder a las señales del DUT, apunta a una interfaz real.
  virtual dummy_if vif;

  //Constructor estándar de UVM
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction


  //Esta fase se ejecuta una vez al inicio de la simulacion, se utiliza para configurar 
  //el driver, en este caso obtenemos la interfaz virtual desde la configuracion de UVM.
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // Buscamos la interfaz en la base de datos; si no existe, la simulacion 
    //se detiene por error critico.
    if (!uvm_config_db#(virtual dummy_if)::get(this, "", "vif", vif))
      `uvm_fatal("NOVIF", "No virtual interface")
  endfunction

  //This task runs indefinitely during the simulation, processing sequence items 
  //as they arrive.
  virtual task run_phase(uvm_phase phase);

    dummy_seq_item req;

    //Bucle infinito
    forever begin

      //Grants permission to send packet and waits till sequencer sends one
      seq_item_port.get_next_item(req);

      // Comprueba que el reset es 1 antes de aplicar estimulos, sino espera a que aresetn se desactive
      if (!vif.aresetn) wait (vif.aresetn);
      // Apply stimuli to the DUT using the virtual interface, en el flanco de bajada del reloj
      // para evitar race conditions.
      @(negedge vif.clk) vif.div_register <= req.div_value; 

      // Esperar 100 ciclo
      repeat (100) @(posedge vif.clk);

      // Inform the sequencer that the item has been processed
      seq_item_port.item_done();

    end
  endtask

endclass