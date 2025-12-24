class ahb_env extends uvm_env;
`uvm_component_utils(ahb_env)
`NEW_COMP

	ahb_magent magent;
	ahb_sagent sagent;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		magent = ahb_magent::type_id::create("magent",this);
		sagent = ahb_sagent::type_id::create("sagent",this);
	endfunction
	
	
endclass