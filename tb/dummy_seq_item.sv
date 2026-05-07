class packet extends uvm_sequence_item;
    
    // --- Campos de datos ---
    // pdata: Dato aleatorio que se enviará al DUT (0 a 255 según la restricción).
    // last_item: Bandera para indicar si es el último paquete de una ráfaga.
     rand int pdata;
    int last_item;

    // El bloque begin/end permite que UVM genere automáticamente methods como
    // copy(), compare(), print() y pack() para las variables listadas dentro.
    `uvm_object_utils_begin(packet)
        `uvm_field_int(pdata, UVM_ALL_ON) // Registra pdata para todas las operaciones UVM
    `uvm_object_utils_end

    // --- Restricciones (Constraints) ---
    // Limita el valor de pdata para que esté en el rango de un byte (0 a 255).
    // Esto asegura que los datos generados sean válidos para el DUT.
    constraint dc {pdata >= 0 && pdata < 'h100; }

    // --- Constructor ---
    // Obligatorio para componentes y objetos UVM. Inicializa el objeto correctamente 
    // dentro del framework UVM.
    // 'name' es el nombre que aparecerá en los reportes de simulación.
    function new( string name="packet" );
        super.new(name);
    endfunction

endclass