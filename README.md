# Traffic Light Controller Design

## Introduction
This project involves the design and simulation of a traffic light control circuit for a four-way intersection using **Verilog HDL**. The system is flexible and operates in multiple modes to effectively manage traffic flow.

This work was completed as a major assignment for the **Logic Design (Lab) - CO1026** course at Ho Chi Minh City University of Technology, Vietnam National University.

## Operating Modes
The circuit is designed with two main operating modes:
* **Daytime Mode:**
    * **Normal (Automatic):** The traffic lights follow a standard green-yellow-red cycle.
    * **Manual (By Hand):** This mode allows for manual control of the lights, which can be useful during traffic congestion.
* **Nighttime Mode:** The yellow light on both lanes blinks continuously to serve as a warning.

## Module Structure
The system is organized into several modules for better management and clarity:
* `traffic_light`: The main module that controls the entire system.
* `mode_normal`: The module for the automatic mode.
* `mode_by_hand`: The module for the manual control mode.
* `mode_night`: The module for the nighttime mode.
* `clk_in_use`: A module designed to reduce the clock frequency to 1 Hz.
* `blink`: A module that controls the blinking function of the lights.

## Simulation
The project includes a **test bench** (`traffic_light_tb`) to verify the circuit's functionality across various scenarios, including switching between the different operating modes.
