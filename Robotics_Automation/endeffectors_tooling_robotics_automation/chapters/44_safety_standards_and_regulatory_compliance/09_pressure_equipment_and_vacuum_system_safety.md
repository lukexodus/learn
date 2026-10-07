## Pressure Equipment and Vacuum System Safety


### Scope and Context

End-effectors and tooling use stored fluid energy to produce motion and holding force. Common examples:

- Pneumatic parallel and angular grippers
- Vacuum cups and vacuum gripper arrays
- Venturi ejectors and vacuum pumps
- Pneumatic and hydraulic tool changers
- Hydraulic clamps and press tooling
- Pre-charged gas springs
- Air receivers and accumulators
- Hoses, fittings, valves, and manifolds that connect them

Pressure equipment fails in two broad ways:

1. **Release of stored energy**: hose whip, component burst, fluid injection, projectile ejection of parts or fittings.
2. **Loss of function**: pressure or vacuum collapses, so a gripper opens, a tool changer unlocks, or a vacuum-held part falls.

Safety engineering for this domain therefore covers both containment (the equipment must not rupture or eject parts) and fail-aware function (the end-effector must reach a defined, hazard-minimizing state when energy is lost, restored, or degraded).

### Fundamentals

#### Pressure and Vacuum Terminology

Gauge pressure is measured relative to local atmosphere. Absolute pressure is measured relative to a perfect vacuum.

$$p_{abs} = p_{gauge} + p_{atm}$$

Vacuum level (depth of vacuum) is how far absolute pressure sits below atmosphere:

$$p_{vac} = p_{atm} - p_{abs}$$

Standard atmosphere is about 101.3 kPa, so the theoretical maximum vacuum level is about 101.3 kPa (about 760 mmHg or 29.9 inHg). Practical industrial vacuum grippers operate at roughly 40 to 90 kPa vacuum level, depending on generator type. Local atmospheric pressure drops with altitude, which reduces the achievable holding force.

#### Force from Pressure

For a cylinder, gripper piston, or vacuum cup, force is pressure times effective area:

$$F = p \cdot A$$

For a pneumatic gripper cylinder of bore 32 mm at 6 bar gauge:

$$A = \pi (0.016)^2 \approx 8.04 \times 10^{-4}\ \text{m}^2, \quad F = 6 \times 10^{5} \times 8.04 \times 10^{-4} \approx 482\ \text{N}$$

This is the theoretical piston force. Real jaw force is reduced by friction and lever geometry, but it can still injure a hand if the jaws close on it.

#### Stored Energy

Stored energy in compressed gas determines the severity of a failure. For an isothermal upper bound and an adiabatic lower bound on the work a volume $V$ of gas at absolute pressure $p_1$ can do when expanding to atmosphere $p_0$:

$$E_{iso} = p_1 V \ln\left(\frac{p_1}{p_0}\right)$$



$$E_{adi} = \frac{p_1 V}{\gamma - 1}\left[1 - \left(\frac{p_0}{p_1}\right)^{\frac{\gamma - 1}{\gamma}}\right], \quad \gamma \approx 1.4 \text{ for air}$$

**Example: Air Receiver Energy**

A 100 L receiver at 8 bar gauge (about 900 kPa absolute, $p_0 = 101.3$ kPa, so $p_1 / p_0 \approx 8.9$):

- $p_1 V = 900{,}000 \times 0.1 = 90$ kJ
- $E_{iso} \approx 90 \times \ln(8.9) \approx 197$ kJ
- $E_{adi} \approx 225 \times \left[1 - (1/8.9)^{0.2857}\right] \approx 105$ kJ

**Output**

Roughly 100 to 200 kJ, which is enough energy to propel fragments of a failed vessel with lethal effect. This is why receivers are governed by pressure vessel codes while small end-of-arm accumulators and cylinders are governed mainly by fluid power and machinery safety standards. Results are idealized; real behavior varies with heat transfer and failure mode.

### Regulatory and Standards Landscape

| Standard / Regulation | Relevance to End-Effectors and Tooling |
| --- | --- |
| ISO 12100 | General principles for risk assessment and risk reduction (three-step method: inherently safe design, safeguarding, information for use) |
| ISO 4414 | Pneumatic fluid power: general rules and safety requirements for systems and components (pressure limits, isolation and exhaust, overpressure protection, behavior on loss and restoration of pressure) |
| ISO 4413 | Hydraulic fluid power equivalent of ISO 4414 (accumulators, hose assemblies, trapped pressure, fluid injection hazards) |
| ISO 10218-1 / -2 | Safety requirements for industrial robots and robot systems/integration; revised 2025 editions exist, and clause numbering should be checked against the edition in use. Addresses end-effector hazards including loss of power and tool exchange |
| ISO 11593 | Vocabulary and characteristics for automatic end-effector exchange systems (tool changers) |
| ISO 13849-1 / -2 | Safety-related parts of control systems: Performance Level (PL), categories, validation; Part 2 lists basic and well-tried safety principles for pneumatic and hydraulic components |
| IEC 62061 | Functional safety of safety-related electrical/electronic/programmable control systems (SIL-based alternative to ISO 13849-1) |
| ISO 14118, ISO 14120, ISO 13850 | Prevention of unexpected start-up, guards, emergency stop |
| ISO/TS 15066 | Collaborative robot contact force and pressure limits (clamping and pinch relevant to gripper force); [Unverified] some of its content has been absorbed into the 2025 revision of ISO 10218-2, so confirm current status |
| EN 13155 / ASME B30.20 / ASME BTH-1 | Lifting-attachment and below-the-hook device requirements, including vacuum lifting devices; often used as benchmarks for vacuum holding safety factors, though direct applicability to robot-mounted grippers depends on whether the device is a lifting accessory [Inference] |
| PED 2014/68/EU | EU Pressure Equipment Directive: vessels, piping, safety accessories above 0.5 bar; conformity categories I to IV by fluid group, pressure, and volume |
| ASME BPVC Section VIII | Pressure vessel design and stamping (North America and widely referenced elsewhere) |
| OSHA 29 CFR 1910.169 | Air receivers (US) |
| OSHA 29 CFR 1910.147 | Control of hazardous energy (lockout/tagout), including stored pneumatic and hydraulic energy |
| OSHA 29 CFR 1910.242(b) | Compressed air used for cleaning limited to 30 psi (about 2 bar) dead-end pressure, with chip guarding and PPE |
| Machinery Directive 2006/42/EC | EU machinery safety; replaced by Machinery Regulation (EU) 2023/1230, applicable from 20 January 2027 |
| ATEX 2014/34/EU | Pneumatic and vacuum equipment in potentially explosive atmospheres |
| SEMI S2 | Semiconductor equipment EHS guideline, including pressure and vacuum hazards for wafer-handling end-effectors |

**Pressure equipment scoping note.** Under the PED, pneumatic cylinders and actuators are commonly treated as excluded where pressure is not a significant design factor, but receivers, accumulators, and high-pressure piping generally are in scope. Scoping decisions are case-specific, so confirm with the applicable directive text and a notified body or competent engineer.

### Hazard Taxonomy

| Hazard | Typical Source in Tooling | Consequence | Primary Mitigations |
| --- | --- | --- | --- |
| Hose or fitting burst / whip | Aged hose, over-pressure, wrong fitting, cable-chain abrasion | Impact injury, fluid or debris ejection | Rated hose (burst factor), whip restraints, routing and strain relief, inspection |
| Fluid injection | Pinhole hydraulic leak | Tissue injection injury (medical emergency) | Guarding, no hand leak-checking, correct PPE, leak-free design |
| Stored energy release during maintenance | Receivers, accumulators, trapped volumes | Unexpected motion | Isolation with exhaust, lockout, pressure verification at zero |
| Loss of pressure with open-on-loss gripper | Supply failure, hose disconnect, E-stop dumping air | Dropped part, falling load | Spring-applied or self-locking grippers, check valves, reservoirs, mechanical backups |
| Loss of vacuum | Leaks, contamination, ejector supply loss, worn cups | Dropped part | Vacuum reservoir, per-cup flow limiting valves, vacuum monitoring, redundancy |
| Tool changer unlock | Air-lost on pneumatic locking piston | Tool or payload falls | Mechanical lock that holds with no air, locked-state sensing, interlocks |
| Sudden pressure restoration | Air returns after E-stop | Unexpected gripper or actuator motion | Soft-start/dump valves, controlled repressurization |
| Part ejection | Blow-off pulses, sudden release | Projectile hazard | Controlled blow-off pressure, guarding, eye protection |
| Pinch and crush | Gripper closing | Hand or finger injury | Force limiting, speed limiting, guarding, ISO/TS 15066 assessment for collaborative use |
| Noise | Ejector exhaust, blow-off | Hearing loss | Silencers, enclosure, measurement; ejector noise may exceed 85 dB(A), so measure rather than assume |
| Suction injury | Open vacuum port or cup contacting skin | Bruising, tissue damage | Guarding, flow limiting, no access to live ports |
| Vacuum vessel collapse | Large vacuum chambers, thin-wall tanks | Implosion, fragments | External-pressure design, protective shielding |
| Overpressure | Regulator failure, thermal expansion of trapped fluid | Component rupture | Relief valves, rated components, pressure-limiting design |

### Pneumatic System Safety for End-Effectors

#### Supply Isolation and Safe Exhaust

A pneumatic end-effector needs a means to isolate the supply and exhaust downstream pressure so that maintenance personnel can verify zero energy. Typical elements:

- A lockable manual shut-off valve with integral downstream exhaust, upstream of the end-effector.
- A pressure gauge or indicator downstream of the isolator, so residual pressure is visible.
- A safety exhaust valve (often dual-channel with monitoring) for automatic depressurization on a safety function.

The 3/2 valve architecture for isolation: in the OFF position it blocks supply and vents downstream to atmosphere through a silencer, so no trapped energy remains.

#### Filter, Regulator, and Overpressure Protection

- A filter-regulator-lubricator (FRL) conditions air and sets the working pressure. A pressure regulator is not a safety device. If its failure could overpressurize components, add a relief valve or choose components rated for full supply pressure.
- Relief valves must be set no higher than the lowest maximum allowable pressure of any protected component, sized for the maximum credible inflow, and installed so that outlets are directed away from personnel.
- Thermal expansion of trapped fluid (especially hydraulic) between closed valves can generate pressure far above the supply; use thermal relief where trapped volumes are possible.
- Observe gas expansion effects: rapid exhaust cools air and can freeze moisture in silencers or ejectors, restricting flow.

#### Hoses, Tubes, and Fittings

- Select hoses by working pressure, temperature, fluid compatibility, and flex-life. Burst-to-working pressure ratios are commonly 3:1 to 4:1; verify against the manufacturer's rating and the applicable hose standard.
- Dynamic robot applications flex hoses continuously, so respect minimum bend radius and use strain relief and torsion-free routing.
- Fit whip restraints on larger hoses, and use rated fittings (push-in fittings should be cut square, fully inserted, and not mixed across manufacturers).
- Replace hose assemblies on a schedule based on duty cycle and inspection findings, not only on visible failure.

#### Soft-Start and Controlled Repressurization

When air returns after a stop, an exhausted gripper cylinder can slam to an unintended position. A soft-start valve ramps pressure gradually, with a dump function that vents quickly when a safety signal drops. This limits the energy of unexpected motion on restart.

#### Silencers and Exhaust Management

Exhaust silencers reduce noise, but clogged silencers increase back-pressure and slow actuators. Direct exhaust away from operators and from sensitive process areas (cleanrooms, food, painting).

### Hydraulic and High-Pressure Tooling

Hydraulic end-effectors (heavy-duty clamps, press-cell tooling) carry higher pressures and different hazards than pneumatic systems:

- **Fluid injection**: high-pressure fluid from a pinhole leak can penetrate skin. Never check for leaks by hand; treat any suspected injection as a medical emergency.
- **Accumulators**: gas pre-charge persists after the hydraulic side is depressurized. Isolate and bleed the fluid side, but do not disassemble an accumulator with pre-charge present. Only charge with the specified inert gas (nitrogen), never oxygen or compressed air.
- **Trapped pressure**: closed hydraulic volumes between check valves or directional valves can retain pressure after shutdown. Design bleed paths and verify with gauges.
- **Fire hazard**: pressurized flammable fluid spray near hot surfaces; consider fire-resistant fluids where needed.
- **Pressure intensifiers and boosters**: they raise output pressure above supply, so downstream components must be rated for the intensified pressure.
- **Gas springs in tooling**: nitrogen-charged gas springs retain high pressure even when removed from a machine. Do not heat, weld, drill, or open them, and handle strictly per the manufacturer's instructions.

### Vacuum System Safety

#### Vacuum Generation Options

| Generator | Characteristics | Safety Implications |
| --- | --- | --- |
| Venturi ejector | Compact, no moving parts, fast response, consumes compressed air | Vacuum is lost immediately when supply air is lost, unless a check valve or reservoir holds it; noisy; air-hungry |
| Ejector with integrated check valve | Holds vacuum when air is cut, saves energy | Hold is only as good as system leak-tightness; not inherently a safe retention solution |
| Electric vacuum pump or blower | Continuous flow, handles porous or leaky loads | Loss of electrical power loses vacuum unless a reservoir or backup is present |
| Central vacuum with local reservoir | Shared source with local buffering | Local reservoir sizing determines hold time after failure |

#### Holding Force Calculation

The normal holding force of a vacuum cup is:

$$F_{n} = \Delta p \cdot A_{eff}$$

where $\Delta p$ is the vacuum level and $A_{eff}$ is the effective cup area (cup seal geometry and deformation reduce it, so manufacturer-rated values are preferred over diameter-based estimates).

For lifting from above on a horizontal surface, the requirement is:

$$F_{n} \ge S \cdot m (g + a)$$

For a part held on a vertical face where load acts in shear, friction carries the load:

$$\mu F_{n} \ge S \cdot m (g + a)$$

where $S$ is the safety factor, $m$ is part mass, $g$ is gravity, $a$ is peak acceleration, and $\mu$ is the cup-to-part friction coefficient. Widely used guidance is $S \ge 2$ for horizontal lifts and $S \ge 4$ for vertical or side-held loads, but values vary by manufacturer and by standard, so confirm for the specific application [Inference].

**Example: Vertical Vacuum Pick Sizing**

A 5 kg steel sheet is held on a vertical face by 4 cups of Ø40 mm. Vacuum level is 60 kPa, $\mu = 0.5$, peak acceleration is 3 m/s², and $S = 4$.

- Cup area: $A = \pi (0.02)^2 = 1.257 \times 10^{-3}$ m²
- Force per cup: $60{,}000 \times 1.257 \times 10^{-3} \approx 75.4$ N
- Total normal force (4 cups): about 302 N
- Shear capacity: $\mu F_n = 0.5 \times 302 \approx 151$ N
- Required: $S \cdot m(g + a) = 4 \times 5 \times 12.81 \approx 256$ N

**Output**

The 151 N capacity is below the required 256 N, so the design fails. Options:

- Increase the cup count: $n \ge \dfrac{256}{0.5 \times 75.4} \approx 6.8$, so 7 cups.
- Use larger cups.
- Increase friction (textured or high-grip cup material).
- Add a mechanical support or edge stop that carries the shear load.
- Reduce acceleration.

The same load on a horizontal surface needs only $S \cdot m(g + a) = 2 \times 64 \approx 128$ N against 302 N available, which passes comfortably. Real cup performance varies with surface finish, oil film, and cup wear.

#### Evacuation Time and Hold Time

Approximate evacuation time of volume $V$ with effective pumping speed $S_{eff}$ from absolute pressure $p_1$ to $p_2$:

$$t \approx \frac{V}{S_{eff}} \ln\left(\frac{p_1}{p_2}\right)$$

For $V = 2$ L, $S_{eff} = 20$ L/min, $p_1 = 101.3$ kPa, $p_2 = 41.3$ kPa (60 kPa vacuum):

$$t \approx 0.1\ \text{min} \times 0.897 \approx 5.4\ \text{s}$$

This is idealized, since an ejector's effective speed drops as vacuum deepens, so real times are longer.

Hold time after supply loss is governed by leakage. As a first-order approximation, with leak flow $Q_L$ (measured at atmospheric conditions) into volume $V$:

$$\frac{dp}{dt} \approx \frac{p_{atm} Q_L}{V}$$

With $V = 2$ L and $Q_L = 0.5$ L/min, absolute pressure rises at up to about 25 kPa/min. Falling from 60 kPa to 30 kPa vacuum level (a 30 kPa rise) takes about 1.2 minutes. This is an upper-bound rate, because leak flow reduces as the pressure difference shrinks. The example shows why a reservoir and tight leakage control determine whether a part survives a stop long enough for a controlled response.

#### Fail-Aware Vacuum Architecture

Recommended design elements for vacuum grippers where a drop is hazardous:

- **Per-cup or per-zone flow limiting or check valves**, so one failed or uncovered cup does not collapse the whole circuit.
- **Vacuum reservoir** between generator and cups to extend hold time.
- **Vacuum sensing** on the gripper side with at least two thresholds (see monitoring below).
- **Redundant cups** sized so the load is held with one cup or zone lost.
- **Mechanical backup** such as supporting fingers, hooks, or edge stops where a drop would cause serious harm.
- **Filters** upstream of valves and ejectors, with differential-pressure indication where practical, since clogging reduces flow and holding capacity gradually.
- **Pump or reservoir-backed vacuum** for critical loads, instead of ejector-only vacuum that disappears with air supply.

#### Vacuum Monitoring Thresholds

A single "vacuum OK" flag is inadequate. Use thresholds with hysteresis:

| Threshold | Purpose |
| --- | --- |
| Part-present | Confirms the part is engaged (detects a missed pick) |
| Safe-to-move | Higher vacuum than part-present; motion is allowed only above it |
| Warning / degraded | Drop below a service margin triggers a warning or a slowdown |
| Release-confirmed | Vacuum near zero confirms the part is actually freed before the robot retracts |

**Example: Vacuum Grip Supervision (Illustrative Pseudocode)**

```python
from enum import Enum, auto

class Grip(Enum):
    IDLE = auto()
    EVACUATING = auto()
    HOLDING = auto()
    DEGRADED = auto()
    RELEASING = auto()
    FAULT = auto()

V_PART_PRESENT = 40   # kPa vacuum level: part engaged
V_SAFE_TO_MOVE = 55   # kPa: motion permitted at or above this
V_WARN         = 48   # kPa: degraded below this while moving
V_RELEASED     = 5    # kPa: part free below this
HYST           = 3    # kPa hysteresis
EVAC_TIMEOUT_S = 2.0
RELEASE_TIMEOUT_S = 1.0

def step(state, vac_kpa, t_in_state, cmd_grip, cmd_release):
    if state == Grip.IDLE and cmd_grip:
        return Grip.EVACUATING
    if state == Grip.EVACUATING:
        if vac_kpa >= V_SAFE_TO_MOVE:
            return Grip.HOLDING
        if t_in_state > EVAC_TIMEOUT_S:
            return Grip.FAULT          # missed pick or major leak
    if state == Grip.HOLDING:
        if vac_kpa < V_WARN - HYST:
            return Grip.DEGRADED       # slow down, request controlled stop
        if cmd_release:
            return Grip.RELEASING
    if state == Grip.DEGRADED:
        if vac_kpa >= V_SAFE_TO_MOVE + HYST:
            return Grip.HOLDING
        if vac_kpa < V_PART_PRESENT:
            return Grip.FAULT          # part may be lost
    if state == Grip.RELEASING:
        if vac_kpa <= V_RELEASED:
            return Grip.IDLE
        if t_in_state > RELEASE_TIMEOUT_S:
            return Grip.FAULT          # part stuck; do not retract blindly
    return state
```

This logic is illustrative and runs in a standard controller. If a vacuum loss can cause serious injury, the safety function (for example, stopping hazardous motion or ensuring a controlled response) must be implemented on safety-rated hardware with a validated Performance Level.

#### Blow-Off and Release

Active blow-off speeds part release but can eject parts. Limit blow-off pressure and duration, guard the release zone, and confirm release by sensing rather than by timing alone. Avoid directing blow-off exhaust toward personnel. Where a stuck part would cause a collision or drop on retract, interlock the retract move on release confirmation.

#### Vacuum Chamber and Cleanroom Tooling

For vacuum chambers and wafer-handling end-effectors (guidance such as SEMI S2 applies):

- Design chambers and viewports for external-pressure loading, and shield vessels where implosion could eject fragments.
- Treat exhaust from vacuum pumps as a hazardous-effluent route if process gases are involved.
- Manage oil backstreaming and particulate generation near sensitive processes.
- Provide safe venting sequences so that venting does not generate unsafe pressure transients or release a held substrate unexpectedly.

### Safety Function Design

#### Defining the Safe State

The safe state is application-specific and must come from the risk assessment, not from default assumptions:

- **Hold on loss**: appropriate when dropping the part is the dominant hazard (heavy or hot parts over personnel). Requires spring-applied grippers, self-locking mechanisms, or reservoir-backed vacuum.
- **Release on loss**: appropriate when a held part could trap or crush a person, or when the held tool itself is the hazard. Requires that release is controlled and the released part cannot create a worse hazard.

Neither choice is universally right. Document the reasoning.

#### Performance Level and Architecture

ISO 13849-1 expresses the reliability of a safety function as a Performance Level (PL a to e), based on the average probability of dangerous failure per hour (PFH$_d$), the control category (B, 1, 2, 3, 4), mean time to dangerous failure, diagnostic coverage, and common-cause failure measures.

| PL | PFH$_d$ range (per hour) |
| --- | --- |
| a | $\ge 10^{-5}$ to $< 10^{-4}$ |
| b | $\ge 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\ge 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\ge 10^{-7}$ to $< 10^{-6}$ |
| e | $\ge 10^{-8}$ to $< 10^{-7}$ |

Typical pneumatic implementation of a safe-exhaust function at PL d, Category 3: two independent exhaust valves in series (redundancy), position or pressure monitoring on at least one for diagnostics, and a single fault not causing loss of the safety function. Pneumatic components can contribute well-tried principles per ISO 13849-2, but achieving a given PL still requires calculation and validation of the complete safety function. Component data (B10$_d$ values) from the manufacturer is needed.

#### Gripper and Tool Changer Requirements

- Grippers carrying a hazardous load should retain it on power or pressure loss. Common solutions are spring-closing or self-locking jaws, over-center mechanisms, or mechanical latches with sensed state.
- Tool changers should use a locking mechanism that holds without air supply (mechanical lock or spring-loaded), with sensors confirming locked and unlocked states. Unlocking must be interlocked so it cannot occur while the tool carries load or while the robot is moving.
- ISO 10218 addresses hazards from loss of power at end-effectors; check the clause text in the edition applicable to your jurisdiction.
- For collaborative applications, assess gripper clamping force and pressure against contact limits in ISO/TS 15066 (hand and finger limits in its body-region table are on the order of 140 N, but verify exact values in the current edition and consider force-limited or soft-tipped fingers).

### Pressure Vessels, Receivers, and Accumulators

- **Design and certification**: vessels are designed and stamped to a recognized code (for example ASME Section VIII Division 1) or conformity-assessed under the PED, with a nameplate showing maximum allowable pressure, temperature, volume, and manufacturer.
- **Required accessories**: pressure relief valve, pressure gauge, drain (to remove condensate, which causes corrosion), and isolation valve; where a relief valve is installed, never place a shut-off valve between the vessel and the relief valve.
- **Inspection**: periodic visual and thickness inspection, with national rules governing intervals and who may inspect.
- **Testing**: under the PED, hydrostatic test pressure is generally at least 1.43 times the maximum allowable pressure PS, with a pneumatic test (where permitted) at 1.1 times PS. Pneumatic tests carry high stored-energy risk and need strict controls.
- **Modification**: never weld, drill, or alter a pressure vessel outside the manufacturer's or code rules.

### Testing, Commissioning, and Validation

Validation should demonstrate that safety functions work under fault and loss-of-energy conditions, not only in normal operation.

| Test | What It Demonstrates |
| --- | --- |
| Leak-down test | Circuit holds pressure or vacuum within limits; gives hold time under actual leakage |
| Loss-of-supply test | Gripper or tool changer reaches the intended safe state when air or power is removed |
| Emergency stop test | Safe exhaust or hold behavior with load attached, using test parts or dummy loads |
| Repressurization test | Restoration of supply produces no hazardous motion |
| Drop / shear test | Vacuum grippers retain load at maximum acceleration, with worst-case surface condition (oily, dusty, textured) |
| Cup failure test | One cup or zone blocked or removed; remaining capacity still meets the required safety factor |
| Sensor threshold test | Part-present, safe-to-move, and degraded thresholds trigger correctly |
| Pressure and burst margin checks | Components rated above worst-case pressures including relief set point |
| Noise measurement | Operator exposure compared with applicable limits |

Record test results with the machine technical file and repeat after significant modification or component replacement.

### Lockout/Tagout and Maintenance

Hazardous energy control for end-effectors follows a standard sequence:

1. Notify affected personnel and stop the cycle in a controlled way.
2. Isolate the supply using the lockable isolator and apply the lock and tag.
3. Exhaust the downstream circuit and any reservoirs; confirm gauges read zero.
4. Release or restrain stored mechanical energy: support suspended loads, block moving tooling, and secure gravity-loaded jaws.
5. For hydraulic systems, bleed accumulators' fluid side and recognize that gas pre-charge persists.
6. Verify zero energy before work (try-out) and keep the lock until work is complete.
7. Repressurize slowly after work, with personnel clear, and test function before resuming production.

Maintenance practices:

- Inspect hoses, fittings, cups, and seals on a defined schedule.
- Replace worn vacuum cups before they lose holding margin; track cycle counts.
- Keep filters serviced; record vacuum-time-to-threshold as a trend indicator of degradation.
- Use only manufacturer-specified replacement parts and torque values.
- Keep pressure ratings legible on labels and valve tags.

### Common Failure Modes and Troubleshooting

| Symptom | Likely Causes | Corrective Direction |
| --- | --- | --- |
| Vacuum level drifts down during hold | Worn or dirty cups, porous or oily part, leaking fitting, failing check valve | Leak-test sections, replace cups, add flow limiters |
| Slow evacuation | Clogged filter, undersized tubing, low ejector supply pressure, long hose runs | Service filter, reduce dead volume, check supply pressure at the ejector inlet |
| Part dropped on E-stop | Ejector vacuum lost with air supply, no reservoir, no mechanical backup | Add reservoir or pump-backed vacuum, redesign safe state |
| Gripper jaw slams on restart | No soft-start, trapped pressure on one side | Add soft-start and dump valve, verify valve center positions |
| Tool changer unlock fault | Air loss, sensor misalignment, contamination | Verify mechanical lock, clean mating surfaces, check sensors |
| Hose abrasion or failure | Poor routing, excess flex, wrong bend radius | Re-route, add protection and strain relief, shorten replacement intervals |
| Ejector exhaust icing | Rapid expansion with humid air | Dry air, larger silencer, reduce duty cycle |
| High noise | Ejector exhaust, blow-off | Silencers, lower blow-off pressure, enclosure |

### Safety Design Workflow

```mermaid
flowchart TD
    A[Identify hazards: stored energy, pressure loss, part release, hose burst] --> B[Define safe state per task: hold or release]
    B --> C[Select architecture: fail-safe valves, reservoirs, mechanical backup]
    C --> D[Assign safety functions and target PL]
    D --> E[Design: components, pressure limits, relief, isolation]
    E --> F[Verify: calculations and PL evaluation]
    F --> G[Validate: leak, drop, loss-of-supply, E-stop tests]
    G --> H{Residual risk acceptable?}
    H -- No --> C
    H -- Yes --> I[Document, label, train, schedule inspections]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 280" width="880" height="280" font-family="Arial, sans-serif" font-size="12">
<rect width="880" height="280" fill="#ffffff" />
<text x="440" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Fail-Aware Vacuum Gripper Pneumatic Architecture (svg_diagram)</text>
<rect x="10" y="90" width="100" height="60" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="60" y="115" text-anchor="middle" fill="#111111">Compressed</text>
<text x="60" y="132" text-anchor="middle" fill="#111111">air supply</text>
<rect x="140" y="90" width="120" height="60" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="200" y="110" text-anchor="middle" fill="#111111">Lockable shut-off</text>
<text x="200" y="126" text-anchor="middle" fill="#111111">with exhaust and</text>
<text x="200" y="142" text-anchor="middle" fill="#111111">safety exhaust valve</text>
<rect x="290" y="90" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="355" y="110" text-anchor="middle" fill="#111111">Filter-regulator</text>
<text x="355" y="126" text-anchor="middle" fill="#111111">+ relief valve</text>
<text x="355" y="142" text-anchor="middle" fill="#111111">+ pressure switch</text>
<rect x="450" y="90" width="120" height="60" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="510" y="115" text-anchor="middle" fill="#111111">Ejector with</text>
<text x="510" y="132" text-anchor="middle" fill="#111111">check valve</text>
<rect x="450" y="40" width="120" height="34" rx="6" fill="#f3f3f3" stroke="#333333" />
<text x="510" y="61" text-anchor="middle" fill="#111111">Exhaust silencer</text>
<rect x="600" y="90" width="120" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="660" y="110" text-anchor="middle" fill="#111111">Vacuum reservoir</text>
<text x="660" y="126" text-anchor="middle" fill="#111111">+ vacuum sensor</text>
<text x="660" y="142" text-anchor="middle" fill="#111111">(2 thresholds)</text>
<rect x="750" y="90" width="120" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="810" y="110" text-anchor="middle" fill="#111111">Cups with</text>
<text x="810" y="126" text-anchor="middle" fill="#111111">per-cup flow limiters</text>
<text x="810" y="142" text-anchor="middle" fill="#111111">+ mechanical backup</text>
<line x1="110" y1="120" x2="140" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="120" x2="290" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="120" x2="450" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="570" y1="120" x2="600" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="720" y1="120" x2="750" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="510" y1="90" x2="510" y2="74" stroke="#333333" stroke-width="2" stroke-dasharray="4 3" marker-end="url(#arr)" />
<rect x="290" y="205" width="430" height="50" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="505" y="227" text-anchor="middle" fill="#111111">Safety-rated controller (monitoring, thresholds, safe-state logic)</text>
<text x="505" y="244" text-anchor="middle" fill="#111111">Dashed lines: monitoring and control signals</text>
<path d="M200,150 L200,230 L290,230" fill="none" stroke="#333333" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="355" y1="150" x2="355" y2="205" stroke="#333333" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="510" y1="205" x2="510" y2="150" stroke="#333333" stroke-dasharray="4 3" marker-end="url(#arr)" />
<line x1="660" y1="150" x2="660" y2="205" stroke="#333333" stroke-dasharray="4 3" marker-end="url(#arr)" />
</svg>

### Inspection Checklist

- Supply isolator is lockable and exhausts downstream pressure; a gauge confirms zero.
- Regulator, relief valve set point, and component pressure ratings are consistent and documented.
- Hoses are within service life, correctly routed, with whip restraints where required.
- Vacuum cups show no cracks, wear, or permanent set; filters are clean.
- Vacuum sensor thresholds are verified and logged.
- Gripper and tool changer retain load on loss of air and power, as designed and tested.
- Receivers and accumulators carry valid nameplates, inspection records, and working drains and relief valves.
- Silencers are clear, exhaust is directed away from personnel, and noise is within limits.
- Labels, pressure ratings, and lockout points are legible; operators and maintainers are trained.

**Key Points**

- Pressure and vacuum systems store energy; the hazard is both release of that energy and loss of holding function.
- Define the safe state (hold or release) from the risk assessment, then design the architecture to achieve it on loss of energy.
- Ejector-only vacuum disappears with the air supply; use reservoirs, per-cup flow limiters, redundancy, and mechanical backup where a drop is hazardous.
- Vacuum holding calculations must separate normal-force lifting from friction-limited shear holding, and apply an appropriate safety factor.
- Regulators are not safety devices; protect against overpressure with rated components and correctly sized relief valves.
- Isolation with exhaust, verified zero pressure, and lockout are essential for maintenance; hydraulic accumulators and gas springs retain pre-charge.
- Safety functions need validated Performance Levels on safety-rated hardware, and testing must include loss-of-supply, E-stop, repressurization, and degraded-cup scenarios.
- Applicable regulations (PED, ASME, OSHA, Machinery Regulation, robot safety standards) vary by jurisdiction and edition; confirm current requirements for each project.

**Conclusion**

Safe pressure and vacuum tooling comes from combining correct component selection, containment of stored energy, a deliberately chosen failure behavior, and evidence from testing. Treat holding force margins, isolation procedures, and monitored thresholds as design requirements rather than afterthoughts, and re-validate whenever the load, cups, pressure, or control logic changes. Behavior of real systems varies with leakage, contamination, wear, and temperature, so periodic inspection and trend monitoring are part of the safety case.

**Related Topics**

- Risk assessment methodology for end-effector hazards (ISO 12100)
- Safety-related control system design and Performance Level calculation (ISO 13849)
- Tool changer locking mechanisms and interlocking
- Collaborative gripper force and pressure limiting
- Vacuum cup materials, geometry, and surface-adaptation selection
- Venturi ejector selection and energy-saving vacuum control
- Hydraulic accumulator and gas spring handling
- Pressure vessel inspection regimes and conformity assessment
- Lockout/tagout procedures for robotic cells
- Noise assessment and mitigation for pneumatic tooling