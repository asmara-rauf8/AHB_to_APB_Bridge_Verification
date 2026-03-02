vlib work
vlog +define+UVM_NO_DPI +incdir+/home/comira/intelFPGA/20.1/modelsim_ase/verilog_src/uvm-1.2/src/ /home/comira/intelFPGA/20.1/modelsim_ase/verilog_src/uvm-1.2/src/uvm.sv +incdir+. -f file_list.f ../design/AHB-to-APB-Bridge/bridge_top.v
vsim -voptargs=+acc+top. +UVM_TESTNAME=sanity_test tb_top
#do wave.do
#run -all

