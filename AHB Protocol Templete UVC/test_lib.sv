class ahb_base_test extends uvm_test;
`uvm_component_utils(ahb_base_test)
`NEW_COMP

	ahb_env env;

	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("AHB_UVC","TEST : Build Phase",UVM_NONE)
		env = ahb_env::type_id::create("env",this);
		uvm_config_db#(int)::set(this,"env.magent.*","master_slave_flag",1);
		uvm_config_db#(int)::set(this,"env.sagent.*","master_slave_flag",0);
	endfunction
	
	function void end_of_elaboration_phase(uvm_phase phase);
		`uvm_info("TB Hirearchy",this.sprint(),UVM_NONE)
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
		wr_rd_seq.start(env.magent.sqr);
		phase.drop_objection(this);
	endtask
	
endclass
		
