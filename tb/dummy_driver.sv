class my_drv extends uvm_driver #(packet);

    //Virtual interface instance(points to real interface)
    virtual my_ifc vif; 
    
    
    // Registering the driver with the UVM factory and defining its constructor and build_phase.
    //Permite que my_drv sea instanciado usando my_drv::type_id::create()
    `uvm_component_utils(my_drv)

    //Constructor for the driver, which is necessary for all UVM components. 
    //It initializes the driver with a name and a parent component.
    function new (string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    // Fase de configuración: se ejecuta antes de que comience la simulación
    function void build_phase(uvm_phase phase); 
    //uvm_phase is a built-in class that represents the different phases of the UVM simulation.

        super.build_phase( phase ); 
        //La palabra super. es usada por una subclase para referirse a su clase padre, 
        //en este caso, uvm_driver. Esto asegura que cualquier construcción o inicialización 
        //definida en la clase padre se ejecute correctamente antes de realizar las tareas 
        //específicas del driver.  

        //Esto construye la jerarquía de componentes y asegura que cualquier 
        //configuración o inicialización definida en los componentes padres se ejecute 
        //correctamente antes de realizar las tareas específicas del driver.


        //Safeguard against building driver with unconnected virtual interface
        if (!uvm_config_db#( virtual aifc )::get(this, "", "vif", vif))

        //!uvm_config_db#( virtual aifc ). 
        //Quiere decir que estamos buscando en la configuración de UVM un objeto del tipo virtual 
        //aifc (que es el tipo de la interfaz virtual que el driver espera) y lo estamos tratando 
        //de obtener para asignarlo a la variable vif.

        //:: Es el operador de resolución de ámbito en SystemVerilog. Se utiliza para acceder a 
        //   miembros de un paquete, clase o espacio de nombres específico. En este caso, 
        // se está utilizando para acceder al method get() de la clase uvm_config_db.

        //get: Recupera un valor de la base de datos. Devuelve un bit (1 si tiene éxito, 0 si falla).

        //this: Se refiere a la instancia actual del driver que se está construyendo.

        //"": Es el nombre del componente en la jerarquía. En este caso, se deja vacío para buscar 
        //en el nivel actual.

        //"vif": Es la clave bajo la cual se ha almacenado el objeto de la interfaz virtual 
        //en la base de datos.

        //vif: Es la variable local del driver donde se almacenará la referencia a la interfaz virtual

            `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"});

           //uvm_fatal: Macro que detiene la simulación de inmediato al detectar un error crítico.
           // "NOVIF": ID/Etiqueta para filtrar el error en el log (abreviatura de No Virtual 
           //Interface).
           // { ... }: Operador de concatenación para unir las partes del mensaje de texto.
           // "virtual interface must be set for: ": Texto descriptivo del error.
           //get_full_name(): Función que devuelve la ruta jerárquica exacta del componente que falla.
           //".vif": Sufijo de texto que indica el nombre de la variable de interfaz faltante.
 
    endfunction

    virtual task run_phase(uvm_phase phase);
        packet req_tr;

        forever begin
            //Concede permiso para enviar el paquete y espera hasta que el secuenciador envíe uno
            seq_item_port.get_next_item(req_tr);
            // get_next_item: Method del puerto de secuencia que bloquea la ejecución del driver 
            //hasta que el secuenciador le envíe un nuevo item (en este caso, un objeto de tipo 
            //packet). Una vez que se recibe el item, se almacena en la variable req_tr para su 
            //procesamiento.

            //Espera a que se desactive el reset
            if (vif.reset=='1) wait(vif.reset=='0); 
                //Transfiere los datos del paquete a la interfaz esperando el flanco de bajada del 
                //reloj para asegurar que los datos se establezcan antes de que el DUT los capture.
                @(negedge vif.clk) vif.din = req_tr.pdata; 

            //Controla la señal de enable en función de si el paquete es el último de la secuencia 
            if (req_tr.last_item) vif.enable = '0; else vif.enable = '1;

            @(posedge vif.clk); 
            //esto espera al siguiente flanco de subida del reloj para asegurar que el DUT tenga 
            //tiempo de procesar los datos antes de que el driver intente enviar el siguiente paquete.

            `uvm_info("my_drv", {"Transaction Completed:\n", req_tr.sprint()}, UVM_MEDIUM);
            //Imprime en el log que la transacción se completó

            seq_item_port.item_done();
            //Indica al secuenciador que el item ha sido procesado y que el driver está listo para 
            //recibir el siguiente paquete.
        end

    endtask

endclass