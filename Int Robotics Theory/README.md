# 🐕 Robotic Dog Simulation

A dog-inspired quadruped robot designed and simulated in **MATLAB, Simulink, and Simscape Multibody**.

![Four-leg model](https://github.com/user-attachments/assets/a91a59d1-dca1-45bb-acba-799e1312888d)

## Table of Contents
- [Overview](#overview)
- [Objectives](#objectives)
- [Requirements](#requirements)
- [Run the Simulation](#run-the-simulation)
- [Current Progress](#current-progress)
- [Next Steps](#next-steps)
- [Gallery](#gallery)

## Overview

We began with a single articulated leg to study how joint motion affects foot position. We then reused that leg as a subsystem and mounted four copies on a rigid body to build a quadruped model.

| Feature | Description |
|---------|-------------|
| Leg structure | Rigid links connected by joints, with a spherical foot |
| Motion | Prescribed joint trajectories |
| Contact | Foot–ground contact on a shared ground surface |
| Body | Fixed to the world frame during the demonstration |

## Objectives

- [x] Build a reusable robotic leg model in Simscape Multibody
- [x] Study how joint motion changes the position of the foot
- [x] Assemble four leg subsystems into a quadruped model
- [x] Simulate foot–ground contact and observe when a foot touches and leaves the ground

## Requirements

- MATLAB
- Simulink
- Simscape
- Simscape Multibody

## Run the Simulation

1. Download [`Robotic_Dog_4Leg.slx`](./Int%20Robotics%20Theory/Robotic_Dog_4Leg.slx).
2. Open it in MATLAB.
3. Click **Run** to view the leg motion in 3D.
4. Open the **contact Scope** to see when the monitored foot touches the ground.

## Current Progress

- The quadruped runs in Simscape Multibody with four articulated legs and a fixed body.
- The legs follow prescribed joint trajectories.
- A phase offset between the two diagonal pairs produces staggered leg motion, visible in the 3D simulation.
- The contact Scope for the original leg shows foot–ground contact from approximately **4.8 s to 6.8 s** in the recorded run.

**Simulation model:** [`Robotic_Dog_4Leg.slx`](./Int%20Robotics%20Theory/Robotic_Dog_4Leg.slx)

## Next Steps

- [ ] Compare the contact signals from `PATA` and `PATA1` to check whether their ground-contact intervals alternate.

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
  <img src="https://github.com/user-attachments/assets/a91a59d1-dca1-45bb-acba-799e1312888d" width="45%" alt="Four-leg model, view 1">
  <img src="https://github.com/user-attachments/assets/06fb61b6-8b39-41d2-9cfd-f7daf7864c3a" width="45%" alt="Four-leg model, view 2">
</p>
<p align="center">
  <img src="https://github.com/user-attachments/assets/a9139229-7077-4635-9fa2-59cc38e90c76" width="70%" alt="Four-leg model, view 3">
</p>
<p align="center">
  <img src="./Videos/four_leg_simulation.gif" width="80%" alt="Four-leg simulation with staggered diagonal leg motion">
</p>
