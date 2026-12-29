# UART Transmitter Using Verilog HDL

## Altrion Technologies – VLSI Internship | Week 3

### Project Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) transmitter using Verilog HDL. The transmitter uses a Finite State Machine (FSM) and a shift register to transmit 8-bit data serially, one bit at a time.

The design integrates a baud-rate generator with the UART transmitter and is verified through simulation using QuestaSim.

The main objective is to transmit multiple characters continuously and verify the received serial data using a Verilog testbench.

### Objectives

- Design a UART transmitter using Verilog HDL.
- Implement an FSM with IDLE, START, DATA and STOP states.
- Use a shift register for serial data transmission.
- Generate baud-rate timing using a parameterized baud generator.
- Implement transmitter control signals (`tx_start` and `tx_busy`).
- Verify serial transmission using a Verilog testbench.
- Transmit the string **HELLO** and reconstruct the received characters.

### Design Specifications

| Parameter | Specification |
|---|---|
| Design | UART Transmitter |
| HDL | Verilog HDL |
| Clock Frequency | 50 MHz |
| Baud Rate | Approximately 9600 bps |
| Baud Divisor | 5208 |
| Data Width | 8 bits |
| Data Order | LSB First |
| Start Bit | Logic 0 |
| Stop Bit | Logic 1 |
| Frame Format | 8-N-1 |
| Simulation Tool | QuestaSim 10.7c |

### UART Frame Format

The transmitter uses the standard 8-N-1 UART frame format:

`START (0) + 8 DATA BITS + STOP (1)`

- **Idle:** TX line remains HIGH.
- **Start:** TX line goes LOW.
- **Data:** Eight bits are transmitted, starting with the least significant bit.
- **Stop:** TX line returns HIGH.

### FSM Architecture

The transmitter consists of four states:

| State | Function |
|---|---|
| IDLE | Waits for a transmission request. |
| START | Generates the start bit. |
| DATA | Shifts and transmits eight data bits. |
| STOP | Generates the stop bit and returns to IDLE. |

State transition sequence:

`IDLE → START → DATA → STOP → IDLE`

### Project Files

```text
week3/
│
├── baud_gen.v
│   └── Baud-rate generator
│
├── uart_tx.v
│   └── UART transmitter FSM
│
├── uart_system.v
│   └── Top-level module integrating the transmitter
│       and baud-rate generator
│
├── tb_uart_tx.v
│   └── Testbench for UART transmission and reception
│
├── results/
│   ├── simulation_questasim.png
│   ├── waveforms_uart_tx(1).png
│   └── waveforms_uart_tx(2).png
│
└── README.md
```

### Simulation and Verification

The complete design was simulated using **QuestaSim 10.7c**.

The testbench performs the following operations:

1. Generates the system clock.
2. Applies and releases reset.
3. Sends five characters: H, E, L, L and O.
4. Monitors the serial TX output.
5. Samples the start bit, eight data bits and stop bit.
6. Reconstructs the received characters.
7. Checks the validity of start and stop bits.

### Simulation Result

**Transmitted data:**

```text
HELLO
```

**Received data:**

```text
HELLO
```

**QuestaSim Transcript:**

```text
UART TRANSMITTER TEST STARTED

All five bytes submitted.

Received string: HELLO

PASS: UART transmission successful.
UART RECEPTION COMPLETED
```

**Verification Status:** PASS

### Tools and Technologies

- Verilog HDL
- QuestaSim 10.7c
- Finite State Machine (FSM)
- UART Serial Communication
- Baud-Rate Generation
- Digital Logic Design
- Verilog Testbench and Simulation

### Learning Outcomes

Through this project, I gained practical experience in:

- Designing FSM-based digital systems.
- Implementing serial communication protocols.
- Understanding shift-register-based data transmission.
- Integrating multiple Verilog modules.
- Writing testbenches for functional verification.
- Analysing simulation waveforms using QuestaSim.

### Internship Information

**Organisation:** Altrion Technologies  
**Program:** VLSI Design Internship  
**Task:** Week 3 – UART Transmitter FSM  
**Domain:** VLSI Design and Digital Electronics  
**Implementation Language:** Verilog HDL

---

*This project was developed as part of my hands-on learning in RTL design and digital hardware verification.*
