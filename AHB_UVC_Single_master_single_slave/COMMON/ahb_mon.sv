class ahb_mon extends uvm_monitor;
	`uvm_component_utils(ahb_mon)
	`NEW_COMP
	
	uvm_analysis_port#(ahb_tx) ap_port;
	ahb_tx tx;
	trans_t prev_htrans = IDLE;
 	virtual ahb_intf.mon_mp vif;
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		ap_port = new("ap_port",this);
		if(!uvm_resource_db#(virtual ahb_intf)::read_by_type("AHB",vif,this))
			`uvm_error("Resource DB Error","not able to recieve interface from resource db")
	endfunction
	
	task run_phase(uvm_phase phase);
	$display("mon run phase");
	forever begin
		@(vif.mon_cb);
		//if(vif.hreadyout == 1) begin
		case (vif.mon_cb.htrans)
			IDLE : begin
				case (prev_htrans)
					IDLE : begin
						//Do Nothing
					end
					BUSY : begin
						`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_BUSY_IDLE")
					end
					NONSEQ : begin
						data_phase();
						ap_port.write(tx);
					end
					SEQ : begin
						data_phase();
						ap_port.write(tx);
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
					end
					SEQ : begin
						data_phase();
					end
				endcase
			end
			NONSEQ : begin
				case (prev_htrans)
					IDLE : begin
						collect_addr_phase();
						// tx.print();
						// $display("vif.htrans = %0d",vif.htrans);
					end
					BUSY : begin
						`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_BUSY_NONSEQ")
					end
					NONSEQ : begin
						data_phase();
						$display("Hiii");
						ap_port.write(tx);
						$display("Writing Tx to ap_port");
						tx.print();
						collect_addr_phase();
					end
					SEQ : begin
						data_phase();
						$display("Hiii");
						ap_port.write(tx);
						$display("Writing Tx to ap_port");
						tx.print();
						collect_addr_phase();
					end
				endcase
			end
			SEQ : begin
				case (prev_htrans)
					IDLE : begin
						`uvm_error("AHB_TX","Illegal Htrans Scenario : H_trans_IDLE_SEQ")
					end
					BUSY : begin
						//collect_addr_phase(); // it will ovveride the existing adddr information
					end
					NONSEQ : begin
						data_phase();
						//collect_addr_phase();
						//tx.print();
					end
					SEQ : begin
						data_phase();
						//collect_addr_phase();
						//tx.print();
					end
				endcase
			end
		endcase
		prev_htrans = trans_t'(vif.mon_cb.htrans);
		//end
		//$display("vif.htrans = %0d",vif.htrans);
	end
	endtask
	
	
	task collect_addr_phase();
		tx = ahb_tx::type_id::create("tx");
		tx.addr = vif.mon_cb.haddr;
		tx.burst = burst_t'(vif.mon_cb.hburst);
		tx.prot = vif.mon_cb.hprot;
		tx.size = vif.mon_cb.hsize;
		tx.nonsec = vif.mon_cb.hnonsec;
		tx.excl = vif.mon_cb.hexcl;
		tx.wr_rd = vif.mon_cb.hwrite;
	endtask
	
	task data_phase();
		if(tx.wr_rd == 1) begin
			tx.dataQ.push_back(vif.mon_cb.hwdata);
		end
		if(tx.wr_rd == 0) begin
			tx.dataQ.push_back(vif.mon_cb.hrdata);
		end
	endtask
	
endclass