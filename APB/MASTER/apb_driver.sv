class apb_drv extends uvm_driver#(apb_tx);
	
	virtual apb_intf vif;
	
	`uvm_component_utils(apb_drv)
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(virtual apb_intf)::read_by_name("GLOBAL","APB_INTF",vif,this);
	endfunction
	
	task run_phase(uvm_phase phase);
	
		forever begin
			seq_item_port.get_next_item(req);
			//req.print();
			drive_tx(req);
			seq_item_port.item_done();
		end
	
	endtask
	
	task drive_tx(apb_tx tx);
		@(posedge vif.pclk);
		vif.paddr = tx.paddr;
		if(tx.wr_rd == 1) vif.pwdata = tx.pwdata;
		vif.pwrite = tx.wr_rd;
		//vif.psel = 1;
		vif.penable = 1;
		wait(vif.pready == 1);
		@(posedge vif.pclk);
		vif.paddr = 0;
		vif.pwrite = 0;
		vif.pwdata = 0;
		//vif.psel = 0;
		vif.penable = 0;
	endtask
	
endclass


		