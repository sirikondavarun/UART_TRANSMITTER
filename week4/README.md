# Week 4 – UART Receiver and Loopback Verification

## Project Overview

This project implements a UART (Universal Asynchronous Receiver/Transmitter) receiver using Verilog HDL and verifies the complete serial communication process through a TX-to-RX loopback simulation.

The receiver uses **mid-bit sampling** to validate the start bit and correctly capture incoming serial data. The UART transmitter and receiver are connected internally, allowing transmitted data to be received and verified without external hardware.

## Objectives

- Design a UART receiver using Verilog HDL.
- Implement mid-bit sampling for start-bit validation.
- Receive 8-bit serial data in LSB-first order.
- Validate the UART stop bit.
- Integrate the transmitter and receiver.
- Perform loopback verification using a Verilog testbench.

## System Architecture

The design consists of four main modules:

1. **Baud Generator (`baud_gen.v`)** – Generates the baud-rate timing tick.
2. **UART Transmitter (`uart_tx.v`)** – Transmits 8-bit data serially.
3. **UART Receiver (`uart_rx.v`)** – Receives serial data using an FSM and mid-bit sampling.
4. **UART System (`uart_system.v`)** – Integrates the transmitter and receiver with the TX output connected to the RX input.

### Loopback Connection

The transmitter output (`tx`) is directly connected to the receiver input (`rx`).

`TX → RX`

## UART Configuration

| Parameter | Value |
|---|---:|
| System clock frequency | 50 MHz |
| Clock period | 20 ns |
| Baud rate | 9600 bps |
| Baud divisor | 5208 |
| Data bits | 8 |
| Start bits | 1 |
| Stop bits | 1 |
| Data transmission | LSB first |

## Receiver FSM Operation

The UART receiver uses four states:

| State | Operation |
|---|---|
| IDLE | Waits for the falling edge/start-bit low level. |
| START | Waits half a bit period and validates that the start bit is LOW. |
| DATA | Samples eight data bits at one-bit intervals. |
| STOP | Checks that the stop bit is HIGH and asserts `rx_done`. |

### Mid-Bit Sampling

When the receiver detects a LOW level in the IDLE state, it enters the START state.

It waits for half the bit period:

`HALF_BIT = DIVISOR / 2 = 2604 clock cycles`

At the middle of the start bit, the receiver checks whether the RX line is still LOW. If valid, it proceeds to receive the eight data bits.

This improves the reliability of data sampling by avoiding sampling near bit transitions.

## Simulation and Verification

**Simulation tool:** QuestaSim 10.7c

The testbench transmits five ASCII characters:

| Character | Hexadecimal |
|---|---|
| H | 48 |
| E | 45 |
| L | 4C |
| L | 4C |
| O | 4F |

The receiver captures the transmitted data and compares each received byte against the expected value.

### Simulation Result

**Received data: HELLO**

All five received bytes matched their expected values.

```text
Received byte 0 : 48
Received byte 1 : 45
Received byte 2 : 4c
Received byte 3 : 4c
Received byte 4 : 4f

PASS : All five bytes received correctly
UART LOOPBACK TEST COMPLETED
```

**Result: PASS**

## How to Run the Simulation

Compile the following Verilog files in QuestaSim:

1. `baud_gen.v`
2. `uart_tx.v`
3. `uart_rx.v`
4. `uart_system.v`
5. `tb_uart_loopback.v`

Set `tb_uart_loopback` as the simulation top module.

Run the simulation:

```tcl
vsim work.tb_uart_loopback
run 6 ms
```

Observe the transcript and waveform to verify the transmitted and received data.

## Tools Used

- Verilog HDL
- Siemens QuestaSim 10.7c
- Visual Studio Code
- Git and GitHub

## Conclusion

Successfully implemented and simulated a UART receiver with mid-bit start-bit validation and integrated it with the UART transmitter through a loopback connection.

The simulation successfully transmitted and received the string **HELLO**, with all five bytes matching the expected values.

This completes the UART receiver and loopback simulation task for Week 4.
