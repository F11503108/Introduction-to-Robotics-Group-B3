# Mathematical Modeling and Engineering Calculations

**Project:** Robotic Dog — Four-Leg Simscape Multibody Model  
**Simulink model:** `Robotic_Dog_4Leg`  
**Configuration:** Fixed-body quadruped with prescribed joint motion and spherical foot–ground contact  
**Units:** SI (m, kg, s, N, rad), unless otherwise specified

This document derives the mechanical properties, motion references, kinematics, synchronization, and nominal contact behavior of the implemented model. Numerical trajectory results are analytical predictions based on the exported block parameters, not measurements from a Simulink run.

## Contents

1. [Model configuration and geometry](#1-model-configuration-and-geometry)
2. [Mass and inertia](#2-mass-and-inertia)
3. [Joint motion and synchronization](#3-joint-motion-and-synchronization)
4. [Transformation matrices and forward kinematics](#4-transformation-matrices-and-forward-kinematics)
5. [Inverse kinematics and Jacobian](#5-inverse-kinematics-and-jacobian)
6. [Foot trajectory and numerical results](#6-foot-trajectory-and-numerical-results)
7. [Center of mass](#7-center-of-mass)
8. [Dynamic model](#8-dynamic-model)
9. [Ground contact and friction](#9-ground-contact-and-friction)
10. [MATLAB verification and simulation validation](#10-matlab-verification-and-simulation-validation)
11. [Conclusions and source parameters](#11-conclusions-and-source-parameters)

## 1. Model configuration and geometry

### 1.1 Mechanical dimensions

| Parameter | Symbol | Value |
| --- | --- | ---: |
| Body length | $L_b$ | 0.36 m |
| Body width | $W_b$ | 0.26 m |
| Body thickness | $H_b$ | 0.06 m |
| Upper leg length | $L_1$ | 0.20 m |
| Lower leg length | $L_2$ | 0.20 m |
| Segment cross-section | $a \times b$ | 0.03 × 0.03 m |
| Foot radius | $r$ | 0.025 m |
| Solid density | $\rho$ | 1000 kg/m³ |
| Ground dimensions | — | 1 × 1 × 0.02 m |
| Gravitational acceleration | $g$ | 9.80665 m/s² |

Each leg consists of two identical rectangular solids and one spherical foot. Four copies of this geometry are used in the calculations, consistent with the replicated model. The ground is excluded from the robot's mass.

### 1.2 Reference frame and leg mounting

Let the global reference frame be $W$, with the positive $Z$ direction upward and the $X$–$Y$ plane horizontal. The body and the four leg bases are rigidly connected to the world frame. The body center is

$$
{}^W\mathbf{p}_b=
\begin{bmatrix}-0.15 & 0.10 & 0.03\end{bmatrix}^{T}\ \mathrm{m}.
$$

| Leg | World mounting position (m) | Position relative to body center (m) | Motion group |
| --- | --- | --- | --- |
| PATA | (0, 0, 0) | (0.15, −0.10, −0.03) | A |
| PATA1 | (0, 0.20, 0) | (0.15, 0.10, −0.03) | B |
| PATA2 | (−0.30, 0.20, 0) | (−0.15, 0.10, −0.03) | B |
| PATA3 | (−0.30, 0, 0) | (−0.15, −0.10, −0.03) | A |

The mounting frames have no relative rotation with respect to the world frame.

Top view of the mounting arrangement (positive $X$ to the right, positive $Y$ upward):

```text
                         +Y
                          ↑
        PATA2 (B) ──────────── PATA1 (B)    y = 0.20 m
             │       Body          │
        PATA3 (A) ──────────── PATA  (A)    y = 0 m
         x = -0.30 m            x = 0 m       → +X
```

The synchronized legs are neighboring legs on the same side of the body, not diagonally opposite legs.

### 1.3 Joint configuration and degrees of freedom

| Coordinate | Simscape joint | Reference signal | Role |
| --- | --- | --- | --- |
| $q_0$ | Revolute Joint | Sine Wave1 | Base rotation about local Z |
| $q_1$ | Revolute Joint1 | Sine Wave | Hip pitch after frame reorientation |
| $q_2$ | Revolute Joint2 | Sine Wave2 | Knee pitch |

All three revolute joints rotate about their respective local Z axes. A fixed 90° rotation about X between the first and second joints reorients the hip and knee motion into the global X–Z plane when $q_0=0$.

The mechanism has three joint coordinates per leg:

$$
N_q = 4(3)=12.
$$

Four base joints are commanded to remain at zero, while eight hip and knee coordinates have time-varying sinusoidal references. These eight signals are functions of the same time variable and are not eight independently controlled inputs.

All joint motions are prescribed (`InputMotion`), with torques computed by the solver (`ComputedTorque`). Thus the unconstrained joint count is 12, but the simulation prescribes those coordinates rather than letting them evolve freely. The body has no floating-base degrees of freedom. Joint stiffness and damping are zero in the exported PATA configuration, and both rotational limits are disabled. The knee's 45° position target is an initialization target, not an upper limit.

## 2. Mass and inertia

### 2.1 Volume and mass of each leg

For a rectangular segment:

$$
V_l=0.03(0.20)(0.03)=1.8\times10^{-4}\ \mathrm{m^3}
$$

$$
m_l=\rho V_l=1000(1.8\times10^{-4})=0.18\ \mathrm{kg}.
$$

For a spherical foot:

$$
V_f=\frac{4}{3}\pi r^3
=\frac{4}{3}\pi(0.025)^3
=6.544985\times10^{-5}\ \mathrm{m^3}
$$

$$
m_f=\rho V_f=0.06544985\ \mathrm{kg}.
$$

The mass of one complete leg and all four legs is therefore

$$
m_{\mathrm{leg}}=2m_l+m_f=0.42544985\ \mathrm{kg}
$$

$$
m_{4\mathrm{legs}}=4m_{\mathrm{leg}}=1.70179939\ \mathrm{kg}.
$$

### 2.2 Body mass and total weight

$$
V_b=L_b W_b H_b=0.36(0.26)(0.06)
=0.005616\ \mathrm{m^3}
$$

$$
m_b=\rho V_b=5.616\ \mathrm{kg}
$$

$$
m_{\mathrm{robot}}=m_b+4m_{\mathrm{leg}}
=7.31779939\ \mathrm{kg}
$$

$$
W=m_{\mathrm{robot}}g=7.31779939(9.80665)
=71.7631\ \mathrm{N}.
$$

These values are based on density-derived mass properties, not the inactive placeholder mass values in the block parameter exports.

### 2.3 Inertia of the rectangular leg segments

For a homogeneous rectangular solid with dimensions $(a_x,a_y,a_z)$ and mass $m$, the inertia tensor about the center of mass, expressed along its principal axes, is

$$
\mathbf I=\frac{m}{12}
\begin{bmatrix}
a_y^2+a_z^2&0&0\\
0&a_x^2+a_z^2&0\\
0&0&a_x^2+a_y^2
\end{bmatrix}.
$$

Substituting $(a_x,a_y,a_z)=(0.03,0.20,0.03)$ m and $m=0.18$ kg gives

$$
\mathbf I_l=
\begin{bmatrix}
0.0006135&0&0\\
0&0.0000270&0\\
0&0&0.0006135
\end{bmatrix}\ \mathrm{kg\,m^2}.
$$

The inertia about a parallel axis through a joint located 0.10 m from the segment center is

$$
I_{l,\mathrm{joint}}=I_{l,zz}+m_l(0.10)^2
=0.0006135+0.0018=0.0024135\ \mathrm{kg\,m^2}.
$$

### 2.4 Inertia of the spherical foot

For a homogeneous solid sphere:

$$
I_f=\frac{2}{5}m_f r^2=1.63625\times10^{-5}\ \mathrm{kg\,m^2},
\qquad \mathbf I_f=I_f\mathbf I_3.
$$

### 2.5 Body inertia

Using the rectangular-solid formula for the body center of mass,

$$
\mathbf I_b=
\begin{bmatrix}
0.0333216&0&0\\
0&0.0623376&0\\
0&0&0.0922896
\end{bmatrix}\ \mathrm{kg\,m^2}.
$$

These are local center-of-mass inertia tensors, not the aggregate inertia of the articulated robot. Aggregate inertia depends on joint configuration and can be obtained by rotating each tensor into a common frame and applying the parallel-axis theorem.

## 3. Joint motion and synchronization

### 3.1 Time reference and sinusoidal motion

The Clock supplies time $t$ to the MATLAB Function, which returns the same time for both leg groups:

$$
\tau_A(t)=t,\qquad \tau_B(t)=t.
$$

The phase difference is introduced in the Sine Wave blocks rather than in the MATLAB Function. The general time-based sinusoid is

$$
q_{\mathrm{ref}}(t)=A\sin(\omega t+\phi)+B.
$$

Here $A$ is angular amplitude, $B$ is angular bias, $\omega$ is angular frequency, and $\phi$ is phase.

| Coordinate | Amplitude (rad) | Bias (rad) | Frequency (rad/s) | Group A phase (rad) | Group B phase (rad) |
| --- | ---: | ---: | ---: | ---: | ---: |
| $q_0$ | 0 | 0 | 1 | 0 | $\pi$ |
| $q_1$ | $\pi/12$ | 0 | 1 | $\pi$ | $2\pi$ |
| $q_2$ | $\pi/12$ | $\pi/4$ | 1 | $-\pi/6$ | $5\pi/6$ |

### 3.2 Group A: PATA and PATA3

Let $a=\pi/12$ and $b=\pi/4$.

$$
\begin{aligned}
q_{0A}(t)&=0,\\
q_{1A}(t)&=a\sin(t+\pi)=-a\sin(t),\\
q_{2A}(t)&=b+a\sin(t-\pi/6).
\end{aligned}
$$

### 3.3 Group B: PATA1 and PATA2

$$
\begin{aligned}
q_{0B}(t)&=0,\\
q_{1B}(t)&=a\sin(t+2\pi)=a\sin(t),\\
q_{2B}(t)&=b+a\sin(t+5\pi/6)=b-a\sin(t-\pi/6).
\end{aligned}
$$

### 3.4 Period, phase and angular ranges

$$
T=\frac{2\pi}{\omega}=6.283185\ \mathrm{s},
\qquad
f=\frac{\omega}{2\pi}=0.159155\ \mathrm{Hz}.
$$

For the hip and knee coordinates the phase difference is $\pi$ rad (180°):

$$
\Delta t=\frac{\Delta\phi}{\omega}=\pi=3.141593\ \mathrm{s}.
$$

Consequently,

$$
q_{jB}(t)=q_{jA}(t+T/2),\qquad j=1,2.
$$

| Coordinate | Minimum reference angle | Maximum reference angle | Peak-to-peak |
| --- | ---: | ---: | ---: |
| $q_0$ | 0° | 0° | 0° |
| $q_1$ | −15° | +15° | 30° |
| $q_2$ | 30° | 60° | 30° |

The two sides alternate by half a period; this is a lateral, pace-like reference pattern, not a demonstrated stable gait or a diagonal trot.

### 3.5 Reference angular velocity and acceleration

Differentiating the general sinusoid yields

$$
\dot q_{\mathrm{ref}}=A\omega\cos(\omega t+\phi),
\qquad
\ddot q_{\mathrm{ref}}=-A\omega^2\sin(\omega t+\phi).
$$

The maximum magnitudes for all nonconstant joint references are

$$
|\dot q_{\mathrm{ref}}|_{\max}=0.261799\ \mathrm{rad/s}
=15\ \mathrm{deg/s}
$$

$$
|\ddot q_{\mathrm{ref}}|_{\max}=0.261799\ \mathrm{rad/s^2}
=15\ \mathrm{deg/s^2}.
$$

For Group A,

$$
\dot q_{1A}=-a\cos t,\qquad \dot q_{2A}=a\cos(t-\pi/6),
$$

$$
\ddot q_{1A}=a\sin t,\qquad \ddot q_{2A}=-a\sin(t-\pi/6).
$$

Group B has the opposite signs on these derivatives.

**Implementation note:** the exported PATA Simulink-PS Converters use radians. The hip converter (`Simulink-PS Converter1`) is configured for second-order input filtering with a 0.01 s time constant. The base and knee converters are configured with `FilteringAndDerivatives = zero`. The derivatives above are the mathematical derivatives of the commanded references, not verified physical-signal derivatives or measured joint states. This distinction is especially relevant when evaluating accelerations and computed actuator torques.

## 4. Transformation matrices and forward kinematics

### 4.1 Homogeneous transformations

For a rotation $\mathbf R$ and a translation $\mathbf d$,

$$
\mathbf T=
\begin{bmatrix}\mathbf R&\mathbf d\\\mathbf 0^T&1\end{bmatrix}.
$$

The local revolute-joint transform is

$$
\mathbf R_z(q)=
\begin{bmatrix}
\cos q&-\sin q&0&0\\
\sin q&\cos q&0&0\\
0&0&1&0\\
0&0&0&1
\end{bmatrix}.
$$

The first fixed rigid transformation reorients the hip joint by 90° around positive X:

$$
\mathbf R_x(\pi/2)=
\begin{bmatrix}
1&0&0&0\\
0&0&-1&0\\
0&1&0&0\\
0&0&0&1
\end{bmatrix}.
$$

The four remaining Rigid Transform blocks each translate by −0.10 m along local Y with no rotation:

$$
\mathbf T_y(-0.10)=
\begin{bmatrix}
1&0&0&0\\
0&1&0&-0.10\\
0&0&1&0\\
0&0&0&1
\end{bmatrix}.
$$

The connections confirm that two consecutive −0.10 m translations connect the hip to the knee (via the upper segment's center), and two connect the knee to the foot center (via the lower segment's center).

### 4.2 Kinematic chain

Denote the leg mounting point by $\mathbf p_i$. The homogeneous transformation from the world to the spherical-foot center of leg $i$ is

$$
{}^W\mathbf T_{f,i}=
\mathbf T(\mathbf p_i)\,
\mathbf R_z(q_0)\,
\mathbf R_x(\pi/2)\,
\mathbf R_z(q_1)\,
\mathbf T_y(-L_1)\,
\mathbf R_z(q_2)\,
\mathbf T_y(-L_2),
$$

where

$$
\mathbf T(\mathbf p_i)=
\begin{bmatrix}\mathbf I_3&\mathbf p_i\\\mathbf0^T&1\end{bmatrix}.
$$

This product uses the exported joint and Rigid Transform order, with each transform interpreted from its base to follower frame.

Let

$$
\begin{aligned}
u&=q_1+q_2,\\
S&=L_1\sin q_1+L_2\sin u,\\
C&=L_1\cos q_1+L_2\cos u.
\end{aligned}
$$

The resulting position of the spherical-foot center relative to its leg mounting frame is

$$
\mathbf p_f(q)=
\begin{bmatrix}
S\cos q_0\\
S\sin q_0\\
-C
\end{bmatrix}.
$$

The corresponding homogeneous transformation relative to the leg base is

$$
{}^{i}\mathbf T_f=
\begin{bmatrix}
\cos q_0\cos u&-\cos q_0\sin u&\sin q_0&S\cos q_0\\
\sin q_0\cos u&-\sin q_0\sin u&-\cos q_0&S\sin q_0\\
\sin u&\cos u&0&-C\\
0&0&0&1
\end{bmatrix}.
$$

### 4.3 Planar motion with the base joint held at zero

Since $q_0=0$ in the current model,

$$
\begin{aligned}
x_f&=0.20\sin q_1+0.20\sin(q_1+q_2),\\
y_f&=0,\\
z_f&=-0.20\cos q_1-0.20\cos(q_1+q_2).
\end{aligned}
$$

For each leg the world position is obtained by adding its mounting coordinates:

$$
{}^W\mathbf p_{f,i}(t)=\mathbf p_i+\mathbf p_f(q_i(t)).
$$

The bottommost point of the spherical foot over a horizontal plane lies at

$$
z_{\mathrm{bottom},i}(t)=z_{f,i}(t)-r.
$$

The trajectory of the sphere center must not be confused with that of the ground-contact point.

## 5. Inverse kinematics and Jacobian

The implemented model uses prescribed sinusoids, not an inverse-kinematics controller. The calculations in this section characterize the mechanism and can also support a future Cartesian trajectory controller.

### 5.1 Inverse kinematics

For planar motion with $q_0=0$, express a desired foot center relative to the leg base as $(x,0,z)$. Define $S=x$ and $C=-z$. The law of cosines gives

$$
D=\frac{x^2+z^2-L_1^2-L_2^2}{2L_1L_2}.
$$

A reachable point requires $-1\le D\le 1$. The knee solution is

$$
q_2=\operatorname{atan2}(\pm\sqrt{1-D^2},D).
$$

For the positive knee-bend branch used by the current reference trajectory,

$$
q_2=\operatorname{atan2}(\sqrt{1-D^2},D).
$$

The hip angle is

$$
q_1=\operatorname{atan2}(x,-z)
-\operatorname{atan2}(L_2\sin q_2,L_1+L_2\cos q_2).
$$

The unconstrained geometric reach of the two equal-length links is between 0 and 0.40 m from the hip. With the commanded knee range of 30°–60°, the hip-to-foot distance is instead

$$
d=\sqrt{L_1^2+L_2^2+2L_1L_2\cos q_2}
=2L_1\cos(q_2/2)
$$

$$
0.346410\le d\le0.386370\ \mathrm{m}.
$$

Hip angle restrictions and the phase relationship further restrict the actual trajectory; the distance interval alone does not describe the complete reachable set.

**Numerical check:** at $t=0$, Group A has $(q_1,q_2)=(0^\circ,37.5^\circ)$. Substitution into the forward-kinematics equations gives $(x,z)=(0.121752,-0.358671)$ m. Applying the positive-branch inverse kinematics to that point returns approximately $q_1=0^\circ$ and $q_2=37.5^\circ$.

### 5.2 Full translational Jacobian

The velocity of the foot center is

$$
\dot{\mathbf p}_f=\mathbf J(q)\dot{\mathbf q},
\qquad
\mathbf q=\begin{bmatrix}q_0&q_1&q_2\end{bmatrix}^{T}.
$$

Differentiating the forward-kinematics position yields

$$
\mathbf J(q)=
\begin{bmatrix}
-S\sin q_0&C\cos q_0&L_2\cos u\cos q_0\\
S\cos q_0&C\sin q_0&L_2\cos u\sin q_0\\
0&S&L_2\sin u
\end{bmatrix}.
$$

### 5.3 Planar Jacobian and singularities

For $q_0=0$ and $\dot q_0=0$,

$$
\begin{bmatrix}\dot x_f\\\dot z_f\end{bmatrix}
=\mathbf J_p
\begin{bmatrix}\dot q_1\\\dot q_2\end{bmatrix},
\qquad
\mathbf J_p=
\begin{bmatrix}
C&L_2\cos u\\
S&L_2\sin u
\end{bmatrix}.
$$

The determinant is

$$
\det(\mathbf J_p)
=L_1L_2\sin q_2.
$$

The planar mechanism becomes singular when $q_2=0$ or $q_2=\pi$ (modulo $\pi$). The commanded knee range avoids both:

$$
0.0200\le\det(\mathbf J_p)\le0.03464\ \mathrm{m^2}.
$$

The foot-center acceleration is

$$
\ddot{\mathbf p}_f=\mathbf J\ddot{\mathbf q}+\dot{\mathbf J}\dot{\mathbf q}.
$$

For the planar case this becomes

$$
\begin{aligned}
\ddot x_f={}&L_1(\cos q_1\ddot q_1-\sin q_1\dot q_1^2)
+L_2[\cos u(\ddot q_1+\ddot q_2)-\sin u(\dot q_1+\dot q_2)^2],\\
\ddot z_f={}&L_1(\sin q_1\ddot q_1+\cos q_1\dot q_1^2)
+L_2[\sin u(\ddot q_1+\ddot q_2)+\cos u(\dot q_1+\dot q_2)^2].
\end{aligned}
$$

## 6. Foot trajectory and numerical results

Substituting the Group A references into the planar kinematics,

$$
\begin{aligned}
x_A(t)&=L_1\sin[-a\sin t]
+L_2\sin[b-a\sin t+a\sin(t-\pi/6)],\\
z_A(t)&=-L_1\cos[-a\sin t]
-L_2\cos[b-a\sin t+a\sin(t-\pi/6)].
\end{aligned}
$$

Group B follows the same trajectory with a half-period phase shift:

$$
x_B(t)=x_A(t+\pi),\qquad z_B(t)=z_A(t+\pi).
$$

The following representative values were calculated from these equations over one cycle. Positions are relative to the respective leg mounts.

| Time (s) | Group A hip (°) | Group A knee (°) | $x_A$ (m) | $z_A$ (m) | $x_B$ (m) | $z_B$ (m) |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 0.0000 | 0 | 37.50 | 0.121752 | −0.358671 | 0.158671 | −0.321752 |
| 1.5708 | −15 | 57.99 | 0.084611 | −0.339479 | 0.198057 | −0.329560 |
| 3.1416 | 0 | 52.50 | 0.158671 | −0.321752 | 0.121752 | −0.358671 |
| 4.7124 | 15 | 32.01 | 0.198057 | −0.329560 | 0.084611 | −0.339479 |
| 6.2832 | 0 | 37.50 | 0.121752 | −0.358671 | 0.158671 | −0.321752 |

### 6.1 Numerical trajectory characteristics

The extrema below were obtained by densely sampling the ideal reference equations over one period. Both groups have the same extrema because their trajectories differ only in phase.

| Quantity | Value |
| --- | ---: |
| Minimum horizontal position | 0.081303 m |
| Maximum horizontal position | 0.200755 m |
| Horizontal excursion | 0.119452 m |
| Minimum foot-center height | −0.358976 m |
| Maximum foot-center height | −0.320037 m |
| Vertical excursion | 0.038940 m |
| Maximum foot-center speed | 0.062851 m/s |

The horizontal excursion is the span of the foot trajectory relative to a fixed mounting point; it is not the distance traveled by the robot per step. The 3.894 cm vertical excursion is a theoretical movement range, not a measured clearance above the ground.

## 7. Center of mass

Define the direction vector representing a link extending downward at joint angle $\theta$:

$$
\mathbf e(\theta)=
\begin{bmatrix}\sin\theta&0&-\cos\theta\end{bmatrix}^{T}.
$$

With $q_0=0$ and $l_1=L_1/2$, $l_2=L_2/2$, the upper-segment, lower-segment, and spherical-foot centers relative to their mounting point are

$$
\begin{aligned}
\mathbf r_1&=l_1\mathbf e(q_1),\\
\mathbf r_2&=L_1\mathbf e(q_1)+l_2\mathbf e(q_1+q_2),\\
\mathbf r_f&=L_1\mathbf e(q_1)+L_2\mathbf e(q_1+q_2).
\end{aligned}
$$

For a single leg,

$$
\mathbf p_{\mathrm{COM,leg},i}
=\mathbf p_i+
\frac{m_l\mathbf r_1+m_l\mathbf r_2+m_f\mathbf r_f}{m_{\mathrm{leg}}}.
$$

For the complete model, excluding the ground:

$$
\mathbf p_{\mathrm{COM}}(t)=
\frac{m_b\mathbf p_b+
\sum_{i=1}^{4}m_{\mathrm{leg}}\mathbf p_{\mathrm{COM,leg},i}(t)}{m_{\mathrm{robot}}}.
$$

The ideal-reference calculation gives the following at $t=0$, in world coordinates:

$$
\mathbf p_{\mathrm{COM}}(0)\approx
\begin{bmatrix}-0.138086&0.100000&-0.025563\end{bmatrix}^{T}\ \mathrm m.
$$

| World COM coordinate | Minimum | Maximum |
| --- | ---: | ---: |
| X (m) | −0.138093 | −0.137983 |
| Y (m) | 0.100000 | 0.100000 |
| Z (m) | −0.025563 | −0.024408 |

Although the legs change the total center of mass, the body remains fixed. Consequently, these COM variations do not establish free-body balance or dynamic stability.

## 8. Dynamic model

The following planar rigid-body model represents one leg with $q_0$ fixed at zero. The two links have distributed mass, and the spherical foot is rigidly attached to the second link. It is useful for interpreting the computed actuator torques and for future model validation.

Let $\boldsymbol\theta=[q_1,q_2]^T$, $I_l=I_{l,zz}$ and $I_f$ be the spherical-foot inertia about its center. The standard joint-space equation is

$$
\mathbf M(\boldsymbol\theta)\ddot{\boldsymbol\theta}
+\mathbf h(\boldsymbol\theta,\dot{\boldsymbol\theta})
+\mathbf G(\boldsymbol\theta)
=\boldsymbol\tau+\boldsymbol\tau_{\mathrm{contact}}.
$$

Here $\boldsymbol\tau$ is the actuator torque vector, $\mathbf h$ contains Coriolis and centrifugal terms, and $\mathbf G$ contains gravitational terms.

### 8.1 Inertia matrix

Define the constants

$$
\begin{aligned}
B_d&=I_l+m_l l_2^2+I_f+m_f L_2^2,\\
A_d&=I_l+m_l l_1^2+(m_l+m_f)L_1^2+B_d,\\
H_d&=L_1(m_l l_2+m_f L_2).
\end{aligned}
$$

Numerically,

$$
A_d=0.01727935,\quad
B_d=0.00504786,\quad
H_d=0.00621799\ \mathrm{kg\,m^2}.
$$

The planar inertia matrix is

$$
\mathbf M=
\begin{bmatrix}
A_d+2H_d\cos q_2&B_d+H_d\cos q_2\\
B_d+H_d\cos q_2&B_d
\end{bmatrix}.
$$

### 8.2 Coriolis and centrifugal terms

$$
\mathbf h=
\begin{bmatrix}
-H_d\sin q_2(2\dot q_1\dot q_2+\dot q_2^2)\\
H_d\sin q_2\dot q_1^2
\end{bmatrix}.
$$

### 8.3 Gravity

Taking the global upward direction as positive Z,

$$
\mathbf G=g
\begin{bmatrix}
[m_l l_1+(m_l+m_f)L_1]\sin q_1
+(m_l l_2+m_f L_2)\sin(q_1+q_2)\\
(m_l l_2+m_f L_2)\sin(q_1+q_2)
\end{bmatrix}.
$$

For example, at the Group A reference configuration at $t=0$,

$$
\mathbf M\approx
\begin{bmatrix}
0.02714548&0.00998092\\
0.00998092&0.00504786
\end{bmatrix}\ \mathrm{kg\,m^2},
$$

$$
\mathbf G\approx
\begin{bmatrix}0.185604&0.185604\end{bmatrix}^{T}\ \mathrm{N\,m}.
$$

The gravity vector is only the gravitational contribution to the required torque, not the total joint torque.

For an illustrative external force $\mathbf F$ applied at the foot center, $\boldsymbol\tau_{\mathrm{contact}}=\mathbf J_p^T\mathbf F$ with $\mathbf F=[F_x,F_z]^T$. A real force applied at the spherical surface must use the contact-point Jacobian or the equivalent force and moment at the sphere center. The actual Simscape torque calculation also depends on prescribed-motion handling, contact forces, joint constraints, numerical integration and initial conditions.

## 9. Ground contact and friction

### 9.1 Contact geometry and parameters

The ground block has a thickness of 0.02 m. Its active Rigid Transform5 is a standard-axis translation of 0.3925 m along negative Z.

$$
z_{\mathrm{ground,center}}=-0.3925\ \mathrm m,
$$

$$
z_{\mathrm{ground,top}}=-0.3925+0.01=-0.3825\ \mathrm m.
$$

The inactive Cartesian offset of −0.42 m is not the active ground translation.

Each foot has its own Spatial Contact Force block.

| Parameter | Exported value |
| --- | ---: |
| Normal force method | Smooth Spring-Damper |
| Normal stiffness $k$ | $10^6$ N/m |
| Normal damping $c$ | $10^3$ N·s/m |
| Transition width $d_t$ | $10^{-4}$ m |
| Friction method | Smooth Stick-Slip |
| Static friction coefficient $\mu_s$ | 0.5 |
| Dynamic friction coefficient $\mu_d$ | 0.3 |
| Critical friction velocity $v_c$ | 0.001 m/s |

For a spherical foot above the flat upper surface and within the ground's horizontal boundaries,

$$
h(t)=z_f(t)-r-z_{\mathrm{ground,top}}
=z_f(t)+0.3575
$$

is the signed clearance. The geometric penetration is

$$
\delta(t)=\max(0,-h(t))
=\max(0,-0.3575-z_f(t)).
$$

The sphere center touches the top surface at $z_f=-0.3575$ m.

### 9.2 Nominal normal-force and friction model

During penetration, the nominal spring-damper contribution is

$$
F_{n,\mathrm{nom}}=k\delta+c\dot\delta
=10^6\delta+10^3\dot\delta.
$$

This is a useful engineering approximation. The configured Smooth Spring-Damper contact includes a transition region and the actual numerical contact law; the nominal expression is not a substitute for the solver's computed, non-tensile normal force.

For friction, the corresponding Coulomb-model reference magnitudes are

$$
|F_{t,s}|\le\mu_s F_n=0.5F_n,
\qquad
|F_{t,d}|\approx\mu_d F_n=0.3F_n.
$$

The actual Smooth Stick-Slip force transitions with relative tangential velocity and opposes sliding. It is not generally equal to the maximum static friction.

For planar motion of a rigidly attached sphere, the nominal horizontal velocity of the bottommost point of the spherical surface is

$$
v_{t,\mathrm{geom}}=\dot x_f+r(\dot q_1+\dot q_2).
$$

This includes the rotational component of foot motion. It is a flat-surface geometric estimate, not the measured tangential contact velocity.

### 9.3 Analytical contact prediction

Using the ideal trajectories from Section 6 and the active ground position, the clearance extrema are approximately

$$
h_{\min}=-0.001476\ \mathrm m,
\qquad
h_{\max}=0.037463\ \mathrm m.
$$

| Predicted quantity | Ideal-reference value |
| --- | ---: |
| Maximum geometric overlap | 1.476 mm |
| Maximum positive clearance | 37.463 mm |
| Contact duration per side, per cycle | 0.639 s |
| Contact fraction per side | 10.17% |
| Group A overlap intervals within first cycle | 0–0.467 s; 6.111–6.283 s |
| Group B overlap interval within first cycle | 2.970–3.608 s |

These values were calculated from the prescribed trajectory before filtering and solver effects. They do **not** represent logged contact signals. The short predicted overlap windows do not provide continuous ground support. The paired sides are separated by half a cycle, leaving most of the ideal cycle without overlap.

Even the nominal spring term at 1.476 mm overlap is about $10^6(0.001476)\approx1476$ N per foot, much larger than the robot's 71.76 N weight. This illustrates the sensitivity of a stiff contact model to prescribed penetration; it is not a measured contact force. The world-fixed structure can sustain reaction forces and the motion actuator may drive a foot into the ground. Actual forces must be obtained from the simulation.

The model demonstrates coordinated leg motion and implements foot–ground contact, but it does not establish self-supporting locomotion, ground reaction force distribution, or stable walking.

## 10. MATLAB verification and simulation validation

### 10.1 Reproduce the ideal-reference trajectory

The following script generates the theoretical trajectories, clearance, and angular references using only the exported model dimensions and phase parameters. It does not modify the Simulink model or write a file.

```matlab
% Analytical verification of Robotic_Dog_4Leg (ideal references)
L1 = 0.20; L2 = 0.20; r = 0.025;
a = pi/12; b = pi/4; omega = 1;
T = 2*pi/omega;
t = linspace(0,T,100001);
g = 9.80665;
rho = 1000;
ml = rho*0.03*0.20*0.03;
mf = rho*(4/3)*pi*r^3;
mb = rho*0.36*0.26*0.06;
mRobot = mb + 4*(2*ml+mf);

% A = PATA and PATA3, B = PATA1 and PATA2
q1A = -a*sin(omega*t);
q2A = b + a*sin(omega*t-pi/6);
q1B =  a*sin(omega*t);
q2B = b - a*sin(omega*t-pi/6);
dq1A = -a*omega*cos(omega*t);
dq2A =  a*omega*cos(omega*t-pi/6);

xA = L1*sin(q1A)+L2*sin(q1A+q2A);
zA = -L1*cos(q1A)-L2*cos(q1A+q2A);
xB = L1*sin(q1B)+L2*sin(q1B+q2B);
zB = -L1*cos(q1B)-L2*cos(q1B+q2B);

vxA = L1*cos(q1A).*dq1A + ...
      L2*cos(q1A+q2A).*(dq1A+dq2A);
vzA = L1*sin(q1A).*dq1A + ...
      L2*sin(q1A+q2A).*(dq1A+dq2A);

% Clearance is relative to the ground's top face
zGround = -0.3925 + 0.02/2;
hA = zA-r-zGround;
hB = zB-r-zGround;
deltaA = max(0,-hA);
deltaB = max(0,-hB);

fprintf('Robot mass = %.6f kg\n',mRobot);
fprintf('Robot weight = %.6f N\n',mRobot*g);
fprintf('Reference period = %.6f s\n',T);
fprintf('Horizontal excursion = %.6f m\n',max(xA)-min(xA));
fprintf('Vertical excursion = %.6f m\n',max(zA)-min(zA));
fprintf('Peak foot-center speed = %.6f m/s\n',max(hypot(vxA,vzA)));
fprintf('Peak ideal overlap = %.6f mm\n',1000*max(deltaA));
fprintf('Ideal contact fraction = %.3f %%\n', ...
        100*trapz(t,double(deltaA>0))/T);

% Positive-knee inverse kinematics check
D = (xA.^2+zA.^2-L1^2-L2^2)/(2*L1*L2);
D = max(-1,min(1,D));
q2IK = atan2(sqrt(1-D.^2),D);
q1IK = atan2(xA,-zA)-atan2(L2*sin(q2IK),L1+L2*cos(q2IK));
fprintf('Max IK error (rad): %.3e\n', ...
    max([abs(q1IK-q1A),abs(q2IK-q2A)]));

figure('Name','Ideal joint references');
subplot(2,1,1);
plot(t,rad2deg(q1A),t,rad2deg(q1B),'LineWidth',1.5);
ylabel('Hip angle (deg)'); legend('Group A','Group B');
grid on;
subplot(2,1,2);
plot(t,rad2deg(q2A),t,rad2deg(q2B),'LineWidth',1.5);
xlabel('Time (s)'); ylabel('Knee angle (deg)'); grid on;

figure('Name','Ideal spherical-foot center trajectory');
plot(xA,zA,'LineWidth',1.5); hold on;
plot(xA(1),zA(1),'o',xB(1),zB(1),'s','MarkerSize',7);
yline(zGround+r,'--','Sphere-center contact threshold');
axis equal; grid on;
xlabel('X relative to leg mount (m)'); ylabel('Z (m)');
legend('Shared trajectory','Group A at t=0','Group B at t=0', ...
       'Contact threshold','Location','best');

figure('Name','Ideal ground clearance');
plot(t,1000*hA,t,1000*hB,'LineWidth',1.5); hold on;
yline(0,'k--'); grid on;
xlabel('Time (s)'); ylabel('Signed clearance (mm)');
legend('Group A','Group B','Touching');
```

### 10.2 Available simulation signals

The Spatial Contact Force blocks enable the contact indication, penetration depth, and tangential velocity outputs. Normal and friction force sensing are disabled in the exported configuration.

| Leg | Contact block | Connected scopes |
| --- | --- | --- |
| PATA | Spatial Contact Force | Scope, Scope1, Scope3 |
| PATA1 | Spatial Contact Force1 | Scope4, Scope5, Scope6 |
| PATA2 | Spatial Contact Force2 | Scope7, Scope8, Scope9 |
| PATA3 | Spatial Contact Force3 | Scope10, Scope11, Scope12 |

The Transform Sensor connected between the world and the PATA foot frame feeds Scope13 through a converter configured in meters. Its exact enabled measurement component must be confirmed in the model.

### 10.3 Recommended validation procedure

1. Run the existing model for at least two full periods (approximately 12.57 s) and retain the time series.
2. Compare the actual joint positions against the sinusoidal references, accounting for the hip input filter.
3. Confirm the Transform Sensor's measurement settings, then compare measured foot position with the analytical forward kinematics. If needed, enable position sensing on each joint or record the complete foot-center XYZ output through a Transform Sensor.
4. Identify the contact indicator, penetration depth and tangential velocity ports for each contact block. Confirm compatible converter units: dimensionless for an indicator, m for penetration, and m/s for velocity.
5. Compare the logged penetration and contact intervals against the ideal geometric estimates. For torque or ground-force analysis, enable the relevant joint torque and contact-force sensing ports.
6. Calculate errors over a complete cycle, for example the root-mean-square position error:

$$
\mathrm{RMSE}_p=\sqrt{\frac{1}{n}
\sum_{k=1}^n\|\mathbf p_{\mathrm{sim}}(t_k)-
\mathbf p_{\mathrm{theory}}(t_k)\|^2}.
$$

No recorded scope data were supplied for this calculation document. Therefore position errors, solver contact forces, physical actuator torque peaks and actual contact fractions have not been verified.

## 11. Conclusions and source parameters

The four-leg model has a calculated mass of 7.3178 kg, twelve revolute joint coordinates and eight sinusoidally varying joint references. Both lateral leg groups use identical amplitudes and frequencies, with 180° phase separation. The two-link kinematic model predicts a 119.45 mm horizontal foot-center excursion and a 38.94 mm vertical excursion over a 6.283 s period. The configured ground is geometrically reachable during short intervals of the ideal reference cycle.

The model is a fixed-body simulation of alternating leg motion with contact, not a validated freely walking quadruped. The mathematical derivations provide a basis for comparing simulation outputs and for subsequent controller, contact and floating-base improvements.

### Data provenance

The calculations were developed from the following project exports supplied by the model author:

- `Pasted text.txt`: PATA block parameters (solid geometry, density, joint settings, internal rigid transforms, Sine Wave references and converters).
- `Pasted text(1).txt`: top-level block connection list and scope wiring.
- `Pasted text(2).txt`: top-level geometry, mounting and ground translations, gravity, converter units and contact parameters.
- Internal PATA port-connection listing supplied in the conversation: serial kinematic chain and command-to-joint mapping.
- Sine Wave parameter screenshots and the author's description of which leg pairs match: phase parameters for both groups.
- MATLAB Function screenshot: shared time reference for both groups.

The identical solid geometry and joint/frame topology of the replicated legs are assumed from the author's configuration description and PATA export. All numerical mechanical and trajectory results in this document are derived quantities. No simulation output has been presented as measured or experimentally validated.
