vlog \
+incdir+../MASTER/ \
+incdir+../SLAVE/ \
+incdir+../COMMON/ \
+incdir+../TOP/ \
+incdir+../DUT/ \
../TOP/top.sv

vsim -voptargs=+acc top +UVM_TESTNAME=ahb_mult_wr_rd_wrap16_test -l run.log +UVM_TIMEOUT=15000 +UVM_VERBOSITY=UVM_NONE
#do wave.do
do wave_ic.do
run -all

