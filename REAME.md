# Smart Cold Storage Monitoring System

## Project Overview

This project monitors temperature, humidity and power status in four cold storage chambers.

The system generates alerts whenever temperature or humidity exceeds the configured limits or when a power failure occurs.

## Technologies Used
- Verilog HDL
- Xilinx Vivado
- Behavioral Simulation

## Main Features
1. Four-chamber temperature monitoring.
2. Four-chamber humidity monitoring.
3. Power failure detection.
4. Individual chamber alerts.
5. Overall system alarm.

## Simulation

The design was tested using a Verilog testbench in Vivado.

Five conditions were tested:
- Normal operation.
- High temperature.
- High humidity.
- Power failure.
- Normal operation restored.

## Limitations

Sensor readings are simulated digital inputs. Physical sensor interfacing, five-minute data logging and SMS/WhatsApp alerts are future integration stages.
