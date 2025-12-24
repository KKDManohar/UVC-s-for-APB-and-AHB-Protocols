`include "uvm_macros.svh"
import uvm_pkg::*;
`include "apb_common.sv"
`include "apb_intf.sv"
`include "apb_tx.sv"
`include "apb_driver.sv"
`include "apb_sqr.sv"
`include "apb_mon.sv"
`include "apb_cov.sv"
`include "apb_responder.sv"
`include "apb_magent.sv"
`include "apb_sagent.sv"
`include "apb_seq_lib.sv"
`include "apb_sbd.sv"
`include "apb_env.sv"
`include "test_lib.sv"

module top;
	reg pclk,prst;
	
	apb_intf pif(pclk,prst);
	
	initial begin
		pclk = 0;
		forever #5 pclk = ~pclk;
	end 
	
	initial begin
		prst = 1;
		repeat(2) @(posedge pclk);
		prst = 0;
	end
	
	initial begin
		uvm_resource_db#(virtual apb_intf)::set("GLOBAL","APB_INTF", pif,null);
	end
	
	initial begin
		run_test("apb_base_test");
	end
	
	
endmodule