## Pressure Regulation and Flow Control Circuits


### Overview and Scope

An **end-of-arm tool (EOAT)** is the end effector and its supporting hardware. It relies on fluid-power circuits that control two quantities: **pressure**, which sets actuator force and holding capacity, and **flow**, which sets actuator speed and response time. Pressure regulation holds a downstream pressure at a setpoint despite supply variation and load changes. Flow control meters the volumetric rate into or out of an actuator, which sets motion speed.

The two functions interact. A regulator with insufficient flow capacity will sag in pressure during fast strokes. A flow control valve set for smooth speed will also change cycle time and the pressure seen by the load. Circuits for grippers, clamps, vacuum cups, and compact hydraulic tooling combine regulators, relief valves, flow controls, check valves, and sensors into a coordinated arrangement.

**Key Points**

- Pressure sets force: $F = p\,A$. Flow sets speed: $v = Q/A$.
- Regulators control **downstream** pressure. Relief valves limit **upstream** pressure. They are not interchangeable.
- Meter-out control generally gives more stable speed on double-acting cylinders under varying load. Meter-in suits some specific cases such as single-acting cylinders and vertical or overrunning loads when paired with counterbalance. Behavior depends on load type, cylinder design, and valve.
- Reduced gripping pressure scales gripping force roughly linearly for a pneumatic gripper. Verify against the gripper's force-versus-pressure chart.
- Regulator output droops as flow increases (**droop**, also called pressure drop characteristic or flow curve). Size the regulator from its flow curve at the required flow, not from port size.
- Pressure and flow set-points drift with temperature, supply variation, and wear. Provide lockable adjusters and verification checks.
- Safety-critical holding functions (grip retention on supply loss) should use check valves, lock valves, or mechanical retention, per the application's risk assessment.

### Fundamental Relationships

#### Force, Speed, and Pressure

For a cylinder with bore area $A$, rod area $A_r$, and effective pressure difference $\Delta p$ across the piston:

$$F_{extend} = p_1 A - p_2 (A - A_r) - F_{friction}$$



$$F_{retract} = p_1 (A - A_r) - p_2 A - F_{friction}$$

where $p_1$ is the pressure on the driving side and $p_2$ is the back-pressure on the exhaust side (zero gauge when exhausting freely). Extension and retraction forces differ because the rod occupies part of the rod-side area.

Steady piston speed is:

$$v = \frac{Q}{A_{eff}}$$

with $Q$ the line-pressure volumetric flow into the driving chamber and $A_{eff}$ the driving area.

**Example**

A 25 mm bore, 10 mm rod cylinder at 5 bar gauge supplied pressure, exhausting freely, with friction neglected.

- $A = \frac{\pi}{4}(25)^2 = 490.9\ \text{mm}^2$
- $A_r = \frac{\pi}{4}(10)^2 = 78.5\ \text{mm}^2$
- Rod-side area: $490.9 - 78.5 = 412.4\ \text{mm}^2$
- $F_{extend} = 0.5\ \text{N/mm}^2 \times 490.9\ \text{mm}^2 = 245\ \text{N}$
- $F_{retract} = 0.5 \times 412.4 = 206\ \text{N}$

**Output**

Theoretical extension force is about 245 N and retraction force about 206 N. Real force is lower due to seal friction, back-pressure, and supply droop, and manufacturer force charts apply.

#### Compressibility and Free-Air Flow

Air is compressible. Pneumatic catalogs quote **free-air flow** (ANR conditions, referenced to about 20 °C and 100 kPa), which differs from line-pressure flow:

$$Q_{free} = Q_{line}\,\frac{p_g + p_{atm}}{p_{atm}}$$

At 6 bar gauge the compression ratio is about 6.92. Hydraulic oil is nearly incompressible, so line flow equals delivered flow, but trapped volumes still produce stiffness and surge effects.

#### Flow Through an Orifice

For a sharp-edged orifice with area $A_o$ and discharge coefficient $C_d$ (commonly about 0.6–0.8 for sharp-edged orifices, data dependent):

**Liquid:**

$$Q = C_d\,A_o\sqrt{\frac{2\,\Delta p}{\rho}}$$

**Gas, subsonic (pressure ratio above the critical value):** flow depends on both upstream and downstream pressure.

**Gas, choked (sonic):** flow depends only on upstream pressure and temperature. For air the critical pressure ratio is approximately:

$$\frac{p_2}{p_1} \approx 0.528$$

When the downstream-to-upstream absolute pressure ratio falls below this value, an ideal orifice is choked and further reduction in downstream pressure does not increase flow. Real pneumatic components have a measured critical pressure ratio $b$ in ISO 6358 data, often different from 0.528.

This explains why pneumatic cylinder speed barely changes as exhaust pressure drops once the exhaust restriction is choked, and why flow controls on the exhaust side behave almost like fixed mass-flow restrictions.

### Pressure Regulation

#### Pressure Regulator Types

| Type | Principle | Characteristics |
| --- | --- | --- |
| Direct-acting (self-relieving) | Spring-loaded diaphragm opens a poppet to feed. Excess downstream pressure vents through a relief port. | Simple, compact, moderate flow capacity, noticeable droop and supply-pressure effect. |
| Direct-acting, non-relieving | Same, but with no vent path. | Used when downstream gas must not vent, such as with some process gases. Downstream pressure must be released by the load or a separate valve. |
| Pilot-operated | A small pilot regulator sets pressure on a diaphragm that controls a larger main valve. | High flow, low droop, good accuracy. Larger and more costly. |
| Electro-pneumatic (proportional) | A solenoid or piezo proportional valve with a pressure sensor and closed-loop control. | Programmable setpoint, setpoint can change mid-cycle, supports force profiling. Requires electrical signal and tuning. |
| Precision / instrument | Low-flow, high-resolution regulator. | Good for sensitive grippers and light-force handling. Low flow capacity. |

#### Regulator Operation and Droop

The diaphragm balances a spring force against downstream pressure acting on diaphragm area. As flow increases, the valve opening must widen, which compresses the balance slightly and lowers the output pressure. The result is a **flow curve** showing output pressure versus flow at a fixed supply and setpoint.

Two further effects:

- **Supply-pressure effect**: for a direct-acting regulator, a change in inlet pressure changes the output slightly. The manufacturer quantifies this as a pressure change per unit supply change.
- **Hysteresis**: the output depends on whether the setpoint was approached from above or below. Always approach the setpoint by **increasing** pressure from below, so the reading is consistent.

#### Selecting a Regulator

1. Determine the required output pressure range, including the lowest and highest force you need.
2. Determine the peak flow at that pressure, in free-air flow (see the pneumatic sizing procedure under flow control below).
3. Read the manufacturer's flow curve at the supply pressure and setpoint, and confirm the drop at peak flow is acceptable (a common heuristic is less than 5–10% of setpoint, task dependent).
4. Check port size, mounting style, and material compatibility.
5. Choose a gauge range so the setpoint falls in the middle third of the scale.
6. Specify lockable adjustment or tamper-resistant knobs where setpoint integrity matters.
7. Consider a pilot-operated or electro-pneumatic regulator if the application needs low droop or variable setpoint.

**Example**

A gripper needs a clamping pressure of 4 bar gauge, and the cycle needs 180 L/min free-air peak flow from a 6 bar gauge supply.

- A direct-acting miniature regulator may droop significantly at 180 L/min. [Inference: many compact regulators have rated flows in this region, but droop varies greatly by model.]
- A mid-size or pilot-operated regulator with a flow curve showing less than 0.3 bar drop at 180 L/min and 4 bar setpoint meets the 7.5% criterion.
- Place a small reservoir (a few hundred cm³) downstream to supply the peak burst, since average flow is lower than peak flow.

**Output**

The regulator choice depends on the vendor flow curve, not on port size. Confirm by measuring pressure at the actuator port during motion.

#### Regulator Placement

| Position | Use |
| --- | --- |
| Central, at the base of the robot (filter-regulator-lubricator, or FRL, with a shutoff) | Sets general supply pressure and filters air. |
| At the tool-changer or dress pack end | Isolates the tool from base-pressure fluctuation. |
| Local, on the EOAT | Sets individual actuator pressures for each gripper or function. Reduces drop caused by long lines. |
| Between valve and actuator | Gives different pressures on extend and retract, typically through a regulator with bypass check valve. |

A regulator downstream of a long, narrow line will see delayed pressure recovery, so mount it close to the load for fast response.

#### Reduced-Pressure Gripping

Gripper force scales approximately with air pressure, up to the cylinder's rating. For a gripper that produces rated force $F_{rated}$ at rated pressure $p_{rated}$:

$$F \approx F_{rated}\,\frac{p}{p_{rated}}$$

**Example**

A gripper rated at 120 N at 6 bar gauge is set to 3 bar gauge for a fragile part.

$$F \approx 120 \times \frac{3}{6} = 60\ \text{N}$$

This is a first-order estimate. Manufacturer force charts account for friction and linkage geometry and should be used for design.

**Pressure setting guidance:**

- Use the lowest pressure that holds the workpiece against inertial loads, and include a safety factor on grip force.
- For friction grippers carrying a workpiece of weight $W$, with coefficient of friction $\mu$ and $n$ contact surfaces, required normal clamp force is:

$$F_{clamp} \ge \frac{S\,W\,(1 + a/g)}{\mu\,n}$$

where $a$ is the peak acceleration of the robot and $S$ is a safety factor (often 2 or more). Orientation of the grip direction relative to acceleration changes the formula, and the form above applies to a vertical lift with friction-only retention.

#### Dual-Pressure and Pressure-Switching Circuits

| Circuit | Method | Use |
| --- | --- | --- |
| Two regulators with a 3/2 or 5/3 selector valve | Switch between low and high setpoint | Light touch on pick, higher force on press or carry |
| Regulator with bypass check valve | Different pressure on extend and retract of a cylinder | Soft approach, firm return |
| Proportional regulator | Software-defined setpoint | Force ramping, force control, recipe changes |
| Pressure-booster | Boosts supply pressure | Occasional high-force function from lower supply [Inference: usage depends on specific booster design] |

#### Pressure Relief and Protection

A **relief valve** opens above its cracking pressure and vents to limit system pressure, protecting components, and is placed upstream of the actuator.

- For hydraulics, a relief valve is mandatory against pump deadhead.
- For pneumatics, a safety relief or pressure-limiting valve protects downstream components rated lower than supply.
- A relief valve's setting should sit above working pressure and below the lowest rated component. A common design practice is to set it about 10% above maximum working pressure, but follow the standard and component limits.

Differences from a regulator:

| Property | Pressure Regulator | Relief Valve |
| --- | --- | --- |
| Controls | Downstream pressure | Upstream pressure |
| Normal state | Open to feed | Closed |
| Action | Throttles supply | Vents excess |
| Duty | Continuous | Protective, intermittent |

#### Accumulators and Reservoirs

A small pneumatic **reservoir** or **hydraulic accumulator** near the actuator supplies peak flow, reduces regulator droop, and smooths pressure pulsation.

For a gas reservoir supplying flow with a limited allowable pressure drop, using an isothermal approximation:

$$V_{res} \approx \frac{Q_{free,peak\ burst}\,t_{burst}}{(p_{atm}) \cdot \ln\!\left(\frac{p_{1,abs}}{p_{2,abs}}\right)}\ \text{(simplified form)}$$

The more useful practical form is the volume required to deliver a free-air volume $V_{free}$ while the reservoir pressure falls from $p_1$ to $p_2$ (absolute):

$$V_{res} = \frac{V_{free}\,p_{atm}}{p_1 - p_2}$$

**Example**

A cylinder cycle consumes 0.55 L of free air in 0.3 s. The reservoir is allowed to fall from 7.0 to 6.5 bar absolute, with $p_{atm}$ about 1.0 bar.

$$V_{res} = \frac{0.55 \times 1.0}{7.0 - 6.5} = 1.1\ \text{L}$$

**Output**

A reservoir of roughly 1.1 L is needed (neglecting the compressor's concurrent supply). For hydraulics, accumulator sizing uses the gas precharge relation and manufacturer sizing software.

### Flow Control

#### Orifice and Needle-Valve Behavior

The most common pneumatic speed controller is a **needle valve in parallel with a check valve**, called a **one-way flow control valve** (also throttle-check valve or speed controller). The check valve allows free flow in one direction while the needle restricts the other.

- **Free-flow direction**: air passes through the check valve with little restriction.
- **Controlled direction**: air passes through the adjustable needle orifice.

Equivalent adjustable orifice area is a function of needle position, and flow for a given pressure drop depends on that opening.

#### Meter-In versus Meter-Out

| Method | Restricts | Pros | Cons |
| --- | --- | --- | --- |
| **Meter-in** | Supply flow into the driving chamber | Simple. Suitable for single-acting cylinders (the restricted line is the only air path). Pressure on the exhaust side stays near atmospheric. | Load changes cause speed changes. Overrunning loads can push the piston faster than the metered inflow (the cylinder runs away with a pulling load). Stick-slip at low speeds. |
| **Meter-out** | Exhaust flow from the opposite chamber | Back-pressure on the exhausting side stiffens the piston, resisting load changes and overrun. Smoother low-speed motion for double-acting cylinders. | Back-pressure raises force required on the driving side. Pressure intensification on the rod side is possible if the exhaust is restricted heavily [Inference: depends on cylinder geometry]. |

**Rules of thumb:**

- Double-acting cylinder, horizontal motion: meter-out in both directions.
- Single-acting spring-return cylinder: meter-in for the extend stroke (and meter-out on the spring-return stroke only if the return needs to be slowed).
- Vertical loads that can drive the cylinder (pulling load): meter-out, usually combined with a counterbalance or pilot-operated check, because meter-in alone cannot hold the load.
- Pneumatic cylinders are compliant. Speed regulation is approximate and shifts with load, so use hydraulic or electromechanical systems where positioning accuracy is needed.

#### Flow Control Valve Placement

- Place speed controllers **at the cylinder port** (a "banjo" or screw-in fitting) so the line volume between the valve and the cylinder does not add compliance.
- For hydraulics, use cartridge or inline valves at the actuator for similar reasons.
- Use quick-exhaust valves on the cylinder port to dump exhaust directly to atmosphere for fast retraction without a long exhaust path.

#### Pressure-Compensated Flow Control (Hydraulic)

A fixed or manually adjusted orifice delivers flow that depends on the pressure drop across it. A **pressure-compensated flow control valve** holds a nearly constant pressure drop across the metering orifice using a compensator spool, so flow stays constant despite load variation.

For the orifice equation:

$$Q = C_d\,A_o\sqrt{\frac{2\,\Delta p}{\rho}}$$

If $\Delta p$ is held constant by the compensator, then $Q$ is set by $A_o$ alone. Types:

| Type | Behavior |
| --- | --- |
| Non-compensated needle valve | Flow varies with load. Cheap and simple. |
| Pressure-compensated, restrictor type (2-way) | Compensator in series with orifice. Excess flow is blocked, so pump pressure rises and the relief valve vents surplus. |
| Pressure-compensated, bypass type (3-way) | Excess flow is diverted to tank at lower pressure. More efficient, less heat. |
| Temperature-compensated | Also corrects for viscosity change with oil temperature. |
| Proportional / servo flow valve | Electrically commanded flow, closed-loop capable. |

Pressure compensation requires a minimum differential pressure (commonly about 5–10 bar, manufacturer dependent) to operate. Below that, flow is not regulated.

**Example**

A compact hydraulic clamp cylinder with 20 mm bore must extend at 50 mm/s.

- Area: $A = \frac{\pi}{4}(20)^2 = 314\ \text{mm}^2$
- Flow: $Q = A\,v = 314 \times 50 = 15{,}700\ \text{mm}^3/\text{s} = 0.94\ \text{L/min}$

**Output**

A flow control valve with an adjustable range that includes about 1 L/min and good low-flow resolution is needed. Verify the minimum controllable flow of the chosen valve, since many valves control poorly near the bottom of their range.

#### Flow Control in Vacuum Circuits

Vacuum cups can be slow to grip and slow to release.

- **Grip response** is governed by ejector or pump speed and by dead volume. See the evacuation time relation under vacuum sizing.
- **Release** can be accelerated by a **blow-off** pulse (a brief positive pressure through the cup), regulated and flow-limited to avoid blowing parts away.
- A **flow limiter on the blow-off line** and a regulator on the blow-off supply give controlled release.
- A **vacuum-sensing switch** with adjustable setpoint confirms grip before motion.
- A **flow-limiting (anti-leak) valve** at each cup in a multi-cup array closes automatically when a cup lacks a workpiece, preserving vacuum on the remaining cups.

### Combined Pressure and Flow Circuits

#### Schematic: Gripper with Regulated Pressure and Speed Control

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" role="img" aria-labelledby="svgT2">
<title id="svgT2">Regulated Gripper Circuit with Meter-Out Speed Control (svg_diagram)</title>
<rect x="0" y="0" width="820" height="340" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Regulated Gripper Circuit with Meter-Out Speed Control (svg_diagram)</text>
<rect x="20" y="70" width="100" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="70" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Supply</text>
<text x="70" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">6 bar(g)</text>
<rect x="150" y="70" width="110" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="205" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Filter +</text>
<text x="205" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Shutoff</text>
<rect x="290" y="70" width="110" height="56" rx="6" fill="#fdecea" stroke="#b03a2e" stroke-width="2" />
<text x="345" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Regulator</text>
<text x="345" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">set 4 bar</text>
<rect x="430" y="70" width="110" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="485" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">5/2 valve</text>
<text x="485" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">(solenoid)</text>
<rect x="570" y="70" width="110" height="56" rx="6" fill="#fff7e0" stroke="#9a6b00" stroke-width="2" />
<text x="625" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Meter-out</text>
<text x="625" y="111" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">flow controls</text>
<rect x="570" y="180" width="110" height="56" rx="6" fill="#e8f0fe" stroke="#1a4d8f" stroke-width="2" />
<text x="625" y="204" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">Gripper</text>
<text x="625" y="221" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111111">double-acting</text>
<line x1="120" y1="98" x2="148" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a2)" />
<line x1="260" y1="98" x2="288" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a2)" />
<line x1="400" y1="98" x2="428" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a2)" />
<line x1="540" y1="98" x2="568" y2="98" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a2)" />
<line x1="625" y1="126" x2="625" y2="178" stroke="#1a4d8f" stroke-width="2" marker-end="url(#a2)" />
<text x="345" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Sets force</text>
<text x="625" y="256" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Place controls at the cylinder ports</text>
<text x="205" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Clean, dry air</text>
<text x="485" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Directs flow</text>
<text x="625" y="150" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#333333">Sets speed</text>
<text x="410" y="300" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Pressure setpoint governs force. Flow controls govern closing and opening speed.</text>
</svg>

#### Circuit Patterns

| Circuit | Purpose | Notes |
| --- | --- | --- |
| Regulator plus meter-out controls | Adjustable grip force and smooth speed | Standard gripper circuit. |
| Pilot-operated check valve | Hold load or grip on supply loss | Pilot opens the check when the opposite port is pressurized. Vent design matters for release behavior. |
| Dual-check (lock) valve pair | Lock the cylinder in position | Positive hold, but leakage over time lets position drift. |
| Quick-exhaust valve | Fast cylinder return | Vents exhaust at the cylinder port. Noisy without a silencer. |
| Soft-start / slow-start valve | Gradual pressure build on pressurization | Prevents sudden motion when supply is restored. |
| Pressure sequence valve | Second function starts once pressure reaches a threshold | Used to sequence clamp-then-operate in hydraulics. |
| Counterbalance valve (hydraulic) | Control overrunning or suspended loads | Prevents runaway on vertical axes. |
| Pressure-reducing valve (hydraulic) | Lower pressure branch off a higher-pressure circuit | Provides a clamp circuit at lower pressure than the main. |

#### Hydraulic Pressure-Reducing Valve

A hydraulic **pressure-reducing valve** keeps a branch at a lower pressure than the main line, so a clamp or auxiliary actuator does not see full pump pressure. It is normally open and closes progressively as downstream pressure approaches the setting. Because the valve needs a drain path, a case drain line is usually required. Without it, the downstream pressure can creep above the setpoint when the load pressure rises from external forces, depending on valve design.

### Electro-Pneumatic and Proportional Control

#### Proportional Pressure Regulator

A proportional pressure regulator uses an integrated pressure sensor, a control electronics board, and a pair of fast valves (one feeding, one exhausting) to hold a commanded pressure.

- Input: analog (0–10 V, 4–20 mA) or fieldbus setpoint.
- Output: regulated pressure, plus an optional analog feedback signal.
- Applications: variable gripping force, force-limited pressing, soft-landing contact, adaptive clamping.

A simple proportional control law for the commanded valve duty or position:

$$u(t) = K_p\,e(t) + K_i\int e(t)\,dt + K_d\,\frac{de}{dt}, \qquad e(t) = p_{set} - p_{meas}$$

Most commercial regulators ship with tuned internal loops. Tuning is relevant when pressure control is wrapped into an outer force or position loop.

**Practical considerations:**

- Settling time depends on downstream volume. A larger downstream volume gives slower response and more stability.
- Fast switching valves cause audible noise and wear. Manufacturer duty ratings apply.
- Supply must exceed the maximum commanded pressure by a margin (a commonly stated minimum is about 1 bar, vendor dependent).
- Output stability at very low setpoints varies with the model.

#### Proportional Flow Valve and Positioning

Proportional flow valves meter flow in response to an electrical command. In pneumatic positioning systems, a pair of proportional valves with a position transducer allows intermediate stops, but pneumatic compliance and friction limit achievable accuracy compared with servo-electric or servo-hydraulic axes. [Inference: achievable accuracy depends strongly on load, stroke, and valve quality.]

#### Pressure and Vacuum Sensing

| Sensor | Use |
| --- | --- |
| Pressure switch (adjustable set point) | Confirms grip, confirms vacuum threshold, sequence permissive |
| Analog pressure transducer | Monitors grip pressure or vacuum level continuously |
| Flow sensor | Detects leak (high flow when idle) or part-present state (low flow) |
| Position sensor on cylinder | Confirms stroke end or gripper jaw position |

A pressure switch used for part detection must have hysteresis or debounce so that pressure ripple does not cause nuisance toggling.

### Sizing and Verification Procedure

1. Define each actuator's force requirement and cycle time.
2. Compute required pressure from $p = F/A$ with a safety factor, and confirm it is within the actuator rating.
3. Compute volumetric flow from stroke volume and time, and convert to free-air flow for pneumatics.
4. Apply a peak factor (commonly 1.5 to 2.0).
5. Select a regulator whose flow curve shows acceptable droop at that flow and setpoint.
6. Select flow control valves whose range spans the needed speed with adequate resolution, and decide on meter-in or meter-out from load type.
7. Add protection: relief valve (hydraulics), check or lock valves for supply-loss behavior, quick-exhaust where needed.
8. Add sensing: pressure switch or transducer for confirmation.
9. Commission by measuring pressure at the actuator during motion, adjusting speed controllers from fully closed outward, and locking settings.
10. Record the settings and verify them after maintenance.

**Commissioning Procedure for Speed Controllers**

1. Close both flow controls fully, then open about one to two turns.
2. Cycle the actuator at low pressure first and observe motion.
3. Open each controller gradually until the desired speed is reached.
4. Raise supply pressure to the setpoint and re-check speed.
5. Verify the end-of-stroke impact is acceptable. Add cushioning or an external shock absorber if the actuator arrives hard.
6. Lock adjusters and mark them.

### Design Workflow

```mermaid
flowchart TD
    A["Define force and speed targets per actuator"] --> B["Compute required pressure p = F / A with safety factor"]
    B --> C["Compute peak free-air flow per actuator"]
    C --> D["Select regulator by flow curve at setpoint"]
    D --> E{"Droop within budget?"}
    E -- No --> F["Larger or pilot-operated regulator, or add local reservoir"]
    F --> D
    E -- Yes --> G["Choose meter-in or meter-out from load type"]
    G --> H["Add protection: relief, check, lock, quick-exhaust"]
    H --> I["Add sensing: pressure switch or transducer"]
    I --> J["Commission: measure pressure at port under motion"]
    J --> K["Lock adjusters and record settings"]
```

### Safety Considerations

- Fluid circuits store energy. Depressurize and verify zero pressure before service. Relevant general safety standards are ISO 4414 (pneumatics) and ISO 4413 (hydraulics). Verify current revisions.
- A regulator set too high or defeated can overpressure a gripper or cup beyond its rating. Use tamper-resistant adjusters and a relief device where overpressure is a hazard.
- Loss of air supply can release a workpiece. Add check valves, lock valves, or mechanically self-retaining grippers where a dropped part is a hazard, and evaluate against the risk assessment.
- Restoring pressure after an e-stop can cause sudden actuator motion. Use soft-start valves and controlled re-pressurization.
- Restricted exhaust and sealed volumes can trap pressure. Provide a means to vent downstream of lock or check valves before disconnecting.
- Hydraulic pinhole leaks can inject fluid through skin, a medical emergency. Never check leaks by hand.
- Relief valves should vent to a safe location. Hydraulic relief discharge must return to tank.
- Hot oil from sustained relief or throttling is a burn hazard. Throttling dissipates power as heat, with $P_{heat} = \Delta p\,Q$.

### Common Failure Modes

| Symptom | Likely Cause | Check or Remedy |
| --- | --- | --- |
| Output pressure sags during cycle | Regulator undersized, long or narrow line, no local reservoir | Check flow curve, shorten line, add reservoir, move regulator closer. |
| Output pressure creeps up with no flow | Seat leakage in a non-relieving regulator, or backflow from the load | Replace the regulator or add a relief path. |
| Setpoint drifts | Vibration loosens an unlocked adjuster, contaminated seat | Lock adjuster, improve filtration. |
| Regulator chatters or hisses | Oversized regulator at low flow, resonance with downstream volume | Use a regulator sized to the flow range, add volume, or add damping. |
| Cylinder runs erratically at low speed | Stick-slip, meter-in on a double-acting cylinder, worn seals | Use meter-out, reduce friction, check lubrication compatibility. |
| Cylinder runs away on a vertical load | Meter-in on pulling load, no counterbalance | Use meter-out with a counterbalance or pilot check. |
| Gripper loses part on supply loss | No check or lock valve | Add a check valve or self-retaining gripper. |
| Cylinder slams at stroke end | Flow open too far, no cushioning | Throttle exhaust, use cushion or external damper. |
| Flow control has no effect | Flow limited upstream of the valve, or valve fitted in the free-flow direction | Check valve orientation. Check restrictions elsewhere. |
| Pressure switch toggles at the threshold | No hysteresis, ripple near setpoint | Adjust hysteresis or add filtering or delay. |
| Proportional regulator oscillates | Aggressive tuning, small downstream volume | Reduce gains, add volume, or follow vendor tuning guidance. |
| Hydraulic flow control varies with load | Non-compensated valve, or compensator below minimum differential | Use a compensated valve and check the minimum pressure drop. |

Behavior varies with component design, temperature, media, and installation, so treat the table as a diagnostic starting point.

### Applicable Standards

Verify current revisions and applicability.

| Standard | Subject |
| --- | --- |
| ISO 6358 | Flow-rate characteristics of pneumatic components (C and b) |
| ISO 8778 | Standard reference atmosphere for pneumatic testing |
| ISO 8573-1 | Compressed air purity classes |
| ISO 4414 / ISO 4413 | Safety requirements for pneumatic / hydraulic systems |
| ISO 1219-1, -2 | Graphical symbols and circuit diagrams for fluid power |
| ISO 10218-1, -2 | Industrial robot safety |
| ISO 13849-1 | Safety-related parts of control systems |
| ISO 6403 | Hydraulic valve test procedures for flow and pressure characteristics |

### Related Topics

- Tubing, fittings, and flow sizing (conductor sizing and pressure drop)
- Vacuum generation and ejector sizing
- Valve selection and manifold layout for EOATs
- Gripper force calculation and safety factors
- Proportional and servo-pneumatic force control
- Hydraulic accumulators and surge control
- Compressed air treatment (filtration, drying)
- Shock absorbers and end-of-stroke cushioning
- Fail-safe design and safe-state behavior in tooling circuits
- Commissioning, calibration, and preventive maintenance of fluid circuits

**Conclusion**

Pressure regulation sets actuator force, flow control sets actuator speed, and the two must be designed together because regulator droop, line restriction, and valve placement couple them. Size regulators from their flow curves at peak demand, choose meter-in or meter-out from the load type, and place valves and reservoirs close to the actuator. Add protection and fail-safe elements for supply loss, then validate by measuring pressure and speed at the actuator under real motion.