class ahb_cov extends uvm_subscriber#(ahb_tx);
	
	`uvm_component_utils(ahb_cov)
	ahb_tx tx;
	event ahb_e;
	
	covergroup ahb_cg@(ahb_e);
		WR_RD_CP : coverpoint tx.wr_rd;
		BURST_CP : coverpoint tx.burst;
		SIZE_CP : coverpoint tx.size;
	endgroup

	function new(input string name = "", uvm_component parent = null);
		super.new(name,parent);
		ahb_cg = new();
	endfunction
	
	//in uvm_subscriber we have an pure virtual function called write so we need to complete the definction in the child class
	
	virtual function void write(T t);
		$cast(tx,t);
		ahb_cg.sample();
	endfunction
	
endclass
	
	