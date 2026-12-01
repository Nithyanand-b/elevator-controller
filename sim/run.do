# run.do -- compile and run the elevator testbench in QuestaSim
#   GUI:   do run.do
#   batch: vsim -c -do "do run.do; quit -f"
quietly catch {quit -sim}
if {![file exists work]} { vlib work }
vlog ../rtl/floor_elevator.v ../tb/tb.v
vsim -voptargs=+acc work.tb
if {![batch_mode]} {
  add wave /tb/clk /tb/rst /tb/door_close
  add wave /tb/gnd_floor /tb/first_floor /tb/second_floor /tb/third_floor
  add wave -radix binary /tb/up_call /tb/down_call
  add wave -radix unsigned /tb/floor /tb/dut/ns /tb/dut/dir_up
  add wave -radix binary /tb/dut/request /tb/dut/req_up /tb/dut/req_down
}
run -all
