## Fail Safe Pneumatic Circuit Design


A fail-safe pneumatic circuit makes sure that a loss of compressed air, a loss of electrical power, an emergency stop or a single component failure drives the end effector into a predefined safe state instead of a hazardous one. For robot end effectors the main hazards are a dropped payload, a trapped or crushed person, a released tool at a tool changer, and uncontrolled cylinder motion when air is exhausted or restored. The design work is to decide what "safe" means for each failure event, then build that behavior into the mechanics, the valve defaults, the energy storage and the monitoring.

### Fundamental Concepts

#### Fail-Safe, Fail-Operational and Fail-Passive

| Term | Meaning | Typical end effector example |
| --- | --- | --- |
| Fail-safe | A failure or energy loss leads to a predefined safe state | Spring-closed gripper keeps holding the part when air is lost |
| Fail-operational | The function continues, possibly degraded, after a failure | Redundant vacuum zones: one cup fails, the load stays held |
| Fail-passive | The actuator becomes inert and releases its stored energy | Vented cylinder with free-floating piston |
| Fail-as-is (hold last state) | The component stays in its last position | Double-solenoid 5/2 valve that keeps its spool position on power loss |

"Safe" is application-specific. Holding a 20 kg part over a walkway is safe, but holding a finger in a closing gripper is not. The safe state therefore comes from a risk assessment, not from a general rule.

#### Failure Events to Design For

- **Compressed air loss**: compressor trip, ruptured hose, closed shut-off valve or an upstream regulator failure.
- **Electrical power or signal loss**: coil de-energized, cable fault, controller stop or fieldbus failure.
- **Emergency stop and protective stop**: robot stop categories can remove drive power while the pneumatics keep their pressure.
- **Component failure**: valve spool stuck, seal leakage, cup tear, regulator drift, sensor failure.
- **Restoration of energy**: re-pressurizing after air loss can cause sudden, uncontrolled motion.
- **Human error**: crossed tubes during maintenance, wrong pressure setpoint, bypassed interlock.

#### Safe-State Selection

| Application | Hazard on failure | Typical safe state | Typical design |
| --- | --- | --- | --- |
| Heavy payload transport | Dropped load | Hold | Spring-closed or self-locking gripper |
| Vacuum handling of panels or sheets | Dropped load | Hold vacuum | Non-return valve, vacuum reservoir, mechanical catch |
| Collaborative gripper near a person | Clamping of body parts | Limited force, release possible | Pressure-limited, low-force gripper, form-fit holding |
| Tool changer | Tool uncoupling | Locked | Mechanical self-locking, unlock permissive logic |
| Press, crimp or cut end effector | Crushing or cutting | Retracted, de-energized | Spring-return cylinder, safe exhaust |
| Process with an unobstructed fixture | Part jam | Release or neutral | Spring-open gripper |

**Key Points**

- The safe state must be defined per failure event, not once for the whole tool.
- Mechanical energy (springs, locks, wedges) survives air and power loss. Air-based holding does not, unless it is backed by check valves or reservoirs.
- A blanket "vent everything on emergency stop" strategy is often unsafe, because it drops the payload.
- Residual pressure and stored energy are hazards in themselves and need a controlled venting path.

### Standards and Safety Framework

| Standard | Relevance |
| --- | --- |
| ISO 12100 | Risk assessment and risk reduction principles for machinery |
| ISO 4414 | General rules for pneumatic fluid power systems: isolation, exhaust of stored energy, behavior on pressure loss and restart |
| ISO 13849-1 / -2 | Design and validation of safety-related control systems, including pneumatic parts. Part 2 lists basic and well-tried safety principles |
| ISO 10218-1 / -2 and ISO/TS 15066 | Industrial and collaborative robot safety. Check the current editions, because the collaborative requirements have been revised in recent editions |
| ISO 13850 | Emergency stop function |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 14119 | Interlocking devices |
| IEC 60204-1 | Stop categories 0, 1 and 2 for machine electrical equipment |
| ISO 8573-1 | Compressed air purity classes, relevant to valve reliability |

Risk reduction follows a hierarchy: inherently safe design (mechanical holding), then safeguarding (valves, monitoring, interlocks), then information for use (labels, manuals, procedures). A mechanical solution is preferred over a pneumatic one that depends on continued supply.

#### Performance Level and Categories

The **Performance Level (PL)** from ISO 13849-1 grades a safety function from a (lowest) to e (highest) by its average probability of a dangerous failure per hour (PFHd). The required level, PLr, comes from the risk graph: severity of injury (S1/S2), frequency of exposure (F1/F2) and possibility of avoidance (P1/P2).

| PL | PFHd (per hour) |
| --- | --- |
| a | ≥ 1e-5 to < 1e-4 |
| b | ≥ 3e-6 to < 1e-5 |
| c | ≥ 1e-6 to < 3e-6 |
| d | ≥ 1e-7 to < 1e-6 |
| e | ≥ 1e-8 to < 1e-7 |

| Category | Structure | Pneumatic implication |
| --- | --- | --- |
| B | Basic, no special measures | Component suitable for the application |
| 1 | Well-tried components and principles | Spring return, positive mechanical locks |
| 2 | Single channel with periodic test | Test of the safety function at intervals |
| 3 | Redundant channels, single fault does not cause loss of the function | Two valves in series or parallel with monitoring |
| 4 | As 3, with fault accumulation detected | Higher diagnostic coverage and cross-monitoring |

The achieved PL also depends on MTTFd, diagnostic coverage (DC) and common cause failure (CCF) measures.

### Fail-Safe Design Principles

```mermaid
flowchart TD
    A["Identify hazards: dropped part, trapped person, tool drop, uncontrolled motion"] --> B["Risk assessment: choose safe state per failure event"]
    B --> C{"Safe state on loss of air or power?"}
    C -->|"Hold part"| D["Spring-closed gripper, self-locking jaw, or vacuum reservoir with non-return valve"]
    C -->|"Release part"| E["Spring-open gripper, vented circuit, manual release"]
    C -->|"Hold position"| F["Lock valves or mechanical lock on actuator"]
    D --> G["Define valve default state: de-energized equals safe"]
    E --> G
    F --> G
    G --> H["Add monitoring: grip, lock, vacuum and pressure sensors"]
    H --> I{"Required PL achieved?"}
    I -->|"No"| J["Add redundancy: dual-channel valves, diagnostics, higher category"]
    J --> H
    I -->|"Yes"| K["Validate: loss-of-air, loss-of-power, E-stop, fault-injection tests"]
    K --> L["Document, label, define maintenance and proof-test intervals"]
```

#### 1. Energy-Independent Holding

Use springs, wedge or toggle linkages, over-center mechanisms or ball locks so the holding force exists without air. Springs should be well-tried, meaning designed within their rated stress and travel so that breakage can be excluded under the conditions in ISO 13849-2.

#### 2. Defined Valve Default States

Choose valves so that the de-energized state is the safe state. Monostable (single-solenoid, spring-return) valves return to a known position on power loss. Bistable valves keep their last position, which is useful for retaining a grip across a power cycle but is not a defined state unless the controller restores it deliberately.

#### 3. Energy Retention

A non-return valve placed close to the actuator, and where needed an accumulator or vacuum reservoir, retains pressure after the supply fails. This gives the robot time to reach a safe place or to put the part down.

#### 4. Redundancy and Monitoring

For higher PL, use two independent valves in series on the exhaust or pressure path, position feedback on the valve or actuator, and plausibility comparison between commanded and sensed states.

#### 5. Controlled Exhaust and Residual Energy

A lockable shut-off valve with exhaust isolates the end effector and vents residual pressure for maintenance. Vent paths that move a hazardous cylinder should have flow controls to limit the speed of uncontrolled motion.

#### 6. Controlled Restart

A soft-start valve raises pressure gradually when air returns. The restart should require a deliberate reset, so that a gripper or cylinder does not move suddenly when supply is restored.

#### 7. Pressure Limiting

Place a relief valve and a pressure switch or sensor after the regulator. A locking regulator knob prevents an unauthorized setpoint change. This matters when grip force limits apply, because a regulator that creeps upward can raise grip force above a limit.

#### 8. Positive Sensing

Sense grip state, jaw position, tool-lock state and vacuum level directly. Do not infer them from the valve command.

#### 9. Connection Integrity

Use different port sizes or keyed manifolds, color-coded tubing and clear labels, so that maintenance cannot swap grip and release lines. Restrain hoses against whipping and use excess-flow (hose rupture) valves where a burst would cause a hazard.

#### 10. Air Quality

Valve spools stick when contaminated. Filtration and drying per ISO 8573-1 classes recommended by the component manufacturer reduce this failure mode.

### Valve Configurations and Their Failure Behavior

| Valve | On power loss | On air loss | Typical fail-safe use |
| --- | --- | --- | --- |
| 3/2 NC monostable | Output exhausted | Output pressure falls | Single-acting cylinder retracts, ejector off, blow-off off |
| 3/2 NO monostable | Output pressurized | Output pressure falls | Fail-extend or fail-open on power loss |
| 5/2 monostable (spring return) | Returns to default position | Spool stays in default | Gripper with defined default state |
| 5/2 bistable (double solenoid) | Holds last position | Position retained, air lost | Retain grip across power cycles |
| 5/3 closed center | Both ports blocked | Trapped air bleeds off | Short holds only, a vertical load will sag |
| 5/3 exhaust center | Both chambers vented | Chambers vented | Free-floating, release, pressure relief |
| 5/3 pressure center | Both chambers pressurized | Pressure falls | Fail-extend where chamber areas differ |
| Pilot-operated check valve pair | Holds cylinder position | Holds position | Load locking with leak-tight poppets |

**Practical notes**

- Pressure-based holding with a 5/3 closed-center valve depends on leakage, so it is not a positive lock for a vertical or hazardous load.
- Pilot-operated check valves are normally combined with an exhaust-center valve. The pilot pressure opens the checks when the valve is shifted, and the checks close when it returns to center. Mount them directly on the cylinder ports.
- Double-solenoid valves with both coils energized at once have an undefined spool state, so the controller must prevent that command.

### Gripper Circuit Designs

#### Spring-Closed (Fail-Grip) Gripper

The spring closes the jaws, and air pressure opens them. When air or power is lost the jaws stay closed on the part.

```plaintext
Supply -> Lockable shut-off -> Filter/Regulator -> 5/2 monostable valve -> Open port of gripper
                                                    (spring return = no air to open port)
Closing force = spring force only
Opening force = pressure x piston area x efficiency, which must exceed spring force plus friction
```

**Advantages**: holding is independent of air and power. **Trade-offs**:

- The grip force is fixed by the spring, so it cannot be tuned down for fragile parts.
- A trapped part cannot be released without air, so provide a manual release procedure.
- The opening piston is larger than for a pressure-to-close gripper of the same force.
- A fixed spring force may conflict with force limits for collaborative operation.

#### Spring-Open (Fail-Release) Gripper

The air closes the jaws and the spring opens them. This suits gripping that must release when energy is lost, for example where a jaw could trap a person or a part jams in a fixture. It is not suitable when dropping the part is the more severe hazard.

#### Holding With Lock Valves

When a double-acting gripper must hold with air, use pilot-operated check valves close to the gripper. The air is trapped when the pilot pressure drops. Leakage through the cylinder seals and the check valve poppets still lets the grip force decay slowly, so specify a leakage tolerance and a hold-time test.

#### Self-Locking Grippers

Wedge-hook, toggle or over-center grippers hold the jaws by geometry. The cylinder only moves the mechanism and does not need to hold it. They provide high force relative to the air consumed and keep the part when air is lost. Check the manufacturer's data for the holding-force rating with air removed, and for the release procedure.

#### Grip Force Sizing

For a friction grip with $n_j$ jaws, a friction coefficient $\mu$, a payload mass $m$, a maximum robot acceleration $a$ and a safety factor $S$:

$$F_{jaw}=\frac{S\,m\,(g+a)}{n_j\,\mu}$$

For a spring-closed gripper this force must be available from the spring at its worst-case position, including tolerance and wear.

#### Collaborative Considerations

For a gripper working near people, grip forces and contact pressures are limited by the collaborative requirements (see ISO/TS 15066 and the current ISO 10218 editions). A fixed spring force that is safe for the payload may exceed these limits. Mitigations include a lower spring force combined with a form-fit holding geometry, jaw covers, finger-protecting geometry, and pressure-limited designs where dropping the part is acceptable.

### Vacuum End Effector Circuit Designs

An ejector produces vacuum only while it is supplied with air. On air loss the vacuum collapses within a fraction of a second unless the circuit retains it.

The diagram below shows a vacuum circuit that retains vacuum on air or power loss.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">

<title>Fail-Safe Vacuum End Effector Circuit (svg_diagram)</title>

<rect x="0" y="0" width="900" height="430" fill="`#ffffff`" />

<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold">Fail-Safe Vacuum End Effector Circuit (svg_diagram)</text>

<rect x="20" y="60" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="90" y="86" text-anchor="middle" font-weight="bold">Supply</text>

<text x="90" y="104" text-anchor="middle">6 bar gauge</text>

<rect x="190" y="60" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="260" y="86" text-anchor="middle" font-weight="bold">Lockable shut-off</text>

<text x="260" y="104" text-anchor="middle">with exhaust</text>

<rect x="360" y="60" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="430" y="86" text-anchor="middle" font-weight="bold">Filter-regulator</text>

<text x="430" y="104" text-anchor="middle">+ pressure switch</text>

<rect x="530" y="60" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="600" y="86" text-anchor="middle" font-weight="bold">3/2 NC valve</text>

<text x="600" y="104" text-anchor="middle">spring return</text>

<rect x="700" y="60" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="770" y="86" text-anchor="middle" font-weight="bold">Ejector</text>

<text x="770" y="104" text-anchor="middle">air-saving</text>

<line x1="160" y1="90" x2="188" y2="90" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="330" y1="90" x2="358" y2="90" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="500" y1="90" x2="528" y2="90" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="670" y1="90" x2="698" y2="90" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="770" y1="120" x2="770" y2="218" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<rect x="700" y="220" width="140" height="60" rx="8" fill="`#fef9c3`" stroke="`#854d0e`" />

<text x="770" y="246" text-anchor="middle" font-weight="bold">Non-return valve</text>

<text x="770" y="264" text-anchor="middle">blocks back-flow</text>

<rect x="530" y="220" width="140" height="60" rx="8" fill="`#fef9c3`" stroke="`#854d0e`" />

<text x="600" y="246" text-anchor="middle" font-weight="bold">Vacuum reservoir</text>

<text x="600" y="264" text-anchor="middle">retains vacuum</text>

<rect x="360" y="220" width="140" height="60" rx="8" fill="`#fef9c3`" stroke="`#854d0e`" />

<text x="430" y="246" text-anchor="middle" font-weight="bold">Vacuum switch</text>

<text x="430" y="264" text-anchor="middle">+ monitoring</text>

<rect x="190" y="220" width="140" height="60" rx="8" fill="`#dcfce7`" stroke="`#166534`" />

<text x="260" y="246" text-anchor="middle" font-weight="bold">Suction cups</text>

<text x="260" y="264" text-anchor="middle">on the part</text>

<rect x="20" y="220" width="140" height="60" rx="8" fill="`#dbeafe`" stroke="`#1e3a8a`" />

<text x="90" y="246" text-anchor="middle" font-weight="bold">Blow-off valve</text>

<text x="90" y="264" text-anchor="middle">3/2 NC, timed</text>

<line x1="700" y1="250" x2="672" y2="250" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="530" y1="250" x2="502" y2="250" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="360" y1="250" x2="332" y2="250" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<line x1="160" y1="250" x2="188" y2="250" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<polyline points="430,120 430,170 90,170 90,216" fill="none" stroke="`#333333`" stroke-width="2" marker-end="url(#arr)" />

<rect x="20" y="320" width="865" height="90" rx="8" fill="`#f3f4f6`" stroke="`#6b7280`" />

<text x="34" y="344" fill="`#b91c1c`" font-weight="bold">Air loss:</text>

<text x="105" y="344">the non-return valve closes, so the reservoir and cups retain vacuum for the retention time</text>

<text x="34" y="368" fill="`#b91c1c`" font-weight="bold">Power loss:</text>

<text x="122" y="368">both 3/2 valves spring-return to closed, so the ejector and blow-off stop and no release pulse occurs</text>

<text x="34" y="392" fill="`#b91c1c`" font-weight="bold">Monitoring:</text>

<text x="124" y="392">the vacuum switch signal is compared with the commanded state to detect leaks and cup faults</text>

</svg>

#### Retention Elements

- **Non-return valve in the vacuum line**: placed between the ejector and the cups so that stopping the ejector does not vent the cups. Some ejectors include one, but check that it is a leak-tight type.
- **Vacuum reservoir**: adds volume so that leakage causes a slow pressure rise. It also smooths pressure when cups first seal.
- **Normally closed blow-off valve**: a failing valve must not open the vacuum to atmosphere or pressure. Release is an active, timed command.
- **Vacuum switch or sensor**: confirms that the vacuum level required for holding is present and detects decay.
- **Air-saving control**: shuts the ejector off once the vacuum threshold is reached, which both reduces energy use and relies on the retention elements above.

#### Hold Force and Safety Factor

$$F_{vac}=\eta_{eff}\,\Delta p\,A_{cup}\,n_{cup}\ \ge\ S\,m\,(g+a)$$

$\Delta p$ is the vacuum level (pressure difference across the cup), $A_{cup}$ the nominal cup area and $\eta_{eff}$ a derating factor for effective sealing area and surface condition. Safety factors of about 1.5–2 for horizontal handling and 2–4 for vertical or dynamic handling are commonly recommended, but the correct value depends on the cup manufacturer's data and the risk assessment.

#### Redundant Vacuum Zones

Splitting the cups into two or more independent circuits, each with its own non-return valve and vacuum switch, means a torn cup or a hose fault leaves the load held by the remaining zones. Size each zone so the remaining zones still carry the required factor of safety, which makes the design fail-operational for a single cup failure.

#### Mechanical Backup

For loads whose fall would be severe, add passive devices such as catch pins, support hooks or form-fit fingers that engage if vacuum is lost. Lifting devices over people fall under additional lifting-equipment regulations, which apply beyond these general principles.

### Tool Changer Circuits

Failure of a tool changer lock causes the heaviest consequence in the tooling system, the tool falling off the robot. Typical measures:

- **Mechanical locking**: the coupling stays locked on pressure loss through a spring, a wedge or a self-locking geometry. Check the manufacturer's data, because behavior varies by model.
- **Pressure-to-unlock**: the unlocking function requires pressure and a deliberate command.
- **Lock sensors**: separate sensors for locked and unlocked states, with logic that treats "neither" and "both" as a fault.
- **Unlock permissive**: the controller allows the unlock valve to be energized only when the robot is at the tool stand, the tool is detected in the stand and the tool is idle with no part held.
- **Utility pass-through check valves**: coupler ports for the gripper keep the gripper's pressure state when the tool is uncoupled or when the supply is interrupted during a change.
- **Fail-safe valve default**: the unlock valve is a monostable valve that returns to the lock position when de-energized.

```text
(* Diagnostic and permissive logic on the standard controller.
   Safety functions must be implemented on safety-rated hardware. *)

(* Gripper state plausibility *)
CmdMismatch := (CmdGripClosed AND NOT SensClosed) OR (NOT CmdGripClosed AND NOT SensOpen);
tPlausibility(IN := CmdMismatch, PT := T#500MS);
GripFault := tPlausibility.Q;

(* Tool changer unlock permissive *)
UnlockPermit := RobotAtStand AND ToolInStand AND NOT PartPresent AND NOT EStopActive;
UnlockValve  := UnlockReq AND UnlockPermit;   (* valve spring-returns to LOCK when de-energized *)

(* Air-loss supervision *)
tSupply(IN := SupplyPressure < P_MIN_HOLD, PT := T#200MS);
IF tSupply.Q AND PartPresent THEN
    RequestProtectiveStop := TRUE;
END_IF;
```

### Emergency Stop and Power-Loss Behavior

Stop categories from IEC 60204-1 describe how the robot and tool power are removed: category 0 removes power immediately, category 1 brings the motion to a controlled stop and then removes power, and category 2 stops while keeping power. For the end effector:

- **Do not exhaust the gripper automatically** on a stop if dropping the part is the worse hazard. Hold circuits remain pressurized or mechanically held.
- **Do exhaust or de-energize circuits that produce hazardous motion**, such as press, cutting or ejecting cylinders.
- **Isolate and vent on demand**: a lockable shut-off with exhaust, operated by authorized personnel only, supports lockout during maintenance.
- **Retention time**: the retained energy must cover the time to bring the robot to rest and, if required, to a safe place:

$$t_{ret}\ \ge\ t_{stop}+t_{place}+t_{margin}$$

- **Restart**: after air returns, a soft-start valve pressurizes the tool gradually, and the tool should return to its safe default state before the cycle resumes, with an operator reset.

### Retention Sizing

#### Accumulator for Pressure-Holding Circuits

With the leak expressed as a free-air flow $Q_{leak}$ over the retention time $t_{ret}$, an initial absolute pressure $p_0$ and a minimum functional absolute pressure $p_{min}$ (isothermal approximation):

$$V_{acc}=\frac{Q_{leak}\,t_{ret}\,p_{atm}}{p_0-p_{min}}$$

This assumes constant leakage. Actual leakage falls with pressure, so the result is conservative, but temperature changes and supply-line back-flow behavior can differ in a real installation.

#### Vacuum Reservoir Hold Time

Define the leak throughput as $L=p_{atm}\,Q_{leak,atm}$ in Pa·m³/s. For a reservoir and cup volume $V$ the vacuum decays from one level to another with a pressure rise $\Delta p$ in:

$$t_{hold}=\frac{\Delta p\,V}{L}$$

The constant-$L$ model holds while the leak path is choked, which for air requires the absolute pressure inside to stay below about 53 % of atmospheric. Above that, the real leak flow is smaller, so the model gives a conservative (shorter) hold time.

### Redundancy and PL Estimation

For an end effector holding function with a monitored series pair of valves (category 3), a simplified evaluation requires the MTTFd of each channel, the DC from monitoring and the CCF score.

$$MTTF_d=\frac{B10_d}{0.1\,n_{op}},\qquad n_{op}=\frac{d_{op}\,h_{op}\,3600}{t_{cycle}}$$

Here $B10_d$ is the number of cycles until 10 % of components fail dangerously (from the manufacturer's datasheet), $d_{op}$ is operating days per year, $h_{op}$ is operating hours per day and $t_{cycle}$ is the cycle time in seconds. ISO 13849-1 caps the MTTFd of a channel at 100 years in its simplified method.

### Worked Examples

#### Example 1: Spring-Closed Gripper Sizing

**Example**

Given: payload 3 kg, maximum robot acceleration 5 m/s², friction coefficient 0.3 (steel jaws on a machined part), safety factor 2, two jaws, supply 5 bar gauge available for opening, efficiency 0.9.

Step 1: Required clamp force per jaw.

$$F_{jaw}=\frac{2\times3\times(9.81+5)}{2\times0.3}=\frac{88.9}{0.6}\approx148\ \text{N}$$

Step 2: Spring tolerance. The spring must deliver at least 148 N at its worst-case (end of travel, end of life) position. Assume the maximum spring force at the fully open position, including tolerance, is 170 N per jaw.

Step 3: Opening piston. A 20 % margin over the maximum spring force plus friction:

$$A_{req}=\frac{1.2\times170}{0.5\times0.9}=453\ \text{mm}^2\quad\Rightarrow\quad D=\sqrt{\frac{4\times453}{\pi}}\approx24.0\ \text{mm}$$

Step 4: Select a standard 25 mm piston with area 490.9 mm².

$$F_{open}=0.5\times490.9\times0.9\approx221\ \text{N}\ \ge\ 204\ \text{N}$$

**Output**

| Quantity | Value |
| --- | --- |
| Clamp force required per jaw | ≈ 148 N |
| Opening piston diameter required | ≈ 24 mm |
| Selected piston | 25 mm |
| Opening force available at 5 bar | ≈ 221 N |

The result does not include lever or wedge ratios of the real gripper mechanism, which change the relation between piston and jaw force. Use the manufacturer's force data for the final selection.

#### Example 2: Accumulator for Air-Loss Ride-Through

**Example**

Given: leakage 2 Nl/min of free air, required retention time 60 s, operating pressure 6 bar gauge (7 bar absolute), minimum functional pressure 3 bar gauge (4 bar absolute), atmosphere 1 bar absolute.

$$V_{acc}=\frac{2\times1\ \text{(L)}\times1\ \text{bar}}{7-4\ \text{bar}}=\frac{2}{3}\approx0.67\ \text{L}$$

Here the free air lost is $2\ \text{Nl/min}\times1\ \text{min}=2\ \text{Nl}$.

**Output**

A 0.67 L accumulator, plus a margin (for example, the next standard size of 1 L), maintains the holding pressure for the retention time at the stated leakage. A non-return valve between the supply and the accumulator is required. Without it the accumulator discharges back into the failed supply line.

#### Example 3: Vacuum Reservoir Hold Time

**Example**

Given: reservoir plus cup and line volume 0.5 L, vacuum falls from −80 kPa to −50 kPa gauge (so $\Delta p=30\ \text{kPa}$), leak equivalent to 1 Nl/min at atmospheric reference.

Step 1: Leak throughput.

$$L=101325\times\frac{1\times10^{-3}}{60}\approx1.69\ \text{Pa·m}^3/\text{s}$$

Step 2: Hold time.

$$t_{hold}=\frac{30000\times0.5\times10^{-3}}{1.69}\approx8.9\ \text{s}$$

Step 3: Choking check. At −50 kPa gauge the absolute pressure is about 51 kPa, and 51/101 ≈ 0.50, which is below 0.53, so the leak stays choked and the constant-throughput model applies.

**Output**

The vacuum stays above −50 kPa for roughly 9 s at a 1 Nl/min leak. If the robot needs 15 s to reach a safe place, either the volume must grow to about 0.84 L, the leak must fall to 0.6 Nl/min, or a mechanical catch must be added.

#### Example 4: Vacuum Hold Force Check

**Example**

Given: four cups of 40 mm diameter, vacuum 60 kPa below atmosphere, derating factor 0.8, payload 5 kg lifted vertically at 4 m/s², required safety factor 2.

$$F_{req}=2\times5\times(9.81+4)=138.1\ \text{N}$$



$$A_{cup}=\frac{\pi}{4}(0.04)^2=1.257\times10^{-3}\ \text{m}^2\quad F_{vac}=0.8\times60000\times1.257\times10^{-3}\times4\approx241\ \text{N}$$

**Output**

$241\ \text{N}\ge138\ \text{N}$, so the requirement is met, with an effective factor of safety of about 3.5 against the load. If one of four cups fails, the three remaining cups give about 181 N, which still exceeds 138 N, so this design tolerates a single cup failure.

#### Example 5: MTTFd of a Valve Channel

**Example**

Given: $B10_d=20{,}000{,}000$ cycles (illustrative value, take the real figure from the datasheet), 220 days per year, 16 hours per day, a 30 s cycle.

$$n_{op}=\frac{220\times16\times3600}{30}=422{,}400\ \text{cycles/year}$$



$$MTTF_d=\frac{20{,}000{,}000}{0.1\times422{,}400}\approx473\ \text{years}$$

**Output**

The computed value exceeds the 100-year cap, so the channel is rated at 100 years (high). The calculated result is an estimate that depends on the manufacturer's $B10_d$, and the PL still depends on the structure, DC and CCF.

### Python Calculation Script

```python
import math

G = 9.81


def clamp_force_per_jaw(m, a, mu, S, jaws=2):
    return S * m * (G + a) / (mu * jaws)


def open_piston_diameter_mm(f_spring_max, p_bar_gauge, eta=0.9, margin=1.2):
    area = margin * f_spring_max / (p_bar_gauge * 0.1 * eta)   # mm^2
    return math.sqrt(4 * area / math.pi)


def accumulator_volume_l(q_leak_nl_min, t_s, p0_abs, pmin_abs, p_atm=1.0):
    free_air_l = q_leak_nl_min * t_s / 60.0
    return free_air_l * p_atm / (p0_abs - pmin_abs)


def vacuum_hold_time_s(v_l, dp_kpa, q_leak_nl_min, p_atm_pa=101325.0):
    leak = p_atm_pa * (q_leak_nl_min / 1000.0 / 60.0)          # Pa m^3/s
    return dp_kpa * 1000.0 * (v_l / 1000.0) / leak


def mttfd_years(b10d, d_op, h_op, t_cycle_s):
    n_op = d_op * h_op * 3600.0 / t_cycle_s
    return b10d / (0.1 * n_op), n_op


f = clamp_force_per_jaw(3, 5, 0.3, 2)
d = open_piston_diameter_mm(170, 5)
v = accumulator_volume_l(2, 60, 7, 4)
t = vacuum_hold_time_s(0.5, 30, 1)
m, n = mttfd_years(20_000_000, 220, 16, 30)

print(f"Clamp force per jaw: {f:.1f} N")
print(f"Opening piston diameter: {d:.1f} mm")
print(f"Accumulator volume: {v:.2f} L")
print(f"Vacuum hold time: {t:.1f} s")
print(f"MTTFd: {m:.0f} years (n_op = {n:,.0f}/yr), capped at {min(m, 100):.0f} years")
```

**Output**



```
Clamp force per jaw: 148.1 N
Opening piston diameter: 24.0 mm
Accumulator volume: 0.67 L
Vacuum hold time: 8.9 s
MTTFd: 473 years (n_op = 422,400/yr), capped at 100 years
```

These calculations are first estimates. Component data, mechanism ratios and measured leakage from the actual hardware should replace the assumed values.

### Failure Mode Analysis

| Failure | Effect on the end effector | Detection | Mitigation |
| --- | --- | --- | --- |
| Compressed air supply loss | Pressure-to-hold grippers open, ejector vacuum collapses | Pressure sensor at tool inlet | Spring or mechanical hold, non-return valve with accumulator, vacuum reservoir, protective stop |
| Loss of coil power | Valve returns to its spring default | Controller I/O and feedback | Monostable valves with de-energized equals safe |
| Valve spool sticking | Valve fails to switch, stays in last position | Sensor plausibility timeout | Filtration per ISO 8573-1, monitored valves, redundant channel |
| Tube disconnect or rupture | Fast pressure loss, tube whip | Pressure drop alarm | Hose restraints, retained fittings, excess-flow valves, check valves near the actuator |
| Seal wear and leakage | Gradual loss of grip force or vacuum decay | Hold-pressure and vacuum decay test | Replacement intervals from B10d, leakage specification |
| Regulator creep or failure | Excess grip force, part damage, force limit exceeded | Downstream pressure sensor | Relief valve, pressure switch, locking regulator |
| Cup damage or wear | Vacuum not reached or leaky | Vacuum switch, time-to-vacuum monitor | Inspection interval, redundant vacuum zones |
| Unlock command at the wrong time | Tool drop | Lock sensors and interlock logic | Mechanical lock, unlock permissive, dual-channel enable |
| Crossed tubes during maintenance | Grip and release inverted | Commissioning test | Different port sizes, color coding, keyed manifold |
| Water or ice in lines | Valve sticking, filter blockage | Dew point monitoring | Dryer, filters, drains |
| Sensor failure | False confirmation of grip or lock | Plausibility check | Dual sensors, diagnostics |
| Restart surge after air returns | Uncontrolled motion | Operator reset logic | Soft-start valve, controlled repressurization |

### Commissioning and Validation

1. **Loss-of-air test**: with the intended payload, cut the supply while the part is held. Verify the part stays held for at least the retention time, and measure the actual time.
2. **Loss-of-power test**: remove the valve power at every phase of the cycle (open, closing, closed, releasing). Verify each reaches its defined state.
3. **Emergency stop test**: trigger each stop category during motion and check that the pneumatic behavior matches the safe state analysis.
4. **Restart test**: restore air and power. Verify that the soft start works, no unexpected motion occurs and a reset is required.
5. **Leak-down test**: record the pressure or vacuum decay over time and compare it with the calculated retention.
6. **Fault injection**: simulate a stuck valve, a disconnected sensor, a closed shut-off valve and a torn cup. Verify detection and reaction.
7. **Manual release**: confirm that a trapped part or a clamped person can be freed without special tools or energy, and document the procedure.
8. **Validation record**: document results per ISO 13849-2 and the machine risk assessment.
9. **Maintenance plan**: define replacement intervals for springs, seals and valves from their lifetime data (for example B10d), a periodic proof test of the retention function, and filter service intervals.
10. **Marking**: label the safe state, pressure settings, manual release and lockout points.

Test results are specific to the installed hardware and may change with component wear, temperature and supply conditions.

### Common Pitfalls

- Using a 5/3 closed-center valve to hold a vertical or hazardous load. Trapped air compresses and leaks, so the load sags or drops.
- Fitting an ejector without a leak-tight non-return valve, so vacuum vanishes on air loss.
- Assuming a double-solenoid valve returns to a safe position on power loss. It holds its last position.
- Using an emergency-stop strategy that vents the gripper and drops the payload.
- Omitting a soft-start valve, so repressurization snaps the gripper or cylinder.
- Allowing the regulator to be adjusted without a lock, so grip force can rise above a limit.
- Relying on a single sensor as confirmation of a safety state without plausibility checks.
- Mounting the non-return valve or lock valves far from the actuator, which leaves a large uncontrolled volume.
- Choosing a spring-closed gripper without a manual release procedure.
- Treating pneumatic holding as equal to mechanical holding without a leakage and hold-time test.

### Design Checklist

1. Perform a risk assessment and define the safe state for each failure event: air loss, power loss, stop, component failure and restart.
2. Prefer mechanical energy-independent holding (springs, locks, self-locking geometry).
3. Select valves whose de-energized state is the safe state.
4. Add retention elements: non-return valves, accumulators and vacuum reservoirs, sized for the required retention time.
5. Add monitoring: grip, lock, vacuum and pressure sensing with plausibility checks.
6. Determine the required PL, and choose the category, redundancy, diagnostics and component lifetimes to achieve it.
7. Provide isolation and venting, a soft start and a controlled restart.
8. Protect against overpressure, contamination, hose rupture and miswiring.
9. Validate by loss-of-air, loss-of-power, emergency stop and fault-injection tests, and document the results.
10. Define maintenance intervals, proof tests, labels and manual release procedures.

**Conclusion**

Fail-safe pneumatic design for end effectors starts with deciding the safe state for each energy loss and failure, and then building it into the hardware in order of reliability: mechanical holding first, valve default states second, energy retention third and monitored redundancy last. Spring-closed or self-locking grippers, vacuum circuits with non-return valves and reservoirs, mechanically locked tool changers, soft-start restart and plausibility monitoring cover the main hazards. Calculations of grip force, retention volume and component lifetime make the design measurable, and structured validation tests confirm that the built circuit behaves as the risk assessment requires.

**Related Topics**

- Risk assessment and safe-state definition for robot end effectors
- ISO 13849-1 performance level calculation for pneumatic safety functions
- Safety valves, dual-channel dump valves and soft-start valves
- Collaborative gripper force and pressure limiting
- Tool changer locking mechanisms and interlock logic
- Vacuum retention, reservoir sizing and redundant vacuum zones
- Self-locking and form-fit gripper mechanisms
- Pneumatic monitoring: pressure, flow and position sensing
- Lockout, residual energy release and maintenance procedures
- Compressed air quality and its effect on valve reliability