`uvm_analysis_imp_decl(_m)
`uvm_analysis_imp_decl(_s)

class apb_sbd extends uvm_scoreboard;
	
	`uvm_component_utils(apb_sbd)
	`NEW_COMP
	
	uvm_analysis_imp_m#(apb_tx,apb_sbd) imp_m;
	uvm_analysis_imp_s#(apb_tx,apb_sbd) imp_s;
	apb_tx master_txQ[$];
	apb_tx slave_txQ[$];
	
	apb_tx mas_tx,slv_tx;
	
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		imp_m = new("imp_m",this);
		imp_s = new("imp_s",this);
	endfunction
	
	function void write_m(apb_tx tx);
		master_txQ.push_back(tx);
		tx.print();
	endfunction
	
	function void write_s(apb_tx tx);
		slave_txQ.push_back(tx);
		tx.print();
	endfunction
	
	task run_phase(uvm_phase phase);
		forever begin
			wait(master_txQ.size() && slave_txQ.size());
			// mas_tx.print();
			// slv_tx.print();
			mas_tx = master_txQ.pop_front();
			slv_tx = slave_txQ.pop_front();
			if(mas_tx.compare(slv_tx))
				apb_common::num_matches++;
			else
				apb_common::nummis_matches++;
		end
	endtask
	
endclass
	
	
	
	