class apb_cov extends uvm_subscriber#(apb_tx);
	
	apb_tx tx;
	event apb_cg_e;
	`uvm_component_utils(apb_cov)
	
	covergroup apb_cg@(apb_cg_e);
		
		CP_ADDR : coverpoint tx.paddr {
			option.auto_bin_max = 8;
		}
		CP_WR_RD : coverpoint tx.wr_rd {
			bins WR = {1'b1};
			bins RD = {1'b0};
		}
		CP_ADDR_X_WR_RD : cross CP_ADDR, CP_WR_RD;
		
	endgroup
	
	function new(input string name = "", uvm_component parent = null);
		super.new(name,parent);
		apb_cg = new();
	endfunction
	
	function void write(apb_tx t);
		$cast(tx,t);
		apb_cg.sample();
	endfunction
	
endclass