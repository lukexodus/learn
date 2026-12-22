## Design for Test and Board Bring Up


### Overview

Design for Test (DFT) is the practice of building observability and controllability into a board, its firmware, and its manufacturing process so that faults can be found quickly, cheaply, and unambiguously, from the first prototype through high-volume production and field service. Board bring-up is the structured process of taking a freshly assembled, never-powered prototype to a verified, functioning state, while limiting the risk of damaging parts, misdiagnosing faults, or wasting scarce prototypes.

In robotics and automation, boards such as servo drives, motor controllers, sensor interfaces, safety controllers, and compute carriers combine high-power stages, fast digital logic, precision analog, and safety functions. A single unpowered-state short on a 48 V rail can destroy a prototype, and a manufacturing escape in a safety channel can have consequences far beyond a failed product. DFT and a disciplined bring-up plan reduce both risks.

**Key Points**

- Testability must be designed in at schematic and layout time; retrofitting test access after layout is costly and often impossible.
- Test strategy is layered: bare-board test, in-circuit or flying-probe test, boundary scan, functional test, and system-level burn-in each catch different fault classes.
- Bring-up should proceed in a **power-first, risk-ordered** sequence: visual inspection, unpowered checks, current-limited power-up, rail verification, clocks and reset, programming and debug access, peripherals, then full functionality.
- Every step of bring-up should have a documented expected result so that deviations are recognized immediately.
- Bring-up knowledge should flow into production test: the procedures, fixtures, and limits developed on the first boards become the basis of the manufacturing test.

### Test Strategy Overview

```mermaid
flowchart LR
    A[Bare PCB fabrication test: netlist continuity, impedance coupons] --> B[Assembly: SPI / AOI / AXI inspection]
    B --> C[In-circuit test or flying probe: shorts, opens, component values]
    C --> D[Boundary scan / JTAG: interconnect, digital pins]
    D --> E[Programming + calibration]
    E --> F[Functional test: power, comms, sensors, drive stage, safety]
    F --> G[Burn-in / ESS for selected products]
    G --> H[Final inspection + shipment]
    F -.fail.-> R[Repair + retest + failure data feedback]
    R --> C
```

| Test level | What it catches | Limitations |
| --- | --- | --- |
| Bare-board electrical test (flying probe or fixture) | Opens and shorts in the fabricated board, plated-hole defects | Does not test assembly or components |
| Solder paste inspection (SPI) | Paste volume, offset, bridging risk before placement | Predictive only |
| Automated optical inspection (AOI) | Missing, skewed, wrong-polarity, tombstoned parts; visible solder defects | Cannot see hidden joints or verify component value |
| Automated X-ray inspection (AXI) | BGA, QFN, and bottom-terminated joint defects: voids, bridging, head-in-pillow (partially) | Cost, throughput, limited electrical information |
| In-circuit test (ICT) | Shorts, opens, wrong or missing passives, some active device checks, analog values | Needs test-point access and fixture; reduced coverage as access shrinks |
| Flying probe test | Similar to ICT without a dedicated fixture | Slow; suited for prototypes and low volume |
| Boundary scan (IEEE 1149.1 JTAG) | Interconnect faults between scan-capable devices, stuck pins, some passive connectivity | Only scan-capable devices and nets |
| Functional test (FCT) | Whether the board performs its intended function under realistic conditions | Diagnostic resolution can be poor without design support |
| Burn-in / ESS | Infant mortality and latent defects | Time, cost, risk of consuming life |

**Fault spectrum** commonly targeted by manufacturing test: shorts, opens, wrong or missing components, wrong orientation, wrong value, bad solder joints, damaged or counterfeit parts, programming errors, and calibration errors. A useful target is high **fault coverage** (the fraction of modeled faults the test can detect), expressed per test stage and combined across stages.

### Design for Test Principles

#### Controllability and Observability

Borrowing from digital test theory: a node is **controllable** if a test can set it to a chosen value, and **observable** if its value can be measured. Good DFT raises both for every important net.

- Provide test points on power rails, reset lines, clocks, key control signals, and communication buses.
- Provide means to **isolate** subcircuits (jumpers, zero-ohm links, or tri-stated drivers) so faults can be localized.
- Provide means to **stimulate** functions independently of the main processor, for example by allowing an external tester to drive enable lines or by supporting a test mode in firmware.

#### Test Point Design

| Aspect | Guidance |
| --- | --- |
| Pad size for bed-of-nails probing | Commonly 1.0 mm (40 mil) or larger preferred; 0.75-0.9 mm possible with finer fixtures, at higher fixture cost and lower reliability |
| Pad placement | On one side of the board (preferably the side with fewer components) to simplify fixtures |
| Spacing | Center-to-center spacing commonly 2.54 mm (100 mil) or per fixture capability; keep clear of tall components |
| Clearance | Keep-out from component bodies and board edges per the fixture vendor's guidelines |
| Solder mask | Open the mask over test pads; pad finish should tolerate repeated probing (ENIG and HASL are common; soft or oxidizing finishes can cause contact problems) |
| Labeling | Silkscreen names or numbers, especially for prototypes hand-probed with scope and multimeter |
| Via-based test points | Avoid probing unfilled vias directly; plugged or filled vias reduce probe damage and contamination |

For **high-speed nets**, a test point stub adds capacitance and reflection risk. Options include using a component pad already on the net (a series resistor pad or a connector pin), using a very small probe pad directly on the trace with a matched footprint, or relying on boundary scan or built-in self-test rather than probing.

Every net that carries a **power rail, reset, clock, or boot configuration** should have a test point or be reachable at a component pad accessible during assembly.

#### Access and Fixturing

- Provide **tooling holes** and fiducials in positions that let the fixture register the board consistently.
- Keep a **no-component zone** around tooling holes and test points for probe and pogo-pin access.
- Consider the **height of components** relative to fixture pressure plates and vacuum seals.
- For boards with components on both sides, decide early which side is the test side; if not feasible, plan for a dual-sided fixture or flying probe.
- Consider **edge connectors and test headers** as a route for functional test; use mating connectors that support the expected number of mating cycles (production test fixtures wear out connectors).
- For boards that will be panelized, design test access so that testing can occur in-panel or after depaneling, and decide where programming happens.

### Boundary Scan and Debug Infrastructure

#### IEEE 1149.1 (JTAG)

Boundary scan places a shift-register cell at each digital I/O pin of a compliant device. The test access port (TAP) uses TCK, TMS, TDI, TDO, and optional TRST. Devices can be chained so that a single port reaches all scan-capable parts.

Capabilities:

- **Interconnect test**: drive patterns from one device's outputs and capture them at the receiving device's inputs, detecting opens, shorts, and stuck-at faults on the nets between them.
- **Cluster test**: use scan-capable devices to stimulate and observe non-scan logic (memories, buffers, passives) at board level.
- **Device identification**: read IDCODE to verify the correct device is placed and responding.
- **In-system programming**: program flash, FPGAs, CPLDs, and some microcontrollers through the same port.
- **Extensions**: IEEE 1149.6 (AC-coupled and differential high-speed nets), IEEE 1149.4 (mixed-signal), IEEE 1687 (IJTAG, for embedded instrument access), and IEEE 1149.7 (reduced pin count).

**Design rules**

- Provide a **standard JTAG or SWD connector footprint** (for example a 10-pin 1.27 mm Cortex debug header, a Tag-Connect footprint, or pogo pads) even if the production board does not populate it.
- Buffer and **pull up or down** TMS, TCK, TDI, and TRST per device datasheets; maintain signal integrity on long chains with buffers or splitting.
- Verify **chain order and BSDL files** for each device, and keep BSDL files under version control.
- Protect JTAG signals against ESD at the connector, but avoid adding capacitance that limits the clock speed.
- Decide how debug and scan access is handled in the **production and field configuration** for security: lock or disable debug ports, or protect with authentication, while still allowing authorized failure analysis.

#### Serial Wire, UART, and Console Access

- Expose a **UART console** (3.3 V or 1.8 V logic level, with the voltage clearly labeled) for boot logs and a command interface; include level-shift options if needed.
- Include **boot-mode straps** with documented default states and an accessible means to override them (jumper or test pads) for recovery when firmware is corrupted.
- Provide a **hardware reset** button or pad and, where appropriate, a separate **power-cycle** control.
- Consider a **USB or Ethernet bootloader** path for field recovery.

#### Built-In Self-Test (BIST) and Firmware Support

- **Memory BIST and power-on self-test (POST)**: check RAM, flash CRC, peripheral presence, and clock sources at startup and report the result.
- **Self-diagnostics** on sensors and actuators: encoder plausibility, current sensor offset checks, gate-driver fault pins, and temperature sensor sanity.
- **Test mode commands**: firmware interfaces that allow a tester to exercise outputs, read inputs, set PWM patterns, and read ADC values under external control.
- **Loopback paths**: CAN, UART, Ethernet, and SPI loopback modes (internal or via a test fixture) to check communication hardware without an external partner.
- **Traceability**: store serial number, hardware revision, test results, and calibration data in non-volatile memory, readable through the test interface.

### Design-for-Test Considerations by Circuit Type

| Circuit | DFT provisions |
| --- | --- |
| Power supplies | Test points on inputs, outputs, and feedback nodes; enable/power-good signals accessible; load options (a dummy load footprint or connector) for ripple and transient tests; current-sense resistors or jumpers for measurement |
| Clocks and oscillators | Test point or buffered output (with a high-impedance probe-friendly pad); crystal start-up verifiable by firmware; avoid probing directly on crystal nodes because probe capacitance can stop oscillation |
| Reset and supervisors | Test points on reset, power-good, and watchdog lines; ability to hold reset for debug |
| ADC and analog front ends | Calibration reference injection points; ability to short inputs to ground or apply a known reference through a switch or header; accessible reference voltage node |
| Motor and gate drive stages | Gate drive test points (careful with high dV/dt and isolation), phase output access, current-sense outputs, DC bus voltage scaling node, ability to run the drive at low voltage before full bus voltage; fault pin access |
| Communication (CAN, RS-485, Ethernet) | Termination switchable or removable; test header for loopback; PHY status LEDs; differential probing points at connector-side series resistors |
| Sensors and encoders | Connector breakout for simulation or emulation; supply and signal test points; ability to disconnect to isolate faults |
| Safety circuits | Test access for each channel while maintaining independence (see notes below); separate test points for feedback (EDM) signals; documented proof-test method |
| Memory and storage | Device ID readout; write-protect and boot-mode access; programming interface accessible late in the assembly flow |

#### Test Access Without Compromising Safety

- Test points on safety channels must not create a **common-cause path** between channels or a bypass of the safety function. Use series resistors or require a deliberate test mode.
- Provisions to bypass or override safety functions for test (jumpers, test headers) must be **absent from the shipping configuration** or protected by procedure and verification, since a leftover override is a serious hazard.
- Document the **proof-test procedure** for safety functions, including the expected response times, as part of the design deliverables.

### Design for Manufacturing Test Coordination

- Engage the **contract manufacturer (CM)** and test engineers during schematic and layout review; have them review test coverage, fixture feasibility, and programming flow.
- Provide **test coverage analysis** based on the netlist and placement data: how many nets have a test point, how many components are covered by ICT, how many nets are covered by boundary scan.
- Use **no-connect and test-only nets** appropriately so that ICT and scan tools do not generate false failures.
- Specify **programming and calibration** steps, equipment, and time budgets in the manufacturing documentation.
- Define **pass/fail limits** with statistical justification (for example, limits based on measured distributions from early builds, with guard bands for measurement uncertainty).
- Plan **data collection**: store test results by serial number for traceability, yield analysis, and field-return correlation.
- Plan **rework and retest** flows, including how failed boards are diagnosed and how repairs are re-verified.

#### Test Time and Cost Trade-Off

Test cost per unit is approximately:

$$C_{test} = \frac{C_{equip}}{N_{units}} + C_{labor}\,t_{test} + C_{fixture,\ per\ unit} + C_{escape}\,P_{escape}$$

where $t_{test}$ is test time per unit, $N_{units}$ the total units over the equipment's amortization, and $P_{escape}$ the probability that a defective unit escapes to the customer. The last term is often dominant for safety and high-reliability products, which justifies higher coverage and longer test time there.

**Example**

Suppose a board has 2000 units/year, a functional tester that costs $20,000 amortized over 4 years (8000 units), a fixture cost of $2 per unit, a test time of 90 s at a labor-plus-overhead rate of $60/hour, and an escape probability of 0.5% with a field-failure cost of $500.

$$C_{test} = \frac{20000}{8000} + 60 \times \frac{90}{3600} + 2 + 500 \times 0.005 = 2.50 + 1.50 + 2.00 + 2.50 = \$8.50\ \text{per unit}$$

Reducing the escape probability to 0.1% with an extra 30 s of test (adding $0.50) yields $2.50 + 2.00 + 2.00 + 0.50 = \$7.00$ per unit, so the longer test lowers total cost. [Inference: the dollar figures are illustrative assumptions.]

**Conclusion**: Evaluate test investments against the cost of escapes, not only test time.

### Test Coverage and Yield Metrics

- **Fault coverage** $FC$ is the fraction of modeled faults detected:

$$FC = \frac{N_{detected}}{N_{total\ modeled}}$$

- **Defect level** (escapes per million, DPM) relates yield $Y$ and fault coverage via the Williams-Brown model:

$$DL = 1 - Y^{\,1 - FC}$$

**Example**

With a process yield of $Y = 0.95$ and fault coverage $FC = 0.90$:

$$DL = 1 - 0.95^{0.10} \approx 1 - 0.99488 = 0.00512 \approx 5120\ \text{DPM}$$

Raising coverage to 0.99:

$$DL = 1 - 0.95^{0.01} \approx 0.000513 \approx 513\ \text{DPM}$$

**Conclusion**: Escapes fall roughly in proportion to the uncovered fraction. [Inference: the model assumes uniform fault probability and idealized detection, so treat results as relative guidance.]

- **First-pass yield (FPY)**: the fraction of boards that pass test without rework; trend by fault category to direct process or design improvements.
- **Gauge repeatability and reproducibility (Gauge R&R)** for measurement systems: test limits must exceed measurement uncertainty, or good boards fail and bad boards pass.
- **Cpk** of measured parameters against limits, to detect drifting processes before failures occur.

### Board Bring-Up

#### Philosophy

Bring-up is a controlled experiment. Each step should:

1. State what is being verified and the expected result.
2. Use the lowest-risk way to verify it.
3. Record the actual result.
4. Stop and diagnose when the result differs, instead of proceeding and stacking unknowns.

Only one change at a time, and keep notes, because an undocumented fix often becomes a mystery in the second prototype.

#### Preparation

**Before the boards arrive**

- Review the schematic, layout, and BOM against the **errata and datasheet reference designs** of key devices; create a list of highest-risk items (new parts, unusual power sequencing, first use of a bus).
- Prepare a **bring-up plan** with ordered steps, expected values, and stop conditions.
- Prepare **equipment**: bench power supply with adjustable current limit, multimeter, oscilloscope with suitable probes (including a low-inductance ground spring), logic analyzer, debug probe, thermal camera or thermocouple, LCR meter, and isolation transformer or differential probe for mains-connected or high-side measurements.
- Prepare **firmware**: minimal "blinky" and peripheral test images, bootloader, and a console command set, so software and hardware problems can be separated.
- Prepare **fixtures and accessories**: test cables, dummy loads, loaded-motor or simulated-motor rigs, and known-good reference boards or evaluation kits of key devices.
- Define **safety rules**: for boards handling mains or high voltage, use isolation, a current-limited supply, insulated tools, and a two-person rule where needed.

```mermaid
flowchart TD
    A[Visual inspection + X-ray where needed] --> B[Unpowered electrical checks: shorts on rails, continuity, component spot checks]
    B --> C[First power-up: current-limited supply, slowly raised voltage, thermal watch]
    C --> D{Rails correct and stable?}
    D -->|No| E[Isolate: remove loads / split rails / thermal camera / find short]
    E --> C
    D -->|Yes| F[Reset, clocks, and boot configuration verified]
    F --> G[Debug access: JTAG/SWD connect, read ID, flash minimal firmware]
    G --> H[Memory and core verification]
    H --> I[Peripherals one by one: GPIO, UART, SPI, I2C, ADC, timers, comms]
    I --> J[Analog and sensor chains: calibration and noise check]
    J --> K[Power stage: low-voltage, then increasing voltage, then load]
    K --> L[Safety functions and protections verified]
    L --> M[Full system integration + environmental and EMC checks]
    M --> N[Document results, errata, and rework list; feed back to design]
```

#### Step 1: Visual and Mechanical Inspection

- Inspect under magnification for solder bridges, missing or misoriented components, tombstones, damaged parts, flux residue, and scratches through solder mask.
- Verify polarity marks on diodes, electrolytic and tantalum capacitors, ICs (pin 1), and connectors against the assembly drawing.
- Verify the **assembly variant**: parts marked "do not populate" are absent, and optional parts are present per the configuration.
- Use X-ray for BGA and bottom-terminated parts if the first boards show suspicious behavior.
- Check the **fabricated board** against the drawing: thickness, finish, solder mask color and openings, silkscreen, and any obvious layer misregistration.

#### Step 2: Unpowered Electrical Checks

Measure with a multimeter or LCR meter **with the board unpowered**:

- **Resistance from each power rail to ground**: compare to expected values. A dead short (near 0 Ω) on a rail indicates a solder bridge, a reversed capacitor, or a damaged part. A very low value (a few ohms) may be normal for a high-current rail, so compare against the expected load and capacitor leakage, and against a second board.
- Check for **shorts between adjacent rails** and between rails and chassis or shield.
- Check **continuity** of critical nets: power input through protection components to the regulator inputs, ground connections between connectors and the plane.
- Check the **diode drops** across regulator inputs and body diodes (for MOSFET half-bridges) to verify orientation.
- Spot-check **component values** for critical parts (feedback dividers, current-sense resistors, pull-ups on boot straps).
- Measure capacitance of bulk and filter capacitors if a counterfeit or reversed part is suspected.

**Example: interpreting a rail-to-ground reading**

A 3.3 V rail reads $0.4\ \Omega$ on board A, $32\ \Omega$ on board B, and $35\ \Omega$ on board C. The consistent reading of boards B and C suggests a normal load, so board A likely has a short; before powering, inspect board A around that rail's decoupling capacitors and IC pins, and use thermal or voltage-injection methods (see below) to find the exact location.

#### Step 3: First Power-Up

- Use a **bench power supply with current limit** set just above the expected idle current (for example, set to 100 mA for a board expected to draw 40 mA) and the voltage set at the lowest value, then raise gradually to nominal while watching current.
- Watch the **current meter** and thermal behavior. If current hits the limit immediately or a part heats rapidly, remove power and investigate.
- Use a **thermal camera** or a fingertip test at very low power (and with caution at higher voltages) to find a hot spot that indicates a short or a misplaced part.
- For boards with **multiple supplies**, power them one at a time if the architecture allows it, and respect sequencing requirements.
- For **high-voltage or mains-powered** boards, first power the low-voltage control side separately, and bring the high-voltage side up with an isolation transformer, a variac, a series current-limiting lamp or resistor, and a capacitor pre-charge resistor, increasing voltage in steps.

**Current-limit selection**

Choose a limit that protects the board from damage but does not prevent normal inrush: the inrush into a bulk capacitor $C$ at applied voltage $V$ with a supply current limit $I_{lim}$ charges at:

$$t_{charge} \approx \frac{C\,V}{I_{lim}}$$

**Example**

Charging $C = 470\ \mu\text{F}$ to $V = 12\ \text{V}$ with $I_{lim} = 0.1\ \text{A}$ takes $t \approx \frac{470\times10^{-6} \times 12}{0.1} = 56\ \text{ms}$. The supply will be in current limit during that interval, which is normal and not a fault.

#### Step 4: Power Rail Verification

For each rail, in order of the power sequence:

- Measure the **DC voltage** and compare against the tolerance in the design (with the measurement uncertainty of the meter taken into account).
- Measure **ripple and noise** with an oscilloscope using a short ground spring, 20 MHz bandwidth limit initially, then full bandwidth. A long ground lead adds inductive pickup that looks like noise.
- Observe the **power-up waveform**: monotonic ramp, sequencing order, soft-start behavior, and overshoot.
- Check **power-good and enable signals** timing relative to rails and reset.
- Verify **load regulation** by applying a dummy load or by enabling loads in steps; capture transient response with a load step if the design requires it.
- Check **protection thresholds** at low risk: for example, confirm undervoltage lockout by lowering the supply voltage slowly, and overvoltage protection using a current-limited supply with a margin below destruction levels.
- Measure **efficiency** at light and full load for switching converters as a sanity check for layout and component issues.

#### Step 5: Reset, Clocks, and Configuration

- Confirm the **reset line** is released after the rails are stable, with the expected delay.
- Probe the **clock** with a high-impedance, low-capacitance probe at a buffered point or a probe-safe location; verify frequency, amplitude, and start-up behavior. A crystal that is not oscillating is frequently a load capacitance or layout issue; do not probe the crystal nodes directly with a standard probe.
- Verify **boot-mode and configuration straps** at the moment they are sampled (usually at reset release); incorrect straps are a common reason a correctly built board appears dead.
- Check **current consumption** in reset versus running to see whether the processor is alive.

#### Step 6: Debug Access and First Code

- Connect the **debug probe**, read the **device ID**, and confirm the expected chip is responding. A failure here is usually power, reset, clock, strap, or a JTAG/SWD wiring problem.
- Flash a **minimal firmware** image that toggles an LED or GPIO, which confirms the clock, core, flash, and basic I/O in one step.
- If no debugger connection: check supply and reference voltages at the chip pins (not just at the regulator), probe the reset pin, check the debug-port pull resistors and level, and try a slower debug clock.
- Use an **evaluation board** of the same processor as a known-good reference for software tools and probe configuration, to separate tool problems from hardware problems.

#### Step 7: Peripherals, One at a Time

| Peripheral | Verification |
| --- | --- |
| GPIO and LEDs | Toggle outputs, read inputs; verify levels with a meter or scope |
| UART | Loopback, then connection to a terminal; verify baud rate accuracy against the clock |
| SPI / I2C | Read device IDs from attached chips; check signal quality and pull-up values on I2C; scan the I2C bus for addresses |
| Timers / PWM | Verify frequency, duty cycle, dead time, and polarity with a scope |
| ADC | Measure known references and shorted inputs; check offset, noise, and cross-talk with the digital activity on |
| DAC / analog outputs | Step through codes and verify the output with a meter |
| CAN / RS-485 | Bus loopback or two-node test; verify termination resistance (about 60 Ω across the CAN pair with two 120 Ω terminators), check differential waveforms |
| Ethernet | PHY link establishment, link/activity LEDs, PHY register readout, ping test, throughput test |
| USB | Enumeration, descriptors, and data transfer |
| External memory (DDR, QSPI) | Memory test patterns (walking ones, address-as-data), timing margin and training results |
| Watchdog and supervisors | Deliberately stall firmware and verify the reset behavior |

**Bring-up order principle**: test simple, independent peripherals first, and the complex, high-speed or interdependent ones later. When something fails, reduce the system to the smallest configuration that shows the fault.

#### Step 8: Analog and Sensor Chains

- Verify **reference voltage** accuracy and noise; reference noise degrades every conversion.
- Short the inputs of the analog chain and measure **offset and noise floor** (in counts or volts RMS); compare to the expected value from the design.
- Apply a **known precision input** and compute gain error; calibrate and store coefficients.
- For current-sense amplifiers, verify common-mode behavior by sweeping the bus voltage with zero current.
- Check **noise coupling**: toggle digital activity, PWM, and communication traffic while watching the analog noise; correlated noise indicates layout or grounding issues.
- For encoders and resolvers, verify supply, signal amplitude, and phase relationships with a scope before trusting firmware decoding.

#### Step 9: Power Stage and Motor Drive Bring-Up

Power stages carry the highest risk; bring them up gradually.

```mermaid
flowchart TD
    A[Verify gate-driver supply rails and UVLO behavior] --> B[Verify PWM signals at driver inputs with power stage unpowered]
    B --> C[Apply low DC bus voltage, e.g. 5-10% of nominal, current-limited]
    C --> D[Check gate waveforms: rise/fall, dead time, no shoot-through, no ringing beyond limits]
    D --> E[Drive a resistive or inductive dummy load at low current]
    E --> F[Verify current-sense scaling and offset]
    F --> G[Verify fault paths: overcurrent, overvoltage, desat, over-temperature]
    G --> H[Increase bus voltage in steps with measurements at each]
    H --> I[Connect motor unloaded: open-loop, then closed-loop control]
    I --> J[Load and thermal test]
```

- **Before applying bus voltage**: verify that the gate drive signals are correct **without** the power devices being able to conduct, by using a low bus voltage or removing the high-side supply.
- Verify **dead time** by observing the gate-source voltages of the high-side and low-side devices together (using differential or isolated probes); confirm that they never overlap. Shoot-through destroys power devices within microseconds.
- Use a **current-limited DC supply** for the bus, with a fast electronic fuse or a series resistor in early tests, and be aware that a bench supply's current limit may react slower than a MOSFET fails.
- Observe **switch-node ringing and overshoot** with a high-bandwidth probe and a very short ground connection; compare peak voltage against the device rating with margin (the spike follows $V = L_{loop}\,\frac{di}{dt}$).
- Verify **overcurrent and desaturation protection** by injecting a controlled fault (for example, a low-energy short or a programmed test threshold) at low bus voltage first.
- Use an **unloaded motor, a dummy inductive load, or a motor on a dynamometer** in the first runs; begin with low current, limited speed, and mechanical restraint.
- Watch the **DC bus** for overvoltage during deceleration and regeneration; ensure the brake chopper or limiting is functional before dynamic tests.
- Take **thermal images** at increasing power to detect uneven sharing, poor solder joints under thermal pads, and hot connectors.

**Hazard note**: High-voltage and high-current stages can cause shock, burns, arc flash, and projectile hazards when a power device fails. Use shields, eye protection, and staged energy, and never work alone on live equipment.

#### Step 10: Safety Functions and Protections

- Verify **each protective threshold** (overvoltage, undervoltage, overcurrent, over-temperature) against the design value, and the **response time**.
- Verify **safe-state behavior** on loss of supply, loss of communication, watchdog timeout, and each input fault.
- Exercise **safety inputs and outputs** (for example, STO channels and E-stop inputs) with fault injection: open one channel, short channels, and verify detection and reaction. Follow the documented test procedure under controlled conditions.
- Confirm that **test aids** (jumpers, bypasses) are removed or disabled in the release configuration.

#### Step 11: System Integration and Environmental Checks

- Run a **soak test** at nominal load, then at elevated ambient temperature, with temperature and current logging.
- Run **EMC pre-compliance scans** (near-field probing, conducted emissions with a line impedance stabilization network, ESD and burst spot checks) while the board is still easy to modify.
- Exercise **power cycling and brown-out conditions** for many cycles to find intermittent reset and corruption problems.
- Run **communication stress** tests (maximum bus load, error injection) and log error counters.

### Fault-Finding Techniques

| Symptom | Likely causes | Techniques |
| --- | --- | --- |
| Rail shorted to ground | Solder bridge, reversed or damaged capacitor, damaged IC, via to plane short | Voltage injection with a current-limited supply at low voltage, then thermal camera or fingertip to find the hot part; cut traces or remove parts to bisect |
| No power, no current | Open in input path, reversed protection diode, blown fuse, missing part | Continuity and diode checks; trace the power path |
| High idle current | Wrong configuration, floating input, latch-up, short in a peripheral, wrong feedback value | Current per rail; disable sections via jumpers; thermal image |
| Regulator output wrong | Wrong feedback resistors, missing inductor, wrong part variant, load too heavy | Check the feedback node voltage, component values, and the load |
| Regulator oscillates or is noisy | Insufficient or wrong-ESR output capacitors, poor layout, marginal compensation | Scope the output and switch node; compare to the reference design |
| Processor not running | Reset held, no clock, wrong boot strap, brown-out, flash blank | Probe reset, clock, straps at reset release, and supply at the chip pins |
| Cannot connect debugger | No power or reference voltage at debug pins, wrong pin mapping, debug port disabled or locked | Verify voltage levels and pinout; slow the clock; check the device security state |
| Intermittent resets | Supply droop, noise on reset, watchdog, brown-out threshold, poor connector | Capture supply rail and reset at the same time with a triggered scope; compare to load events |
| Communication errors | Wrong termination, baud rate mismatch, bad ground reference, noise, clock tolerance | Scope signals, verify termination and timing; capture a protocol analyzer trace |
| Noisy ADC readings | Reference noise, ground bounce, switching noise coupling, filter errors | Short inputs and check the noise floor; correlate with digital activity |
| Power-stage device failure | Shoot-through, gate-drive problem, overshoot above rating, desaturation not detected | Examine the failed part, gate waveforms, and dead time; repeat at lower voltage with instrumentation |
| Works on one board, not on another | Assembly defect, part tolerance, counterfeit or lot difference | Swap components between boards; compare measurements across boards |

**Methods**

- **Divide and conquer**: split the circuit into sections and verify each independently, using jumpers, zero-ohm links, or removing parts to isolate.
- **Known-good comparison**: compare against a second board or evaluation kit.
- **Voltage injection** for shorts: a low-voltage, current-limited supply forced across the shorted rail causes the short to dissipate power and heat, which a thermal camera can reveal; a milliohm-level meter can also locate the lowest-resistance point along the rail by measuring across different points.
- **Time-correlated capture**: trigger the oscilloscope on the fault and view several signals at once to find the causal order.
- **Change one thing at a time** and record the result.
- Do not assume the design is correct: prototypes routinely contain **schematic errors, footprint errors, and wrong part values**; when the measurement disagrees with the expectation, check the design, the assembly, and the measurement setup.

### Rework and Prototype Modifications

- Keep a **rework log** with the reason for each change (cut trace, added wire, changed value), and feed each item back to the schematic and layout for the next revision.
- Use proper techniques: fine-gauge wire and kapton tape for patches, low-inductance connections for high-speed or high-current changes, and avoid blue-wire modifications on noise-sensitive or high-dV/dt nodes where possible.
- Limit the **number of thermal cycles** a board sees during rework, since repeated heating damages pads and laminates.
- **Label the board** with the revision and modification state, since mixed hardware states cause confusing firmware and test results.
- Maintain a **known-good golden board** with stable configuration for regression comparison.

### Documentation and Transition to Production

Deliverables from bring-up:

- **Bring-up report**: each step, expected and actual results, measured waveforms, issues found, root causes, and corrective actions.
- **Errata list** for the board revision, with the required fixes for the next spin and any firmware workarounds.
- **Test procedures** refined from the bring-up steps, with limits based on measured data from multiple boards.
- **Calibration procedure** and data format.
- **Production test specification**: test sequence, equipment, fixtures, pass/fail limits, cycle time, and data logging requirements.
- **Fixture design data**: test point list, coordinates, and pogo-pin types.
- **Golden sample** and **limit samples** (boards known to be marginally acceptable and known bad) for validating the test system.

**Design reviews and revision control**

- Keep schematic, layout, BOM, firmware, and test scripts under version control, tagged per hardware revision.
- Hold a **post-bring-up review** to convert lessons into checklist items and design rules.

### Worked Example: Bring-Up and Test Plan for a 48 V BLDC Servo Drive Board

**Requirements**: A 48 V, 15 A BLDC servo drive with an MCU, isolated CAN-FD, a dual-channel STO input, three half-bridges with gate drivers, low-side shunts with current-sense amplifiers, a magnetic encoder interface, and a 12 V/5 V/3.3 V auxiliary power tree.

**DFT provisions built into the design**

1. A Cortex-class SWD header (Tag-Connect footprint) and a UART console header, both at 3.3 V and clearly labeled.
2. 1.0 mm test pads on the 48 V input, the 12 V, 5 V, 3.3 V rails, reset, power-good signals, and the MCU clock, all on the bottom side for a bed-of-nails fixture, with tooling holes and fiducials.
3. Zero-ohm jumpers to split the gate-driver supply from the control supply, and a footprint for a bench dummy load on the 5 V rail.
4. Shunt sense outputs and the bus-voltage divider node brought to test pads; firmware test mode to read raw ADC counts.
5. A firmware **factory test mode** with commands to drive PWM outputs at a limited duty cycle with an enforced maximum current, read back all sensors, and exercise the CAN loopback.
6. STO channels with a dedicated test header, protected by an assembly note and a release checklist that verifies its jumpers are absent in shipping units.
7. Serial number, hardware revision, and calibration constants stored in protected non-volatile memory.

**Bring-up sequence**

1. **Inspection and X-ray** of the QFN gate drivers and the thermal pads of the power MOSFETs.
2. **Rail-to-ground resistance** measured on the 48 V, 12 V, 5 V, and 3.3 V rails and compared against the golden design values and across three boards.
3. **Auxiliary supply first**: apply 12 V to the auxiliary input through a 100 mA current limit, verify 5 V and 3.3 V, check ripple and power-up sequence.
4. **Processor**: read the device ID over SWD, flash a LED blink image, verify the clock and the console output.
5. **Peripherals**: ADC on reference and shorted inputs, PWM frequency and dead time with the gate drivers **unpowered from the high-voltage side**, CAN loopback and two-node test, encoder read.
6. **Gate-driver bring-up**: apply the gate-driver supply, verify UVLO and gate waveforms on an unpowered bus; confirm dead time of 300 ns with differential probes (inverse overlap absent).
7. **Low-voltage power stage**: apply 5 V on the bus with a 0.5 A current limit and a resistive-inductive dummy load; confirm current-sense scaling and offset, and measure the phase-current waveform.
8. **Protections**: verify overcurrent comparator thresholds at low bus voltage, desaturation behavior with a controlled fault, and bus overvoltage trip using a bench supply swept upward slowly.
9. **Bus voltage increased** in steps (12 V, 24 V, 36 V, 48 V), at each step checking switch-node overshoot against the device rating with margin, and thermal images under load.
10. **Motor**: unloaded motor open-loop rotation, then closed-loop current control, then speed control, then loaded tests and a thermal soak at maximum rated ambient.
11. **Safety**: fault injection on each STO channel (open, cross-short), verification of the STO response time, and confirmation that the test jumpers are removed.
12. **Pre-compliance**: conducted emissions scan and ESD/burst spot checks on the power and CAN ports.

**Production test derived from bring-up**

- **ICT or flying probe**: shorts, opens, and passive values on the power tree and analog front end.
- **Boundary scan and programming**: flash the MCU and bootloader through the SWD port using a pogo-pin fixture.
- **Functional test** (about 60 to 90 s): rail voltages and ripple checks, clock and reset verification, ADC offset calibration with shorted inputs, reference injection for gain calibration, PWM output at low voltage into a dummy load, CAN loopback, encoder simulation, STO channel verification with a test fixture, and storage of results per serial number.
- **Sampling-based burn-in** at elevated temperature for a defined percentage of units during the ramp-up phase, then reduced as the yield and field data prove the process stable.

**Output**: A board that has been verified step-by-step from power to full function, with documented limits, a production test flow derived from the bring-up procedures, and DFT features that provide access for programming, diagnostics, and calibration. The final coverage, limits, and timings must be confirmed on real production builds, because results vary with component lots, assembly process, and fixture condition.

### Common Pitfalls

- Applying full power on the first attempt, without current limit, unpowered rail checks, or thermal monitoring.
- Not planning test access until after layout, leaving nets with no probe or scan coverage.
- Test pads too small, unevenly distributed, or blocked by components, causing unreliable fixture contact.
- Probing crystals, high-speed lines, and high-impedance nodes with probes that disturb the circuit.
- Using long ground leads on oscilloscope probes, then chasing "noise" that is a measurement artifact.
- No documented boot-mode, reset, or recovery path, so a corrupted board cannot be revived.
- Assuming that a schematic or footprint is correct because it was reviewed; first boards commonly reveal pinout or footprint errors.
- Changing multiple things at once during debug, losing track of the cause.
- Bringing up the power stage at full voltage and load before validating gate drive, dead time, and current-sense scaling.
- Leaving test jumpers, bypasses, or enabled debug ports in shipping configurations, especially on safety circuits.
- Test limits set by guesswork rather than by measured distributions, causing either false failures or escapes.
- Ignoring measurement uncertainty and fixture wear in production test.
- Not capturing test data by serial number, losing traceability for field returns.
- Failing to feed bring-up findings back into the design and the checklists.

### Tools and Standards

- **Bench equipment**: programmable current-limited power supplies, digital multimeters, milliohm meters, LCR meters, oscilloscopes with high-impedance, differential, and current probes, logic analyzers and protocol analyzers, spectrum analyzers and near-field probes, thermal cameras, electronic loads, dynamometers or motor test rigs, curve tracers, and time-domain reflectometers.
- **Manufacturing test systems**: flying-probe testers, ICT systems with bed-of-nails fixtures, boundary-scan controllers and software, automated functional test systems, SPI/AOI/AXI machines, and test data management systems.
- **Debug and programming tools**: JTAG/SWD probes, vendor debuggers, gang programmers, USB-to-UART adapters, and evaluation boards.
- **Standards and references** (verify current editions): IEEE 1149.1 (boundary scan), IEEE 1149.4, IEEE 1149.6, IEEE 1149.7, IEEE 1687 (IJTAG), IPC-2221 (design), IPC-A-610 and J-STD-001 (assembly acceptance and soldering), IPC-9252 (electrical testing of unpopulated boards), IPC-2581 and ODB++ (manufacturing data exchange), IPC-356 (netlist for bare-board test), and IEC 61010-1 (safety requirements for electrical equipment for measurement and laboratory use), along with the applicable functional-safety standards for proof testing of safety functions.

### Related Topics

- Boundary Scan and JTAG Test Development
- In-Circuit and Flying Probe Test Programming
- Functional Test Fixture and Test Software Design
- Motor Drive Commissioning and Tuning
- Power Supply Validation and Characterization
- Manufacturing Yield Analysis and Statistical Process Control
- Firmware Factory Test Modes and Secure Debug Management
- EMC Pre-Compliance Testing
- Proof Testing of Safety Functions
- Failure Analysis and Root Cause Investigation