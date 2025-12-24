class apb_responeder extends uvm_component;
	
	virtual apb_intf vif;
	bit [31:0] mem[*];
	
	`uvm_component_utils(apb_responeder);
	`NEW_COMP
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		uvm_resource_db#(virtual apb_intf)::read_by_name("GLOBAL","APB_INTF",vif,this);
	endfunction
	
	task run_phase(uvm_phase phase);
		forever begin
			@(posedge vif.pclk);
			if(vif.penable) begin
				vif.pready = 1;
				vif.presp = 0;
				if(vif.pwrite) begin
					mem[vif.paddr] = vif.pwdata;
				end
				else begin
					vif.prdata = mem[vif.paddr];
				end 
			end
			else begin
				vif.pready = 0;
				vif.prdata = 0;
			end
		end
	endtask
	
endclass


	
	