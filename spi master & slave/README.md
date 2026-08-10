# SPI Master and Slave using Verilog

## 📌 Overview

This project implements an **SPI (Serial Peripheral Interface) Master and Slave** using Verilog HDL.

SPI is a synchronous serial communication protocol commonly used to communicate between microcontrollers, sensors, memories, displays, and other digital devices.

The SPI Master generates the clock and controls the Chip Select signal, while the Slave responds to the Master and exchanges data using MOSI and MISO.

---

## Features

- SPI Master implementation
- SPI Slave implementation
- 8-bit data transfer
- MOSI and MISO communication
- SPI clock generation
- Chip Select control
- Shift-register based data transfer
- Complete testbench
- Simulation-ready design
- Waveform verification

---

## SPI Signals

| Signal | Description |
|---|---|
| `SCLK` | Serial Clock |
| `MOSI` | Master Out Slave In |
| `MISO` | Master In Slave Out |
| `CS` | Chip Select |
| `CLK` | System Clock |

---

## SPI Communication

```text
             SPI MASTER
          +-------------+
          |             |
          |             |
          +-------------+
             |  |  |  |
             |  |  |  |
       MOSI--+  |  |  +--MISO
             |  |  |
            SCLK CS
             |  |
             v  v
          +-------------+
          | SPI SLAVE   |
          |             |
          +-------------+
```

---

## Data Transfer

The Master sends data through **MOSI** and the Slave sends data through **MISO**.

For an 8-bit transfer:

```text
Master Data → 10101010
Slave Data  → 11001100
```

Both devices exchange data simultaneously using the SPI clock.

---

## Project Files

```text
SPI-Master-Slave-Verilog/
├── README.md
├── spi_master.v
├── spi_slave.v
├── spi_tb.v
├── simulation_result.png
├── waveform.png
└── LICENSE
```

---

## Applications

- Microcontroller communication
- Sensors
- EEPROM
- Flash memory
- ADC/DAC interfaces
- LCD/OLED displays
- FPGA communication
- Embedded systems

---

## Tools Used

- Verilog HDL
- ModelSim
- Vivado
- Icarus Verilog
- GTKWave

---

## Author

**Sravani C**

Electronics and Communication Engineering (ECE)