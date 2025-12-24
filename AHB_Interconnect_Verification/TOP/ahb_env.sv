class ahb_env extends uvm_env;
	
	int num_masters, num_slaves;
	ahb_ic ic;
	ahb_magent magentA[];
	ahb_sagent sagentA[];
	ahb_sbd sbd;
	string agent_name;
	
	`uvm_component_utils_begin(ahb_env)
		`uvm_field_int(num_masters,UVM_ALL_ON)
		`uvm_field_int(num_slaves,UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		ic = ahb_ic::type_id::create("ic",this);
		magentA = new[num_masters];
		sagentA = new[num_slaves];
		for(int i = 0; i < num_masters; i++) begin
			$sformat(agent_name, "magentA[%0d]",i);
			magentA[i] = ahb_magent::type_id::create(agent_name,this);
			uvm_config_db#(int)::set(this,{agent_name,".*"},"master_num",i);
		end 
		for(int i = 0; i < num_slaves; i++) begin
			$sformat(agent_name, "sagentA[%0d]",i);
			sagentA[i] = ahb_sagent::type_id::create(agent_name,this);
			uvm_config_db#(int)::set(this,{agent_name,".*"},"slave_num",i);
		end 
		sbd = ahb_sbd::type_id::create("sbd",this);
	endfunction
	
	function void connect_phase(uvm_phase phase);
		if(num_masters > 0) magentA[0].mon.ap_port.connect(sbd.imp_m0);
		if(num_masters > 1) magentA[1].mon.ap_port.connect(sbd.imp_m1);
		if(num_masters > 2) magentA[2].mon.ap_port.connect(sbd.imp_m2);
		if(num_slaves > 0) sagentA[0].mon.ap_port.connect(sbd.imp_s0);
		if(num_slaves > 1) sagentA[1].mon.ap_port.connect(sbd.imp_s1);
		if(num_slaves > 2) sagentA[2].mon.ap_port.connect(sbd.imp_s2);
		if(num_slaves > 3) sagentA[3].mon.ap_port.connect(sbd.imp_s3);
	endfunction
	
endclass