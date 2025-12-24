onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hclk
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hrst
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/granted_f
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hbusreq
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hlock
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hgrant
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hmaster
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hmasterlock
add wave -noupdate -expand -group ARB_PIF /top/arb_pif/hsplit
add wave -noupdate -expand -group MPIF0 /top/mpif0/hclk
add wave -noupdate -expand -group MPIF0 /top/mpif0/hrst
add wave -noupdate -expand -group MPIF0 /top/mpif0/haddr
add wave -noupdate -expand -group MPIF0 /top/mpif0/hburst
add wave -noupdate -expand -group MPIF0 /top/mpif0/hprot
add wave -noupdate -expand -group MPIF0 /top/mpif0/hsize
add wave -noupdate -expand -group MPIF0 /top/mpif0/hnonsec
add wave -noupdate -expand -group MPIF0 /top/mpif0/hexcl
add wave -noupdate -expand -group MPIF0 /top/mpif0/htrans
add wave -noupdate -expand -group MPIF0 /top/mpif0/hwdata
add wave -noupdate -expand -group MPIF0 /top/mpif0/hrdata
add wave -noupdate -expand -group MPIF0 /top/mpif0/hwrite
add wave -noupdate -expand -group MPIF0 /top/mpif0/hreadyout
add wave -noupdate -expand -group MPIF0 /top/mpif0/hresp
add wave -noupdate -expand -group MPIF0 /top/mpif0/hexokay
add wave -noupdate -expand -group MPIF1 /top/mpif1/hclk
add wave -noupdate -expand -group MPIF1 /top/mpif1/hrst
add wave -noupdate -expand -group MPIF1 /top/mpif1/haddr
add wave -noupdate -expand -group MPIF1 /top/mpif1/hburst
add wave -noupdate -expand -group MPIF1 /top/mpif1/hprot
add wave -noupdate -expand -group MPIF1 /top/mpif1/hsize
add wave -noupdate -expand -group MPIF1 /top/mpif1/hnonsec
add wave -noupdate -expand -group MPIF1 /top/mpif1/hexcl
add wave -noupdate -expand -group MPIF1 /top/mpif1/htrans
add wave -noupdate -expand -group MPIF1 /top/mpif1/hwdata
add wave -noupdate -expand -group MPIF1 /top/mpif1/hrdata
add wave -noupdate -expand -group MPIF1 /top/mpif1/hwrite
add wave -noupdate -expand -group MPIF1 /top/mpif1/hreadyout
add wave -noupdate -expand -group MPIF1 /top/mpif1/hresp
add wave -noupdate -expand -group MPIF1 /top/mpif1/hexokay
add wave -noupdate -group MPIF2 /top/mpif2/hclk
add wave -noupdate -group MPIF2 /top/mpif2/hrst
add wave -noupdate -group MPIF2 /top/mpif2/haddr
add wave -noupdate -group MPIF2 /top/mpif2/hburst
add wave -noupdate -group MPIF2 /top/mpif2/hprot
add wave -noupdate -group MPIF2 /top/mpif2/hsize
add wave -noupdate -group MPIF2 /top/mpif2/hnonsec
add wave -noupdate -group MPIF2 /top/mpif2/hexcl
add wave -noupdate -group MPIF2 /top/mpif2/htrans
add wave -noupdate -group MPIF2 /top/mpif2/hwdata
add wave -noupdate -group MPIF2 /top/mpif2/hrdata
add wave -noupdate -group MPIF2 /top/mpif2/hwrite
add wave -noupdate -group MPIF2 /top/mpif2/hreadyout
add wave -noupdate -group MPIF2 /top/mpif2/hresp
add wave -noupdate -group MPIF2 /top/mpif2/hexokay
add wave -noupdate -group SPIF0 /top/spif0/hclk
add wave -noupdate -group SPIF0 /top/spif0/hrst
add wave -noupdate -group SPIF0 /top/spif0/haddr
add wave -noupdate -group SPIF0 /top/spif0/hburst
add wave -noupdate -group SPIF0 /top/spif0/hprot
add wave -noupdate -group SPIF0 /top/spif0/hsize
add wave -noupdate -group SPIF0 /top/spif0/hnonsec
add wave -noupdate -group SPIF0 /top/spif0/hexcl
add wave -noupdate -group SPIF0 /top/spif0/htrans
add wave -noupdate -group SPIF0 /top/spif0/hwdata
add wave -noupdate -group SPIF0 /top/spif0/hrdata
add wave -noupdate -group SPIF0 /top/spif0/hwrite
add wave -noupdate -group SPIF0 /top/spif0/hreadyout
add wave -noupdate -group SPIF0 /top/spif0/hresp
add wave -noupdate -group SPIF0 /top/spif0/hexokay
add wave -noupdate -group SPIF1 /top/spif1/hclk
add wave -noupdate -group SPIF1 /top/spif1/hrst
add wave -noupdate -group SPIF1 /top/spif1/haddr
add wave -noupdate -group SPIF1 /top/spif1/hburst
add wave -noupdate -group SPIF1 /top/spif1/hprot
add wave -noupdate -group SPIF1 /top/spif1/hsize
add wave -noupdate -group SPIF1 /top/spif1/hnonsec
add wave -noupdate -group SPIF1 /top/spif1/hexcl
add wave -noupdate -group SPIF1 /top/spif1/htrans
add wave -noupdate -group SPIF1 /top/spif1/hwdata
add wave -noupdate -group SPIF1 /top/spif1/hrdata
add wave -noupdate -group SPIF1 /top/spif1/hwrite
add wave -noupdate -group SPIF1 /top/spif1/hreadyout
add wave -noupdate -group SPIF1 /top/spif1/hresp
add wave -noupdate -group SPIF1 /top/spif1/hexokay
add wave -noupdate -group SPIF2 /top/spif2/hclk
add wave -noupdate -group SPIF2 /top/spif2/hrst
add wave -noupdate -group SPIF2 /top/spif2/haddr
add wave -noupdate -group SPIF2 /top/spif2/hburst
add wave -noupdate -group SPIF2 /top/spif2/hprot
add wave -noupdate -group SPIF2 /top/spif2/hsize
add wave -noupdate -group SPIF2 /top/spif2/hnonsec
add wave -noupdate -group SPIF2 /top/spif2/hexcl
add wave -noupdate -group SPIF2 /top/spif2/htrans
add wave -noupdate -group SPIF2 /top/spif2/hwdata
add wave -noupdate -group SPIF2 /top/spif2/hrdata
add wave -noupdate -group SPIF2 /top/spif2/hwrite
add wave -noupdate -group SPIF2 /top/spif2/hreadyout
add wave -noupdate -group SPIF2 /top/spif2/hresp
add wave -noupdate -group SPIF2 /top/spif2/hexokay
add wave -noupdate -group SPIF3 /top/spif3/hclk
add wave -noupdate -group SPIF3 /top/spif3/hrst
add wave -noupdate -group SPIF3 /top/spif3/haddr
add wave -noupdate -group SPIF3 /top/spif3/hburst
add wave -noupdate -group SPIF3 /top/spif3/hprot
add wave -noupdate -group SPIF3 /top/spif3/hsize
add wave -noupdate -group SPIF3 /top/spif3/hnonsec
add wave -noupdate -group SPIF3 /top/spif3/hexcl
add wave -noupdate -group SPIF3 /top/spif3/htrans
add wave -noupdate -group SPIF3 /top/spif3/hwdata
add wave -noupdate -group SPIF3 /top/spif3/hrdata
add wave -noupdate -group SPIF3 /top/spif3/hwrite
add wave -noupdate -group SPIF3 /top/spif3/hreadyout
add wave -noupdate -group SPIF3 /top/spif3/hresp
add wave -noupdate -group SPIF3 /top/spif3/hexokay
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {741 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 207
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {1050 ns}
