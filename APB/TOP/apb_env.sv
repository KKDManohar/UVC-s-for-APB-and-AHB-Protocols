class apb_env extends uvm_env;
	apb_magent magent;
	apb_sagent sagent;
	apb_sbd sbd;
	
	`uvm_component_utils(apb_env)
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		magent = apb_magent::type_id::create("magent",this);
		sagent = apb_sagent::type_id::create("sagent",this);
		sbd = apb_sbd::type_id::create("sbd",this);
	endfunction
	
	function void connect_phase(uvm_phase phase);
		magent.mon.ap_port.connect(sbd.imp_m);
		sagent.mon.ap_port.connect(sbd.imp_s);
	endfunction	
	
endclass

