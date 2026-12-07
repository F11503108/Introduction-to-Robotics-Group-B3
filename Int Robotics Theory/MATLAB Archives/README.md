# Robotic Dog — Four-Leg Simulation

## Project Details and Objective

This project models a quadruped robot in MATLAB, Simulink, and Simscape Multibody. The objective is to demonstrate how prescribed joint trajectories move the four legs and how the feet interact with the ground.

The model uses four instances of a leg subsystem mounted at different positions on a rigid body. Each foot is modeled as a sphere, and foot–ground interaction is modeled using Spatial Contact Force blocks. The body is fixed to the world frame during the demonstration, so the simulation focuses on leg motion and ground contact.

## How to Run

1. Download [Robotic_Dog_4Leg.slx](./Robotic_Dog_4Leg.slx).
2. Open it in MATLAB with Simulink, Simscape, and Simscape Multibody installed.
3. Click **Run** in Simulink.
4. Open the 3D visualization to observe the four legs. Use the contact Scope to see when the monitored foot touches the ground.
