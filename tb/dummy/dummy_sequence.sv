class dummy_sequence extends uvm_sequence #(dummy_seq_item);

   // Registro de la clase en la fábrica (factory) de UVM 
  `uvm_object_utils(dummy_sequence)

  //Constructor
  function new(string name = "dummy_sequence");
    super.new(name);
  endfunction

  virtual task body();
    dummy_seq_item req;

    // 2. Imprime un mensaje en la consola indicando que la secuencia ha comenzado
    `uvm_info("dummy_sequence", "Starting sequence", UVM_MEDIUM)
    
    // 3. Bucle para generar 10 transacciones seguidas
    repeat (10) begin

      // 4. Creamos una instancia del item usando el 'factory' de UVM
      // Esto permite reemplazar el objeto más adelante sin cambiar este código
      req = dummy_seq_item::type_id::create("req");

      // 5. Solicitamos permiso al sequencer para enviar el item
      // El código se bloquea aquí hasta que el driver esté libre
      start_item(req);

      //Generamos valores aleatorios 
      req.div_value = $urandom_range(0, 7);


      // 7. Enviamos el item al driver y esperamos a que este confirme 
      // que ha terminado de procesarlo (item_done)
      finish_item(req);


    end
  endtask

endclass