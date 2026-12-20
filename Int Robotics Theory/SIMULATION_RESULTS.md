# Simulation Results and Model Description

**Model:** `Robotic_Dog_4Leg`  
**Platform:** MATLAB / Simulink / Simscape Multibody  
**Simulation interval:** 0–10 s

This document records the model configuration, sensor outputs, and observed simulation results. The mathematical derivations and ideal reference values are presented separately in [Mathematical Modeling and Engineering Calculations](CALCULATIONS.md). All graphical estimates in this document were read from the supplied Simulink Scope screenshots; they are approximate, not exported numerical time-series data.

## 1. Mechanical assembly

The robot consists of a fixed rectangular body, four replicated articulated leg assemblies, four spherical feet, and a stationary ground surface. The body and ground are referenced to the global coordinate system, with positive Z directed upward.

| Component | Description |
| --- | --- |
| Main body | Rectangular solid, 0.36 × 0.26 × 0.06 m |
| Each leg | Two rectangular segments; each 0.03 × 0.20 × 0.03 m |
| Revolute joints | Three per leg; 12 total, of which eight have time-varying angular inputs |
| Rigid transforms | Fixed frame rotations and translations within each leg and between the leg assemblies and global reference |
| Spherical foot | Radius of 0.025 m; one at the end of each lower segment |
| Ground | Rectangular solid, 1.00 × 1.00 × 0.02 m |
| Spatial Contact Force | Four independent sphere–ground contact interactions |
| Gravity | 9.80665 m/s² along global negative Z |
| Body motion | Fixed with respect to the world frame |

### Isometric view

![Isometric view of the four-legged robot and ground surface](assets/simulation/model_isometric.webp)

*Figure 1. Complete assembly in Multibody Explorer, including the rectangular body, four articulated legs, spherical feet, and ground platform.*

### Left view

![Left orthographic view of the robotic dog](assets/simulation/model_left.webp)

*Figure 2. Left view showing the transverse spacing between the legs and the vertical relationship between the feet and the ground.*

### Back view

![Back orthographic view of the robot](assets/simulation/model_back.webp)

*Figure 3. Back view showing the articulated upper and lower leg segments and the spherical foot geometry in projection. Some legs overlap in the orthographic views.*

The recorded model is a fixed-body motion and contact simulation; these images do not establish unsupported walking or forward displacement of a floating body.

## 2. Motion reference and leg synchronization

The model Clock provides the simulation time to the MATLAB Function. Its two outputs supply the same time reference to the leg subsystems. The sinusoidal blocks define the joint angular amplitudes, biases, frequencies, and phases.

| Signal | Joint reference | Amplitude (rad) | Bias (rad) | Frequency (rad/s) | Group A phase (rad) | Group B phase (rad) |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Sine Wave1 | Base revolute joint | 0 | 0 | 1 | 0 | $\pi$ |
| Sine Wave | Hip joint | $\pi/12$ | 0 | 1 | $\pi$ | $2\pi$ |
| Sine Wave2 | Knee joint | $\pi/12$ | $\pi/4$ | 1 | $-\pi/6$ | $5\pi/6$ |

| Motion group | Leg subsystems | Reference phase relation |
| --- | --- | --- |
| A | PATA, PATA3 | In phase with each other |
| B | PATA1, PATA2 | In phase with each other |
| A relative to B | Opposite lateral sides of the body | 180° phase difference between the oscillatory references |

The base joint remains at a constant zero reference. The hip and knee joints follow time-varying references. The theoretical cycle duration is 6.283 s, with a half-cycle separation of 3.142 s.

## 3. Solver Configuration

![Simscape Solver Configuration block settings](assets/simulation/solver_configuration.webp)

*Figure 4. Configuration of the physical-network solver.*

The Simscape Solver Configuration block has the following recorded settings.

| Setting | Configured value |
| --- | --- |
| Equation formulation | Time |
| Index reduction method | Derivative replacement |
| Start simulation from steady state | Disabled |
| Consistency tolerance | Model AbsTol and RelTol |
| Tolerance factor | 0.001 |
| Use local solver | Disabled |
| Use fixed-cost runtime consistency iterations | Disabled |
| Linear algebra | Auto |
| Delay memory budget | 1024 kB |
| Filtering at 1-D/3-D connections when needed | Enabled |
| Filtering time constant | 0.001 s |

The simulation duration visible in the Explorer and Scope windows is 10 s. The model-level integration algorithm, absolute tolerance, relative tolerance, and integration step-size settings were not included in the supplied screenshots; they have not been assumed.

## 4. Transform Sensor

![Transform Sensor configuration with the Z linear position output enabled](assets/simulation/transform_sensor.webp)

*Figure 5. Transform Sensor settings for the position measurement.*

| Parameter | Configured value |
| --- | --- |
| Observation frame | World |
| Expressed-in frame | World |
| Linear position X | Disabled |
| Linear position Y | Disabled |
| Linear position Z | Enabled |
| XYZ position output | Disabled |
| Connected scope | Scope13 |
| Position output unit | m |

Scope13 displays the vertical position of the PATA foot-center reference frame with respect to the global coordinate system.

## 5. Foot–ground contact configuration and signal mapping

There are four Spatial Contact Force blocks, one for each foot. The contact model is configured with the following parameters.

| Parameter | Value |
| --- | ---: |
| Normal force method | Smooth Spring-Damper |
| Normal stiffness | $10^6$ N/m |
| Normal damping | $10^3$ N·s/m |
| Transition region width | $10^{-4}$ m |
| Friction method | Smooth Stick-Slip |
| Static friction coefficient | 0.5 |
| Dynamic friction coefficient | 0.3 |
| Critical friction velocity | 0.001 m/s |

The displayed outputs are the contact indicator, penetration depth, and tangential velocity. A contact indicator value of 1 denotes active contact; 0 denotes inactive contact. Penetration depth is expressed in meters and tangential velocity in meters per second.

| Leg subsystem | Contact force block | Contact indication | Penetration depth | Tangential velocity |
| --- | --- | --- | --- | --- |
| PATA | Spatial Contact Force | Scope | Scope1 | Scope3 |
| PATA1 | Spatial Contact Force1 | Scope4 | Scope6 | Scope5 |
| PATA2 | Spatial Contact Force2 | Scope7 | Scope8 | Scope9 |
| PATA3 | Spatial Contact Force3 | Scope10 | Scope11 | Scope12 |

The tangential velocity scopes display two traces. The yellow component reaches a negative value during the observed contact intervals, while the blue component remains approximately zero. The component directions should be interpreted in the contact signal's configured frame, not automatically as global X and Y.

## 6. Scope results

Each screenshot covers a 10-second simulation. The numerical descriptions are based on visual readings of the graph axes and traces.

### 6.1 PATA — Group A

![Scope13, Scope, Scope1, and Scope3 for PATA](assets/simulation/scopes_pata.webp)

*Figure 6. World Z position, contact indicator, penetration depth, and tangential velocity of PATA.*

- **Scope13 — Vertical position:** periodic oscillation of the foot-center Z coordinate between approximately −0.3585 m and −0.321 m. The vertical excursion is approximately 0.0375 m.
- **Scope — Contact indicator:** active near the beginning of the simulation and again approximately from 6.2 to 6.7 s.
- **Scope1 — Penetration depth:** the recurring peak is approximately $8.8\times10^{-4}$ m, or 0.88 mm. A larger initial value of approximately 1.2 mm is visible near the start of the simulation.
- **Scope3 — Tangential velocity:** the yellow trace reaches approximately −0.10 m/s during contact and returns to zero outside the displayed contact intervals. The second component remains close to zero.

### 6.2 PATA1 — Group B

![Scope4, Scope5, and Scope6 for PATA1](assets/simulation/scopes_pata1.webp)

*Figure 7. Contact indication, penetration depth, and tangential velocity of PATA1.*

- **Scope4 — Contact indicator:** contact pulses appear approximately between 3.05–3.55 s and 9.3–9.8 s.
- **Scope6 — Penetration depth:** two recurring peaks of approximately $88\times10^{-5}$ m, equivalent to 0.88 mm.
- **Scope5 — Tangential velocity:** the active component reaches approximately −0.10 m/s, with the second trace close to zero. The pulses correspond to the contact intervals.

### 6.3 PATA2 — Group B

![Scope7, Scope8, and Scope9 for PATA2](assets/simulation/scopes_pata2.webp)

*Figure 8. Contact indication, penetration depth, and tangential velocity of PATA2.*

- **Scope7 — Contact indicator:** pulses occur at approximately the same times as PATA1.
- **Scope8 — Penetration depth:** recurring peaks of approximately 0.88 mm, matching the Group B pattern.
- **Scope9 — Tangential velocity:** the active trace reaches approximately −0.10 m/s during contact, while the other component remains close to zero.

### 6.4 PATA3 — Group A

![Scope10, Scope11, and Scope12 for PATA3](assets/simulation/scopes_pata3.webp)

*Figure 9. Contact indication, penetration depth, and tangential velocity of PATA3.*

- **Scope10 — Contact indicator:** contact occurs near the beginning of the simulation and again at approximately 6.2–6.7 s.
- **Scope11 — Penetration depth:** the recurring peak is approximately 0.88 mm. A larger initial value is also visible.
- **Scope12 — Tangential velocity:** the active component reaches approximately −0.10 m/s during the Group A contact intervals, while the other component remains close to zero.

## 7. Comparison with the analytical predictions

The Scope screenshots show the simulated outputs of the fixed-body model. The theoretical values below are taken from the unfiltered reference-motion calculations in [CALCULATIONS.md](CALCULATIONS.md).

| Quantity | Ideal analytical prediction | Observed simulation (approx.) |
| --- | ---: | ---: |
| Motion period | 6.283 s | 6.3 s |
| Half-cycle separation between groups | 3.142 s | 3.1 s |
| Minimum PATA foot-center Z position | −0.358976 m | −0.3585 m |
| Maximum PATA foot-center Z position | −0.320037 m | −0.321 m |
| PATA vertical excursion | 38.94 mm | 37.5 mm |
| Maximum geometric overlap / recurring penetration | 1.476 mm | 0.88 mm |
| Contact duration per side per cycle | 0.639 s | approximately 0.5 s |
| Contact fraction per cycle | 10.17% | approximately 8% |

The period and phase separation are consistent with the analytical references at the resolution of the screenshots. The vertical range is also close to the theoretical range. The recurring penetration depth is approximately 0.60 mm smaller than the ideal geometric overlap prediction; the observed contact interval is shorter than the ideal interval. The simulation outputs and ideal reference calculations are distinct datasets and should not be treated as numerically identical.

The measured tangential contact-velocity component reaches a magnitude of approximately 0.10 m/s. This is a different quantity from the theoretical speed of the foot center, so those values are not directly compared.

## 8. Observed simulation behavior and validation status

Within the 10-second run:

- PATA and PATA3 exhibit approximately coincident contact pulses.
- PATA1 and PATA2 exhibit approximately coincident contact pulses.
- The two leg groups alternate by approximately half a cycle.
- Contact indicators and penetration traces show repeated, finite ground-contact intervals.
- Scope13 confirms periodic vertical motion of the PATA foot.
- The observed feet are not in continuous contact throughout the cycle.

The Scope figures provide visual verification of periodic leg motion, lateral group alternation, and the contact signal outputs. This is a fixed-body simulation and does not demonstrate free-body stability, force distribution, or locomotion over a distance.

All reported readings are approximate visual estimates. Raw logged numerical arrays, actual joint-angle time series, normal-force and friction-force time series, and actuator torque measurements were not provided. Consequently, exact trajectory RMSE, numerical contact forces, and actuator torque peaks have not been validated.

---

Video demonstration and design rationale are documented separately from these configuration descriptions and simulation results.
