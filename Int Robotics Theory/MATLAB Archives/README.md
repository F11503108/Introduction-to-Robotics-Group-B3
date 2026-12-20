# Robotic Dog — Four-Leg Simulation

## Project Details and Objective

This project presents the modeling and simulation of a quadruped robot using MATLAB, Simulink, and Simscape Multibody.

The objective is to study robotic leg kinematics, coordinated joint motion, trajectory generation, and foot–ground interaction through a multibody simulation.

The project was developed progressively, starting with a single robotic leg and extending the design into a complete four-legged robotic system.

## Simulation Models

| File | Description |
|------|-------------|
| [Robotic_Dog_Leg.slx](Robotic_Dog_Leg.slx) | Initial single-leg model for mechanical design and joint motion testing. |
| [Robotic_Dog_4Leg.slx](Robotic_Dog_4Leg.slx) | Final quadruped model with coordinated leg motion and ground contact simulation. |

## Mechanical Configuration

- Four articulated robotic legs.
- Three revolute joints per leg.
- Twelve joint degrees of freedom.
- Upper leg length of 0.20 m.
- Lower leg length of 0.20 m.
- Spherical foot radius of 0.025 m.
- Fixed rectangular main body.
- Rigid transformations for coordinate frame positioning.

## Motion and Gait Coordination

The robot uses prescribed sinusoidal joint trajectories to generate repetitive leg movements.

A MATLAB Function block named `tiempoDelPaso` generates two synchronized timing signals that coordinate the alternating movement of the four legs.

The body remains fixed relative to the World Frame, allowing the analysis of joint motion and foot–ground interaction without introducing body translation or balance control.

## Ground Contact and Sensors

Spatial Contact Force blocks model the interaction between the spherical feet and the ground surface.

The simulation includes:

- Foot–ground contact detection.
- Penetration depth monitoring.
- Tangential velocity measurement.
- Foot position monitoring using a Transform Sensor.
- Scope visualization of simulation signals.

## Software Requirements

- MATLAB
- Simulink
- Simscape
- Simscape Multibody

## How to Run

1. Download [Robotic_Dog_4Leg.slx](Robotic_Dog_4Leg.slx).
2. Open the model in MATLAB.
3. Verify that all required toolboxes are installed.
4. Click Run in Simulink.
5. Observe the coordinated leg movement in the 3D visualization.
6. Open the Scope blocks to analyze foot–ground interaction and sensor signals.

## Engineering Documentation

The mathematical development and simulation results are available in the following documents.

- [Mathematical Modeling and Engineering Calculations](../CALCULATIONS.md)
- [Simulation Results and Analysis](../SIMULATION_RESULTS.md)

## Project Limitations

The current model focuses on prescribed joint motion and ground contact analysis. Autonomous locomotion, dynamic balance, and closed-loop stability control are outside the scope of this implementation.
