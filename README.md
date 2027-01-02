# UART Transmitter and Receiver Design Using Verilog HDL

A four-week UART design and verification project developed as part of the **Altrion Technologies VLSI Internship**.

## Project Overview

This project focuses on understanding, designing, implementing and verifying a UART (Universal Asynchronous Receiver/Transmitter) communication system using Verilog HDL.

The project was developed progressively over four weeks, starting with UART protocol fundamentals and baud-rate calculations, followed by baud-rate generator implementation, transmitter FSM design, and finally receiver implementation with mid-bit sampling and loopback verification.

The complete design was simulated using **Siemens QuestaSim 10.7c**.

## Project Objectives

- Understand UART serial communication and frame structure.
- Calculate baud-rate divider values for a 50 MHz system clock.
- Design a parameterized baud-rate generator.
- Implement a UART transmitter using a Finite State Machine (FSM).
- Implement a UART receiver with mid-bit start-bit validation.
- Integrate transmitter and receiver modules.
- Verify serial communication using loopback simulation and testbenches.

## Development Progress

### Week 1 – UART Fundamentals and Design Planning

**Focus:** Understanding the UART protocol and planning the transmitter architecture.

Topics covered:

- UART frame structure.
- Idle HIGH and start LOW conditions.
- Eight data bits transmitted LSB first.
- Stop bit HIGH.
- Baud-rate calculations for a 50 MHz clock.
- Baud mismatch and its effect on serial communication.
- Definition of transmitter input and output interfaces.

Proposed transmitter interface:

| Signal | Description |
|---|---|
| `clk` | System clock |
| `rst` | Reset |
| `tx_start` | Transmission request |
| `din[7:0]` | Parallel input data |
| `tx` | Serial output |
| `tx_busy` | Transmission status |

### Week 2 – Baud Rate Generator

**Focus:** Implementing a parameterized baud-rate generator.

Implemented a clock divider that generates a one-clock-cycle baud tick for UART timing.

Configuration:

| Parameter | Value |
|---|---:|
| Clock frequency | 50 MHz |
| Clock period | 20 ns |
| Baud rate | 9600 bps |
| Divider | 5208 |
| Higher baud-rate configuration | 115200 bps |
| Corresponding divider | Approximately 434 |

Verification included:

- Parameterized divider implementation.
- Counter operation and reset verification.
- One-cycle tick generation.
- QuestaSim simulation and waveform inspection.

### Week 3 – UART Transmitter FSM

**Focus:** Serial transmission using a Finite State Machine.

Implemented a UART transmitter with four states:

| State | Function |
|---|---|
| IDLE | Waits for transmission request |
| START | Generates the start bit |
| DATA | Transmits eight data bits, LSB first |
| STOP | Generates the stop bit |

Features:

- Parallel-to-serial data conversion.
- Shift-register-based transmission.
- Bit counter for eight data bits.
- `tx_busy` status indication.
- Baud-tick-controlled state transitions.

**Verification:** Transmitted and reconstructed the string `HELLO` using a simulation testbench.

### Week 4 – UART Receiver and Loopback Verification

**Focus:** Receiver implementation and complete TX-RX loopback testing.

Implemented a UART receiver with four FSM states:

| State | Function |
|---|---|
| IDLE | Detects the start-bit LOW level |
| START | Validates the start bit at its midpoint |
| DATA | Samples eight serial data bits |
| STOP | Validates the stop bit and asserts `rx_done` |

**Mid-bit sampling:**

For a divider of 5208:

- Half-bit delay: 2604 clock cycles.
- The receiver validates the start bit at its midpoint.
- Data bits are sampled at one-bit intervals.
- Received bits are reconstructed into an 8-bit parallel output.

**Loopback integration:**

The transmitter output is connected directly to the receiver input.

`UART TX → UART RX`

**Verification result:**

The testbench transmitted five characters and verified the received bytes.

| Character | Expected hexadecimal | Result |
|---|---|---|
| H | `48` | PASS |
| E | `45` | PASS |
| L | `4C` | PASS |
| L | `4C` | PASS |
| O | `4F` | PASS |

**Final received data: HELLO**

All five byte comparisons passed in QuestaSim simulation.

## System Architecture

The project uses the following module structure:

```text
                 UART SYSTEM
                      |
             +--------+--------+
             |                 |
        Baud Generator    UART Transmitter
             |                 |
          Baud Tick         Serial TX
                               |
                               |
                         Loopback Link
                               |
                               v
                         UART Receiver
                               |
                          Data Output
                               |
                           rx_done
```

## Repository Structure

```text
UART_TRANSMITTER/
│
├── week1/
│   └── README.md
│
├── week2/
│   ├── RTL and testbench files
│   ├── README.md
│   └── results/
│
├── week3/
│   ├── RTL and testbench files
│   ├── README.md
│   └── results/
│
└── week4/
    ├── baud_gen.v
    ├── uart_tx.v
    ├── uart_rx.v
    ├── uart_system.v
    ├── tb_uart_loopback.v
    ├── README.md
    └── results/
        ├── transcript_uart_loopback.png
        ├── waveforms_uart_loopback.png
        └── zoomed_waveform_uart_loopback.png
```

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | RTL design |
| Siemens QuestaSim 10.7c | Simulation and verification |
| Visual Studio Code | Code editing |
| Git | Version control |
| GitHub | Source code and project documentation |

## Simulation and Verification

The project was verified through Verilog testbenches and QuestaSim simulations.

Verification covered:

- Baud-rate tick generation.
- UART transmitter FSM operation.
- Serial data transmission.
- UART receiver start-bit validation.
- Eight-bit data reception.
- Stop-bit validation.
- TX-to-RX loopback communication.
- Byte-by-byte comparison of received data.

The Week 4 loopback simulation successfully received all five characters of `HELLO`.

## Final Outcome

Completed a four-week UART development project covering protocol fundamentals, baud-rate generation, transmitter FSM design, receiver FSM design and loopback verification.

The final simulation demonstrated successful serial transmission and reception of `HELLO`, with all five received bytes matching the expected values.

**Project Status: Four-week RTL design and simulation work completed.**

**Note:** This project was verified through simulation in QuestaSim. Physical FPGA hardware validation is not claimed.
