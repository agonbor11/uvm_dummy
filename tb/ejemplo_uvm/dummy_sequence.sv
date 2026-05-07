class my_seq extends uvm_sequence #(packet); 
    //tienes que decirle el tipo de secuencia que vas a usar, en este caso packet, 
    //que es la clase que definimos antes. Esto le dice a UVM que esta secuencia 
    //va a generar objetos de tipo packet para enviar al DUT.
    integer n_packets = 8;

    // Registrando la secuencia con la fábrica UVM y definiendo sus campos para la 
    //randomización y reporte.
 
    `uvm_object_utils_begin(my_seq)
        `uvm_field_int( n_packets, UVM_ALL_ON )
    `uvm_object_utils_end

    //constructor
    function new(string name="my_seq");
        super.new(name);
    endfunction

    //ek task describe el comportamiento de la secuencia.
    //el task body() es donde se define la secuencia de estímulos que se 
    //enviarán al DUT a través de la interfaz. En este caso, se crea un objeto de tipo packet, 
    //se randomiza y se envía a través de la macro `uvm_do`. Al finalizar la secuencia, 
    //se marca el último paquete con last_item = 1 y se envía nuevamente para indicar el 
    //fin de la secuencia. 
    //Es virtual porque puede ser sobrescrito por secuencias hijas si se desea modificar 
    //el comportamiento.
    virtual task body();
        packet transaction;

        // Reportando el inicio de la secuencia con un mensaje informativo.
        `uvm_info("my_seq", "Starting sequence", UVM_MEDIUM)
        for(int unsigned i = 0; i < n_packets; i++) begin
            // create and randomize packet, wait for grant, send request, wait for done
            `uvm_do( transaction )
        end

        transaction.last_item = 1;
        //esta macro no crea un nuevo objeto, ni randomiza (solo envía), sino que utiliza el 
        //mismo objeto transaction para enviar la última transacción con last_item = 1. 
        //Esto es útil para indicar al DUT que se ha completado la secuencia de estímulos.
        `uvm_send( transaction )
        // Reportando el fin de la secuencia con un mensaje informativo.
        `uvm_info("my_seq", "Finishing sequence", UVM_MEDIUM)

    endtask

endclass