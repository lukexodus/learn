## Case Studies in Electronics Assembly


### Scope and Definitions

**Electronics assembly** covers the automated and robot-assisted production of electronic products, from bare printed circuit boards (PCBs) to finished devices. Typical operations include:

- **Surface-mount technology (SMT) placement:** pick-and-place machines mount small components onto solder-paste-printed boards. These machines are dedicated gantry or turret systems, and robots are mostly used around them (board handling, feeder exchange, kitting).
- **Through-hole technology (THT) and odd-form assembly:** inserting connectors, relays, transformers, capacitors, and other components that standard SMT machines cannot place. Robots with specialized end-effectors are common here.
- **Selective soldering and soldering iron robots:** point-to-point soldering of through-hole joints.
- **Screw driving and fastening:** fastening enclosures, heat sinks, and shields.
- **Dispensing:** adhesive, thermal paste or gap filler, conformal coating, and potting.
- **Connector mating and flexible cable insertion:** inserting ribbon cables, flexible printed circuits (FPCs), and board-to-board connectors.
- **Final assembly and test handling:** loading boards and modules into test fixtures and in-circuit or functional testers.
- **Display and camera module assembly:** precise alignment and bonding of optical and display parts.

**Electronics assembly end-effectors** include:

- **Vacuum grippers** with small nozzles for light, flat, or small parts.
- **Mechanical grippers** with precision fingers, including parallel and angular types.
- **Specialized insertion tools** for pin-in-hole components, with compliance and lead alignment.
- **Screwdriving end-effectors** with feeders, bit changers, and torque control.
- **Dispensing tools** (needle, jet, or auger).
- **Soldering tools** (iron tip, wire feeder, tip cleaner).
- **Board handling grippers** (edge grippers, vacuum plates, and pallets).
- **Vision and sensing end-effectors** for alignment and inspection.

The **Tool Center Point (TCP)** is the coordinate frame at the working point of the tool, defined relative to the robot flange (commonly standardized by ISO 9409-1).

A **case study** here is a structured account of a tooling problem: context, requirements, options, decision, quantified checks, verification, and lessons. The cases below are **representative composites** built from commonly reported engineering practice. They are illustrative reconstructions, not accounts of any specific factory, product, or supplier. All numeric values are assumed for teaching and must be replaced with real data (robot specifications, vendor data sheets, component data, measured yields) in an actual project.

**Key Points**

- Electronics assembly is dominated by **small parts, tight tolerances, delicate components, and electrostatic discharge (ESD) sensitivity**. Tooling is more about **precision, compliance, and protection** than about payload.
- **Robot payload is rarely limiting**, but **positioning accuracy, repeatability, vibration, and compliance** are. Many cases are decided by tolerance chains and by how misalignment is absorbed.
- **ESD control** is a design requirement for every tool contacting components or boards: materials, grounding, and ionization must be specified.
- **Cleanliness and contamination** (flux residue, solder balls, adhesive, dust) affect gripper surfaces, vacuum nozzles, and optics.
- **Cycle time and yield** interact. A small error rate in insertion or mating produces scrap, rework, or latent defects.
- **Process monitoring** (insertion force, torque-angle curves, vision, vacuum pressure) is built into the tool, not added later.
- Behavior and ratings vary by robot, component, vendor, and process. Treat catalog data and rules of thumb as starting points and verify with real components.

### Electronics Assembly Process Context

```mermaid
flowchart LR
    A["Bare PCB and component supply"] --> B["Solder paste printing and SMT placement"]
    B --> C["Reflow soldering and inline inspection"]
    C --> D["Robot-assisted THT and odd-form insertion"]
    D --> E["Selective or wave soldering"]
    E --> F["Screwdriving, dispensing, and conformal coating"]
    F --> G["Module and enclosure assembly"]
    G --> H["Functional test and handling"]
    H --> I["Packing and shipment"]
    D -- "Insertion fault" --> J["Rework or reject"]
    H -- "Test fail" --> J
    J --> D
```

| Stage | Typical tooling | Main tooling challenge |
| --- | --- | --- |
| Board handling | Edge grippers, vacuum plates, pallets | Warpage, component clearance on both sides, ESD |
| THT and odd-form insertion | Fingers with lead alignment, compliant insertion heads | Lead position tolerance, bent pins, insertion force |
| Soldering | Iron tip tools, selective soldering nozzles | Heat, flux contamination, tip wear |
| Screwdriving | Automatic screwdriver with feeder or vacuum bit | Cross-threading, torque accuracy, screw presentation |
| Dispensing | Needle or jet dispenser | Volume repeatability, nozzle clogging, viscosity drift |
| Connector and FPC mating | Fine fingers with compliant alignment | Fragile connectors, small latches, visual alignment |
| Test handling | Vacuum or mechanical gripper, contact probes | Contact alignment, cycle time, ESD |

### ESD, Cleanliness, and Material Requirements

Electrostatic discharge can damage semiconductor components, sometimes without immediate visible failure (latent damage). Electronics tooling follows ESD control practice, for example the framework of ANSI/ESD S20.20 or IEC 61340-5-1 [Unverified: confirm the current edition and the standard required by your customer or facility].

**Design rules**

- Use **static-dissipative or conductive materials** at contact surfaces (for example, dissipative plastics, ESD-safe polyurethane, or coated metals). Insulating plastics and silicones can build charge.
- Provide a **defined path to ground** from the tool through the flange and robot structure, and verify it with a resistance measurement. Typical dissipative surface resistance ranges are defined in the applicable ESD standards [Unverified: confirm the resistance ranges in the standard that applies].
- Use **ionizers** (air or nozzle) where insulating materials cannot be avoided, such as films or plastic housings.
- Avoid **tribocharging** from sliding contact, peeling tape, and rapid vacuum release against insulating surfaces.
- Keep **cable shielding and grounding** consistent so that the tool does not create ground loops that affect sensors.

**Cleanliness**

- Prefer smooth, non-shedding contact surfaces without crevices.
- Provide filters on vacuum lines so that debris does not reach ejectors and valves.
- Keep lubricants and silicone-based compounds away from surfaces that will later be soldered, coated, or bonded, since silicone contamination can impair adhesion and wetting [Inference: sensitivity depends on the process and the adhesive or coating used].

### Tolerance and Alignment Fundamentals

Many electronics assembly tasks are alignment problems. Three terms are useful:

- **Placement (or positioning) accuracy:** closeness to the target position.
- **Repeatability:** closeness of repeated placements to each other. Robot repeatability figures are usually measured under standardized conditions (for example ISO 9283) and vary by robot and pose.
- **Compliance:** the tool's ability to absorb residual misalignment without damage or jamming.

**Error budget.** For independent random contributions, the combined position uncertainty is:

$$\epsilon_{total} = \sqrt{\sum_i \epsilon_i^2}$$

Use worst-case summation for fits where failure is unacceptable:

$$\epsilon_{wc} = \sum_i |\epsilon_i|$$

**Insertion clearance condition.** For a pin of diameter $d_p$ inserted into a hole of diameter $d_h$, with a combined lateral misalignment $\epsilon$, a simple geometric condition for insertion without lead-in assistance is:

$$d_h - d_p \;\geq\; 2\,\epsilon$$

When this fails, a **chamfer or lead-in** and **lateral compliance** extend the capture range. With a chamfer of width $c$ per side, a first-pass capture condition is:

$$\epsilon \;\leq\; \frac{d_h - d_p}{2} + c$$

(Real insertion also depends on tilt angle, friction, and pin stiffness.)

**Jamming and wedging.** For a rigid peg-in-hole insertion with friction coefficient $\mu$, there is a geometric limit on the ratio of insertion depth to clearance beyond which tilted insertion wedges. A commonly used approximation is that jamming risk rises when the tilt angle $\theta$ exceeds roughly $\mu$ times a function of the clearance ratio, so compliance (a remote center compliance device or force-controlled strategy) and a lead-in are used to keep the pin aligned with the hole axis. [Inference: exact jamming limits depend on geometry and friction and should be determined by test.]

**Compliance stiffness.** For a compliance element of lateral stiffness $k_c$ and a residual misalignment $\epsilon$, the lateral force on the pin and board during insertion is approximately:

$$F_{lat} \approx k_c \, \epsilon$$

Choose $k_c$ low enough that $F_{lat}$ stays well below the force that damages the pad, hole plating, or component lead, and high enough that the tool holds position against process forces.

### Case Study 1: Odd-Form Through-Hole Insertion with a Compliant Gripper

#### Context and requirements

*Illustrative scenario:* a robot cell inserts connectors, relays, and electrolytic capacitors into boards after SMT reflow. Component types number about 40. Lead pitch ranges from 2.54 mm to 5.0 mm. Boards are held in a pallet with tooling pins. A small 6-axis robot (5 kg payload class) is used. Target cycle is 4 s per component; target insertion success of at least 99.8% at first attempt.

**Requirements**

- Grip each component without damaging the body or bending leads.
- Align leads to holes using vision and mechanical lead-in.
- Limit insertion force to avoid damaging pads and board.
- ESD-safe materials on every contact surface.
- Detect missing component, misaligned leads, and failed insertion.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Rigid parallel gripper with vision-guided alignment | Simple; relies on very good alignment; no tolerance for lead variation |
| B | Parallel gripper with lateral compliance (floating mount) and chamfered guide cones | Absorbs misalignment; slight increase in mass and length |
| C | Dedicated insertion head per component family | Optimal per part; many tools and changeovers |
| D | Force-controlled search insertion (spiral search) with a compliant gripper | Tolerates larger misalignment; longer cycle time on failure |

Option B with a force-limited retry (a short spiral search from Option D) was selected after a weighted matrix.

#### Design and quantified checks

**Tolerance chain.** Illustrative contributions in millimeters at the insertion point:

| Contribution | Value (mm) |
| --- | --- |
| Robot repeatability at the pose | 0.03 |
| Board location in pallet (pin clearance) | 0.10 |
| Vision-measured hole position uncertainty | 0.04 |
| Lead position offset relative to component body | 0.15 |
| Component position in the gripper | 0.10 |
| TCP calibration uncertainty | 0.05 |

Combined, assuming independent errors:

$$\epsilon_{total} = \sqrt{0.03^2 + 0.10^2 + 0.04^2 + 0.15^2 + 0.10^2 + 0.05^2}$$



$$= \sqrt{0.0009 + 0.0100 + 0.0016 + 0.0225 + 0.0100 + 0.0025} = \sqrt{0.0475} \approx 0.218 \text{ mm}$$

**Clearance check.** A representative pin of 0.8 mm diameter into a plated hole of 1.1 mm diameter has a nominal clearance:

$$\frac{d_h - d_p}{2} = \frac{1.1 - 0.8}{2} = 0.15 \text{ mm per side}$$

The combined uncertainty of about 0.22 mm exceeds this clearance, so insertion without assistance would fail often. The tool adds a lead-in on the board side through the pallet design, and chamfered guide cones around the leads on the gripper side with a capture width of $c = 0.30$ mm per side:

$$\epsilon_{capture} = 0.15 + 0.30 = 0.45 \text{ mm}$$

Compared with 0.22 mm combined uncertainty (and a worst-case sum of 0.47 mm), the capture range covers the statistical case with margin, while the worst-case sum is marginal. This justified the compliant mount and the force-limited retry.

**Compliance sizing.** Floating mount with lateral stiffness $k_c = 0.8$ N/mm. For a residual misalignment of 0.3 mm during capture:

$$F_{lat} \approx 0.8 \times 0.3 = 0.24 \text{ N}$$

This is small compared with the pin's buckling and the pad damage thresholds, which the team determined by test [Unverified: thresholds depend on the component and board design]. The mount includes a centering spring so that the gripper returns to center after release, with a known home position for the TCP.

**Insertion force.** Interference and friction produce an insertion force that is monitored. A force sensor or the gripper's motor current/pressure signal monitors the profile. The expected shape is a rising force as the leads enter, followed by a plateau and a final rise as the component seats against the board.

**Gripper contact.** ESD-safe polyurethane pads on aluminum fingers, with the finger geometry matching the component body and avoiding contact with leads. Grip force was kept low (about 3 to 5 N per finger for a 20 g capacitor) to avoid cracking plastic bodies, based on trials.

**Mass.** Gripper 0.35 kg, floating mount 0.15 kg, force sensor 0.10 kg, vision camera bracket 0.20 kg, adapter and cabling 0.15 kg, and component 0.03 kg:

$$m_{tot} = 0.35 + 0.15 + 0.10 + 0.20 + 0.15 + 0.03 = 0.98 \text{ kg}$$

This is well under the 5 kg payload class, so mass was not limiting. Accuracy and vibration after fast moves were the limiting issues.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| 5,000 insertions across 40 component types, first attempt | 99.6% success |
| After one force-limited retry | 99.93% success |
| Pad or board damage inspections (microscope, sample of 200) | No damage found at the project's acceptance level |
| ESD surface resistance checks | Within the specified range at all contact surfaces |
| Mean cycle time | 4.3 s per component (including retries) |

**Lessons learned**

- The tolerance chain was dominated by the component's lead offset relative to its body, not by robot accuracy. Measuring the real component variation early shaped the tool design.
- A lead-in and compliance extended the capture range far more cheaply than improving robot accuracy.
- A force profile check detected bent leads before they caused downstream defects.
- First-attempt success was just below the 99.8% target. The team accepted the retry policy and recorded the gap, with a trigger to re-evaluate if retry frequency increased.

### Case Study 2: Automated Screwdriving with Torque-Angle Monitoring

#### Context and requirements

*Illustrative scenario:* a cell fastens heat sinks and shields onto circuit boards with M2.5 and M3 screws. Each module has six to eight screws. Target cycle is 2.5 s per screw including move time. A small 4-axis SCARA robot is used with an end-effector screwdriver.

**Requirements**

- Torque accuracy within the screw specification (for example target torque with a tolerance band).
- Detect cross-threading, missing screw, stripped thread, and floating screw.
- Provide screws reliably: feeder or tape-and-reel presentation to a vacuum bit.
- No metallic debris on the board.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Screw feeder with blow-feed to the bit | Fast; tube blockages and variable arrival; screws can bounce |
| B | Vacuum-pickup bit taking screws from a presenter (pick-and-drive) | Reliable screw presentation; slower per screw |
| C | Screw feeding by strip or cartridge | Predictable; costly consumables; less flexible |
| D | Manual screwdriving with robot assistance | Low capital; high labor |

Option B was chosen because blow-feed variability caused unacceptable screw loss in trials.

#### Design and quantified checks

**Screw presentation and pick.** The bit has a vacuum channel. The vacuum holding force on an M2.5 screw head is small, so the check compares it with the screw weight and with dynamic loading. For a 0.5 g screw (mass $m = 5\times 10^{-4}$ kg) under $a = 10$ m/s²:

$$F_{load} = m(g + a) = 5\times 10^{-4} \times 19.81 \approx 0.0099 \text{ N}$$

A vacuum differential of $\Delta p = 40$ kPa acting on an effective area of $A = 4\times 10^{-6}$ m² (about 2.3 mm diameter) gives:

$$F_{vac} = \Delta p \, A = 40{,}000 \times 4\times 10^{-6} = 0.16 \text{ N}$$

The ratio is about 16 times the load, which is adequate for the screw's weight but not for the reaction force from a misaligned screw tip hitting the hole edge. The bit has a magnetic-assist or a mechanical retention feature in the head recess [Inference: effective retention depends on screw and bit geometry and was verified by drop and misfeed trials].

**Torque-angle monitoring.** A good fastening shows a characteristic torque-versus-angle curve: low run-down torque, a sharp rise at head contact, and a final torque value at seating. Failures show different shapes:

| Failure | Curve signature |
| --- | --- |
| Cross-threading | High run-down torque early with little angle progression |
| Stripped thread | Torque rises and then falls without reaching target |
| Missing or floating screw | No torque rise within the expected angle window |
| Short screw or missing washer | Torque reaches target at an angle outside the expected range |

The controller compares measured torque and angle with windows set from good-fastening data. A seating torque target $T_t$ with a tolerance $\pm\Delta T$ and an angle window $[\theta_{min}, \theta_{max}]$ define pass or fail.

**Axial compliance.** The screwdriver is mounted with an axial compliance stroke (a spring-loaded sleeve) so that the bit follows the screw as it advances, and an applied preload force is set to avoid cam-out. Preload force $F_p$ is set so the bit stays engaged without pressing the board excessively. For an M2.5 screw, a preload in the range of a few newtons is typical [Unverified: confirm the screw and driver supplier recommendations].

**Torque to clamp-load relation.** The relation between tightening torque $T$ and clamp load $F_c$ is approximately:

$$T \approx K \, d \, F_c$$

with $d$ the nominal diameter and $K$ the nut factor (a function of thread and head friction, commonly about 0.2 for dry steel, with large scatter). Because $K$ varies with lubrication, plating, and surface finish, the clamp load from a given torque can vary by tens of percent. For electronics enclosures with plastic bosses, torque limits are set by the boss material and not by the screw, and test data on the actual part sets the window.

**ESD and debris.** The bit and vacuum filter prevent metal chips reaching the board; the bit tip wear is monitored by counting fastenings and inspecting at a set interval. A grounding path through the driver and a dissipative nose cone protect against ESD where the nose contacts the board.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| 10,000 screws, torque-angle monitoring | 3 flagged as cross-threaded, all confirmed on inspection |
| Seeded failure detection (25 seeded defects of each type) | 96% detection of cross-thread and stripped-thread seeds; 100% of missing screws |
| Cycle time | 2.6 s per screw, within 4% of target |
| Screw loss events (dropped screws) | 4 per 10,000 screws, below the project limit |

**Lessons learned**

- Pick-and-drive trades a little time for much better presentation reliability than blow-feed.
- Torque alone is a weak quality signal; **torque versus angle** detects most defects.
- Torque-to-clamp-load conversion is uncertain, so process windows come from tests on the real part.
- Seeded-defect tests are the way to quantify detection capability.

### Case Study 3: Conformal Coating and Adhesive Dispensing with Viscosity Drift

#### Context and requirements

*Illustrative scenario:* a robot applies a conformal coating (thin protective polymer) to boards and dispenses a structural or thermal adhesive on selected components. Needle and jet dispensers are used on a 3-axis or 6-axis robot. Coating thickness and adhesive bead volume are controlled.

**Requirements**

- Coat selected regions and keep connectors, test points, and keep-out zones free of coating.
- Bead volume repeatability appropriate for the adhesive function.
- Handle viscosity drift with temperature and pot life.
- Avoid contamination of other tools and of boards before cure.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Needle dispensing with time-pressure control | Simple; drift with viscosity and level in the cartridge |
| B | Volumetric (positive displacement) dispensing (auger or piston) | Better volume control; more complex |
| C | Jet dispensing (non-contact) | Fast; good for small dots; sensitive to fluid properties |
| D | Spray coating for conformal coating with masking via robot paths | Good coverage; overspray control needed |

A volumetric dispenser (B) was chosen for adhesives, and a spray valve with controlled paths (D) for conformal coating.

#### Design and quantified checks

**Flow model for time-pressure dispensing.** For a Newtonian fluid of viscosity $\eta$ through a needle of inner radius $r$ and length $L$ at pressure drop $\Delta P$, the volumetric flow rate (Hagen-Poiseuille) is:

$$Q = \frac{\pi r^4 \Delta P}{8 \eta L}$$

Real adhesives are often non-Newtonian (shear-thinning or thixotropic), so this relation gives only trends. It shows that flow depends strongly on needle radius ($r^4$) and inversely on viscosity. A 10% change in needle radius changes flow by about 46% ($1.1^4 \approx 1.46$), which is why needle wear or blockage matters.

**Viscosity drift.** Viscosity of many adhesives changes with temperature and with time (pot life). If viscosity rises by 20%, time-pressure dispensing at fixed pressure and time reduces dispensed volume by roughly 17% (1/1.2) as a first-order estimate [Inference: non-Newtonian behavior changes the magnitude]. Positive displacement dispensing controls volume more directly because the delivered volume is set by the pump geometry and stroke rather than by pressure and time.

**Bead volume and path.** For a bead of cross-sectional area $A_b$ dispensed at robot travel speed $v$, the volumetric flow required is:

$$Q_{req} = A_b \, v$$

For example, an adhesive bead of 0.8 mm diameter (cross-section about $0.50$ mm²) at $v = 60$ mm/s requires:

$$Q_{req} = 0.50 \times 60 = 30 \text{ mm}^3/\text{s}$$

The controller synchronizes dispenser flow with robot speed so that corners and speed changes do not cause thick or thin bead sections. Dispenser start and stop delays (lag between command and flow) are compensated by lead and lag times tuned on the real fluid.

**Conformal coating masking and keep-out.** Keep-out zones around connectors are enforced by the robot path and by valve on/off timing, with margins for spray pattern width. A vision system checks keep-out zones before coating, and an inspection step (UV tracer under ultraviolet light, where the coating includes a tracer) confirms coverage afterward.

**Contamination and maintenance.** Nozzles clog as materials cure. The tool includes a nozzle cleaning or purge station and a defined purge routine at the start of production and after idle periods longer than the pot life limit. Dispensing tools are kept separate from handling grippers, or the handling grippers are shielded, to avoid adhesive on gripper surfaces.

**TCP and needle alignment.** The needle tip is the TCP. A needle-height and XY calibration (with a laser or camera) is performed after each needle change. Needle position error of 0.1 mm at the board translates directly to bead position error.

**Dispense height.** For contact dispensing, the gap between needle tip and board determines bead shape. A gap of roughly one half to one needle inner diameter is a common starting point [Inference: depends on fluid and process], and a height sensor (laser or contact) compensates for board warpage.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| Bead volume measured by weighing 100 dots (mass converted to volume with density) | Coefficient of variation within the project limit with volumetric dispensing; larger with time-pressure |
| Bead position accuracy, 200 boards | Within ±0.15 mm |
| Coating keep-out violations in a 1,000-board run | 2, both traced to a clogged nozzle spray pattern |
| Pot-life exceedance events | None, due to timer interlock |

**Lessons learned**

- Time-pressure dispensing is sensitive to viscosity and needle condition, so positive displacement or closed-loop control reduces drift.
- Flow and travel speed must be synchronized, and start-stop lag needs to be tuned on the real fluid.
- Needle replacement requires recalibration of the TCP.
- Process interlocks (pot life timer, purge cycle) are part of the tool's control design.

### Case Study 4: Board Handling and Test Loading with Edge Gripping

#### Context and requirements

*Illustrative scenario:* a cell moves populated boards between conveyors, buffer pallets, and a functional tester. Boards are 100 × 80 mm to 250 × 200 mm, 0.8 to 2.0 mm thick, with components on both sides and keep-out edges of 3 mm. Boards may be slightly warped. Target cycle is 6 s per board.

**Requirements**

- Handle boards without touching components or the active area.
- ESD-safe.
- Accommodate board sizes and warpage.
- Place the board into a tester fixture with contact pin alignment of ±0.15 mm.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Vacuum plate on the board top surface | Not possible on populated boards; high component risk |
| B | Edge gripper with two fixed fingers and one adjustable | Contacts only the keep-out edge; needs good edge definition |
| C | Edge gripper with adjustable width by servo or pneumatic slide | Handles different board sizes without changeover |
| D | Gripper plus pallet carrier (board stays on a carrier) | Robot handles the carrier; simpler gripper; extra carrier cost |

Option C was selected for flexible sizes, and Option D is used for fragile boards.

#### Design and quantified checks

**Edge contact and keep-out.** The finger contact depth must not exceed the keep-out width. With a 3 mm keep-out and finger engagement of 1.5 mm, the margin is 1.5 mm. Positional uncertainty of the gripper relative to the board (from the board position at pickup and the finger travel resolution) must be less than this margin.

$$\epsilon_{pick} \leq 1.5 \text{ mm} - \text{safety allowance}$$

**Holding the board by friction.** For a 250 × 200 mm board with a mass of $m = 0.18$ kg held by two edge contacts with friction coefficient $\mu = 0.5$ (dissipative polymer pads on solder mask), peak acceleration $a = 6$ m/s², and safety factor $S = 3$:

$$F_g = \frac{m (g + a) S}{\mu\, n} = \frac{0.18 \times 15.81 \times 3}{0.5 \times 2} \approx 8.5 \text{ N per contact}$$

For a thin board, the clamping force can bend the board along its width if the contact is at the center of the edge. The check is the elastic buckling or deflection of the board under in-plane compression. For a simply supported plate or beam of length $L_b$ with flexural rigidity $EI$, the Euler buckling load is:

$$P_{cr} = \frac{\pi^2 E I}{L_b^2}$$

For a 1.6 mm FR-4 board strip of width $w = 200$ mm, with $E \approx 20$ GPa [Unverified: FR-4 modulus varies by grade and direction, and by copper content], the second moment of area is $I = w t^3 /12 = 0.2 \times (0.0016)^3 / 12 \approx 6.8\times 10^{-11}$ m⁴. With a span $L_b = 0.25$ m:

$$P_{cr} = \frac{\pi^2 \times 20\times 10^{9} \times 6.8\times 10^{-11}}{0.25^2} = \frac{13.4}{0.0625} \approx 215 \text{ N}$$

The 8.5 N grip force is about 4% of this critical load, so global buckling is not a concern. Local bending around component mass and solder joint stress at the board edge is more relevant. Maximum board strain limits are specified by component manufacturers (for example, for ceramic capacitors) and by the IPC-9704 strain-gauge guideline for assessing board strain during assembly and test [Unverified: confirm the guideline applicable to your components]. The team measured board strain with strain gauges during handling and tester insertion.

**Warpage.** Boards that are warped by a few tenths of a millimeter do not sit flat in a tester. The tester fixture uses guide pins, and the gripper adds a compliant mount in the vertical axis to allow the board to seat against the fixture. A vertical compliance of a few millimeters with a controlled preload allows the pins to guide the board.

**Tester contact alignment.** Spring-loaded test probes have a limited capture range. Alignment is by tooling holes in the board and tester pins. The error budget:

| Contribution | Value (mm) |
| --- | --- |
| Robot repeatability | 0.03 |
| Board position in the gripper | 0.10 |
| Tooling hole to pin clearance | 0.08 |
| Tester fixture position | 0.05 |

$$\epsilon_{total} = \sqrt{0.03^2 + 0.10^2 + 0.08^2 + 0.05^2} = \sqrt{0.0009 + 0.0100 + 0.0064 + 0.0025} = \sqrt{0.0198} \approx 0.141 \text{ mm}$$

This is within the ±0.15 mm requirement but with little margin, so the pin-guided seating (where the pins correct the residual error) is the main protection and the stated total applies before pin capture.

**ESD.** Pads are dissipative polymer; the gripper is grounded and has a path to the robot structure that is checked by a resistance measurement. An ionizer bar at the pick and place points handles any residual charge on the board or the tester.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| Handling 20,000 boards, mixed sizes | No component damage events attributed to the gripper |
| Board strain measurement during pick and place (strain gauge) | Below the component supplier's strain limits at all measured locations |
| Tester insertion success, first attempt | 99.9% |
| Cycle time | 5.8 s per board |
| ESD surface resistance checks | Within specification |

**Lessons learned**

- Edge gripping needs a defined keep-out width. Measure the real board edge position tolerance before choosing finger engagement.
- Board strain is the quantity to verify for gripping and tester insertion; strain gauges give direct evidence.
- Vertical compliance at the tester interface allows pin guidance to correct residual error.
- Pallet carriers move risk from the gripper to the carrier design, and suit fragile or irregular boards.

### Case Study 5: Flexible Cable and Board-to-Board Connector Mating

#### Context and requirements

*Illustrative scenario:* a robot mates a flexible printed circuit (FPC) into a zero-insertion-force (ZIF) connector on a module. The FPC is thin and flexible, with a pitch of 0.5 mm and width of 15 mm. The connector has a flip-type latch that must be opened and closed. The robot is a 4-axis SCARA with a camera.

**Requirements**

- Position the FPC within the connector opening, whose lateral tolerance is a fraction of the contact pitch.
- Open and close the latch without damage.
- Avoid kinking or tearing the FPC.
- Detect partial insertion or skewed insertion.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Manual assembly | Low capital; operator-dependent quality |
| B | Robot with a rigid gripper and vision alignment | Needs high accuracy; sensitive to FPC shape variation |
| C | Robot with a flexible-cable gripper (support plate and vacuum), compliant alignment, and a separate latch actuator | Handles FPC shape variation; multiple actuators |
| D | Dual-robot arrangement | Highest flexibility; high cost |

Option C was selected.

#### Design and quantified checks

**Lateral tolerance.** For a connector with an opening width of 15.3 mm for a 15.0 mm wide FPC (clearance 0.15 mm per side), and contact pitch 0.5 mm, a lateral misalignment greater than about one half pitch would cause contacts to engage the wrong pads. The practical constraint is the FPC edge guide (chamfered entry in the connector). A target lateral uncertainty is below 0.10 mm, giving margin before contact with the entry chamfer.

**Vision-based alignment.** A camera measures the FPC tip position and the connector position, and the robot corrects the target. The measurement uncertainty is the combination of camera resolution, calibration, and feature localization:

$$u_{vision} = \sqrt{u_{res}^2 + u_{cal}^2 + u_{loc}^2}$$

For $u_{res} = 0.02$ mm (pixel size at working distance), $u_{cal} = 0.03$ mm, and $u_{loc} = 0.03$ mm:

$$u_{vision} = \sqrt{0.0004 + 0.0009 + 0.0009} = \sqrt{0.0022} \approx 0.047 \text{ mm}$$

Added to a robot repeatability of 0.02 mm and an FPC position-in-gripper uncertainty of 0.05 mm:

$$\epsilon_{total} = \sqrt{0.047^2 + 0.02^2 + 0.05^2} = \sqrt{0.0022 + 0.0004 + 0.0025} = \sqrt{0.0051} \approx 0.072 \text{ mm}$$

This is below the 0.10 mm target.

**FPC support.** A thin FPC buckles when pushed from its free end. The tool supports the FPC close to the connector with a flat support plate and light vacuum, so that the insertion force is transmitted through a short unsupported length. Euler buckling of an unsupported strip of length $L_u$ with flexural rigidity $EI$ (pinned ends as a first approximation):

$$P_{cr} = \frac{\pi^2 E I}{L_u^2}$$

Because the critical load scales with $1/L_u^2$, halving the unsupported length quadruples the allowable push force. This supports the design choice to keep the support plate close to the connector entrance.

**Latch handling.** A separate small actuator or a tool finger opens the latch (flip actuator), the FPC is inserted, and the latch is closed by a finger sweep with limited force. Latch forces are low (typically sub-newton to a few newtons [Unverified: depends on the connector]), so a force limit and a position window protect the latch. The tool controller checks that the latch has reached the fully open or closed position by position and force signature.

**Insertion verification.** After insertion, a camera or an electrical continuity test checks that the FPC is fully seated. A camera image of the FPC's alignment marks relative to the connector edge indicates skew. Continuity checks on test pads confirm contact for all conductors.

**ESD.** FPC and connector are ESD-sensitive. The gripper and support plate use dissipative materials; an ionizer is positioned over the working zone.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| 3,000 mating cycles on sample modules | 99.7% fully seated on first attempt |
| Seeded skew and partial-insertion detection | 98% detected by the vision check |
| FPC damage inspection (microscope, 100 samples) | No cracks or kinks at the project's acceptance level |
| Latch damage events | 0 in 3,000 cycles |
| Mean cycle time | 7.5 s per mating |

**Lessons learned**

- A short unsupported FPC length improves insertion reliability much more than increasing pushing force.
- Vision-guided correction at the target pose lets the system tolerate FPC shape variation.
- The latch is a delicate element; force-limited actuation and position verification prevent damage.
- Post-insertion verification (vision plus continuity) catches defects before they reach test.

### Case Study 6: Multi-Function Tool for Screwdriving and Dispensing on a Single Robot

#### Context and requirements

*Illustrative scenario:* a compact assembly cell with a single SCARA robot must dispense thermal gap filler and drive screws onto a power module. The team considered a combined end-effector with a screwdriver and a dispenser to avoid a tool changer and a second robot.

**Requirements**

- Dispense a bead of gap filler and then fasten a heat sink within the material's working time.
- Prevent gap filler from contaminating the screw bit and the vacuum channel.
- Remain within the robot's payload and the SCARA Z-axis inertia limits.
- Keep cycle time within the target.

#### Options considered

| Option | Description | Assessment |
| --- | --- | --- |
| A | Combined tool: dispenser and screwdriver side by side | One robot, no changeover; mass and offset; contamination risk |
| B | Tool changer with dispenser and screwdriver tools | Isolated tools; change time and cost |
| C | Two robots | No changeover; cost and floor space |
| D | Two stations: dispensing at one station, fastening at the next | Decoupled; adds a transfer step |

#### Quantified checks that drove the decision

**Mass and inertia.** The screwdriver with feeder interface at 1.1 kg, the dispenser with cartridge at 0.9 kg, a bracket at 0.3 kg, and the adapter at 0.2 kg gave a total of 2.5 kg, with the dispenser offset 60 mm from the screwdriver axis. For a SCARA robot, the inertia about the vertical axis of the fourth joint (and of the whole arm) matters, as well as the Z-axis payload. The tool inertia about the flange axis:

$$I_{tot} = \sum_i \left(I_i + m_i d_i^2\right)$$

With the screwdriver on the axis ($d = 0$, own inertia neglected at $1.0\times 10^{-3}$ kg·m²) and the dispenser plus bracket (1.2 kg) at $d = 0.06$ m:

$$I_{tot} \approx 1.0\times 10^{-3} + 1.2 \times 0.06^2 + (\text{small terms}) = 1.0\times 10^{-3} + 4.3\times 10^{-3} \approx 5.3\times 10^{-3} \text{ kg·m}^2$$

Compared with the SCARA's rated allowable load inertia (manufacturer data; limits vary by model), the value was within limits but the offset dispenser dominated the inertia. The team estimated that the added inertia would lengthen the rotation settle time and reduce the allowable acceleration of the fourth axis, which affects cycle time.

**Working time of the gap filler.** Let $t_{work}$ be the gap filler's working time (time during which the material can be compressed without damage). The sequence time from the start of dispensing to the completion of fastening is approximately:

$$t_{seq} = t_{disp} + t_{move} + t_{fasten}$$

For $t_{disp} = 10$ s, $t_{move} = 2$ s, and $t_{fasten} = 12$ s for four screws: $t_{seq} = 24$ s. The material's working time is 30 s from the supplier's datasheet, so the combined tool has a 6 s margin. The single-tool design cannot dispense on the next module in parallel with fastening, since only one function operates at a time. This costs throughput compared with a two-station design in which the next module's dispensing overlaps fastening.

**Contamination.** Gap filler is abrasive and can contain ceramic filler particles that wear the screw bit and the vacuum channel. If a bead drips or a nozzle wipes onto a screw presenter, failures follow. The combined tool places the dispenser nozzle within a few centimeters of the bit, so purge and drip control must be perfect or contamination reaches the screw presenter.

**Throughput.** Two-station layout throughput (pipeline) is limited by the slower station, here the fastening at 12 s per module plus load and unload time, while the combined tool has a cycle limited by the sum of both operations:

$$t_{cycle}^{combined} \approx t_{disp} + t_{move} + t_{fasten} + t_{load} = 24 + 4 = 28 \text{ s}$$



$$t_{cycle}^{pipeline} \approx \max(t_{disp}, t_{fasten}) + t_{transfer} = 12 + 3 = 15 \text{ s}$$

In this illustrative case the pipeline roughly halves the cycle time, at the cost of a second robot or station.

**Decision.** The team rejected the combined tool for the high-volume line (Option D selected) and kept a combined tool only for a low-volume variant line where throughput was not critical and floor space was constrained. This is another example in which **function integration was rejected after a quantified check**.

#### Verification and results (illustrative)

| Test | Result |
| --- | --- |
| Two-station line, module cycle | 15.8 s |
| Combined tool, low-volume line | 28.5 s |
| Contamination events (screw presenter) in combined-tool trial | 6 in 1,000 modules, requiring cleaning |
| Contamination events, two-station line | 0 in 1,000 modules |

**Lessons learned**

- Integration of functions saves equipment but serializes process steps; throughput must be compared with a pipelined alternative.
- Offset tools add inertia that limits acceleration on SCARA and other small robots even when payload is far from the limit.
- Material working time (a process constraint) should be a knock-out criterion in the decision.
- Contamination between processes is a recurring reason to separate tools.

### Comparative Summary of the Case Studies

| Case | Key tooling decision | Dominant constraint | Outcome |
| --- | --- | --- | --- |
| 1. Odd-form THT insertion | Compliant gripper with lead-in cones and force-limited retry | Tolerance chain from lead offset | 99.93% success with one retry; 4.3 s mean cycle |
| 2. Screwdriving | Pick-and-drive with torque-angle monitoring | Screw presentation, defect detection | 96% detection of cross-thread and strip seeds; 2.6 s per screw |
| 3. Dispensing and coating | Volumetric dispenser; spray valve with keep-out | Viscosity drift, nozzle clogging | ±0.15 mm bead position; interlocks for pot life |
| 4. Board handling and test loading | Adjustable edge gripper with vertical compliance | Board strain, ESD, tester alignment | 99.9% first-attempt tester insertion |
| 5. FPC and connector mating | Supported FPC gripper with vision and latch actuator | FPC buckling, latch fragility | 99.7% first-attempt seating |
| 6. Combined screw and dispense tool | Rejected for high volume; two-station pipeline | Serialization, inertia, contamination | 15.8 s versus 28.5 s cycle |

### Cross-Case Design Patterns

**(svg_diagram) Recurring trade-offs across electronics assembly cases**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Recurring Trade-offs across Electronics Assembly Cases (svg_diagram)</title>
<rect width="780" height="380" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Recurring Trade-offs across Electronics Assembly Cases (svg_diagram)</text>
<rect x="290" y="150" width="200" height="80" rx="6" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="390" y="182" text-anchor="middle" font-weight="bold" fill="#111111">Electronics assembly</text>
<text x="390" y="202" text-anchor="middle" font-weight="bold" fill="#111111">tooling design</text>
<rect x="30" y="60" width="200" height="60" rx="4" fill="#e8f0fe" stroke="#333333" />
<text x="130" y="86" text-anchor="middle" fill="#111111">Tolerance chain and</text>
<text x="130" y="104" text-anchor="middle" fill="#111111">capture range</text>
<rect x="550" y="60" width="200" height="60" rx="4" fill="#e8f0fe" stroke="#333333" />
<text x="650" y="86" text-anchor="middle" fill="#111111">Compliance versus</text>
<text x="650" y="104" text-anchor="middle" fill="#111111">positioning stiffness</text>
<rect x="30" y="260" width="200" height="60" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="130" y="286" text-anchor="middle" fill="#111111">ESD, cleanliness,</text>
<text x="130" y="304" text-anchor="middle" fill="#111111">contamination control</text>
<rect x="550" y="260" width="200" height="60" rx="4" fill="#e6f4ea" stroke="#333333" />
<text x="650" y="286" text-anchor="middle" fill="#111111">Process monitoring:</text>
<text x="650" y="304" text-anchor="middle" fill="#111111">force, torque, vision</text>
<rect x="290" y="300" width="200" height="50" rx="4" fill="#f3f3f3" stroke="#333333" />
<text x="390" y="322" text-anchor="middle" fill="#111111">Integration versus</text>
<text x="390" y="340" text-anchor="middle" fill="#111111">separation of functions</text>
<line x1="230" y1="100" x2="290" y2="165" stroke="#333333" marker-end="url(#arrE)" />
<line x1="550" y1="100" x2="490" y2="165" stroke="#333333" marker-end="url(#arrE)" />
<line x1="230" y1="280" x2="290" y2="215" stroke="#333333" marker-end="url(#arrE)" />
<line x1="550" y1="280" x2="490" y2="215" stroke="#333333" marker-end="url(#arrE)" />
<line x1="390" y1="300" x2="390" y2="230" stroke="#333333" marker-end="url(#arrE)" />
</svg>

**Pattern 1: Tolerance chain first.** Build the error budget with *measured* component variation (lead offset, board position, connector tolerance). The dominant term is rarely robot repeatability.

**Pattern 2: Extend capture range cheaply.** Chamfers, lead-in cones, guide pins, and lateral compliance are cheaper and more robust than improving robot accuracy.

**Pattern 3: Monitor the process signature.** Insertion force profile, torque-versus-angle curves, vacuum pressure, vision checks, and continuity tests detect defects at the moment they occur.

**Pattern 4: ESD is a design requirement.** Material choice, grounding path, and ionization are specified and verified by measurement on every contact surface.

**Pattern 5: Limit board and component stress.** Measure board strain during handling and test insertion, and keep contact on keep-out edges.

**Pattern 6: Control the consumable.** Needles, bits, nozzles, probes, and pads wear or clog. Define replacement intervals, recalibration of the TCP, and purge cycles.

**Pattern 7: Question integration.** Combined tools save equipment but serialize steps, add offset inertia, and mix contamination. Compare with pipelined alternatives using cycle-time models.

**Pattern 8: Measure detection capability.** Seeded-defect tests quantify how well the monitoring catches faults, instead of assuming it works.

**Pattern 9: Light payload does not mean easy.** Small robots have inertia and accuracy limits; offset masses and cable dress affect settle time and repeatability.

### Common Failure Modes and Mitigations

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Bent or missed pin on insertion | Lead offset beyond capture range, jamming | Lead-in, compliance, force profile monitoring, retry with search |
| Cross-threaded or stripped screw | Misalignment, wrong preload, worn bit | Axial compliance, torque-angle windows, bit wear tracking |
| Screw loss or presentation failure | Blow-feed variability, weak vacuum retention | Pick-and-drive, bit retention features, presenter sensing |
| Dispensing volume drift | Viscosity change, needle wear, clogging | Volumetric dispensing, temperature control, purge and replacement schedule |
| Coating on keep-out areas | Spray pattern variation, path error | Vision checks, margins, nozzle maintenance, UV tracer inspection |
| Board damage or latent component cracks | Excessive board strain during grip or test insertion | Edge contact only, strain gauge validation, vertical compliance |
| ESD damage | Insulating contact materials, no grounding, tribocharging | Dissipative materials, grounding verification, ionizers |
| FPC kink or tear | Excess unsupported length, high insertion force | Support plate near connector, force limits, vision verification |
| Latch breakage | Excess actuation force, misalignment | Force and position limits, latch state verification |
| TCP drift or error | Needle or bit change, collision, loose mount | Reference targets, scheduled checks, recalibration after changes |
| Contamination between processes | Adhesive or flux on gripper or optics | Separate tools or stations, purge, shielding, cleaning schedule |
| Cable fatigue | Wrist motion, small bend radii | Dress pack design, motion tests, scheduled replacement |

### Safety and Compliance Considerations

- Electronics assembly cells are subject to the machinery and robot safety standards applicable to the installation. Examples commonly consulted include ISO 10218-1 and ISO 10218-2 for industrial robots and systems, ISO 13849-1 for safety-related control performance, ISO 4414 for pneumatic fluid power, and ISO 11593 for end-effector exchange systems. [Unverified: confirm current editions and clauses for the installation and region.]
- For collaborative applications with small robots, tool geometry (sharp needles, bits, soldering tips), force and pressure limits, and pinch points need explicit treatment in the risk assessment.
- Soldering tools and heated nozzles present burn and fume hazards; provide guards, extraction, and lockout during maintenance.
- Adhesives, coatings, solvents, and fluxes involve chemical exposure controls and ventilation. Follow the supplier's safety data sheets.
- UV curing and UV inspection lamps require eye and skin protection and enclosures in line with applicable requirements.
- Dispensing pressure vessels and pneumatic circuits follow pressure safety requirements.
- ESD control programs follow the applicable standard and are audited periodically.
- The integrator or operator is generally responsible for the system-level risk assessment, including tooling. Responsibilities and regulations vary by jurisdiction.

### Example: Case Record Template (YAML)

```yaml
case_study:
  id: CS-ELEC-001
  title: "Odd-form through-hole insertion with compliant gripper"
  process: tht_insertion
  robot_class: "5 kg payload class"   # placeholder, use actual model
  context:
    component_types: 40
    lead_pitch_mm: [2.54, 5.0]
    target_cycle_s: 4.0
    target_first_attempt_success: 0.998
  requirements:
    - "ESD-safe contact materials"
    - "Limit insertion force to protect pads"
    - "Detect missing component and misaligned leads"
  options:
    - {id: A, summary: "Rigid gripper with vision", outcome: rejected, reason: "tolerance chain exceeds clearance"}
    - {id: B, summary: "Compliant gripper with lead-in cones and force-limited retry", outcome: selected}
    - {id: C, summary: "Dedicated head per component family", outcome: rejected, reason: "changeover burden"}
  key_checks:
    combined_uncertainty_mm: 0.218
    nominal_clearance_per_side_mm: 0.15
    capture_range_mm: 0.45
    compliance_stiffness_n_per_mm: 0.8
    tool_mass_kg: 0.98
  verification:
    - {test: "5000 insertions, first attempt", result: "99.6 percent"}
    - {test: "5000 insertions, with one retry", result: "99.93 percent"}
    - {test: "ESD surface resistance", result: pass}
  lessons:
    - "Lead offset relative to body dominated the tolerance chain"
    - "Lead-in and compliance beat accuracy improvements"
  data_status: "illustrative composite, not from a specific factory"
```

### Example: Python Sketch for Tolerance Chain and Capture-Range Screening

This illustrative script combines error contributions by root-sum-square and worst-case, and compares them with the clearance and capture range. It is a first-pass screening aid. Results depend on assumed inputs and must be validated by measurement.

```python
import math


def rss(contributions):
    return math.sqrt(sum(c * c for c in contributions))


def worst_case(contributions):
    return sum(abs(c) for c in contributions)


def capture_range(hole_d, pin_d, chamfer_per_side):
    """Lateral capture range in mm per side."""
    return (hole_d - pin_d) / 2.0 + chamfer_per_side


def screw_load_check(mass_kg, accel, dp_pa, area_m2):
    f_load = mass_kg * (9.81 + accel)
    f_vac = dp_pa * area_m2
    return f_load, f_vac, f_vac / f_load


if __name__ == "__main__":
    errors_mm = [0.03, 0.10, 0.04, 0.15, 0.10, 0.05]
    cap = capture_range(hole_d=1.1, pin_d=0.8, chamfer_per_side=0.30)
    print(f"RSS error:        {rss(errors_mm):.3f} mm")
    print(f"Worst-case error: {worst_case(errors_mm):.3f} mm")
    print(f"Capture range:    {cap:.3f} mm per side")
    print("Statistical case captured:", rss(errors_mm) <= cap)
    print("Worst case captured:      ", worst_case(errors_mm) <= cap)

    f_load, f_vac, ratio = screw_load_check(5e-4, 10.0, 40_000.0, 4e-6)
    print(f"Screw load {f_load:.4f} N, vacuum hold {f_vac:.3f} N, ratio {ratio:.1f}")
```

The script treats errors as independent and ignores tilt, friction, and pin stiffness. For a worst-case sum above the capture range, the compliance and retry strategy must be validated by test.

### Case Study Analysis Method

1. **State the context:** component and board types, volumes, robot, environment, and ESD requirements.
2. **List requirements and knock-out criteria:** tolerance targets, process working time, ESD limits, and strain limits.
3. **Document options and the decision basis:** include quantified tolerance chains, cycle-time models, and rejected options with reasons.
4. **Record the dominant error terms:** identify which contribution drives the tolerance chain and whether it was measured or assumed.
5. **Record verification evidence:** sample sizes, seeded-defect tests, and confidence in success-rate claims.
6. **Capture surprises:** assumptions that proved wrong and how they were found.
7. **Extract lessons and rules:** convert them into checklist items and design standards.
8. **Note limits of transfer:** component families, volumes, and environments for which the conclusions hold.

### Case Study Review Checklist

1. Is the tolerance chain built from measured component variation, with the dominant term identified?
2. Is the capture range (lead-in, guide pins, compliance) larger than the combined uncertainty, including a worst-case view?
3. Are insertion force, torque-angle, vacuum, and vision signals monitored with defined windows?
4. Was detection capability quantified with seeded-defect tests?
5. Are all contact surfaces ESD-safe, with grounding verified by measurement?
6. Was board strain measured for gripping and tester insertion, with limits from component data?
7. Were consumables (needles, bits, nozzles, pads, probes) given replacement intervals and recalibration steps?
8. Were process working times (pot life, cure, open time) treated as knock-out criteria?
9. Was integration of functions compared with a pipelined alternative using a cycle-time model?
10. Was inertia, not only payload, checked against the robot's limits, especially for SCARA and small robots?
11. Were contamination paths between processes identified and controlled?
12. Were lessons recorded in a reusable form?

**Conclusion**

Electronics assembly cases show that end-effector design is governed by precision, compliance, and protection more than by payload. Tolerance chains built from measured component variation expose the dominant error terms, and cheap mechanical measures such as lead-ins, guide pins, and lateral compliance extend capture range more effectively than improving robot accuracy. Process monitoring through force profiles, torque-versus-angle curves, vacuum signals, and vision turns silent defects into detectable events, and seeded-defect tests quantify how well that detection works. ESD control, board strain limits, contamination management, and consumable wear shape the details, while quantified comparisons of integrated and pipelined architectures show when combining functions on one tool costs more than it saves. Recording each case in a structured, reusable form turns project experience into design standards.

**Related Topics**

- ESD control programs and ESD-safe tooling materials
- Compliance devices and remote center compliance for insertion
- Torque-angle monitoring and fastening process control
- Dispensing process control and conformal coating inspection
- Board strain measurement and handling guidelines
- Vision-guided alignment and calibration for small-part assembly
- Flexible cable and connector handling
- Multi-function and multi-part tool design
- Case studies in logistics and warehouse picking
- Case studies in automotive body shop tooling
- Safety risk assessment and conformity for robot end-effectors