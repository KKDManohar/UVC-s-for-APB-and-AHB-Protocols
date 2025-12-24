vlog top.sv

vsim -voptargs=+acc top +UVM_TESTNAME=ahb_wr_rd_test -l run.log +UVM_TIMEOUT=5000 +UVM_VERBOSITY=UVM_MEDIUM

run -all

 