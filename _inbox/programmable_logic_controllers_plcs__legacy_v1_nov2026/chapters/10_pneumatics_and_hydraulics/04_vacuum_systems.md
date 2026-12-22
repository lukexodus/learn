## Vacuum Systems


### Overview

A **vacuum system** in industrial automation uses a pressure below ambient atmospheric pressure to hold, lift, move, or release objects. In PLC-controlled machines, vacuum is the standard way to handle flat, smooth, fragile, or irregular parts such as cartons, sheet metal, glass, plastic films, bottles, electronic components, and bags. Instead of mechanical fingers, a vacuum gripper applies a pressure difference across a suction cup, and the surrounding atmosphere pushes the part against the cup.

The PLC controls a vacuum system through **vacuum valves** (digital outputs) and monitors it through **vacuum switches or analog vacuum sensors** (digital or analog inputs). A pick cycle typically follows this pattern:

1. The PLC moves the suction cup onto the part.
2. The PLC energizes the vacuum valve (or ejector supply valve).
3. Air is evacuated from the cup, and vacuum level rises.
4. A vacuum switch confirms that the set level is reached, proving the part is held.
5. The machine moves the part.
6. At the place position, the PLC removes vacuum and often adds a short **blow-off** pulse for a clean release.

**Key Points**

- Vacuum handling holds parts by pressure difference, so holding force depends on vacuum level and effective cup area.
- Vacuum is generated either by a **Venturi ejector** (compressed-air driven) or by an **electric vacuum pump or blower**.
- Sensing vacuum level lets the PLC prove that a part is truly held, which mechanical gripper sensors cannot do directly.
- Leakage is the main enemy of reliable vacuum handling, so surface, cup selection, and flow capacity matter as much as vacuum level.

### Vacuum Fundamentals

**Pressure terminology.** Vacuum is expressed relative to atmospheric pressure, and several units are used in practice.

| Unit | Notes |
| --- | --- |
| kPa (negative gauge, for example -60 kPa) | Common in datasheets, gauge reference |
| % vacuum | 0% = atmospheric, 100% = perfect vacuum (about -101.3 kPa) |
| mbar or bar (negative gauge) | Common in European datasheets |
| mmHg or inHg | Common in older or US documentation |
| Torr | Mostly used in high-vacuum science |

Conversion reference: $1\ \text{bar} = 100\ \text{kPa}$, $1\ \text{atm} \approx 101.325\ \text{kPa} \approx 760\ \text{mmHg}$, and $1\ \text{inHg} \approx 3.386\ \text{kPa}$.

**Vacuum ranges.**

| Range | Approximate absolute pressure | Typical use |
| --- | --- | --- |
| Low (rough) vacuum | Atmospheric down to about 1 mbar absolute | Industrial suction handling, the focus of PLC pneumatic systems |
| Medium vacuum | About 1 to 10⁻³ mbar | Vacuum packaging, drying, some coating processes |
| High vacuum | Below about 10⁻³ mbar | Semiconductor and research processes, outside typical PLC handling |

Industrial handling usually operates around -20 kPa to -90 kPa gauge. The practical maximum depends on the generator type, since a standard single-stage ejector can only reach roughly 85-90% vacuum, and real systems rarely approach the theoretical limit because of leakage.

**Two key quantities.** A vacuum generator is described by two numbers that trade off against each other.

- **Maximum vacuum level**, the lowest pressure the generator can reach with the system sealed.
- **Suction rate (free-air flow)**, the volume of air per unit time the generator can remove at atmospheric inlet pressure, typically in L/min or NL/min.

High vacuum with small flow suits sealed, non-porous surfaces. Large flow at moderate vacuum suits porous or leaky surfaces such as cardboard.

### Holding Force Calculation

The theoretical holding force of one suction cup is the pressure difference times the effective cup area:

$$F_{theory} = \Delta P \cdot A = \Delta P \cdot \frac{\pi d^2}{4}$$

where $\Delta P$ is the pressure difference (atmospheric minus cup pressure, in Pa) and $d$ is the effective cup diameter.

The practical force requirement must account for load orientation, acceleration, and safety:

$$F_{required} = m \cdot (g + a) \cdot S$$

for a vertical lift, where $m$ is the mass, $a$ is the peak acceleration, and $S$ is the safety factor. For a **horizontal** (sliding) load on a vertical surface, friction carries the load, so the force must also satisfy:

$$F_{hold} \cdot \mu \geq m \cdot (g + a) \cdot S$$

Common planning practice uses a safety factor $S$ of at least 2 for horizontal lifting and higher for vertical surface handling (values such as 4 or more are often recommended), but the correct factor depends on the supplier's guidance and the risk of dropping the part.

The number of cups needed is:

$$n = \frac{F_{required}}{F_{theory}}$$

**Example: sizing cups for a steel sheet**

Given: steel sheet mass 4 kg, lifted horizontally, peak acceleration 5 m/s², safety factor 2, vacuum level -60 kPa (so $\Delta P = 60{,}000$ Pa), cup diameter 50 mm.

- Required force: $4 \times (9.81 + 5) \times 2 \approx 118.5$ N
- Area of one cup: $\pi (0.05)^2 / 4 \approx 1.963 \times 10^{-3}$ m²
- Theoretical force per cup: $60000 \times 1.963\times10^{-3} \approx 117.8$ N
- Cups required: $118.5 / 117.8 \approx 1.01$, so 2 cups at minimum

**Output:** two 50 mm cups meet the requirement on paper. A practical design would use 3 or 4 cups to spread the load, resist peeling and tilting, and maintain holding if one cup leaks. Datasheet holding-force tables for a specific cup are more reliable than the theoretical value, because cup deformation and surface condition reduce the effective area.

### Vacuum Generation

#### Venturi Ejectors

An **ejector** uses compressed air flowing through a nozzle to entrain air from the suction port (the Venturi effect). It has no moving parts, is compact, light, and cheap, and can be mounted close to the cup, which minimizes evacuation time.

| Type | Behavior | Notes |
| --- | --- | --- |
| Single-stage | One nozzle | Highest vacuum level, lower flow, simple |
| Multi-stage | Several nozzles in series | Higher suction flow at moderate vacuum, lower air consumption for the flow delivered |
| With integrated valves | Includes supply valve, blow-off valve, switch, and sometimes a filter | Simplifies wiring and piping, common in modern compact units |
| With air-saving function | Shuts off compressed air once the set vacuum is reached | Saves large amounts of compressed air in holding phases |

Ejector characteristics:

- Typical supply pressure is around 4-6 bar, and the datasheet usually specifies an optimum pressure.
- Air consumption is continuous while the ejector runs, so ejectors are energy-intensive compared with pumps unless the air-saving function is used.
- Exhaust can be noisy, so silencers are normally fitted, but silencers can clog and reduce performance over time.
- Vacuum level and flow vary with supply pressure, so an unstable supply causes unstable vacuum.

#### Electric Vacuum Pumps and Blowers

| Type | Typical vacuum | Typical use |
| --- | --- | --- |
| Rotary vane (dry or oil-lubricated) | Medium to high rough vacuum | General industrial handling, packaging |
| Diaphragm pump | Moderate vacuum, lower flow | Small systems, clean applications |
| Side-channel or regenerative blower | Low vacuum, very high flow | Porous or leaky surfaces such as cardboard, wood, and bags |
| Claw or screw pump | Rough vacuum with high capacity | Central systems for large machines |
| Liquid ring pump | Moderate vacuum, tolerant of liquids | Wet or dirty processes |

Pumps are more energy-efficient for continuous high-flow demand and are used in **central vacuum systems** serving many cups through a manifold with a **vacuum reservoir (buffer tank)** and a pressure switch controlling the pump. A reservoir shortens pick time, reduces pump cycling, and smooths pressure. A central system needs a valve per gripping point to isolate it.

**Selection comparison.**

| Criterion | Ejector | Electric pump or blower |
| --- | --- | --- |
| Installation | Simple, close to the cup | Needs piping, pump, and reservoir |
| Response time | Very fast | Slower unless a reservoir is used |
| Energy efficiency | Low without air-saving | Generally higher at high duty |
| Maintenance | Silencer and filter cleaning | Pump service, filters, oil (some types) |
| Noise | Can be high | Depends on pump type |
| Best for | Decentralized, small to medium flow, cyclic use | Centralized, high flow, continuous use |

Actual figures vary by manufacturer and model.

### Suction Cups

Cup selection often matters more than the generator.

| Cup type | Characteristics | Typical use |
| --- | --- | --- |
| Flat | Simple, strong lateral stability, low stroke | Flat, rigid, smooth parts such as sheets and panels |
| Flat with ribs (reinforced) | Resists deformation for thin or heavy loads | Heavy sheets, large flat surfaces |
| Bellows (1.5 to 8.5 folds) | Compensates for height variations and uneven or curved surfaces, absorbs impact | Packaging, cartons, bottles, irregular parts |
| Oval | Long thin contact area | Long narrow parts such as profiles and tubes |
| Deep | Fits strongly curved surfaces | Round parts |
| Foam / sponge | Seals rough or porous surfaces | Wood, cardboard, textured or uneven surfaces |
| Soft (thin lip) | Conforms to delicate surfaces, very low marking | Films, bags, fragile parts |
| Conductive (ESD) | Dissipates static charge | Electronics |

**Cup materials.**

| Material | Notes |
| --- | --- |
| Nitrile rubber (NBR) | General purpose, oil resistant |
| Silicone | Food-safe options, good for smooth surfaces, low marking, limited abrasion resistance |
| Polyurethane (PU) | High wear resistance, good for rough surfaces and heavy duty |
| Fluoroelastomer (FKM) | High-temperature and chemical resistance |
| EPDM | Resistant to some chemicals and weathering |

Check the manufacturer's data for temperature range, chemical resistance, and marking behavior. Material choice varies by application and should be validated by test.

**Mounting.** Cups attach through spring-loaded plungers, fixed fittings, or swivel joints that tolerate tilt. **Spring-loaded fittings** compensate for height tolerance and soften contact, which helps protect fragile parts and extend cup life.

### Vacuum Sensing

| Sensor type | Output | Typical use |
| --- | --- | --- |
| Vacuum switch (mechanical or electronic) | Digital, with an adjustable switch point and hysteresis | Part-present confirmation |
| Electronic vacuum sensor with display | Digital PNP or NPN, sometimes with teach-in, two setpoints | Part-present plus a leak or low-vacuum warning |
| Analog vacuum sensor | 0-10 V, 4-20 mA, or IO-Link process value | Trending, diagnostics, vacuum level control |
| IO-Link ejector or sensor | Digital communication of vacuum level, counters, and diagnostics | Smart systems with parametrization and monitoring |

**Setpoints and hysteresis.** Electronic switches often provide two setpoints:

- **Switch-on or part-held setpoint**, where the output turns on when vacuum is above this level (part attached).
- **Switch-off or release setpoint**, where the output turns off when vacuum falls below this level (hysteresis prevents chatter).

Vacuum level thresholds should leave margin above the minimum holding requirement. A threshold set too close to the limit causes false "part held" signals, and one set too high causes false failures on porous or leaky parts.

### Control Components and Circuits

**Typical valves.**

| Function | Valve | Notes |
| --- | --- | --- |
| Ejector supply | 2/2 or 3/2 solenoid valve (normally closed) | Turns the ejector on or off |
| Vacuum holding | Normally closed 2/2 valve or integrated | Isolates a section of central vacuum |
| Blow-off (release) | 2/2 or 3/2 valve to pressurized air | Breaks vacuum quickly, ejects the part |
| Vacuum **on-demand** (self-closing) | Check valve built into the cup or fitting | Isolates a cup with no part, preserving vacuum for others |

**Fail-safe behavior.** If power fails, a normally-closed ejector valve stops the ejector, and vacuum collapses so the part drops. For hazardous loads, add a **vacuum reservoir with a check valve** so vacuum decays slowly after a supply loss, or use a pump with a non-return valve. Some systems use a bistable valve or latching ejector, but behavior depends on the design and compressed-air loss would still stop the ejector. Decide the safe state by risk assessment.

**Multi-cup handling.** For gripping several parts or several zones, use **individual cup check valves, shut-off valves, or zone valves** so a missed pick does not destroy vacuum for the rest.

**Basic circuit (ejector-based gripper)**

```mermaid
flowchart LR
    AIR[Compressed air] --> FR[Filter regulator]
    FR --> V1[Supply valve Y1]
    V1 --> EJ[Ejector with silencer]
    EJ --> F[Vacuum filter]
    F --> VS[Vacuum switch B1]
    F --> CUP[Suction cup]
    FR --> V2[Blow-off valve Y2]
    V2 --> F
    PLC[PLC outputs Y1 and Y2] --> V1
    PLC --> V2
    VS --> PLC
```

**Illustration of a suction cup holding a part**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img">
<title>Vacuum Gripper Principle (svg_diagram)</title>
<rect width="640" height="300" fill="white" />
<text x="320" y="24" text-anchor="middle" font-family="Arial" font-size="14" font-weight="bold">Vacuum Gripper Principle (svg_diagram)</text>
<rect x="200" y="215" width="240" height="26" fill="#d9d9d9" stroke="#333" stroke-width="2" />
<text x="320" y="233" text-anchor="middle" font-family="Arial" font-size="12">Workpiece</text>
<path d="M 270 215 L 285 175 L 355 175 L 370 215 Z" fill="#cfe3ff" stroke="#333" stroke-width="2" />
<text x="320" y="200" text-anchor="middle" font-family="Arial" font-size="11">Cup volume at low pressure</text>
<rect x="300" y="120" width="40" height="55" fill="#eee" stroke="#333" stroke-width="2" />
<text x="320" y="152" text-anchor="middle" font-family="Arial" font-size="11">Fitting</text>
<line x1="320" y1="120" x2="320" y2="80" stroke="#333" stroke-width="3" />
<line x1="320" y1="80" x2="470" y2="80" stroke="#333" stroke-width="3" />
<rect x="470" y="60" width="110" height="40" fill="#fff6e0" stroke="#333" stroke-width="2" />
<text x="525" y="85" text-anchor="middle" font-family="Arial" font-size="12">Ejector or pump</text>
<line x1="250" y1="100" x2="250" y2="160" stroke="#c00" stroke-width="2" />
<polygon points="250,170 244,158 256,158" fill="#c00" />
<line x1="390" y1="100" x2="390" y2="160" stroke="#c00" stroke-width="2" />
<polygon points="390,170 384,158 396,158" fill="#c00" />
<text x="320" y="262" text-anchor="middle" font-family="Arial" font-size="11">Atmospheric pressure (arrows) presses the part against the cup.</text>
<text x="320" y="280" text-anchor="middle" font-family="Arial" font-size="11">Holding force = pressure difference × effective cup area.</text>
</svg>

### Release and Blow-Off

Releasing a part requires restoring pressure inside the cup. Passive release by simply stopping the ejector can be slow, because the residual vacuum in the tubing must decay. A **blow-off pulse** speeds release.

- Blow-off pulse duration is typically tens to a few hundred milliseconds, tuned by test.
- Too long a pulse blows the part away or disturbs light parts, and too short leaves the part stuck.
- Adjustable throttles on the blow-off line set the intensity.
- Many integrated ejectors have a built-in blow-off valve with an adjustable throttle.

Release time contributes directly to cycle time, so minimize tubing volume (short, small-diameter hoses between the generator and cup).

**Evacuation time.** The time to reach the needed vacuum depends on the volume to evacuate and the suction flow:

$$t \approx \frac{V}{Q_{avg}} \cdot \ln\frac{P_0}{P_1}$$

where $V$ is the system volume (cups, fittings, tubing), $Q_{avg}$ is the effective suction flow, $P_0$ is the initial absolute pressure, and $P_1$ is the target absolute pressure. This is an idealized estimate for a sealed volume at a constant effective suction rate, and it ignores that ejector flow falls as vacuum deepens, so measured times are longer. [Inference] Manufacturers typically publish measured evacuation times for a reference volume, which is more reliable for final design.

### PLC Integration

**Address table for a pick-and-place vacuum gripper**

| Address | Tag | Description |
| --- | --- | --- |
| %IX0.0 | PB_Start | Start pushbutton |
| %IX0.1 | PB_Reset | Fault reset |
| %IX0.2 | S_PartAtPick | Part present at pick position |
| %IX0.3 | B_Vac_OK | Vacuum switch (part held) |
| %IX0.4 | PS_AirOK | Supply pressure switch |
| %IX0.5 | B_Z_Up | Z cylinder up |
| %IX0.6 | B_Z_Down | Z cylinder down |
| %QX0.0 | Y_Vac_On | Ejector supply valve |
| %QX0.1 | Y_Blow | Blow-off valve |
| %QX0.2 | Y_Z_Down | Z cylinder valve |
| %IW0 | AI_Vacuum | Analog vacuum value (optional) |

**Ladder logic: vacuum on/blow-off with mutual exclusion**

```text
Rung 1: Vacuum on, blocked while blowing
|--[ CMD_VAC ]--[/ Y_Blow ]--[ PS_AirOK ]--[/ FAULT ]--( Y_Vac_On )--|

Rung 2: Blow-off pulse on release command, blocked while vacuum is commanded
|--[ CMD_RELEASE ]--[/ Y_Vac_On ]--( TP  T_Blow  PT:=T#150MS )--|
|--[ T_Blow.Q ]--( Y_Blow )--|
```

**Structured Text function block for a vacuum gripper** (IEC 61131-3; vendor syntax details can vary):

```text
FUNCTION_BLOCK FB_VacuumGripper
VAR_INPUT
    bGrip        : BOOL;          // command: TRUE = pick, FALSE = release
    bVacOK       : BOOL;          // vacuum switch: part held threshold reached
    bAirOK       : BOOL;          // supply pressure permissive
    bReset       : BOOL;
    tPickTimeout : TIME := T#1S;  // maximum time to reach vacuum
    tBlowTime    : TIME := T#150MS;
    tDropFilter  : TIME := T#50MS; // debounce for vacuum loss while holding
END_VAR
VAR_OUTPUT
    bVacValve    : BOOL;
    bBlowValve   : BOOL;
    bHeld        : BOOL;          // part confirmed held
    bBusy        : BOOL;
    bFault       : BOOL;
    iFaultCode   : INT;           // 1 = vacuum not reached, 2 = vacuum lost during hold, 3 = no air
    tPickTime    : TIME;          // last time to reach vacuum
END_VAR
VAR
    tonPick      : TON;
    tonLoss      : TON;
    tpBlow       : TP;
    ftGrip       : F_TRIG;
END_VAR

IF bReset THEN
    bFault := FALSE;
    iFaultCode := 0;
END_IF;

IF NOT bAirOK THEN
    bFault := TRUE;
    iFaultCode := 3;
END_IF;

ftGrip(CLK := bGrip);                 // falling edge = start release
tpBlow(IN := ftGrip.Q, PT := tBlowTime);

// Pick supervision: vacuum must be reached within the timeout
tonPick(IN := bGrip AND (NOT bVacOK) AND (NOT bFault), PT := tPickTimeout);
IF tonPick.Q AND (NOT bFault) THEN
    bFault := TRUE;
    iFaultCode := 1;
END_IF;
IF bGrip AND (NOT bVacOK) THEN
    tPickTime := tonPick.ET;          // elapsed while still waiting, final value approximates pick time
END_IF;

// Hold supervision: vacuum loss after the part was held
tonLoss(IN := bGrip AND bHeld AND (NOT bVacOK), PT := tDropFilter);
IF tonLoss.Q AND (NOT bFault) THEN
    bFault := TRUE;
    iFaultCode := 2;
END_IF;

bVacValve  := bGrip AND (NOT bFault) AND (NOT tpBlow.Q);
bBlowValve := tpBlow.Q AND (NOT bGrip);
bHeld      := bGrip AND bVacOK AND (NOT bFault);
bBusy      := bGrip AND (NOT bVacOK) AND (NOT bFault);
END_FUNCTION_BLOCK
```

Fault reactions are application-specific. Here, a fault closes the vacuum valve, which drops the part, so a real machine should add a sequencer step that stops motion first and decides what happens to a held part.

**Structured Text pick-and-place sequencer using the vacuum gripper:**

```text
PROGRAM PickPlaceVacuum
VAR
    fbVac    : FB_VacuumGripper;
    iStep    : INT := 0;
    tonSettle: TON;
END_VAR

CASE iStep OF
    0:  // Idle
        fbVac.bGrip := FALSE;
        Y_Z_Down := FALSE;
        IF PB_Start AND PS_AirOK AND B_Z_Up THEN iStep := 10; END_IF;

    10: // Wait for part
        IF S_PartAtPick THEN iStep := 20; END_IF;

    20: // Lower Z
        Y_Z_Down := TRUE;
        IF B_Z_Down THEN iStep := 30; END_IF;

    30: // Vacuum on, wait for confirmation
        fbVac.bGrip := TRUE;
        IF fbVac.bHeld THEN iStep := 35; END_IF;

    35: // Short settle time so the seal stabilizes before lifting
        tonSettle(IN := TRUE, PT := T#100MS);
        IF tonSettle.Q THEN
            tonSettle(IN := FALSE);
            iStep := 40;
        END_IF;

    40: // Raise Z with the part
        Y_Z_Down := FALSE;
        IF B_Z_Up THEN iStep := 50; END_IF;

    50: // Transfer motion placeholder, then release
        // (X axis or rotary move would be here)
        fbVac.bGrip := FALSE;       // falling edge triggers the blow-off pulse
        iStep := 60;

    60: // Wait for the blow-off to finish
        IF NOT fbVac.bBlowValve THEN iStep := 0; END_IF;

    900: // Fault
        IF PB_Reset THEN iStep := 0; END_IF;
END_CASE;

IF fbVac.bFault OR (NOT PS_AirOK) THEN
    Y_Z_Down := FALSE;              // retract first, then handle the fault
    iStep := 900;
END_IF;

fbVac(bVacOK := B_Vac_OK, bAirOK := PS_AirOK, bReset := PB_Reset);
Y_Vac_On := fbVac.bVacValve;
Y_Blow   := fbVac.bBlowValve;
END_PROGRAM
```

A lifted part can detach mid-transfer when vacuum is lost, so a real design should stop motion on a vacuum fault and keep a held-part recovery path.

**Analog monitoring.** With an analog vacuum sensor, scale the raw value to engineering units and log it per cycle. Typical examples of useful diagnostics:

- **Time to reach vacuum**, which lengthens as cups wear or filters clog.
- **Peak vacuum level**, which drops with leakage or worn cups.
- **Leak rate during holding**, estimated from vacuum decay with the generator off. [Inference] A rising decay rate suggests a leak or a damaged cup.
- **Cycle counter**, to schedule cup and filter replacement.

Thresholds are application-specific and are best set from commissioning data.

**State machine diagram**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitPart: Start and permissives OK
    WaitPart --> LowerZ: Part present
    LowerZ --> VacuumOn: Z down confirmed
    VacuumOn --> Settle: Vacuum OK
    VacuumOn --> Fault: Vacuum timeout
    Settle --> RaiseZ: Settle time elapsed
    RaiseZ --> Transfer: Z up confirmed
    Transfer --> Release: At place position
    Release --> Idle: Blow-off finished
    Transfer --> Fault: Vacuum lost
    Fault --> Idle: Operator reset
```

### Vacuum Systems Beyond Gripping

| Application | Description |
| --- | --- |
| **Vacuum packaging** | Evacuates air from packages, typically using chamber or nozzle machines with vacuum pumps and level control. |
| **Vacuum clamping and fixtures** | Holds workpieces on machining tables with vacuum plates and zone valves. |
| **Vacuum lifting devices (tube lifters)** | Uses a blower or pump and a large cup to lift heavy loads, usually with operator control and safety requirements. |
| **Vacuum conveyors and belts** | Holds sheets or parts against a perforated belt over a vacuum box. |
| **Pick-and-place in electronics** | Uses small cups or nozzles with fine vacuum control and often analog sensing. |
| **Pneumatic conveying (vacuum)** | Moves powders or granules through pipes using suction. |
| **Vacuum forming and thermoforming** | Draws heated plastic sheet onto a mold with a vacuum reservoir and fast valves. |

### Safety Considerations

- **Loss of vacuum or power.** Define the safe state through risk assessment. Add a check valve and reservoir where a controlled decay is needed, and use mechanical supports or catches for hazardous loads.
- **Never rely on vacuum alone for overhead lifting of people-endangering loads** without redundancy. For vacuum lifting devices, follow the applicable standards (for example ISO 4414 for pneumatic systems and EN 13155 or the relevant lifting-equipment standards) and verify current editions.
- **Safety factor.** Use conservative safety factors, and consider vertical orientation, acceleration, surface condition, and cup wear.
- **Part-present confirmation.** Use a vacuum switch or sensor to confirm vacuum before moving, and stop motion on loss of vacuum.
- **Safety-rated functions.** A standard vacuum switch and valve do not meet safety-function requirements by themselves. Safety functions need components and architectures that satisfy ISO 13849-1 or IEC 62061 as determined by the application.
- **Noise.** Ejector exhaust can exceed comfortable levels, so use silencers and hearing assessment where appropriate.
- **Hazardous materials.** Suction can draw dust, liquids, or hazardous particles into the generator, so use filters, separators, and suitable pumps.
- **Compressed air waste.** Continuous ejector operation wastes energy, so use air-saving or on-demand control.

Behavior varies by component and installation, so verify against manufacturer documentation and the machine's risk assessment.

### Troubleshooting

| Symptom | Possible causes | Checks |
| --- | --- | --- |
| Vacuum never reaches the setpoint | Leak at cup or fitting, torn cup, blocked filter, insufficient supply pressure, undersized generator | Check supply pressure, clean or replace the filter, test with a blanked cup, inspect cup |
| Slow vacuum build-up | Large tubing volume, clogged silencer, filter dirty, low supply pressure | Shorten and downsize tubing, clean the silencer and filter |
| Part drops during transfer | Setpoint too low, acceleration too high, cup worn or wrong type, oily or dusty surface | Raise the vacuum level, reduce acceleration, change the cup, clean the surface |
| Part sticks after release | Blow-off too short or missing, residual vacuum, sticky part surface | Add or lengthen the blow-off pulse, check blow-off throttle |
| Part blown away at release | Blow-off too strong or long | Reduce the pulse time or the throttle setting |
| False "part held" signal | Threshold too low, hysteresis wrong, leak path through the part | Adjust thresholds, verify sensor port location |
| False "no part" signal on porous parts | Threshold too high for the leak rate | Use a higher-flow generator, a foam cup, or a lower threshold |
| Ejector loud or weak | Clogged silencer, low pressure, contaminated nozzle | Clean or replace the silencer, check supply |
| Cup marks on the part | Cup material or hardness unsuitable, too much vacuum | Change to a softer or non-marking cup, reduce the level |
| Vacuum drops for all cups when one misses | No individual cup valves or check valves | Add on-demand check valves or zone valves |

**Maintenance practices:**

- Use clean, dry, filtered compressed air for ejectors.
- Replace vacuum filters on a schedule, since a clogged filter reduces flow and slows the cycle.
- Inspect cups for wear, cracks, and permanent deformation, and replace them on a cycle-count basis.
- Clean or replace ejector silencers.
- Check hose connections for leaks and abrasion.
- Keep part and cup surfaces free of oil and dust.

### Selection Checklist

1. Define the part: mass, material, surface (smooth, porous, oily, wet), geometry, and temperature.
2. Determine the motion profile and orientation, and compute the required holding force with a safety factor.
3. Choose the cup type, material, and size, and the number of cups.
4. Choose the generator (ejector or pump) based on required vacuum level and flow, and surface porosity.
5. Size tubing and fittings to minimize volume and flow restriction.
6. Add filters, silencers, check valves, and a reservoir where applicable.
7. Select valves for vacuum on, blow-off, and isolation.
8. Choose vacuum sensing (switch, analog, IO-Link) with suitable setpoints and hysteresis.
9. Define PLC logic, supervision timers, fault codes, and diagnostics.
10. Define the safe state and any required safety functions.

### Best Practices

- Use the **shortest, smallest-volume tubing** possible between the generator and cup to shorten cycle time.
- Mount ejectors near the cups for fast response and reduced air consumption.
- Use **air-saving ejectors** or on-demand control to cut compressed air use.
- Prove every pick with a vacuum switch, and stop motion when vacuum is lost.
- Use a short **settle delay** after the vacuum signal before lifting, and tune it by test.
- Use **blow-off** with an adjustable throttle for repeatable release.
- Isolate cups or zones so a missed pick does not collapse the vacuum for others.
- Wrap the gripper in a reusable function block with timeouts and distinct fault codes.
- Log pick time, peak vacuum, and cycle counts to predict cup and filter wear.
- Validate the final design with tests on real parts under worst-case conditions (dirty surfaces, maximum speed).

**Conclusion**

Vacuum systems extend PLC-controlled handling to parts that mechanical grippers cannot hold well. A reliable design starts with a force calculation, then matches cup type, generator, tubing, and valves to the part's surface and the machine's cycle time. Vacuum sensing lets the PLC prove that a part is truly held, and structured logic with timeouts, loss detection, and blow-off control makes pick-and-place sequences robust. Leak management, energy-saving control, and clear safe-state decisions complete a system that is both dependable and efficient.

**Related Topics**

- Pneumatic cylinders and grippers
- Directional control valves
- Venturi ejector selection and air-saving strategies
- Suction cup materials and surface compatibility
- Central vacuum systems with reservoirs and zone valves
- IO-Link vacuum sensors and smart ejectors
- Analog signal scaling for vacuum sensors in PLCs
- Vacuum packaging and thermoforming process control
- Safety functions for vacuum lifting devices (ISO 13849-1)
- Predictive maintenance based on pick time and vacuum decay