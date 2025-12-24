//base sequence

class apb_base_seq extends uvm_sequence#(apb_tx);

	`uvm_object_utils(apb_base_seq)
	`NEW_OBJ
	
	// task pre_body();
		// uvm_phase starting_phase;
		// starting_phase = get_starting_phase();
		// if(starting_phase != null) begin
			// starting_phase.raise_objection(this);
			// starting_phase.phase_done.set_drain_time(this,100);
		// end
	// endtask
	
	
	// task post_body();
		// uvm_phase starting_phase;
		// starting_phase = get_starting_phase();
		// if(starting_phase != null) begin
			// starting_phase.drop_objection(this);
		// end
	// endtask
	
endclass
			

//functional sequence

class apb_wr_rd_seq extends apb_base_seq;

	`uvm_object_utils(apb_wr_rd_seq)
	`NEW_OBJ
	
	task body();
		bit [31:0] addr;
		//1 wr followed by 1 rd
		`uvm_do_with(req,{req.wr_rd == 1;})
		addr = req.paddr;
		//rd tx
		`uvm_do_with(req,{req.wr_rd == 0; req.paddr == addr;})
	endtask
	
endclass

class apb_5_wr_5_rd_seq extends apb_base_seq;

	`uvm_object_utils(apb_5_wr_5_rd_seq)
	`NEW_OBJ
	
	task body();
		bit [31:0] addrQ[$];
		
		repeat(5) begin
			`uvm_do_with(req,{req.wr_rd == 1;})
			addrQ.push_back(req.paddr);
		end
		
		repeat(5) begin
			`uvm_do_with(req,{req.wr_rd == 0; req.paddr == addrQ.pop_front();})
		end
		
	endtask
	
endclass