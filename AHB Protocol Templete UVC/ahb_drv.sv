class ahb_drv extends uvm_driver#(ahb_tx);
	//bit master_slave_flag;
	ahb_tx req;
	`uvm_component_utils_begin(ahb_drv)
		//`uvm_field_int(master_slave_flag, UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	
	virtual ahb_intf vif;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		if(!uvm_resource_db#(virtual ahb_intf)::read_by_type("AHB",vif,this))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
	endfunction
	
	task run_phase(uvm_phase phase);
		//if(master_slave_flag == 1) begin
			forever begin
				req = ahb_tx::type_id::create("req");
				seq_item_port.get_next_item(req);
				req.print();
				seq_item_port.item_done();
			end
		// end
		// else begin
			// `uvm_info("AHB_DRV","Driver behaving like slave",UVM_NONE)
		// end
	endtask
		
		
	
endclass