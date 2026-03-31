# AHB to APB Bridge Verification

## 1. Project Overview

The goal of this project is to verify a synthesizable **AHB-to-APB bridge**
that converts AHB-side system bus transactions into APB-side peripheral
transactions. At a functional level, the bridge is expected to:

- latch the address and keep it valid across the APB transfer
- decode the address and assert the appropriate `PSELx`
- drive `PWDATA` during APB writes
- return `PRDATA` back to the AHB side during reads
- generate the APB timing strobe `PENABLE`
- correctly handle single read and single write transactions in the current
  verification scope
  
### AHB Slave Interface

On the AHB side, the bridge behaves like an AHB slave. It responds when
selected, accepts address and control information from the AHB master, and
translates that request into the corresponding APB transaction.

### APB Controller

On the APB side, the bridge behaves like a controller/master that generates the
required APB control signals and peripheral select lines. This typically
includes decode logic and a state machine that sequences the APB setup and
enable phases.

## 2. AMBA Background

The **Advanced Microcontroller Bus Architecture (AMBA)** specification defines
an on-chip communication standard for designing high-performance embedded
systems. Three well-known buses defined in AMBA are:

- **Advanced High-performance Bus (AHB)**
- **Advanced System Bus (ASB)**
- **Advanced Peripheral Bus (APB)**

### Advanced High-performance Bus (AHB)

AHB is intended for high-performance, high-frequency system modules. It acts as
the main system backbone bus and is used to connect processors, memories, and
other high-bandwidth blocks. In an AHB-to-APB bridge design, the AHB side
typically carries the system-level request information such as address,
direction, transfer type, and write data.

### Advanced System Bus (ASB)

ASB is another AMBA system bus intended for high-performance modules, but it is
generally used when the advanced features of AHB are not required. It is part
of the broader AMBA family, although it is not the focus of this repository.

### Advanced Peripheral Bus (APB)

APB is intended for low-power, lower-complexity peripherals. It is optimized
for simple accesses with reduced control complexity and is commonly used for
register-mapped peripherals. In this project, the bridge converts incoming AHB
transactions into APB-side single transfers.

## 3. Verification Architecture

Below is the architecture diagram for this project:

![alt text](architectural_diagram.png)

### Key Components

- **AHB Master Agent**: drives AHB-side stimulus into the DUT
- **APB Slave Agent**: provides APB-side response behavior from the testbench
- **Driver**: converts sequence items into pin-level activity
- **Sequencer**: supplies transactions to the driver
- **Monitor**: passively samples interface activity and converts it to
  transactions
- **Scoreboard**: compares AHB-side and APB-side transactions
- **Coverage Collector**: not implemented yet in the current environment

## 4. AHB and APB Signals

The signal lists below summarize the main bus signals relevant to this
repository.

### AHB Signals

![alt text](ahb_signals.png)

### APB Signals

![alt text](apb_signals.png)

## 5. Test Suite

At present, the repository contains a single baseline test:

| Test Name | Description |
| --------- | ----------- |
| `sanity_test` | Runs the AHB sequence and APB response sequence in parallel for single read/write. |

### Future Work

Add testing and support for burst transactions.

## 6. How to Run

- Open ModelSim/Questasim
- cd sim
- do run.do

In order to run different tests, change the test name in run.do file.

