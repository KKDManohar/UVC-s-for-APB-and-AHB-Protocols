class ahb_sagent extends uvm_agent;
`uvm_component_utils(ahb_sagent)
`NEW_COMP

	ahb_responder responder;
	ahb_mon mon;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		
		responder = ahb_responder::type_id::create("responder",this);
		mon = ahb_mon::type_id::create("mon",this);
		
	endfunction
	
endclass