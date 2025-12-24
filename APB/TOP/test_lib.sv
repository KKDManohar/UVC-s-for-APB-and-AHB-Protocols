//base test 

class apb_base_test extends uvm_test;
	apb_env env;
	`uvm_component_utils(apb_base_test)
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		env = apb_env::type_id::create("env",this);
	endfunction
	
	function void end_of_elaboration_phase(uvm_phase phase);
		uvm_top.print_topology();
	endfunction
	
	function void report_phase(uvm_phase phase);
		super.report_phase(phase);
		
		if(apb_common::nummis_matches > 0 && apb_common::num_matches != apb_common::total_tx_count)
			`uvm_error("TEST Failed",$sformatf("TEST FAILED"))
		else
			`uvm_info("TEST_LIB",$sformatf("TEST PASSED"),UVM_NONE)
	
	endfunction
	
endclass

//functional test

class apb_wr_rd_test extends apb_base_test;
	
	apb_wr_rd_seq wr_rd_seq;
	apb_5_wr_5_rd_seq wr_rd_seq_5;
	`uvm_component_utils(apb_wr_rd_test)
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		//uvm_config_db#(uvm_object_wrapper)::set(this,"env.magent.sqr.run_phase","default_sequence", apb_wr_rd_seq::get_type());
		wr_rd_seq_5 = apb_5_wr_5_rd_seq::type_id::create("wr_rd_seq");
		wr_rd_seq = apb_wr_rd_seq::type_id::create("wr_rd_seq");
	endfunction
	
	task run_phase(uvm_phase phase);
	
		apb_wr_rd_seq seq;
		phase.raise_objection(this);
		fork 
			begin
				wr_rd_seq.start(env.magent.sqr);
				apb_common::total_tx_count = 2;
			end
			begin
				wr_rd_seq_5.start(env.magent.sqr);
				apb_common::total_tx_count = 10;
			end
		join
		phase.drop_objection(this);
		
	endtask

endclass

class apb_5_wr_5_rd_test extends apb_base_test;
	
	apb_5_wr_5_rd_seq wr_rd_seq;
	`uvm_component_utils(apb_5_wr_5_rd_test)
	`NEW_COMP
	
	task run_phase(uvm_phase phase);
		
		wr_rd_seq = apb_5_wr_5_rd_seq::type_id::create("wr_rd_seq");
		phase.raise_objection(this);
		phase.phase_done.set_drain_time(this,100);
		apb_common::total_tx_count = 10;
		wr_rd_seq.start(env.magent.sqr);
		phase.drop_objection(this);
		
	endtask
	
endclass