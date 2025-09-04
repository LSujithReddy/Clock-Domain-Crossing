# ⏱️ Clock Domain Crossing (CDC) – Synchronizer Design

This project demonstrates **Clock Domain Crossing (CDC)** concepts in digital design using **SystemVerilog**.  
It compares an **unsafe single-flop synchronizer** with a **safe two-flop synchronizer** to show how metastability can be avoided when transferring signals between asynchronous clock domains.

---

## 📊 Simulation Waveform

Below is the waveform from QuestaSim showing the difference:

- **`unsafe_sync`** (single-flop) may become metastable or glitchy.  
- **`safe_sync`** (two-flop) provides a stable and reliable transfer.  

![CDC Simulation](Screenshot%202025-09-04%20215321.png)

---

## 📂 Files Included
- `cdc.sv` → RTL module with unsafe (1-flop) and safe (2-flop) synchronizer.  
- `cdc_tb.sv` → Testbench with two asynchronous clocks (100 MHz & ~83 MHz) and stimulus.  
- `run.do` → QuestaSim script to compile and run simulation.  
- `Screenshot 2025-09-04 215321.png` → Waveform screenshot showing CDC results.  

---

## ⚡ How to Run
### Using QuestaSim
```bash
vsim -do run.do
