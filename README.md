# Dynamics of a Current-Carrying String in a Magnetic Field: Bifurcations, Time Series and Phase Portrait Analysis of the Mathieu-Duffing Driven Oscillator

This repository contains the numerical codes and supporting materials associated with the analysis of the nonlinear dynamics of the driven MD oscillator article:

## Overview

The study investigates the nonlinear dynamics of a current-carrying string subjected to a non-uniform magnetic field. The resulting mathematical model is reduced to a driven Mathieu-Duffing oscillator, whose nonlinear response is analyzed using numerical simulations and dynamical-systems tools.

## Contents

The repository provides MATLAB codes for the numerical analysis presented in the article, including:

- Numerical integration of the Mathieu-Duffing oscillator.
- Generation of time-series data for different parameter values and initial conditions.
- Construction of bifurcation diagrams using local maxima of the displacement time series.
- Time-series examples for selected excitation frequencies.
- Phase-portrait analysis of the oscillator.
- Frequency response under thermal effects.

## Numerical Model

The governing oscillator is formulated as a nonlinear second-order differential equation incorporating:

- damping,
- geometric nonlinearity,
- thermal effects,
- parametric excitation,
- and external harmonic forcing.

The numerical integration is performed using a fourth-order Runge-Kutta scheme.

## Repository Structure

```text
code/
├── 01_generate_time_series_random_IC.m
├── 02_generate_global_BD.m
├── 02_extract_local_extrema_BD.m
├── 03_frequency_response_amplitude_equilibrium.m
├── 04_time_series_examples.m
├── mensys.m
├── rks4.m
├── locmax.m
└── locmin.m

data/
└── ...

figures/
├── bifurcation_diagrams/
├── time_series/
└── phase_portraits/
└── Amplitude to frequency response & equilibrum position/
```

## Reproducibility

The MATLAB scripts are provided to facilitate reproduction of the numerical results and dynamical analyses reported in the article. The scripts can be used to generate trajectories, extract extrema, construct bifurcation diagrams, and examine representative time-series and phase-space responses.

The numerical results depend on the model parameters, integration interval, numerical resolution, and initial conditions specified in the corresponding scripts.

## Requirements

- MATLAB
- MATLAB-compatible implementations of:
  - `rks4`
  - `locmax`
  - `locmin`
  - `mensys`
## References 
Kurmyshev, E., & Mirza, H. R. (2026). CMMSE: Dynamics of a Current‐Carrying String in a Magnetic Field: Bifurcations, Time Series and Phase Portrait Analysis of the Mathieu‐Duffing Driven Oscillator. Mathematical Methods in the Applied Sciences. 
DOI: [https://doi.org/10.1002/mma.70697Digital Object Identifier (DOI)](https://onlinelibrary.wiley.com/doi/10.1002/mma.70697)
