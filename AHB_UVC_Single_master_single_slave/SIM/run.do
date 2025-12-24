vlog \
+incdir+../MASTER/ \
+incdir+../SLAVE/ \
+incdir+../COMMON/ \
+incdir+../TOP/ \
../TOP/top.sv

vsim -voptargs=+acc top +UVM_TESTNAME=ahb_mult_wr_rd_wrap16_test -l run.log +UVM_TIMEOUT=5000 +UVM_VERBOSITY=UVM_MEDIUM
do wave.do
run -all

