# UART Transmitter – Week 2
## Parameterized Baud Rate Generator

### 1. Project Overview

This project implements and verifies a parameterized Baud Rate Generator using Verilog HDL as part of the Altrion Technologies UART Transmitter Internship – Week 2.

The baud rate generator produces periodic timing pulses that determine when a UART transmitter should move to the next data bit.

### 2. Design Specifications

| Parameter | Specification |
|---|---|
| Design | Baud Rate Generator |
| Hardware Description Language | Verilog HDL |
| Clock Frequency | 50 MHz |
| Clock Period | 20 ns |
| Supported Baud Rates | 9600 and 115200 |
| Reset | Asynchronous, Active High |
| Output | One-cycle baud tick |
| Simulation Tool | QuestaSim |

### 3. Baud Rate Calculations

The number of clock cycles required for one UART bit period is calculated using:

`CLKS_PER_BIT = Clock Frequency / Baud Rate`

**Test Case 1: 9600 Baud**

- Clock Frequency = 50 MHz
- Baud Rate = 9600
- Clock Cycles per Bit = 5208
- Expected Tick Period = 5208 × 20 ns
- Expected Period = 104.16 µs

**Test Case 2: 115200 Baud**

- Clock Frequency = 50 MHz
- Baud Rate = 115200
- Clock Cycles per Bit = 434
- Expected Tick Period = 434 × 20 ns
- Expected Period = 8.68 µs

### 4. Design Implementation

The baud generator is implemented using a parameterized counter.

The design uses:

- A clock input to increment the counter.
- An asynchronous active-high reset to initialize the counter and output.
- A configurable DIVISOR parameter to support different baud rates.
- A terminal-count comparison to determine when a bit period has elapsed.
- A one-clock-cycle tick pulse generated at every terminal count.

The same RTL module is instantiated twice with different divisor values to test both baud rates.

### 5. Simulation and Verification

The design was simulated using QuestaSim.

Two instances of the baud generator were tested simultaneously:

| Test Case | DIVISOR | Expected Tick Period |
|---|---:|---:|
| 9600 Baud | 5208 | 104160 ns |
| 115200 Baud | 434 | 8680 ns |

**Verification checks:**

1. Counter increments on every rising clock edge.
2. Counter resets after reaching its terminal count.
3. Baud tick is HIGH for one clock cycle.
4. Both baud-rate configurations generate the expected tick intervals.
5. Simulation output and waveforms were inspected.

**Simulation Result:** Both baud-rate configurations were successfully simulated and their timing behavior was verified against the calculated periods.

### 6. Project Files

| File | Description |
|---|---|
| `baud_gen.v` | Parameterized baud generator RTL |
| `tb_baud_gen.v` | Verilog testbench for both baud rates |
| `README.md` | Project documentation |

### 7. Tools Used

- Verilog HDL
- QuestaSim / ModelSim
- GitHub

### 8. Key Learnings

Through this task, I learned:

- Implementation of counters in Verilog.
- Clock division and terminal-count detection.
- Parameterized RTL module design.
- Generating single-cycle timing pulses.
- Writing testbenches for multiple configurations.
- Measuring and verifying timing intervals using simulation waveforms.

### 9. Conclusion

Successfully implemented and simulated a parameterized UART Baud Rate Generator supporting 9600 and 115200 baud rates using a 50 MHz clock.

This exercise strengthened my understanding of counters, clock dividers, Verilog parameters and RTL simulation-based verification.

---

**Internship:** Altrion Technologies – VLSI Design Internship  
**Week:** 2 – Baud Generator  
**Status:** Completed
