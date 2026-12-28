cd ~/CHIP_DESIGN
cat << 'EOF' > README.md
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
        ├── nmos_iv.sch
        └── nmos_iv.svg
```

## Projects

### 01 — Analog IC Design: CMOS Inverter (`01_ANALOG_IC_DESIGN/CMOS_Inverter/`)

* **Part 1 — Single-NMOS (`nfet_01v8`) Characterization (Completed)**
  * Schematic: `nmos_iv.sch`
  * Output plot: `nmos_iv.svg`
  * Operating-point parameter extraction covering $V_{th}$, $g_m$, $r_o$, and $f_T$.
* **Part 2 — CMOS Inverter (In Progress)**
  * Target schematic: `cmos_inv.sch`
  * Planned analysis: DC voltage transfer characteristic (VTC), switching threshold ($V_M$), noise margins ($NM_H$, $NM_L$), peak gain, and shoot-through supply current.

![sky130A NMOS I-V Characterization](01_ANALOG_IC_DESIGN/CMOS_Inverter/nmos_iv.svg)

## Workflow

1. Keep active simulation files under `~/eda/designs` (mounted as `/foss/designs` inside the `opman` container).
2. Run Xschem and Ngspice inside the container to generate netlists, verify waveforms, and export SVG plots.
3. Copy curated schematics and exported plots into this repository; transient raw simulation outputs and scratch files stay excluded via `.gitignore`.

## Author

**Chiranjib Saikia** (`ronsaikia`)  
B.Tech Electrical Engineering, Assam Engineering College
EOF
