class ahb_tx extends uvm_sequence_item;

	rand bit [31:0] addr;
	bit [31:0] addr_t;
	rand bit [31:0] dataQ[$];
	rand bit wr_rd;
	rand burst_t burst;
	rand bit [2:0] size;
	rand bit [4:0] len;
	rand bit [6:0] prot;
	rand bit excl;
	rand bit [3:0] master;
	rand bit nonsec;
	rand bit masterlock;
		 bit [1:0] resp;
		 bit exokay;
	integer tx_size;
	bit [31:0] lower_wrap_addr;
	bit [31:0] upper_wrap_addr;
	
	
	`uvm_object_utils_begin(ahb_tx)
		`uvm_field_int(addr,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_queue_int(dataQ,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(wr_rd,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_enum(burst_t, burst, UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(size,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(len,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(prot,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(excl,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(master,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(nonsec,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(masterlock,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(resp,UVM_ALL_ON|UVM_NOPACK)
		`uvm_field_int(exokay,UVM_ALL_ON|UVM_NOPACK)
	`uvm_object_utils_end
	`NEW_OBJ
	
	function void post_randomize();
		addr_t = addr;
		calc_wrap_boundaries();
	endfunction
	
	constraint burst_len_c {
		(burst == SINGLE) -> (len == 1);
		(burst inside {WRAP4, INCR4}) -> (len == 4);
		(burst inside {WRAP8, INCR8}) -> (len == 8);
		(burst inside {WRAP16, INCR16}) -> (len == 16);
		len inside {[1:16]}; //taksing care of INCR burst
	}
	
	constraint dataQ_c {
		(dataQ.size() == len);
	}
	
	//ahb only supports aligned transfers
	constraint aligned_c {
		addr % (2**size) == 0;
	}
	
	constraint master_c {
		soft master == 0;
	}
	
	//default transfers keep as INCR4
	constraint burst_c {
		soft burst == INCR4;
	}
	
	constraint size_c {
		soft size == 2;   //4 bytes per beat = 32 bit data
	}
	
	constraint slave_addr_c {
		(ahb_common::num_slaves == 1) -> (addr inside {[`S0_START:`S0_END]});
		(ahb_common::num_slaves == 2) -> (addr inside {[`S0_START:`S0_END], [`S1_START:`S1_END]});
		(ahb_common::num_slaves == 3) -> (addr inside {[`S0_START:`S0_END], [`S1_START:`S1_END], [`S2_START:`S2_END]});
		(ahb_common::num_slaves == 4) -> (addr inside {[`S0_START:`S0_END], [`S1_START:`S1_END], [`S2_START:`S2_END], [`S3_START:`S3_END]});
	}
	
	//methods
	function void calc_wrap_boundaries();
		//tx_size = num_transfers * bytes_per_beat;
		tx_size = len * (2**size);
		//eg = we have tx_size of 64
		//=> we are starting atvthe address 78
		lower_wrap_addr = addr - (addr%tx_size);
						// = 78 - (78%64)
						// = 78 - 14 = 64
		upper_wrap_addr = lower_wrap_addr + tx_size - 1;
						// = 64 + 64 - 1  = 127
	endfunction
	
endclass

