# 🐕 Robotic Dog Simulation

A dog-inspired quadruped robot designed and simulated in **MATLAB, Simulink, and Simscape Multibody**.

<img width="1812" height="886" alt="image" src="https://github.com/user-attachments/assets/3b465e0b-bce8-4575-9ee8-308f6ed5eaf9" />
<img width="1555" height="555" alt="image" src="https://github.com/user-attachments/assets/7e6dafe6-4a48-40f8-bbf6-fbe55151bbad" />



## Table of Contents

- [Overview](#overview)
- [Project Objectives](#project-objectives)
- [Mechanical Design](#mechanical-design)
- [Mathematical Modeling](#mathematical-modeling)
- [Gait Coordination](#gait-coordination)
- [Ground Contact and Sensors](#ground-contact-and-sensors)
- [Simulation Results](#simulation-results)
- [Project Files](#project-files)
- [Software Requirements](#software-requirements)
- [Run the Simulation](#run-the-simulation)
- [Conclusions](#conclusions)
- [Future Improvements](#future-improvements)
- [Gallery](#gallery)

---

## Overview

This project presents the design, mathematical modeling, and simulation
of a quadruped robotic dog using MATLAB, Simulink, and Simscape Multibody.

The development began with a single articulated robotic leg to study
the relationship between joint angles, link geometry, and foot position.

The single-leg mechanism was subsequently replicated into four
independent subsystems and mounted on a common rigid body.

The final model incorporates coordinated joint trajectories,
alternating leg motion, spherical foot–ground interaction, and
sensor-based monitoring of the simulation.

The main body remains fixed to the World Frame, allowing the study
of leg kinematics and ground contact independently of body balance
and translation.

---

## Project Objectives

- [x] Design a reusable articulated robotic leg.
- [x] Define coordinate frames and rigid transformations.
- [x] Assemble four leg subsystems into a quadruped model.
- [x] Develop forward and inverse kinematic equations.
- [x] Analyze the Jacobian matrix.
- [x] Calculate mechanical properties and moments of inertia.
- [x] Generate sinusoidal joint trajectories.
- [x] Implement alternating diagonal leg coordination.
- [x] Simulate foot–ground contact.
- [x] Monitor foot position and contact signals.
- [x] Compare analytical calculations with simulation results.

---

## Mechanical Design

The mechanical structure consists of a rectangular rigid body,
four articulated legs, and four spherical feet.

Each leg contains three revolute joints and two rectangular links
connected through rigid transformations.

| Parameter | Value |
|-----------|-------|
| Number of legs | 4 |
| Revolute joints per leg | 3 |
| Total joint DOF | 12 |
| Upper leg length | 0.20 m |
| Lower leg length | 0.20 m |
| Link cross-section | 0.03 × 0.03 m |
| Spherical foot radius | 0.025 m |
| Body dimensions | 0.36 × 0.26 × 0.06 m |
| Leg material density | 1000 kg/m³ |
| Single leg mass | 0.42545 kg |
| Maximum geometric reach to foot center | 0.40 m |

### Final Mechanical Model

![Quadruped Robot](assets/simulation/model_isometric.webp)

---

## Mathematical Modeling

The theoretical development applies robotics principles to
describe the mechanical structure and motion of the quadruped.

The mathematical analysis includes:

- Coordinate frames and homogeneous transformations.
- Forward kinematics.
- Inverse kinematics.
- Jacobian matrix and singularity analysis.
- Mass and moment of inertia calculations.
- Center of mass analysis.
- Joint trajectory generation.
- Dynamic modeling.
- Ground contact and friction.
- Analytical and simulation comparison.

### Engineering Calculations

[View Mathematical Modeling and Engineering Calculations](CALCULATIONS.md)

---

## Gait Coordination

The joint motion is generated using prescribed sinusoidal
trajectories.

The MATLAB Function block `tiempoDelPaso` coordinates the four
legs through two timing signals with a phase difference of π radians.

| Group | Leg Subsystems | Relative Phase |
|-------|----------------|----------------|
| A | PATA and PATA3 | 0° |
| B | PATA1 and PATA2 | 180° |

The diagonal leg pairs move alternately, producing a
trot-like motion pattern.

The theoretical motion period is approximately 6.283 seconds,
with a half-cycle separation of approximately 3.142 seconds
between both groups.

---

## Ground Contact and Sensors

Each spherical foot interacts with a common ground surface
through a Spatial Contact Force block.

The contact model incorporates normal stiffness, damping,
and friction.

| Contact Parameter | Value |
|-------------------|-------|
| Normal stiffness | 1,000,000 N/m |
| Normal damping | 1,000 N·s/m |
| Static friction coefficient | 0.5 |
| Dynamic friction coefficient | 0.3 |
| Critical friction velocity | 0.001 m/s |

The following variables are monitored during the simulation:

- Foot–ground contact indication.
- Penetration depth.
- Tangential contact velocity.
- Vertical foot-center position of PATA.

---

## Simulation Results

The quadruped model was simulated over a time interval of
10 seconds.

The Scope signals show alternating contact intervals between
the two diagonal leg groups.

### Contact Timing

| Leg | Group | Approximate Contact Intervals |
|-----|-------|-------------------------------|
| PATA | A | Initial contact and 6.2–6.7 s |
| PATA1 | B | 3.05–3.55 s and 9.3–9.8 s |
| PATA2 | B | 3.05–3.55 s and 9.3–9.8 s |
| PATA3 | A | Initial contact and 6.2–6.7 s |

### Analytical and Simulation Comparison

| Parameter | Theoretical | Simulation (approx.) |
|-----------|-------------|----------------------|
| Motion period | 6.283 s | 6.3 s |
| Phase separation | 3.142 s | 3.1 s |
| Vertical foot excursion | 38.94 mm | 37.5 mm |
| Geometric overlap / recurring penetration | 1.476 mm | 0.88 mm |
| Contact duration | 0.639 s | 0.5 s |

The observed results show close agreement in motion period,
phase separation, and vertical foot displacement.

Differences between the ideal geometric overlap and simulated
penetration are discussed in the detailed simulation report.

The simulation values are approximate readings from the
recorded Scope graphs.

### Detailed Results

[View Simulation Results and Analysis](SIMULATION_RESULTS.md)

---

## Project Files

| File | Description |
|------|-------------|
| [MATLAB Archives](MATLAB%20Archives/) | Simulation models and execution instructions |
| [Single-Leg Model](MATLAB%20Archives/Robotic_Dog_Leg.slx) | Initial robotic leg prototype |
| [Four-Leg Model](MATLAB%20Archives/Robotic_Dog_4Leg.slx) | Final quadruped simulation |
| [Engineering Calculations](CALCULATIONS.md) | Mathematical development and theoretical analysis |
| [Simulation Results](SIMULATION_RESULTS.md) | Sensor outputs, graphs, and results |
| [Videos](Videos/) | Simulation demonstrations |
| [Simulation Figures](assets/simulation/) | Mechanical model and Scope screenshots |

---

## Software Requirements

- MATLAB
- Simulink
- Simscape
- Simscape Multibody

---

## Run the Simulation

1. Download [Robotic_Dog_4Leg.slx](MATLAB%20Archives/Robotic_Dog_4Leg.slx).
2. Open the model in MATLAB.
3. Verify that the required software packages are installed.
4. Click **Run** in Simulink.
5. Observe the coordinated leg motion in Multibody Explorer.
6. Open the Scope blocks to analyze the contact signals.
7. Compare the results with the analytical calculations.

---

## Conclusions

The project demonstrates the development of a quadruped robotic
system through mechanical modeling, mathematical analysis,
and multibody simulation.

The results show that prescribed sinusoidal joint trajectories,
combined with a phase difference between diagonal leg pairs,
produce coordinated alternating motion.

The contact signals confirm that the two diagonal groups
interact with the ground at different times.

The analytical calculations provide a theoretical basis for
understanding the simulated motion and evaluating the
relationship between joint angles and foot position.

Since the body remains fixed, the simulation demonstrates
coordinated leg motion and ground contact without establishing
autonomous locomotion or dynamic stability.

---

## Future Improvements

- Implement a floating-base body model.
- Introduce closed-loop joint control.
- Develop inverse-kinematics-based foot trajectory planning.
- Improve ground contact duration and support coordination.
- Investigate dynamic stability and center of mass control.
- Implement autonomous forward locomotion.
- Evaluate performance on uneven terrain.

---

## Gallery

### Single-Leg Prototype

<p align="center">
  <img src="https://github.com/user-attachments/assets/b81deee4-c5f4-4ae0-a8fc-f30169b5878e" width="45%" alt="Single-leg prototype, view 1">
  <img src="https://github.com/user-attachments/assets/c2e5ae07-ead4-452a-a95e-cc38034565a4" width="45%" alt="Single-leg prototype, view 2">
</p>
<p align="center">
  <img src="https://github.com/user-attachments/assets/5b435035-40aa-496c-b6bf-d7f4156f5d6d" width="70%" alt="Single-leg contact Scope">
</p>

### Four-Leg Prototype
<p align="center">
  <img width="1812" height="886" alt="image" src="https://github.com/user-attachments/assets/3b465e0b-bce8-4575-9ee8-308f6ed5eaf9" />
<img width="1555" height="555" alt="image" src="https://github.com/user-attachments/assets/7e6dafe6-4a48-40f8-bbf6-fbe55151bbad" />
</p>
<p align="center">
  <img src="assets/simulation/model_left.webp" width="48%" alt="Left View">
  <img src="assets/simulation/model_back.webp" width="48%" alt="Back View">
</p>

### Simulation Demonstration
<p align="center">
  <img src="https://github.com/user-attachments/assets/a9139229-7077-4635-9fa2-59cc38e90c76" width="70%" alt="Four-leg model, view 3">
</p>
<p align="center">
  <img src="./Videos/four_leg_simulation.gif" width="80%" alt="Four-leg simulation with staggered diagonal leg motion">
</p>
