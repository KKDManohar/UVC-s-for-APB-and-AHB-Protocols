class ahb_seq_lib extends uvm_sequence#(ahb_tx);
	
	`uvm_object_utils(ahb_seq_lib)
	`NEW_OBJ
	
	// task pre_body();
		// uvm_phase phase = get_starting_phase();
		// if(phase != null) begin
			// $display("Raising Objectrion");
			// phase.phase_done.set_drain_time(this,100);
			// phase.raise_objection(this);
		// end
	// endtask
	
	// task post_body();
		// uvm_phase phase = get_starting_phase();
		// if(phase != null) begin
			// $display("drop objection");
			// phase.drop_objection(this);
		// end
	// endtask
	
endclass


class ahb_wr_rd_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_seq)
	`NEW_OBJ
	
	task body();
		repeat(5) `uvm_do_with(req,{req.wr_rd == 1;})
		repeat(5) `uvm_do_with(req,{req.wr_rd == 0;})
	endtask
	
endclass


	