`define NEW_COMP \
function new(input string name = "", uvm_component parent = null); \
	super.new(name,parent); \
endfunction


`define NEW_OBJ \
function new(input string name = ""); \
	super.new(name); \
endfunction

class apb_common;
	
	static int num_matches;
	static int nummis_matches;
	static int total_tx_count;

endclass



	