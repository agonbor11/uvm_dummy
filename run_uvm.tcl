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

# Compile SystemVerilog files for the design modules
echo "Compiling SystemVerilog files..."

vlog -sv \
  modules/dummy_if.sv \
  modules/dummy.sv


echo "Compiling libraries..."


vlog -sv \
  -L uvm_lib \
  +incdir+modules \
  +incdir+tb/dummy \
  +incdir+/home/usuario/intelFPGA/20.1/uvm-1.2/src \
  tb/dummy/dummy_uvm_pkg.sv

echo "Compiling top..."

vlog -sv \
  -L uvm_lib \
  +incdir+modules \
  +incdir+/home/usuario/intelFPGA/20.1/uvm-1.2/src \
  tb/dummy/tb_top.sv


# Start the simulation with optimization arguments and UVM library
echo "Starting simulation..."

vsim -voptargs="+acc" -sv_lib $::env(UVM_DPI_PATH) work.tb_top

# Alternative simulation commands (commented out) with different DPI library paths
# vsim -voptargs=+acc \
#    -L uvm_lib \
#    -dpicpppath /usr/bin/gcc \
#    work.tb_dummy

#vsim -voptargs="+acc" -sv_lib /home/usuario/intelFPGA/20.1/uvm-1.2/src/onboarding/uvm_dpi  work.tb_dummy

# Add all signals from the testbench to the waveform viewer recursively
#add wave -recursive /tb_top/*

add wave /tb_top/dut/clk_in
add wave /tb_top/dut/aresetn

add wave -radix unsigned /tb_top/dut/div_factor
add wave -radix unsigned /tb_top/dut/counter
add wave /tb_top/dut/clk_out_reg
add wave /tb_top/dut/vif.clk_out
add wave /tb_top/dut/div_changed
run -all
wave zoom full