
# Mars Surface Reconnaissance Orbiter (MSRO)

## Project Overview
An independent spacecraft systems engineering project focused on the conceptual design of a Mars reconnaissance orbiter to support future human exploration.

## Mission Objectives
- Capture high-resolution images of the Martian surface.
- Identify potential landing hazards.
- Evaluate potential landing sites for future human missions.

## Preliminary Mission Requirements
| ID | Requirement |
|---|---|
| MSRO-001 | The spacecraft shall acquire surface imagery with a ground sample distance of 0.5 meters per pixel or better under specified imaging conditions. |
| MSRO-002 | The spacecraft shall operate in Mars orbit. |
| MSRO-003 | The spacecraft shall transmit collected imaging data to Earth. |
| MSRO-004 | The spacecraft shall support a minimum of two Earth years of science operations in Mars orbit. |

## Engineering Decisions
- Imaging resolution: 0.5 meters per pixel to support landing hazard identification.
- Mission lifetime: Two Earth years to balance scientific return, reliability, and operational costs while covering a full Martian seasonal cycle.

## Project Status

- Phase 1: Mission Definition and Preliminary Requirements — Complete
- Phase 2: Orbital Mechanics and Analysis — In Progress

Preliminary circular orbit calculations and MATLAB altitude analysis have been completed. Orbital inclination and surface coverage analysis are next.

All requirements and design decisions remain preliminary and subject to feasibility analysis.


## Preliminary Orbital Analysis

A MATLAB simulation was developed to analyze circular Mars
orbits at altitudes ranging from 150 km to 1,500 km.

### Selected Orbital Parameters

| Parameter | Value |
|---|---:|
| Orbital altitude | 300 km |
| Orbital radius | 3,689.5 km |
| Orbital velocity | 3.407 km/s |
| Orbital period | 113.40 minutes |
| Orbits per Martian day | 13.04 |

### Orbital Velocity vs. Altitude

![Orbital Velocity](orbital_velocity.png)

As orbital altitude increases, orbital velocity decreases.

### Orbital Period vs. Altitude

![Orbital Period](orbital_period.png)

As orbital altitude increases, orbital period increases
because the spacecraft travels a greater distance at
a lower orbital velocity.

### Model Assumptions and Limitations

- Circular orbit
- Two-body gravitational model
- Atmospheric drag neglected
- Orbital perturbations neglected

The selected altitude of 300 km is preliminary and
requires further imaging and orbital feasibility analysis.

### MATLAB Source Code

[View MATLAB Orbital Analysis](Mars_project.m)

