# CHIP_DESIGN

Open-source analog, mixed-signal, and digital VLSI design workspace built around the SkyWater `sky130A` (130 nm) PDK.

## Environment & EDA Stack

| Component | Configuration |
| :--- | :--- |
| **Host OS** | Rocky Linux 10.3 (`Red Quartz`) on Lenovo ThinkPad L480 |
| **Container** | Rootless Podman (`opman`) binding `~/eda/designs` ↔ `/foss/designs` |
| **PDK** | SkyWater `sky130A` |
| **Schematic & Simulation** | Xschem, Ngspice |
| **Layout & Verification** | Magic, KLayout |
| **Digital / RTL** | Verilog, Yosys |

## Repository Structure

```text
CHIP_DESIGN/
├── .gitignore
├── README.md
└── 01_ANALOG_IC_DESIGN/
    └── CMOS_Inverter/
        ├── NMOS_IV/
        │   ├── nmos_iv.sch
        │   └── nmos_iv.svg
        └── CMOS_INV/
            ├── cmos_inv.sch
            ├── cmos_inv_tran.svg
            ├── cmos_inv_idd.svg
            └── README.md
```

## Projects

### 01 — Analog IC Design: CMOS Inverter (`01_ANALOG_IC_DESIGN/CMOS_Inverter/`)

* **Part 1 — Single-NMOS (`nfet_01v8`) Characterization (Completed)**
  * Schematic: `NMOS_IV/nmos_iv.sch`
  * Output plot: `NMOS_IV/nmos_iv.svg`
  * Device & bias: `W = 1 µm`, `L = 0.15 µm`, `nf = 1`, `tt` corner, $V_{GS} = 1.0\text{ V}$, $V_{DS} = 0.98\text{ V}$

| Metric | Symbol | Extracted Value | Notes |
| :--- | :--- | :--- | :--- |
| Threshold Voltage | $V_{th}$ | `0.771 V` | Ngspice `show` |
| Drain Current | $I_D$ | `64.53 µA` | At bias point |
| Transconductance | $g_m$ | `372.6 µS` | Small-signal |
| Output Conductance | $g_{ds}$ | `23.8 µS` | Small-signal |
| Output Resistance | $r_o$ | `42.0 kΩ` | $1 / g_{ds}$ |
| Intrinsic Gain | $g_m r_o$ | `15.7 V/V` | Derived ($g_m / g_{ds}$) |
| Total Gate Capacitance | $C_{gg}$ | `1.29 fF` | Ngspice `show` |
| Transit Frequency | $f_T$ | `~46.0 GHz` | $g_m / (2\pi C_{gg})$ |

* **Part 2 — CMOS Inverter (In Progress)**
  * Target schematic: `cmos_inv.sch`
  * Planned analysis: DC voltage transfer characteristic (VTC), switching threshold ($V_M$), noise margins ($NM_H$, $NM_L$), peak gain, and shoot-through supply current.

![sky130A NMOS I-V Characterization](01_ANALOG_IC_DESIGN/CMOS_Inverter/NMOS_IV/nmos_iv.svg)

## Workflow

1. Keep active simulation files under `~/eda/designs` (mounted as `/foss/designs` inside the `opman` container).
2. Run Xschem and Ngspice inside the container to generate netlists, verify waveforms, and export SVG plots.
3. Copy curated schematics and exported plots into this repository; transient raw simulation outputs and scratch files stay excluded via `.gitignore`.

## Author

**Chiranjib Saikia** (`ronsaikia`)  
B.Tech Electrical Engineering, Assam Engineering College
