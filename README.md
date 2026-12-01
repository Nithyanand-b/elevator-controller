# 4-Floor Elevator Controller (FSM)

A Moore FSM lift for 4 floors (GND to 3), written in Verilog and simulated in QuestaSim.

Full report: [Elevator_Report.pdf](docs/report/Elevator_Report.pdf)

- 3F is pressed with the door closed. The lift picks floor 3 and goes up one floor per clock, then clears the request.

  ![Going up to floor 3](docs/images/wave_1_up_to_3.png)

- While the door is open, the lift waits. When the door closes, it turns down and goes to floor 1.

  ![Going down to floor 1](docs/images/wave_2_down_to_1.png)

- Going up to 3, the lift stops at floor 2 because someone inside pressed 2. Then it goes to 3, turns, and stops at 2 again for the DOWN call.

  ![Stopping on the way](docs/images/wave_3_stop_on_way.png)

## Run it

```
cd sim
vsim -c -do "do run.do; quit -f"    # console
vsim -do wave.do                    # with waveforms
```
