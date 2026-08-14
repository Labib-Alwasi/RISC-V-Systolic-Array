# Hardware Acceleration of Matrix Multiplication on FPGA for a RISC-V-Based System

**Dublin City University — School of Electronic Engineering**
**Masters in Engineering — EEN1095, August 2026**

**Student:** Labib Alwasi (A00096469) — labib.alwasi2@mail.dcu.ie
**Primary Supervisor:** Dr. Xiaojun Wang — xiaojun.wang@dcu.ie
**Second Assessor:** Dr. Sobia Jangsher — sobia.jangsher@dcu.ie
**EEN1095 Module Co-ordinator:** Dr. Mingming Liu — mingming.liu@dcu.ie

---

## Repository Structure

### `Demo/`
Proof that the project is functioning on submission. Contains a demo video (`.mp4`) and screenshots of the hardware block design and the Vitis workspace running the matrix multiplication live.

### `Results/`
Matrix multiplication results (`.txt`) for both the hardware implementation and the software baseline.

### `Sources/`
Split into two project folders containing the SystemVerilog and C code respectively. These contain everything needed to reproduce the project's results.

- **`MM_Project_AXI/`** — Vivado project: block design, design sources, simulation sources, and constraints.
- **`Systolic_array_Project/`** — Vitis project: the `main.c` application component for both the hardware-accelerated design and the software baseline. **The board support package must be regenerated from the exported bitstream, following the steps in Appendix D, before this project will build.**

The final snapshot of the Vivado and Vitis project workspace is available for download from the GitHub or Google Drive links below, and is accessible to the project supervisor, second assessor, and the EEN1095 module co-ordinator.

🔗 https://github.com/Labib-Alwasi/RISC-V-Systolic-Array
🔗 https://drive.google.com/drive/folders/19hA0ChezHQLUGqd38_k0cIL7yqph4fSO?usp=sharing 
#### Final Block Design
The completed Vivado block design integrating the MicroBlaze V core, the systolic array accelerator IP, and the AXI/AXI-Stream interconnect is shown below.

![Final block design]<img width="2550" height="604" alt="image" src="https://github.com/user-attachments/assets/4a7e9422-a001-411a-bc45-e8afdb21097b" />


### `Documents/`
All compulsory project portfolio documentation: a combined PDF of the conference paper with all appendices attached, plus a folder containing the conference paper and appendices separately.

### `README.md`
This file — contains all necessary links and follows the same structure as Appendix F of the project portfolio.
