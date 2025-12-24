class ahb_drv extends uvm_driver#(ahb_tx);
	//bit master_slave_flag;
	virtual ahb_intf.master_mp vif;
	virtual arb_intf.master_mp arb_vif;
	int master_num;
	
	`uvm_component_utils_begin(ahb_drv)
		//`uvm_field_int(master_slave_flag, UVM_ALL_ON)
		`uvm_field_int(master_num,UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	
	
	function void build_phase(uvm_phase phase);
		string pif_name;
		super.build_phase(phase);
		$sformat(pif_name, "MPIF%0d", master_num);
		$display("master_num = %0d", master_num);
		if(!uvm_resource_db#(virtual ahb_intf)::read_by_name("AHB",pif_name,vif,this))
			`uvm_error("Resource DB Error","not able to recieve ahb_intf from resource db")
		if(!uvm_resource_db#(virtual arb_intf)::read_by_type("AHB",arb_vif,this))
			`uvm_error("Resource DB Error","not able to recieve arb_intf from resource db")
	endfunction
	
	task run_phase(uvm_phase phase);
		//if(master_slave_flag == 1) begin
		wait(vif.master_cb.hrst == 0);
		forever begin
			seq_item_port.get_next_item(req);
			//req.print();
			drive_tx(req);
			seq_item_port.item_done();
		end
		// end
		// end
		// else begin
			// `uvm_info("AHB_DRV","Driver behaving like slave",UVM_NONE)
		// end
	endtask
	
	task drive_tx(ahb_tx req);
		arb_phase(req);
		//implementing bursts len nuumber of phases
		//also implementing pipeline
		addr_phase(req,1);
		//#10;
		for(int i = 0; i < req.len - 1; i++) begin
		fork
			//#10;
			addr_phase(req);
			data_phase(req);
		join
		end
		//#10;
		data_phase(req);
		set_default_values();
	endtask
	
	task set_default_values();
		arb_vif.master_cb.hbusreq[master_num] <= 0;
		arb_vif.master_cb.hlock[master_num] <= 0;
		arb_vif.master_cb.granted_f <= 0;
		vif.master_cb.haddr <= 0;
		vif.master_cb.hburst <= 0;
		vif.master_cb.hprot <= 0;
		vif.master_cb.hsize <= 0;
		vif.master_cb.hnonsec <= 0;
		vif.master_cb.htrans <= IDLE;
		vif.master_cb.hwrite <= 0;
		@(vif.master_cb);
		vif.master_cb.hwdata <= 0;
	endtask
		
	task arb_phase(ahb_tx req);
		`uvm_info("AHB_TX", "arb_phase", UVM_FULL)
		@(arb_vif.master_cb);
		arb_vif.master_cb.hbusreq[master_num] <= 1;
		arb_vif.master_cb.hlock[master_num] <= req.masterlock;
		wait(arb_vif.master_cb.hgrant[master_num] == 1);
		arb_vif.master_cb.hmaster <= req.master;
		arb_vif.master_cb.hmasterlock <= req.masterlock;
		//@(arb_vif.master_cb);
	endtask
	
	task addr_phase(ahb_tx req, bit first_beat_f = 0);
		`uvm_info("AHB_TX","addr_phase",UVM_FULL)
		@(vif.master_cb);
		vif.master_cb.haddr <= req.addr_t;
		vif.master_cb.hburst <= req.burst;
		vif.master_cb.hprot <= req.prot;
		vif.master_cb.hsize <= req.size;
		vif.master_cb.hnonsec <= req.nonsec;
		vif.master_cb.hexcl <= req.excl;
		if(first_beat_f == 1) vif.master_cb.htrans <= NONSEQ;
		if(first_beat_f == 0) vif.master_cb.htrans <= SEQ;
		vif.master_cb.hwrite <= req.wr_rd;
		//do not wait for hready in first_beat 
		if(first_beat_f == 0) wait(vif.master_cb.hreadyout == 1);
		req.addr_t = req.addr_t + 2**req.size;
		if(req.addr_t >= req.upper_wrap_addr) begin
			req.addr_t = req.lower_wrap_addr;
		end
	endtask
	
	task data_phase(ahb_tx req);
		`uvm_info("AHB_TX","data_phase",UVM_FULL)
		@(vif.master_cb);
		if(req.wr_rd == 1)
			vif.master_cb.hwdata <= req.dataQ.pop_front();
		if(req.wr_rd == 0) 
			req.dataQ.push_back(vif.master_cb.hrdata);
		req.resp = vif.master_cb.hresp;
		if(vif.master_cb.hresp == ERROR) begin
			`uvm_error("AHB_TX","Slave Issued Error Response")
		end
		wait(vif.master_cb.hreadyout == 1);
	endtask
	
endclass