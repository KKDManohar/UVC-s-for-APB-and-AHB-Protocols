class apb_tx extends uvm_sequence_item;

	rand bit [31:0] paddr;
	rand bit [31:0] pwdata;
	rand bit wr_rd;
	rand bit [3:0] sel;
	
	`uvm_object_utils_begin(apb_tx)
		`uvm_field_int(paddr,UVM_ALL_ON)
		`uvm_field_int(pwdata,UVM_ALL_ON)
		`uvm_field_int(wr_rd,UVM_ALL_ON)
		`uvm_field_int(sel,UVM_ALL_ON)
	`uvm_object_utils_end
	`NEW_OBJ
	
	constraint sel_c {
		$onehot0(sel) == 1;
	}

endclass

