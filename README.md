# Industrial-Control-systems
OT Security · Industrial Control Systems
# Industrial Control Systems Security – Analysis and Control of an RC Dynamic System

**Course:** Industrial Control Systems Security  
**Academic Project:** Team 2  
**Tools:** MATLAB, Simulink  
**Project Areas:** Dynamic System Modeling, Simulation, Control Systems

## Overview

This project was developed as part of the *Industrial Control Systems Security* university course.

The objective was to model, analyze and control a dynamic electrical system consisting of a parallel RC circuit, studying its behavior under different input conditions and evaluating the performance of different control strategies.

The project involved mathematical modeling, time-domain simulations, frequency-domain analysis and closed-loop control system design, using MATLAB and Simulink.

## System Description

The system consists of a parallel RC circuit characterized by:

- Capacitance: **C = 200 µF**
- Resistance: **R = 20 Ω and R = 100 Ω**
- Initial condition: **x(0) = 5 V**
- Step input current: **U₀ = 100 mA**

The system was analyzed through its mathematical model and transfer function, investigating its transient and steady-state behavior.

## Project Tasks

### 1. Dynamic System Analysis

The circuit was analyzed for two different resistance values (20 Ω and 100 Ω).

Using MATLAB and Simulink, the following simulations were performed:

- **Free response:** analysis of the system evolution starting from an initial voltage of 5 V, with no external input.
- **Forced response:** analysis of the system behavior under a step input current of 100 mA.
- Comparison of transient and steady-state responses for different resistance values.

### 2. Frequency Domain Analysis

For the case R = 20 Ω, the frequency response of the system was investigated.

Activities included:

- Calculation of the system's cutoff angular frequency.
- Construction and analysis of Bode magnitude and phase diagrams.
- Simulation of the response to sinusoidal input signals at frequencies below, at and above the cutoff frequency.
- Evaluation of the system's frequency-dependent behavior.

### 3. Closed-Loop Control System Design

A feedback control architecture was implemented for the system with R = 20 Ω, using a step reference signal of 5 V.

Three different control strategies were investigated and compared:

**On/Off Controller with Hysteresis**
- Design of a hysteresis-based controller.
- Configuration to achieve a steady-state relative error of no more than 10%.

**Proportional (P) Controller**
- Design and tuning of a proportional controller.
- Configuration to achieve a steady-state relative error of no more than 5%.

**Integral (I) Controller**
- Design and tuning of an integral controller.
- Evaluation of the closed-loop transient response.
- Configuration to achieve an overshoot below 10% of the final value.

Disturbance and measurement noise were assumed to be zero.

## Technologies and Tools

- **MATLAB:** mathematical modeling, numerical analysis and simulation of dynamic systems.
- **Simulink:** graphical modeling and simulation of dynamic systems and feedback control architectures.

## Key Skills and Concepts

- Industrial Control Systems (ICS)
- Dynamic System Modeling
- Electrical Circuit Analysis
- Differential Equations and Transfer Functions
- Time-Domain Simulation
- Frequency Response Analysis
- Bode Diagrams
- Feedback Control Systems
- On/Off, Proportional and Integral Controllers
- Controller Design and Performance Evaluation
- MATLAB and Simulink

## Academic Context

Developed as a university team project for the course **Industrial Control Systems Security**, Team 2.
