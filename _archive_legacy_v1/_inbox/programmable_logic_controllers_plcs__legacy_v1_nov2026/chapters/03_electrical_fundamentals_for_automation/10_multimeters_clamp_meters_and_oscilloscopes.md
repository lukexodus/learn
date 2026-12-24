## Multimeters, Clamp Meters, and Oscilloscopes


### Overview

Measurement instruments turn invisible electrical behavior into numbers and waveforms. In PLC work, three instruments cover most field diagnosis:

- **Digital multimeter (DMM):** measures steady values such as DC voltage, AC voltage, resistance, continuity, and low-level current.
- **Clamp meter:** measures current through a conductor without opening the circuit, and usually includes basic DMM functions.
- **Oscilloscope:** displays voltage against time, which reveals noise, ripple, switching edges, contact bounce, timing, and communication waveforms that a meter cannot show.

A technician who can pick the right instrument and interpret its reading can verify supplies, confirm I/O states, find wiring errors, size loads, and tell a program fault from a hardware fault.

**Key Points**

- A DMM answers "what is the value now?", a clamp meter answers "how much current is flowing?", and a scope answers "what does the signal look like over time?".
- Every instrument has a **CAT rating** (IEC 61010-1 measurement category) that must match the environment in which it is used.
- A high-impedance DMM can show misleading "ghost" or leakage voltages. Low-impedance modes or a proper load resolve them.
- True-RMS measurement is required for non-sinusoidal waveforms, including variable frequency drive (VFD) outputs and rectified or chopped loads.
- An oscilloscope's ground clip is connected to earth ground through the instrument's power cord. Clipping it to a live conductor can cause a short circuit.
- Instrument specifications and behavior vary by manufacturer and model, so consult the instrument manual.

---

### Choosing the Right Instrument

| Task | Best Instrument | Reason |
| --- | --- | --- |
| Confirm 24 V DC at an input terminal | DMM | Steady value with a simple pass/fail judgment |
| Check a fuse, coil, or cable for continuity | DMM (de-energized) | Resistance and continuity functions |
| Measure motor running current | Clamp meter | No need to break the conductor |
| Measure 4–20 mA loop current | DMM in series, or a mA loop clamp | Needs mA resolution |
| Find 24 V supply ripple or dips | Oscilloscope | Needs time-domain view |
| Check contact bounce or input noise | Oscilloscope | Events last microseconds to milliseconds |
| Verify encoder A/B phase relationship | Oscilloscope | Needs timing between two signals |
| Check serial (RS-485) signal quality | Oscilloscope | Needs a differential waveform and decode |
| Measure insulation condition | Insulation tester (megohmmeter) | A DMM's test voltage is too low |
| Measure leakage current to ground | Leakage clamp meter | Needs sub-milliamp sensitivity |

```mermaid
flowchart TD
    A["Question to answer"] --> B{"Need signal shape, noise, or timing?"}
    B -->|Yes| C["Oscilloscope"]
    B -->|No| D{"Need insulation condition?"}
    D -->|Yes| E["Insulation tester"]
    D -->|No| F{"Need current without opening the circuit?"}
    F -->|Yes| G["Clamp meter"]
    F -->|No| H{"Need steady V, ohms, continuity, or mA?"}
    H -->|Yes| I["Digital multimeter"]
    H -->|No| J["Re-define the question or consult the documentation"]
```

---

### Electrical Safety for Measurement

#### Measurement (Overvoltage) Categories

IEC 61010-1 classifies where on an electrical system an instrument may be used, based on how much transient energy the source can deliver. A higher category implies a lower source impedance, so a fault produces a more energetic transient.

| Category | Typical Location | Examples |
| --- | --- | --- |
| CAT I | Protected, signal-level circuits | Electronics fed through limiting transformers |
| CAT II | Single-phase, receptacle-connected loads | Portable tools, appliances, wall outlets |
| CAT III | Fixed installation, distribution level | Distribution boards, motor control centers, bus bars, feeders, three-phase motors |
| CAT IV | Origin of the installation | Service entrance, utility meter, outdoor lines |

A rating pairs a category with a voltage, for example **CAT III 600 V**. For a 600 V rating, the test impulse levels are roughly 4 kV, 6 kV, and 8 kV for CAT II, III, and IV (see IEC 61010-1 for the authoritative table). A CAT III 300 V meter and a CAT II 1000 V meter are different instruments, and the category matters more than the raw voltage number.

PLC control panel power wiring, motor starters, and drives normally call for **CAT III** equipment. Low-energy 24 V DC control circuits are lower risk, but the instrument is often used on the panel's supply side in the same session.

#### Safe Practice

1. **Use instruments and leads rated** for the category and voltage of the circuit, and inspect leads for cracked insulation and exposed metal before every use.
2. **Use only the manufacturer-specified fuses.** Meters use high-rupture-capacity (HRC) ceramic fuses in the current inputs. Replacing them with a cheaper fuse removes the protection the CAT rating depends on.
3. **De-energize and lock out/tag out** wherever practical. Follow the employer's procedures and applicable regulations (for example NFPA 70E, OSHA, or IEC-based national rules). Only qualified persons should work on or near live equipment.
4. **Set the function and range before connecting the probes**, and keep fingers behind the probe finger guards.
5. **Prove the instrument** before and after testing for absence of voltage (the "live-dead-live" check).
6. **Use PPE** appropriate to the arc-flash and shock risk assessment.
7. **Never leave leads in a current jack** after measuring current. A later voltage measurement with the leads in the current jack creates a short circuit across the source.

```mermaid
flowchart TD
    A["Identify circuit and hazards"] --> B["Isolate, lock out, tag out"]
    B --> C["Test meter on a known live source"]
    C --> D["Test every conductor combination in the target circuit"]
    D --> E{"Zero voltage on all?"}
    E -->|No| F["Stop and investigate"]
    E -->|Yes| G["Re-test meter on the known live source"]
    G --> H{"Meter still works?"}
    H -->|No| F
    H -->|Yes| I["Proceed with the work"]
```

---

### Digital Multimeters

#### Key Specifications

| Specification | Meaning | Typical Range (varies by model) |
| --- | --- | --- |
| Counts | Highest displayed number (for example 6000) | 4,000 to 50,000 |
| Digits | Display capability, for example 3½ or 4½ digits | 3½ to 6½ |
| DC accuracy | Error specification | ±(0.05% to 0.5% of reading + counts) |
| AC response | Average-responding or true RMS | True RMS recommended |
| AC bandwidth | Frequency range over which the AC accuracy holds | 1 kHz to 100 kHz |
| Input impedance | Loading on the circuit | About 10 MΩ for voltage ranges |
| Burden voltage | Voltage lost in the meter's current shunt | Varies by range |
| CAT rating | Safe environment | CAT III 600 V or CAT IV 600 V |

#### Resolution and Accuracy

A 6000-count meter on its 60.00 V range displays 0.01 V resolution. On the 600.0 V range, resolution drops to 0.1 V. Accuracy is stated as:

$$\text{Error} = \pm\left(p\% \times \text{reading} + n \times \text{least significant digit}\right)$$

**Example**

A 6000-count DMM measures a 24 V supply on its 60.00 V range, with accuracy ±(0.5% + 3 digits). The display reads 24.00 V.

**Output**

- Percentage term: $0.005 \times 24.00 = 0.12$ V
- Digit term: $3 \times 0.01 = 0.03$ V
- Total uncertainty: $\pm 0.15$ V, so the true value lies between about 23.85 V and 24.15 V.

For judging whether a PLC supply is within its tolerance band, this uncertainty is normally negligible.

#### AC Measurement: Average-Responding vs. True RMS

The root-mean-square (RMS) value of a waveform equals the DC value that would deliver the same heating power. For a pure sine wave:

$$V_{rms} = \frac{V_{peak}}{\sqrt{2}} \approx 0.707\,V_{peak}$$

- **Average-responding meters** rectify the signal, average it, and multiply by a fixed factor (about 1.11) that is correct only for pure sine waves.
- **True-RMS meters** compute the real RMS value for any waveform within their crest factor and bandwidth limits.

The crest factor describes waveform peakiness:

$$CF = \frac{V_{peak}}{V_{rms}}$$

| Waveform | Crest Factor |
| --- | --- |
| Square wave | 1.0 |
| Sine wave | 1.414 |
| Triangle wave | 1.732 |
| Pulsed or rectified loads (switch-mode supplies) | Often 2 to 3 or more |

**Example**

A symmetric square wave with a 10 V peak is measured with an average-responding meter.

**Output**

- True RMS of the square wave: 10 V.
- The meter reads $1.11 \times 10 = 11.1$ V, an error of about +11%.

A true-RMS meter reads the correct 10 V. This is why true-RMS capability matters when measuring non-sinusoidal waveforms such as chopped or rectified loads and VFD outputs.

**VFD output caution:** a VFD produces a pulse-width-modulated (PWM) output. A standard true-RMS meter may mislead because of the carrier frequency, high-frequency content, and the bandwidth limits of its input. Meters with a low-pass filter mode intended for drive output measurement give readings closer to what a motor "feels". Verify the behavior in the specific meter's documentation.

#### Input Impedance and Loading

A voltmeter forms a voltage divider with the source resistance $R_s$:

$$V_{measured} = V_{source}\,\frac{R_{in}}{R_{in}+R_s}$$

**Example**

A 12 V source with a 1 MΩ source resistance is measured with a 10 MΩ meter.

**Output**

$$V_{measured} = 12 \times \frac{10}{10+1} = 10.9\ \text{V}$$

The reading is about 9% low. Measuring high-impedance nodes (some sensor outputs, floating or pulled-up lines) can therefore give misleading values. A modern PLC input circuit is usually low-impedance by comparison, so the loading effect is mostly negligible there.

#### Ghost Voltage and Low-Impedance Mode

An unconnected conductor routed alongside an energized one picks up voltage through capacitive coupling. This is "ghost" or "phantom" voltage. A 10 MΩ meter draws almost no current, so it can display tens of volts on a dead wire.

Many meters offer a **low-impedance (LoZ) mode**, typically a few kilohms, which loads the induced voltage down toward zero. A real source stays near its voltage. LoZ mode has caveats:

- It can trip ground-fault protection devices (GFCI/RCD) because of the extra current drawn.
- It can load and damage sensitive electronics, so it should not be used on low-energy control and signal circuits.
- It is not a substitute for lock-out and the live-dead-live test.

#### Leakage on Transistor and Triac Outputs

Solid-state outputs conduct a small leakage current when OFF (a triac output may leak around a milliamp). With no load connected, a high-impedance meter sees that leakage drive its 10 MΩ input to almost the full supply voltage, so a "dead" output appears energized. Measuring with the load connected, or with a bleeder resistor in place, gives the real OFF-state voltage. The same leakage can keep a small load such as a neon lamp or LED dimly lit.

#### Measuring Voltage

1. Select DC or AC and the range (or use auto-range).
2. Connect the leads to the V and COM jacks.
3. Touch the probes **in parallel** across the points of interest.
4. Read the display and observe polarity.

**Voltage-drop testing** under load finds poor connections. A terminal connection can show full voltage with no load but fail under load. Measure across a single terminal, splice, or contactor pole while the load is running. A good connection shows nearly 0 V across it, and a high reading identifies a high-resistance joint.

#### Measuring Current

Current is measured with the meter **in series**, so the circuit must be opened.

- Use the mA or A jack that matches the expected current, and start with the higher range when the current is unknown.
- The meter's shunt resistance creates a **burden voltage**:

$$V_{burden} = I \times R_{shunt}$$

For example, a 5 Ω shunt at 20 mA drops 0.1 V. In loop-powered circuits this reduces the voltage left for the instrument, so the burden should be small relative to the available voltage margin.

- Never exceed the jack's rating or the fuse protects the meter by blowing. A blown current fuse shows as "no reading" in the current ranges while the voltage ranges still work.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" font-family="Arial, sans-serif" font-size="13">
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Multimeter Connection: Voltage vs. Current (svg_diagram)</text>
<text x="180" y="52" text-anchor="middle" font-weight="bold" fill="#1565c0">Voltage: meter in PARALLEL</text>
<text x="515" y="52" text-anchor="middle" font-weight="bold" fill="#c62828">Current: meter in SERIES</text>
<g stroke="#333333" stroke-width="2" fill="none">
<polyline points="50,150 50,90 250,90 250,130" />
<polyline points="50,200 50,250 250,250 250,210" />
<rect x="30" y="150" width="40" height="50" fill="#fff8e1" />
<rect x="230" y="130" width="40" height="80" fill="#e3f2fd" />
<polyline points="250,105 310,105 310,135" />
<polyline points="310,195 310,235 250,235" />
<rect x="285" y="135" width="50" height="60" fill="#e8f5e9" stroke="#2e7d32" />
</g>
<circle cx="250" cy="105" r="4" fill="#333333" />
<circle cx="250" cy="235" r="4" fill="#333333" />
<text x="50" y="180" text-anchor="middle" font-size="11" fill="#333333">Supply</text>
<text x="250" y="174" text-anchor="middle" font-size="12" fill="#333333">Load</text>
<text x="310" y="171" text-anchor="middle" font-size="18" font-weight="bold" fill="#2e7d32">V</text>
<g stroke="#333333" stroke-width="2" fill="none">
<polyline points="400,150 400,90 470,90" />
<polyline points="530,90 620,90 620,130" />
<polyline points="400,200 400,250 620,250 620,210" />
<rect x="380" y="150" width="40" height="50" fill="#fff8e1" />
<rect x="600" y="130" width="40" height="80" fill="#e3f2fd" />
<rect x="470" y="65" width="60" height="50" fill="#ffebee" stroke="#c62828" />
</g>
<text x="400" y="180" text-anchor="middle" font-size="11" fill="#333333">Supply</text>
<text x="620" y="174" text-anchor="middle" font-size="12" fill="#333333">Load</text>
<text x="500" y="97" text-anchor="middle" font-size="18" font-weight="bold" fill="#c62828">A</text>
<text x="180" y="290" text-anchor="middle" fill="#333333">Draws almost no current (input about 10 MΩ)</text>
<text x="180" y="308" text-anchor="middle" fill="#333333">Leads in the V/Ω and COM jacks</text>
<text x="515" y="290" text-anchor="middle" fill="#333333">Meter becomes part of the circuit (low resistance)</text>
<text x="515" y="308" text-anchor="middle" fill="#333333">Leads in the mA/A and COM jacks; circuit must be opened</text>
<text x="350" y="342" text-anchor="middle" font-size="12" font-weight="bold" fill="#c62828">Never connect a meter in a current mode across a voltage source: it creates a short circuit</text>
</svg>

#### Resistance, Continuity, and Diode Test

- **Resistance:** measure only on a **de-energized, isolated** circuit. Parallel paths through other components change the reading, and voltage present in the circuit can damage the meter.
- **Continuity:** the meter beeps when the resistance is below a threshold (typically tens of ohms). It is used to trace wiring, check fuses, contacts, and switches.
- **Diode test:** applies a small current and shows the forward voltage drop. A healthy silicon diode reads about 0.5 to 0.7 V forward and OL (over-limit) in reverse. The same function checks LEDs and the base-emitter junctions of bipolar transistors.

Coil resistance is a quick health check. A solenoid or relay coil reading far above the nameplate value suggests a partly open winding, and a reading near zero suggests shorted turns.

A DMM cannot assess insulation, because its test voltage is only a few volts. An insulation tester applies hundreds of volts and is the correct tool for cables and motor windings.

#### Additional Functions

| Function | Use in Automation | Limits |
| --- | --- | --- |
| Capacitance | Checking motor-run and filter capacitors | Discharge capacitors first |
| Frequency and duty cycle | Rough check of PWM or pulse output | Frequency range and input sensitivity are limited, and a scope is better for edges |
| Temperature (K-type thermocouple) | Checking terminals, motor housings, and enclosures | Accuracy depends on the probe |
| Min/Max/Avg | Catching supply sags and intermittent faults | Standard response is roughly 100 ms, and fast "peak" modes vary |
| Relative (delta) mode | Subtracting lead resistance in low-ohm readings | Resets when changed |
| Hold | Freezing a value in awkward positions | Not for live capture |
| LoZ voltage | Eliminating ghost voltage | See caveats above |
| mA span percentage display | Reading 4–20 mA loops as 0–100% | Available only on some models |

#### Using a DMM on PLC Circuits

**DC input terminal check.** For a current-sinking input (the common IEC 61131-2 24 V DC input type, where current flows into the terminal from a positive source), measure between the input terminal and the 0 V common:

| Reading (terminal to 0 V) | Likely Meaning |
| --- | --- |
| About 24 V (within the module's ON threshold) | Sensor or switch is active and delivers a valid ON signal |
| About 0 V | Input is OFF, the field device is open, or the wire is broken |
| Intermediate value (for example 5 to 12 V) | Weak or high-resistance signal, leakage from a two-wire sensor, or a sagging supply, and may be in the undefined region between the OFF and ON thresholds |
| Negative reading | Reversed polarity, or a PNP/NPN sensor mismatch with the input type |

A PNP sensor (which switches +V onto the signal wire) normally drops a volt or two internally, and the exact saturation drop varies by sensor.

**Transistor output check.** Measure the voltage across the load, not just at the output terminal, with the load connected. A sourcing (PNP) output should show nearly the supply voltage across the load when ON, and a sinking (NPN) output should pull the load's low side near 0 V.

**Supply check.** Measure at the power supply terminals and again at the far end of the wiring while loaded. A large difference indicates voltage drop in the wiring or connectors. For a 24 V DC supply, the IEC 61131-2 recommended range is commonly cited as about 19.2 V to 28.8 V continuous with ripple up to roughly 5% [Unverified]. Confirm the actual limits in the standard and the PLC module datasheet.

**4–20 mA loop check.** Insert the meter in series with the loop (or use a mA clamp). The linear relationships are:

$$\%\,\text{span} = \frac{I - 4}{16}\times 100 \qquad PV = PV_{min} + \frac{I - 4}{16}\left(PV_{max}-PV_{min}\right)$$

**Example**

A pressure transmitter spans 0 to 150 psi, and the loop current measures 8.8 mA.

**Output**

- Percent of span: $\dfrac{8.8-4}{16}\times 100 = 30\%$
- Pressure: $0 + 0.30 \times 150 = 45$ psi

If the PLC analog value does not match, the problem lies in the module configuration or scaling rather than the field loop. By widely used NAMUR NE43 practice, a current below about 3.6 mA or above about 21 mA is treated as a device or wiring failure rather than a measurement, and the exact thresholds are device-specific.

#### Common DMM Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Leads left in the mA/A jack | Short circuit on next voltage test | Return leads to V/Ω after every current measurement |
| Measuring resistance on a live circuit | Wrong readings or meter damage | Isolate and de-energize first |
| Trusting a high-impedance voltage reading on a "dead" wire | Wrong conclusion about circuit state | Use LoZ mode and the live-dead-live process |
| Wrong AC/DC mode | Reading of 0 or erratic value | Check the symbol on the display |
| Average-responding meter on VFD or switched loads | Large error | Use true RMS and a filter mode where specified |
| Ignoring blown meter fuse | "Dead" current ranges | Test fuse continuity |
| Measuring parallel components | Misleading resistance values | Disconnect one side of the component |

---

### Clamp Meters

#### Principle of Operation

A clamp meter surrounds a conductor with a magnetic jaw and measures the magnetic field produced by the current. No electrical connection or circuit break is needed.

| Technology | How It Works | Measures | Notes |
| --- | --- | --- | --- |
| Current transformer (CT) clamp | The jaw is a transformer core, the conductor is the one-turn primary, and a secondary winding feeds the meter | AC only | The relationship is $I_{secondary} = I_{primary}/N$ |
| Hall-effect clamp | A Hall sensor in the jaw gap responds to the magnetic flux | AC and DC | Needs a zero adjustment for DC, and drifts with temperature |
| Rogowski (flexible) coil | An air-core coil produces a voltage proportional to $di/dt$, and an integrator restores the current | AC only | Flexible, suits large or awkward conductors, and has no saturation |

#### Correct Technique

1. Select the current function (AC or DC) and the range.
2. For DC clamps, **zero the meter with the jaw empty and away from magnetic fields**.
3. Clamp around **one conductor only**. Enclosing both line and neutral of a single-phase circuit, or all phases of a balanced three-phase circuit, shows nearly zero because the fields cancel.
4. Center the conductor in the jaw and fully close the jaw. A dirty or misaligned jaw gives errors.
5. Keep the clamp away from other conductors, strong magnets, and transformers.

Typical CT clamp resolution is around 0.1 A, which is too coarse for small control currents. The **multi-turn method** helps: wrapping the conductor $N$ times through the jaw multiplies the apparent current by $N$.

$$I_{actual} = \frac{I_{displayed}}{N}$$

**Example**

A 24 V AC solenoid draws a small current, and 5 turns through the jaw produce a reading of 1.75 A.

**Output**

$$I_{actual} = \frac{1.75}{5} = 0.35\ \text{A}$$

#### Applications

**Motor current.** Compare each phase's current with the nameplate **full-load amps (FLA)**. A motor well above FLA suggests overload, a binding load, or low voltage. A motor well below FLA suggests an unloaded or decoupled load.

**Current imbalance.** Measure all three phases separately:

$$\%\,\text{imbalance} = \frac{\text{max deviation from average}}{\text{average}}\times 100$$

**Example**

Three phases measure 10.5 A, 10.0 A, and 9.5 A.

**Output**

- Average = 10.0 A, maximum deviation = 0.5 A
- Imbalance = $\dfrac{0.5}{10.0}\times 100 = 5\%$

As a rule of thumb, current imbalance is several times larger than the voltage imbalance that causes it (figures of 6 to 10 times are commonly cited), so even a small voltage imbalance can overheat a motor.

**Inrush current.** An inrush function captures the brief high current when a motor, transformer, or contactor coil energizes (typically over a window of about 100 ms). It helps size protection devices and find loads that cause supply sag.

**Leakage current.** Dedicated leakage clamps resolve sub-milliamp currents. Clamp both the line and neutral conductors together (or all three phases) to measure the net current returning by another path, or clamp the protective earth conductor alone.

**Control-circuit load check.** A DC-capable clamp meter or a mA clamp checks whether a 24 V DC load is drawing its expected current, without disturbing the circuit.

#### VFD and Harmonic Considerations

A VFD output carries high-frequency PWM content, so a standard clamp meter may read inaccurately on the motor side. Clamp meters designed for drive measurement include filtering or a bandwidth matched to the fundamental frequency. Input-side currents contain harmonics, so true-RMS capability is essential. Behavior varies by model, and the manual specifies where each meter is valid.

#### Clamp Meter Limitations

| Limitation | Effect |
| --- | --- |
| Position sensitivity | Off-center conductors reduce accuracy |
| External fields | Nearby conductors add error |
| Low-current resolution | Poor accuracy below a few tenths of an ampere, so use the multi-turn method or a series mA measurement |
| Core saturation (CT) | Very large currents can distort readings |
| Jaw size | Large cables or bus bars may not fit, so use a Rogowski coil |
| DC drift | Hall sensors drift and need re-zeroing |

---

### Oscilloscopes

#### What an Oscilloscope Shows

A scope plots voltage (vertical axis) against time (horizontal axis). Because it samples rapidly and stores the result, it can reveal events that a multimeter averages away:

- Ripple and noise riding on a DC supply
- Voltage spikes and dips lasting microseconds
- Rise and fall times of digital edges
- Switch and contact bounce
- Frequency, period, duty cycle, and phase
- Serial communication frames and signal integrity

#### Key Specifications

| Specification | Meaning | Guideline |
| --- | --- | --- |
| Bandwidth | Highest frequency passed with less than about 3 dB attenuation | Choose at least 5 times the highest frequency of interest |
| Sample rate | Samples per second | At least 2 times the highest frequency (Nyquist), and practically 5 to 10 times |
| Memory depth | Number of samples stored | Sets the capture window at a given sample rate |
| Vertical resolution | ADC bits (commonly 8, with 10–12 bit models available) | Determines the smallest visible voltage step |
| Channels | Inputs measured simultaneously | Two or four, for timing between signals |
| Input isolation | Whether channels are isolated from earth ground | Critical for floating measurements |
| Protocol decode | Built-in serial decode (UART, SPI, I2C, CAN, and others) | Often an optional feature |

**Bandwidth and rise time.** A signal edge with rise time $t_r$ contains frequency content of roughly:

$$f_{signal} \approx \frac{0.35}{t_r}$$

An instrument's own rise time follows the same relation, and the observed rise time combines the contributions:

$$t_{measured} = \sqrt{t_{signal}^2 + t_{scope}^2 + t_{probe}^2}$$

**Example**

A PLC transistor output has a 100 ns edge.

**Output**

- $f_{signal} \approx \dfrac{0.35}{100\times 10^{-9}} = 3.5$ MHz
- With the 5 times guideline, the scope should have at least 17.5 MHz of bandwidth, so a 20 MHz or 50 MHz scope is adequate.

**Capture window.** The time span of one acquisition equals the memory depth divided by the sample rate:

$$T_{window} = \frac{\text{memory depth}}{\text{sample rate}}$$

A scope with 1 Mpts of memory at 1 GS/s captures only 1 ms. Lowering the sample rate extends the window, but too low a rate causes **aliasing**, where fast signals appear as false slower ones.

**Vertical resolution.** An $N$-bit ADC divides the full vertical range (usually 8 divisions) into $2^N$ steps:

$$\Delta V = \frac{V_{full\text{-}scale}}{2^N}$$

**Example**

An 8-bit scope examines ripple on a 24 V supply.

**Output**

- At 5 V/div (40 V full scale), $\Delta V = 40/256 \approx 0.16$ V, so ripple of 100 mV is invisible.
- With AC coupling at 50 mV/div (0.4 V full scale), $\Delta V = 0.4/256 \approx 1.6$ mV, so the ripple is clearly resolved.

This is why ripple measurements use AC coupling and a sensitive vertical scale.

#### Main Controls

| Control Group | Function |
| --- | --- |
| Vertical (volts/div, position) | Scales and positions each channel |
| Horizontal (time/div, delay) | Sets the time scale and trigger position |
| Trigger | Decides when the scope starts a stable acquisition |
| Coupling | DC passes everything, AC blocks the DC component, and GND shows the zero reference |
| Bandwidth limit | Typically 20 MHz, which reduces high-frequency noise |
| Acquisition mode | Sample, peak detect (catches narrow glitches), average (reduces random noise), or high-resolution |
| Cursors and measurements | Read voltage, time, frequency, rise time, and RMS |
| Math functions | Add, subtract, multiply, and FFT (frequency spectrum) |

**Trigger modes**

| Mode | Behavior | Use |
| --- | --- | --- |
| Auto | Displays a trace even without a trigger event | Initial setup |
| Normal | Updates only when a trigger event occurs | Stable display of repetitive signals |
| Single | Captures one event and stops | Startup transients, one-off glitches |

**Trigger types** include edge (rising or falling through a level), pulse width, runt (pulses that do not reach full level), timeout, and serial pattern triggers. Setting the trigger level and slope correctly is the difference between a stable trace and a jumbled one.

**AC coupling caution:** AC coupling acts as a high-pass filter (a cutoff of around 10 Hz is typical, varying by model), so slow signals and DC levels are distorted. Use DC coupling when measuring absolute levels.

#### Probes

Most measurements use a **10x passive probe**. It forms a divider with the scope's 1 MΩ input:

$$V_{scope} = V_{in}\,\frac{R_{scope}}{R_{probe}+R_{scope}} = V_{in}\,\frac{1\ \text{M}\Omega}{9\ \text{M}\Omega + 1\ \text{M}\Omega} = \frac{V_{in}}{10}$$

The probe presents roughly 10 MΩ in parallel with about 10–15 pF at the tip. An adjustable **compensation capacitor** flattens the frequency response, and compensation is correct when:

$$R_1 C_1 = R_2 C_2$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 290" width="560" height="290" font-family="Arial, sans-serif" font-size="13">
<rect width="560" height="290" fill="#ffffff" />
<text x="280" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">10x Passive Probe Equivalent Circuit (svg_diagram)</text>
<g stroke="#333333" stroke-width="2" fill="none">
<polyline points="40,110 90,110" />
<rect x="90" y="95" width="100" height="30" fill="#e3f2fd" stroke="#1565c0" />
<polyline points="190,110 480,110" />
<polyline points="90,110 90,60 120,60" />
<rect x="120" y="45" width="80" height="30" fill="#fff8e1" stroke="#ef6c00" />
<polyline points="200,60 190,60 190,110" />
<polyline points="330,110 330,140" />
<rect x="310" y="140" width="40" height="50" fill="#e8f5e9" stroke="#2e7d32" />
<polyline points="330,190 330,230" />
<polyline points="430,110 430,140" />
<rect x="410" y="140" width="40" height="50" fill="#f3e5f5" stroke="#6a1b9a" />
<polyline points="430,190 430,230" />
<polyline points="40,230 480,230" />
</g>
<circle cx="330" cy="110" r="4" fill="#333333" />
<circle cx="430" cy="110" r="4" fill="#333333" />
<text x="40" y="100" fill="#333333">Probe tip</text>
<text x="140" y="90" text-anchor="middle" fill="#1565c0">R1 = 9 MΩ</text>
<text x="160" y="40" text-anchor="middle" fill="#ef6c00">C1 (compensation, adjustable)</text>
<text x="330" y="168" text-anchor="middle" font-size="12" fill="#2e7d32">R2</text>
<text x="330" y="208" text-anchor="middle" font-size="11" fill="#2e7d32">1 MΩ</text>
<text x="430" y="162" text-anchor="middle" font-size="12" fill="#6a1b9a">C2</text>
<text x="430" y="177" text-anchor="middle" font-size="10" fill="#6a1b9a">cable + input</text>
<text x="430" y="208" text-anchor="middle" font-size="10" fill="#6a1b9a">tens of pF</text>
<text x="40" y="250" fill="#333333">Ground clip (earth-referenced through the scope)</text>
<text x="310" y="270" text-anchor="middle" fill="#333333">Balanced when R1 × C1 = R2 × C2</text>
</svg>

**Probe compensation.** Connect the probe to the scope's built-in reference square wave (commonly 1 kHz) and adjust the trimmer until the corners are square. An over-compensated probe shows a rounded or peaked top, and an under-compensated probe shows a sloped one.

**Capacitive loading.** At higher frequencies the probe capacitance loads the circuit. For a 12 pF tip at 1 MHz:

$$X_C = \frac{1}{2\pi f C} = \frac{1}{2\pi \times 10^{6}\times 12\times 10^{-12}} \approx 13.3\ \text{k}\Omega$$

That is far lower than the 10 MΩ DC value and can disturb a high-impedance node.

**Ground lead.** A long ground lead has inductance that rings with the probe capacitance and distorts fast edges. For ripple, noise, and fast edge measurements use the short spring ground tip instead of the clip lead.

| Probe Type | Use |
| --- | --- |
| 10x passive | General-purpose measurements up to the probe's rated voltage |
| 1x / 10x switchable | Small signals (1x) or general use (10x), with 1x having lower bandwidth and higher loading |
| High-voltage (100x or 1000x) | Mains and drive-bus measurements, rated for the voltage and category |
| Differential probe | Measuring between two non-grounded points, including floating and mains circuits |
| Current probe | Viewing current waveforms, either clamp-on or with a shunt |
| Isolated (optically isolated) probe | Floating measurements with high common-mode voltage |

#### Safe Floating Measurements

On most bench and portable scopes, the probe ground clip and BNC shells are connected to **earth ground through the power cord**. Clipping the ground lead onto a live conductor creates a short circuit through the scope's ground path.

- **Never defeat the scope's ground pin.** This leaves the chassis and probe shields at dangerous potential.
- Use a **differential probe**, an **isolated-channel scope**, or a battery-powered handheld scope with isolated inputs to measure on floating circuits such as mains, drives, or phase-to-phase connections.
- Observe the probe's rated voltage and category. Standard 10x probes are often rated for a few hundred volts, and the exact rating is marked on the probe.

A 24 V DC control circuit that shares a ground reference with the panel's protective earth is typically safe to probe with a grounded probe, but verify the grounding scheme first, because a floating or grounded-positive supply changes the situation.

#### Basic Measurement Procedure

1. Connect the probe, set the probe attenuation setting on the scope to match (1x or 10x), and compensate the probe.
2. Connect the **ground first** to a known 0 V reference, then touch the probe tip to the signal.
3. Select a suitable vertical scale so that the signal fills most of the screen without clipping.
4. Set the time/div for a few periods of the signal.
5. Set the trigger source, level, and slope, and use Normal or Single mode for stable capture.
6. Use cursors and automatic measurements to read amplitude, period, rise time, and frequency.

#### PLC Applications

**1. 24 V supply ripple and load transients.** Use AC coupling, the 20 MHz bandwidth limit, a short ground spring, and a sensitive scale such as 50 mV/div. Trigger on a large load change (for example a contactor energizing) in Single mode to view the dip and recovery. A supply that sags below the module's minimum voltage can reset a CPU, and this captures it.

**2. Switch and contact bounce.** A mechanical contact does not make a clean transition. It chatters for a short period (often sub-millisecond to several milliseconds, depending on the device) before settling. PLC input filter times (typically a few milliseconds) mask this, but a fast input such as a counter or interrupt input may count the bounces. A scope in Single mode triggered on the first edge shows the bounce duration.

**3. Inductive turn-off spikes.** An inductive load such as a coil generates a voltage spike when its current is interrupted. The diagram below shows the typical shape of the voltage across a low-side transistor output with and without a flyback diode. It is an illustration of expected behavior and not measured data. Actual amplitudes depend on the load, the output's internal clamp, and the wiring.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="Arial, sans-serif" font-size="13">
<rect width="640" height="400" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Inductive Turn-Off: Output Voltage With and Without Flyback Diode (svg_diagram)</text>
<text x="60" y="48" font-weight="bold" fill="#c62828">No suppression (illustrative)</text>
<line x1="60" y1="170" x2="600" y2="170" stroke="#999999" stroke-width="1" />
<line x1="60" y1="110" x2="600" y2="110" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<text x="20" y="174" fill="#333333">0 V</text>
<text x="14" y="114" fill="#333333">24 V</text>
<polyline points="60,170 250,170 250,58 262,150 274,82 286,136 298,100 312,122 326,108 345,112 360,110 600,110" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="272" y="56" fill="#c62828">Spike above supply</text>
<text x="300" y="196" fill="#333333">Turn-off instant</text>
<line x1="250" y1="172" x2="250" y2="186" stroke="#333333" stroke-width="1.5" />
<text x="60" y="238" font-weight="bold" fill="#2e7d32">With flyback diode (illustrative)</text>
<line x1="60" y1="350" x2="600" y2="350" stroke="#999999" stroke-width="1" />
<line x1="60" y1="290" x2="600" y2="290" stroke="#999999" stroke-width="1" stroke-dasharray="4,4" />
<text x="20" y="354" fill="#333333">0 V</text>
<text x="14" y="294" fill="#333333">24 V</text>
<polyline points="60,350 250,350 250,286 262,288 280,290 600,290" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="272" y="278" fill="#2e7d32">Clamped near supply plus diode drop</text>
<text x="300" y="376" fill="#333333">Turn-off instant</text>
<line x1="250" y1="352" x2="250" y2="366" stroke="#333333" stroke-width="1.5" />
</svg>

Capture this with a single-shot trigger on the rising edge, and select a probe and vertical scale that tolerate the expected spike. A spike larger than the output module's rating explains repeated output failures.

**4. PWM and pulse outputs.** Measure the period $T$ and the high time $t_{high}$ to compute duty:

$$D = \frac{t_{high}}{T}\times 100\%$$

**5. Encoder signals.** An incremental encoder produces two square waves, A and B, 90° apart (quadrature), plus an index pulse Z. The time between an A edge and the following B edge is a quarter of the period:

$$\Delta t = \frac{T}{4} = \frac{1}{4f}$$

At an A-channel frequency of 1 kHz, the A-to-B delay is 250 µs. Use two channels to verify the 90° shift, look for noise, missing pulses, or slow edges, and confirm the Z pulse appears once per revolution. A wrong phase relationship reverses the counting direction.

**6. Serial communication (RS-485, Modbus RTU).** RS-485 is a differential bus whose conductors are labeled A and B. Measure each line against ground with two channels and use the math function **Ch1 − Ch2** to display the differential signal, or use a differential probe. Look for:

- Clean, full-amplitude differential swing
- Reflections and ringing (often from missing or wrong termination)
- A defined idle state (fail-safe biasing)
- Bus contention, where two devices transmit at once

With serial decode, the scope shows bytes and framing errors directly. Modbus RTU frames are separated by a silent interval of at least 3.5 character times. At 9600 baud with 11 bits per character:

$$t_{char} = \frac{11}{9600} \approx 1.146\ \text{ms} \qquad 3.5\,t_{char} \approx 4.01\ \text{ms}$$

For baud rates above 19200, the Modbus specification fixes the inter-frame gap at about 1.75 ms, and device behavior may vary.

**7. Analog signal noise.** Probe a 0–10 V signal or the voltage across a 4–20 mA shunt resistor. A 50 or 60 Hz component points to mains pickup or a ground loop, and fast spikes at the VFD carrier frequency point to drive noise. Shielding, grounding, twisted pairs, and cable separation address these.

**8. Measuring PLC scan time.** A program can toggle an output every scan so that a scope or frequency meter reads the scan period directly.

```iecst
(* Toggle an output once per scan to expose the scan time at a terminal *)
PROGRAM ScanTimeProbe
VAR
    ScanToggle AT %Q0.7 : BOOL;
END_VAR

ScanToggle := NOT ScanToggle;
END_PROGRAM
```

The output completes one full cycle every two scans, so:

$$t_{scan} = \frac{T_{measured}}{2}$$

**Example**

The scope measures a period of 8.4 ms on the output terminal.

**Output**

$$t_{scan} = \frac{8.4}{2} = 4.2\ \text{ms}$$

Output hardware delay shifts both edges by roughly the same amount, so the period is largely unaffected, but jitter appears when communications or interrupts extend individual scans. Behavior depends on the controller's update model and should be checked against the PLC documentation.

#### Common Scope Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Probe attenuation setting mismatch | Voltages read 10 times too high or low | Match the scope's setting to the probe switch |
| Uncompensated probe | Distorted edges | Adjust the compensation trimmer |
| Long ground lead | Ringing and overshoot on edges | Use the spring ground tip |
| Aliasing | A false slow signal | Raise the sample rate or time/div, and use peak detect |
| Unstable trigger | Trace drifts or jumps | Set the source, level, and slope, and add holdoff |
| Clipping | Flat-topped waveform | Increase volts/div |
| Insufficient bandwidth | Rounded edges and low amplitude | Use a faster scope or probe |
| Grounding error | Short circuit, blown fuse, or tripped breaker | Use isolated or differential measurements |
| AC coupling misuse | Missing DC offset and sagging flat tops | Use DC coupling for level measurements |

---

### Troubleshooting Scenarios

| Symptom | Instrument | Test | What to Look For |
| --- | --- | --- | --- |
| DC input never turns ON | DMM | Voltage between input terminal and 0 V common with the sensor active | Low voltage points to wiring, polarity, or PNP/NPN mismatch |
| Input flickers intermittently | Scope | Probe the input terminal and trigger on the edge | Noise, bounce, or slow edges |
| Output LED lit but load does not work | DMM | Voltage across the load, and at the output common and fuse | No voltage points to the output or fuse, voltage with no action points to the load or its wiring |
| Load glows dimly or buzzes when OFF | DMM (with load connected) | Voltage across the load | Leakage current from a triac or transistor output |
| Motor trips on overload | Clamp meter | Current on each phase | Compare with FLA and check for imbalance |
| PLC resets when a contactor operates | Scope | Single-shot capture on the 24 V supply | Voltage dip or spike, with a suppression fault likely |
| Noisy analog readings | Scope | Probe the signal with AC coupling | 50/60 Hz pickup or VFD noise |
| RS-485 communication errors | Scope | Differential capture with decode | Reflections, missing termination, contention, or wrong baud rate or parity |
| Encoder count drifts | Scope | A and B channels plus Z | Noise, phase error, or missing pulses |
| 4–20 mA reading is zero | DMM (mA, series) | Loop current | Under about 3.6 mA suggests a broken loop or failed transmitter |
| Terminal block hot | Clamp meter and DMM | Load current, plus voltage drop across the connection | High drop under load means a loose or corroded connection |

---

### Maintenance and Good Practice

1. **Calibrate** instruments at the intervals the employer or manufacturer specifies, and keep calibration records.
2. **Inspect leads and probes** before every use. Replace damaged leads with ones of the same or higher rating.
3. **Check the battery.** A weak battery gives erratic readings and may disable the display or functions.
4. **Verify the meter** on a known source before critical measurements (this is part of live-dead-live testing).
5. **Store instruments** in their cases, away from heat, moisture, and contamination, with the probes properly protected.
6. **Record measurements** (date, location, conditions, instrument) when troubleshooting, so trends and repeat faults can be seen.
7. **Use the least invasive method** that answers the question, and prefer a clamp meter over breaking a circuit.
8. **Understand the instrument's limits**: bandwidth, crest factor, and accuracy. A misapplied instrument gives a precise but wrong number.

---

**Conclusion**

Multimeters, clamp meters, and oscilloscopes provide the three views of a PLC system's electrical behavior: static values, non-intrusive current, and signals over time. Selecting the right instrument, matching its CAT rating to the environment, and understanding effects such as ghost voltage, true-RMS requirements, probe loading, and grounding of a scope make measurements both safe and trustworthy. These skills let a technician separate field wiring faults, power quality problems, and I/O failures from program logic problems, and they provide evidence for every repair decision.

**Related Topics**

- Electrical safety, lock-out/tag-out, and arc-flash awareness
- Insulation testing and motor winding diagnostics
- 4–20 mA loop calibrators and analog signal calibration
- Power quality analysis, including harmonics and voltage sags
- Grounding, shielding, and noise reduction in control panels
- Surge suppression using flyback diodes, RC snubbers, and varistors
- Sinking and sourcing wiring for NPN and PNP sensors
- Serial and fieldbus signal diagnostics (RS-485, Modbus RTU, PROFIBUS)
- Thermal imaging for panel and connection inspection
- Data logging and trend capture for intermittent faults