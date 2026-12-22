## Blow-Off and Part Release Techniques


Gripping a part with vacuum is only half of a pick-and-place cycle. The part must also leave the cups cleanly, at the right moment, in the right position. **Part release** is the process of returning the cup interior to atmospheric pressure (or above) so that the suction force falls below the part's weight and adhesion forces. **Blow-off** is the active form of release: a short pulse of compressed air is injected into the cup circuit to break the seal and eject the part. This reference covers the physics of release, passive and active release methods, blow-off circuit design, timing and sizing, ejector-integrated release, mechanical assist, special cases (small, light, sticky, or porous parts), controls, diagnostics, and failure modes for robotic end-effectors.

---

### Why Release Is a Design Problem

Vacuum does not vanish when the generator stops. Cups, tubing, filters, and tanks hold residual vacuum, and the elastic cup lip tends to cling to smooth surfaces. Poor release shows up as:

| Symptom | Consequence |
| --- | --- |
| Part stays on the cup after the valve closes | Missed place, part dragged back by the robot, jams |
| Part drops late | Placement position error, bounce, stack disturbance |
| Part is thrown or shifts on release | Placement error, damage to light or fragile parts |
| Slow release | Cycle time loss, since the robot must wait for pressure to equalize |
| Wasted compressed air | Energy cost from over-long or over-pressure blow-off pulses |

Release time is often a significant fraction of the cycle for small, light parts, so release design directly affects throughput.

**Key Points**

- Release has two goals: remove the suction force quickly, and avoid disturbing the part.
- The release path is a pneumatic circuit in its own right and is sized with the same conductance and volume reasoning as the pick path.
- Fast release and gentle release can conflict. The design chooses a balance based on part mass, fragility, and cycle time.

---

### Terminology and Units

| Term | Meaning |
| --- | --- |
| Vent release (passive release) | Connecting the cups to atmosphere through a valve so the pressure equalizes without added air |
| Blow-off (active release, ejection pulse) | Injecting compressed air into the cup circuit to produce positive pressure and break the seal |
| Residual vacuum | Vacuum remaining in cups and lines after the generator stops |
| Release time $t_{rel}$ | Time from the release command until the suction force no longer holds the part |
| Blow-off pressure | Supply pressure at the blow-off valve, usually regulated lower than the main supply |
| Blow-off pulse | Timed opening of the blow-off valve |
| Dead volume | Gas volume on the cup side of the release valves that must be vented or pressurized |
| Free air (ANR, NL) | Volume at standard reference conditions, used for air consumption figures |

Pressures in gas-law and flow equations use **absolute** values:

$$p_{abs} = p_{atm} + p_{gauge}$$

with $p_{atm} \approx 101.3$ kPa. Vacuum values are negative gauge pressures.

---

### Physics of Release

#### Suction Force and When It Lets Go

Holding force from a cup is approximately the pressure differential times effective area:

$$F_h = \Delta p \cdot A_{eff}, \qquad \Delta p = p_{atm} - p_{cup}$$

For a part of mass $m$ held by $n$ cups against gravity alone, release is achieved when the total suction force falls below the part's weight (plus any adhesion):

$$n \cdot \Delta p \cdot A_{eff} < m\,g + F_{adh}$$

The threshold differential for release is therefore:

$$\Delta p_{rel} = \frac{m\,g + F_{adh}}{n\,A_{eff}}$$

**Example**

A 0.5 kg part is held by 4 cups of 30 mm diameter ($A \approx 7.07\times10^{-4}$ m²), neglecting adhesion:

$$\Delta p_{rel} = \frac{0.5 \cdot 9.81}{4 \cdot 7.07\times10^{-4}} \approx 1.73\ \text{kPa}$$

The part begins to separate when the cup vacuum has decayed to about −1.7 kPa gauge. Because only the final ~2 % of the vacuum range remains at that point, the last portion of a passive vent is slow, and this is where blow-off adds the most value. Adhesion from wet, oily, or tacky surfaces increases $F_{adh}$ and raises the required release effort.

#### Passive Vent Decay

When the cup circuit of volume $V_c$ is vented through a path of conductance $C_v$ to atmosphere, the cup pressure approaches atmosphere with a time constant:

$$\tau_v = \frac{V_c}{C_v}$$

A first-order model gives:

$$p_c(t) = p_{atm} - (p_{atm} - p_{c0})\,e^{-t/\tau_v}$$

so the vacuum depth decays as:

$$\Delta p(t) = \Delta p_0\,e^{-t/\tau_v}$$

Time to fall to the release threshold:

$$t_{rel,vent} = \tau_v \ln\frac{\Delta p_0}{\Delta p_{rel}}$$

This is a simplified model. At large pressure ratios, the early part of the venting flow is choked (approximately constant mass flow), so the model overestimates early-phase decay time. Measured pressure-versus-time data should take precedence.

**Example**

A cup circuit with $V_c = 0.05$ L is vented through $C_v = 2$ L/s, so $\tau_v = 0.025$ s. Initial vacuum is 80 kPa and the release threshold is 1.73 kPa:

$$t_{rel,vent} = 0.025 \cdot \ln\frac{80}{1.73} \approx 0.025 \cdot 3.83 \approx 0.096\ \text{s}$$

A lower conductance, such as a long narrow vent line with $C_v = 0.2$ L/s, gives $\tau_v = 0.25$ s and $t_{rel,vent} \approx 0.96$ s. Conductance and dead volume together set the release time.

#### Blow-Off Dynamics

During blow-off, compressed air at supply absolute pressure $p_s$ flows into the cup circuit through a restriction. The cup pressure first rises through atmosphere and then toward a positive pressure. The cup pressure approaches a steady value set by the balance between inflow and leakage through the seal. A first-order approximation:

$$p_c(t) = p_{ss} - (p_{ss} - p_{c0})\,e^{-t/\tau_b}$$

with $p_{ss}$ the steady-state cup pressure and $\tau_b = V_c / C_b$ for an effective inflow conductance $C_b$.

[Inference] The blow-off pulse needs to last only as long as it takes the cup pressure to pass through the release threshold and push the part clear. Longer pulses mainly waste air and risk blowing a light part off position.

#### Release Force Build-Up

With positive cup pressure $p_{g}$ (gauge) acting on the cup's inner area, the force on the part is directed away from the cup:

$$F_{push} = p_g \cdot A_{eff}$$

Even a low positive pressure produces a push force. For a 30 mm cup, 20 kPa gauge gives $F_{push} \approx 20{,}000 \cdot 7.07\times10^{-4} \approx 14$ N per cup. For a 0.1 kg part this is large relative to its weight (about 1 N) and would eject it forcefully. Regulating the blow-off pressure to what the part needs is therefore important for light parts.

---

### Release Methods

#### Method Comparison

| Method | Mechanism | Speed | Air use | Placement accuracy | Typical use |
| --- | --- | --- | --- | --- | --- |
| Passive vent (vacuum off, vent to atmosphere) | Cup circuit connects to ambient through an open valve or ejector | Slow to moderate; slowest at the end | None | Good for heavy parts that fall by gravity | Heavy, rigid parts; non-critical timing |
| Timed blow-off pulse | Short air pulse at regulated pressure into the cup circuit | Fast | Moderate; scales with pulse time and pressure | Good with tuned pulse | Medium and small parts; most pick-and-place |
| Ejector-integrated blow-off | Built-in valve and flow control on the ejector injects air into the vacuum line | Fast; compact | Moderate | Good | Compact grippers with intelligent ejectors |
| Proportional or regulated blow-off | Pressure regulator or proportional valve sets pulse pressure | Fast and gentle | Low to moderate | Very good | Light, fragile, or small parts |
| Dual-stage release (vent, then short pulse) | Vent to near-atmosphere, then a brief low-pressure pulse | Fast and gentle | Low | Very good | Light or delicate parts |
| Mechanical stripper or pusher | Fixed fingers, plungers, or springs push the part off the cup | Instant | None | Excellent | Sticky, thin, or high-adhesion parts |
| Spring-loaded or compliant cup release | Cup stroke rebound helps peel the part | Fast | None | Good | Flat parts, cups with elastic bellows |
| Peeling or lip-lift release | Cup lip is lifted at one edge to admit air | Fast | None | Good | Large, flat, smooth sheets (glass, sheet metal) |
| Controlled placement (zero-velocity release) | Robot lowers the part until it touches the target and releases | Moderate | Low | Excellent | Precise placement, stacking |

#### Selecting a Method

```mermaid
flowchart TD
    A["Define part mass, size, surface, and fragility"] --> B{"Heavy and rigid, timing relaxed?"}
    B -- Yes --> C["Passive vent may suffice"]
    B -- No --> D{"Light, small, or fragile?"}
    D -- Yes --> E["Regulated blow-off or dual-stage release"]
    D -- No --> F["Timed blow-off at moderate pressure"]
    E --> G{"Part sticky, wet, or very thin?"}
    F --> G
    C --> G
    G -- Yes --> H["Add mechanical stripper or lip-lift"]
    G -- No --> I["Tune pulse time and pressure on hardware"]
    H --> I
    I --> J{"Release time within cycle budget?"}
    J -- No --> K["Reduce dead volume, enlarge vent or blow-off path"]
    K --> I
    J -- Yes --> L["Verify with release sensing and set diagnostics"]
```

**Key Points**

- Passive venting is free but slow, especially for the last fraction of the vacuum range.
- Blow-off trades compressed air for time and is the most common method in production cells.
- Mechanical assist removes the dependence on air and handles adhesion.

---

### Blow-Off Circuit Design

#### Circuit Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Vacuum Circuit with Blow-Off Branch (svg_diagram)</title>

<rect width="960" height="360" fill="`#ffffff`" />

<text x="480" y="24" text-anchor="middle" font-weight="bold" font-size="16" fill="`#111111`">Vacuum Circuit with Blow-Off Branch (svg_diagram)</text>

<rect x="20" y="130" width="110" height="64" rx="6" fill="`#e8f0fe`" stroke="`#222222`" stroke-width="2" />

<text x="75" y="158" text-anchor="middle" fill="`#111111`">Suction</text>

<text x="75" y="176" text-anchor="middle" fill="`#111111`">Cups</text>

<rect x="170" y="130" width="100" height="64" rx="6" fill="`#eeeeee`" stroke="`#222222`" stroke-width="2" />

<text x="220" y="158" text-anchor="middle" fill="`#111111`">Tee</text>

<text x="220" y="176" text-anchor="middle" fill="`#111111`">(short)</text>

<rect x="320" y="70" width="120" height="64" rx="6" fill="`#e6f7e6`" stroke="`#222222`" stroke-width="2" />

<text x="380" y="98" text-anchor="middle" fill="`#111111`">Vacuum</text>

<text x="380" y="116" text-anchor="middle" fill="`#111111`">Valve</text>

<rect x="320" y="190" width="120" height="64" rx="6" fill="`#fdecea`" stroke="`#222222`" stroke-width="2" />

<text x="380" y="218" text-anchor="middle" fill="`#111111`">Blow-Off</text>

<text x="380" y="236" text-anchor="middle" fill="`#111111`">Valve</text>

<rect x="490" y="70" width="100" height="64" rx="6" fill="`#f3e8fd`" stroke="`#222222`" stroke-width="2" />

<text x="540" y="98" text-anchor="middle" fill="`#111111`">Check</text>

<text x="540" y="116" text-anchor="middle" fill="`#111111`">Valve</text>

<rect x="640" y="70" width="120" height="64" rx="6" fill="`#fff9c4`" stroke="`#222222`" stroke-width="2" />

<text x="700" y="98" text-anchor="middle" fill="`#111111`">Generator</text>

<text x="700" y="116" text-anchor="middle" fill="`#111111`">(ejector/pump)</text>

<rect x="490" y="190" width="100" height="64" rx="6" fill="`#fff4e0`" stroke="`#222222`" stroke-width="2" />

<text x="540" y="212" text-anchor="middle" fill="`#111111`">Flow</text>

<text x="540" y="230" text-anchor="middle" fill="`#111111`">Control</text>

<text x="540" y="246" text-anchor="middle" fill="`#111111`">+ Regulator</text>

<rect x="640" y="190" width="120" height="64" rx="6" fill="`#ffffff`" stroke="`#222222`" stroke-width="2" />

<text x="700" y="218" text-anchor="middle" fill="`#111111`">Compressed</text>

<text x="700" y="236" text-anchor="middle" fill="`#111111`">Air Supply</text>

<line x1="130" y1="162" x2="168" y2="162" stroke="`#222222`" stroke-width="2" />

<line x1="270" y1="150" x2="318" y2="110" stroke="`#222222`" stroke-width="2" />

<line x1="270" y1="175" x2="318" y2="215" stroke="`#222222`" stroke-width="2" />

<line x1="440" y1="102" x2="488" y2="102" stroke="`#222222`" stroke-width="2" marker-end="url(#b1)" />

<line x1="590" y1="102" x2="638" y2="102" stroke="`#222222`" stroke-width="2" marker-end="url(#b1)" />

<line x1="760" y1="222" x2="762" y2="222" stroke="`#222222`" stroke-width="2" />

<line x1="638" y1="222" x2="592" y2="222" stroke="`#222222`" stroke-width="2" marker-end="url(#b1)" />

<line x1="488" y1="222" x2="442" y2="222" stroke="`#222222`" stroke-width="2" marker-end="url(#b1)" />

<text x="480" y="300" text-anchor="middle" fill="`#111111`">Pick: gas flows from cups through the vacuum valve and check valve to the generator.</text>

<text x="480" y="322" text-anchor="middle" fill="`#111111`">Release: the vacuum valve closes and regulated air flows through the blow-off valve to the cups.</text>

<text x="480" y="344" text-anchor="middle" fill="`#111111`">Keep the tee close to the cups so the dead volume between tee and cups stays small.</text>

</svg>

#### Design Principles

- **Place the blow-off tee close to the cups.** Dead volume between the tee and the cup is both evacuated at every pick and pressurized at every release. Long cup-side tubing slows both.
- **Isolate the generator side.** A vacuum valve or check valve must prevent blow-off air from flowing into the generator or the vacuum tank. A pressurized tank holds the wrong state for the next pick.
- **Keep the tank out of the release path.** Placing a tank on the cup side of the vacuum valve adds volume that must be vented and slows release.
- **Regulate blow-off pressure separately.** A dedicated regulator or proportional valve lets blow-off pressure be set independently from the ejector supply.
- **Control the flow.** A flow control (needle valve or fixed orifice) tunes how quickly the pulse builds and reduces the risk of blowing light parts off position.
- **Check filter placement.** A filter on the cup side sees reverse flow during blow-off. This can dislodge accumulated particles, so some filters are designed for bidirectional flow, and others require a bypass check valve. [Inference: verify with the filter manufacturer]
- **Rate the sensors.** A vacuum sensor on the cup side is exposed to positive pressure during blow-off. Select a sensor rated for it, or isolate it during the pulse.

#### Valve Arrangements

| Arrangement | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Separate vacuum and blow-off valves (2 × 2/2) | One valve for vacuum, one for blow-off | Independent timing; can overlap or separate | More valves, ports, wiring |
| Single 3/2 valve (vacuum / blow-off / closed variants) | One valve switches the cup port between vacuum and pressure | Compact; cannot connect both at once | Less flexible; needs a vent state in some layouts |
| 5/3 or double-solenoid valve | Three positions: vacuum, closed, blow-off | Flexible and compact | Larger valve; requires more control logic |
| Ejector with integrated blow-off valve | Valve block inside the ejector | Compact; fewer fittings; optimized | Fixed architecture; replaceable as a unit |
| Per-zone blow-off | Separate blow-off valve for each zone | Selective release; reduces air use | More hardware |

#### Valve Selection and Flow

The valve's flow rating (Cv, Kv, or ANR L/min at a stated pressure drop) determines how fast the blow-off pulse builds. An undersized blow-off valve produces a slow pulse, and an oversized valve with a short pulse can blow light parts away. Response time of the valve (typically milliseconds for small solenoid valves) is small relative to the pneumatic filling time but sets the lower bound on pulse duration. [Inference: valve response data should be taken from the data sheet.]

---

### Sizing and Timing Blow-Off

#### Air Consumption per Pulse

Free-air volume used per pulse:

$$V_{pulse} = Q_{blow}\,t_{blow}$$

where $Q_{blow}$ is the average free-air flow (NL/s) during the pulse and $t_{blow}$ is the pulse duration.

Air consumption per hour:

$$V_{hour} = V_{pulse} \cdot N_{cycles/h}$$

**Example**

A blow-off valve passes an average of 3 NL/s during a 0.1 s pulse, at 600 cycles per hour:

$$V_{pulse} = 3 \cdot 0.1 = 0.3\ \text{NL}, \qquad V_{hour} = 0.3 \cdot 600 = 180\ \text{NL/h}$$

Doubling the pulse time to 0.2 s doubles consumption to 360 NL/h. Across many cups and stations, trimming pulse time offers a cheap energy saving.

#### Choked Flow Through the Blow-Off Restriction

For a restriction supplied from absolute pressure $p_0$ and discharging to a lower pressure, the flow is choked when the pressure ratio satisfies:

$$\frac{p_{down}}{p_{0}} \le \left(\frac{2}{\gamma+1}\right)^{\frac{\gamma}{\gamma-1}} \approx 0.528\ \text{for air}$$

In the choked regime, mass flow is proportional to upstream pressure and independent of downstream pressure:

$$\dot{m} = C_d\,A_o\,p_{0}\sqrt{\frac{\gamma}{R\,T_0}\left(\frac{2}{\gamma+1}\right)^{\frac{\gamma+1}{\gamma-1}}}$$

with $C_d$ the discharge coefficient, $A_o$ the orifice area, $R$ the specific gas constant, and $T_0$ the upstream temperature. For a blow-off into a cup that starts at vacuum, the early phase of the pulse is choked and the flow is approximately proportional to the regulated supply pressure. Halving the regulator setting roughly halves the early mass flow. The equation describes an ideal orifice, and catalog flow data should take precedence for real valves.

#### Pulse Duration Estimate

The pulse needs to bring the cup circuit from its vacuum state to a pressure that produces release. A first-order estimate of the minimum time to fill the dead volume $V_c$ to a gauge pressure $p_g$ from an initial vacuum $p_{c0}$ with an average volumetric inflow of free air $Q_{in}$:

$$t_{min} \approx \frac{V_c\,\left(p_{atm} + p_g - p_{c0}\right)}{p_{atm}\,Q_{in}}$$

This treats the inflow as constant free-air-equivalent flow and the process as isothermal. In practice the pulse is longer than the minimum, because the part must also accelerate away from the cups and the seal must open fully.

**Example**

Dead volume $V_c = 0.05$ L, initial $p_{c0} = 21.3$ kPa abs (−80 kPa gauge), target $p_g = 10$ kPa gauge, $p_{atm} = 101.3$ kPa, average inflow $Q_{in} = 1.5$ L/s:

$$t_{min} \approx \frac{0.05\cdot(101.3+10-21.3)}{101.3\cdot 1.5} = \frac{0.05 \cdot 90}{151.95} \approx 0.030\ \text{s}$$

A pulse of about 30 ms is the lower bound in this simplified model. Real systems commonly need tuning above this value. [Inference: starting values for tuning are typically in the tens of milliseconds for small cup volumes, and rise with volume and tubing length]

#### Pressure Selection

| Part type | Blow-off pressure guidance [Inference: starting points; tune on hardware] | Rationale |
| --- | --- | --- |
| Very light, small parts (grams) | Lowest pressure that releases reliably; consider dual-stage | Higher pressure ejects the part off position |
| Medium rigid parts | Moderate regulated pressure | Fast release without excessive air |
| Heavy parts | Passive vent often suffices; low-pressure assist only if timing demands | Weight drives release |
| Sticky, tacky, wet | Higher pressure or mechanical assist | Adhesion adds to the force to break |
| Thin, flexible films | Low pressure, small pulse | Film can balloon, flutter, or tear |

#### Tuning Workflow

1. Set the blow-off pressure low and the pulse short.
2. Run release cycles and observe whether the part separates cleanly.
3. Increase pulse duration until release is consistent.
4. Increase pressure only if release remains unreliable, since pressure affects ejection velocity.
5. Reduce the pulse as far as is robust, then add margin.
6. Test worst cases: highest part mass, worst surface condition (oil, moisture), lowest supply pressure, and a worn cup.
7. Record baseline pressure-versus-time traces for diagnostics.

---

### Part-Release Behavior and Placement Quality

#### Ejection Velocity

A positive cup pressure accelerates the part away from the cups. For a part of mass $m$ pushed by force $F_{push}$ over a short time $\Delta t$, the velocity gained is approximately:

$$v \approx \frac{(F_{push} - m g)\,\Delta t}{m}$$

This simplified relation ignores drag and the finite time over which the force acts. A heavy blow-off on a light part produces a high velocity and a position error at the place location. Reducing pressure, shortening the pulse, or switching to a dual-stage release reduces $v$.

**Example**

A 20 g part ($m g \approx 0.196$ N) pushed with an average net force of 2 N for 5 ms:

$$v \approx \frac{2 \cdot 0.005}{0.02} = 0.5\ \text{m/s}$$

A drop of 0.5 m/s over a free-flight distance such as 10 mm takes about 20 ms, and the part can shift or tumble in that time. Placing the cups close to the surface during release limits the flight distance.

#### Controlled Placement Strategies

| Strategy | Description | Benefit |
| --- | --- | --- |
| Contact-then-release | Lower the part until it touches the target, then release | Minimizes drop height and ejection error |
| Pre-release hover with low-pressure assist | Part held just above the surface; brief low-pressure pulse | Gentle for light parts |
| Compliance in the cup or tool | Bellows or spring stroke absorbs contact | Prevents bounce on contact |
| Vent-then-retract dwell | Wait for release confirmation before moving the robot | Avoids dragging the part back |
| Retraction delay | Hold the robot position for a short time after release | Ensures separation before motion |
| Lateral peel | Slide or tilt slightly before lifting | Breaks adhesion of sticky parts |

#### Electrostatic and Adhesion Effects

Thin plastic films, lightweight foils, and polymer parts can cling to cups through electrostatic attraction. Antistatic cup materials, ionizing air in the blow-off line, or mechanical strippers can mitigate this. [Inference: effectiveness depends on material and environment] Oily and wet surfaces add capillary adhesion, which grows with contact area and falls with lower viscosity. Textured cup surfaces and bellows cups that peel from the edge reduce adhesion.

---

### Release for Special Cases

| Case | Challenge | Techniques |
| --- | --- | --- |
| Very small, light parts (electronic components, pills) | Blow-off easily ejects the part; residual vacuum can cling | Dual-stage release; minimal dead volume; fine-regulated blow-off; short pulses; tiny cup volume |
| Thin films and foils | Fluttering, balloon effect, tearing | Low pressure; short pulse; mechanical stripper; vent-only where possible |
| Smooth, flat, large sheets (glass, sheet metal) | Large sealed area, slow vent, strong adhesion | Lip-lift release; multi-point vent; blow-off at several cups; controlled placement on a surface |
| Sticky or oily parts | Adhesion keeps part on cup | Higher pulse energy; mechanical strippers; textured or hydrophobic cup; wiping or cup cleaning |
| Porous parts (cardboard, foam) | Release is easy, but residual vacuum is low and part may flap | Vent only or very low pressure; avoid blow-off that blows dust into the circuit |
| Wet or contaminated environment | Blow-off can spray liquid or contaminants | Separators; positioning to avoid spray; filtered air supply; limit pulse |
| Cleanroom or food applications | Blow-off air can disturb particles or contaminate | Filtered, dry, oil-free air; exhaust management; hygienic design |
| Stacking with tight tolerance | Bounce and position drift | Contact-then-release; zero-velocity release; low pressure |
| Multi-cup grippers with partial coverage | Open cups waste blow-off air | Zone valves; flow limiters; per-zone release |
| High-speed pick-and-place | Release time budget is tens of milliseconds | Short dead volume; fast valves; elevated but regulated pressure; ejector-integrated blow-off |

---

### Ejector-Integrated Release Functions

Many ejectors integrate valves and sensors, and offer built-in release functions.

| Function | Behavior | Notes |
| --- | --- | --- |
| Blow-off pulse (internal) | An internal valve injects air into the vacuum port when commanded | Pulse duration set by controller or by a teach parameter |
| Self-timed blow-off | Fixed or adjustable pulse timer inside the ejector | Reduces PLC load; limited flexibility |
| Adjustable blow-off flow | A built-in throttle sets the pulse flow | Allows gentle release for light parts |
| Release confirmation | Integrated sensor verifies that vacuum has fallen below a threshold | Supports interlocks and fault detection |
| Automatic vacuum switch-off | Ejector valve closes after reaching the target vacuum | Not release by itself; supports energy saving |
| Dual-pressure blow-off | Separate supply lines for blow-off and vacuum | Independent pressure setting |

Ejector-integrated blow-off is convenient and reduces dead volume, but its air path shares fittings with the generator. Check the manufacturer's data on blow-off pressure limits, flow, and whether a sensor inside the ejector is rated for the blow-off pressure.

---

### Pump-Based Systems and Release

With vacuum pumps (vane, diaphragm, claw, or blower), blow-off is usually obtained from the factory compressed-air network or a small local compressor through a separate valve. Alternatively, the pump's inlet can be vented, using a vent valve open to atmosphere.

| Option | Description | Remarks |
| --- | --- | --- |
| Vent valve to atmosphere | Valve opens the vacuum line to ambient | No compressed air required; slower |
| Pump reversal | Pump runs in reverse [Inference: not typical for common gripper pumps] | Rarely used; most pumps cannot reverse safely |
| Separate air blow-off valve | Compressed air injects into the cup line | Common for fast release |
| Blower systems (high-flow, low-vacuum) | Release by stopping the blower; residual vacuum is small | Often passive release is enough |

In pump systems, the dead volume between the cups and the isolating valve determines release speed, as with ejectors. Large central vacuum lines connected directly to cups can be slow to vent, so valves are placed close to the cups.

---

### Mechanical Release Aids

| Aid | Mechanism | Advantages | Limitations |
| --- | --- | --- | --- |
| Fixed stripper fingers | A rigid fork or bar on the gripper body strips the part as the cup retracts | No air; reliable | Needs clearance and geometry |
| Spring-loaded plunger or ejector pin | Plunger pushes against the part when the cup retracts | Positive separation; adjustable force | Adds mass and mechanical complexity |
| Bellows or compliant cups | Elastic stroke peels the cup off | Gentle; tolerates height variation | Wear; limited stroke |
| Lip-lift (peel) valve or tab | A small air path or tab opens one edge of the cup seal | Quick release for large smooth parts | Specific cup types |
| Cup with integrated release valve | Valve in the cup fitting vents on cup compression release | Faster than a distant valve | Cost; wear |
| Part-retaining fixture | Part is placed in a nest that holds it as the cup lifts | Excellent placement accuracy | Fixture design per part |

Mechanical aids are often combined with a low-pressure blow-off.

---

### Control and Sequencing

#### Release Sequence

```mermaid
sequenceDiagram
    participant R as Robot
    participant C as Controller
    participant VV as Vacuum Valve
    participant BV as Blow-Off Valve
    participant S as Vacuum Sensor
    R->>C: At place position
    C->>VV: Close vacuum valve
    C->>BV: Open blow-off valve
    BV->>S: Cup pressure rises above threshold
    S-->>C: Release confirmed
    C->>BV: Close blow-off valve after pulse
    C->>R: Allow retract
    R->>R: Retract after dwell
```

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> Holding
    Holding --> Venting: release command
    Venting --> BlowOff: vacuum valve closed and vent delay elapsed
    BlowOff --> Confirming: pulse timer elapsed
    Confirming --> Released: cup pressure above release threshold
    Confirming --> Retry: release timeout expired
    Retry --> BlowOff: retry count not exceeded
    Retry --> Fault_Release: retry count exceeded
    Released --> Idle: retract complete
    Fault_Release --> Idle: operator reset
    Idle --> [*]
```

#### Sequencing Rules

1. **Close the vacuum valve before opening the blow-off valve.** Overlap sends compressed air into the generator, wastes air, and can contaminate a tank.
2. **Allow a small deadband** (a few milliseconds) between valve states if both are on the same manifold and overlap is a risk. Valve response data from the manufacturer set the minimum.
3. **Confirm release with a sensor** (cup pressure above a threshold, or a mechanical part-absence sensor) before the robot retracts.
4. **Use a retract delay** if no sensor is available. The delay must cover the worst-case release time plus margin.
5. **Close the blow-off valve at the end of the pulse** and return the circuit to a vented state before the next pick, so that the next pick does not begin with a residual positive pressure.
6. **Limit retries.** A blow-off retry with a repeat pulse is acceptable for sticky parts. Repeated failures should raise a fault.

#### Python Release Calculator

```python
import math

P_ATM_KPA = 101.3


def to_abs(p_gauge_kpa):
    return P_ATM_KPA + p_gauge_kpa


def release_threshold_kpa(mass_kg, n_cups, cup_d_m, adhesion_n=0.0, g=9.81):
    area = math.pi * (cup_d_m / 2.0) ** 2
    return (mass_kg * g + adhesion_n) / (n_cups * area) / 1000.0


def vent_release_time_s(v_cup_l, c_vent_l_s, dp0_kpa, dp_rel_kpa):
    tau = v_cup_l / c_vent_l_s
    return tau * math.log(dp0_kpa / dp_rel_kpa)


def min_blow_pulse_s(v_cup_l, p_start_abs, p_target_gauge, q_in_l_s):
    return v_cup_l * (P_ATM_KPA + p_target_gauge - p_start_abs) / (P_ATM_KPA * q_in_l_s)


def air_per_hour_nl(q_blow_nl_s, t_blow_s, cycles_per_hour):
    return q_blow_nl_s * t_blow_s * cycles_per_hour


def push_force_n(p_gauge_kpa, cup_d_m):
    area = math.pi * (cup_d_m / 2.0) ** 2
    return p_gauge_kpa * 1000.0 * area


def ejection_velocity_m_s(net_force_n, dt_s, mass_kg):
    return net_force_n * dt_s / mass_kg


if __name__ == "__main__":
    dp_rel = release_threshold_kpa(0.5, 4, 0.030)
    print(f"Release threshold: {dp_rel:.2f} kPa")

    t_fast = vent_release_time_s(0.05, 2.0, 80.0, dp_rel)
    t_slow = vent_release_time_s(0.05, 0.2, 80.0, dp_rel)
    print(f"Vent release (fast path): {t_fast:.3f} s")
    print(f"Vent release (slow path): {t_slow:.2f} s")

    t_pulse = min_blow_pulse_s(0.05, to_abs(-80.0), 10.0, 1.5)
    print(f"Minimum blow pulse: {t_pulse * 1000:.0f} ms")

    print(f"Air use at 0.1 s: {air_per_hour_nl(3.0, 0.1, 600):.0f} NL/h")
    print(f"Air use at 0.2 s: {air_per_hour_nl(3.0, 0.2, 600):.0f} NL/h")

    print(f"Push force at 20 kPa: {push_force_n(20.0, 0.030):.1f} N")
    print(f"Ejection velocity: {ejection_velocity_m_s(2.0, 0.005, 0.020):.2f} m/s")
```

**Output**

```text
Release threshold: 1.73 kPa
Vent release (fast path): 0.096 s
Vent release (slow path): 0.96 s
Minimum blow pulse: 30 ms
Air use at 0.1 s: 180 NL/h
Air use at 0.2 s: 360 NL/h
Push force at 20 kPa: 14.1 N
Ejection velocity: 0.50 m/s
```

#### IEC 61131-3 Structured Text: Release Sequence with Confirmation and Retry

```text
VAR_INPUT
    release_cmd   : BOOL;
    cup_kpa       : REAL;   (* gauge, negative = vacuum *)
END_VAR
VAR_OUTPUT
    vac_valve     : BOOL;   (* TRUE = vacuum applied *)
    blow_valve    : BOOL;
    released      : BOOL;
    fault_release : BOOL;
END_VAR
VAR CONSTANT
    P_RELEASED_KPA : REAL := 2.0;    (* cup pressure above this = released *)
    MAX_RETRIES    : INT  := 2;
END_VAR
VAR
    state          : INT := 0;       (* 0 idle, 1 vent delay, 2 blow, 3 confirm, 4 done, 5 fault *)
    retries        : INT := 0;
    tVent          : TON;
    tBlow          : TON;
    tConfirm       : TON;
    rtrig          : R_TRIG;
END_VAR

rtrig(CLK := release_cmd);

CASE state OF
    0: (* Idle or holding *)
        released := FALSE;
        fault_release := FALSE;
        retries := 0;
        IF rtrig.Q THEN
            vac_valve := FALSE;
            state := 1;
        END_IF;

    1: (* Short deadband so valves never overlap *)
        tVent(IN := TRUE, PT := T#10MS);
        IF tVent.Q THEN
            tVent(IN := FALSE);
            state := 2;
        END_IF;

    2: (* Blow-off pulse *)
        blow_valve := TRUE;
        tBlow(IN := TRUE, PT := T#60MS);
        IF tBlow.Q THEN
            blow_valve := FALSE;
            tBlow(IN := FALSE);
            state := 3;
        END_IF;

    3: (* Confirm release *)
        tConfirm(IN := TRUE, PT := T#150MS);
        IF cup_kpa > P_RELEASED_KPA THEN
            tConfirm(IN := FALSE);
            released := TRUE;
            state := 4;
        ELSIF tConfirm.Q THEN
            tConfirm(IN := FALSE);
            retries := retries + 1;
            IF retries > MAX_RETRIES THEN
                fault_release := TRUE;
                state := 5;
            ELSE
                state := 2;
            END_IF;
        END_IF;

    4: (* Done: wait for command removal *)
        IF NOT release_cmd THEN
            state := 0;
        END_IF;

    5: (* Fault: wait for command removal as reset *)
        IF NOT release_cmd THEN
            state := 0;
        END_IF;
END_CASE;
```

The sequence closes the vacuum valve first, applies a timed pulse, confirms release by cup pressure, and retries a limited number of times before raising a fault. Timer values and thresholds are placeholders and must be calibrated against the real gripper. The cup pressure threshold assumes a sensor rated for positive pressure.

---

### Diagnostics and Condition Monitoring

| Metric | How obtained | Indicates |
| --- | --- | --- |
| Release time | Time from release command to cup pressure above threshold | Vent or blow-off restriction, valve wear, supply pressure drop |
| Peak blow-off pressure at the cup | Cup-side sensor during pulse | Regulator setting, blockage, leakage |
| Blow-off retries per pick | Counter | Rising adhesion, cup contamination, weak pulse |
| Residual vacuum after release | Cup pressure at the end of the cycle | Vent restrictions or valve faults |
| Blow-off air consumption | Flow sensor in the supply line | Pulse length drift, leaks, regulator drift |
| Placement error vs release settings | Vision or sensor feedback | Over-strong blow-off |
| Part-on-cup events | Presence sensor after release | Sticky parts, failed release |

Trend release time and retry count across shifts. A slow upward drift often traces to dirty cups, loaded filters on the reverse-flow path, or a restricted vent. Compare each cycle with a baseline using a statistical limit such as $|x-\mu| > k\sigma$ with $k$ commonly between 3 and 4 [Inference: choose $k$ from the observed variability and acceptable false-alarm rate].

---

### Safety and Standards Considerations

- **Blow-off air is a hazard.** Compressed air jets can eject particles at high velocity, and high-pressure air can injure skin and eyes. Keep pressures low, shield exits where particles can be thrown, and apply the guidance of local compressed-air safety rules.
- **Pneumatic systems.** General rules for pneumatic fluid power systems are in ISO 4414. Graphical symbols for fluid power components, including valves and regulators, are in ISO 1219-1.
- **Part ejection hazard.** A part that is ejected at the wrong time or direction, including release outside the intended place position, is a hazard. [Inference] Safety assessment should include unintended release (loss of control signal, valve failure) and the state of the blow-off valve on power loss. Valve default positions (spring-return to vented or closed) should be chosen so a power loss does not trigger an uncontrolled blow-off.
- **Safety-related control.** Where release timing or part-hold interlocks are safety functions, assess them under ISO 13849-1 or IEC 62061.
- **Collaborative applications.** Free-flying parts and air jets should be included in the risk assessment per ISO 10218 and ISO/TS 15066 where humans share the workspace.
- **Noise.** Blow-off pulses create impulsive noise. Silencers on the vent and blow-off exhausts reduce exposure.
- **Residual pressure.** Pressurized lines can remain after the supply is removed. Vent and isolate before maintenance.
- **Cleanroom, food, and pharmaceutical applications.** Use filtered, dry, oil-free air and verify compliance with applicable hygiene standards.

---

### Troubleshooting

| Symptom | Likely cause | Check or remedy |
| --- | --- | --- |
| Part stays on the cup after release | Pulse too short or too weak; adhesion; clogged blow-off path | Increase pulse time; check regulator and valve; add mechanical stripper; clean cups |
| Part is blown away or lands off position | Blow-off pressure too high; long free flight | Lower pressure; shorten pulse; use dual-stage release; lower the release height |
| Slow release even with blow-off | Large dead volume; restrictive blow-off or vent path; undersized valve | Move valves closer to cups; enlarge tubing and fittings; increase valve flow rating |
| Vacuum does not rebuild after release | Blow-off air entering tank or generator; stuck valve | Verify valve sequence; add or check the check valve; inspect for valve overlap |
| Compressed air consumption higher than expected | Pulse too long; leaks; pressure setpoint too high; blow-off active on open cups | Reduce pulse; leak test; lower pressure; use zone blow-off |
| Release works at first and degrades over weeks | Cup contamination; loaded filter; wear | Clean or replace cups; inspect filters; compare against baseline traces |
| Blow-off causes the sensor to fault | Sensor rated for vacuum only | Use a sensor rated for positive pressure or isolate it during the pulse |
| Dust or liquid sprayed from the cups | Reverse flow dislodges debris; wet parts | Use filtered air; add a bypass or bidirectional filter; reposition cups; reduce pulse |
| Thin film flutters or tears | Pressure too high; pulse too long | Lower pressure; use vent-only or a very short pulse; add mechanical strip |
| Release time varies from cycle to cycle | Supply pressure fluctuation; sticky surfaces; inconsistent part orientation | Add a local regulator and buffer volume; clean surfaces; check part consistency |
| Part dragged back during retract | Retraction started before separation | Add confirmation; add retract delay; use stripper |
| Valves hiss continuously | Valve leak or both valves energized | Check sequencing; inspect valve seats; replace the valve |
| Unintended blow-off at power loss | Valve default position or wiring | Select valves with a safe default state; review the circuit |

**Disclaimer.** The formulas and numeric examples assume idealized conditions: isothermal gas, first-order venting and filling, constant discharge coefficients, and simplified part-ejection dynamics. Actual behavior varies with temperature, supply pressure, valve construction, tubing geometry, flow regime (choked versus subsonic), part surface condition, and cup wear. Pressure guidance and timing values are starting points, not specifications. Validate release behavior with pressure-versus-time measurements and placement tests on the real hardware, and confirm safety-related functions against the applicable standards.

---

### Design Checklist

- [ ] Part mass, size, surface condition, adhesion, and fragility characterized
- [ ] Release method chosen (vent, blow-off, dual-stage, mechanical assist)
- [ ] Release threshold $\Delta p_{rel}$ estimated, including adhesion
- [ ] Dead volume between valves and cups minimized
- [ ] Blow-off tee located close to the cups
- [ ] Tank and generator isolated from blow-off air
- [ ] Vacuum valve closes before blow-off valve opens
- [ ] Dedicated regulator and flow control for blow-off pressure and pulse shape
- [ ] Valve flow ratings adequate for the target pulse time
- [ ] Filter and sensor suitable for reverse flow and positive pressure
- [ ] Pulse duration and pressure tuned on hardware with worst-case parts
- [ ] Release confirmed by sensor or by a validated delay before retract
- [ ] Retry logic with a limited count and a defined fault state
- [ ] Safe valve default state on power loss
- [ ] Air consumption estimated and pulse time trimmed
- [ ] Baseline release traces recorded for diagnostics
- [ ] Safety assessment includes unintended release and air-jet hazards

---

**Key Points**

- Release removes the suction force, and the final portion of the vacuum decay dominates the time, which is why blow-off helps.
- Dead volume, valve conductance, and pulse pressure set the release time. Valves and tees belong close to the cups.
- Blow-off pressure acts as a push force on the part, so light parts need low pressure, short pulses, or dual-stage release.
- Close the vacuum valve before opening the blow-off valve, and keep the tank and generator isolated from blow-off air.
- Mechanical strippers and controlled placement strategies handle adhesion and improve placement accuracy without extra air.
- Confirm release with a sensor or a validated delay before the robot retracts, and trend release time for predictive maintenance.

**Conclusion**

Reliable part release depends on a pneumatic circuit that is as carefully designed as the one used to pick. Minimizing dead volume, sizing valves for the required pulse, regulating blow-off pressure to the part, and sequencing valves so vacuum and pressure never overlap give fast and repeatable release. Light, fragile, and sticky parts call for dual-stage release, controlled placement, or mechanical assistance. Timing, pressure, and air consumption are tuned on hardware, confirmed by sensing, and tracked against baselines so that drift in release behavior becomes an early warning of cup wear, contamination, or valve faults. Where uncontrolled release or air jets create a hazard, the design must include appropriate safety assessment and safe default valve states.

**Related Topics**

- Vacuum holding force calculation and safety factors
- Vacuum ejectors with integrated blow-off and release confirmation
- Vacuum accumulators and tanks: keeping tanks out of the release path
- Vacuum filters, check valves, and flow limiters on bidirectional paths
- Vacuum sensors, switches, and monitoring for release confirmation
- Suction cup selection: bellows, textured, and low-adhesion cups
- Zone-controlled and multi-zone grippers with selective release
- Valve manifolds, tubing, and conductance optimization
- Handling thin films, foils, and flexible parts
- Gripping porous and rough surfaces
- Electrostatic effects and ionized air for light parts
- Compressed-air energy management for end-effectors