onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /top/pclk
add wave -noupdate /top/prst
add wave -noupdate /top/pclk
add wave -noupdate /top/prst
add wave -noupdate /top/pif/pclk
add wave -noupdate /top/pif/prst
add wave -noupdate /top/pif/paddr
add wave -noupdate /top/pif/pwdata
add wave -noupdate /top/pif/prdata
add wave -noupdate /top/pif/pwrite
add wave -noupdate /top/pif/penable
add wave -noupdate /top/pif/pready
add wave -noupdate /top/pif/presp
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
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
WaveRestoreZoom {0 ns} {1 us}
