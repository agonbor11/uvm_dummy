# 🚀 UVM Testbench: Dummy Module Verification

Este repositorio contiene un entorno de verificación avanzado basado en la metodología **UVM (Universal Verification Methodology)** para validar el módulo `dummy`. El entorno está diseñado para ejecutarse en simuladores compatibles con SystemVerilog (como ModelSim o QuestaSim).

---

## 📁 Estructura del Proyecto

El proyecto está organizado siguiendo las mejores prácticas de UVM, separando el diseño (RTL) de los componentes de verificación:


| Carpeta / Archivo | Descripción |
| :--- | :--- |
| `modules/dummy.sv` | El módulo principal (DUT) a verificar. |
| `tb/tb_top.sv` | Módulo Top: Instancia el DUT, la interfaz y lanza el test. |
| `tb/dummy_if.sv` | Interfaz de comunicación con el diseño. |
| `tb/dummy_test.sv` | Define el escenario de prueba principal. |
| `tb/dummy_env.sv` | Contenedor de nivel superior (Agente + Scoreboard). |
| `tb/dummy_agent.sv` | Agrupa el Sequencer, Driver y Monitor. |
| `tb/dummy_driver.sv` | Traduce transacciones UVM a señales físicas. |
| `tb/dummy_monitor.sv` | Captura señales de la interfaz para su análisis. |
| `tb/dummy_scoreboard.sv`| Verifica que el comportamiento del DUT sea correcto. |

---

## 🛠️ Requisitos de Software

*   **Simulador**: ModelSim / QuestaSim (Edición Intel FPGA 20.1 o superior).
*   **Metodología**: UVM 1.2 preinstalado en el simulador.

---

## 🚀 Guía de Ejecución

Sigue estos pasos para compilar y ejecutar la simulación desde la terminal:

### 1. Preparar el Entorno
Asegúrate de exportar la ruta a las librerías DPI de UVM (ajusta la ruta según tu instalación):
```bash
export UVM_DPI_PATH=/home/usuario/intelFPGA/20.1/uvm-1.2/src/onboarding/uvm_dpi
```

### 2. Compilación
Compila todos los archivos de diseño y testbench. El `tb_top.sv` se encarga de incluir automáticamente el resto de componentes:
```bash
vlog -sv -L /home/usuario/intelFPGA/20.1/uvm-1.2/src/onboarding/uvm_lib \
     +incdir+tb +incdir+/home/usuario/intelFPGA/20.1/uvm-1.2/src \
     modules/dummy.sv tb/tb_top.sv
```

### 3. Simulación y Visualización
Lanza la simulación. Se abrirá la interfaz gráfica con las señales añadidas automáticamente a la ventana de ondas:
```bash
vsim -voptargs="+acc" -sv_lib \$UVM_DPI_PATH \
     -do "add wave -recursive /tb_top/*; run -all; wave zoom full" work.tb_top
```

---

## 🔍 Detalles del Flujo de Trabajo

Al ejecutar `run_test("dummy_test")` en el `tb_top`, el entorno realiza las siguientes acciones:
1.  **Build Phase**: Crea dinámicamente toda la jerarquía de componentes (Env, Agent, Driver, etc.).
2.  **Connect Phase**: Conecta los puertos TLM y enlaza la interfaz virtual (`vif`) configurada en el `uvm_config_db`.
3.  **Run Phase**: Inicia el reloj, genera el reset y comienza la ejecución de las secuencias de estímulos.

---
