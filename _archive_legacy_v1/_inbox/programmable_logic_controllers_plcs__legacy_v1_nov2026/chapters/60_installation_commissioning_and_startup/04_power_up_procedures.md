## Power Up Procedures


### Purpose and Scope

A **power-up procedure** is a controlled, documented sequence for energizing a PLC system for the first time (or after a major outage or modification) so that wiring faults, supply problems, configuration errors, and unsafe outputs are found **before** they can damage equipment or endanger personnel.

Power-up covers:

- Verifying the installation is complete and safe to energize.
- Energizing supplies in a defined order, one stage at a time.
- Checking voltages, polarity, grounding, and module health at each stage.
- Bringing the controller, networks, and I/O online without enabling field outputs prematurely.
- Downloading and validating the program and configuration.
- Recording results and handing over to loop checks, functional testing, and startup.

The procedure sits after mechanical completion, panel inspection, and cable termination checks, and before loop checks, interlock testing, and process commissioning. It is normally executed during Site Acceptance Testing (SAT), the on-site verification that follows the Factory Acceptance Test (FAT) at the vendor's facility.

**Key Points**

- Energize in **stages**, from the incoming supply downward, and verify each stage before proceeding.
- Keep **field outputs disabled or isolated** until the controller logic and I/O mapping are confirmed.
- Never assume a panel is safe because it passed FAT; shipping, installation, and site wiring introduce new faults.
- Record every measurement and deviation. The records form the commissioning baseline.
- Requirements vary by site, jurisdiction, and manufacturer. Always follow the project procedure, the manufacturer's installation manual, and applicable electrical codes and standards (for example NFPA 70 and NFPA 70E in North America, IEC 60204-1 for machinery, and local regulations).

---

### Terminology

| Term | Definition |
| --- | --- |
| Energization | Applying electrical power to a circuit, panel, or device. |
| Dead-bus / de-energized verification | Confirming with a rated meter that a conductor has no voltage before working on it. |
| LOTO | Lockout/Tagout: a method of isolating and securing energy sources during work. |
| Megger test | Insulation resistance test using a high-voltage DC tester. |
| Inrush current | Short-lived high current when a load (transformer, power supply, capacitor bank) is first energized. |
| SELV / PELV | Safety Extra-Low Voltage / Protective Extra-Low Voltage: low-voltage circuits (typically 24 V DC) with defined isolation from higher voltages. |
| Ground fault | An unintended path from a live conductor to ground. |
| Brownout / sag | Temporary reduction in supply voltage. |
| Watchdog | Hardware timer that faults the CPU if the scan cycle stalls. |
| Cold start / warm start | Restart types. A cold start reinitializes all data to defaults. A warm start retains retentive data. Exact definitions vary by platform. |
| Run / Program / Remote mode | Typical CPU operating modes (names vary by vendor). |
| Hardware configuration | The defined set of modules, addresses, and parameters the controller expects to find. |
| Forcing | Overriding a physical I/O value from the programming software. |
| Punch list | Record of outstanding defects or items that need correction. |
| Permit-to-work | Formal authorization to carry out a defined task under defined safety conditions. |

---

### Power Distribution Architecture

A typical industrial PLC panel is fed from a main supply through protective devices into a control power system, then to the CPU, I/O, networks, and field circuits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img">
<title>Typical PLC Panel Power Distribution and Energization Stages (svg_diagram)</title>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" stroke="#999999" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Typical PLC Panel Power Distribution and Energization Stages (svg_diagram)</text>
<rect x="20" y="70" width="130" height="70" rx="6" fill="#fde8e8" stroke="#a02020" />
<text x="85" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Main Disconnect</text>
<text x="85" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">and Breaker</text>
<rect x="180" y="70" width="130" height="70" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="245" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Control Transformer</text>
<text x="245" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">/ Surge Protection</text>
<rect x="340" y="70" width="130" height="70" rx="6" fill="#fff4e0" stroke="#b36b00" />
<text x="405" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">24 V DC</text>
<text x="405" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power Supply</text>
<rect x="500" y="30" width="130" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="565" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPU and Backplane</text>
<rect x="500" y="95" width="130" height="50" rx="6" fill="#e6f4ea" stroke="#1e7a3a" />
<text x="565" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O Modules</text>
<rect x="500" y="160" width="130" height="50" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="565" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Network Switches</text>
<rect x="670" y="70" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#1a56a0" />
<text x="735" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field Loop Power,</text>
<text x="735" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solenoids, Sensors</text>
<line x1="150" y1="105" x2="180" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<line x1="310" y1="105" x2="340" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<line x1="470" y1="105" x2="500" y2="55" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<line x1="470" y1="105" x2="500" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<line x1="470" y1="105" x2="500" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<line x1="630" y1="120" x2="670" y2="105" stroke="#333333" stroke-width="2" marker-end="url(#a2)" />
<circle cx="85" cy="250" r="12" fill="#c62828" />
<text x="85" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">1</text>
<circle cx="245" cy="250" r="12" fill="#c62828" />
<text x="245" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">2</text>
<circle cx="405" cy="250" r="12" fill="#c62828" />
<text x="405" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">3</text>
<circle cx="565" cy="250" r="12" fill="#c62828" />
<text x="565" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">4</text>
<circle cx="735" cy="250" r="12" fill="#c62828" />
<text x="735" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">5</text>
<text x="85" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stage 1: incoming</text>
<text x="85" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">voltage and phasing</text>
<text x="245" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stage 2: secondary</text>
<text x="245" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">voltage and fuses</text>
<text x="405" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stage 3: DC output,</text>
<text x="405" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">polarity, ripple, load</text>
<text x="565" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stage 4: CPU, I/O,</text>
<text x="565" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">network health</text>
<text x="735" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Stage 5: field power,</text>
<text x="735" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">outputs enabled last</text>
</svg>

---

### Power Up Workflow Overview

```mermaid
flowchart TD
    A["Pre-energization inspection and documentation review"] --> B["Permit, LOTO, and safety briefing"]
    B --> C["De-energized electrical tests: continuity, insulation, grounding, short checks"]
    C --> D{"All tests pass?"}
    D -->|"No"| E["Correct fault, log on punch list"]
    E --> C
    D -->|"Yes"| F["Isolate field outputs and loads"]
    F --> G["Energize incoming supply, verify voltage and phasing"]
    G --> H["Energize control transformer and 24 V DC supplies"]
    H --> I["Verify DC voltage, polarity, ripple, and load current"]
    I --> J["Energize CPU, I/O, and networks"]
    J --> K["Check module diagnostics and hardware configuration"]
    K --> L["Download program and configuration"]
    L --> M["Verify I/O mapping, clock, and communications"]
    M --> N["Enable field power in stages, outputs last"]
    N --> O["Record results and hand over to loop checks"]
```

---

### Phase 1: Pre-Energization Preparation

#### Documentation Review

- Electrical schematics, panel layout drawings, and wiring diagrams at the controlled as-built revision.
- Power distribution single-line diagram and short-circuit and coordination data where applicable.
- I/O list, network diagram, and IP address plan.
- Manufacturer installation manuals for the CPU, power supplies, and I/O modules.
- Approved power-up procedure with hold points, acceptance criteria, and sign-off blocks.
- Backup of the PLC program, hardware configuration, and HMI project at a known revision.
- Equipment datasheets listing rated voltage, frequency, and current.

#### Personnel, Permits, and Communication

- Issue the permit-to-work and apply LOTO where required. Identify the energy sources and isolation points.
- Hold a pre-job briefing that covers the sequence, hazards, emergency stop locations, and communication method.
- Use qualified personnel and the required PPE for the arc-flash and shock hazard category. Energized work practices are governed by local requirements such as NFPA 70E or equivalent.
- Notify operations and affected parties. Confirm that downstream equipment (motors, valves, drives) is in a safe condition to remain stationary.

#### Visual and Mechanical Inspection

| Item | Check |
| --- | --- |
| Enclosure | Clean, free of debris, metal shavings, and stray wire strands; doors close and seal; correct rating for the environment |
| Mounting | Modules seated and latched; DIN rail secure; backplane connectors engaged |
| Wiring | Terminals tight (torque to specification), ferrules crimped, no exposed conductor, conductors labeled |
| Protective devices | Breakers and fuses of the correct rating and type per the drawings |
| Segregation | Power and signal cables separated; shielded cables routed per design |
| Grounding | Protective earth and functional earth connections complete and labeled |
| Labels | Device, wire, and terminal identification match drawings |
| Ventilation | Fans, filters, and heaters installed; air paths unobstructed |
| Spare and unused | Unused terminals and spare conductors safely terminated or insulated |

---

### Phase 2: De-Energized Electrical Verification

Perform these tests with all sources locked out and field loads disconnected as appropriate.

#### Continuity and Short-Circuit Checks

1. With power isolated, measure resistance between the positive and negative 24 V DC rails (supply disconnected). A reading near zero indicates a short. Consider that capacitors and some modules produce transient or low readings, so interpret values against the manufacturer's expectations.
2. Check between each power conductor and protective earth to detect unintended connections.
3. Verify continuity of protective earth bonding from the panel to the plant grounding system. Bonding resistance is normally required to be very low, with acceptance limits set by the applicable standard or project specification.
4. Verify that each breaker or fuse feeds only the circuit shown on the drawing (circuit identification test).

#### Insulation Resistance Testing

Insulation resistance (IR) testing uses a megohmmeter to confirm that cable insulation has not been damaged during installation.

- Disconnect or isolate electronic equipment (power supplies, I/O modules, drives, surge suppressors, instruments) before applying a high-voltage test voltage. Such equipment can be damaged.
- Select a test voltage appropriate for the circuit rating, typically 500 V DC for circuits rated up to roughly 500 V. Do not apply megger voltage to low-voltage electronic or intrinsically safe circuits.
- Record readings between each conductor and earth, and between conductors, comparing results with the project or standard minimum values.

A commonly cited rule of thumb is a minimum of around 1 MΩ for low-voltage insulation, though project and standard minimums vary and many specifications require much higher values.

#### Phasing and Polarity

For three-phase supplies, verify phase sequence before energizing motors or phase-sensitive equipment. For DC circuits, verify polarity at every power supply output, distribution block, and field device before energizing.

**Example: Short-Circuit Check Record**

| Circuit | Measurement Points | Result | Acceptance | Status |
| --- | --- | --- | --- | --- |
| 24 V DC main | +24 V to 0 V | 2.4 kΩ | No short (not near 0 Ω) | Pass |
| 24 V DC to earth | +24 V to PE | Open | No connection | Pass |
| 120 V AC control | L to N | Open | No short | Pass |
| 120 V AC to earth | L to PE | Open | No connection | Pass |

---

### Phase 3: Isolating Outputs and Hazardous Loads

Before energizing the controller for the first time, prevent unplanned motion or process action.

- Open or remove fuses and disconnects feeding motors, drives, heaters, and valve solenoids.
- Lift or disconnect output field wiring at terminals, or open output power distribution (for example, separate output-group power supplies).
- Disconnect devices that could be harmed by wrong or unexpected signals (for example, variable frequency drive enable lines, safety relays tied to hazardous machinery).
- Verify that emergency stop circuits are wired and functional before enabling hazardous equipment. Do not defeat or bypass safety devices to make power-up easier.
- Where outputs cannot be isolated physically, use controlled output enable (such as a dedicated output power group) and confirm that the program has a safe default state.

This is a major reason for staged power: energize the logic first, and only connect outputs to real equipment after the control program and I/O have been proven.

---

### Phase 4: Staged Energization

Each stage ends with a measurement and a go/no-go decision.

#### Stage 1: Incoming Supply

1. Confirm with a rated voltmeter that the incoming supply voltage, frequency, and phase sequence match the nameplate and drawings.
2. Close the main disconnect with the panel doors closed where the procedure allows, and stand clear of the front of the enclosure according to the site's energization practice.
3. Check the line-side and load-side voltages at the main breaker.

Acceptable supply tolerance depends on the equipment ratings. Many control supplies tolerate approximately ±10% of nominal voltage, but always consult the datasheet.

#### Stage 2: Control Transformer and AC Control Circuits

1. Close the primary protection device feeding the control transformer.
2. Measure the secondary voltage (for example, 120 V AC or 230 V AC) before closing downstream breakers.
3. Close secondary breakers one at a time, measuring the voltage after each.
4. Verify that surge protective devices and indicator lamps show normal status.

#### Stage 3: 24 V DC Power Supply

1. Energize the DC power supply with its output load disconnected if the supply allows it, or with a minimal known load.
2. Measure the output voltage at the supply terminals and adjust the output potentiometer only if the design requires a different setpoint (for example, 24.0 V to 24.5 V to compensate for voltage drop).
3. Confirm polarity at the distribution block.
4. Connect loads in groups (CPU rack, I/O power, networks, field sensors), measuring voltage and current after each group.
5. Check the DC OK indicator or relay contact.
6. Check ripple and noise with an oscilloscope if the project requires it, or verify through acceptance data.

**Inrush and Sizing Check**

Power supply capacity can be checked with a simple load budget:

$$I_{total} = \sum I_{loads}$$



$$\text{Load factor} = \frac{I_{total}}{I_{rated}} \times 100\%$$

**Example**

A 24 V DC supply rated at 10 A feeds a CPU rack (1.5 A), I/O modules (3.2 A), network switches (0.8 A), and 24 V sensors (2.0 A).

$$I_{total} = 1.5 + 3.2 + 0.8 + 2.0 = 7.5\ \text{A}$$



$$\text{Load factor} = \frac{7.5}{10} \times 100\% = 75\%$$

A 75% load leaves a 25% margin. Many designers target a load factor well under 100% to allow for aging, temperature derating, and future expansion, but the target is a design decision.

**Output**

```text
Supply rating      : 24 V DC, 10 A
Measured voltage   : 24.1 V
Measured load      : 7.5 A (calculated), 7.3 A (measured)
Load factor        : 73-75 percent
Status             : PASS (DC OK indicator lit)
```

#### Voltage Drop Check

For long 24 V DC runs, verify the voltage at the farthest device:

$$V_{drop} = I \times R_{cable}$$



$$R_{cable} = \rho \frac{2L}{A}$$

where $\rho$ is the conductor resistivity (approximately $1.72\times10^{-8}\ \Omega\cdot\text{m}$ for copper at 20 °C), $L$ is the one-way length, and $A$ is the conductor cross-sectional area. The factor of 2 accounts for the round trip.

**Example**

A 0.5 A load is located 100 m away on a 1.5 mm² copper cable.

$$R_{cable} = 1.72\times10^{-8} \times \frac{2 \times 100}{1.5\times10^{-6}} \approx 2.29\ \Omega$$



$$V_{drop} = 0.5 \times 2.29 \approx 1.15\ \text{V}$$

The device receives about 22.85 V from a 24 V source. Check the result against the device's minimum operating voltage.

#### Stage 4: CPU, Backplane, I/O, and Network Devices

1. Place the CPU in a safe mode before power-up (for example, Stop/Program mode via the keyswitch or mode selector) so it does not execute stored logic automatically. Behavior on power-up depends on the CPU, its configuration, and any retained program.
2. Apply power to the CPU rack. Observe the LED indicators and confirm the expected self-test sequence (steady power LED, no fault LEDs).
3. Observe each I/O module's status LEDs and diagnostics. Look for module faults, missing configuration, or backplane errors.
4. Verify network switch power and link LEDs. Verify that connected devices (drives, remote I/O, HMI) establish links.

#### Stage 5: Field Power and Outputs

1. With the controller proven healthy, energize field sensor power (for example, 24 V loop supplies).
2. Verify that inputs respond correctly at the PLC (basic input test).
3. Energize output power groups one at a time, with loads still disconnected where possible.
4. Reconnect and energize hazardous loads (motors, valves, heaters) only after the output logic and interlocks have been verified, per the project sequence.

---

### Phase 5: Controller Bring-Up and Configuration

#### Initial CPU Checks

- Read the CPU's identification: model, firmware version, serial number, and hardware revision. Compare against the design specification and the compatibility matrix from the manufacturer.
- Inspect diagnostic buffers, fault logs, and battery or retentive memory status. Replace or confirm the backup battery or capacitor where the CPU requires one.
- Set the date and time, time zone, and (if used) the network time synchronization source, because event logs and alarms depend on accurate timestamps.
- Check memory card or storage presence and capacity.

#### Network Configuration

- Assign IP addresses, subnet masks, gateways, and device names according to the network plan.
- Verify that no address is duplicated on the network.
- Confirm link speed, duplex, and cabling quality for each port.
- For industrial protocols (EtherNet/IP, PROFINET, Modbus TCP, PROFIBUS, etc.), verify that devices are discovered and that the expected cyclic data exchange occurs.

A simple network verification from a laptop might use:

```bash
# Verify that the controller responds on its assigned address
ping 192.168.10.10

# Check for duplicate addresses and neighbors (Linux example)
arp -a
```

Availability of these commands and their exact output varies by operating system. Some industrial devices may not respond to ICMP, depending on configuration.

#### Hardware Configuration Comparison

Compare the project's hardware configuration (what the engineer defined) with the actual hardware detected online. Resolve any mismatches (a wrong module type, wrong slot, or wrong firmware) before downloading the program.

| Check | Expected | Actual | Result |
| --- | --- | --- | --- |
| CPU type and firmware | Per spec | Read online | Match / mismatch |
| Slot 1 module | Digital input, 16 channel | Read online | Match / mismatch |
| Slot 2 module | Digital output, 16 channel | Read online | Match / mismatch |
| Slot 3 module | Analog input, 8 channel | Read online | Match / mismatch |
| Remote I/O node | Present and online | Read online | Match / mismatch |

#### Program Download and Verification

1. Confirm that the version of the program to be downloaded is the approved revision.
2. Take a backup of any existing program on the controller before overwriting it.
3. Ensure the controller is in a mode that allows a download. Keep outputs isolated.
4. Download the program, hardware configuration, and network configuration.
5. Compare online and offline program checksums or use the platform's compare tool where available.
6. Confirm that retentive data and initial values are as intended.
7. Leave the controller in Stop/Program mode until the pre-run checks are done.

#### Safe First Transition to Run

Before switching to Run mode, confirm:

- All outputs are isolated or the program's initial states are safe.
- Interlocks and permissives are enabled.
- The program's startup logic (for example, an initialization routine on the first scan) has been reviewed.
- Emergency stop and safety circuits function independently of the PLC where required.
- Personnel are clear of equipment.

Switch the CPU to Run and watch for faults. Check the scan time and CPU load, the diagnostic buffer for warnings, and the status of each module.

**Example: First-Scan Initialization (Structured Text)**

```pascal
// Executes only on the first scan after power-up or download
IF FirstScan THEN
    // Force all outputs to a known safe state
    PumpRunCmd      := FALSE;
    ValveOpenCmd    := FALSE;
    HeaterEnable    := FALSE;

    // Reset sequence state
    SeqStep         := 0;
    SeqState        := STATE_IDLE;

    // Require operator action before auto restart
    AutoRestartPerm := FALSE;
    FaultLatched    := FALSE;
END_IF;
```

`FirstScan` is a system-provided or program-defined flag, and the name and method differ across platforms (for example, a first-scan system bit or a user-created latch). Verify the correct facility for your target.

---

### Phase 6: Power-Up Behavior and Restart Strategy

Power-up testing also verifies how the system behaves during and after power interruptions.

| Scenario | What to Verify |
| --- | --- |
| Normal cold power-up | CPU starts in the intended mode; outputs remain off until commanded |
| Warm restart after short outage | Retentive data preserved as intended; sequences do not restart unsafely |
| Power loss during operation | Outputs de-energize to their defined safe state; fault/alarm logged |
| Brownout / voltage sag | Power supply holds up for its rated holdup time; CPU does not run erratically |
| CPU fault or watchdog trip | Outputs go to their configured fail state; alarm is raised |
| Communication loss to remote I/O | I/O module outputs follow the configured fault behavior (hold last, set to zero, or a defined safe value) |
| Battery or capacitor depletion | Retentive memory loss is detected and alarmed |

**Restart Strategy**

The program should define whether the system auto-restarts after a power loss or requires an operator reset. For hazardous or high-energy equipment, requiring a deliberate operator restart is typically the safer design, and the applicable machinery standard may mandate it. Equipment that must resume automatically (for example, some utility or building systems) requires a documented design basis.

**Holdup Time**

Power supply holdup time depends on the stored energy in its output capacitors:

$$t_{hold} = \frac{C\,(V_{start}^2 - V_{min}^2)}{2P}$$

where $C$ is the effective capacitance, $V_{start}$ and $V_{min}$ are the starting and minimum operating voltages, and $P$ is the load power. Use the manufacturer's published holdup figure for actual verification, since real supply behavior depends on its internal design.

---

### Phase 7: Functional Verification After Power-Up

#### Basic Input and Output Check

1. **Inputs:** Actuate each input device (or simulate it) and confirm that the correct PLC address changes state. Watch the module LED and the program's online status.
2. **Outputs:** With loads isolated, command each output from the program or forcing table, and confirm the module LED and the terminal voltage change. Reconnect loads only when authorized.
3. **Analog:** Inject test signals and confirm that scaled values are correct. Detailed accuracy testing is handled in the loop check.

Forcing carries risk. Record every force, restrict it to authorized personnel, and clear every force before handover.

#### Communications and HMI Verification

- Confirm that the HMI/SCADA connects to the PLC and that tag values update.
- Verify that alarms, event timestamps, and user access levels behave correctly.
- Confirm that remote I/O, drives, and third-party devices report healthy status in the PLC program.

#### Redundancy and Failover (Where Applicable)

For redundant CPUs, power supplies, or networks:

- Verify that both units are synchronized and report healthy.
- Remove one power feed and confirm that the system continues without interruption.
- Force a switchover and verify the bumpless transfer and the generation of diagnostic alarms.
- Restore the failed element and verify resynchronization.

Redundancy behavior is vendor-specific, so follow the platform's documented test procedure.

#### Hand-Off Criteria

Power-up is complete when:

- All supplies are within tolerance and recorded.
- The CPU, I/O, and networks are healthy with no unresolved diagnostics.
- The program is the approved version and matches the offline backup.
- Input and output points are verified at the basic level.
- Outstanding defects are listed on the punch list with owners.
- Forces and temporary jumpers are removed or formally documented.
- A final backup of the program and configuration is taken and stored under revision control.

---

### Power-Up Record Template

| Field | Entry |
| --- | --- |
| Project / panel | Packaging Line CP-101 |
| Procedure revision | Rev C |
| Date / time |  |
| Performed by / witnessed by |  |
| Permit / LOTO reference |  |
| Incoming supply (V, Hz, phase sequence) |  |
| Control transformer secondary (V) |  |
| 24 V DC output (V), load (A) |  |
| Insulation resistance results |  |
| Protective earth continuity result |  |
| CPU model / firmware |  |
| Program name / revision / checksum |  |
| Hardware configuration match | Yes / No |
| Network addresses verified | Yes / No |
| Outputs isolated during first energization | Yes / No |
| Forces remaining | None / list |
| Deviations and punch list reference |  |
| Final backup file name and location |  |
| Sign-off |  |

---

### Common Faults and Troubleshooting

| Symptom | Likely Causes | Corrective Action |
| --- | --- | --- |
| Breaker trips on energization | Short circuit, wiring error, transformer or power supply inrush exceeding breaker characteristic, ground fault | Re-isolate, re-run short and insulation checks, verify breaker type and trip curve |
| 24 V DC output collapses or the supply cycles | Overload, short, undersized supply, miswired load | Disconnect load groups, measure current, find the faulted branch |
| Power supply DC OK signal absent | Input voltage low, output overload, internal fault | Verify input, remove load, check supply health indicators |
| CPU does not boot or shows a fault LED | Low supply voltage, corrupted firmware, missing memory card, hardware fault | Check voltage at CPU terminals, read the diagnostics, reload firmware per manual |
| Module fault or missing module | Seating problem, wrong module type, incompatible firmware, backplane damage | Reseat module, compare hardware configuration with the actual hardware |
| Cannot go online with the PLC | IP address mismatch, wrong subnet, cable fault, firewall, wrong driver | Verify addressing and link, test with ping, check driver and firewall settings |
| Intermittent resets | Voltage dips, noisy supply, loose terminals, grounding issues, overheating | Monitor supply with a scope or logger, retorque terminals, verify grounding and temperature |
| Remote I/O offline | Network cable, switch power, address or device name mismatch, termination (for serial buses) | Check link LEDs, correct the addressing, confirm termination |
| Outputs energize unexpectedly | Forces active, program default states, miswired output, simulation flags | Clear forces, review initial states, verify wiring against drawings |
| Retentive data lost on power cycle | Battery or capacitor depleted, retain memory not configured | Replace the battery, configure retain areas and verify them |
| Ground fault alarm | Wiring insulation damage, moisture, instrument fault | Isolate branches, perform insulation tests to locate the fault |
| Noise-related communication errors | Poor shield termination, parallel runs with power cables, missing ferrites or filters | Re-route cables, verify shield grounding, check cable ratings |

---

### Safety and Best Practices

- Treat every circuit as energized until verified de-energized with a rated and proven meter.
- Follow site electrical safety procedures, including arc-flash risk assessment, PPE selection, and approved energized work practices.
- Energize with doors closed where practicable and use remote operation of disconnects if the procedure requires it.
- Never bypass safety devices, interlocks, or emergency stops to speed up commissioning. If a temporary bypass is unavoidable, document it with an authorization and a removal check.
- Energize and test in small, reversible increments and stop at the first unexpected result.
- Keep the controller out of Run mode and outputs isolated until the program and I/O are verified.
- Keep a current backup of the program and configuration before every download or change.
- Use calibrated test equipment with a valid certificate and appropriate category rating (CAT rating) for the measurement location.
- Record all measurements and deviations in real time, not from memory afterward.
- Verify the grounding and bonding system before relying on surge protection, shielding, or communications.
- Keep personnel and equipment status clear through a defined communication method and a single authority for energization decisions.
- Behavior of specific CPUs, power supplies, and modules varies by manufacturer and firmware version, so confirm each step against the vendor documentation.

**Conclusion**

A disciplined power-up procedure moves a PLC system from an installed but unproven state to a verified, healthy, and recoverable one. By inspecting and testing de-energized circuits first, energizing in measured stages, isolating outputs until the logic is proven, and recording everything, commissioning teams find installation faults early, protect personnel and equipment, and create the baseline that loop checks, functional tests, and process startup build upon.

**Related Topics**

- Pre-energization inspection and wiring verification
- Grounding, bonding, and shielding practices
- Lockout/tagout and electrical safety (NFPA 70E, IEC 60204-1)
- Control power design and 24 V DC power supply sizing
- PLC hardware configuration and firmware management
- Program download, backup, and version control
- Industrial network commissioning (EtherNet/IP, PROFINET, Modbus TCP)
- Loop checks and instrument calibration
- Interlock and emergency stop verification
- Power failure recovery and restart logic design
- Redundant controller and power supply commissioning