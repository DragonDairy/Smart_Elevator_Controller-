# Smart Elevator Controller – SystemVerilog Project

A fully designed and verified **Smart Elevator Controller** implemented using **SystemVerilog** RTL, with a **self-checking testbench**, **assertions**, and **functional coverage** to model real-world lift behavior.



---

##  Elevator System Overview

### Elevator System Block Diagram  
![alt text](image.png)



### Waveform Diagram  
![alt text](<WhatsApp Image 2026-02-06 at 2.05.05 PM.jpeg>)


---

##  Features Implemented

###  RTL Design  
Implements a **multi-floor elevator controller** supporting:

- Serves 5 floors (0–4)
- Handles floor requests (buttons inside lift)
- Supports movement direction (Up/Down)
- Automated door open/close logic
- Emergency stop handling
- Overload detection & door lock
- Intelligent next-floor selection
- FSM-based architecture
### Verification Components  
### Self-Checking Testbench
Stimulates:
- Random floor requests
- Emergency triggers
- Overload cases
- Continuous movement patterns

### SystemVerilog Assertions (SVA)
Covers:
- No movement when door is open
- Emergency forces immediate stop
- Overload prevents movement
- Illegal direction change detection
- Valid floor boundaries

### Functional Coverage
Captures:
- All visited floors
- All request patterns
- Movement directions
- Door states
- Emergency & overload events
- Cross coverage (floor × request × direction)
---

##  Tools Used
- **Synopsys VCS** – Compilation & Simulation    
- **VS Code** – Code editor
- **Platform** - EDA Playground
---
##  Simulation Instructions (Run using VCS)


### 1️ Compile
```bash
vcs -sverilog elevator.sv elevator_tb.sv assertions.sv coverage.sv -o simv
```


### 2️ Run Simulation
```bash
./simv
```


---

##  What I Learned from This Project
- Designing finite state machines (FSM) using SystemVerilog
- Building structured RTL + Testbench architecture
- Writing SystemVerilog Assertions (SVA)
- Creating functional coverage models
- Debugging complex behavior using waveforms
- Following industry-style verification methodology
- Maintaining professional GitHub repositories


---

##  Author
**Gopika N**  
Aspiring VLSI Verification Engineer 





