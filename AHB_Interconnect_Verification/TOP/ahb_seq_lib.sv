class ahb_seq_lib extends uvm_sequence#(ahb_tx);
	
	`uvm_object_utils(ahb_seq_lib)
	`NEW_OBJ
	
	task pre_body();
		// uvm_phase phase = get_starting_phase();
		// if(phase != null) begin
		if(starting_phase != null) begin //we need to use starting_phase instead of the above in uvm 1.2
			$display("Raising Objectrion");
			starting_phase.phase_done.set_drain_time(this,100);
			starting_phase.raise_objection(this);
		end
	endtask
	
	task post_body();
		// uvm_phase phase = get_starting_phase();
		// if(phase != null) begin
		if(starting_phase != null) begin
			$display("drop objection");
			starting_phase.drop_objection(this);
		end
	endtask
	
endclass


class ahb_wr_rd_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;})
	endtask
	
endclass


class ahb_mult_wr_rd_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_mult_wr_rd_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addrQ[$];
	int num_tx;
	
	task body(); 
		assert(uvm_resource_db#(int)::read_by_name("GLOBAL","NUM_TX",num_tx));
		repeat(num_tx) begin
			`uvm_do_with(req,{req.wr_rd == 1;})
			wr_addrQ.push_back(req.addr);
		end
		repeat(num_tx) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addrQ.pop_front();})
	endtask
	
endclass

class ahb_wr_rd_wrap_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_wrap_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == WRAP4;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;req.burst == WRAP4;})
	endtask
	
endclass

class ahb_mult_wr_rd_wrap_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_mult_wr_rd_wrap_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addrQ[$];
	int num_tx;
	
	task body(); 
		assert(uvm_resource_db#(int)::read_by_name("GLOBAL","NUM_TX",num_tx));
		repeat(num_tx) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == WRAP4;})
			wr_addrQ.push_back(req.addr);
		end
		repeat(num_tx) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addrQ.pop_front();req.burst == WRAP4;})
	endtask
	
endclass


class ahb_wr_rd_incr8_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_incr8_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == INCR8;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;req.burst == INCR8;})
	endtask
	
endclass

class ahb_wr_rd_incr16_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_incr16_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == INCR16;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;req.burst == INCR16;})
	endtask
	
endclass

class ahb_wr_rd_wrap16_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_wrap16_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == WRAP16;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;req.burst == WRAP16;})
	endtask
	
endclass

class ahb_mult_wr_rd_wrap16_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_mult_wr_rd_wrap16_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addrQ[$];
	int num_tx;
	
	task body(); 
		assert(uvm_resource_db#(int)::read_by_name("GLOBAL","NUM_TX",num_tx));
		repeat(num_tx) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == WRAP16;})
			wr_addrQ.push_back(req.addr);
		end
		repeat(num_tx) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addrQ.pop_front();req.burst == WRAP16;})
	endtask
	
endclass

class ahb_wr_rd_size3_incr8_seq extends ahb_seq_lib;

	`uvm_object_utils(ahb_wr_rd_size3_incr8_seq)
	`NEW_OBJ
	
	bit [31:0] wr_addr;
	
	task body(); 
		repeat(1) begin
			`uvm_do_with(req,{req.wr_rd == 1;req.burst == INCR8;req.size == 3;})
			wr_addr = req.addr;
		end
		repeat(1) `uvm_do_with(req,{req.wr_rd == 0;req.addr == wr_addr;req.burst == INCR8;req.size == 3;})
	endtask
	
endclass


	