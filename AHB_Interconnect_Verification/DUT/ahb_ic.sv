class ahb_ic extends uvm_component;

int num_masters, num_slaves;
virtual ahb_intf mvifA[];
virtual ahb_intf svifA[];
virtual arb_intf.slave_mp arb_vif;
virtual arb_intf arb_vif_nocb;
int granted_master = 0;
int slave_target;

	`uvm_component_utils_begin(ahb_ic)
		`uvm_field_int(num_masters,UVM_ALL_ON)
		`uvm_field_int(num_slaves,UVM_ALL_ON)
	`uvm_component_utils_end
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		string pif_name;
		super.build_phase(phase);  //this ensures that num_masters and num_slaves are retrived automatically withput using configdb
		mvifA = new[num_masters];
		svifA = new[num_slaves];
		//MPIF0 mapped to mvifA[0]
		//MPIF1 mapped to mvifA[1]
		for(int i = 0; i < num_masters; i++) begin
			$sformat(pif_name, "MPIF%0d",i);
			assert(uvm_resource_db#(virtual ahb_intf)::read_by_name("AHB",pif_name,mvifA[i],null));
		end
		for(int i = 0; i < num_slaves; i++) begin
			$sformat(pif_name, "SPIF%0d",i);
			assert(uvm_resource_db#(virtual ahb_intf)::read_by_name("AHB",pif_name,svifA[i],null));
		end
		assert(uvm_resource_db#(virtual arb_intf)::read_by_name("AHB","ARB_VIF",arb_vif,null));
		assert(uvm_resource_db#(virtual arb_intf)::read_by_name("AHB","ARB_VIF",arb_vif_nocb,null));
	endfunction
	
	task run_phase(uvm_phase phase);
	fork
		forever begin
			@(arb_vif.slave_cb);
			// arb_vif.hgrant = 0;
			// if(arb_vif.hbusreq[0] == 1) begin
				// arb_vif.hgrant[0] = 1;
				// granted_master = 0;
			// end
			// else if(arb_vif.hbusreq[1] == 1) begin
				// arb_vif.hgrant[1] = 1;
				// granted_master = 1;
			// end
			// else if(arb_vif.hbusreq[2] == 1) begin
				// arb_vif.hgrant[2] = 1;
				// granted_master = 2;
			// end
			// else begin
				// arb_vif.hgrant[0] = 1;
				// granted_master = 1;
			// end
			//@(posedge arb_vif.hclk);
			if(arb_vif_nocb.granted_f == 0) begin
				arb_vif.slave_cb.hgrant <= 1;
				granted_master = 0;
				for(int i = 0; i < num_masters; i++) begin
					if(arb_vif.slave_cb.hbusreq[i]) begin
						arb_vif.slave_cb.hgrant <= 0;
						arb_vif.slave_cb.hgrant[i] <= 1;
						granted_master = i;
						arb_vif_nocb.granted_f = 1;
						i = num_masters;
						break;
					end 
				end 
			end
		end
		forever begin 
			//wait(granted_master >= 0);
			@(posedge mvifA[granted_master].hclk);
			//slave_target = 0;
			if(mvifA[granted_master].haddr inside {[`S0_START:`S0_END]}) slave_target = 0;
			if(mvifA[granted_master].haddr inside {[`S1_START:`S1_END]}) slave_target = 1;
			if(mvifA[granted_master].haddr inside {[`S2_START:`S2_END]}) slave_target = 2;
			if(mvifA[granted_master].haddr inside {[`S3_START:`S3_END]}) slave_target = 3;
			//route the signals from master interface to slave interface and response signals form slave interface to master interface 
			svifA[slave_target].haddr = mvifA[granted_master].haddr;
			svifA[slave_target].hwrite = mvifA[granted_master].hwrite;
			svifA[slave_target].htrans = mvifA[granted_master].htrans;
			svifA[slave_target].hburst = mvifA[granted_master].hburst;
			svifA[slave_target].hprot = mvifA[granted_master].hprot;
			svifA[slave_target].hsize = mvifA[granted_master].hsize;
			svifA[slave_target].hwdata = mvifA[granted_master].hwdata;
			svifA[slave_target].hnonsec = mvifA[granted_master].hnonsec;
			svifA[slave_target].hexcl = mvifA[granted_master].hexcl;
			//response signals
			mvifA[granted_master].hrdata = svifA[slave_target].hrdata;
			mvifA[granted_master].hresp = svifA[slave_target].hresp;
			mvifA[granted_master].hreadyout = svifA[slave_target].hreadyout;
 		end
	join
	endtask
	
endclass

