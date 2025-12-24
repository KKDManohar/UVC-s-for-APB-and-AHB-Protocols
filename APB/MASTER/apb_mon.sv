class apb_mon extends uvm_monitor;
	
	virtual apb_intf.mon_mp vif;
	uvm_analysis_port#(apb_tx) ap_port;
	apb_tx tx;
	
	`uvm_component_utils(apb_mon)
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(virtual apb_intf)::read_by_name("GLOBAL","APB_INTF",vif,this);
		ap_port = new("ap_port",this);
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever begin
			@(vif.mon_cb);
			tx = apb_tx::type_id::create("tx");
			if(vif.mon_cb.pready && vif.mon_cb.penable)  begin
				tx.paddr = vif.mon_cb.paddr;
				tx.wr_rd = vif.mon_cb.pwrite;
				if(vif.mon_cb.pwrite == 1) tx.pwdata = vif.mon_cb.pwdata;
				else tx.pwdata = vif.mon_cb.prdata;
				ap_port.write(tx);
			end
		end
		
	endtask

endclass
	