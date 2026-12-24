## Analog Input and Output Modules


### Overview

**Analog I/O modules** connect a PLC to continuously varying physical quantities such as temperature, pressure, flow, level, speed, position, and valve or drive commands. Where a discrete module knows only ON or OFF, an analog module measures or produces a value anywhere within a range.

- An **analog input (AI) module** conditions a field signal (a current, a voltage, or a sensor's resistance or millivolt output), converts it to a digital number with an **analog-to-digital converter (ADC)**, and places that number in the PLC's input image for the program to scale and use.
- An **analog output (AO) module** takes a digital number written by the program, converts it with a **digital-to-analog converter (DAC)**, and drives a current or voltage to a field device such as a control valve positioner, a variable frequency drive speed reference, or a panel meter.

The PLC never handles "4 to 20 mA" or "0 to 10 V" directly. It handles integers (counts). Correct use of analog modules depends on understanding how physical units map to counts and back, and on the electrical details that decide whether the measurement is accurate.

**Key Points**

- Analog modules perform **signal conditioning, isolation, conversion (ADC or DAC), filtering, and scaling support**.
- Signal type (current, voltage, RTD, thermocouple), wiring style (2-wire, 3-wire, 4-wire, single-ended, differential), resolution, accuracy, and update time drive selection.
- Most analog problems come from **loop power, grounding, noise, scaling errors, or configuration mismatches**, not from the module itself.

---

### Analog Signal Path

```mermaid
flowchart LR
    subgraph Field["Field"]
        TX[Transmitter / Sensor]
        FE[Final Control Element: valve, VFD]
    end
    subgraph AI["Analog Input Module"]
        AC[Signal Conditioning: shunt, divider, filter]
        MUX[Multiplexer or per-channel path]
        ADC[ADC]
        AISO[Isolation]
    end
    subgraph AO["Analog Output Module"]
        AOISO[Isolation]
        DAC[DAC]
        DRV[Output Driver: current or voltage]
    end
    subgraph CPU["Backplane and CPU"]
        IMG[Input / Output Image Tables]
        PRG[Program: scaling, PID, alarms]
    end
    TX --> AC --> MUX --> ADC --> AISO --> IMG --> PRG
    PRG --> IMG --> AOISO --> DAC --> DRV --> FE
```

---

### Analog Input Modules

**Common input signal types**

| Signal type | Typical ranges | Typical sources |
| --- | --- | --- |
| Current loop | 4–20 mA, 0–20 mA | Process transmitters (pressure, flow, level, temperature) |
| Voltage | 0–10 V, ±10 V, 0–5 V, 1–5 V, ±5 V | Analog sensors, potentiometers, drives' analog feedback |
| Thermocouple | Millivolt-level signals from types such as J, K, T, E, N, R, S, B | Direct temperature sensing |
| RTD | Resistance sensing such as Pt100, Pt1000, Ni120 | Precision temperature sensing |
| Resistance / potentiometer | Ohm-level or ratiometric | Position and level sensors |
| Strain gauge / load cell | Millivolt-per-volt bridge signals | Weighing and force (often on dedicated modules) |

Some modules accept several signal types per channel, selected by **jumpers, DIP switches, or software configuration**. Others are dedicated to one type (a thermocouple module, for example). A mismatch between the configured type and the connected device is a frequent cause of wrong readings.

**Why 4–20 mA is widely preferred**

- The **live zero** at 4 mA distinguishes a valid zero-level process value from a broken wire (0 mA), so an open circuit can be detected as an out-of-range fault.
- Current signals are largely immune to **voltage drop** over long cable runs, since the current is the same everywhere in a series loop.
- Current loops tolerate **electrical noise** better than low-level voltage signals.
- The loop can also power the transmitter itself (a **two-wire loop-powered transmitter**).

**Transmitter wiring styles (4–20 mA)**

| Style | Description | Power source |
| --- | --- | --- |
| **2-wire (loop-powered)** | Transmitter draws its power from the same two wires that carry the signal | The loop supply (often provided by the input module or an external 24 VDC supply) |
| **3-wire** | Separate supply wire, with the signal sharing a common return with the supply | External supply |
| **4-wire (externally powered)** | Separate power pair and separate signal pair | External supply for the transmitter, with the module only receiving the signal |

```mermaid
flowchart TD
    subgraph TwoWire["2-Wire Loop-Powered"]
        L1[+24 V Loop Supply] --> T2[Transmitter] --> R2[Module input shunt] --> C2[0 V]
    end
    subgraph FourWire["4-Wire Externally Powered"]
        PS[Transmitter power +/-] --> T4[Transmitter]
        T4 --> S4[Signal + / - to module input, no loop power from module]
    end
```

The module's datasheet and the transmitter's datasheet must agree on **who supplies loop power**. If the module does not provide loop power (a passive input) and a loop-powered transmitter is connected, an external supply must be added in series. Getting this wrong is one of the most common commissioning errors.

**Single-ended vs. differential inputs**

- **Single-ended:** each channel is measured against a shared common reference. It is economical and supports high channel counts, but is more exposed to noise and ground potential differences.
- **Differential:** each channel is measured between two dedicated terminals, rejecting **common-mode noise** picked up equally on both wires. It is preferred for low-level signals, long runs, and noisy environments.
- **Isolated channels:** each channel (or group) is electrically isolated from the others and from the backplane, which prevents ground loops between devices at different potentials.

**Converting counts to engineering units (input scaling)**

The module returns an integer, often in one of these forms (vendor-specific): raw counts across the full range, scaled counts (for example 0 to 32,000 or 0 to 16,383 for a range), or engineering units directly, depending on the module's configuration.

For a linear signal, with raw range $[R_{min}, R_{max}]$ and engineering range $[E_{min}, E_{max}]$:

$$E = E_{min} + \frac{(R - R_{min})}{(R_{max} - R_{min})} \times (E_{max} - E_{min})$$

**Example: Scaling a 4–20 mA pressure transmitter**

A transmitter outputs 4 mA at 0 bar and 20 mA at 10 bar. The module is configured for 4–20 mA and reports 0 to 32,000 counts, where 0 counts corresponds to 4 mA and 32,000 counts corresponds to 20 mA (an illustrative convention, since counts-to-current mapping differs by module and setting). The module returns 12,000 counts.

$$E = 0 + \frac{12{,}000 - 0}{32{,}000 - 0} \times (10 - 0) = 3.75\ \text{bar}$$

Corresponding loop current:

$$I = 4 + \frac{12{,}000}{32{,}000} \times 16 = 10\ \text{mA}$$

Always take the exact counts-to-signal mapping from the module documentation, because some modules use a different count range or represent underrange and overrange differently.

**Resolution and accuracy**

**Resolution** is the smallest change the converter can represent, determined by its bit depth $n$:

$$\text{LSB} = \frac{\text{Full-scale span}}{2^n}$$

**Example:** a 12-bit input over a 0–10 V span:

$$\text{LSB} = \frac{10\ \text{V}}{2^{12}} = \frac{10}{4096} \approx 2.44\ \text{mV}$$

A 16-bit input over the same span gives roughly $10/65{,}536 \approx 0.153$ mV per count.

**Resolution is not accuracy.** Total accuracy also includes offset error, gain error, nonlinearity, temperature drift, and noise, so a high-resolution module is not necessarily a more accurate one. Datasheets normally state accuracy as a percentage of full scale (or of reading) at 25 °C, with a temperature coefficient.

**Speed and filtering**

| Concept | Meaning |
| --- | --- |
| Conversion time | Time for one ADC conversion |
| Module update time | Time to refresh all enabled channels (often the per-channel time multiplied by the number of enabled channels, when the module multiplexes one ADC) |
| Digital filter | Averages or smooths readings to reject noise, at the cost of slower response |
| Notch (power-line) filter | Rejects 50/60 Hz interference, commonly offered as selectable settings on thermocouple and precision modules |
| Channel enable/disable | Disabling unused channels can shorten the update time on multiplexed modules |

Slower, heavily filtered settings suit slow processes such as temperature. Faster settings suit fast loops such as pressure or motion, at the cost of more noise. [Inference] Typical loop dynamics, and therefore the acceptable filter setting, depend heavily on the process, so tune the filter against the loop's response requirement.

**Input impedance and loading**

- **Current inputs** present a low impedance (commonly a precision shunt resistor of a few hundred ohms or less), and the loop must be able to drive its total series resistance, including cable and any other devices, at 20 mA.
- **Voltage inputs** present a high impedance (commonly hundreds of kilohms to megohms) so they load the source lightly.

The **loop compliance check** ensures the supply can drive the full loop:

$$V_{supply} \geq V_{transmitter,min} + I_{max} \times R_{loop}$$

where $R_{loop}$ is the total series resistance (module shunt, wiring, and any indicators or isolators in the loop), and $I_{max}$ is the full-scale current (20 mA, or a higher alarm current such as 21 to 23 mA where fault signaling applies).

**Example: Loop compliance**

A loop-powered transmitter needs at least 12 V at its terminals. The module shunt is 250 Ω, and cable resistance is 30 Ω. At 20 mA:

$$V_{required} = 12 + 0.020 \times (250 + 30) = 12 + 5.6 = 17.6\ \text{V}$$

A 24 VDC loop supply therefore has margin. The values are illustrative, so use the real transmitter and module datasheets.

**Temperature input modules**

**Thermocouple modules**

- Measure very small voltages (millivolts) produced at the junction of two dissimilar metals.
- Require **cold-junction compensation (CJC)**, since the thermocouple output depends on the temperature difference between the measuring junction and the reference junction where the wires meet the module terminals. The module measures the terminal temperature (usually with a built-in sensor) and compensates for it.
- Require thermocouple-grade **extension wire** of matching type. Using ordinary copper wire introduces additional junctions and errors.
- Are prone to **noise pickup** and benefit from shielded twisted-pair wiring and appropriate filter settings.
- Commonly offer **burnout (open-thermocouple) detection**, which drives the reading to a known upscale or downscale value on a broken wire.

**RTD modules**

- Measure resistance that changes with temperature. A Pt100 element has 100 Ω at 0 °C and rises by roughly 0.385 Ω per °C (for the common European curve, α = 0.00385).
- Wiring configuration affects accuracy:

| Wiring | Lead-resistance error | Notes |
| --- | --- | --- |
| 2-wire | Not compensated | Lead resistance adds directly to the reading. Acceptable only for short runs or low accuracy needs |
| 3-wire | Largely compensated, assuming matched leads | Most common industrial choice |
| 4-wire | Fully compensated | Highest accuracy, used for precision measurements |

- Provide an **excitation current** through the element. Excessive excitation causes self-heating, which shows up as a reading error, so the module limits it to small values.

**Linearization**

Thermocouples and RTDs are not perfectly linear. Dedicated temperature modules apply the standard linearization tables or polynomial approximations internally (for example, per IEC 60751 for platinum RTDs, and per standard tables for thermocouples) and report values in engineering units such as tenths of a degree. Generic voltage or current modules do not, so linearization must be done in the program if such a signal is wired to them.

---

### Analog Output Modules

**Common output signal types**

| Signal type | Typical ranges | Typical loads |
| --- | --- | --- |
| Current | 4–20 mA, 0–20 mA | Valve positioners, I/P converters, chart recorders, some drives |
| Voltage | 0–10 V, ±10 V, 0–5 V | Drive speed references, analog meters, servo command inputs |

**Current output and load resistance**

A current output drives the commanded current regardless of the connected load resistance, up to a **maximum load resistance** (its compliance limit), determined by the module's output voltage capability:

$$R_{load,max} = \frac{V_{compliance}}{I_{max}}$$

**Example:** a module with about 12 V of output compliance at 20 mA can drive up to:

$$R_{load,max} = \frac{12\ \text{V}}{0.020\ \text{A}} = 600\ \Omega$$

Include the cable resistance and the load's input resistance in the total. If the total exceeds the limit, the output cannot reach 20 mA. The figure above is illustrative, so use the module's datasheet.

**Voltage output and load limits**

A voltage output holds the commanded voltage only if the load draws less than the module's rated **maximum output current**. That means a **minimum load resistance**:

$$R_{load,min} = \frac{V_{max}}{I_{out,max}}$$

**Example:** a 0–10 V output rated for 5 mA needs at least 2 kΩ of load. A lower resistance overloads the output and the voltage sags. Voltage outputs are also more sensitive to cable voltage drop and noise than current outputs, so keep runs short.

**Converting engineering units to counts (output scaling)**

The reverse of input scaling: the program converts a desired engineering value or percentage into the raw count the module expects.

For a desired output percentage $P$ (0 to 100%) with module count range $[C_{min}, C_{max}]$:

$$C = C_{min} + \frac{P}{100} \times (C_{max} - C_{min})$$

**Example:** commanding a valve to 37.5% open on a 4–20 mA output that uses 0 to 32,000 counts (illustrative mapping):

$$C = 0 + 0.375 \times 32{,}000 = 12{,}000\ \text{counts}$$

giving

$$I = 4 + 0.375 \times 16 = 10\ \text{mA}$$

**Output behavior on stop or fault**

Similar to discrete outputs, analog outputs are commonly configurable to:

| Option | Behavior |
| --- | --- |
| Go to zero or minimum | Output drops to its defined lower value (for 4–20 mA, this may be 0 mA or 4 mA depending on module settings) |
| Hold last value | Output stays at its most recent value |
| Go to a predefined value | A specified safe value is applied, for example a valve fail position |

The correct setting depends on the process and the failure position of the final control element (fail-open or fail-closed valve, for example). This is a process-safety decision, and safety-related functions require appropriately rated safety hardware.

---

### Isolation, Grounding, and Noise

**Isolation types**

| Type | Description | Effect |
| --- | --- | --- |
| Non-isolated | Channels share a common with the backplane | Lowest cost, but sensitive to ground potential differences |
| Group-isolated | Channels share a common, isolated from the backplane | Prevents backplane ground loops, but channels still interact |
| Channel-to-channel isolated | Each channel isolated from all others and the backplane | Best for mixed sensors and avoiding ground loops |

**Ground loops**

If a sensor and the PLC are grounded at points with different potentials, current flows through the signal wiring, adding an error voltage. Isolation, differential inputs, and proper single-point shield grounding reduce the risk.

**Shielding and wiring practice**

- Use **shielded twisted-pair cable** for analog signals.
- **Ground the shield at one end only** (typically at the PLC or panel end) unless the manufacturer specifies otherwise, to avoid ground loop currents through the shield. Requirements differ by platform and installation standard, so follow the vendor guidance.
- **Separate analog wiring from power and switching wiring**, and cross power cables at right angles where unavoidable.
- Keep analog runs **as short as practical**, and avoid running them next to variable frequency drive output cables.
- Use ferrules and secure terminations, since loose connections produce intermittent noise.

**Signal isolators and conditioners**

External **signal isolators, converters, and splitters** can convert between signal types (for example, RTD to 4–20 mA), provide loop isolation, or duplicate a signal to two devices without interaction. They are useful when the module lacks the required isolation or input type.

**Surge protection**

Long analog runs, especially outdoors, benefit from **surge protective devices** on the signal lines, appropriately rated for the loop's voltage and current.

---

### Configuration and Diagnostics

**Typical configuration parameters**

| Parameter | Options |
| --- | --- |
| Signal type / range | 4–20 mA, 0–10 V, thermocouple type, RTD type, and so on |
| Data format | Raw counts, scaled counts, engineering units, percent |
| Filter | Filter time constant, notch frequency (50 or 60 Hz) |
| Channel enable | Active or inactive per channel |
| Wire-break / out-of-range handling | Upscale, downscale, or hold on open circuit or out-of-range |
| Alarm thresholds | Limit alarms in modules that support them |
| Output fault action | Zero, hold, or a defined value |
| Temperature units | °C, °F, K for temperature modules |

**Diagnostic features (module-dependent)**

- **Underrange and overrange flags,** which show that the signal has exceeded the configured range. For a 4–20 mA input, a reading well below 4 mA typically indicates a broken wire or a failed transmitter.
- **Open-circuit (wire-break) detection.**
- **Short-circuit detection** on outputs.
- **Channel fault bits** and module status reported to the CPU.
- **Power loss and calibration status.**

Diagnostic flags and their exact meanings are vendor-specific, and the flags are only useful if the program reads them and raises alarms.

**Calibration**

Analog modules are typically factory-calibrated, and some support field calibration or self-calibration. Calibration drift, transmitter zero and span errors, and loop errors are separate issues. In practice, the transmitter or sensor is checked and calibrated against a known reference, and the module's reading is verified against a calibrated meter inserted in the loop.

---

### Selection Procedure

1. **Define the signals:** type (current, voltage, thermocouple, RTD), range, and count of channels for both input and output.
2. **Match the wiring style:** 2-, 3-, or 4-wire transmitters, single-ended or differential, and who provides loop power.
3. **Check resolution and accuracy needs:** compare the process requirement (for example, ±0.5% of span) against the module's total accuracy, not resolution alone.
4. **Check the speed:** confirm the module's update time meets the loop requirement, allowing for channel count and filter settings.
5. **Decide the isolation level:** channel-to-channel isolation for mixed or grounded sensors, and lower-cost options where signals share a common reference safely.
6. **Verify loop compliance:** ensure the supply and total resistance support the full-scale current, and ensure output loads stay within the module's compliance or minimum-load limits.
7. **Plan spare channels:** many designs reserve around 10–20% spare capacity (a design-policy choice, not a standard).
8. **Consider special modules:** dedicated thermocouple, RTD, strain gauge, or HART-capable modules where the application needs them.
9. **Check environmental ratings:** operating temperature, since drift specifications depend on it.
10. **Define fault behavior:** wire-break responses and output fault actions.

**HART and smart devices**

Many 4–20 mA transmitters and positioners superimpose a **HART** digital signal on the analog loop, allowing configuration and diagnostics without affecting the analog value. **HART-capable analog modules** can read this digital information. Standard modules pass the analog signal, but their input filtering or impedance may interfere with HART communication in some configurations, so check compatibility before relying on HART through a module.

---

### Programming Considerations

- **Scaling instructions:** use the platform's scaling function or write the linear formula, with clamps to keep results inside meaningful limits.
- **Range checks:** treat readings outside the valid range as faults, for example a 4–20 mA signal that falls below about 3.6 mA, where the exact threshold follows the transmitter or module fault convention (NAMUR NE43 defines standard fault current bands in many installations, with typical thresholds around 3.6 mA and 21 mA).
- **Filtering in software:** a rolling average or first-order filter can smooth noisy readings when hardware filtering is insufficient.
- **Deadband and hysteresis on alarms:** avoid chattering when a value sits near a limit.
- **Bumpless transfer:** when switching between manual and automatic control of an analog output, initialize the automatic controller with the current output value to avoid sudden changes.
- **Output limiting:** clamp the commanded value to the safe range for the final control element.
- **Data type handling:** raw values are often signed or unsigned integers, so watch for sign and word-size issues when converting to floating-point engineering units.

**Example: Input scaling and fault handling (structured text style)**

```plaintext
// Illustrative logic; adapt to the platform's syntax and count ranges
IF raw_counts < under_range_limit THEN
    ai_fault := TRUE;        // possible broken wire or failed transmitter
ELSE
    ai_fault := FALSE;
    eng_value := E_min + (raw_counts - R_min) * (E_max - E_min) / (R_max - R_min);
END_IF;
```

---

### Troubleshooting

| Symptom | Possible causes | Checks |
| --- | --- | --- |
| Reading stuck at zero or minimum | No loop power, open loop, wrong range configuration, broken wire | Measure loop current with a series meter, verify supply and polarity, check configuration |
| Reading stuck at maximum | Shorted signal, wrong range, transmitter fault or fault current output | Check wiring and the transmitter status, review range and alarm current |
| Noisy or unstable reading | Poor shielding or grounding, nearby VFD or power cables, low-quality connection, filter too short | Check shield termination, separate wiring, tighten terminals, adjust the filter |
| Reading offset or scaled incorrectly | Wrong count range or scaling constants, incorrect signal type configured | Compare the raw count with the expected count for a known current or voltage and check the scaling |
| Reading drifts with temperature | Module or sensor drift, ambient extremes, poor cold-junction compensation | Review temperature specs, check terminal temperature, allow for warm-up |
| Thermocouple reads wrong by a constant or varying amount | Wrong type configured, wrong extension wire, CJC error, junctions at unintended terminals | Verify type and wire, check terminal block temperature and connections |
| RTD reads high | 2-wire lead resistance, wrong wiring configuration or type, poor connection | Verify wiring mode and lead resistance, check terminations |
| Output does not reach full scale | Load resistance too high, insufficient compliance, wiring fault | Measure loop resistance, check the load limit and the wiring |
| Output does not respond | Module in fault, output disabled, hold or zero fault action active, wrong address | Check module status, configuration, and the program's output writes |
| Several channels disturb each other | Non-isolated shared common, ground loop, shared loop supply issues | Review isolation, grounding, and shared commons |

Use a **calibrated milliamp meter** in series (or a loop calibrator) to verify what the loop is actually carrying before suspecting the module. The behavior and diagnostic details differ across vendors, so consult the specific datasheet and manual.

---

### Design Best Practices

- Prefer **4–20 mA** for long runs and noisy environments, and reserve voltage signals for short, protected runs.
- Use **isolated or differential inputs** for mixed grounds and low-level signals.
- Provide **documented loop power** and its source for each loop, with the supply protected and monitored.
- Perform a **loop compliance calculation** for every loop, especially long ones or loops with several devices in series.
- Keep the **ground and shield scheme** consistent and documented.
- Use **dedicated temperature modules** for thermocouple and RTD sensing instead of generic inputs with external conversion when accuracy matters.
- Enable **wire-break and range diagnostics** and use them in the program to raise alarms.
- Define **fail-safe output states** appropriate to each final control element.
- Label every channel with its **tag, range, and units**, and store the scaling parameters in the documentation.
- Where personnel or equipment protection depends on the signal, use appropriately certified **safety-rated devices** and follow functional safety standards. Standard analog modules are not a substitute for safety-rated hardware.

---

### Conclusion

Analog input and output modules translate continuous physical quantities into numbers the PLC can process and back into signals that drive field devices. Reliable performance depends on choosing the correct signal type and wiring style, honoring loop power and load limits, matching isolation and grounding to the installation, configuring ranges, filters, and fault handling correctly, and scaling counts to engineering units with care. Attention to these details at the hardware, configuration, and programming levels prevents the drift, noise, and offset problems that dominate analog troubleshooting.

**Related Topics**

- Discrete input and output modules
- 4–20 mA current loop design and loop power
- Thermocouple and RTD measurement
- HART and smart instrumentation
- Signal isolators, converters, and conditioners
- PID control and analog output tuning
- Grounding, shielding, and noise immunity
- Sensor and transmitter selection
- High-speed counter and specialty I/O modules
- PLC scan cycle and I/O image tables