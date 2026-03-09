# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
C { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 16
	offset_end 27
}
A { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 28
	offset_end 39
}
B { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 40
	offset_end 51
}
alpha { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 52
	offset_end 59
}
beta { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 60
	offset_end 67
}
ni { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 68
	offset_end 75
}
nj { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 76
	offset_end 83
}
nk { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 84
	offset_end 91
}
ap_start { }
ap_done { }
ap_ready { }
ap_idle { }
}
dict set axilite_register_dict control $port_control


