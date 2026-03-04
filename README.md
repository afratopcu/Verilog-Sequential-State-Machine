# Verilog Sequential State Machine ⏱️🔄

A digital hardware design project developed in Verilog HDL. This project demonstrates the transition from combinational logic to **Sequential Logic** by implementing a synchronous state machine (sequence recognizer) using custom-built memory elements.

## 📝 Project Overview

Unlike combinational circuits, sequential circuits possess memory; their outputs depend on both the current inputs and the previous state of the system. This project implements a custom state machine utilizing **D Flip-Flops** triggered by a clock signal. 

### System Architecture:
- **`dff` (D Flip-Flop):** A fundamental memory storage element implemented with an asynchronous active-high reset and positive-edge clock triggering.
- **`machine_d` (State Machine Core):** The main sequence recognizer module. It heavily utilizes **Structural Modeling**. Instead of using high-level behavioral `always` blocks for the state transitions, the next-state logic and output logic are meticulously constructed using fundamental logic gates (AND, OR, NOT) derived from boolean equations and Karnaugh Maps.
- **State Tracking:** Maintains a 3-bit state vector (`S`) representing the current state of the machine.

## 🚀 Technical Features

- **Structural Verilog:** Strict adherence to structural modeling for the next-state and output logic, demonstrating a deep understanding of hardware data paths and boolean optimization.
- **Asynchronous Reset:** The system can be safely reset to its initial state independent of the clock cycle.
- **Clocked Testbench (`machine_d_tb`):** A comprehensive testbench that simulates a continuous clock generator (`forever #10 CLK=~CLK;`) and injects a specific sequence of inputs (`x`) to verify the state transitions and outputs over time.
- **Waveform Simulation:** Fully compatible with VCD (Value Change Dump) generation for detailed timing analysis.

## 🛠️ Installation & Simulation

To compile and simulate this project, you will need a Verilog simulator such as **Icarus Verilog** (`iverilog`) and a waveform viewer like **GTKWave**.

1. **Clone the repository:**

```bash
git clone [https://github.com/afratopcu/Verilog-Sequential-State-Machine.git](https://github.com/afratopcu/Verilog-Sequential-State-Machine.git)
```

2. **Compile the modules and testbench:**
Navigate to the project directory and compile the files:

```bash
iverilog -o machine_sim machine_d_tb.v machine_d.v dff.v
```

3. **Run the simulation:**

```bash
vvp machine_sim
```

4. **View the Waveforms:**
The simulation generates a `machine_d_sim.vcd` file. Open it to analyze the clock cycles and state changes:

```bash
gtkwave machine_d_sim.vcd
```

---

*Developed as a Computer Engineering student at Hacettepe University.*