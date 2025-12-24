// top
	// root
		// base_test, functional_test
			// ahb_env
				// ahb_magent, ahb_sagent
					// driver, sequencer, monitor, coverage (magent)
					// driver(responder), monitor (sagent)
					
// ahb_seq_item
// ahb_interface
// ahb_seq_lib
// test_lib
// top module

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "ahb_common.sv"
`include "ahb_intf.sv"
`include "ahb_tx.sv"
`include "ahb_seq_lib.sv"
`include "ahb_sqr.sv"
`include "ahb_drv.sv"
`include "ahb_responder.sv"
`include "ahb_mon.sv"
`include "ahb_cov.sv"
`include "ahb_magent.sv"
`include "ahb_sagent.sv"
`include "ahb_env.sv"
`include "test_lib.sv"


module top;
	
	reg clk,rst;
	ahb_intf pif(clk,rst);
	
	initial begin
		clk = 0;
		forever #5 clk = ~clk;
	end
	
	initial begin
		rst = 1;
		#20;
		rst = 0;
	end
	
	initial begin
		uvm_resource_db#(virtual ahb_intf)::set("AHB","VIF",pif,null);
	end

	initial begin
		run_test("ahb_base_test");
	end
	
	
	

endmodule