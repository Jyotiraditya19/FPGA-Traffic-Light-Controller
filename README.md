# FPGA-Based Traffic Light Controller with Priority System 🚦

## Project Overview
This project implements a Traffic Light Controller system on an FPGA using Verilog. It simulates a standard 4-way intersection control system (North-South and East-West) using a Finite State Machine (FSM). 

**Key Feature:** A Priority Override Logic is implemented to handle emergency vehicles. When the emergency signal is active, the system immediately switches the North-South lane to GREEN and the East-West lane to RED to allow safe passage.

## Features
- **FSM Implementation:** Uses a 4-state Finite State Machine (NS-Green, NS-Yellow, EW-Green, EW-Yellow).
- **Priority Logic:** Asynchronous override for emergency vehicles.
- **Parametrized Timing:** Clock speeds and duration can be easily adjusted via Verilog parameters.
- **Hardware Ready:** Designed for Xilinx Spartan/Artix-7 boards (tested on Vivado).

## Technical Details
- **Language:** Verilog HDL
- **Design Tool:** Xilinx Vivado / ModelSim
- **Board:** [Insert Your Board Name Here, e.g., Basys 3 / Nexys A7]
- **Clock Frequency:** 100 MHz (adjustable)

## State Diagram
1. **S0 (NS Green):** North-South Green, East-West Red
2. **S1 (NS Yellow):** North-South Yellow, East-West Red
3. **S2 (EW Green):** North-South Red, East-West Green
4. **S3 (EW Yellow):** North-South Red, East-West Yellow
*(Emergency signal forces state to S0 instantly)*

## How to Run
### Simulation
1. Open ModelSim or Vivado Simulator.
2. Add files from `src/` and `sim/`.
3. Set `CLKS_PER_SEC` parameter to 50 for faster simulation visualization.
4. Run `tb_traffic_light.v`.

### Implementation
1. Create a new project in Xilinx Vivado.
2. Add `traffic_light_controller.v` as design source.
3. Add your board's `.xdc` file to `constraints/`.
4. Update `CLKS_PER_SEC` to match your board's frequency (e.g., 100,000,000 for 100MHz).
5. Run Synthesis, Implementation, and Generate Bitstream.

## Future Improvements
- Add a pedestrian crossing button.
- Implement a sensor-based dynamic timing system (wait for cars).
- Add a 7-segment display countdown timer.

## License
MIT License