class ahb_responder extends uvm_driver#(ahb_tx);

	virtual ahb_intf.slave_mp vif;
	virtual ahb_intf vif_nocb;
	//virtual arb_intf.slave_mp arb_vif;
	byte mem[*]; //associative array
	int slave_num;
	
	`uvm_component_utils_begin(ahb_responder)
		`uvm_field_int(slave_num, UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	
	bit [31:0] addr_t;
	bit [2:0] burst_t;
	bit [6:0] prot_t;
	bit [2:0] size_t;
	bit nonsec_t;
	bit excl_t;
	bit [1:0] prev_htrans;
	bit write_t;

	function void build_phase(uvm_phase phase);
		string pif_name;
		super.build_phase(phase);
		$sformat(pif_name, "SPIF%0d", slave_num);
		$display("slave_num = %0d", slave_num);
		if(!(uvm_resource_db#(virtual ahb_intf)::read_by_name("AHB",pif_name, vif,this)))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
		if(!(uvm_resource_db#(virtual ahb_intf)::read_by_name("AHB",pif_name,vif_nocb,this)))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
		// if(!uvm_resource_db#(virtual arb_intf)::read_by_type("AHB",arb_vif,this))
			// `uvm_error("Resource DB Error","not able to recieve interface from resource db")
	endfunction
	
	task run_phase(uvm_phase phase);
	fork
		//Arbitration grant 
		// forever begin
			// @(arb_vif.slave_cb);
			// arb_vif.slave_cb.hgrant <= 0;
			// if(arb_vif.slave_cb.hbusreq[0] == 1) 
				// arb_vif.slave_cb.hgrant[0] <= 1;
			// else if(arb_vif.slave_cb.hbusreq[1] == 1) 
				// arb_vif.slave_cb.hgrant <= 1;
		// end
		//handling ahb write/read requests
		forever begin
			//@(vif.slave_cb.htrans);
			@(posedge vif_nocb.hclk);
			//@(vif.slave_cb);
			vif_nocb.hreadyout = 0;
			vif_nocb.hexokay = 0;
			vif_nocb.hresp = 0;
			//@(vif_nocb.htrans);
			case (vif_nocb.htrans)
			//case (vif.slave_cb.htrans)
				IDLE : begin
					case (prev_htrans)
						IDLE : begin
							//Do Nothing
							idle_phase();
							//vif_nocb.hreadyout = 0;
						end
						BUSY : begin
							`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_BUSY_IDLE")
						end
						NONSEQ : begin
							data_phase(); 
							vif_nocb.hreadyout = 1;
							vif_nocb.hresp = 0;
						end
						SEQ : begin
							//vif_nocb.hreadyout = 1;
							data_phase();
							vif_nocb.hresp = 0;
						end
					endcase 
				end
				BUSY : begin
					case (prev_htrans)
						IDLE : begin
							`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_IDLE_BUSY")
						end
						BUSY : begin
							//Do Nothing
						end
						NONSEQ : begin
							data_phase();
							vif_nocb.hreadyout = 1;
							vif_nocb.hresp = 0;
						end
						SEQ : begin
							data_phase();
							vif_nocb.hreadyout = 1;
							vif_nocb.hresp = 0;
						end
					endcase
				end
				NONSEQ : begin
					case (prev_htrans)
						IDLE : begin
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
						BUSY : begin
							`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_BUSY_NONSEQ")
						end
						NONSEQ : begin
							data_phase();
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
						SEQ : begin
							data_phase();
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
					endcase
				end
				SEQ : begin
					case (prev_htrans)
						IDLE : begin
							`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_IDLE_SEQ")
						end
						BUSY : begin
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
						NONSEQ : begin
							data_phase();
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
						SEQ : begin
							data_phase();
							collect_addr_phase();
							vif_nocb.hreadyout = 1;
						end
					endcase
				end
			endcase
			prev_htrans = vif_nocb.htrans;
			// if(vif.slave_cb.htrans inside {NONSEQ,SEQ}) begin
				// vif.slave_cb.hreadyout <= 1;
			// end
			// else begin
				// vif.slave_cb.hreadyout <= 0;
			// end
		end
	join
	endtask
	
	task collect_addr_phase();
		addr_t = vif_nocb.haddr;
		burst_t = vif_nocb.hburst;
		prot_t = vif_nocb.hprot;
		size_t = vif_nocb.hsize;
		nonsec_t = vif_nocb.hnonsec;
		excl_t = vif_nocb.hexcl;
		prev_htrans = vif_nocb.htrans;
		write_t = vif_nocb.hwrite;
		data_phase();
	endtask
	
	task data_phase();
		bit [63:0] wdata_t, rdata_t;
		//@(vif.slave_cb);
		wdata_t = vif_nocb.hwdata;
		for(int i = 0; i < 2**size_t; i++) begin
			if(write_t == 1) begin
				mem[addr_t + i] = wdata_t[7:0];
				wdata_t >>= 8;
			end
			if(write_t == 0) begin
				rdata_t <<= 8;
				rdata_t[7:0] = mem[addr_t+2**size_t-1-i];
			end
		end
		
		vif.slave_cb.hrdata <= rdata_t;
		// @(posedge vif_nocb.hclk)
		// vif.slave_cb.hrdata <= 0;
	
	// if(size_t == 2) begin
		// if(write_t == 1) begin
			// mem[addr_t] = vif.slave_cb.hwdata[7:0];
			// mem[addr_t+1] = vif.slave_cb.hwdata[15:8];
			// mem[addr_t+2] = vif.slave_cb.hwdata[23:16];
			// mem[addr_t+3] = vif.slave_cb.hwdata[31:24];
		// end
		// if(write_t == 0) begin
			// vif.slave_cb.hrdata[7:0] <= mem[addr_t];
			// vif.slave_cb.hrdata[15:8] <= mem[addr_t+1]; 
			// vif.slave_cb.hrdata[23:16] <= mem[addr_t+2];
			// vif.slave_cb.hrdata[31:24] <= mem[addr_t+3];
		// end
	// end
	
	// if(size_t == 3) begin
		// if(write_t == 1) begin
			// mem[addr_t] = vif.slave_cb.hwdata[7:0];
			// mem[addr_t+1] = vif.slave_cb.hwdata[15:8];
			// mem[addr_t+2] = vif.slave_cb.hwdata[23:16];
			// mem[addr_t+3] = vif.slave_cb.hwdata[31:24];
			// mem[addr_t+4] = vif.slave_cb.hwdata[39:32];
			// mem[addr_t+5] = vif.slave_cb.hwdata[47:40];
			// mem[addr_t+6] = vif.slave_cb.hwdata[55:48];
			// mem[addr_t+7] = vif.slave_cb.hwdata[63:56];
		// end
		// if(write_t == 0) begin
			// vif.slave_cb.hrdata[7:0] <= mem[addr_t];
			// vif.slave_cb.hrdata[15:8] <= mem[addr_t+1]; 
			// vif.slave_cb.hrdata[23:16] <= mem[addr_t+2];
			// vif.slave_cb.hrdata[31:24] <= mem[addr_t+3];
			// vif.slave_cb.hrdata[39:32] <= mem[addr_t+4];
			// vif.slave_cb.hrdata[47:40] <= mem[addr_t+5]; 
			// vif.slave_cb.hrdata[55:48] <= mem[addr_t+6];
			// vif.slave_cb.hrdata[63:56] <= mem[addr_t+7];
		// end
	// end
	
	endtask
	
	task idle_phase();
		vif.slave_cb.hrdata[7:0] = 0;
		vif.slave_cb.hrdata[15:8] = 0; 
		vif.slave_cb.hrdata[23:16] = 0;
		vif.slave_cb.hrdata[31:24] = 0;
	endtask
	
endclass


	