# wave.do -- GUI run with a clean Wave window
#   do wave.do                     (full run)
#   set T0 20; set T1 100; do wave.do   (zoom on a time window, in ns)
quietly catch {quit -sim}
if {![file exists work]} { vlib work }
vlog ../rtl/floor_elevator.v ../tb/tb.v
vsim -voptargs=+acc work.tb

add wave -divider "INPUTS"
add wave sim:/tb/clk
add wave sim:/tb/rst
add wave -height 40 -color orange sim:/tb/door_close
add wave sim:/tb/gnd_floor sim:/tb/first_floor sim:/tb/second_floor sim:/tb/third_floor
add wave -radix binary sim:/tb/up_call sim:/tb/down_call
add wave -divider "LIFT"
add wave -height 40 -radix unsigned -color yellow sim:/tb/floor
add wave -height 40 -radix unsigned sim:/tb/dut/ns
add wave sim:/tb/dut/moving
add wave -height 40 sim:/tb/dut/stop sim:/tb/dut/dir_up
add wave -divider "REMEMBERED REQUESTS"
add wave -radix binary sim:/tb/dut/request sim:/tb/dut/req_up sim:/tb/dut/req_down

configure wave -signalnamewidth 1 -namecolwidth 150 -valuecolwidth 60 -timelineunits ns
run -all
if {![info exists T0]} { set T0 0 }
if {![info exists T1]} { set T1 300 }
wave zoom range ${T0}ns ${T1}ns
