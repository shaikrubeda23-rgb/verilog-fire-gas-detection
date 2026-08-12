# Fire & Gas Detection System using Verilog HDL

## 📌 Project Description

This project implements a simple Fire and Gas Detection System using Verilog HDL.

The system monitors two inputs:
- Fire Sensor
- Gas Sensor

If either sensor detects a dangerous condition, the alarm and warning LED are activated.

## 🔧 Features

- Verilog HDL based design
- Fire detection
- Gas leakage detection
- Alarm/Buzzer output
- Warning LED output
- Testbench included

## ⚙️ Working

The system uses two sensor inputs:

- `fire_sensor = 1` → Fire detected
- `gas_sensor = 1` → Gas detected

If either sensor is HIGH, the system activates the alarm and warning LED.

### Logic

```text
Alarm = Fire Sensor OR Gas Sensor
Warning LED = Fire Sensor OR Gas Sensor