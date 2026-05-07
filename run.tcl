# Script TCL for ModelSim - Compilation and Simulation of a Testbench for a Dummy Module

#  Clear previous work library if it exists
if {[file exists work]} {
    vdel -all -lib work
}

#Create the work library
vlib work

# Map the work library to the current directory
vmap work work

# Map the UVM library path for Universal Verification Methodology support
vmap uvm_lib /home/usuario/intelFPGA/20.1/uvm-1.2/uvm_lib

# Echo message indicating library compilation start (though UVM lib is pre-mapped)
echo "Compiling libraries..."

# Compile SystemVerilog files for the design modules
echo "Compiling SystemVerilog files..."

vlog -sv \
  modules/dummy_if.sv \
  modules/dummy.sv

# Compile the testbench file with UVM library linked and include directories specified
vlog -sv \
  -L uvm_lib \
  +incdir+/home/usuario/intelFPGA/20.1/uvm-1.2/src \
  tb/tb_dummy.sv

# Alternative compilation command (commented out) with different include paths
# vlog -sv \
#   -L uvm_lib \
#   +incdir+tb \
#   +incdir+/home/usuario/intelFPGA/20.1/uvm-1.2/src \
#   tb/tb_dummy.sv

# Start the simulation with optimization arguments and UVM library
echo "Starting simulation..."

vsim -voptargs="+acc" -sv_lib $::env(UVM_DPI_PATH) work.tb_dummy

# Alternative simulation commands (commented out) with different DPI library paths
# vsim -voptargs=+acc \
#    -L uvm_lib \
#    -dpicpppath /usr/bin/gcc \
#    work.tb_dummy

#vsim -voptargs="+acc" -sv_lib /home/usuario/intelFPGA/20.1/uvm-1.2/src/onboarding/uvm_dpi  work.tb_dummy

# Add all signals from the testbench to the waveform viewer recursively
add wave -recursive /tb_dummy/*
run -all
wave zoom full