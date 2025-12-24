class ahb_base_test extends uvm_test;
`uvm_component_utils(ahb_base_test)
`NEW_COMP

	ahb_env env;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("AHB_UVC","TEST : Build Phase",UVM_NONE)
		env = ahb_env::type_id::create("env",this);
		uvm_config_db#(int)::set(this,"env.magent*.*","master_slave_flag",1);
		uvm_config_db#(int)::set(this,"env.sagent*.*","master_slave_flag",0);
		uvm_config_db#(int)::set(this,"*","num_masters",ahb_common::num_masters);
		uvm_config_db#(int)::set(this,"*","num_slaves",ahb_common::num_slaves);
	endfunction
	
	function void end_of_elaboration_phase(uvm_phase phase);
		`uvm_info("TB Hirearchy",this.sprint(),UVM_NONE)
	endfunction
	
	function void report_phase(uvm_phase phase);
		if(ahb_common::total_tx == ahb_common::num_matches && ahb_common::num_mismatches == 0) begin
			`uvm_info("STATUS", $psprintf("TEST IS PASSING, total_tx = %0d, num_matches = %0d, num_mismatches = %0d", 
				ahb_common::total_tx, ahb_common::num_matches, ahb_common::num_mismatches),UVM_NONE)
				
			`uvm_info("STATUS", $psprintf("TEST IS PASSING, total_tx = %0d, m0_matches = %0d, m0_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m0_matches, ahb_common::m0_mismatches),UVM_NONE)
			
			if(ahb_common::num_masters > 1) `uvm_info("STATUS", $psprintf("TEST IS PASSING, total_tx = %0d, m1_matches = %0d, m1_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m1_matches, ahb_common::m1_mismatches),UVM_NONE)
			
			if(ahb_common::num_masters > 2) `uvm_info("STATUS", $psprintf("TEST IS PASSING, total_tx = %0d, m2_matches = %0d, m2_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m2_matches, ahb_common::m2_mismatches),UVM_NONE)
		end 
		else begin
			`uvm_info("STATUS", $psprintf("TEST IS FAILING, total_tx = %0d, num_matches = %0d, num_mismatches = %0d", 
				ahb_common::total_tx, ahb_common::num_matches, ahb_common::num_mismatches),UVM_NONE)
				
			`uvm_info("STATUS", $psprintf("TEST IS FAILING, total_tx = %0d, m0_matches = %0d, m0_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m0_matches, ahb_common::m0_mismatches),UVM_NONE)
			
			if(ahb_common::num_masters > 1) `uvm_info("STATUS", $psprintf("TEST IS FAILING, total_tx = %0d, m1_matches = %0d, m1_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m1_matches, ahb_common::m1_mismatches),UVM_NONE)
			
			if(ahb_common::num_masters > 2) `uvm_info("STATUS", $psprintf("TEST IS FAILING, total_tx = %0d, m2_matches = %0d, m2_mismatches = %0d", 
			ahb_common::total_tx, ahb_common::m2_matches, ahb_common::m2_mismatches),UVM_NONE)
		end 
	endfunction
	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
	endtask

endclass

class ahb_wr_rd_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	endfunction
	
	task run_phase(uvm_phase phase);
		ahb_wr_rd_seq wr_rd_seq;
		wr_rd_seq = ahb_wr_rd_seq::type_id::create("wr_rd_seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		wr_rd_seq.start(env.magentA[0].sqr);
		phase.drop_objection(this);
	endtask
	
endclass

class ahb_wr_rd_build_phase_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_build_phase_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_seq::get_type());
	endfunction
	
endclass

class ahb_mult_wr_rd_test extends ahb_base_test;
`uvm_component_utils(ahb_mult_wr_rd_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(int)::set("GLOBAL","NUM_TX",ahb_common::num_tx);
		ahb_common::total_tx = 2*ahb_common::num_tx*ahb_common::num_masters;
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_mult_wr_rd_seq::get_type());
	endfunction
	
endclass

class ahb_wr_rd_wrap_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_wrap_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_wrap_seq::get_type());
	endfunction
	
endclass

class ahb_mult_wr_rd_wrap_test extends ahb_base_test;
`uvm_component_utils(ahb_mult_wr_rd_wrap_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(int)::set("GLOBAL","NUM_TX",ahb_common::num_tx);
		ahb_common::total_tx = 2*ahb_common::num_tx*ahb_common::num_masters;
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_mult_wr_rd_wrap_seq::get_type());
	endfunction
	
endclass

class ahb_wr_rd_incr8_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_incr8_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_incr8_seq::get_type());
	endfunction
	
endclass

class ahb_wr_rd_incr16_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_incr16_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_incr16_seq::get_type());
	endfunction
	
endclass

class ahb_wr_rd_wrap16_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_wrap16_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_wrap16_seq::get_type());
	endfunction
	
endclass

class ahb_mult_wr_rd_wrap16_test extends ahb_base_test;
`uvm_component_utils(ahb_mult_wr_rd_wrap16_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(int)::set("GLOBAL","NUM_TX",ahb_common::num_tx);
		ahb_common::total_tx = 2*ahb_common::num_tx*ahb_common::num_masters;
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_mult_wr_rd_wrap16_seq::get_type());
		if(ahb_common::num_masters > 1) uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[1].sqr.run_phase","default_sequence",ahb_mult_wr_rd_wrap16_seq::get_type());
		if(ahb_common::num_masters > 2) uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[2].sqr.run_phase","default_sequence",ahb_mult_wr_rd_wrap16_seq::get_type());
	endfunction
	
endclass

class ahb_wr_rd_size3_incr8_test extends ahb_base_test;
`uvm_component_utils(ahb_wr_rd_size3_incr8_test)
`NEW_COMP

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_config_db#(uvm_object_wrapper)::set(this,"env.magentA[0].sqr.run_phase","default_sequence",ahb_wr_rd_size3_incr8_seq::get_type());
	endfunction
	
endclass




		
