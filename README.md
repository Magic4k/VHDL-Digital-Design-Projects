# VHDL Digital Design Projects (RTL & Testbenches)

Collection of synthesizable **VHDL** digital hardware modules and simulation testbenches built during Computer & Systems Engineering training (Intel Quartus / ModelSim).

## Modules Included
| Module | Source File(s) | Testbench | Description |
|---|---|---|---|
| **4-Bit Full Adder** | `fulladder.vhd`, `fulladder4bit.vhd` | `fulladder4bit_tb.vhd` | Structural 4-bit ripple-carry adder built from 1-bit full adder components |
| **Bit Comparator** | `bitcomparator.vhd` | `bitcomparator_tb.vhd` | Combinational comparator checking greater-than, equal, and less-than conditions |
| **Binary Multiplier** | `multi.vhd` | `multi_tb.vhd` | Digital multiplier module with simulation verification |
| **1 Hz Clock Divider & 4-Bit Counter** | `freq_divider.vhdl`, `4 bit counter with 1 hz clk divider.vhd` | `fr_tb.vhd` | Frequency divider generating a 1 Hz clock pulse driving a 4-bit counter |
| **Traffic Light Controller (FSM)** | `traffic light with 1hz clk divider.vhdl` | — | Finite State Machine traffic light controller synchronized with a 1 Hz clock divider |

## Tools Used
- **Language:** VHDL (IEEE `std_logic_1164`, `numeric_std`)
- **Synthesis & Simulation:** Intel Quartus Prime, ModelSim
