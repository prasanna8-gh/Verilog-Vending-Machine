vlib work
vmap work work

# Compile Verilog design
vlog vending_machine.v

# Compile testbench
vlog vending_machine_tb.v

# Start simulation
vsim -voptargs=+acc work.vending_machine_tb

# Add clock and reset signals
add wave -divider "CLOCK AND RESET"
add wave sim:/vending_machine_tb/clk
add wave sim:/vending_machine_tb/reset

# Add coin inputs
add wave -divider "COIN INPUTS"
add wave sim:/vending_machine_tb/coin5
add wave sim:/vending_machine_tb/coin10

# Add output signals
add wave -divider "OUTPUTS"
add wave sim:/vending_machine_tb/dispense
add wave sim:/vending_machine_tb/change5

# Add FSM states
add wave -divider "FSM STATES"
add wave -radix binary sim:/vending_machine_tb/DUT/present_state
add wave -radix binary sim:/vending_machine_tb/DUT/next_state

# Run simulation
run -all