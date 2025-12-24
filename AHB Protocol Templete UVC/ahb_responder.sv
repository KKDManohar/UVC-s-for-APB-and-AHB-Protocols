class ahb_responder extends uvm_driver#(ahb_tx);
`uvm_component_utils(ahb_responder)
`NEW_COMP

	virtual ahb_intf vif;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!(uvm_resource_db#(virtual ahb_intf)::read_by_type("AHB",vif,this)))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
			
	endfunction
	
	task run_phase(uvm_phase phase);
	endtask
	
endclass


	