class ahb_mon extends uvm_monitor;
	`uvm_component_utils(ahb_mon)
	`NEW_COMP
	
	uvm_analysis_port#(ahb_tx) ap_port;
	virtual ahb_intf vif;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		ap_port = new("ap_port",this);
		if(!uvm_resource_db#(virtual ahb_intf)::read_by_type("AHB",vif,this))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
	endfunction
	
	task run_phase(uvm_phase phase);
	endtask
	
endclass