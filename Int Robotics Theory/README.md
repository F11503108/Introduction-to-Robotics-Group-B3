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

## Single-Leg Prototype
<img width="1258" height="898" alt="image" src="https://github.com/user-attachments/assets/b81deee4-c5f4-4ae0-a8fc-f30169b5878e" />
<img width="1377" height="896" alt="image" src="https://github.com/user-attachments/assets/c2e5ae07-ead4-452a-a95e-cc38034565a4" />
<img width="1648" height="772" alt="image" src="https://github.com/user-attachments/assets/5b435035-40aa-496c-b6bf-d7f4156f5d6d" />
