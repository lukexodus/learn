## 4-20 mA Current Loop Standard


### Overview

The **4-20 mA current loop** is the dominant analog signaling standard in process automation. A transmitter encodes a measured variable (pressure, temperature, level, flow, position) as a DC current between 4 mA and 20 mA flowing through a series loop. A receiver (PLC analog input, DCS card, indicator, recorder) converts that current to a voltage across a precision resistor and scales it to engineering units. The same loop can also carry a controller output to an actuator such as a control valve positioner or variable frequency drive.

Current is the same at every point in a series circuit, so wire resistance, connector resistance, and moderate noise pickup do not change the signal the way they would for a voltage signal. This is why 4-20 mA works reliably over hundreds of meters of ordinary twisted pair in electrically noisy plants.

The standard is defined in practice by ISA-50.00.01 (formerly ISA-S50.1) and IEC 60381-1, with related loop conventions in NAMUR NE43 for fault signaling. [Unverified] Exact clause numbering and current revision status should be confirmed against the published standards.

**Key Points**

- The signal is a current, so it is immune to wire-resistance voltage drop within the transmitter's compliance limit.
- 4 mA represents 0% of the measured range and 20 mA represents 100%. The "live zero" at 4 mA distinguishes a valid 0% reading from a broken wire (0 mA).
- Loops are classified as 2-wire (loop-powered), 3-wire, or 4-wire (externally powered transmitter) depending on how the transmitter is powered.
- The maximum loop resistance is bounded by supply voltage and transmitter minimum operating voltage.
- HART digital communication can be superimposed on the same analog signal.

---

### Part 1: Signal Definition

#### Live Zero

A signal that starts at 0 mA cannot tell "measurement is at 0%" from "the wire is cut" or "the transmitter has failed." Starting the range at 4 mA solves this: any reading below about 3.6 mA indicates a fault. The 4 mA floor also provides the operating current for a 2-wire transmitter's own electronics.

#### Scaling Equations

For a transmitter ranged from $PV_{min}$ to $PV_{max}$ with loop current $I$ in mA:

$$PV = PV_{min} + \frac{I - 4}{16}\,(PV_{max} - PV_{min})$$

Inversely, the current produced for a process value:

$$I = 4 + 16\cdot\frac{PV - PV_{min}}{PV_{max} - PV_{min}}$$

The percentage of span is:

$$\%\,\text{span} = \frac{I - 4}{16}\times 100$$

**Example: 0 to 10 bar pressure transmitter**

| Pressure (bar) | % Span | Current (mA) |
| --- | --- | --- |
| 0 | 0% | 4.00 |
| 2.5 | 25% | 8.00 |
| 5 | 50% | 12.00 |
| 7.5 | 75% | 16.00 |
| 10 | 100% | 20.00 |

**Example: converting current to engineering units in Python**

```python
def ma_to_eng(i_ma: float, lo: float, hi: float) -> float:
    return lo + (i_ma - 4.0) / 16.0 * (hi - lo)

def eng_to_ma(pv: float, lo: float, hi: float) -> float:
    return 4.0 + 16.0 * (pv - lo) / (hi - lo)

print(ma_to_eng(12.0, 0, 10))      # 5.0
print(ma_to_eng(7.2, 0, 10))       # 2.0
print(eng_to_ma(7.5, 0, 10))       # 16.0
```

**Output**



```
5.0
2.0
16.0
```

#### Voltage Conversion at the Receiver

The receiver places a sense resistor $R_s$ in the loop and measures the voltage:

$$V = I \cdot R_s$$

A 250 Ω resistor converts 4 to 20 mA into 1 to 5 V. A 500 Ω resistor gives 2 to 10 V. A 100 Ω resistor gives 0.4 to 2 V.

| $R_s$ | Voltage at 4 mA | Voltage at 20 mA |
| --- | --- | --- |
| 100 Ω | 0.4 V | 2.0 V |
| 250 Ω | 1.0 V | 5.0 V |
| 500 Ω | 2.0 V | 10.0 V |

#### Out-of-Range and Fault Signaling (NAMUR NE43)

NAMUR NE43 defines standard current levels outside the 4-20 mA measurement range so that a receiver can distinguish over-range or failure conditions.

| Current | Meaning |
| --- | --- |
| < 3.6 mA | Failure (downscale) |
| 3.6 to 3.8 mA | Under-range warning |
| 3.8 to 20.5 mA | Valid measurement range |
| 20.5 to 21.0 mA | Over-range warning |
| > 21.0 mA | Failure (upscale) |

Transmitters are commonly configured with a failure direction: **downscale** (about 3.6 mA or lower) or **upscale** (about 21 mA or higher). The choice depends on which direction is the safe state for the process. A tank-level loop feeding a high-level trip might select upscale, for example. Some devices use 3.75 mA and 21.75 mA as configurable alarm currents. [Unverified] Default alarm values differ by manufacturer, so consult the device manual.

**Example: classifying a raw current reading**

```python
def classify(i_ma: float) -> str:
    if i_ma < 3.6:   return "FAULT: downscale / open loop"
    if i_ma < 3.8:   return "WARN: under-range"
    if i_ma <= 20.5: return "OK"
    if i_ma <= 21.0: return "WARN: over-range"
    return "FAULT: upscale"

for x in (0.0, 3.7, 4.0, 12.0, 20.2, 21.5):
    print(f"{x:5.1f} mA -> {classify(x)}")
```

**Output**



```
  0.0 mA -> FAULT: downscale / open loop
  3.7 mA -> WARN: under-range
  4.0 mA -> OK
 12.0 mA -> OK
 20.2 mA -> OK
 21.5 mA -> FAULT: upscale
```

---

### Part 2: Loop Topologies

#### Components of a Loop

| Component | Role |
| --- | --- |
| Transmitter | Converts a sensor signal to a controlled current |
| Power supply | Typically 24 VDC (range roughly 12 to 36 VDC by design) |
| Receiver / input | Sense resistor and ADC (PLC, DCS, indicator, recorder) |
| Wiring | Twisted, shielded pair |
| Optional devices | Barriers, isolators, surge protectors, loop indicators, HART modems |

#### 2-Wire (Loop-Powered) Transmitter

The transmitter draws its operating power from the same two conductors that carry the signal. Its electronics run on less than 4 mA, and it regulates the total loop current to represent the measurement. This is the most common configuration and the one associated with intrinsically safe installations.

```mermaid
flowchart LR
    PS["+24 V DC Supply"] --> TX["2-Wire Transmitter<br/>(regulates loop current)"]
    TX --> RX["Receiver / Sense Resistor<br/>(PLC AI, 250 ohm)"]
    RX --> PSN["Supply Return (0 V)"]
```

Loop current path: supply positive, through the transmitter, through the receiver's sense resistor, and back to supply negative.

#### 3-Wire Transmitter

Separate conductors supply power (+V and common), and the signal current returns through the common wire. Power and signal share the common return. Less common today; it can be sensitive to shared-return ground offsets.

#### 4-Wire (Externally Powered) Transmitter

Two conductors supply power and two carry the 4-20 mA output. The output may be **active** (the transmitter sources loop current from its own supply) or **passive** (the transmitter sinks current and needs an external loop supply). Used for devices with higher power demand such as magnetic flowmeters, analyzers, and some radar level devices.

| Topology | Powered from | Signal wires | Typical use |
| --- | --- | --- | --- |
| 2-wire | Loop | 2 | Pressure, temperature, basic level |
| 3-wire | Separate +V, common return | 3 | Some analytical and older devices |
| 4-wire active | Own supply, sources current | 2 (plus 2 power) | Flow, analyzers |
| 4-wire passive | Own supply, needs loop supply | 2 (plus 2 power) | Devices with isolated outputs |

#### Source Versus Sink Input Modules

An analog input can be **active** (the module supplies loop power, and a 2-wire transmitter connects to it directly) or **passive** (the module only measures current, and an external supply must power the loop). Connecting an active output to an active input, or a passive output to a passive input, gives no current flow. Matching source and sink roles is a leading cause of "dead loop" faults.

---

### Part 3: Loop Power Budget

The loop must supply enough voltage to run the transmitter at its minimum operating voltage while driving the current through the total series resistance.

$$V_{supply} \ge V_{tx,min} + I_{max}\cdot R_{loop}$$

so the maximum permissible loop resistance is:

$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

where $R_{loop}$ is the sum of the receiver sense resistor, cable resistance, and any intermediate devices (barriers, isolators, indicators, HART resistor), and $I_{max}$ is taken as 20 mA, or 21 to 22 mA when alarm currents are considered.

**Worked example.** A 24 V supply, a transmitter minimum operating voltage of 10.5 V, and a 22 mA worst-case current:

$$R_{loop,max} = \frac{24 - 10.5}{0.022} \approx 614\ \Omega$$

Budget: 250 Ω receiver, 2 x 100 m of 1.5 mm² copper (about 2 x 1.4 Ω ≈ 2.8 Ω), a 100 Ω barrier or isolator drop. Total is about 353 Ω, which is under 614 Ω, so the loop has margin.

**Cable resistance** is approximately:

$$R_{cable} = \rho\,\frac{2L}{A}$$

with copper $\rho \approx 0.0175\ \Omega\cdot\text{mm}^2/\text{m}$, one-way length $L$ in meters, and conductor cross-section $A$ in mm². The factor of 2 covers both conductors.

**Example: loop budget calculator**

```python
def loop_budget(v_supply, v_tx_min, i_max_ma, r_receiver, r_extra, length_m, area_mm2):
    rho = 0.0175  # ohm*mm^2/m, copper near 20 C
    r_cable = rho * 2 * length_m / area_mm2
    r_total = r_receiver + r_extra + r_cable
    r_max = (v_supply - v_tx_min) / (i_max_ma / 1000.0)
    return r_cable, r_total, r_max, r_total <= r_max

rc, rt, rm, ok = loop_budget(24, 10.5, 22, 250, 100, 100, 1.5)
print(f"Cable: {rc:.2f} ohm, Total: {rt:.1f} ohm, Max: {rm:.1f} ohm, OK: {ok}")
```

**Output**



```
Cable: 2.33 ohm, Total: 352.3 ohm, Max: 613.6 ohm, OK: True
```

The cable resistance is 2.33 Ω for a 100 m one-way run at 1.5 mm² (the earlier 2.8 Ω figure was a rounded estimate). Copper resistance also rises with temperature (roughly 0.4% per °C), so use worst-case operating temperature for long runs.

---

### Part 4: Accuracy, Resolution, and Error Sources

#### Resolution of the Analog Input

For an ADC with $n$ bits spanning the 16 mA measurement span:

$$\text{LSB} = \frac{16\ \text{mA}}{2^{n}}$$

A 12-bit input gives about 3.9 µA per count (0.024% of span), and a 16-bit input gives about 0.24 µA per count. Many PLC modules map 4-20 mA to a raw integer range such as 0 to 27648 (common on some platforms) or 0 to 32767, depending on the vendor.

#### Common Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Sense resistor tolerance and temperature drift | Gain error | Use 0.1% or better, low-drift resistors |
| Transmitter calibration drift | Offset and span error | Scheduled calibration |
| Leakage currents from moisture or damaged insulation | Current diverted from the loop | Proper sealing, insulation checks |
| Ground loops | Offset or noise in non-isolated systems | Isolators, single-point grounding |
| Electromagnetic interference | Induced noise (reduced by twisted pair and shielding) | Shielded twisted pair, routing away from power cables |
| Supply voltage sag | Loop current can no longer be regulated | Check the loop budget |
| Input filtering and update rate | Delay and averaging of the signal | Configure module filter deliberately |

The measurement uncertainty budget combines independent contributions by root-sum-square:

$$u_{total} = \sqrt{u_{tx}^2 + u_{res}^2 + u_{adc}^2 + u_{other}^2}$$

**Example.** A transmitter with 0.075% span accuracy, a resistor contributing 0.1%, and an ADC contributing 0.05% give:

$$u_{total} = \sqrt{0.075^2 + 0.1^2 + 0.05^2} \approx 0.135\%\ \text{of span}$$



---

### Part 5: Wiring, Grounding, and Shielding

- Use **twisted, shielded pair** cable. Twisting cancels magnetic pickup, and the shield addresses capacitive coupling.
- Ground the shield at **one end only** (typically at the receiver or control-room side) to avoid ground loop currents in most industrial practice. Follow the site's grounding standard, which may specify otherwise.
- Ground the loop at a **single point**, commonly at the negative side of the supply or the receiver. Multiple ground connections produce ground loops and can shunt current.
- Separate analog signal cables from AC power and motor cables, and cross them at right angles when necessary.
- Use loop-powered isolators or signal conditioners when connecting devices with different ground references.
- Fit surge protectors in long outdoor runs.
- Keep polarity consistent and label every conductor.

```mermaid
flowchart LR
    A["Field: 2-Wire Transmitter"] -- "twisted shielded pair" --> B["Marshalling Cabinet<br/>(terminals, surge protection)"]
    B --> C["Isolator / Barrier<br/>(optional)"]
    C --> D["PLC Analog Input<br/>250 ohm sense"]
    E["24 V Supply"] --> C
    S["Shield: grounded<br/>at one end only"] -.-> D
```

---

### Part 6: Intrinsic Safety and Isolation

Because a 2-wire loop operates at low power, it is well suited to hazardous areas using **intrinsic safety (IS)**, where the energy available in the field wiring is limited below ignition thresholds.

| Device | Function |
| --- | --- |
| Zener barrier | Limits voltage and current into the hazardous area, requires a good safety ground |
| Galvanic isolator (IS interface) | Provides isolation and energy limiting without a dedicated safety ground |
| Signal isolator | Breaks ground loops, converts or repeats signals between systems |

Design considerations:

- Barriers and isolators add series resistance and voltage drop, so include them in the loop budget.
- The cable's capacitance and inductance must stay within the entity parameters of the IS certification.
- Certification, marking, and installation must follow the applicable local hazardous-area standards (for example IEC 60079 series, or NEC and CEC in North America). [Unverified] Confirm the applicable edition and local requirements with the authority having jurisdiction.

---

### Part 7: HART Communication over 4-20 mA

The **HART** (Highway Addressable Remote Transducer) protocol superimposes a digital signal on the 4-20 mA analog current using **Frequency Shift Keying (FSK)** based on the Bell 202 standard.

| Parameter | Value |
| --- | --- |
| Logic 1 (mark) | 1200 Hz |
| Logic 0 (space) | 2200 Hz |
| Signal amplitude | About ±0.5 mA around the loop current |
| Data rate | 1200 bit/s |
| Effect on analog signal | Averages to zero, so the DC current is unaffected |

Because the FSK waveform is symmetric around the DC level, the analog signal is preserved while digital data (device status, diagnostics, configuration, secondary variables) travels on the same wires.

Loop requirements for HART:

- A minimum loop resistance is required, commonly cited as about 230 to 250 Ω, so that the FSK signal produces a detectable voltage. [Unverified] Check the HART physical layer specification for exact limits.
- Avoid filters or isolators that remove the 1200 to 2200 Hz band.
- **Multidrop mode** fixes the analog current at 4 mA per device and lets several devices share one pair using digital polling addresses. It gives up the analog signal.

**Example: HART signaling levels and time per bit**

At 1200 bit/s each bit lasts:

$$T_{bit} = \frac{1}{1200} \approx 833\ \mu\text{s}$$



---

### Part 8: Interfacing with PLCs and Software

#### Input Module Configuration

- Select **current** mode (not voltage) on the channel. A channel set for voltage while wired to a 4-20 mA source will produce wrong or unstable readings.
- Choose the range: 4-20 mA (with live zero) versus 0-20 mA.
- Configure **open-wire (wire-break) detection** and underrange alarms. Many modules flag a value below about 3.6 mA.
- Set input filtering according to process dynamics.
- Verify the module's input resistance and whether the module powers the loop (active) or expects an external supply (passive).

#### Scaling in a Controller

Vendors map current to an integer count $N$ over a raw range, and scaling in the program converts counts to engineering units:

$$PV = PV_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(PV_{max} - PV_{min})$$

**Example: scaling a raw count (0 to 27648 mapped to 4-20 mA) to a 0 to 150 °C range**

```python
def scale_counts(n, n_min, n_max, lo, hi):
    return lo + (n - n_min) / (n_max - n_min) * (hi - lo)

print(scale_counts(13824, 0, 27648, 0.0, 150.0))  # mid-scale
print(scale_counts(0, 0, 27648, 0.0, 150.0))
print(scale_counts(27648, 0, 27648, 0.0, 150.0))
```

**Output**



```
75.0
0.0
150.0
```

The raw count range and the meaning of counts below 0 (for underrange) depend on the specific controller and module. Consult the module documentation.

#### Analog Outputs to Actuators

A controller analog output drives a positioner, a current-to-pressure (I/P) converter, or a drive. The output module must be able to drive the actuator's input resistance plus wiring within its rated compliance voltage. Spans and failure behavior (hold last, go to a defined value, or go to 0 mA) should be configured deliberately for safety.

#### Software Reading of a 4-20 mA Signal over a Data Acquisition Interface

```python
# Conceptual example: a DAQ that reports voltage across a 250 ohm sense resistor
def voltage_to_ma(v, r_sense=250.0):
    return v / r_sense * 1000.0

def voltage_to_percent(v, r_sense=250.0):
    i = voltage_to_ma(v, r_sense)
    return (i - 4.0) / 16.0 * 100.0

for v in (1.0, 3.0, 5.0, 0.2):
    print(f"{v:4.2f} V -> {voltage_to_ma(v):5.2f} mA -> {voltage_to_percent(v):6.1f} %")
```

**Output**



```
1.00 V ->  4.00 mA ->    0.0 %
3.00 V -> 12.00 mA ->   50.0 %
5.00 V -> 20.00 mA ->  100.0 %
0.20 V ->  0.80 mA ->  -20.0 %
```

The last line shows a reading well below live zero, which the application should treat as a wire break or failed transmitter rather than a valid negative process value.

---

### Part 9: Testing and Calibration

#### Tools

| Tool | Use |
| --- | --- |
| Digital multimeter (mA range) | Measures loop current when placed in series (loop must be opened) |
| Clamp-style DC mA meter | Non-intrusive measurement on some models |
| Loop calibrator (source/simulate/measure) | Simulates a transmitter, sources current to test an input, or measures current |
| HART communicator or software | Reads and configures digital parameters and trims |
| Test diode or test jack (fitted in some loops) | Allows a meter connection without breaking the loop |

**Loop test with a multimeter.** Set the meter to the mA range and connect it in series, breaking the loop. Never connect a meter set to a current range across a voltage source, because the low input resistance can blow the meter's fuse or damage the supply.

#### Calibration Procedure (5-Point Check)

1. Isolate the loop from the process or place the control system in manual/bypass as required by procedure.
2. Apply a known reference input to the transmitter at 0%, 25%, 50%, 75%, and 100% of span (for example with a pressure calibrator).
3. Record the loop current at each point.
4. Compare with the ideal currents 4, 8, 12, 16, and 20 mA and compute the error.
5. Trim zero and span if the error exceeds tolerance, then repeat the check on descending points to reveal hysteresis.
6. Verify the reading at the control system input as well.

The error at each point, as a percentage of span:

$$e\% = \frac{I_{measured} - I_{ideal}}{16}\times 100$$

**Example: a 12.05 mA reading at the 50% point**

$$e\% = \frac{12.05 - 12.00}{16}\times 100 \approx 0.31\%\ \text{of span}$$

#### Simulating Signals for Input Checks

A loop calibrator in **source** mode drives a chosen current into the receiver. Stepping 4, 8, 12, 16, 20 mA verifies scaling in the receiver and downstream software. In **simulate** mode the calibrator acts like a transmitter on a loop powered by an external supply.

---

### Part 10: Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Reads 0 mA | Open circuit, blown fuse, no supply, or source/sink mismatch | Check supply voltage, continuity, fuses, and module type (active or passive) |
| Reads about 3.6 mA or lower | Transmitter failure (downscale alarm), sensor fault, or wiring fault | Read transmitter diagnostics (HART), inspect sensor |
| Reads about 21 mA or higher | Transmitter upscale alarm, sensor fault, or short in the loop | Check transmitter diagnostics |
| Reads a fixed value that does not respond | Transmitter in fixed-current (loop test) mode or multidrop mode | Check HART status and exit test mode |
| Reading noisy | Poor shielding, shared grounds, induced noise | Check shield termination, cable routing, and grounding |
| Reading low near full scale | Insufficient loop voltage (compliance exceeded) | Recalculate the loop budget, measure the voltage at the transmitter terminals |
| Reading offset by a constant | Zero shift, wrong range configuration | Verify range settings on both ends and recalibrate |
| Intermittent readings | Loose terminal, corroded connection, moisture | Inspect terminations and enclosures |
| Value off by a constant ratio | Wrong sense resistor value or wrong scaling | Verify resistor and module configuration |
| Different values at transmitter display and controller | Wrong range, scaling, or damping in one of the devices | Compare configured ranges and damping on both ends |
| Ground fault indication | Shield or conductor touching ground at a second point | Disconnect at the marshalling cabinet and test insulation |

**Voltage checks along the loop.** With the loop running, measure the voltage at the transmitter terminals. If it is below the transmitter's minimum operating voltage (commonly around 10 to 12 V, depending on the model), the loop budget is exceeded or the supply is sagging.

**Sense resistor check.** With power removed and the receiver disconnected from the loop, measure the input resistance across the sense resistor terminals. It should match the design value (for example 250 Ω). [Inference] A significantly different value can indicate a failed or wrongly selected input.

---

### Part 11: Advantages, Limitations, and Alternatives

| Advantages | Limitations |
| --- | --- |
| Noise immunity over long distances | Only one measured value per loop (unless HART digital is used) |
| Live zero enables fault detection | Slow compared with modern digital buses |
| Simple, low-cost wiring, and loop power in a 2-wire design | Each loop needs its own wiring and input channel |
| Wide device support and long field history | Limited diagnostic information without HART |
| Suitable for intrinsically safe installations | Accuracy tied to calibration and analog conversion |
| Easy to test with a multimeter or a calibrator | Ground loops in non-isolated systems |

Alternatives and companions include 0-10 V signaling (short runs, higher noise susceptibility), 1-5 V (the voltage form derived across a 250 Ω resistor), HART (digital overlay), and fieldbus technologies such as FOUNDATION Fieldbus, PROFIBUS PA, and IO-Link or Ethernet-APL for new installations, all of which carry richer digital data on shared media.

---

### Part 12: Design and Commissioning Checklist

1. Define the measurement range and choose the transmitter and its failure direction (downscale or upscale) in line with the safe state of the process.
2. Select the topology (2-wire, 3-wire, or 4-wire) and confirm active versus passive matching between output and input.
3. Calculate the loop power budget using worst-case supply voltage, worst-case current, and cable resistance at maximum temperature.
4. Select cable (twisted shielded pair) and plan shield grounding at a single point.
5. Add isolators, barriers, or surge protection as the installation requires.
6. Configure the input channel for current mode, range, filtering, and wire-break detection.
7. Perform a loop check at 0%, 50%, and 100% with a calibrator, and a full five-point calibration where required.
8. Verify scaling and engineering units at the control system and the operator display.
9. Test failure behavior: open the loop and short the loop, and confirm that alarms and safe states operate.
10. Document ranges, tag numbers, terminal numbers, and calibration results.

---

### Conclusion

The 4-20 mA current loop remains a foundational interface because it combines simple physics with practical robustness: a series current that is independent of wire resistance, a live zero that makes broken wires detectable, and a topology that can power the transmitter and carry the signal on one twisted pair. Reliable installations depend on correct scaling arithmetic, an honest loop power budget, proper source and sink matching, clean grounding and shielding practice, and calibration and fault-handling that follow NAMUR NE43 conventions. With HART overlaid, the same loop also delivers diagnostics and configuration, which is one reason it persists alongside newer digital fieldbus and Ethernet-based technologies.

**Related Topics**

- HART protocol layers, commands, and device descriptions
- NAMUR NE43 and NE107 diagnostic signaling
- Intrinsic safety concepts, barriers, and galvanic isolators
- 0-10 V, 1-5 V, and other analog signal standards
- Analog input module architecture, ADC types, and filtering
- Grounding, shielding, and EMC practices for instrumentation cabling
- Transmitter calibration, trim procedures, and uncertainty analysis
- Wireless HART and WirelessHART gateways
- Migration paths from analog loops to digital fieldbus and Ethernet-APL