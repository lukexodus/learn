## Diagnosing Motors and Drives


### Overview

Motors convert electrical energy into mechanical motion, and drives (variable frequency drives, soft starters, servo drives, and DC drives) control how that energy is delivered. In a PLC-controlled machine, the PLC issues commands (start, stop, speed reference, torque limit, direction) and receives feedback (running, fault, speed, current, position). Diagnosing a motor or drive problem means separating the fault into one of several zones:

1. **PLC logic and commands:** the controller is not issuing, or is blocking, the command.
2. **Control wiring and I/O:** the command or feedback signal is lost between the PLC and the drive or starter.
3. **Communications:** a fieldbus or Ethernet link between the PLC and the drive has failed or is misconfigured.
4. **Power supply and protection:** incoming power, fuses, breakers, contactors, and overloads.
5. **Drive:** internal faults, parameter errors, thermal limits, DC bus problems.
6. **Motor and cabling:** windings, insulation, bearings, motor leads, connections.
7. **Mechanical load:** jams, misalignment, gearbox or coupling failures, process overload.

**Key Points**

- Motor and drive circuits can contain hazardous voltage, stored energy (drive DC bus capacitors), and rotating or moving parts. Follow lockout/tagout (LOTO), site electrical safety procedures, and the manufacturer's discharge-time instructions.
- Drives record **fault codes, warnings, and fault histories**. Record these before resetting anything.
- Parameter names, fault codes, terminal labels, and menu structures differ by manufacturer and model. Confirm against the manual for the specific device.
- Medium and high voltage motors, and work inside energized drive cabinets, should be performed only by qualified personnel.

### Safety and Preparation

#### Hazards Specific to Motors and Drives

| Hazard | Description | Control |
| --- | --- | --- |
| Electrical shock and arc flash | Line voltage on contactors, drive input, DC bus, and motor leads | LOTO, PPE, live-dead-live testing, qualified persons only |
| Stored energy in drive capacitors | DC bus can remain charged after power removal | Wait the manufacturer's stated time, then measure DC bus voltage to confirm discharge |
| Unexpected motion | Remote start, automatic restart, coasting loads | LOTO, disable automatic restart, block or secure mechanical loads |
| Rotating equipment | Couplings, belts, fans, shafts | Guards in place, LOTO, never touch rotating parts |
| Hot surfaces | Motor housings, drive heatsinks, braking resistors | Allow cooldown, use thermal PPE |
| Residual motion | Fans and gravity loads can back-drive a motor | Secure or block the load before work |
| Induced and regenerated voltage | A coasting motor can generate voltage | Confirm the motor has stopped; verify zero energy |

#### Pre-Work Checklist

1. Record the **fault code, drive display state, alarm history, and PLC status** before touching anything.
2. Photograph terminal wiring and nameplate data.
3. Confirm the **motor nameplate** values: voltage, full-load amps (FLA), frequency, speed (rpm), service factor, insulation class, and enclosure type.
4. Apply LOTO and prove the meter before and after confirming a dead circuit.
5. Verify the **DC bus has discharged** before touching drive power terminals.
6. Notify operations and confirm that the process or load can safely stop.

### Systematic Diagnostic Method

```mermaid
flowchart TD
    A["Symptom: motor not running correctly"] --> B["Record drive display, fault code, alarm history"]
    B --> C{"Drive faulted?"}
    C -- "Yes" --> D["Look up fault code in manual; identify category"]
    C -- "No" --> E{"Does PLC issue run command and reference?"}
    E -- "No" --> F["Check PLC logic, permissives, interlocks, comms"]
    E -- "Yes" --> G{"Does drive receive command?"}
    G -- "No" --> H["Check control wiring, terminal state, network status"]
    G -- "Yes" --> I{"Drive output present at motor terminals?"}
    I -- "No" --> J["Check drive enable, safe torque off, parameters, power stage"]
    I -- "Yes" --> K["Check motor, cabling, and mechanical load"]
    D --> L{"Fault category"}
    L -- "Overcurrent / ground fault" --> M["Check motor insulation, cables, load, acceleration time"]
    L -- "Overvoltage" --> N["Check decel time, braking resistor, supply voltage"]
    L -- "Undervoltage / phase loss" --> O["Check incoming supply, fuses, contactor"]
    L -- "Overtemperature" --> P["Check cooling, ambient, loading, fan"]
    L -- "Communication" --> Q["Check network, address, cable, timeout settings"]
    F --> R["Correct and verify"]
    H --> R
    J --> R
    K --> R
    M --> R
    N --> R
    O --> R
    P --> R
    Q --> R
    R --> S["Document root cause and restore normal state"]
```

#### Step-by-Step Process

1. **Define the symptom.** "Will not start," "trips on start," "runs at the wrong speed," "overheats," and "vibrates" lead to different branches.
2. **Gather history.** Ask about recent changes: new load, parameter edits, wiring work, drive or motor replacement, weather, cleaning, and similar events.
3. **Check the drive display and fault history.** Note active faults, warnings, and the operating conditions recorded at the time of the trip (if the drive logs them: current, DC bus voltage, frequency, temperature).
4. **Verify what the PLC commands.** Use online monitoring to see the run command, speed reference, enable, and permissives.
5. **Verify what the drive receives.** Check input terminal states on the drive display, and the control word and reference if using a network.
6. **Measure power.** Confirm incoming voltage at the drive, DC bus voltage, and output voltage and current.
7. **Isolate the motor.** If safe and appropriate, run the drive with the motor disconnected (or check motor and cable with the proper instruments) to separate drive faults from motor faults.
8. **Inspect the mechanical system.** Rotate the shaft by hand (de-energized and locked out) to detect binding, rough bearings, or jams.
9. **Correct, verify, and find the root cause.** Resetting a fault is not a repair.

### Understanding the Motor

#### Motor Nameplate Data

| Nameplate Item | Meaning | Diagnostic Use |
| --- | --- | --- |
| Rated voltage and frequency | Design operating point | Compare with supply and drive output settings |
| Full-load amps (FLA) | Current at rated load | Compare with measured current, set overload protection |
| Rated speed (rpm) | Speed at full load (slightly below synchronous speed for induction motors) | Compare with actual speed, slip calculation |
| Service factor | Allowable continuous overload factor | Evaluate overload operation |
| Insulation class and temperature rise | Thermal capability | Evaluate overheating |
| Enclosure and cooling method (for example, TEFC) | Environmental protection and cooling | Check ventilation and cooling issues |
| Duty rating | Continuous or intermittent | Evaluate starting frequency |
| Power factor and efficiency | Efficiency data | Evaluate energy and loading |

#### Induction Motor Speed Relationships

The synchronous speed of an AC induction motor depends on supply frequency and the number of poles:

$$N_s = \frac{120 \times f}{P}$$

where $N_s$ is synchronous speed in rpm, $f$ is frequency in Hz, and $P$ is the number of poles. Slip is the difference between synchronous and actual speed:

$$s = \frac{N_s - N_r}{N_s} \times 100\%$$

**Example**

A 4-pole motor on 60 Hz has:

$$N_s = \frac{120 \times 60}{4} = 1800\ \text{rpm}$$

If the nameplate full-load speed is $1750\ \text{rpm}$:

$$s = \frac{1800 - 1750}{1800} \times 100\% \approx 2.8\%$$

If measured speed at the same load is much lower than nameplate speed (high slip), suspect overload, low voltage, rotor problems, or a drive configured with incorrect motor parameters.

#### Motor Load Estimation by Current

A rough check of motor loading is to compare measured current with FLA:

$$\%\ \text{load} \approx \frac{I_{measured}}{I_{FLA}} \times 100\%$$

This is an approximation. Current does not vary linearly with load at light loads (because of magnetizing current), so use it only as an indicator and compare against manufacturer data when precision matters.

#### Power in a Three-Phase Circuit

$$P = \sqrt{3} \times V_{LL} \times I \times PF$$

where $V_{LL}$ is the line-to-line voltage, $I$ is the line current, and $PF$ is power factor. Drive and motor measurements with non-sinusoidal waveforms require a true-RMS or power-analyzer instrument for accurate results.

### Basic Electrical Checks for Motors

#### Voltage and Current Balance

Three-phase motors are sensitive to **voltage imbalance**, which can cause disproportionate current imbalance and heating. Percent voltage unbalance is commonly calculated as:

$$\%\ \text{unbalance} = \frac{\text{max deviation from average}}{\text{average voltage}} \times 100\%$$

**Example**

Measured line voltages: 462 V, 470 V, and 478 V.

$$V_{avg} = \frac{462 + 470 + 478}{3} = 470\ \text{V}$$



$$\text{max deviation} = |462 - 470| = 8\ \text{V}$$



$$\%\ \text{unbalance} = \frac{8}{470} \times 100\% \approx 1.7\%$$

Many industry guidelines (for example, NEMA MG 1) recommend limiting unbalance and derating motors when it is significant. Consult the applicable standard and the motor manufacturer for allowable levels.

Current unbalance is calculated in the same manner with measured phase currents. A large current unbalance with balanced voltage points to the motor winding or connection issues. If the unbalance follows the supply (and moves when leads are rotated at the motor terminals under a controlled procedure), the supply is suspect. Lead rotation tests must be done with proper lockout and procedure.

#### Winding Resistance

With power off and locked out, and the motor leads disconnected from the drive or starter:

| Measurement | Expected | Interpretation |
| --- | --- | --- |
| Phase-to-phase resistance (U-V, V-W, W-U) | Three nearly equal values | Balanced windings |
| One reading significantly different | Not equal | Shorted turns, bad connection, or open winding |
| Infinite (OL) between any pair | Open | Open winding or lost connection |

Winding resistance for larger motors is very low (fractions of an ohm), so an ordinary multimeter may not resolve differences; use a milliohm meter or low-resistance ohmmeter and a four-wire method. Compare to nameplate or manufacturer data or to previous baseline measurements, and correct for temperature when comparing.

#### Insulation Resistance (Megohmmeter Testing)

An **insulation resistance (IR) test** applies a DC test voltage between the windings and ground and measures leakage. It detects moisture, contamination, and insulation degradation.

**Procedure outline**

1. Lock out and verify zero energy.
2. **Disconnect the motor from the drive or starter.** Never apply a megohmmeter test voltage through a drive or electronic equipment.
3. Discharge any residual charge on the windings.
4. Select the test voltage appropriate for the motor voltage rating (commonly 500 V DC for motors rated up to about 600 V, with higher test voltages for higher ratings; follow the applicable standard such as IEEE 43 and the manufacturer's guidance).
5. Connect one lead to the motor frame (ground) and the other to the winding conductor.
6. Apply the voltage for the prescribed duration (commonly 1 minute) and record the reading and the winding temperature.
7. Discharge the winding after the test.

A commonly cited minimum guideline from IEEE 43 is:

$$IR_{min} \approx kV_{rated} + 1\ \text{M}\Omega$$

where $kV_{rated}$ is the rated motor voltage in kV, and the result is the minimum insulation resistance in megohms at 40 °C (for typical random-wound modern windings, other minimum values apply to older insulation systems and form-wound machines). For a 460 V motor, the formula gives about $0.46 + 1 = 1.46\ \text{M}\Omega$, although many sites specify a much higher practical threshold (for example, 100 MΩ or higher for modern insulation). Confirm the criteria in your site's procedure.

**Polarization Index (PI)** provides a trend-based test:

$$PI = \frac{IR_{10\,min}}{IR_{1\,min}}$$

A low PI suggests moisture or contamination. Interpretation criteria are standard- and insulation-class-dependent [consult IEEE 43].

**Key Points**

- Insulation resistance decreases as temperature rises, so **trend** readings and correct them to a common reference temperature.
- A single reading is less useful than a trend over time.
- Never use a megohmmeter with the drive connected.

#### Checking the Motor Cable

Cable faults between the drive and the motor are a frequent source of ground-fault and overcurrent trips, particularly with long cable runs and VFD operation.

| Check | Method |
| --- | --- |
| Insulation to ground | Megohmmeter with the cable disconnected at both ends |
| Phase-to-phase continuity | Continuity and resistance measurement |
| Cable damage | Visual inspection, especially at bends, glands, and cable carriers |
| Shield or grounding | Verify the shield termination and grounding conductor |
| Cable length | Compare with the drive's maximum rated cable length |

### Understanding the Drive

#### Variable Frequency Drive Architecture

A VFD converts fixed-frequency AC to adjustable-frequency, adjustable-voltage AC through three stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" font-family="sans-serif" font-size="12">
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">VFD Power Stages and Diagnostic Test Points (svg_diagram)</text>
<rect x="20" y="70" width="110" height="70" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="75" y="100" text-anchor="middle" fill="currentColor">AC Input</text>
<text x="75" y="118" text-anchor="middle" fill="currentColor">L1 L2 L3</text>
<rect x="190" y="70" width="130" height="70" rx="6" fill="none" stroke="#d9822b" stroke-width="2" />
<text x="255" y="100" text-anchor="middle" fill="currentColor">Rectifier</text>
<text x="255" y="118" text-anchor="middle" fill="currentColor">(AC to DC)</text>
<rect x="380" y="70" width="130" height="70" rx="6" fill="none" stroke="#d9822b" stroke-width="2" />
<text x="445" y="95" text-anchor="middle" fill="currentColor">DC Bus</text>
<text x="445" y="112" text-anchor="middle" fill="currentColor">Capacitors</text>
<text x="445" y="128" text-anchor="middle" fill="currentColor">(+ / -)</text>
<rect x="570" y="70" width="110" height="70" rx="6" fill="none" stroke="#d9822b" stroke-width="2" />
<text x="625" y="95" text-anchor="middle" fill="currentColor">Inverter</text>
<text x="625" y="112" text-anchor="middle" fill="currentColor">(IGBTs)</text>
<text x="625" y="128" text-anchor="middle" fill="currentColor">DC to AC</text>
<rect x="570" y="180" width="110" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" />
<text x="625" y="203" text-anchor="middle" fill="currentColor">Motor</text>
<text x="625" y="219" text-anchor="middle" fill="currentColor">T1 T2 T3</text>
<line x1="130" y1="105" x2="190" y2="105" stroke="#888" stroke-width="1.5" />
<line x1="320" y1="105" x2="380" y2="105" stroke="#888" stroke-width="1.5" />
<line x1="510" y1="105" x2="570" y2="105" stroke="#888" stroke-width="1.5" />
<line x1="625" y1="140" x2="625" y2="180" stroke="#888" stroke-width="1.5" />
<rect x="380" y="180" width="130" height="50" rx="6" fill="none" stroke="#888" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="445" y="203" text-anchor="middle" fill="currentColor">Brake chopper /</text>
<text x="445" y="219" text-anchor="middle" fill="currentColor">resistor (optional)</text>
<line x1="445" y1="140" x2="445" y2="180" stroke="#888" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="75" y="160" text-anchor="middle" fill="currentColor">Check: input</text>

<text x="75" y="175" text-anchor="middle" fill="currentColor">voltage, fuses</text>

<text x="255" y="160" text-anchor="middle" fill="currentColor">Check: diode</text>

<text x="255" y="175" text-anchor="middle" fill="currentColor">test (power off)</text>

<text x="445" y="250" text-anchor="middle" fill="currentColor">Check: DC bus voltage</text>

<text x="625" y="160" text-anchor="middle" fill="currentColor">Check: output</text>

<text x="625" y="175" text-anchor="middle" fill="currentColor">current, IGBTs</text>

</svg>

The approximate DC bus voltage of a drive fed from a three-phase supply is:

$$V_{DC} \approx \sqrt{2} \times V_{LL}$$

**Example**

For a 480 V line-to-line supply:

$$V_{DC} \approx 1.414 \times 480 \approx 679\ \text{V}$$

For a 400 V supply, approximately 566 V. A DC bus value that is much lower than expected indicates a low supply, a failed rectifier leg, a phase loss, or capacitor degradation. A bus much higher than expected during deceleration indicates regeneration from the motor (the motor acts as a generator), which can trip overvoltage faults.

The relationship between output frequency and voltage for a standard volts-per-hertz (V/Hz) control mode is approximately:

$$\frac{V}{f} = \text{constant} = \frac{V_{rated}}{f_{rated}}$$

This maintains the magnetic flux in the motor. At low frequencies, a voltage boost compensates for stator resistance drop. Incorrect V/Hz settings produce overheating, poor torque, or overcurrent trips.

#### Drive Control Interfaces

| Interface | Signals | Typical Faults |
| --- | --- | --- |
| **Digital inputs** | Run, stop, reverse, reset, enable, preset speeds | Miswired common, wrong source/sink configuration, noise, stuck input |
| **Analog inputs** | 0-10 V or 4-20 mA speed reference | Wrong signal type selected, scaling, loss of reference, ground loops |
| **Relay or digital outputs** | Run, fault, at speed | Wrong parameter assignment, contact rating exceeded |
| **Analog outputs** | Speed or current feedback | Scaling mismatch |
| **Fieldbus or Ethernet** | Control word, reference, status word, parameters | Address conflict, wrong data mapping, timeout, cable fault |
| **Safe Torque Off (STO) and safety inputs** | Hardware disable of torque | Open safety circuit, wiring, safety relay not reset |
| **Encoder or feedback inputs** | Position or speed feedback | Loose coupling, noise, wrong encoder type or resolution |

**Key Points**

- Many drives will not run unless **enable** and **STO** inputs are satisfied, even if a run command is present. Verify the whole enable chain.
- Check the **control source parameter** (terminals, network, keypad) and the **reference source parameter**; a drive left in local or keypad mode ignores PLC commands.
- Do not bypass or jumper safety inputs (such as STO) to test. Follow the safety system procedures.

### Common Drive Faults and Diagnosis

Fault names and codes differ by manufacturer, but the categories are widely shared. Confirm the specific meaning and recommended actions in the drive's manual.

| Fault Category | Typical Causes | Diagnostic Actions |
| --- | --- | --- |
| **Overcurrent / short circuit** | Motor or cable short, ground fault, too-short acceleration time, locked rotor, mechanical jam, wrong motor parameters | Disconnect the motor and test the cable and winding insulation; check mechanical freedom; review acceleration time and torque boost; verify motor data |
| **Ground fault / earth fault** | Insulation breakdown, moisture, damaged cable, long cable capacitance | Megohmmeter test of the motor and cable (drive disconnected); inspect glands and conduit |
| **Overvoltage (DC bus)** | Fast deceleration, overhauling load, high line voltage, missing or failed braking resistor | Lengthen the deceleration time, check the braking resistor and chopper, check the supply voltage, enable overvoltage controller if available |
| **Undervoltage** | Supply sag, loose power connection, blown input fuse, upstream breaker trip, phase loss | Measure input voltage under load, inspect terminals and fuses, check for brownouts |
| **Input phase loss** | Blown fuse, open contactor contact, loose lug, upstream fault | Measure all three phases at the drive input with the drive energized (qualified persons, correct PPE) |
| **Output phase loss** | Open motor lead, loose connection, failed motor winding, failed IGBT | Check motor leads and terminals, winding resistance |
| **Drive overtemperature** | Blocked airflow, dirty heatsink, failed cooling fan, high ambient temperature, overloading, high carrier frequency | Clean filters and heatsinks, check fans, check enclosure temperature and ventilation, review loading and carrier frequency |
| **Motor overload (electronic thermal)** | Real overload, wrong motor current setting, low-speed operation without cooling | Compare current with FLA, verify the overload parameter, check mechanical load |
| **Motor overtemperature (PTC or thermistor input)** | Overheating motor, sensor wiring fault | Check the motor temperature, thermistor resistance and wiring |
| **Overspeed or speed deviation** | Feedback problems, tuning issues, load slip | Check encoder, coupling, parameters, and tuning |
| **Communication fault** | Cable fault, termination issue, address duplication, PLC in stop, network configuration change | Check network LEDs, cable, configuration, and timeout parameters |
| **Parameter or configuration fault** | Corrupted parameters, mismatched replacement drive firmware, option card mismatch | Restore from backup, verify firmware and options |
| **Analog reference loss** | Broken wire, reference below 4 mA | Measure signal at the drive terminals, check the loss-of-reference parameter |
| **Brake or chopper fault** | Open or shorted braking resistor, overload | Resistor continuity and value check with the drive de-energized and the DC bus discharged |
| **Fan or cooling fault** | Failed fan, blocked ducts | Inspect and replace fans; fans are a wear item with a limited service life |

**Key Points**

- **Never reset a fault repeatedly** to "see if it clears." Repeated resets into a short circuit or ground fault can cause severe damage to the drive output stage.
- Record fault history, including time stamps and operating conditions, before resetting.
- When a drive trips on start with the motor disconnected, the drive or its output stage is suspect; when it trips only with the motor connected, suspect the motor, the cable, or the load.

### Diagnostic Measurements on Drives

#### Input-Side Checks

| Measurement | Method | Notes |
| --- | --- | --- |
| Input voltage (all three phases) | Meter on line-to-line terminals, energized | Compare against the rating; check balance |
| Input fuses | Continuity or voltage-drop test, de-energized | Check fuse type and rating match specification |
| Input contactor or breaker | Voltage across the device | A large voltage drop across closed contacts indicates wear |
| Input rectifier diodes | Diode test across the rectifier terminals with power off and the DC bus discharged | Compare phase readings; a shorted or open diode indicates a failed rectifier. Method depends on the drive design [consult the manual] |

#### DC Bus Check

1. Remove power and wait the time specified by the manufacturer.
2. Measure DC bus voltage at the designated test points or bus terminals (typically labeled DC+ and DC-, or P and N).
3. Confirm that the voltage is near zero before touching power components.

A healthy energized bus follows the $\sqrt{2} \times V_{LL}$ relationship. A bus that sags significantly under load or shows large AC ripple can indicate degraded capacitors, input phase loss, or an inadequate supply.

#### Output-Side Checks

Standard multimeters often give misleading readings on drive outputs because of the pulse-width-modulated (PWM) waveform. A clamp meter or multimeter with a low-pass filter mode is preferred for output voltage, and the drive's own display for current and frequency is generally more reliable.

- Use the **drive display or monitor parameters** for output current, frequency, and voltage.
- Use a **clamp meter** on motor leads to compare actual phase currents (a true-RMS instrument rated for the application; accuracy of ordinary meters on VFD output may be limited).
- Use an **oscilloscope** for waveform analysis of motor voltage, noting that VFD outputs contain high-frequency switching. Use proper differential probes and safety practices.

#### Output Stage (IGBT) Checks

With the drive powered down and the DC bus fully discharged, a diode-test measurement across output terminals and the DC bus terminals can reveal shorted or open IGBT/diode paths. Results should be compared between phases (all three should be similar). Many drives require specific procedures and prohibit certain tests, so use the manufacturer's service documentation. A failed output stage is often accompanied by blown input fuses or immediate short-circuit trips.

### Diagnosing Common Symptoms

#### Motor Will Not Start

| Check | What to Look For |
| --- | --- |
| PLC output and logic | Is the run command ON? Are interlocks, permissives, and overload auxiliary contacts satisfied? |
| Control power | 24 VDC or 120 VAC present at the starter coil or drive control terminals |
| Contactor coil | Coil voltage present and within tolerance; coil resistance good |
| Overload relay | Tripped? Reset and investigate the cause |
| Drive enable chain | Run, enable, STO, and e-stop inputs all satisfied |
| Drive control source | Drive set to the correct control location (terminal or network) |
| Drive fault | Active fault shown on the display |
| Motor leads and power | Voltage at motor terminals when commanded |
| Mechanical | Shaft free to rotate (locked out), brake released |
| Brake coil (motors with brakes) | Brake release voltage present; brake not seized |

#### Motor Starts Then Trips

| Observation | Likely Direction |
| --- | --- |
| Trips immediately on start with an overcurrent code | Short circuit, ground fault, locked rotor, too-short acceleration time |
| Trips under load after some seconds | Overload, undersized motor or drive, mechanical drag |
| Trips during deceleration | Overvoltage from regeneration, deceleration too fast, braking resistor problem |
| Trips at a certain speed | Mechanical resonance, harmonics, speed-dependent load |
| Trips only when wet, hot, or after rain | Insulation moisture, ground fault |
| Trips at start-up of other equipment | Supply voltage dip, shared supply problems |

#### Motor Runs at the Wrong Speed

1. Verify the **speed reference** at the PLC and at the drive input (analog measurement or network value).
2. Check **scaling** (PLC engineering units to drive reference units, and minimum and maximum frequency parameters).
3. Verify **frequency limits** and ramp settings.
4. Check the drive's **actual output frequency** against the reference.
5. Compare **motor shaft speed** (tachometer) with output frequency and nameplate: slip should be consistent with load.
6. Check for mechanical ratio changes: belts, gearboxes, and couplings.

For a 0-10 V reference and a 0-60 Hz drive range, the expected output frequency is:

$$f_{out} = f_{min} + \frac{V_{ref}}{10} \times (f_{max} - f_{min})$$

**Example**

For $f_{min} = 0\ \text{Hz}$, $f_{max} = 60\ \text{Hz}$, and a measured reference of $4.5\ \text{V}$:

$$f_{out} = 0 + \frac{4.5}{10} \times 60 = 27\ \text{Hz}$$

If the PLC sends 50% but the drive shows a different frequency, check whether the analog input is configured for 0-10 V or 4-20 mA, and whether the drive's scaling parameters match.

#### Motor Overheating

| Possible Cause | Check |
| --- | --- |
| Overloading | Measure current and compare with FLA |
| Poor cooling | Clean fins and fan covers, verify ventilation, check the fan (for TEFC motors) |
| Low-speed operation | Self-cooled motors lose cooling at low speed; consider an auxiliary blower |
| Voltage imbalance or low voltage | Measure supply |
| High ambient temperature | Measure and compare with rating |
| VFD effects | High carrier frequency, long cable reflections, harmonics, undersized motor insulation |
| Bearing friction | Check bearing temperature, noise, and lubrication |
| Frequent starts | Compare the starting frequency with duty rating |
| Winding damage | Resistance and insulation tests |

#### Vibration and Noise

| Symptom | Possible Causes |
| --- | --- |
| Vibration at 1x rotational speed | Unbalance, bent shaft, loose mounting |
| Vibration at 2x rotational speed | Misalignment, looseness |
| High-frequency noise | Bearing wear or lubrication problems |
| Twice line frequency hum (120 Hz on a 60 Hz supply) | Electrical issues such as rotor bar problems or voltage imbalance [vibration analysis interpretation depends on equipment and expertise] |
| Noise that changes with drive carrier frequency | PWM switching noise, resonance |
| Vibration only at certain speeds | Resonance; use skip frequencies in the drive |

Vibration analysis and diagnosis typically require specialized equipment and training; the table lists common starting hypotheses, not definitive diagnoses.

#### Nuisance Trips and Erratic Behavior

Common causes include electrical noise (EMI) and poor installation practices.

| Practice | Purpose |
| --- | --- |
| Use shielded motor cable with proper 360-degree shield termination | Reduces radiated and conducted noise |
| Separate power and control wiring | Prevents noise coupling into analog and digital signals |
| Maintain proper grounding and bonding | Provides a low-impedance return path |
| Use shielded twisted-pair cable for analog references | Reduces noise pickup |
| Add line reactors, DC chokes, or filters where appropriate | Reduces harmonics and supply disturbances |
| Add output reactors or dv/dt filters for long cables | Reduces voltage reflection and motor stress |
| Keep cable length within the drive rating | Avoids overcurrent trips from cable capacitance |

### Diagnosing Soft Starters and Across-the-Line Starters

#### Across-the-Line (DOL) Starters

| Component | Diagnostic Check |
| --- | --- |
| Control circuit | Control voltage, e-stop, stop button, overload auxiliary contact, PLC output |
| Contactor coil | Voltage under load, resistance |
| Contactor power contacts | Voltage drop across closed poles (de-energized inspection for pitting, welding, and wear) |
| Overload relay | Setting versus motor FLA, trip class, reset type, auxiliary contacts |
| Motor protection circuit breaker or fuses | Correct rating, tripped indicator |
| Motor | Winding resistance, insulation, mechanical condition |

A contactor that **chatters** is commonly the result of low control voltage, a loose connection in the control circuit, or electrical noise. Measure the coil voltage while it is commanded ON and while other loads are switching.

#### Soft Starters

Soft starters control motor voltage during starting (using thyristors, also called SCRs) and are often bypassed by a contactor once the motor reaches speed.

| Symptom | Likely Causes |
| --- | --- |
| Motor does not start | Missing control signal, phase loss, shorted SCR, parameter mismatch |
| Trips on start | Current limit too low, ramp time incorrect, mechanical load |
| Overheating of the starter | High start frequency, long ramps, undersized unit |
| Bypass contactor does not close | Control wiring, coil failure, bypass parameter |
| Motor hums, will not turn | Low voltage, open phase, locked rotor, current limit set too low |

Shorted SCRs can allow the motor to start across the line when the starter is meant to be off, a potentially hazardous condition. Check for voltage at the motor terminals with the starter in the off state during de-energized and controlled testing procedures.

### Diagnosing Servo and Stepper Systems

| Symptom | Possible Causes | Checks |
| --- | --- | --- |
| Axis will not enable | STO open, drive fault, enable signal missing, communication loss | Drive display, enable chain, network status |
| Following error fault | Mechanical binding, load too high, wrong tuning, encoder issue | Command versus actual position trace, mechanical check, tuning parameters |
| Overcurrent fault | Cable short, motor short, tuning, mechanical jam | Cable and motor insulation, mechanical freedom |
| Position drift or lost counts | Encoder coupling slip, noise, shield fault, loose connector | Encoder cable and mounting, shield grounding |
| Vibration, buzzing, or oscillation | Gain too high, resonance, loose coupling | Tuning, mechanical stiffness |
| Overvoltage on deceleration | Regeneration energy, missing braking resistor | DC bus monitoring, braking resistor sizing |
| Homing failures | Home sensor fault, wrong home method, noise | Home sensor signal, parameters |
| Communication errors with motion network | Cabling, termination, cycle time configuration, device addressing | Network status, diagnostic counters |
| Motor overheating | Continuous torque beyond rating, poor cooling | RMS torque or current calculation, duty cycle review |

For servos, the **trace** or **scope** functions in the drive or motion software are very useful. Plot commanded position, actual position, following error, velocity, and torque or current to separate electrical, mechanical, and tuning issues.

Following error is defined as:

$$e_f = \theta_{command} - \theta_{actual}$$

A steadily growing following error under constant velocity suggests insufficient gain, mechanical lag, or torque limit reached. A sudden spike suggests collision, slip, or encoder error.

For stepper systems, missed steps result from excessive load, acceleration, resonance, or insufficient current setting. Open-loop steppers do not detect lost steps unless feedback is added.

### Diagnosing PLC-to-Drive Communications

#### Common Network Interfaces

| Interface Type | Examples | Typical Diagnostics |
| --- | --- | --- |
| Industrial Ethernet | EtherNet/IP, PROFINET, Modbus TCP, EtherCAT | Link and activity LEDs, IP address and device name, switch port status, module status in the PLC |
| Serial fieldbus | Modbus RTU, PROFIBUS-DP | Baud rate, parity, address, termination, cable, shield |
| Hardwired | Digital and analog I/O | Terminal measurements |

#### Verification Steps

1. **Check physical layer:** cable, connectors, link LEDs, switch port status.
2. **Check addressing:** IP address, device name, node address, and subnet agree between the PLC configuration and the drive.
3. **Check configuration match:** the PLC's I/O configuration must match the drive's data mapping (input and output sizes, assembly or telegram selection).
4. **Check device status:** PLC diagnostic buffer or module status for the drive (connection fault, timeout, mismatched identity).
5. **Check the control word and status word online:** confirm what the PLC sends and what the drive returns. Many drives follow a state-machine model (for example, ready, switched on, operation enabled, fault) and require a specific sequence of control word bits to reach "running."
6. **Check the communication-loss behavior parameter:** drives can be set to stop, hold the last speed, or fault upon loss of communication. Verify the setting matches the application's safety needs.

```mermaid
stateDiagram-v2
    [*] --> NotReady
    NotReady --> ReadyToSwitchOn: Power and configuration OK
    ReadyToSwitchOn --> SwitchedOn: Enable command
    SwitchedOn --> OperationEnabled: Run command
    OperationEnabled --> SwitchedOn: Stop command
    OperationEnabled --> Fault: Fault condition
    SwitchedOn --> Fault: Fault condition
    Fault --> NotReady: Fault reset
```

The state diagram is a generic illustration of a drive state machine. Actual state names, control word bits, and sequences are defined by the drive profile (for example, vendor-specific profiles or standardized profiles) and are drive-specific.

**Example**

Structured Text pattern for a drive command with a proof-of-action check:

```pascal
// Assumes: Run_Req (BOOL, operator or sequence request)
//          Drv_Ready, Drv_Running, Drv_Fault (BOOL, from drive status)
//          Drv_RunCmd (BOOL, to the drive)
//          TON_Start (TON), TON_Stop (TON)

Drv_RunCmd := Run_Req AND Drv_Ready AND NOT Drv_Fault AND Safety_OK;

// Expect "running" feedback within 3 s of the command
TON_Start(IN := Drv_RunCmd AND NOT Drv_Running, PT := T#3s);
Fault_Drive_NoStart := TON_Start.Q;

// Expect "running" to drop within 10 s of the stop request
TON_Stop(IN := NOT Drv_RunCmd AND Drv_Running, PT := T#10s);
Fault_Drive_NoStop := TON_Stop.Q;

// Latch faults until reset
IF Fault_Drive_NoStart OR Fault_Drive_NoStop OR Drv_Fault THEN
    Drive_Alarm := TRUE;
END_IF;
IF Alarm_Reset THEN
    Drive_Alarm := FALSE;
END_IF;
```

**Output**

| Condition | Result |
| --- | --- |
| Drive starts within 3 s | No alarm |
| Drive does not report running within 3 s | `Fault_Drive_NoStart` set; alarm latched |
| Drive does not stop within 10 s | `Fault_Drive_NoStop` set; alarm latched |
| Drive reports its own fault | `Drive_Alarm` latched until reset |

Timer values are examples; select values from observed machine behavior. Syntax details vary among IEC 61131-3 implementations.

### Condition Monitoring and Predictive Maintenance

Monitoring trends often reveals degradation before failure.

| Parameter | What a Trend May Indicate |
| --- | --- |
| Motor current at constant load | Rising current suggests mechanical wear, bearing friction, or process change |
| Drive heatsink temperature | Rising trend suggests blocked airflow or fan degradation |
| DC bus voltage ripple | Increase may indicate capacitor aging or supply issues |
| Motor temperature (PTC, RTD) | Rising trend suggests cooling or loading problems |
| Vibration | Increasing levels suggest bearing wear, misalignment, or unbalance |
| Start and stop acceleration times | Changes suggest load or mechanical changes |
| Drive operating hours and fan hours | Plan fan and capacitor replacement |
| Number of starts | Compare with duty rating and contactor life |
| Fault frequency | Repeating faults indicate a persistent root cause |
| Insulation resistance trend | Declining values suggest moisture or aging |

Many drives expose these values over a fieldbus, so a PLC can log and alarm on them. The alarm thresholds should come from baseline measurements of the specific machine in a healthy state, not from generic values.

A useful early-warning approach is to compute a baseline and a percentage deviation:

$$\Delta I_{\%} = \frac{I_{now} - I_{baseline}}{I_{baseline}} \times 100\%$$

A current increase at the same load and speed compared with the baseline raises an alert for inspection.

### Drive Replacement and Commissioning Checks

When replacing a drive or motor:

| Step | Purpose |
| --- | --- |
| Verify the part number, rating, firmware, and option cards | Avoid mismatches |
| Restore parameters from a backup, then verify the critical ones (motor data, control source, limits, ramps, I/O assignments) | Restore configuration |
| Confirm the motor nameplate parameters entered in the drive | Correct protection and control |
| Verify the wiring, shielding, and grounding | Prevent noise and safety issues |
| Check the direction of rotation with the load disconnected (when practical) | Prevent mechanical damage |
| Check the STO and e-stop function using the site procedure | Verify safety function |
| Run an autotune or identification routine if applicable | Optimize control (follow the manual) |
| Test the PLC communications and fault handling | Confirm integration |
| Run under load and record current, temperature, and speed | Baseline for future diagnostics |
| Update documentation and the parameter backup | Maintain records |

**Key Points**

- Keep **current parameter backups** of every drive. Without one, replacement drives require manual reconfiguration, which risks errors.
- Direction-of-rotation checks and first starts should be done with attention to what the motor is mechanically connected to (pumps and fans can be damaged by reverse rotation).
- Safety function checks must follow the validated safety procedure for the machine.

### Preventive Maintenance

| Practice | Interval Guidance |
| --- | --- |
| Clean drive heatsinks, filters, and enclosure vents | Based on environment (dust level), such as monthly to quarterly |
| Inspect and check cooling fans | Per manufacturer's life and environment |
| Retorque power terminations | Periodic, per site procedure and manufacturer torque specifications |
| Inspect contactor contacts | Based on duty and starts |
| Check motor bearings (lubrication, noise, temperature) | Per manufacturer's schedule |
| Check cable condition, glands, and shield terminations | Periodic visual inspection |
| Thermographic (infrared) inspection of connections | Periodic, under load, by qualified persons |
| Insulation resistance trend testing | Per site program, often annually or per criticality |
| Capacitor reform of drives stored for long periods | Per manufacturer's instructions |
| Verify enclosure environment (temperature, humidity, contamination) | Periodic |
| Backup drive parameters after any change | After every modification |

Intervals depend on the environment, duty cycle, and manufacturer guidance, and the values above are only starting points.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Resetting faults repeatedly without investigation | Damaged drive output stage, lost evidence | Record the fault, find the cause first |
| Megohmmeter test with the drive connected | Destroyed drive electronics | Disconnect the motor from the drive first |
| Touching drive power terminals before the DC bus is discharged | Electric shock | Wait the specified time and measure the DC bus |
| Wrong motor data entered in the drive | Nuisance trips, overheating, poor control | Enter nameplate values and verify |
| Wrong control source or reference source | Drive ignores the PLC | Check the control and reference source parameters |
| Bypassing STO or safety inputs | Serious injury risk | Follow the safety procedure |
| Ignoring mechanical causes | Repeat failures | Rotate by hand (locked out), check couplings, bearings, alignment |
| Using ordinary meters for VFD output voltage | Misleading readings | Use appropriate instruments or the drive's display |
| Oversized overload settings | Motor damage without a trip | Set according to nameplate FLA and service factor |
| Unprotected long cable runs | Reflection voltage, insulation damage | Use rated cable, reactors, or filters |
| No parameter backup | Slow, error-prone replacement | Back up all parameters after commissioning and changes |
| Ignoring a communication-loss setting | Unexpected behavior if the network fails | Configure and test the loss-of-communication response |
| Skipping root-cause analysis | Recurring failures | Investigate load, environment, and installation |

### Quick Reference: Symptom to Probable Cause

| Symptom | First Checks | Probable Causes |
| --- | --- | --- |
| Drive shows no display | Input voltage and fuses | Supply loss, blown fuse, failed power supply |
| Drive will not run, no fault | Enable chain, control source, reference | Enable or STO open, wrong control source, no reference |
| Overcurrent on start | Motor and cable insulation, mechanical freedom | Short, ground fault, jam, too-short ramp |
| Overvoltage on stop | Decel time, braking resistor | Regeneration, missing braking, high line voltage |
| Undervoltage trips | Input voltage under load | Supply sag, loose connection, phase loss |
| Overtemperature | Fans, filters, ambient temperature | Cooling failure, overload, blocked airflow |
| Motor runs rough | Output phase balance, mechanical condition | Open phase, bearing, misalignment, tuning |
| Motor speed wrong | Reference, scaling, parameters | Wrong signal type, scaling, limits, slip |
| Motor hot | Current, cooling, supply balance | Overload, low-speed cooling loss, imbalance |
| Contactor chatters | Coil voltage while commanded | Low control voltage, loose connection, noise |
| Intermittent stops | Min/Max supply, fault history, wiring | Voltage dips, EMI, loose terminals |
| Communication fault | LEDs, address, cable, PLC status | Network problems, configuration mismatch |

### Best Practices

1. **Prioritize safety:** LOTO, verify zero energy, discharge the DC bus, and do not defeat safety circuits.
2. **Record before resetting:** capture the fault code, history, and operating conditions.
3. **Use the drive's own diagnostics:** monitor parameters, fault logs, and trace tools provide more detail than external meters.
4. **Split the problem:** PLC command, drive input, drive output, motor, and load.
5. **Disconnect to isolate:** separate the motor and cable from the drive for testing where appropriate and safe.
6. **Verify nameplate data in the drive's parameters:** many problems arise from incorrect motor setup.
7. **Include the mechanical system:** coupling, bearings, belts, gearboxes, and the driven machine.
8. **Trend values** such as current, temperature, and vibration to detect degradation.
9. **Maintain parameter backups** and documentation for every drive.
10. **Build diagnostics into the PLC program:** proof-of-action timers, fault capture, first-out indication, and drive status logging.
11. **Follow manufacturer documentation,** since parameters, fault codes, and service procedures are device-specific.

**Key Points**

- Diagnosing motors and drives is a layered process that moves from the PLC command to the drive, to the cabling and motor, to the mechanical load.
- Behavior, fault codes, test methods, and safety procedures vary by manufacturer, model, and installation. Verify with the official documentation.
- This reference is general technical guidance and does not replace site procedures, manufacturer instructions, or applicable electrical and machine safety codes.

### Next Steps and Practice

1. Locate the nameplate of a training motor and calculate synchronous speed, slip, and expected current at several loads.
2. Practice reading and recording a drive's fault history, and map each fault to a category and a likely cause.
3. On a trainer with the motor disconnected and locked out, measure winding resistance and perform a supervised insulation resistance test on the motor alone.
4. Configure a drive's control source and reference source for terminals and for a network, and observe what happens when each is incorrectly set.
5. Build a PLC routine with proof-of-action timers and a latching drive fault alarm, and test it by deliberately removing the run feedback.
6. Use online monitoring to compare the PLC's commanded speed, the drive's reference, and the measured output frequency.
7. Create a baseline log of current, heatsink temperature, and cycle time for a motor, and set a percentage-deviation warning.
8. Practice a drive replacement drill: restore parameters, verify motor data, check direction with the load decoupled, and test the safety function per procedure.

**Related Topics**

- Variable Frequency Drive Parameters and Configuration
- Motor Protection and Overload Relays
- Soft Starter Operation and Troubleshooting
- Servo Drive Tuning and Motion Diagnostics
- Industrial Network Diagnostics (EtherNet/IP, PROFINET, Modbus)
- Safe Torque Off and Machine Safety Functions
- Grounding, Shielding, and EMI Mitigation for Drives
- Insulation Resistance and Motor Testing
- Vibration Analysis and Predictive Maintenance
- Braking Resistors and Regeneration Management
- Diagnosing Sensors and Actuators
- Using Multimeters and Loop Calibrators
- Lockout/Tagout and Electrical Safety