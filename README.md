# FSM-Based Traffic Light Controller Using Verilog HDL (Moore FSM)

## Project Overview
This project implements a traffic light controller using Verilog Hardware Description Language (HDL). The design uses a Finite State Machine (FSM) to control traffic light sequences through defined state transitions.

The project focuses on digital logic design, sequential circuit implementation, RTL development and functional verification.

## Objectives
- Understand and implement FSM-based digital systems.
- Design traffic light sequencing using Verilog HDL.
- Implement state transition and output logic.
- Verify the design through simulation and testbench development.

## Tools Used
- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Design Methodology
The controller is implemented using an FSM architecture. The design consists of:
- State transition logic
- Sequential state register
- Combinational output logic

## Verification
A Verilog testbench was developed to verify the controller's behaviour under different simulation scenarios.

Simulation was performed using Icarus Verilog, and signal waveforms were analysed using GTKWave.

## Simulation Results

The RTL design was simulated using Icarus Verilog. The resulting waveform was inspected using GTKWave to verify the controller's state transitions and traffic light output sequence.

### Waveform

![Traffic Light Controller Simulation](screenshots/GTKWave sim traffic light controller.png)

## Project Documentation

Refer to the complete project report in the `docs/` directory.

## Source Code

- RTL Design: `rtl/traffic_light_controller2.v`
- Testbench: `testbench/traffic_light_tb.v`

## Project Structure
- `rtl/` – RTL source code
- `testbench/` – Verilog testbench
- `GTKWave sim traffic light controller.png` – Simulation waveform evidence
- `repo.pdf` – Project documentation

## Learning Outcomes
- Practical understanding of FSM design.
- Experience with Verilog RTL implementation.
- Testbench development and simulation.
- Functional verification and waveform analysis.

## Author

Harsh Sharma  
B.Tech – Electronics and Communication Engineering  
MPUAT, Udaipur

