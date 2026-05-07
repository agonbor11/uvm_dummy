class my_mon extends uvm_monitor;

    //Virtual interface instance(points to real interface)
    virtual my_ifc vif;

    //Contador de paquetes procesados por el monitor.
    int packet_count = 0;

    //El analysis port crea un puerto de salida para enviar transacciones a otros componentes UVM,
    //de tipo broadcast, solo realizara transacciones de tipo packet, y se llama ap.
    uvm_analysis_port#(packet) ap; 
   
    //Registrando el monitor con la fábrica UVM y definiendo sus campos para la 
    //randomización y reporte.
    `uvm_component_utils_begin(my_mon)
        `uvm_field_int(packet_count, UVM_ALL_ON)
    `uvm_component_utils_end


    //Contructor para el monitor, primero construye al padre y luego construye el 
    //analysis port y configura la jerarquía de componentes
    function new (string name, uvm_component parent);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction


    //Comprueba que la interfaz virtual este conectada correctamente antes de que comience la 
    //simulacion.
    function void build_phase(uvm_phase phase);
        super.build_phase( phase );
        if (!uvm_config_db#(my_ifc)::get(this, "", "vif", vif))
            `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});
    endfunction

    // Lógica principal de monitoreo: captura datos basándose en el protocolo de la interfaz

    virtual task run_phase(uvm_phase phase);
        packet tr;
        
        // Crea el objeto de transacción usando el factory. lo quito de aqui para que no lo 
        // sobreescriba lo hago dentro y asi se crea en cada iteretion.
        //tr = packet::type_id::create("tr", this);

        forever begin

            // CREAR AQUÍ: Cada iteración genera un objeto nuevo e independiente
            tr = packet::type_id::create("tr", this); 

            // Muestreo en el flanco de bajada para evitar condiciones de carrera 
            //(race conditions)   
            @(negedge vif.clk);

            // Lógica de captura: si la señal ready está activa, recolectamos el dato
            if (vif.ready=='1) begin

                // El begin_tr y end_tr son methods de uvm_monitor que marcan el inicio y 
                //fin de una transacción. 
                //Sirve para dibujar correctamente las transacciones en las herramientas de 
                //visualización y para sincronizar con otros componentes que puedan estar 
                //interesados en el inicio o fin de una transacción.
                
                void'(this.begin_tr(tr));

                // Mapeo de señales físicas a campos de la clase de transacción
                tr.pdata = vif.dout;
                tr.last_item = 0;

                //Imprime la transacción recolectada en el log de simulación con un formato legible.
                `uvm_info(get_type_name(),
                    $sformatf("Collected transaction:\n%s", tr.sprint()), UVM_MEDIUM)

                // Incrementa el contador y envía la transacción por el analysis port "ap"
                ++packet_count;
                ap.write(tr);

                // Finaliza la transacción después de un ciclo de reloj
                @(posedge vif.clk) void'(this.end_tr(tr));

            end //if

        end //forever

    endtask

    //Esta función se llama para reportar el número total de paquetes procesados por el monitor.
    function void report_phase(uvm_phase phase);
        super.report_phase( phase );
        `uvm_info(get_type_name(),$sformatf(" processed %0d packets.", packet_count), UVM_LOW)
    endfunction

endclass