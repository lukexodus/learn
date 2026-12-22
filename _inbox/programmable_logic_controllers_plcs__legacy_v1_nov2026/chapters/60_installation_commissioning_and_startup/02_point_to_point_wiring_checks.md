## Point to Point Wiring Checks

Point to point wiring checks verify that every conductor in a PLC control system is physically connected from its source terminal to its destination terminal exactly as the approved electrical drawings specify. They are performed after installation and termination and before power is applied to the control system. Each wire is traced ("rung out") end to end, then checked for correct termination, insulation integrity, polarity, labeling, and mechanical tightness.

**Key Points**

- A point to point check proves **wiring correctness** (this wire goes from here to there), not **signal functionality** (the PLC tag changes when the device operates). The two are complementary.
- The check is performed de-energized, with the circuit isolated and locked out, and usually before any module, drive, or field device is energized.
- Typical outputs are a signed check sheet per cable or wire, red-lined as-built drawings, and a punch list of corrections.
- Most field wiring defects (crossed wires, swapped polarity, loose terminals, wrong terminal block) are caught here, where correction costs minutes instead of hours of live troubleshooting.
- Acceptance criteria come from the project specification, the applicable standard, and device datasheets. The values below are typical, not universal.

### Purpose and Scope

| Objective | Description |
| --- | --- |
| Termination accuracy | Every conductor lands on the terminal shown on the schematic, terminal plan, and cable schedule |
| Circuit continuity | No open circuits, high-resistance joints, or broken strands |
| Isolation | No unintended shorts between conductors or between conductors and earth |
| Identification | Wire numbers, ferrules, cable tags, and terminal labels match the drawings |
| Polarity and phasing | DC polarity, thermocouple polarity, and three-phase sequence are correct |
| Mechanical integrity | Terminals are torqued, ferrules are crimped properly, strain relief is in place, and shields are terminated per design |
| Documentation | Deviations are recorded and as-built drawings updated |

**In scope:** control panel internal wiring, field cables between panel and junction boxes or devices, power distribution to the PLC and I/O, discrete and analog signal cables, communication cabling, and safety circuit wiring.

**Out of scope (separate activities):** logic testing, loop calibration, and device tuning. These rely on the physical wiring being correct first.

### Position Relative to Related Commissioning Activities

| Activity | Question answered | State of system |
| --- | --- | --- |
| Visual installation inspection | Is it built to the drawing and workmanship standard? | De-energized |
| **Point to point wiring check** | Is every wire connected to the right place, and is it electrically sound? | De-energized |
| Insulation and earth bonding tests | Is insulation intact and protective bonding continuous? | De-energized, electronics isolated |
| Power-up and supply verification | Are supply voltages correct and stable? | Energized in stages |
| I/O checkout (signal test) | Does the field device change the correct PLC address? | Energized |
| Loop check | Does the instrument signal scale correctly end to end (sensor to HMI value)? | Energized |
| Functional/logic test | Does the control sequence behave as specified? | Energized |

### Safety Prerequisites

Electrical safety takes precedence over schedule.

- **Lockout/tagout (LOTO):** Isolate all upstream sources, apply personal locks and tags, and prove the circuit dead with a rated voltmeter using the "test–verify–test" method (test the meter on a known source, test the target, re-test the meter).
- **Qualified personnel:** Work should be performed by persons qualified under the applicable regime (for example, NFPA 70E and OSHA 29 CFR 1910.147 in the United States, or local equivalents). Verify the editions and jurisdiction that apply to your site.
- **Foreign voltages:** Panels often contain circuits fed from other sources (interlocks from other panels, 24 V DC from remote supplies, UPS outputs). Confirm that all sources are isolated, not just the main disconnect.
- **Stored energy:** Allow capacitors in drives and power supplies to discharge and verify residual voltage.
- **Hazardous areas:** Do not apply insulation testers or non-certified instruments to circuits in classified areas or to intrinsically safe loops. Follow the certified system documentation and site hot-work or permit procedures.
- **Test equipment:** Use instruments with a measurement category rating suitable for the location, current calibration stickers, and undamaged leads.
- **Protect electronics:** Lift or isolate PLC I/O terminals, drives, soft starters, transmitters, and surge-protective devices before high-voltage tests (see Insulation Resistance Testing).

### Documents and Prerequisites

| Document | Use |
| --- | --- |
| Electrical schematics (latest approved revision) | Defines intended connections and wire numbers |
| Terminal plan / terminal block schedule | Maps each terminal strip position |
| Cable schedule | Lists cable tag, type, core count, length, and from/to locations |
| I/O list | Maps field device, cable, terminal, module channel, and PLC address |
| Instrument loop diagrams | Defines the wiring of transmitters and final elements |
| Panel layout and installation drawings | Locates equipment and junction boxes |
| Vendor datasheets and installation manuals | Terminal torque values, wire size ranges, supply tolerances |
| Blank check sheets and red-line drawing set | Record results and deviations |

Before starting, confirm that terminations are complete, cable tags and ferrules are installed, and the drawing revision on hand matches the revision issued for construction.

### Test Instruments

| Instrument | Typical use |
| --- | --- |
| Digital multimeter (DMM) with continuity buzzer | Continuity, resistance, polarity, supply voltage |
| Continuity/wire tracer with remote unit (tone generator) | Identifying conductors in multi-core cables when the far end is remote |
| Insulation resistance tester (500 V DC class) | Insulation resistance between conductors and to earth |
| Low-resistance ohmmeter (micro-ohmmeter) | Protective bonding and earth continuity |
| Loop calibrator / mA simulator | Analog signal checks (used mainly at the I/O check stage) |
| Phase rotation meter | Three-phase sequence on motor and supply circuits |
| Torque screwdriver and torque wrench | Verifying terminal tightening |
| Network cable tester or certifier | Ethernet wire-map and performance certification |
| Paint marker or torque stripe | Marking verified terminals |
| Two-way radios or phones | Coordinating from/to personnel |

### Types of Checks

#### 1. Visual and Mechanical Inspection

Perform this before any electrical measurement:

- Wire number and ferrule match the drawing at both ends.
- Ferrules are the correct size and fully crimped, with no stray strands.
- Only one conductor per terminal unless the terminal is rated for two.
- Insulation is stripped to the correct length and is not trapped under the clamp.
- Conductor color or type matches the specification (for example, DC positive/negative colors, thermocouple extension wire).
- Cable glands are tight and cable entries are sealed; shields and drains are terminated as designed.
- No visible damage, kinks, pinched insulation, or excessive bend radius violations.
- Terminal jumpers, bridges, and end stops are installed as drawn.
- Spare conductors are insulated and tagged (not left bare).

#### 2. Terminal Torque Verification

Loose terminations cause intermittent faults and heating. Tighten or verify to the terminal manufacturer's torque value with a calibrated torque tool, and mark the screw with a torque stripe once verified. Spring-clamp terminals (push-in) are verified by a gentle pull test rather than torque.

#### 3. Continuity (Ring-Out)

Confirm that each conductor connects the two terminals shown on the drawing, and only those.

**Two-person method:** One person at each end uses a DMM in continuity mode or a tone generator. **Single-person method:** Temporarily loop a common conductor (for example, a spare core or the shield, if permitted) at the far end and test each conductor against it from the near end.

Always check both directions of the logic:

- **Positive:** the intended point responds (continuity present).
- **Negative:** no other terminal responds (no cross-connection).

Measuring actual resistance, not just the buzzer, helps detect high-resistance joints. Compare the reading with the calculated conductor resistance:

$$R = \rho \frac{L}{A}$$

where $\rho$ is resistivity ($\rho_{Cu} \approx 1.72 \times 10^{-8}\ \Omega \cdot m$ at 20 °C for copper), $L$ is conductor length in meters, and $A$ is cross-sectional area in square meters.

Temperature correction:

$$R_T = R_{20}\left[1 + \alpha (T - 20)\right]$$

with $\alpha \approx 0.00393\ /^{\circ}C$ for copper.

**Example**

An 80 m cable with 1.0 mm² copper conductors is installed at an ambient temperature of 40 °C.

Single conductor at 20 °C:

$$R = 1.72 \times 10^{-8} \times \frac{80}{1.0 \times 10^{-6}} \approx 1.38\ \Omega$$

Out-and-return loop (two conductors in series, shorted at the far end):

$$R_{loop,20} \approx 2.75\ \Omega$$

At 40 °C:

$$R_{loop,40} = 2.75 \times \left[1 + 0.00393 \times (40 - 20)\right] \approx 2.97\ \Omega$$

A DMM reading near 3 Ω is plausible. A reading of 15 Ω suggests a poor termination, a wrong conductor size, or a damaged strand and should be investigated. Test lead resistance should be zeroed or subtracted using the meter's relative mode, since leads can contribute several tenths of an ohm. **Note:** exact conductor resistance varies with the manufacturer's stranding and tolerance, so use the cable datasheet where available.

#### 4. Short Circuit and Cross-Connection Check

With continuity established, verify the absence of unintended connections:

- Each conductor against every other conductor in the same cable (or at minimum, the adjacent ones for large multi-core cables when using a tone generator).
- Each conductor against earth/shield. Expect an open circuit (or very high resistance) on a DMM.
- Positive and negative DC distribution rails against each other: expect an open circuit, aside from the connected load's resistance or a charging transient.

When checking a powered distribution circuit with connected loads, a finite resistance is expected. Compare against the sum of connected loads rather than expecting infinity.

#### 5. Polarity and Phasing

| Circuit | What to verify |
| --- | --- |
| 24 V DC distribution | Positive and negative landed on the correct rails and device terminals |
| DC-powered sensors | Brown/blue/black (or per datasheet) wired to the correct terminals; wrong polarity may damage some devices |
| Thermocouples | Positive and negative leg correct; extension wire type and color code match the thermocouple type and standard (ANSI and IEC color codes differ, so verify against the project specification) |
| RTDs | 2-, 3-, or 4-wire connections correct; lead identification confirmed |
| Three-phase supply | Phase sequence checked with a phase rotation meter to prevent reversed motor rotation |
| Encoder and pulse inputs | A, B, Z channels and supply/common correct |
| Communication cables | Pair assignment, A/B or +/- polarity |

**RTD lead check (Pt100, 3-wire):** The two conductors that connect to the same end of the element should read near 0 Ω between them (lead resistance only), and the third conductor should read about the element resistance plus lead resistance to either of the other two. A Pt100 element has $R_0 = 100\ \Omega$ at 0 °C and about 138.5 Ω at 100 °C.

#### 6. Insulation Resistance Testing

Insulation resistance (IR) testing applies a DC test voltage between conductors and earth to detect damaged insulation or moisture ingress.

$$I_{leak} = \frac{V_{test}}{R_{IR}}$$

With $V_{test} = 500\ V$ and a minimum acceptable $R_{IR} = 1\ M\Omega$, the leakage current is at most:

$$I_{leak} = \frac{500}{1 \times 10^{6}} = 0.5\ mA$$

IEC 60204-1 (electrical equipment of machines) specifies, for its insulation resistance test, 500 V DC with a minimum of 1 MΩ between power circuit conductors and the protective bonding circuit. Other standards, owner specifications, and cable manufacturers may specify different voltages and minimums, so confirm the applicable requirement.

**Critical precautions**

- **Never apply a 500 V insulation tester across PLC I/O terminals, analog modules, communication ports, or electronic devices.** Lift the field cables from the module side, or disconnect the devices, before testing.
- Disconnect or bridge out surge arresters, MOVs, and electronic loads that would conduct or be damaged.
- For low-voltage signal cables (4–20 mA, thermocouple, RTD, fieldbus), the owner specification may call for a lower test voltage (for example, 250 V or 100 V DC), or only a conductor-to-shield test. Follow the project specification.
- Discharge the cable after testing, since long cables store charge.
- Record temperature, since IR drops as temperature rises and varies with humidity.

#### 7. Protective Earth and Shield Verification

- **Protective bonding continuity:** Measure from the panel's main earth bar to exposed conductive parts (door, backplate, device frames, cable tray) with a low-resistance ohmmeter. Typical project criteria are very low resistance (a few tenths of an ohm or less), but the limit depends on the standard and the circuit's fault-loop design.
- **Shield and drain wires:** Confirm that the shield is terminated at the single point called for by the design (commonly one end for analog signals to avoid ground loops, or both ends with an equipotential bonding scheme for some high-frequency or fieldbus applications). Verify by continuity that the shield is not touching earth at the unintended end.
- **Cable tray and conduit bonding:** Confirm continuity across joints and sections.

#### 8. Power Supply and Distribution Checks (Pre-Energization)

Before connecting the PLC or applying power to the control system:

- Check resistance between positive and negative rails (should not be a dead short).
- Verify each fuse or breaker rating against the schematic.
- Confirm the supply voltage selection or jumper setting on equipment (for example, 120/230 V selector switches).
- Verify transformer tap connections.

During staged energization, verify the supply voltage at the PLC power terminals against the module datasheet tolerance (a common 24 V DC range is approximately 20.4–28.8 V, but this varies by product).

### Checks by Signal Type

#### Discrete Inputs (DI)

*Refresher:* A **sinking** input conducts current to the common (the field device supplies positive voltage); a **sourcing** input supplies the positive voltage to the device. Wiring must match the input module type.

Verify:

- Field contact from device terminal to PLC input terminal, then the common/return from the module to the supply.
- Normally open (N.O.) versus normally closed (N.C.) contacts match the drawing and the intended fail-safe design.
- For 3-wire proximity sensors: supply, common, and signal correctly placed; PNP (sourcing output) versus NPN (sinking output) matches the module.
- Absence of voltage on the input terminal when the device is open.

#### Discrete Outputs (DO)

- Output terminal to load (relay coil, solenoid, indicator) and load return.
- Fuse and suppression devices (diodes across DC coils, RC snubbers on AC inductive loads) installed with correct polarity.
- Relay output common points and isolation groups match the drawing.
- For transistor outputs, correct sink/source type.

#### Analog Inputs and Outputs (AI/AO)

*Refresher:* A 4–20 mA loop encodes the measured value as current, with 4 mA as 0 % and 20 mA as 100 %. A 2-wire transmitter is powered from the loop; a 4-wire transmitter has a separate power supply.

Verify:

- 2-wire loops: supply positive, transmitter terminals, and the input channel placed in series, with no accidental shunts to earth.
- 4-wire transmitters: power and signal conductors are separated and correctly identified.
- Loop-power compliance:

$$R_{max} = \frac{V_{supply} - V_{min,transmitter}}{0.020\ A}$$

For a 24 V supply and a transmitter minimum operating voltage of 10.5 V (datasheet-dependent), $R_{max} = \frac{24 - 10.5}{0.020} = 675\ \Omega$ total loop resistance (including the input shunt and cable) before the transmitter becomes starved.

- Shield terminated per design; signal and power cables not wired with a shared common that creates a ground loop.
- Voltage signals (0–10 V) use correct polarity and a shared reference only where the module design permits.

#### Temperature Inputs

- Thermocouple: polarity, extension wire grade, and compensation method match the module and thermocouple type.
- RTD: wiring configuration (2/3/4-wire) matches the module configuration and that lead compensation is intended.

#### High-Speed and Encoder Signals

- Differential pairs (A/A̅, B/B̅) kept as twisted pairs and not mixed with other pairs.
- Shield bonding as specified; encoder supply voltage correct for the device.

#### Communication Networks

| Medium | Checks |
| --- | --- |
| Ethernet (copper) | Wire map (pin-to-pin, no split pairs), correct pinout (T568A/B consistency), length and, where required, certification to the specified category |
| RS-485 / Modbus RTU | A/B (or +/−) polarity, common/reference conductor, termination resistor at both ends only (commonly 120 Ω, so with the bus unpowered about 60 Ω is expected between the two data lines on a properly terminated two-terminator bus; verify with the device manual) |
| CAN / DeviceNet | CAN_H/CAN_L polarity, V+ and V− supply wires, terminators at both ends |
| PROFIBUS DP | A/B polarity, bus termination switches set only at the segment ends, shield continuity |
| Fiber optic | Fiber polarity (Tx to Rx), connector cleanliness; light-level and OTDR testing are separate activities |

#### Safety Circuits

- Dual-channel wiring (for example, emergency stop with two contacts) shows two independent conductors with no cross connection between channels.
- Test pulse or short-circuit detection wiring is as specified by the safety relay or safety PLC manual.
- Reset circuits and feedback (monitoring) contacts are wired as drawn.
- Verification should be independently witnessed and documented per the project's functional safety plan.

### Step-by-Step Procedure

1. **Plan the scope.** Divide the installation into packages (by panel, cable, or I/O card) and prepare check sheets.
2. **Confirm drawing revision.** Use the latest approved revision, and mark a red-line set.
3. **Isolate and lock out.** Prove dead and attach tags.
4. **Perform visual and mechanical inspection.** Record workmanship issues.
5. **Verify torque** and apply torque stripes.
6. **Lift electronics.** Disconnect or isolate sensitive devices from circuits to be tested.
7. **Ring out each conductor.** Record from and to terminals, wire number, continuity and resistance.
8. **Check for shorts and cross connections.** Conductor to conductor and conductor to earth.
9. **Verify polarity and phasing.**
10. **Perform insulation resistance tests** at the specified voltage; record the value, temperature, and time.
11. **Verify earth bonding and shield terminations.**
12. **Reconnect** devices, restore the lifted wires, and verify that restored terminations are tight and correctly landed.
13. **Sign off the check sheet,** log punch items, and correct deviations.
14. **Re-test any rework** (a repaired termination is a new termination).
15. **Update the as-built drawings** and release the circuit for staged energization.

```mermaid
flowchart TD
    A["Obtain approved drawings and check sheets"] --> B["Isolate, lock out, prove dead"]
    B --> C["Visual and mechanical inspection"]
    C --> D["Torque verification"]
    D --> E["Lift or isolate sensitive electronics"]
    E --> F["Continuity ring-out end to end"]
    F --> G{"Matches drawing and no cross connections?"}
    G -- "No" --> H["Log deviation, correct wiring, re-test"]
    H --> F
    G -- "Yes" --> I["Polarity and phasing checks"]
    I --> J["Insulation resistance test"]
    J --> K{"Meets acceptance criteria?"}
    K -- "No" --> L["Locate fault, repair, re-test"]
    L --> J
    K -- "Yes" --> M["Earth bonding and shield checks"]
    M --> N["Restore lifted wires and verify tightness"]
    N --> O["Sign off check sheet and update as-builts"]
    O --> P["Release for staged energization"]
```

### Illustration of a Ring-Out Setup

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Point to Point Ring-Out Setup (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" />
<text x="360" y="24" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Point to Point Ring-Out Setup (svg_diagram)</text>
<rect x="30" y="60" width="170" height="190" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="115" y="82" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1f3a6e">Control Panel TB1</text>
<rect x="520" y="60" width="170" height="190" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="605" y="82" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#6b4e16">Junction Box JB-3</text>
<circle cx="200" cy="120" r="5" fill="#111111" />
<circle cx="200" cy="165" r="5" fill="#111111" />
<circle cx="200" cy="210" r="5" fill="#111111" />
<circle cx="520" cy="120" r="5" fill="#111111" />
<circle cx="520" cy="165" r="5" fill="#111111" />
<circle cx="520" cy="210" r="5" fill="#111111" />
<text x="190" y="124" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">TB1:5</text>
<text x="190" y="169" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">TB1:6</text>
<text x="190" y="214" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#111111">TB1:7</text>
<text x="530" y="124" font-family="Arial, sans-serif" font-size="11" fill="#111111">JB3:12</text>
<text x="530" y="169" font-family="Arial, sans-serif" font-size="11" fill="#111111">JB3:13</text>
<text x="530" y="214" font-family="Arial, sans-serif" font-size="11" fill="#111111">JB3:14</text>
<line x1="200" y1="120" x2="520" y2="120" stroke="#1b7f3b" stroke-width="3" />
<line x1="200" y1="165" x2="520" y2="165" stroke="#c0392b" stroke-width="3" />
<line x1="200" y1="210" x2="520" y2="210" stroke="#222222" stroke-width="3" />
<text x="360" y="112" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1b7f3b">Wire 101 (continuity expected)</text>
<text x="360" y="157" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#c0392b">Wire 102 (continuity expected)</text>
<text x="360" y="202" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222222">Wire 103 (continuity expected)</text>
<text x="360" y="245" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444444">Cable C-014, 3-core, 80 m</text>
<rect x="60" y="262" width="110" height="28" rx="4" fill="#ffffff" stroke="#111111" />
<text x="115" y="281" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">DMM (near end)</text>
<rect x="550" y="262" width="110" height="28" rx="4" fill="#ffffff" stroke="#111111" />
<text x="605" y="281" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Short or tone (far)</text>
</svg>

### Acceptance Criteria Summary

| Check | Method | Typical criterion (confirm per specification) |
| --- | --- | --- |
| Continuity | DMM resistance, leads zeroed | Present, value consistent with calculated conductor resistance |
| Cross connection | DMM between conductors | Open circuit (no continuity) |
| Conductor to earth | DMM or IR tester | Open circuit, or insulation resistance above the limit |
| Insulation resistance (power/control cable) | 500 V DC tester | Commonly at least 1 MΩ (IEC 60204-1 basis); some specifications require higher |
| Insulation resistance (instrument cable) | 100–250 V DC tester, if specified | Per project specification and cable datasheet |
| Protective bonding | Low-resistance ohmmeter | Very low resistance, per standard and design |
| Terminal torque | Torque screwdriver | Within manufacturer value |
| Polarity | DMM, visual | Matches drawing |
| Phase sequence | Phase rotation meter | Matches required sequence |
| Labeling | Visual | Wire and cable tags match drawings at both ends |

### Test Record Template

| Cable tag | Wire no. | From (device/terminal) | To (device/terminal) | Continuity | R (Ω) | Cross-check | IR (MΩ) @ V | Polarity | Tech | Date | Result |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| C-014 | 101 | TB1:5 | JB3:12 | Yes | 2.8 | Pass | 850 @ 500 V | N/A | JD | 2026-11-23 | Pass |
| C-014 | 102 | TB1:6 | JB3:13 | Yes | 2.9 | Pass | 900 @ 500 V | N/A | JD | 2026-11-23 | Pass |
| C-014 | 103 | TB1:7 | JB3:15 | Yes | 2.8 | Fail | 910 @ 500 V | N/A | JD | 2026-11-23 | Fail: lands on JB3:15, drawing shows JB3:14 |

Every failed line should have a corresponding punch list item with an owner, correction, and re-test date.

### Practical Example: Automating Check Sheet Verification

The following Python script compares an expected wiring list (from the drawings) against ring-out measurements entered by the technician and flags mismatches. It is a documentation aid, not a replacement for the physical tests.

```python
import csv

# Copper properties (typical values; use the cable datasheet where available)
RHO_CU = 1.72e-8       # ohm*m at 20 C
ALPHA_CU = 0.00393     # per degree C
LOOP_TOL = 0.30        # accept +/-30% around calculated resistance
MIN_IR_MOHM = 1.0      # example criterion; use project specification


def expected_loop_resistance(length_m, area_mm2, temp_c):
    """Out-and-return resistance of one conductor pair, temperature corrected."""
    area_m2 = area_mm2 * 1e-6
    r20 = RHO_CU * length_m / area_m2
    return 2 * r20 * (1 + ALPHA_CU * (temp_c - 20))


def load_csv(path, key_fields):
    with open(path, newline="") as f:
        return {tuple(row[k] for k in key_fields): row for row in csv.DictReader(f)}


def verify(expected_path, measured_path, length_m, area_mm2, temp_c):
    keys = ("cable", "wire_no")
    expected = load_csv(expected_path, keys)
    measured = load_csv(measured_path, keys)
    r_exp = expected_loop_resistance(length_m, area_mm2, temp_c)
    problems = []

    for key, exp in expected.items():
        meas = measured.get(key)
        if meas is None:
            problems.append((key, "Not tested"))
            continue
        if meas["to_terminal"] != exp["to_terminal"]:
            problems.append((key, f"Wrong destination: {meas['to_terminal']} "
                                   f"(expected {exp['to_terminal']})"))
        r = float(meas["resistance_ohm"])
        if not (r_exp * (1 - LOOP_TOL) <= r <= r_exp * (1 + LOOP_TOL)):
            problems.append((key, f"Resistance {r:.2f} ohm outside expected "
                                   f"{r_exp:.2f} ohm +/-{LOOP_TOL:.0%}"))
        if float(meas["ir_mohm"]) < MIN_IR_MOHM:
            problems.append((key, f"Low insulation resistance {meas['ir_mohm']} Mohm"))

    return problems


if __name__ == "__main__":
    issues = verify("expected.csv", "measured.csv",
                    length_m=80, area_mm2=1.0, temp_c=40)
    if not issues:
        print("All wires pass.")
    for key, msg in issues:
        print(f"{key[0]} / wire {key[1]}: {msg}")
```

**Output**

```text
C-014 / wire 103: Wrong destination: JB3:15 (expected JB3:14)
```

Behavior depends on the CSV column names and units used by the project's check sheet format, so adjust the field names and tolerances to the actual template.

### Common Faults and Troubleshooting

| Symptom during check | Likely cause | Corrective action |
| --- | --- | --- |
| No continuity | Wire not terminated, ferrule not clamping the conductor, broken conductor, wrong terminal | Re-terminate, repair or replace cable, verify the terminal landing |
| Continuity to a different terminal | Crossed conductors, wrong terminal block position, drawing and field mismatch | Correct field wiring or issue a design change; update the red-line |
| Continuity between two conductors that should be isolated | Stray strand, pinched insulation, damaged cable, terminal bridge installed in error | Re-terminate and re-test; inspect for damage |
| High resistance reading | Loose terminal, oxidized conductor, undersized conductor, excessive lead resistance | Re-torque, clean, check conductor size against cable schedule |
| Low insulation resistance | Moisture in gland or cable, damaged jacket, contamination, an unlifted electronic device in the circuit | Dry and re-test, isolate device, repair or replace cable |
| Reading changes while flexing the cable | Intermittent break or partial short | Replace the damaged section |
| Shield continuous to earth at both ends where one end is specified | Shield touching gland, tray, or enclosure | Insulate the shield at the unintended end |
| Polarity reversed | Swapped terminations on DC supply or thermocouple | Re-terminate and re-label |
| Wire number differs from drawing | Labeling error or drawing out of date | Correct the label or revise drawing |

### Best Practices

- Test from drawings and from the terminal itself, not from memory of how it was built. Preferably, the tester should be a different person from the installer.
- Use two independent methods when practical (resistance reading plus labeling check).
- Test and record both directions of correctness: the intended path exists and unintended paths do not.
- Keep a red-line set, mark off each verified wire with a highlighter on the drawing, and use a different color for deviations.
- Re-test after any rework, because a repair introduces new termination points.
- Photograph complex terminations or problem areas for the record.
- Confirm that all lifted wires and removed jumpers are restored and tracked, since an unrestored lifted wire is a common cause of commissioning delays and unexpected behavior.
- Coordinate with other trades before applying test voltages to shared cable trays or multi-use cables.
- Validate that test equipment is within its calibration period and note instrument serial numbers on the record.
- Keep the final signed records as part of the handover documentation. Retention requirements vary by contract and jurisdiction.

### Common Pitfalls

- Testing against an outdated drawing revision.
- Relying on a continuity buzzer alone and missing high-resistance joints.
- Applying an insulation tester to connected electronics.
- Forgetting to test spare conductors, which can later be pressed into service.
- Not checking the circuit's far end for unexpected connection to other circuits, such as common terminal blocks shared between systems.
- Treating a pass on wiring check as proof of correct signal behavior (it does not confirm that the device, module configuration, or PLC address is correct).

**Conclusion**

Point to point wiring checks form the foundation of reliable PLC commissioning. By methodically verifying continuity, isolation, polarity, labeling, and mechanical integrity of every conductor against approved drawings, with the circuit de-energized and the electronics protected, installation errors are found at the lowest cost and lowest risk. The records generated demonstrate compliance, support later troubleshooting, and give a verified baseline for staged energization, I/O checkout, loop checks, and functional testing.

**Related Topics**

- Insulation resistance and dielectric withstand testing procedures
- Protective earth bonding and grounding verification
- Staged energization and power supply verification
- I/O checkout and signal simulation
- 4–20 mA loop checks and instrument calibration
- Safety circuit validation and functional safety proof testing
- Industrial Ethernet and fieldbus cable certification
- As-built drawing management and red-line documentation
- Punch list management and commissioning handover documentation
- Factory acceptance testing (FAT) and site acceptance testing (SAT)