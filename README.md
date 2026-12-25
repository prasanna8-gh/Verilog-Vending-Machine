# Vending Machine Controller using Verilog HDL

## 1. Project Overview

This project implements a simple vending machine controller using Verilog HDL and Finite State Machine (FSM) architecture.

The vending machine accepts ₹5 and ₹10 coins and dispenses a product worth ₹10. It also returns ₹5 change when the customer inserts ₹15.

## 2. Project Objectives

- Design an FSM-based vending machine controller.
- Understand sequential and combinational logic.
- Implement state transitions using Verilog HDL.
- Develop a testbench to verify the design.
- Simulate and analyze the design using ModelSim.

## 3. Design Specifications

| Parameter | Description |
|---|---|
| Product Price | ₹10 |
| Coin Inputs | ₹5 and ₹10 |
| Clock | Positive edge triggered |
| Reset | Active high |
| Change Output | ₹5 |
| Design Type | FSM-based controller |

## 4. FSM States

- IDLE: Waiting for coin insertion.
- HAVE_5: ₹5 has been received.
- DISPENSE: Product is dispensed.
- DISPENSE_CHANGE: Product is dispensed and ₹5 change is returned.

## 5. Tools Used

- Verilog HDL
- ModelSim
- FSM-based RTL design
- Testbench-based simulation

## 6. Project Files

- `vending_machine.v` – Main Verilog RTL design.
- `vending_machine_tb.v` – Testbench for functional verification.
- `run.do` – ModelSim automation script.

## 7. Verification Scenarios

1. Insertion of ₹10.
2. Insertion of ₹5 followed by ₹5.
3. Insertion of ₹5 followed by ₹10.
4. Reset functionality.

## 8. Simulation Results

The design was simulated using ModelSim. The testbench checks the expected dispense and change outputs against the actual outputs.

## 9. Learning Outcomes

- Understanding FSM architecture.
- Writing Verilog RTL code.
- Developing simulation testbenches.
- Verifying digital circuit functionality.
- Using ModelSim for RTL simulation.

## 10. Future Improvements

- Add support for additional coin denominations.
- Implement a cancellation and refund feature.
- Develop a more advanced SystemVerilog verification environment.

**Author:** Sri Lakshmi Prasanna
