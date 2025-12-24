#compilation
vlog \
+incdir+../TOP \
+incdir+../MASTER \
+incdir+../SLAVE \
+incdir+../COMMON \
+incdir+../SBD \
../TOP/top.sv

#set time variable
set testname "apb_wr_rd_test"
set milliseconds [clock clicks]
variable time [format "%s" [clock format [clock seconds] -format %m%d_%H%M%S]]
set log_f "$testname\_$time\.log"

#elaboration
vsim -novopt -suppress 12110 top +UVM_TESTNAME=$testname -l $log_f

#add wave -r /*
do wave.do

run -all