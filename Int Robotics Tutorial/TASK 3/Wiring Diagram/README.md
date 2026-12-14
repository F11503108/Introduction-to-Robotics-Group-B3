# Task 3 – Pneumatic Gripper Wiring Diagram

## Overview

This section presents the electrical and pneumatic wiring diagram developed for Task 3 using the EPSON industrial robot and a pneumatic gripper.

Unlike Tasks 1 and 2, which use a vacuum nozzle system, Task 3 uses a pneumatic gripper to mechanically grasp, transfer, and release objects.

## System Components

- EPSON Industrial Robot
- RC180 Robot Controller
- Pneumatic Gripper
- Solenoid Valve #4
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
| Output Common 8–15 | 33 | 0 VDC |
| Output 11 | 43 | Solenoid Valve #4 |

The pneumatic gripper used in this task does not include position sensors. Therefore, no additional digital inputs are required for gripper position feedback.

## Wiring Color Convention

| Color | Description |
|---|---|
| 🔴 Red | +24 VDC Power Supply |
| 🔵 Blue | 0 VDC / Common |
| ⚫ Black | Electrical Signals, Communication and Pneumatic Connections |

## Working Principle

The RC180 controller controls Solenoid Valve #4 through Output 11. The solenoid valve regulates the compressed air supplied to the pneumatic gripper, enabling its opening and closing movements.

The gripper allows the robot to mechanically grasp, transport, and release objects according to the programmed sequence of Task 3.

Since the gripper does not include position sensors, its operation is controlled through the programmed sequence without direct gripper position feedback.

## Comparison with Previous Tasks

| Feature | Tasks 1 and 2 | Task 3 |
|---|---|---|
| End Effector | Vacuum Nozzle | Pneumatic Gripper |
| Gripping Method | Vacuum Suction | Mechanical Gripping |
| Solenoid Valve | #1 | #4 |
| Digital Output | Output 8 | Output 11 |
| Output Pin | 29 | 43 |
| Sensor Feedback | Pressure Gauge | No Gripper Sensors |
| Vacuum Generator | Required | Not Required |

## Documentation

The electrical and pneumatic wiring diagram is available in PDF format in this directory.

**Design reference:** EPSON Robotics Laboratory – Robot 4.

**Note:** This diagram was developed for academic documentation based on the laboratory reference. Pneumatic connections are represented in simplified form, and physical wiring requires further verification.

---

**Course:** Introduction to Robotics Tutorial  
**Group:** B3  
**University:** National Taiwan University of Science and Technology (NTUST)
