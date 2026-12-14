# Task 1 – Wiring Diagram

## Overview

This section presents the electrical and pneumatic wiring
diagram developed for Task 1 using the EPSON industrial
robot and the vacuum nozzle system.

The diagram illustrates the connections between the RC180
controller, pneumatic components, sensors, power supply,
and communication devices.

## System Components

- EPSON Industrial Robot
- RC180 Robot Controller
- Vacuum Nozzle
- Vacuum Generator
- Solenoid Valve #1
- Pressure Gauge
- Pneumatic Air Source
- 24 VDC Power Supply
- I/O Terminal (50 Pins)
- Human-Machine Interface (HMI)
- Ethernet Hub
- Emergency Stop
- PC with EPSON RC+ 5.0

## I/O Pin Assignment

| Signal | Pin | Function |
|---|---|---|
| Input Common 16–23 | 34 | +24 VDC |
| Input 16 | 35 | Pressure Gauge Signal 1 |
| Input 17 | 36 | Pressure Gauge Signal 2 |
| Output Common 8–15 | 33 | 0 VDC |
| Output 8 | 29 | Solenoid Valve #1 |

## Wiring Color Convention

| Color | Description |
|---|---|
| 🔴 Red | +24 VDC Power Supply |
| 🔵 Blue | 0 VDC / Common |
| ⚫ Black | Electrical Signals, Communication and Pneumatic Connections |

## Working Principle

The RC180 controller activates Solenoid Valve #1 through
Output 8. The pneumatic system generates a vacuum that
allows the robot to pick up and transfer objects using
the vacuum nozzle.

The pressure gauge provides feedback to the controller
through Inputs 16 and 17, allowing the vacuum condition
to be monitored.

## Documentation

The wiring diagram is available in PDF format in this
directory.

**Design reference:** EPSON Robotics Laboratory – Robot 4.

**Note:** This diagram was developed for academic
documentation based on the laboratory reference.
Physical wiring requires further verification.

---

**Course:** Introduction to Robotics Tutorial  
**Group:** B3  
**University:** National Taiwan University of Science
and Technology (NTUST)
