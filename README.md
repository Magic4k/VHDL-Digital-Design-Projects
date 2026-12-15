# VHDL Digital Design & FPGA Projects

A collection of RTL modules and testbenches I wrote in **VHDL** during my second year of Computer & Systems Engineering at Helwan University. The repo moves from basic combinational arithmetic blocks up to clock dividers, a 4-bit counter, and a sensor-based traffic light FSM designed for a 48 MHz FPGA clock.

Every design below includes its source file, testbench (where applicable), and a hardware block or state diagram matching the actual VHDL ports and logic.

---

## 1. 4-Bit Ripple-Carry Adder / Subtractor
**Files:** `fulladder.vhd`, `fulladder4bit.vhd`, `fulladder4bit_tb.vhd`

Instead of hardcoding addition with `+`, this design builds a 1-bit full adder from boolean equations (`SUM = X XOR Y XOR C_IN`, `C_OUT = (X AND Y) OR (X AND C_IN) OR (Y AND C_IN)`) and chains four instances (`FA0` through `FA3`) structurally.

The neat part is how `C_IN` doubles as a mode selector:
- When `C_IN = '0'`, `B` passes straight through and the circuit computes `A + B`.
- When `C_IN = '1'`, `B` is bitwise-inverted (`not B`) and `C_IN` injects the `+1` needed for two's complement, turning the exact same hardware into a subtractor (`A - B`).

```mermaid
flowchart LR
    B["B(3:0)"] --> MUX{"C_IN = 1? (INV_B Mux)"}
    CIN["C_IN (0=Add, 1=Sub)"] --> MUX
    MUX -->|"INV_B(0)"| FA0["FA0 (Bit 0)"]
    MUX -->|"INV_B(1)"| FA1["FA1 (Bit 1)"]
    MUX -->|"INV_B(2)"| FA2["FA2 (Bit 2)"]
    MUX -->|"INV_B(3)"| FA3["FA3 (Bit 3)"]

    A0["A(0)"] --> FA0
    A1["A(1)"] --> FA1
    A2["A(2)"] --> FA2
    A3["A(3)"] --> FA3

    CIN --> FA0
    FA0 -->|"C(0)"| FA1
    FA1 -->|"C(1)"| FA2
    FA2 -->|"C(2)"| FA3

    FA0 --> S0["S(0)"]
    FA1 --> S1["S(1)"]
    FA2 --> S2["S(2)"]
    FA3 --> S3["S(3)"]
    FA3 --> COUT["C_OUT"]
```

---

## 2. 4-Bit Magnitude Comparator
**Files:** `bitcomparator.vhd`, `bitcomparator_tb.vhd`

A clean combinational comparator that takes two 4-bit vectors `A(3:0)` and `B(3:0)` and drives three mutually exclusive status flags (`less`, `equal`, `greater`). Useful as a building block for branching logic or threshold checks in larger datapaths.

```mermaid
flowchart LR
    A["A(3:0)"] --> CMP["4-Bit Magnitude Comparator (bitcomparator)"]
    B["B(3:0)"] --> CMP
    CMP -->|"A < B"| L["less"]
    CMP -->|"A = B"| E["equal"]
    CMP -->|"A > B"| G["greater"]
```

---

## 3. 4-Bit x 4-Bit Unsigned Multiplier
**Files:** `multi.vhd`, `multi_tb.vhd`

A combinational unsigned multiplier using `ieee.numeric_std`. It multiplies two 4-bit inputs (`0..15`) and outputs the full 8-bit product (`0..225`) without overflow truncation.

```mermaid
flowchart LR
    A["A(3:0) Unsigned 4-bit"] --> MUL["Unsigned Multiplier (multi)"]
    B["B(3:0) Unsigned 4-bit"] --> MUL
    MUL -->|"unsigned(A) * unsigned(B)"| R["result(7:0) 8-bit Product"]
```

---

## 4. Multi-Rate Clock Divider & 4-Bit Up-Counter
**Files:** `4 bit counter with 1 hz clk divider.vhd`, `fr_tb.vhd`

FPGA boards usually run at tens of megahertz, which is way too fast to see LEDs toggle with the human eye. This module (`entity fr`) scales a 48 MHz input clock down into three slower clock outputs using integer toggle counters:
- `clk_out_1`: toggles every `24,000,000` cycles (1 Hz)
- `clk_out_2`: toggles every `48,000,000` cycles (0.5 Hz)
- `clk_out_3`: toggles every `96,000,000` cycles (0.25 Hz)

Every time `count_2` hits its rollover threshold, the internal 4-bit register `count` increments by `1` (`0000` to `1111`), and an asynchronous `rst` resets all dividers and the counter back to zero.

```mermaid
flowchart LR
    CLK["clk (48 MHz)"] --> DIV["Clock Divider Process (entity fr)"]
    RST["rst (Async Reset)"] --> DIV

    DIV -->|"count_1 = 24M"| C1["clk_out_1 (1 Hz)"]
    DIV -->|"count_2 = 48M"| C2["clk_out_2 (0.5 Hz)"]
    DIV -->|"count_3 = 96M"| C3["clk_out_3 (0.25 Hz)"]
    DIV -->|"On count_2 rollover"| CNT["4-Bit Up-Counter (0000 to 1111)"]
    RST --> CNT
    CNT --> OUT["counter_output(3:0)"]
```

---

## 5. Sensor-Driven Traffic Light Controller (with 1 Hz Clock Divider)
**Files:** `traffic light with 1hz clk divider.vhdl`, `freq_divider.vhdl`

This is a 2-way intersection controller (`Road A` and `Road B`) built as a 13-state FSM (`state 0..12`) clocked by the internal 1 Hz divided clock (`tmp1`).

Instead of blindly switching on a fixed timer, the controller reads two road sensors (`Sa` and `Sb`):
- **Road A Green (`states 0..4`):** Stays green for 5 ticks while Road B is red.
- **Road A Hold (`state 5`):** Keeps Road A green until a car arrives on Road B (`Sb = '1'`).
- **Road A Yellow (`state 6`):** Transitions through yellow for 1 tick before switching.
- **Road B Green (`states 7..10`):** Gives Road B 4 ticks of green while Road A is red.
- **Road B Hold (`state 11`):** Stays green until a car arrives on Road A (`Sa = '1'`) or Road B clears (`Sb = '0'`).
- **Road B Yellow (`state 12`):** Transitions through yellow for 1 tick and returns to `state 0`.

```mermaid
stateDiagram-v2
    [*] --> S0_4: reset
    S0_4: States 0..4 (Road A GREEN, Road B RED)
    S5: State 5 Hold (Road A GREEN, Road B RED)
    S6: State 6 (Road A YELLOW, Road B RED)
    S7_10: States 7..10 (Road A RED, Road B GREEN)
    S11: State 11 Hold (Road A RED, Road B GREEN)
    S12: State 12 (Road A RED, Road B YELLOW)

    S0_4 --> S5: After 5 ticks (1 Hz)
    S5 --> S5: Sb = 0 (Wait)
    S5 --> S6: Sb = 1 (Car on Road B)
    S6 --> S7_10: Next 1 Hz tick
    S7_10 --> S11: After 4 ticks (1 Hz)
    S11 --> S11: Sa = 0 and Sb = 1
    S11 --> S12: Sa = 1 or Sb = 0
    S12 --> S0_4: Next 1 Hz tick
```

---

## How to Simulate
1. Open the `.vhd` / `.vhdl` files in **Intel Quartus**, **ModelSim / QuestaSim**, **Xilinx Vivado**, or **GHDL**.
2. Compile the target design unit alongside its matching testbench (`*_tb.vhd`).
3. Run behavioral simulation and inspect the waveforms (note: for the clock divider designs, you can temporarily reduce the `24000000` threshold in simulation to view faster transitions).
