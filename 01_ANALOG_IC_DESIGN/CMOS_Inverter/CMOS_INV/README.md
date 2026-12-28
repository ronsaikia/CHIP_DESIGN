# Project 01 — Part 2: SKY130 CMOS Inverter (Transient Analysis)

Transient simulation of a single-stage `sky130A` (`tt` corner) CMOS inverter (`nfet_01v8` + `pfet_01v8`) driven by `Vin = PULSE(0 1.8 1ns 1ns 1ns 5ns 10ns)` at `Vdd = 1.8 V`, simulated with `.tran 0.1n 100n` (1128 data rows).

## Key Metrics

| Metric | Value | Notes |
| :--- | :--- | :--- |
| Static leakage (`-vdd#branch`, `Vin = 0 V`) | `2.04 pA` | Clean off-state (`-2.03748e-12 A`) |
| `tPHL` (`Vin` rising → `Vout` falling, `0.9 V`) | `-1.29 ps` | `1.49871 ns - 1.50000 ns` (negative due to slow `1 ns` ramp & `Vm < 0.9 V`) |
| `tPLH` (`Vin` falling → `Vout` rising, `0.9 V`) | `82.60 ps` | `7.58260 ns - 7.50000 ns` (asymmetric pull-up vs pull-down) |
| Peak supply current (`idd_max`) | `22.37 µA` | At `t = 97.55 ns` (`2.23709e-05 A`) |

## Waveforms

### Input / Output (`0–15 ns`)
![CMOS Inverter Transient](cmos_inv_tran.svg)

### Supply Current `idd` (`0–15 ns`)
![CMOS Inverter Supply Current](cmos_inv_idd.svg)
