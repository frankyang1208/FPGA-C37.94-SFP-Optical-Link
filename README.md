# FPGA C37.94 SFP Optical Link

## Overview

This repository contains FPGA development for a C37.94-oriented serial optical communication interface using an SFP (Small Form-factor Pluggable) optical transceiver.

The design is implemented in Verilog and includes dedicated transmitter, receiver, and clock and data recovery (CDR) modules, PLL clock generation, reset logic, an FPGA top-level block diagram, and simulation testbenches.

The project focuses on FPGA-based optical serial communication, receiver synchronization, and frame processing, with development and timing analysis using Quartus.

## Design Specifications

The following values describe the previously specified C37.94-like FPGA link design targets. They are not independently verified against the current RTL revision or a formal C37.94 conformance test.

| Parameter | Design target |
| --- | --- |
| Optical interface | SFP transceiver |
| Nominal serial data rate | 2.048 Mbps |
| Serial data representation | NRZ in the described FPGA serial path |
| Receiver oversampling | 16× |
| Nominal oversampling clock | 32.768 MHz |
| FPGA reference clock | 50 MHz |
| Frame organization | A/B frames |
| Header field | 16 bits |
| Channel data field | 96 bits (12 × 8 bits) |
| Configurable channel count | N = 1 to 12 |
| Development language | Verilog |
| Development environment | Quartus |

The header and channel data fields listed here do not establish the total on-wire frame length or line encoding of a standards-compliant interface. Refer to the RTL and applicable protocol specifications for the exact realized format.

## System Architecture

```text
+-------------------------------------------------------------+
|                            FPGA                             |
|                                                             |
|   TX Path                           RX Path                 |
|                                                             |
|   Channel Data                      Received Channel Data   |
|        |                                      ^             |
|   C37.94 TX                          C37.94 RX              |
|   Frame Generation                   Frame Processing        |
|        |                                      ^             |
|   Serial TX                           Clock/Data Recovery    |
|        |                                      ^             |
|        |                             Serial RX              |
|        |                                      |             |
|        +------------+           +-------------+             |
|                     |           |                           |
|           PLL / Clock Generation / Reset                    |
+---------------------|-----------|---------------------------+
                      v           ^
                 +----------------------+
                 |    SFP Transceiver   |
                 +----------------------+
                           |
                     Optical Fiber
```

The architecture illustrates the logical transmission and reception paths. It does not assume an Ethernet MAC or Ethernet framing merely because the physical interface uses an SFP module.

## FPGA Transmitter

The transmitter module implements the FPGA-side serialization and frame generation functionality for the C37.94-oriented link.

Key design responsibilities include:

- Channel data organization.
- Frame and header generation.
- Serial data output toward the optical transceiver.
- Timing coordination using the generated serial clock.

Source: [c3794_tx.v](c3794_tx.v)

## FPGA Receiver and Clock/Data Recovery

The receive path consists of separate CDR and receiver modules. The CDR is designed to recover bit timing from the incoming serial stream using oversampling; the receiver handles frame recognition and channel data extraction.

The nominal design uses a 2.048 Mbps serial data rate and a 16× oversampling clock:

```text
2.048 MHz × 16 = 32.768 MHz

Incoming Serial Data
         |
         v
+-----------------------+
| Clock/Data Recovery   |
| 16x Oversampling      |
| Bit Timing / Lock     |
+-----------------------+
         |
         v
+-----------------------+
| C37.94 RX             |
| Frame Processing      |
| Channel Data Recovery |
+-----------------------+
         |
   Received Data
```

Sources: [c3794_cdr.v](c3794_cdr.v) and [c3794_rx.v](c3794_rx.v).

Receiver lock acquisition and loss-of-synchronization handling are important design verification areas. Exact thresholds and the implemented detection behavior should be checked against the selected RTL revision.

## Clock Generation and Timing

The PLL generates the clocks required by the serial transmitter and oversampling receiver. The nominal architecture is based on a 50 MHz reference clock.

| Clock | Nominal target |
| --- | --- |
| Reference clock | 50 MHz |
| Serial bit clock | 2.048 MHz |
| CDR sampling clock | 32.768 MHz |

Actual generated PLL frequencies and resulting frequency error depend on the selected FPGA PLL configuration. Timing closure and clock constraints should be verified for the exact FPGA target and Quartus project.

Relevant files:

- [pll.v](pll.v)
- [pll.qip](pll.qip)
- [reset.v](reset.v)
- [RLH_SFP.sdc](RLH_SFP.sdc)

## Principal Source Files

| File or directory | Purpose |
| --- | --- |
| [c3794_tx.v](c3794_tx.v) | FPGA transmitter module |
| [c3794_rx.v](c3794_rx.v) | FPGA receiver module |
| [c3794_cdr.v](c3794_cdr.v) | Clock and data recovery module |
| [fixed_data_out.v](fixed_data_out.v) | Fixed-data output module |
| [pll.v](pll.v) | PLL module |
| [reset.v](reset.v) | Reset module |
| [sfp_top.bdf](sfp_top.bdf) | Top-level FPGA block diagram |
| [i2c/](i2c/) | I²C-related project files |
| [testbench/](testbench/) | Simulation testbench files |
| [RLH_SFP.qpf](RLH_SFP.qpf) | Quartus project file |
| [RLH_SFP.qsf](RLH_SFP.qsf) | Quartus project settings |
| [RLH_SFP.sdc](RLH_SFP.sdc) | Timing constraints |
| [SFP_PINS_ASSIGNMEBT.tcl](SFP_PINS_ASSIGNMEBT.tcl) | SFP pin-assignment Tcl file |

Names and links are preserved from the repository's `main` branch. Module descriptions are based on their filenames and the supplied project design context.

## Development and Verification

The repository includes a Quartus project and simulation testbench directory. Recommended verification areas for the FPGA communication interface are:

- Serial transmitter timing and data serialization.
- Receiver bit synchronization and clock/data recovery.
- Frame recognition and channel data extraction.
- CDR lock acquisition and recovery after loss of synchronization.
- End-to-end transmitter/receiver simulation.
- Clock generation, reset sequencing, and FPGA timing constraints.
- Hardware integration and optical link interoperability.

These are verification objectives, not a claim that every test has been run or passed.

## Repository Maintenance

The repository also contains Quartus-generated artifacts, including compilation databases and reports. For source control, preserve the HDL, block diagrams, project settings, timing constraints, pin assignments, IP integration files, and testbenches. Generated build caches such as `db/` and `incremental_db/` can generally be excluded after confirming that the project can be rebuilt. Retain programming files when they are needed as release artifacts.

## Engineering Scope

- Verilog FPGA development for optical serial links.
- C37.94-oriented frame transmission and reception.
- FPGA-based bit synchronization and clock/data recovery.
- PLL-based clock generation and reset handling.
- SFP hardware interface integration.
- FPGA simulation, timing constraints, and timing analysis.
- End-to-end link integration and verification.

## Source Repository

[SFP_C37_94](https://github.com/frankyang1208/SFP_C37_94)

## Compliance Note

This README describes a C37.94-oriented FPGA development project, not a certified or independently verified IEEE C37.94-compliant product.
