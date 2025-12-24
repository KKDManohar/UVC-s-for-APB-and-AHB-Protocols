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
`include "arb_intf.sv"
`include "ahb_tx.sv"
`include "ahb_seq_lib.sv"
`include "ahb_sbd.sv"
`include "ahb_sqr.sv"
`include "ahb_drv.sv"
`include "ahb_responder.sv"
`include "ahb_mon.sv"
`include "ahb_cov.sv"
`include "ahb_ic.sv"
`include "ahb_magent.sv"
`include "ahb_sagent.sv"
`include "ahb_env.sv"
`include "test_lib.sv"
`include "ahb_assertions.sv"

module top;
	
	reg clk,rst;
	//3 master interfaces and 4 slave interfaces
	ahb_intf mpif0(clk,rst);
	ahb_intf mpif1(clk,rst);
	ahb_intf mpif2(clk,rst);
	ahb_intf spif0(clk,rst);
	ahb_intf spif1(clk,rst);
	ahb_intf spif2(clk,rst);
	ahb_intf spif3(clk,rst);
	//ahb_intf pif(clk,rst);
	arb_intf arb_pif(clk,rst);
	ahb_assertion ahb_assertion_i(mpif0.hclk,mpif0.hrst,mpif0.haddr, mpif0.hburst, mpif0.hprot, mpif0.hsize, mpif0.hnonsec, mpif0.hexcl, mpif0.htrans, mpif0.hwdata, 
		mpif0.hrdata, mpif0.hwrite, mpif0.hreadyout, mpif0.hresp, mpif0.hexokay);
	
	initial begin
		clk = 0;
		forever #5 clk = ~clk;
	end
	
	initial begin
		rst = 1;
		drive_reset_values();
		#20;
		rst = 0;
	end
	
	task drive_reset_values();
		mpif0.haddr = 0;
		mpif0.hburst = 0;
		mpif0.hprot = 0;
		mpif0.hsize = 0;
		mpif0.hnonsec = 0;
		mpif0.hexcl = 0;
		mpif0.htrans = 0;
		mpif0.hwdata = 0;
		mpif0.hrdata = 0;
		mpif0.hwrite = 0;
		mpif0.hreadyout = 0;
		mpif0.hresp = 0;
		mpif0.hexokay = 0;
		
		mpif1.haddr = 0;
		mpif1.hburst = 0;
		mpif1.hprot = 0;
		mpif1.hsize = 0;
		mpif1.hnonsec = 0;
		mpif1.hexcl = 0;
		mpif1.htrans = 0;
		mpif1.hwdata = 0;
		mpif1.hrdata = 0;
		mpif1.hwrite = 0;
		mpif1.hreadyout = 0;
		mpif1.hresp = 0;
		mpif1.hexokay = 0;
		
		mpif2.haddr = 0;
		mpif2.hburst = 0;
		mpif2.hprot = 0;
		mpif2.hsize = 0;
		mpif2.hnonsec = 0;
		mpif2.hexcl = 0;
		mpif2.htrans = 0;
		mpif2.hwdata = 0;
		mpif2.hrdata = 0;
		mpif2.hwrite = 0;
		mpif2.hreadyout = 0;
		mpif2.hresp = 0;
		mpif2.hexokay = 0;
		
		spif0.haddr = 0;
		spif0.hburst = 0;
		spif0.hprot = 0;
		spif0.hsize = 0;
		spif0.hnonsec = 0;
		spif0.hexcl = 0;
		spif0.htrans = 0;
		spif0.hwdata = 0;
		spif0.hrdata = 0;
		spif0.hwrite = 0;
		spif0.hreadyout = 0;
		spif0.hresp = 0;
		spif0.hexokay = 0;
		
		spif1.haddr = 0;
		spif1.hburst = 0;
		spif1.hprot = 0;
		spif1.hsize = 0;
		spif1.hnonsec = 0;
		spif1.hexcl = 0;
		spif1.htrans = 0;
		spif1.hwdata = 0;
		spif1.hrdata = 0;
		spif1.hwrite = 0;
		spif1.hreadyout = 0;
		spif1.hresp = 0;
		spif1.hexokay = 0;
		
		spif2.haddr = 0;
		spif2.hburst = 0;
		spif2.hprot = 0;
		spif2.hsize = 0;
		spif2.hnonsec = 0;
		spif2.hexcl = 0;
		spif2.htrans = 0;
		spif2.hwdata = 0;
		spif2.hrdata = 0;
		spif2.hwrite = 0;
		spif2.hreadyout = 0;
		spif2.hresp = 0;
		spif2.hexokay = 0;
		
		spif3.haddr = 0;
		spif3.hburst = 0;
		spif3.hprot = 0;
		spif3.hsize = 0;
		spif3.hnonsec = 0;
		spif3.hexcl = 0;
		spif3.htrans = 0;
		spif3.hwdata = 0;
		spif3.hrdata = 0;
		spif3.hwrite = 0;
		spif3.hreadyout = 0;
		spif3.hresp = 0;
		spif3.hexokay = 0;
		
		arb_pif.hbusreq = 0;
		arb_pif.granted_f = 0;
		arb_pif.hlock = 0;
		arb_pif.hgrant = 0;
		arb_pif.hmaster = 0;
		arb_pif.hmasterlock = 0;
		arb_pif.hsplit = 0;
	endtask
	
	initial begin
		//$value$plusargs("num_tx = %0d",ahb_common::num_tx);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","MPIF0",mpif0,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","MPIF1",mpif1,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","MPIF2",mpif2,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","SPIF0",spif0,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","SPIF1",spif1,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","SPIF2",spif2,null);
		uvm_resource_db#(virtual ahb_intf)::set("AHB","SPIF3",spif3,null);
		uvm_resource_db#(virtual arb_intf)::set("AHB","ARB_VIF",arb_pif,null);
	end

	initial begin
		run_test("ahb_base_test");
	end
	
	
	

endmodule