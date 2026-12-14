# Robotic Dog Simulation

## Project Details

This project explores the design and simulation of a dog-inspired robot using MATLAB, Simulink, and Simscape Multibody. We began with a single articulated leg to study how joint motion affects foot position. We then reused the leg as a subsystem and mounted four copies on a rigid body to build a quadruped model.

Each leg consists of rigid links connected by joints, with a spherical foot. The current simulation uses prescribed joint trajectories and models contact between the feet and a shared ground surface. The body is fixed to the world frame during the demonstration.

## Project Objectives

- Build a reusable robotic leg model in Simscape Multibody.
- Study how joint motion changes the position of the foot.
- Assemble four leg subsystems into a quadruped model.
- Simulate foot–ground contact and observe when a foot touches and leaves the ground.

## Run the Simulation

Download [Robotic_Dog_4Leg.slx](./Int%20Robotics%20Theory/Robotic_Dog_4Leg.slx) and open it in MATLAB with Simulink, Simscape, and Simscape Multibody installed. Click **Run** to view the leg motion in 3D. Open the contact Scope to see when the monitored foot touches the ground.

## Current Progress

The quadruped model runs in Simscape Multibody with four articulated legs and a fixed body. The legs are driven by prescribed joint trajectories. A phase offset between the two diagonal pairs produces staggered leg motion, visible in the 3D simulation.
The contact Scope for the original leg shows foot–ground contact from approximately 4.8 to 6.8 seconds in the recorded run. The next step is to compare the contact signals from `PATA` and `PATA1` to check whether their ground-contact intervals alternate.

**Simulation model:** [Robotic_Dog_4Leg.slx](./Int%20Robotics%20Theory/Robotic_Dog_4Leg.slx)

## Single-Leg Prototype
<img width="1258" height="898" alt="image" src="https://github.com/user-attachments/assets/b81deee4-c5f4-4ae0-a8fc-f30169b5878e" />
<img width="1377" height="896" alt="image" src="https://github.com/user-attachments/assets/c2e5ae07-ead4-452a-a95e-cc38034565a4" />
<img width="1648" height="772" alt="image" src="https://github.com/user-attachments/assets/5b435035-40aa-496c-b6bf-d7f4156f5d6d" />

## Four-Leg Prototype
<img width="1633" height="842" alt="image" src="https://github.com/user-attachments/assets/a91a59d1-dca1-45bb-acba-799e1312888d" />
<img width="1206" height="882" alt="image" src="https://github.com/user-attachments/assets/06fb61b6-8b39-41d2-9cfd-f7daf7864c3a" />
<img width="1347" height="882" alt="image" src="https://github.com/user-attachments/assets/a9139229-7077-4635-9fa2-59cc38e90c76" />

