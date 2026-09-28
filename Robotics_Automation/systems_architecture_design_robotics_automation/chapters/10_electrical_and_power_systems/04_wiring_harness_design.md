## Wiring Harness Design


### Overview and Position in the Electrical Architecture

A wiring harness is the physical realization of a robot's electrical architecture — the organized bundle of conductors, connectors, and protective covering that carries power and signal between every subsystem enumerated in the power budgeting process and implements the voltage rail topology described under power budgeting and energy storage. Where earlier items in this chapter addressed *what* electrical energy is needed and *how* motors convert it to motion, harness design addresses the physical, mechanical, and electromagnetic realities of *getting current and signal from one point to another reliably* across a robot's moving, vibrating, thermally-varying structure. A well-architected power and control system can still fail in the field due to a poorly designed harness — a chafed wire shorting against a chassis edge, a connector working loose under vibration, or a signal wire routed alongside a high-current motor lead — making harness design a distinct engineering discipline rather than an afterthought to component selection.

### Conductor Sizing

#### Ampacity and Wire Gauge Selection

Conductor cross-sectional area (commonly specified in AWG — American Wire Gauge, where a *smaller* AWG number denotes a *larger* conductor) must be sized against the **ampacity** required by each circuit — the maximum current a conductor can carry continuously without exceeding a safe temperature rise, given its insulation rating and installation conditions (bundled with other wires, ambient temperature, enclosed vs. open-air routing). This connects directly to the peak-versus-sustained current distinction established under power budgeting and energy storage: a conductor must be sized against sustained current for thermal/ampacity purposes, while also being checked against peak/transient current for voltage drop and, on the protection side, coordinated with the fusing/circuit protection sized for that same peak current.

| AWG | Nominal Diameter | Typical Robotics Use |
| --- | --- | --- |
| 10–12 | ~2.05–2.6mm | High-current motor/battery leads, main power distribution |
| 14–16 | ~1.3–1.6mm | Moderate-current actuator wiring, secondary power rails |
| 18–20 | ~0.8–1.0mm | Low-current sensor power, small actuator signal |
| 22–26 | ~0.4–0.6mm | Signal/data lines, low-current sensor interfaces |
| 28+ | <0.3mm | Fine-pitch connector wiring, space-constrained internal harnesses |

#### Voltage Drop

Beyond thermal ampacity limits, conductor sizing must also account for **voltage drop** across the wire's resistance, which scales with current, wire length, and inversely with cross-sectional area:

$$V_{drop} = I \times R_{wire} = I \times \rho \times \frac{L}{A}$$

where $\rho$ is the conductor's resistivity, $L$ is length, and $A$ is cross-sectional area. Voltage drop matters architecturally because it directly erodes the voltage actually delivered to a load relative to what the source rail provides — a motor driver or sensor rated for a nominal voltage may underperform or behave unpredictably if a long, undersized power lead drops several percent of that voltage before it reaches the load, an effect that becomes more pronounced at the high peak currents motor drive electronics can demand. [Inference] As a practical design target, keeping voltage drop under roughly 3–5% of nominal rail voltage on any given run is a commonly applied guideline in electrical harness practice, though the acceptable threshold for a specific circuit depends on that load's actual voltage tolerance.

### Connector Selection

#### Connector Types and Selection Criteria

Connectors are frequently the actual failure point in field-deployed robotic harnesses more often than the wire itself, making connector selection a disproportionately important design decision relative to its apparent simplicity. Selection criteria include current/voltage rating with adequate margin, contact resistance and its stability over repeated mating cycles, environmental sealing (IP rating) where the connector is exposed to dust, moisture, or washdown, vibration resistance (locking mechanism, contact retention force), and — often underweighted — **keying** (mechanical features preventing a connector from being mated incorrectly, which is a common and entirely preventable field-failure mode when multiple similar connectors exist in the same harness).

| Connector Category | Typical Application | Key Consideration |
| --- | --- | --- |
| High-current power (e.g., XT, Anderson Powerpole style) | Battery and main power distribution | Current rating margin, mating cycle durability |
| Circular locking (e.g., environmentally sealed circular connectors) | Outdoor/harsh-environment robots, inter-module links | IP rating, vibration/locking security |
| Board-to-wire (JST, Molex, similar) | Sensor and low-current signal connections | Contact retention, correct pitch/keying to prevent misconnection |
| Terminal blocks / ring terminals | Fixed, rarely-disconnected high-current joints | Torque specification, corrosion resistance at the joint |

#### Crimping and Termination Quality

The electrical and mechanical integrity of a wire-to-connector or wire-to-terminal joint depends heavily on correct crimping — using the specified crimp tool and die for a given terminal and wire gauge combination, since an undersized or oversized crimp, or a crimp made with an incorrect tool, produces a joint with elevated resistance (generating heat under load) and reduced mechanical pull-out strength that may not fail immediately but degrades under vibration and thermal cycling over the robot's operational life. Soldering as a supplement to (not replacement for) a mechanical crimp is sometimes used to improve joint reliability, though solder alone without adequate strain relief can create a rigid point that concentrates flex stress at the solder joint's edge, itself a common wire-breakage failure mode.

### Harness Routing and Physical Design

#### Signal Integrity Through Routing

Harness routing must account for electromagnetic coupling between conductors carrying different signal classes, directly connecting to the EMI concerns raised under motor drive electronics: high-current, high-dV/dt motor drive leads are a significant noise source, and routing sensitive analog sensor wiring, encoder signal lines, or communication buses in close parallel proximity to motor leads risks capacitive and inductive coupling that degrades signal quality. Standard mitigation practices include physical separation (routing power and signal harnesses through different paths or channels where the chassis design allows it), using twisted-pair wiring for differential signals (which inherently rejects common-mode noise picked up along the pair's length) and for high-current motor phase leads where feasible, and shielded cable for particularly sensitive or long signal runs, with the shield grounded at a single point (a "single-point ground" for the shield) to avoid creating a ground loop that could itself become a noise path.

```mermaid
graph TB
    subgraph PowerHarness["Power Harness Path (svg_diagram)"]
        Battery["Battery"] --> MainPower["Main Power Distribution (svg_diagram)"]
        MainPower --> MotorDrivers["Motor Driver High-Current Leads (svg_diagram)"]
    end
    subgraph SignalHarness["Signal Harness Path - physically separated (svg_diagram)"]
        Encoders["Encoder Signals - twisted pair (svg_diagram)"] --> Controller["Motion Controller (svg_diagram)"]
        Sensors["Sensor Bus - shielded, single-point ground (svg_diagram)"] --> Compute["Compute Module (svg_diagram)"]
    end
    PowerHarness -.EMI risk if co-routed.-> SignalHarness
```

#### Strain Relief and Flex Life

Any harness segment crossing a moving joint (an articulated arm, a rotating turret, a suspension linkage) must be designed for repeated flexing without conductor fatigue failure — a concern absent in fixed harness runs but critical wherever wiring crosses a robot's degrees of freedom. Design approaches include specifying flex-rated (fine-stranded, rather than solid or coarsely-stranded) conductor construction specifically rated for dynamic/continuous-flex applications, routing through cable carriers (drag chains) that constrain bend radius and prevent the harness from twisting or kinking under repeated motion, and providing strain relief at connector and termination points so that flex stress is absorbed by the cable's designed bend region rather than concentrated at a rigid termination point where fatigue failure is most likely to initiate. Minimum bend radius specifications (typically expressed as a multiple of cable outer diameter) must be respected both in static routing and across the full range of motion the harness will experience in dynamic applications, since routing that violates minimum bend radius accelerates conductor fatigue even in a nominally flex-rated cable.

```mermaid
graph LR
    Fixed["Fixed Base Harness"] --> CableCarrier["Cable Carrier / Drag Chain (svg_diagram)"]
    CableCarrier --> Moving["Harness Segment to Moving Joint (svg_diagram)"]
    Moving --> StrainRelief["Strain-Relieved Termination (svg_diagram)"]
    StrainRelief --> Joint["Joint-Mounted Connector/Component (svg_diagram)"]
```

### Protection and Fault Tolerance

#### Overcurrent Protection Placement

Fusing or circuit-breaker protection, discussed at the system level under power budgeting and energy storage, must be physically placed in the harness architecture close to the power source for each protected branch — a fuse protects the wire and downstream components *between itself and the load*, not the wire between the source and the fuse, meaning a fuse placed far from the battery leaves an unprotected length of wire vulnerable to a short circuit occurring before the protection device. Harness design must therefore explicitly plan protection device placement as part of the routing topology, not treat it as a component selected independently of where wire actually runs.

#### Grounding Architecture

A coherent grounding scheme — commonly a single, well-defined ground reference point (or structured star topology) rather than multiple independent chassis ground points — prevents ground loops, where multiple ground paths with differing potential create unwanted circulating current or noise coupling between subsystems that should be electrically independent. This is architecturally consistent with the rail isolation principles discussed under power budgeting and energy storage: just as sensitive logic rails are isolated from noisy power rails, a harness's ground architecture should prevent a high-current return path (motor ground current) from sharing a conductor segment with a sensitive sensor or logic ground, since the voltage drop along a shared ground conductor under high current directly injects noise into whatever else references that same ground point.

#### Environmental Protection

Harness segments exposed to the robot's operating environment (outdoor deployment, washdown environments, dusty/particulate-heavy settings) require conductor insulation, connector sealing, and cable jacket material selected against the expected environmental exposure — UV resistance for outdoor exposure, chemical resistance where the robot may contact solvents or cleaning agents, and appropriate IP-rated sealing at every connector and cable entry point, since a harness's environmental rating is only as strong as its weakest sealed junction.

### Harness Documentation and Manufacturability

#### Wiring Diagrams and Harness Drawings

A complete harness design is documented through wiring diagrams (schematic representation of electrical connectivity) and harness drawings (physical layout, routing, connector pinouts, wire labeling, and lengths), both necessary for manufacturability, field service, and troubleshooting — a harness that exists only as an as-built physical artifact without corresponding documentation becomes disproportionately costly to diagnose, repair, or replicate later in a program's life. Wire labeling (printed or heat-shrink identifiers at both ends of significant runs) is a comparatively low-cost practice that substantially reduces field troubleshooting time, particularly on harnesses with many visually similar conductors.

#### Design for Assembly and Service

Harness architecture benefits from modularity considerations analogous to the software composability principles discussed under software design patterns for robotics: breaking a harness into discrete, connectorized sub-harnesses (rather than one continuous point-to-point bundle) allows individual sections to be replaced or serviced without full harness replacement, and supports parallel manufacturing/testing of sub-assemblies before final integration — directly trading a small amount of added connector count and cost against significantly improved serviceability and manufacturing flexibility, a trade-off [Inference] generally favoring modularity for any platform expected to see field service or iterative hardware development, though a highly cost- or mass-constrained, low-service-expectation design may reasonably favor fewer connectors and more continuous runs.

**Key Points**

- Conductor sizing must satisfy both thermal ampacity (sustained current) and voltage drop (which erodes delivered voltage over wire length) requirements, not ampacity alone.
- Connectors, not wire, are frequently the actual field-failure point in robotic harnesses — current/voltage margin, environmental sealing, vibration resistance, and mechanical keying against mis-mating are the primary selection criteria.
- Crimp quality (correct tool/die for terminal and gauge) determines long-term joint reliability; a marginal crimp can pass initial testing yet fail under vibration and thermal cycling over time.
- Routing must separate high-current/high-dV/dt power wiring from sensitive signal wiring to avoid EMI coupling, using twisted-pair and single-point-grounded shielding where separation alone is insufficient.
- Harness segments crossing moving joints require flex-rated conductors, cable carriers, and strain relief to avoid fatigue failure — a concern entirely distinct from fixed-run harness design.
- Fuse/protection device placement must be planned as part of harness routing topology, since a fuse only protects the conductor between itself and the load, not the supply-side wire ahead of it.
- Modular, connectorized sub-harness design trades added connector count against significantly improved serviceability and manufacturing flexibility, generally favorable for platforms expecting field service or iteration.

**Next Steps**

- IP-rated connector selection and sealing verification for outdoor/harsh-environment robots
- Cable carrier (drag chain) sizing and bend-radius calculation for articulated joints
- Grounding architecture and star-topology ground plane design
- Harness manufacturing documentation standards and wire labeling conventions
- EMI shielding effectiveness and single-point grounding implementation
- Connector mating-cycle durability testing and field-failure root cause analysis