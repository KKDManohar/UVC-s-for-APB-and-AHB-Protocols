class apb_sagent extends uvm_agent;

	apb_responeder responder;
	apb_mon mon;

	`uvm_component_utils(apb_sagent);
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		responder = apb_responeder::type_id::create("responder",this);
		mon = apb_mon::type_id::create("mon",this);
	endfunction
	
endclass

