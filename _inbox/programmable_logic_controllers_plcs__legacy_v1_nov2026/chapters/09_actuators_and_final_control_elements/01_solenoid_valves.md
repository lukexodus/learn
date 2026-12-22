## Solenoid Valves

### Overview

A **solenoid valve** is an electromechanically operated valve. An electric current through a coil (the solenoid) produces a magnetic field that moves a ferromagnetic plunger (armature), which opens, closes, or redirects fluid flow. In PLC systems, the solenoid valve is one of the most common final control elements: a PLC digital output energizes the coil, and the valve controls compressed air, hydraulic oil, water, steam, gas, or other media.

Specific ratings, response times, and limits vary by manufacturer and model, so the datasheet of the selected valve always governs.

### Prerequisites

Each concept below is defined briefly before it is built on.

#### Final Control Element

A **final control element** is the device that directly changes a process variable (flow, pressure, position) in response to a controller command. Examples include valves, motors, and cylinders.

#### Electromagnet and Solenoid Coil

A **solenoid coil** is a wound copper wire. Current $I$ through $N$ turns creates magnetic force, approximated by the magnetomotive force:

$$\text{MMF} = N \cdot I$$

The pulling force grows with the ampere-turns and is strongest when the air gap between plunger and stop is smallest.

#### Fluid Power Basics

- **Pneumatic** systems use compressed air (commonly 4–8 bar in industry). **Hydraulic** systems use oil at much higher pressure.
- A **port** is a connection point. An **actuator** (such as a cylinder) converts fluid pressure into motion.
- **Single-acting cylinders** use fluid pressure in one direction and a spring for return. **Double-acting cylinders** use fluid pressure in both directions.

#### PLC Digital Output

A PLC digital output switches a load ON or OFF. Output types include **transistor** (DC, fast, sourcing or sinking), **relay** (AC or DC, higher current, slower, finite contact life), and **triac** (AC). The output type and rating must match the coil voltage and current.

**Key Points**

- A solenoid valve converts an electrical signal into fluid direction or flow control.
- Coil force depends on ampere-turns and air gap.
- The PLC output type must be compatible with the coil.

### Operating Principle

In the **de-energized** state, a spring holds the plunger against the seat (or away from it, depending on valve type). When the coil is **energized**, the magnetic force overcomes the spring force and fluid pressure, and the plunger moves.

```mermaid
flowchart LR
    A["PLC output ON"] --> B["Current flows in coil"]
    B --> C["Magnetic field builds"]
    C --> D["Plunger pulled against spring"]
    D --> E["Valve opens, closes, or shifts"]
    E --> F["Fluid flow changes"]
    F --> G["Actuator moves"]
    A2["PLC output OFF"] --> B2["Field collapses"]
    B2 --> C2["Spring returns plunger"]
    C2 --> D2["Valve returns to rest state"]
```

The animated sequence above is the same for all solenoid valves. What differs is how the plunger force is applied to the flow path, which gives the main valve families below.

### Classification

#### By Operating Method

| Type | How it works | Pressure requirement | Typical use |
| --- | --- | --- | --- |
| **Direct-acting** | Plunger directly opens or closes the main orifice | Works from zero pressure differential | Small orifices, low flow, vacuum, low-pressure service |
| **Pilot-operated (indirect, servo-assisted)** | Solenoid opens a small pilot port; line pressure moves a diaphragm or piston that opens the main orifice | Needs a minimum pressure differential (check datasheet) | Larger flow at low coil power |
| **Semi-direct (assisted lift, hybrid)** | Plunger is mechanically linked to the diaphragm and also pilots pressure | Works from zero differential and also handles higher flows | Wide pressure range with moderate size |

**Trade-off:** Direct-acting valves are independent of pressure but need a stronger coil as the orifice grows. Pilot-operated valves handle large flow with a small coil but fail to open if the pressure differential is below the minimum.

#### By Port and Position Configuration

Directional valves are described by **number of ports / number of positions** (for example, 3/2 means three ports, two positions).

| Designation | Ports | Positions | Typical function |
| --- | --- | --- | --- |
| 2/2 | 2 | 2 | On/off flow (shut-off) |
| 3/2 | 3 | 2 | Control a single-acting cylinder, apply and exhaust pressure |
| 4/2 | 4 | 2 | Control a double-acting cylinder |
| 5/2 | 5 | 2 | Control a double-acting cylinder with separate exhaust ports |
| 5/3 | 5 | 3 | Double-acting cylinder with a center position (closed, exhausted, or pressurized) |
| 3/3 | 3 | 3 | Special three-position functions |

#### Normal (Rest) State

- **Normally closed (NC):** flow blocked when de-energized, open when energized. This is the most common arrangement for general shut-off.
- **Normally open (NO):** flow passes when de-energized, blocked when energized.
- **Universal (for some 3/2 valves):** can be piped for either function.

The rest state decides what happens on power loss or a broken wire, so it is a safety-relevant selection.

#### By Actuation and Return

| Type | Description | Behavior on power loss |
| --- | --- | --- |
| **Single solenoid, spring return (monostable)** | One coil, spring returns the valve | Returns to the spring position |
| **Double solenoid (bistable, impulse, detented)** | Two coils, one for each position | Remains in last position (no spring) |
| **Air return (pneumatic return)** | Air pressure instead of mechanical spring | Returns to rest position if air is present |

For a double-solenoid valve, energizing **both coils at once** is typically an undefined or prohibited state, so the PLC program and (where required) hardwired interlocks must prevent it.

### Valve Symbols and Position Notation

Each position is drawn as a square. Arrows show flow paths, and a "T" shape shows a blocked port. Port labels follow ISO 5599 and ISO 1219:

| Function | Letter (ISO 1219) | Number (ISO 5599) |
| --- | --- | --- |
| Supply pressure | P | 1 |
| Working ports | A, B | 2, 4 |
| Exhaust | R, S | 3, 5 |
| Pilot (control) ports | Z, Y | 12, 14 |

The illustration below shows a 5/2 single-solenoid, spring-return valve in its de-energized state.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">5/2 Single-Solenoid Spring-Return Valve Symbol (svg_diagram)</text>

<rect x="190" y="90" width="100" height="100" fill="#ffffff" stroke="#222222" stroke-width="2" />
<rect x="290" y="90" width="100" height="100" fill="#ffffff" stroke="#222222" stroke-width="2" />

<polyline points="190,140 180,140 176,128 168,152 160,128 152,152 148,140 140,140" fill="none" stroke="#222222" stroke-width="2" />

<rect x="390" y="120" width="40" height="40" fill="#ffffff" stroke="#222222" stroke-width="2" />
<line x1="390" y1="160" x2="430" y2="120" stroke="#222222" stroke-width="2" />

<line x1="240" y1="190" x2="205" y2="100" stroke="#1d4ed8" stroke-width="2" />
<polygon points="205,100 203,110 211,108" fill="#1d4ed8" />
<line x1="220" y1="90" x2="255" y2="180" stroke="#1d4ed8" stroke-width="2" />
<polygon points="255,180 247,172 253,170" fill="#1d4ed8" />

<line x1="340" y1="190" x2="375" y2="100" stroke="#1d4ed8" stroke-width="2" />
<polygon points="375,100 369,108 377,110" fill="#1d4ed8" />
<line x1="360" y1="90" x2="325" y2="180" stroke="#1d4ed8" stroke-width="2" />
<polygon points="325,180 323,170 331,172" fill="#1d4ed8" />


<text x="240" y="212" text-anchor="middle" fill="`#222222`">1 (P)</text>

<text x="212" y="82" text-anchor="middle" fill="`#222222`">2 (B)</text>

<text x="270" y="82" text-anchor="middle" fill="`#222222`">3</text>

<text x="310" y="82" text-anchor="middle" fill="`#222222`">5</text>

<text x="368" y="82" text-anchor="middle" fill="`#222222`">4 (A)</text>

<text x="340" y="212" text-anchor="middle" fill="`#222222`">1</text>

<text x="240" y="236" text-anchor="middle" fill="`#222222`" font-size="12">Rest position (spring)</text>

<text x="340" y="236" text-anchor="middle" fill="`#222222`" font-size="12">Energized position</text>

<text x="160" y="172" text-anchor="middle" fill="`#222222`" font-size="12">Spring</text>

<text x="410" y="176" text-anchor="middle" fill="`#222222`" font-size="12">Solenoid</text>

<text x="320" y="270" text-anchor="middle" fill="`#555555`" font-size="12">Schematic only: exact flow routing and port numbering differ by valve model</text>

</svg>

In ISO convention, the square **adjacent to the spring** (left) represents the rest position when the solenoid is on the right. The square next to the solenoid shows the energized state.

**Key Points**

- Designation "X/Y" means X ports and Y positions.
- Direct-acting valves work from zero pressure, while pilot-operated valves require a minimum differential.
- Rest state (NC/NO) and return method (spring, air, or detent) determine power-loss behavior.
- Double-solenoid valves hold position and must never be energized on both coils simultaneously.

### Construction and Components

| Component | Function |
| --- | --- |
| **Coil (solenoid)** | Wound wire in a housing that generates the magnetic field |
| **Plunger / armature** | Ferromagnetic core that moves under magnetic force |
| **Core tube (armature tube)** | Guides the plunger and separates the media from the coil in many designs |
| **Return spring** | Returns the plunger to its rest position when de-energized |
| **Shading ring (AC coils)** | Copper ring that creates a phase-shifted flux to prevent chatter at AC zero crossings |
| **Seat and orifice** | Opening that the plunger or diaphragm closes against |
| **Seals** | Provide sealing against leakage (see materials below) |
| **Body** | Holds ports and internal parts (brass, stainless steel, plastic, aluminum) |
| **Manual override** | Lets the valve be shifted without electrical power |

**Manual override** is valuable for commissioning and troubleshooting. Types include push-button, push-and-turn (latching), and slotted screw. A latching override left engaged can mask PLC control, so many plants require it to be returned to the neutral position and labeled.

### Coil Electrical Characteristics

#### Supply Types

| Coil type | Typical voltages | Behavior |
| --- | --- | --- |
| **DC** | 12 V, 24 V (most common in PLC panels) | Constant current, quiet, no inrush spike |
| **AC** | 24 V, 110/120 V, 230 V (50/60 Hz) | Higher inrush current, shading ring, can hum |

Using a coil on the wrong voltage or frequency can overheat it or prevent the valve from shifting.

#### Power and Current

DC coil current from power rating:

$$I = \frac{P}{V}$$

Example: a 24 V DC coil rated at 2.5 W draws

$$I = \frac{2.5\ \text{W}}{24\ \text{V}} \approx 0.104\ \text{A}$$

Coil resistance and the steady-state check:

$$R = \frac{V}{I}$$

#### AC Inrush and Holding Current

An AC coil has a low impedance while the plunger is open (large air gap) and a much higher impedance once the plunger is seated. [Unverified] Inrush current is often several times the holding current, with figures of roughly 3 to 10 times quoted by various manufacturers. If the plunger is blocked from seating (for example, by debris, low voltage, or excessive pressure), the high inrush current continues and the coil can burn out.

DC coils do not exhibit this behavior, because impedance is set by resistance and does not change as the plunger seats.

#### Duty Cycle

- **Continuous duty (100% ED)** coils are designed to stay energized indefinitely, and heat dissipates at a steady state.
- **Intermittent duty** coils are rated for limited on-time and need cooling periods.

Coil temperature rise matters: coil insulation has a temperature class, and exceeding it shortens life. Resistance also rises with temperature, which lowers current and magnetic force on hot DC coils.

$$R_T = R_{20}\left[1 + \alpha\,(T - 20)\right]$$

with $\alpha \approx 0.00393\ \text{K}^{-1}$ for copper. For example, a coil that is 100 K hotter than its 20 °C reference has resistance about 39% higher, so a hot coil on a low supply may fail to shift the valve.

#### Voltage Tolerance

Coils are typically specified for a tolerance (commonly around ±10%). Plan for supply sag, cable drop, and temperature effects so that the valve still switches reliably at the minimum voltage.

#### Power-Saving (Reduced Holding Power) Coils

Some coils use an electronic circuit that supplies a high pull-in current and then reduces to a lower holding current. This reduces heat and energy use but needs the correct supply voltage and may behave differently with PWM or ripple-heavy supplies.

#### Protection of Coil Indicators

Many connectors include an LED indicator and a surge suppressor in the coil plug. This provides visual confirmation of coil voltage, not confirmation that the valve actually shifted.

**Key Points**

- Confirm coil voltage, AC vs. DC, frequency, and duty rating for the application.
- AC coils draw high inrush current and can burn out if the plunger does not seat. DC coils do not.
- Hot coils have higher resistance and lower force, so check the minimum operating voltage under worst-case temperature.

### Interfacing with a PLC

#### Matching the Output Module

| PLC output type | Suitable coil | Considerations |
| --- | --- | --- |
| Transistor (DC), sourcing (PNP) | DC coil | Check per-point current limit and total module current |
| Transistor (DC), sinking (NPN) | DC coil | Wiring polarity differs from sourcing |
| Relay | AC or DC coil | Higher current and mixed voltages possible, finite contact life, slower |
| Triac | AC coil | Leakage current when off can keep small coils partly energized |

A typical per-point transistor output is rated in the range of hundreds of milliamps up to a few amps. Verify the coil's steady-state and inrush current against the output rating, not only the nominal wattage.

#### Typical Wiring (24 V DC, Sourcing Output)

```plaintext
24 V DC (+) ----> PLC output terminal (Q0.0, sourcing) ----> Coil (+)
                                                              Coil (-) ----> 0 V
```

Key practices:

- Run the coil power return to the same 0 V reference as the PLC output supply, according to the module's wiring diagram.
- Fuse output groups according to the module and wiring ratings.
- Use ferrules or properly terminated conductors, and keep coil wiring separate from low-level signal wiring where practical.

#### Inductive Kickback and Surge Suppression

A coil stores energy in its magnetic field. When the current is interrupted, the field collapses and creates a voltage spike. The energy stored is

$$E = \frac{1}{2} L I^2$$

The spike can damage transistor outputs, create electrical noise, and wear relay contacts. Suppression options:

| Load | Suppression method | Notes |
| --- | --- | --- |
| DC coil | **Flyback (freewheel) diode** across the coil, cathode to positive | Simple and effective, but slows valve drop-out (release) because the current decays through the diode |
| DC coil | Diode plus Zener diode in series, or a TVS diode | Faster release than a plain diode while still limiting the spike |
| DC coil | Varistor (MOV) | Clamps the spike, moderate effect on release time |
| AC coil | RC snubber or varistor | Choose values from manufacturer guidance |

Many valve connector plugs already include a suppression component. Check before adding a second one, because duplicated suppression is wasteful and a plain diode can change timing. Many PLC output modules also include internal clamping, though its adequacy depends on the module and coil, so follow the output module's manual.

**Polarity warning:** A flyback diode installed backward creates a short circuit when the coil is energized.

#### Controlling Valves in Ladder Logic

Single-solenoid, spring-return valve:

```plaintext
|--[ Start_Cyl ]--[ /Fault ]-----------------( Valve_Y1 )--|
```

The valve output `Valve_Y1` is true whenever the start condition is true and no fault exists. When the output turns off, the spring returns the valve.

Double-solenoid valve with mutual interlock:

```plaintext
|--[ Extend_Cmd ]--[ /Retract_Cmd ]--[ /Valve_Y2 ]---( Valve_Y1 )--|
|--[ Retract_Cmd ]--[ /Extend_Cmd ]--[ /Valve_Y1 ]---( Valve_Y2 )--|
```

Each output's rung includes the **normally closed contact of the opposite output** so both coils cannot be energized in the same scan. Many double-solenoid valves are held by a pulse, so some designs use a short pulse timer instead of a continuous output to reduce heat.

#### Position Confirmation and Feedback

An energized coil does not prove the valve shifted or the cylinder moved. Common feedback methods:

- **Magnetic reed or Hall-effect sensors** on cylinders confirm end positions.
- **Valve position sensors** (some valve islands and process valves have built-in microswitch or proximity feedback).
- **Pressure switches** confirm that pressure is present or has been released.
- **Timeout monitoring in the PLC:** a timer starts when the valve is commanded, and a fault is raised if the confirming input does not arrive within the expected time.

#### Valve Manifolds and Fieldbus Valve Islands

Instead of wiring each valve to its own PLC output, valve terminals (islands) group many solenoid valves on a manifold with shared supply and exhaust. A fieldbus or industrial Ethernet interface (such as PROFINET, EtherNet/IP, EtherCAT, or IO-Link) carries the valve commands from the PLC over one cable. Benefits include reduced wiring, easier diagnostics (short circuit and broken-coil detection on many models), and compact installation. Availability and diagnostics differ by product.

**Key Points**

- Check the output module's current, voltage, and type against the coil data, including inrush for AC.
- Always provide surge suppression, and avoid doubling it unintentionally.
- Interlock the two coils of a double-solenoid valve in the program.
- Confirm motion with sensors and timeouts rather than assuming that an energized coil means the valve shifted.

### Selection Criteria

```mermaid
flowchart TD
    A["Identify medium: air, oil, water, steam, gas, chemical"] --> B["Select body and seal materials compatible with medium and temperature"]
    B --> C["Determine function: shut-off, diverting, mixing, or cylinder control"]
    C --> D["Choose port and position configuration: 2/2, 3/2, 5/2, 5/3"]
    D --> E["Choose rest state and return: NC or NO, spring, air, or detent"]
    E --> F["Size valve for required flow using Cv or Kv"]
    F --> G{"Pressure differential available at minimum?"}
    G -->|"Zero or low"| H["Direct-acting or semi-direct"]
    G -->|"Adequate"| I["Pilot-operated possible"]
    H --> J["Select coil: voltage, AC or DC, power, duty, tolerance"]
    I --> J
    J --> K["Check environment: IP rating, ambient temperature, hazardous area"]
    K --> L["Check PLC output compatibility and suppression"]
    L --> M["Plan mounting, piping, filtration, lubrication, and manual override"]
```

#### Medium Compatibility

| Medium | Typical considerations |
| --- | --- |
| Compressed air | Filtration and regulation are needed. Check whether the valve requires lubricated or non-lubricated air |
| Hydraulic oil | High-pressure rated body, appropriate seals (often NBR or FKM depending on fluid) |
| Water | Brass or stainless body, watch for scale and particles, and consider water hammer |
| Steam | High-temperature seals (such as PTFE) and a body rated for steam, use a valve intended for steam service |
| Aggressive chemicals | Stainless steel, PTFE, or specially chosen plastics, sealed so that the medium does not contact the coil |
| Gases (fuel gas) | Use only valves certified for the gas and application. Fuel gas shut-off valves are typically governed by safety standards and local codes |

#### Seal Materials

| Seal material | Typical suitability |
| --- | --- |
| NBR (nitrile) | General air, mineral oils |
| EPDM | Water, steam (limited), many acids and alkalis, **not** suitable for mineral oils |
| FKM (Viton) | Oils, fuels, many chemicals, higher temperatures |
| PTFE | Wide chemical resistance, high temperature, steam |

Always verify against the manufacturer's compatibility chart, because temperature and concentration change suitability.

#### Flow Sizing: Cv and Kv

The flow coefficient describes valve capacity.

- **Cv** (US): gallons per minute of water at 60 °F that pass with a pressure drop of 1 psi.
- **Kv** (metric): cubic meters per hour of water that pass with a pressure drop of 1 bar.

The two are related by approximately

$$K_v \approx 0.865 \cdot C_v$$

For liquids, the flow relationship is

$$Q = K_v\sqrt{\frac{\Delta P}{SG}}$$

where $Q$ is in m³/h, $\Delta P$ is in bar, and $SG$ is specific gravity relative to water.

**Example:** A water valve must pass 6 m³/h with a 0.5 bar pressure drop. Required $K_v$:

$$K_v = \frac{Q}{\sqrt{\Delta P / SG}} = \frac{6}{\sqrt{0.5/1}} \approx 8.49$$

Choose a valve with a Kv at or above this value, preferably with margin.

**Pneumatic valves** are often rated by **nominal flow rate (for example in L/min at a stated pressure)** or by **orifice diameter** and **Cv**. Compressible-gas sizing is more complex, since choked flow and temperature matter. Use the manufacturer's sizing method for air and gases.

For a cylinder, the required valve flow depends on the cylinder volume swept per second. Swept volume:

$$V = A \cdot s = \frac{\pi D^2}{4}\cdot s$$

where $D$ is bore diameter and $s$ is stroke. Divide by the desired stroke time to get an approximate volumetric flow, then convert to free-air flow using the absolute pressure ratio and size the valve with margin. [Inference] An undersized valve limits actuator speed because it restricts flow, and it can lead to sluggish motion even with sufficient supply pressure.

#### Pressure Rating

Check two pressure values on the datasheet:

- **Operating pressure range (minimum to maximum):** pilot-operated valves have a minimum differential below which they will not open or hold.
- **Maximum differential across the seat:** direct-acting valves have an upper limit, because the coil force must overcome pressure acting over the orifice.

Surge pressure from **water hammer** (sudden stoppage of liquid flow) can exceed the nominal pressure. A slow-closing variant, a surge arrestor, or a different valve type can help.

#### Response Time

Typical pneumatic solenoid valves respond in the **millisecond** range, but specific values depend on the model, pressure, and suppression circuit. Response time has two parts:

$$t_{total} = t_{electrical} + t_{mechanical}$$

where $t_{electrical}$ is the time for coil current to build and $t_{mechanical}$ is the plunger and spool movement time. Adding a plain flyback diode lengthens the release time, since the coil current decays slowly.

#### Environmental and Hazardous Area Ratings

- **IP rating** of the coil and connector (for example, IP65 or IP67) requires correct gasket seating and tightened connectors, and is not equivalent to a washdown rating.
- **Ambient and media temperature limits** apply to coil insulation class and to seals.
- **Hazardous areas:** valves for explosive atmospheres need appropriate certification (such as ATEX/IECEx zones or NEC classes and divisions). Coils may be encapsulated, intrinsically safe, or in explosion-proof enclosures.

**Key Points**

- Choose body and seal materials based on the medium, concentration, and temperature.
- Size by Kv/Cv or the manufacturer's flow data, with margin.
- Match operating method to the available pressure differential.
- Check coil temperature limits, IP rating, and hazardous area certification.

### Installation and Maintenance

#### Piping and Mounting

- Install according to the flow-direction arrow on the body for valves that are direction sensitive.
- Many valves can be mounted in any orientation, but some (especially certain pilot-operated or large-bore valves) have preferred orientation. Check the datasheet, and mount with the coil upward if the manufacturer recommends it.
- Use a **strainer or filter** upstream, since particles can hold the plunger or seat open. Compressed air systems typically use filter-regulator units with condensate drains.
- Do not overtighten pipe fittings, which can crack ports or distort the body. Apply sealant according to the manufacturer's instructions and keep it out of internal passages.
- Support piping so its weight does not stress the valve body.
- Vent or exhaust ports should be unobstructed. Silencers on pneumatic exhaust reduce noise but can clog and slow the cylinder.
- Allow clearance to remove the coil and access the manual override.

#### Electrical Installation

- Verify the supply voltage and polarity (for DC and for any polarized suppression device) before energizing.
- Tighten connector screws and gaskets to maintain the IP rating.
- Do not energize an AC coil removed from its valve body, because without the plunger in the core, impedance is low and the coil can overheat in seconds.

#### Preventive Maintenance

| Task | Reason |
| --- | --- |
| Keep air clean, dry, and filtered | Contamination and moisture are leading causes of sticking and seal wear |
| Check and drain filters and condensate traps | Prevents water and particles reaching valves |
| Inspect for audible leaks and exhaust leakage | Detects worn seals and spools |
| Check coil temperature and discoloration | Overheating suggests wrong voltage, duty, or blocked plunger |
| Replace seals or rebuild kits at intervals | Seal wear increases leakage |
| Test manual overrides | Confirms the function for troubleshooting and emergencies |
| Record cycle counts where possible | Useful for predictive maintenance, since valve life is typically quoted in cycles |

Rubber seals swell, harden, or degrade over time or with incompatible fluids. In lubricated pneumatic systems, switching to non-lubricated air after oil has been used can leave valves dry or washed of grease, so follow the manufacturer's guidance about lubrication.

### Safety Considerations

- **Fail-safe position:** choose NC or NO, spring return or detented, according to what the machine should do on loss of power or air. For example, a fuel shut-off valve should typically close on power loss.
- **Stored energy:** a de-energized pneumatic or hydraulic system can still hold pressure in cylinders, lines, and accumulators. Follow lockout/tagout procedures and use properly rated exhaust (dump) valves to release stored energy before maintenance.
- **Safety-rated valves:** a standard solenoid valve is not by itself a safety component. Where the valve forms part of a safety function (for example, pressing or clamping hazards), use valves and architectures that meet the required performance level or safety integrity (such as ISO 13849-1 or IEC 62061), such as dual-channel safety valves with position monitoring, with a safety-rated controller. Fuel gas and burner applications are covered by their own standards and codes.
- **Unexpected motion on startup:** a double-solenoid valve holds its last position, but on a pressure restart or manual override, motion may occur. Consider soft-start or slow-start valves and program the initial state deliberately.
- **Pressure ratings:** never exceed the rated pressure and temperature of the valve, tubing, or fittings.

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Valve does not shift | No coil voltage, low voltage, blown fuse, failed output, burnt coil, insufficient pressure on pilot-operated type, stuck plunger | Measure voltage at the coil, check LED, listen or feel for a click, test manual override, measure coil resistance, verify minimum pressure |
| Coil buzzes or hums (AC) | Plunger not seating, worn or broken shading ring, debris, low voltage | Check supply voltage, inspect for contamination, replace coil or valve |
| Coil overheating or burnt | Wrong voltage or frequency, plunger not seating (AC), excessive duty, high ambient temperature, wrong coil | Compare ratings, check seating and pressure, check duty cycle |
| Valve shifts but slowly | Undersized valve or tubing, clogged exhaust silencer, low pressure, throttle set too tight | Inspect silencers and flow controls, check pressure and sizing |
| Valve leaks internally (air from exhaust) | Worn or contaminated seals or spool, debris on seat | Clean or replace seals and check filtration |
| Valve stays in energized position after power off | Sticky plunger, residual magnetism, broken spring, contamination, flyback delay (if diode fitted) | Check manual action, inspect internals, review suppression circuit |
| PLC output module fails repeatedly | No surge suppression, load exceeds rating, short circuit | Add or verify suppression, check coil current and wiring |
| Both double-solenoid coils energized | Program fault or missing interlock | Add mutual interlock logic and verify outputs |
| Intermittent operation | Loose connector, supply voltage dips, intermittent PLC output | Check connections, monitor voltage during operation |

**Measuring a coil:** With power off and the coil disconnected, measure resistance with a multimeter and compare to the datasheet. A very high or open reading indicates a broken winding, while a very low reading suggests shorted turns. [Inference] Resistance checks detect gross failures but may not reveal weak insulation or partially shorted turns.

### Worked Examples

#### Example 1: Single-Acting Cylinder Control

**Requirement:** Extend and retract a spring-return single-acting cylinder with a 24 V DC PLC.

**Selection:** A 3/2 normally closed, single-solenoid, spring-return valve.

- De-energized: supply port P is blocked, and the cylinder port is connected to exhaust, so the cylinder spring retracts it.
- Energized: P connects to the cylinder port, and the cylinder extends.

**PLC logic:**

```plaintext
|--[ Extend_Request ]--[ /Estop_Active ]----------( Y_Extend )--|
```

**Output:** Cylinder extends while `Y_Extend` is on and retracts when it turns off, including on power loss.

#### Example 2: Double-Acting Cylinder with 5/2 Valve

**Requirement:** Extend and retract a double-acting cylinder, with the cylinder holding position on power loss.

**Selection:** A 5/2 **double-solenoid (detented)** valve.

- Coil Y1 energized: P to A, B to exhaust, so the cylinder extends.
- Coil Y2 energized: P to B, A to exhaust, so the cylinder retracts.
- With both coils off, the valve stays in its last position.

**Interlocked logic:** use mutual interlocks as shown earlier. Add end-position sensors and a travel timeout:

```plaintext
|--[ Y_Extend ]--[ /S_Extended ]--[ TON T1 PT=3s ]--|
|--[ T1.DN ]-----------------------------------( Fault_ExtendTimeout )--|
```

**Output:** Position holds on power loss. If the cylinder fails to reach the extended sensor within 3 seconds, the PLC raises a fault.

#### Example 3: Coil Current and Output Check

**Requirement:** Connect four 24 V DC, 3 W coils to a transistor output module with a per-point rating of 0.5 A and a total module rating of 2 A.

$$I_{coil} = \frac{3\ \text{W}}{24\ \text{V}} = 0.125\ \text{A}$$

- Per point: $0.125\ \text{A} < 0.5\ \text{A}$, which is acceptable.
- Four coils on at once: $4 \times 0.125 = 0.5\ \text{A} < 2\ \text{A}$, which is acceptable.

**Output:** The outputs are within ratings. A flyback diode or a suppressed connector plug is still needed on each coil.

#### Example 4: Water Valve Sizing

**Requirement:** Fill a tank with 3 m³/h of water. Available pressure drop across the valve is 0.3 bar.

$$K_v = \frac{3}{\sqrt{0.3}} \approx 5.48$$

**Selection:** A 2/2 normally closed valve with $K_v \ge 5.5$, ideally 7 or higher for margin. With a low pressure differential available, confirm the pilot-operated valve's minimum differential is below 0.3 bar. If not, choose a direct-acting or semi-direct (assisted lift) valve. Because the water line may produce water hammer, consider a slow-closing type or add a surge arrestor.

#### Example 5: Voltage Margin on a Long Cable

**Requirement:** A 24 V DC, 4 W coil is wired 40 m from the supply with 0.75 mm² copper conductors. Check the cable drop.

$$I = \frac{4}{24} \approx 0.167\ \text{A}$$



$$R_{cable} = \frac{0.0175 \times 2 \times 40}{0.75} \approx 1.87\ \Omega$$



$$V_{drop} = 0.167 \times 1.87 \approx 0.31\ \text{V}$$

The coil sees approximately 23.7 V, which is within a typical −10% tolerance (21.6 V minimum). The margin is adequate, but remember to reserve some for supply sag and hot-coil resistance rise.

### Checkpoint

Try these before moving on. Answers follow.

1. A valve is labeled 5/2. What does that mean?
2. Why can an AC coil burn out if its plunger does not seat?
3. What is the purpose of a flyback diode, and what side effect does it have?
4. A pilot-operated valve does not open on a nearly unpressurized line. Why?
5. Why shouldn't both coils of a double-solenoid valve be energized together?

**Answers**

1. Five ports and two positions.
2. With the plunger unseated, the air gap is large and impedance is low, so the high inrush current continues and overheats the coil. DC coils do not behave this way.
3. It clamps the voltage spike produced when the coil current is interrupted, protecting the output. A plain diode slows valve release because the coil current decays more slowly.
4. Pilot-operated valves use line pressure to move the main diaphragm or piston, so they need a minimum pressure differential.
5. The state is typically undefined or prohibited and can cause erratic spool position or coil overheating, so the PLC program should interlock the two outputs.

### Practical Selection Checklist

- **Medium:** type, temperature, cleanliness, and compatibility of body and seals.
- **Function:** port/position configuration, rest state, and return method.
- **Hydraulic/pneumatic:** pressure range, minimum differential, flow ($K_v$ or $C_v$), and response time.
- **Electrical:** coil voltage, AC or DC, power, duty cycle, tolerance, and connector type.
- **PLC interface:** output type, current rating, suppression, and interlocks.
- **Environment:** IP rating, ambient temperature, vibration, and hazardous area certification.
- **Safety:** fail-safe position, stored energy release, and need for safety-rated architecture.
- **Lifecycle:** manual override, spare parts, diagnostics, and manifold or fieldbus integration.

**Conclusion**

A solenoid valve turns a PLC output into controlled fluid flow. Reliable results depend on choosing the right operating method and port configuration, sizing for flow and pressure, matching seals to the medium, matching the coil to the supply and PLC output, and protecting the circuit from inductive kickback. Programming interlocks, position feedback with timeouts, and a deliberate fail-safe state turn a basic valve into a dependable part of the machine.

**Related Topics**

- Pneumatic cylinders and rotary actuators
- Valve manifolds and fieldbus valve islands
- Proportional and servo valves
- Hydraulic directional control valves
- PLC digital output modules and wiring
- Inductive load suppression techniques
- Pneumatic air preparation (filters, regulators, lubricators)
- Safety valves and dual-channel safety architectures
- Hazardous-area equipment and explosion protection
- Sequence control and electro-pneumatic circuit design