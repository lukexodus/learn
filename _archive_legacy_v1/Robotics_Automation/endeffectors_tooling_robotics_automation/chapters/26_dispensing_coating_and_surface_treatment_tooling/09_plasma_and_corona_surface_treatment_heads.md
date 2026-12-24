## Plasma and Corona Surface Treatment Heads


### Scope and Role in Robotic Surface Preparation

A plasma or corona surface treatment head is a robot-mounted tool that exposes a surface to an electrical discharge so that it bonds better with adhesives, sealants, paints, inks, and coatings. The tool changes the top few nanometers of the surface and leaves the bulk material and its dimensions unchanged. It is typically used immediately before dispensing, bonding, painting, printing, or overmolding.

Typical effects of the discharge on a surface:

- **Fine cleaning:** removal of thin organic films, residues, and dust, and neutralization of static charge. It does not replace bulk degreasing of heavy oils or mold-release layers.
- **Activation:** introduction of polar functional groups (hydroxyl, carbonyl, carboxyl, and with nitrogen-containing gases, amine or amide groups) that raise surface energy and improve wetting.
- **Micro-etching:** removal of weak surface layers and slight roughening, which increases the effective contact area.
- **Cross-linking:** formation of a stiffer surface layer, mainly with inert gases (the effect is usually called CASING, cross-linking by activated species of inert gases).
- **Thin-film deposition:** with a precursor (for example a silicon-organic compound), the plasma can deposit an adhesion-promoting or barrier layer a few to tens of nanometers thick.

**Tool Center Point (TCP):** the reference point of the tool that the robot controller positions and orients. For a plasma jet it is normally the center of the nozzle exit plane, and for a corona head it is the electrode face center. Standoff is measured from this point to the surface.

**Standoff ($d$):** the distance between the TCP and the treated surface. It strongly affects the effective treatment width and intensity.

**Dose ($D$):** the discharge energy delivered per unit surface area, in J/m². It is the main process variable for comparing treatments at different speeds and powers.

### Surface Science Fundamentals

#### Wetting and Surface Energy

A liquid on a solid forms a contact angle $\theta$ that balances three interfacial tensions (Young's equation):

$$\gamma_{SV} = \gamma_{SL} + \gamma_{LV}\cos\theta$$

where $\gamma_{SV}$ is the solid–vapor surface energy, $\gamma_{SL}$ the solid–liquid interfacial energy, and $\gamma_{LV}$ the liquid surface tension. Low contact angles mean good wetting. The reversible work of adhesion between liquid and solid follows from the Young–Dupré relation:

$$W_a = \gamma_{LV}\left(1 + \cos\theta\right)$$

Surface energy is often split into dispersive and polar parts. The Owens–Wendt model relates measured contact angles of test liquids to these parts:

$$\gamma_{LV}\left(1 + \cos\theta\right) = 2\left(\sqrt{\gamma_S^{d}\gamma_L^{d}} + \sqrt{\gamma_S^{p}\gamma_L^{p}}\right)$$

Plasma and corona treatment mainly increases the polar component $\gamma_S^{p}$ by adding oxygen- or nitrogen-containing groups.

**Wetting tension (dyne level):** a practical measure of surface energy obtained with calibrated test inks or fluids, expressed in mN/m (equivalent to dyn/cm).

#### Typical Starting Surface Energies

| Material | Approximate untreated surface energy (mN/m) | Treatment need |
| --- | --- | --- |
| PTFE and fluoropolymers | about 18 to 20 | Very difficult; special gas mixtures or chemical etching |
| PP, PE, TPO | about 29 to 35 | Almost always requires activation before bonding or painting |
| PS, ABS, PMMA | about 33 to 42 | Often benefits from activation |
| PET, PC, PA, PVC | about 38 to 46 | Improves adhesion consistency and wetting |
| Metals (clean oxide surface) | high when clean (often above 100), but drops quickly with organic contamination | Cleaning and re-oxidation |
| Glass | high when clean | Cleaning and silanol activation |

These are literature-range values and vary with grade, additives, and surface history. A common rule of thumb is that the surface should exceed the coating or adhesive surface tension by a margin, with many solvent-borne systems working from about 38 mN/m and water-borne systems often needing higher values [Inference: the required value depends on the adhesive or coating and must be confirmed by adhesion testing].

Surface energy alone does not guarantee adhesion. Bond strength also depends on chemical compatibility, mechanical interlocking, and the absence of weak boundary layers.

### Discharge Physics and Plasma Types

#### Non-Thermal Plasma

The heads in this topic generate non-thermal (non-equilibrium) plasma at or near atmospheric pressure. Electrons are very energetic while the bulk gas stays close to ambient temperature:

$$T_e \gg T_g$$

The energetic electrons create reactive species (atomic oxygen, hydroxyl radicals, excited nitrogen species, ozone when oxygen is present, and UV photons) without heating the substrate to damaging temperatures. Actual gas and part temperatures depend on power, gas flow, exposure time, and substrate, so they must be measured for sensitive materials.

#### Breakdown and Dielectric Barrier Discharge

The breakdown voltage between electrodes in a gas is described by Paschen's law:

$$V_b = \frac{B\,p\,d_g}{\ln\left(A\,p\,d_g\right) - \ln\left[\ln\left(1 + \frac{1}{\gamma_{se}}\right)\right]}$$

where $p$ is gas pressure, $d_g$ is the gap, $\gamma_{se}$ is the secondary electron emission coefficient, and $A$ and $B$ are gas-dependent constants. For air at atmospheric pressure and gaps around 1 mm, breakdown voltages on the order of several kV are typical, and sharp electrode geometries lower the local breakdown value by field concentration.

A **dielectric barrier discharge (DBD)** places an insulating layer in the discharge path. The barrier limits current, prevents transition to a hot arc, and spreads the discharge over the electrode area. In air the discharge usually appears as many short filaments (micro-discharges). Corona treaters and many plasma heads use this principle.

For a DBD with dielectric capacitance $C_d$ and gap capacitance $C_g$, a common idealized model (Manley) gives the discharge power for sinusoidal drive:

$$P = 4 f C_d V_b\left[V_0 - V_b\left(1 + \frac{C_g}{C_d}\right)\right]$$

where $f$ is the frequency, $V_b$ the gap breakdown voltage, and $V_0$ the peak applied voltage. The discharge ignites only above the threshold $V_{th} = V_b(1 + C_g/C_d)$. The model assumes uniform discharge and constant gap voltage during burning, so measured power should be preferred in practice.

Discharge power is also measured from the charge–voltage (Lissajous) plot, where the energy per cycle is the area enclosed by the loop:

$$P = f\oint Q\,dV$$

#### Corona Treatment

Corona treatment applies high voltage (several kV, typically tens of kHz) between an electrode and a grounded counter-electrode, with the part or film passing through the air gap. The discharge in the gap is filamentary and, in air, produces ozone. It is the established technology for films and webs, where a covered roll serves as the counter-electrode. Robot-mounted versions use rod, ring, or bar electrodes for flat or simple 3D parts such as bottle caps, trim strips, and sheets.

Corona watt density is the standard dose measure for web processes:

$$W_d = \frac{P}{w\,v_{web}}$$

with $P$ in W, treated width $w$ in m, and $v_{web}$ in m/min, giving W·min/m². One W·min/m² equals 60 J/m².

#### Atmospheric-Pressure Plasma Jets

In a plasma jet the discharge burns inside the head, between an inner high-voltage electrode and a grounded nozzle, and the gas flow carries the plasma and reactive species out through the nozzle onto the part. Features:

- The part is not part of the main discharge path, so it does not need to be grounded, although conductive parts near the plume can still draw arcs if the standoff is too small [Inference: the behavior depends on head design and supply].
- Process gas is typically oil-free compressed air or nitrogen, and inert gases are used for special chemistry.
- Rotating-nozzle designs sweep the plume in a circle, widening the effective track to roughly the order of 10 to 40 mm for typical industrial heads [Unverified: width depends on the head model and standoff].
- Jets reach into moderately complex geometries, edges, and shallow recesses far better than electrode-based corona.

#### Piezoelectric Direct Discharge

A piezoelectric transformer steps a low input voltage up to kV-level output at tens of kHz, creating a small plasma directly at the output tip in ambient air. Heads are very compact and low-power, so they suit small spots and benchtop or compact robotic stations, and they cannot match the area rate of industrial jets.

#### Remote Plasma and Surface DBD Heads

Here the discharge occurs in a dielectric structure and the gas flow transports reactive species to the surface. Electric-field and ion exposure of the part are reduced, which suits delicate electronics and thin films. The reactive species are short-lived, so the head must stay close to the surface and the treatment intensity is typically lower.

#### Technology Comparison

| Technology | Throughput | 3D capability | Substrate sensitivity | Main drawbacks |
| --- | --- | --- | --- | --- |
| Corona (electrode in air gap) | High on webs and flat parts | Limited | Thin, thick, or conductive parts may be affected | Gap-sensitive; back-side treatment; ozone |
| Atmospheric plasma jet | Medium (track-based) | Good | Generally good; heat and voltage depend on settings | Gas supply; nozzle wear |
| Piezoelectric direct discharge | Low | Good for small spots | Low power, gentle | Small area; limited power |
| Remote plasma and DBD heads | Medium | Moderate | Gentle | Short reach; lower intensity |
| Flame treatment | High | Moderate | Heat-sensitive parts excluded | Combustion gases; heat; safety |
| Low-pressure plasma | Batch | Excellent (inside a chamber) | Good | Vacuum chamber; not a robot-mounted head |
| UV/ozone | Low to medium | Line-of-sight | Gentle | Slow; limited activation |

(svg_diagram) Electrode configurations for corona and piezoelectric direct discharge:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Corona and Direct Discharge Configurations (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Corona and Direct Discharge Configurations (svg_diagram)</text>
<text x="60" y="56" font-size="13" font-weight="bold" fill="currentColor">Corona / DBD electrode pair</text>
<rect x="80" y="80" width="200" height="28" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="140" y="99" font-size="12" fill="currentColor">HV electrode</text>
<line x1="110" y1="108" x2="110" y2="156" stroke="currentColor" stroke-dasharray="4,3" />
<line x1="150" y1="108" x2="150" y2="156" stroke="currentColor" stroke-dasharray="4,3" />
<line x1="190" y1="108" x2="190" y2="156" stroke="currentColor" stroke-dasharray="4,3" />
<line x1="230" y1="108" x2="230" y2="156" stroke="currentColor" stroke-dasharray="4,3" />
<line x1="262" y1="108" x2="262" y2="156" stroke="currentColor" stroke-dasharray="4,3" />
<text x="290" y="135" font-size="12" fill="currentColor">micro-discharges</text>
<rect x="80" y="156" width="200" height="10" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<text x="290" y="165" font-size="12" fill="currentColor">substrate</text>
<rect x="80" y="170" width="200" height="20" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<text x="130" y="184" font-size="11" fill="currentColor">dielectric barrier</text>
<rect x="80" y="192" width="200" height="28" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<text x="120" y="211" font-size="12" fill="currentColor">grounded counter-electrode</text>
<line x1="62" y1="110" x2="62" y2="154" stroke="currentColor" stroke-width="1.5" marker-start="url(#arrG)" marker-end="url(#arrG)" />
<text x="30" y="136" font-size="12" fill="currentColor">gap</text>
<text x="60" y="250" font-size="12" fill="currentColor">Filamentary discharge in an air gap</text>
<text x="440" y="56" font-size="13" font-weight="bold" fill="currentColor">Piezoelectric direct discharge</text>
<rect x="500" y="76" width="100" height="56" fill="currentColor" fill-opacity="0.25" stroke="currentColor" stroke-width="2" />
<text x="508" y="108" font-size="12" fill="currentColor">piezo transformer</text>
<polygon points="535,132 565,132 550,160" fill="currentColor" fill-opacity="0.4" stroke="currentColor" stroke-width="2" />
<polygon points="540,160 560,160 590,190 510,190" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-dasharray="4,3" />
<text x="600" y="176" font-size="12" fill="currentColor">plasma plume</text>
<rect x="450" y="190" width="200" height="14" fill="currentColor" fill-opacity="0.35" stroke="currentColor" />
<text x="480" y="222" font-size="12" fill="currentColor">substrate (not part of the circuit)</text>
<text x="450" y="250" font-size="12" fill="currentColor">Ambient air as process gas; low power, small spot</text>
<text x="20" y="310" font-size="12" fill="currentColor">Schematic only; not to scale.</text>
</svg>

### Head Taxonomy

| Head type | Discharge and gas | Typical use | Limitations |
| --- | --- | --- | --- |
| Corona bar, ring, or rod electrode | Filamentary DBD in air gap | Films, sheets, caps, trim, simple 3D parts | Needs consistent gap and counter-electrode; geometry and thickness sensitive; ozone |
| Single round plasma jet | Discharge in nozzle, air or N2 blown out | Spots, seams, small features, bond lines | Narrow track; nozzle erosion |
| Rotating-nozzle plasma jet | Same, with a rotating exit | Wide tracks on 3D parts, automotive and electronics bonding | Rotating seal and bearing wear; larger head |
| Slot, line, or multi-jet array | Several jets or a line discharge | Wide flat areas, panels, webs | Uniformity across the width |
| Piezoelectric direct discharge | Piezo transformer in ambient air | Small spots, laboratory and compact cells | Low power; small area |
| Remote or surface DBD head | Discharge in dielectric structure, species carried by gas | Delicate substrates, electronics | Short reach; lower intensity |
| Plasma coating head | Jet plus precursor injection (vapor or aerosol) | Adhesion layers, barrier or functional layers | Precursor handling; deposit build-up on the nozzle |

### Head Architecture and Components

| Subsystem | Function | Notes |
| --- | --- | --- |
| High-voltage generator | Produces kV-level, tens-of-kHz drive, often a resonant inverter with step-up transformer | Provides power control and monitoring; located in a cabinet near or on the robot |
| HV cable | Carries the high voltage to the head | Needs rated insulation, minimum bend radius, and flex life suitable for robot motion |
| Electrode set | Inner HV electrode and grounded counter-electrode or nozzle | Wear part; erosion and deposits alter the discharge |
| Dielectric barrier or housing | Limits current and insulates | Ceramic or glass; crack and contamination sensitive |
| Nozzle | Shapes and directs the plume, and in jets forms the outer electrode | Wear part; defines treatment width |
| Rotating unit (optional) | Spins the nozzle to widen the track | Bearing, seal, and motor wear |
| Gas supply and control | Filter, regulator, flow meter or mass-flow controller, valves | Gas quality and flow stability determine discharge stability |
| Cooling | Gas flow or dedicated airflow removes electrode and nozzle heat | Overheating shifts the discharge and damages parts |
| Monitoring | Voltage, current, power, gas flow, plasma-on detection | Used for interlocks and process documentation |
| Mounting interface | Robot flange adapter, optionally a breakaway or compliance unit | Defines TCP and protects against collisions |

(svg_diagram) Plasma jet head cross-section (schematic):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img">
<title>Atmospheric Plasma Jet Head Schematic (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Atmospheric Plasma Jet Head Schematic (svg_diagram)</text>
<rect x="280" y="40" width="120" height="24" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="296" y="57" font-size="12" fill="currentColor">robot flange mount</text>
<rect x="270" y="64" width="140" height="140" fill="currentColor" fill-opacity="0.12" stroke="currentColor" stroke-width="2" />
<text x="300" y="88" font-size="12" fill="currentColor">head body</text>
<rect x="330" y="100" width="20" height="74" fill="currentColor" fill-opacity="0.45" stroke="currentColor" />
<line x1="350" y1="130" x2="430" y2="130" stroke="currentColor" stroke-dasharray="3,3" />
<text x="436" y="134" font-size="12" fill="currentColor">inner HV electrode</text>
<line x1="150" y1="120" x2="268" y2="120" stroke="currentColor" stroke-width="2" marker-end="url(#arrH)" />
<text x="40" y="116" font-size="12" fill="currentColor">process gas in</text>
<text x="40" y="132" font-size="12" fill="currentColor">(air or N2)</text>
<line x1="150" y1="170" x2="268" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#arrH)" />
<text x="40" y="166" font-size="12" fill="currentColor">HV supply</text>
<text x="40" y="182" font-size="12" fill="currentColor">(kV, tens of kHz)</text>
<polygon points="300,204 380,204 360,250 320,250" fill="currentColor" fill-opacity="0.3" stroke="currentColor" stroke-width="2" />
<line x1="372" y1="226" x2="430" y2="226" stroke="currentColor" stroke-dasharray="3,3" />
<text x="436" y="230" font-size="12" fill="currentColor">nozzle (grounded, shapes plume)</text>
<polygon points="325,250 355,250 400,318 280,318" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-dasharray="4,3" />
<text x="410" y="290" font-size="12" fill="currentColor">plasma plume</text>
<rect x="180" y="318" width="320" height="18" fill="currentColor" fill-opacity="0.35" stroke="currentColor" stroke-width="2" />
<text x="260" y="331" font-size="12" fill="currentColor">substrate</text>
<line x1="240" y1="252" x2="240" y2="316" stroke="currentColor" stroke-width="1.5" marker-start="url(#arrH)" marker-end="url(#arrH)" />
<text x="150" y="288" font-size="12" fill="currentColor">standoff d</text>
<line x1="280" y1="356" x2="400" y2="356" stroke="currentColor" stroke-width="1.5" marker-start="url(#arrH)" marker-end="url(#arrH)" />
<text x="318" y="376" font-size="12" fill="currentColor">effective width w_e</text>
<text x="20" y="392" font-size="11" fill="currentColor">Schematic only; rotating-nozzle designs sweep the exit in a circle.</text>
</svg>

### Process Parameters and Dose

| Parameter | Effect | Notes |
| --- | --- | --- |
| Discharge power ($P$) | Higher power increases species density and treatment intensity | Limited by heat, arcing, and part damage |
| Travel speed ($v$) | Lower speed gives longer exposure and higher dose | Main lever for throughput versus quality |
| Standoff ($d$) | Intensity falls and the track widens or narrows with distance | Tight tolerance required; optimum is head-specific |
| Process gas and flow | Chemistry, plume length, and discharge stability | Air is cheapest; N2 reduces ozone and gives N-functional groups |
| Gas flow rate | Affects plume length, species transport, and cooling | Also affects consumption and noise |
| Frequency and duty cycle | Changes discharge character and heating | Set by the generator design |
| Nozzle angle | Affects reach into edges and recesses | Perpendicular is the usual baseline |
| Track spacing and overlap | Uniform coverage across areas | Overlap increases local dose |
| Part temperature and humidity | Influence discharge and surface chemistry | Control for repeatability |
| Pre-cleanliness | Heavy contamination is not removed by plasma | Include a defined pre-clean step |

#### Dose Relation

For a head moving at speed $v$ over a track of effective width $w_e$ with discharge power $P$, the nominal dose is:

$$D = \frac{P}{w_e\,v}$$

The exposure (dwell) time of a point on the surface under the plume is:

$$t_d = \frac{w_e}{v}$$

Here $P$ is the power delivered to the discharge, not the mains power drawn by the generator. The effective width $w_e$ should be defined empirically as the track width over which the surface reaches the required level (for example, a target contact angle or dyne level) at the chosen standoff and speed.

#### Dose–Response Behavior

Wetting usually improves quickly with the first doses and then saturates. A simple empirical description of water contact angle versus dose is:

$$\theta(D) = \theta_\infty + \left(\theta_0 - \theta_\infty\right)e^{-D/D_c}$$

where $\theta_0$ is the untreated angle, $\theta_\infty$ the saturated angle, and $D_c$ a characteristic dose [Inference: the exponential form is a fitting convenience; the real response varies with material and gas]. Excess dose gives no further benefit and can cause thermal damage, additive migration, or weak boundary layers, so the process window has both a lower and an upper limit.

#### Track Spacing for Area Coverage

For parallel tracks, the spacing $s$ relates to the effective width and overlap fraction $o$:

$$s = w_e\left(1 - o\right)$$

The local dose in the overlap region is higher than nominal because the plume profile is not rectangular. A Gaussian-like profile $p(y)$ gives the dose at lateral position $y$:

$$D(y) = \frac{1}{v}\sum_k p\left(y - k\,s\right)$$

Overlap is validated by measuring the treatment result across tracks.

### Process Gases

| Gas | Effect | Notes |
| --- | --- | --- |
| Compressed air | Oxidation; produces oxygen-containing groups, ozone, and nitrogen oxides | Cheapest; must be oil-free and dry; extraction needed |
| Nitrogen | Nitrogen-containing groups; lower ozone | Needs some oxygen traces for oxidation; oxygen-depletion hazard in confined spaces |
| Argon | Inert activation, cross-linking, uniform discharge | Higher cost; asphyxiation hazard in confined spaces |
| Helium | Diffuse, stable discharge | Cost and supply; uncommon in industrial robot cells |
| Forming gas (low-hydrogen N2/H2 mixtures) | Reducing chemistry, oxide reduction on metals | Flammability depends on composition; verify classification and local rules |
| Oxygen additions | Boosts oxidative activation | Increases ozone and material attack |
| Precursor additions (for example silicon-organic compounds) | Thin-film deposition | Requires precursor handling and nozzle cleaning |

Gas quality matters. Oil, water, and particles in compressed air destabilize the discharge and contaminate both nozzle and substrate, so filtration, drying, and oil-free supply are normal requirements, and the specification should follow the head supplier's data.

Nozzle exit velocity, ignoring compressibility, is approximately:

$$u_n = \frac{Q_g}{A_n}$$

where $Q_g$ is the volumetric gas flow at the nozzle and $A_n$ the nozzle exit area. High velocities speed species transport but also cool the surface and increase noise and gas consumption.

### Materials and Application Guidance

| Material or application | Issue | Approach |
| --- | --- | --- |
| PP, PE, TPO (automotive bumpers, trim, housings) | Low surface energy | Plasma jet activation before painting or bonding; control ageing window |
| PA, PBT, PC, ABS | Moderate energy; additives and mold release | Activation improves consistency; check for additive migration |
| PTFE and fluoropolymers | Very low energy, inert | Special gas chemistries or chemical etching; results depend heavily on process |
| Silicone and EPDM seals | Low energy, mobile species | Activation, possibly with a primer; ageing is fast |
| Glass and ceramics | Contaminant films | Fine cleaning and activation immediately before bonding or coating |
| Aluminum and stainless steel | Organic films and unstable oxides | Cleaning and oxide control; consider conductive-part arcing risks |
| CFRP and GFRP | Release agents, peel-ply residues | Plasma activation before bonding; pre-clean heavy residues; controlled dose to avoid fiber damage |
| Thin films and foils | Heat, pinholes, back-side effects | Use remote or low-power heads, support the film |
| Foams and textiles | Limited penetration, fuzz and fibers | Surface-only effect; test carefully |
| Electronics | ESD and voltage-sensitive components | Remote plasma or shielding; assess before use [Inference: risk depends on components and head type] |

**Silicone contamination:** silicone oils and release agents can convert to silica-like layers under plasma, which are hard to remove and block adhesion, so silicone sources near the cell should be controlled.

**Pre-cleaning:** plasma removes thin films, not heavy oils or dirt. Remove them first.

### Ageing and Hydrophobic Recovery

Treatment effects decay with time as polymer chains reorient, low-molecular-weight species migrate, and contamination re-deposits. This hydrophobic recovery varies from hours to weeks depending on the polymer, additives, gas, and storage conditions. Practical consequences:

- Treat as close to the bonding, coating, or printing step as the line allows.
- Define a maximum hold time between treatment and next process, and validate it by testing.
- Protect treated surfaces from handling, dust, and contact with plasticizer-releasing materials.
- Verify with periodic checks that the activation level at the application point still meets the specification.

A first-order model for contact angle recovery is:

$$\theta(t) = \theta_\infty^{rec} - \left(\theta_\infty^{rec} - \theta_0^{rec}\right)e^{-t/\tau}$$

where $\tau$ is a recovery time constant. It is an illustration only, and real recovery may be multi-stage.

### Robot Integration

#### Mounting and TCP

- Mount the head so that the nozzle axis is aligned with the flange axis, and calibrate the TCP at the exit plane center after every nozzle change or collision.
- Use a compliant or breakaway mount to protect the nozzle on collisions, and monitor the breakaway signal.
- Keep the head mass and cable loads within the robot's rated wrist payload.
- Keep HV cables, gas hoses, and signal cables organized and separated, with HV cable routed away from sensor and encoder lines to avoid electromagnetic interference.
- Respect the minimum bend radius and flex-life rating of the HV cable. Cable fatigue is a common failure cause on robots.

#### Path Planning

- **Constant speed:** dose depends on speed, so keep tool speed constant during treatment and move through corners with blending or larger radii.
- **Corner behavior:** if the robot decelerates at corners without power adjustment, local dose rises. Options are constant-speed blending, power scaling with speed (when the generator accepts an analog or fieldbus setpoint), or switching off for non-critical turnarounds.
- **Standoff control:** keep the standoff within the specified tolerance. For parts with variable geometry, use a laser distance sensor or tactile probe, or vision-based part localization.
- **Orientation:** the nozzle axis is usually kept normal to the surface within a limited angle tolerance. Specific tilt limits depend on head design and should be taken from the supplier [Inference].
- **Plasma-on timing:** start the plasma before motion reaches the treatment area, with a lead time that allows the plasma-on signal to confirm discharge, and stop it after motion exits the area.
- **Edges, recesses, and cavities:** use smaller nozzles or extension nozzles, accept reduced intensity with length, and avoid arcing to nearby conductive walls.
- **Overlapping tracks:** determine spacing by measurement, and avoid revisiting sensitive areas.
- **Collision avoidance:** the plume has a finite length, so keep a safe clearance between nozzle and part during rapid moves.

#### Controls and I/O

Typical signals between robot, PLC, and generator:

| Signal | Direction | Purpose |
| --- | --- | --- |
| Enable or plasma-on command | Controller to generator | Starts the discharge |
| Ready | Generator to controller | Generator and gas conditions OK |
| Plasma active or discharge detected | Generator to controller | Confirms discharge is burning |
| Fault or alarm | Generator to controller | Overcurrent, arc, gas loss, overtemperature |
| Power setpoint (analog or fieldbus) | Controller to generator | Power scaling with speed |
| Gas flow or pressure status | Sensor to controller | Verifies gas supply |
| Nozzle rotation OK | Head to controller | Rotating-head health |

If plasma-active feedback is lost during a pass, the controller should stop the motion or flag the segment, and log the position for re-treatment or rejection.

(Mermaid) Treatment cycle with interlocks:

```mermaid
flowchart TD
    A["Part present and identified"] --> B["Pre-clean check: dust, oil, mold release"]
    B --> C["Load recipe: power, speed, standoff, gas, track spacing"]
    C --> D{"Interlocks OK? gas flow, generator ready, guards closed"}
    D -->|"No"| E["Hold, alarm, safe state"]
    D -->|"Yes"| F["Move to start at standoff"]
    F --> G["Plasma on with lead time"]
    G --> H{"Plasma active confirmed?"}
    H -->|"No"| I["Stop motion, log position, fault"]
    H -->|"Yes"| J["Run treatment tracks at constant speed"]
    J --> K["Plasma off, retract"]
    K --> L["Sample check: dyne ink, contact angle, or optical"]
    L -->|"Pass"| M["Release to bonding, coating, or printing within hold time"]
    L -->|"Fail"| N["Reject or retreat, review recipe and head condition"]
```

### Monitoring and Quality Control

| Method | Measures | Typical use |
| --- | --- | --- |
| Test inks or fluids (for example per ASTM D2578 or ISO 8296 for polyolefin films) | Wetting tension level | Fast shop-floor check |
| Water contact angle (goniometer; ASTM D5946 for corona-treated polymer films) | Wettability and surface energy trend | Process development and audits |
| Multi-liquid contact angles with Owens–Wendt analysis | Dispersive and polar surface energy | Process characterization |
| XPS and ATR-FTIR | Surface chemistry and functional groups | Development and failure analysis |
| Peel, lap-shear, or pull-off tests (for example ASTM D1002 for lap shear, ASTM D3359 or ISO 2409 for cross-cut adhesion) | Practical adhesion | Qualification and periodic verification |
| Optical emission spectroscopy (OES) | Excited species, such as OH near 309 nm, N2 second positive system near 337 nm, and atomic oxygen near 777 nm | In-line plasma state monitoring |
| Electrical monitoring (voltage, current, power) | Discharge stability, electrode wear, arcing | Real-time process control |
| Thermal imaging or contact thermometry | Substrate temperature | Sensitive materials |
| Inline vision with water droplet or dye detection | Wetting uniformity | Automated checks |

Statistical process control on wetting and adhesion data, together with power and gas-flow logging, supports traceability. Acceptance limits come from adhesion testing of the final bond or coating, not from surface energy alone.

### Maintenance and Reliability

- **Nozzle and electrode wear:** erosion and deposits change the discharge and plume shape. Replace by operating hours or a monitored electrical signature, not by appearance alone.
- **Ceramic and dielectric parts:** inspect for cracks and contamination.
- **Rotating assemblies:** replace bearings and seals on schedule.
- **Gas filters and dryers:** service on schedule, because contamination degrades discharge stability.
- **HV cable and connectors:** inspect insulation and connectors, test as specified, and replace cables before fatigue failure.
- **Cooling airflow:** keep paths clear.
- **Calibration:** verify power measurement, gas flow meters, and TCP periodically.
- **Cleaning:** remove deposits, especially in coating heads with precursor use, per supplier instructions.

### Worked Example

The script below estimates dose and dwell time for a plasma jet at three speeds, the track layout for a rectangular part, the change in work of adhesion from a measured contact angle, the Manley power of an idealized DBD, and a first-order ageing curve. All values are illustrative and are not data for a specific product.

**Example**

```python
import math

# 1) Dose and dwell time for a plasma jet
P   = 600.0      # W, discharge power delivered to the plasma
w_e = 0.025      # m, effective treatment width
print(f"{'v [mm/s]':>9}{'dwell [s]':>11}{'dose [J/cm2]':>14}")
for v_mm in (100, 200, 400):
    v = v_mm / 1000.0
    t_d = w_e / v
    D = P / (w_e * v) / 1e4          # J/m^2 -> J/cm^2
    print(f"{v_mm:>9}{t_d:>11.4f}{D:>14.1f}")

# 2) Track layout for a 300 x 400 mm part at 200 mm/s
W_part, L_part = 0.300, 0.400
overlap = 0.20
s = w_e * (1.0 - overlap)
n_tracks = math.ceil((W_part - w_e) / s) + 1
path_len = n_tracks * L_part
t_total = path_len / 0.200
print(f"\nTrack spacing {s*1000:.1f} mm, tracks {n_tracks}, "
      f"path {path_len:.2f} m, treat time {t_total:.1f} s (turn-arounds excluded)")

# 3) Work of adhesion from water contact angle (Young-Dupre)
gamma_w = 72.8   # mN/m, water surface tension
print()
for label, theta in (("Before", 95.0), ("After", 40.0)):
    Wa = gamma_w * (1.0 + math.cos(math.radians(theta)))
    print(f"{label:<8} water contact angle {theta:5.1f} deg -> W_a = {Wa:6.1f} mN/m")

# 4) Idealized DBD power (Manley)
f  = 20e3        # Hz
Cd = 100e-12     # F, dielectric capacitance
Cg = 20e-12      # F, gap capacitance
Vb = 3000.0      # V, gap breakdown voltage
V0 = 8000.0      # V, peak applied voltage
V_th = Vb * (1.0 + Cg / Cd)
P_dbd = 4.0 * f * Cd * Vb * (V0 - V_th)
print(f"\nIgnition threshold {V_th/1e3:.2f} kV, ideal discharge power {P_dbd:.1f} W")

# 5) First-order hydrophobic recovery (illustrative)
th0, th_inf, tau = 40.0, 85.0, 48.0   # deg, deg, hours
print()
for t in (1, 24, 72, 168):
    th = th_inf - (th_inf - th0) * math.exp(-t / tau)
    print(f"{t:>6} h -> {th:5.1f} deg")
```

**Output**

```plaintext
 v [mm/s]  dwell [s]  dose [J/cm2]
      100     0.2500          24.0
      200     0.1250          12.0
      400     0.0625           6.0

Track spacing 20.0 mm, tracks 15, path 6.00 m, treat time 30.0 s (turn-arounds excluded)

Before   water contact angle  95.0 deg -> W_a =   66.5 mN/m
After    water contact angle  40.0 deg -> W_a =  128.6 mN/m

Ignition threshold 3.60 kV, ideal discharge power 105.6 W

     1 h ->  40.9 deg
    24 h ->  57.7 deg
    72 h ->  75.0 deg
   168 h ->  83.6 deg
```

Doubling the speed halves the dwell time and the dose at constant power, which is why speed is the first lever for process tuning. The 15-track layout at 20% overlap needs about 30 s of pure treatment time, and the Young–Dupré estimate shows the work of adhesion nearly doubling when the contact angle falls from 95° to 40°. The ageing table shows why the hold time before bonding or coating must be defined and tested. The Manley result is an idealized upper-bound style estimate and real power should be measured.

#### Generic Robot Program Structure

The structure below is illustrative; command names and I/O mapping vary by controller and generator interface.

```plaintext
; Illustrative only - syntax varies by controller
SET_TOOL      PLASMA_TCP
MOVE_J        APPROACH_POS
WAIT_DI       GEN_READY=1  GAS_OK=1  TIMEOUT=2s
MOVE_L        TRACK1_START_AT_STANDOFF  SPEED=500mm/s
PLASMA_ON     POWER=80%  LEAD=0.2s
WAIT_DI       PLASMA_ACTIVE=1  TIMEOUT=1s   ; fault if not confirmed
MOVE_L        TRACK1_END  SPEED=200mm/s
MOVE_L        TRACK2_START  SPEED=200mm/s   ; blended turn-around
MOVE_L        TRACK2_END  SPEED=200mm/s
PLASMA_OFF    LAG=0.1s
MOVE_L        RETRACT_POS
LOG_RESULT    RECIPE_ID  ENERGY_TOTAL  PLASMA_FAULTS
```

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Insufficient wetting or poor adhesion | Dose too low; standoff too large; wrong gas; contamination; material not responsive | Lower speed or raise power; correct standoff; check gas and pre-clean; test alternative chemistry |
| Good wetting but poor adhesion | Weak boundary layer; over-treatment; incompatible adhesive; ageing | Reduce dose; test peel or lap shear; shorten hold time; consider primer |
| Uneven treatment across a track | Worn nozzle; tilt; wrong overlap; gas flow instability | Replace nozzle; check orientation; adjust spacing; verify gas supply |
| Arcing to the part | Standoff too small; conductive or sharp part features; moisture | Increase standoff; use insulating fixtures; reduce power; check the head's arc-suppression settings |
| Burn marks or melting | Dose too high; slow speed; thin substrate | Increase speed; lower power; use a gentler head |
| Discharge unstable or intermittent | Dirty or wet gas; electrode erosion; poor HV cable connection | Service gas conditioning; replace electrode and nozzle; inspect cable |
| Generator overcurrent or fault trips | Short circuit, wet or contaminated electrode, cable damage | Inspect and clean head; replace damaged parts |
| Reduced treatment width over time | Nozzle wear; deposits | Replace nozzle; clean per supplier |
| Fast loss of treatment effect | Hydrophobic recovery; additive migration; contamination | Shorten the process gap; protect surfaces; review material formulation |
| Ozone odor or high ozone readings | Air operation; poor extraction | Improve extraction; consider N2; check enclosure |
| Rotating nozzle noise or wobble | Bearing wear; imbalance | Replace bearing and seal; inspect nozzle |
| Interference with robot or sensors | HV noise on signal lines | Separate cabling; shield and ground per supplier guidance |
| Treatment varies at corners | Robot decelerates | Blend corners; use constant-speed paths or power scaling |

### Safety, Compliance, and Handling

- **High voltage:** generator output reaches several kV or more. Use rated cables and enclosures, lockout and discharge procedures before servicing, and interlocked guards.
- **Ozone and nitrogen oxides:** air plasma generates both. Provide local extraction or ventilation, and monitor exposure against applicable limits (a common occupational limit for ozone is 0.1 ppm as an 8-hour time-weighted average, but verify the local regulation).
- **Asphyxiation:** nitrogen and argon displace oxygen in confined or poorly ventilated spaces.
- **Flammable mixtures:** hydrogen-containing gas mixtures and flammable pre-cleaning solvents are ignition risks near the discharge. Assess hazardous areas and follow gas-handling standards.
- **UV and noise:** UV emission and high-velocity gas noise require shielding and hearing protection as assessed.
- **Electromagnetic emissions:** the discharge radiates interference. Follow supplier guidance, including distance recommendations for persons with active medical implants.
- **Hot parts:** nozzles and electrodes become hot during operation.
- **Machine safety:** perform a risk assessment per ISO 12100, and apply robot-cell requirements from ISO 10218-1 and ISO 10218-2. Safety-related control functions are typically designed to ISO 13849-1, and electrical equipment of machines follows IEC 60204-1.
- **EMC and product compliance:** the generator and cell must satisfy applicable electromagnetic compatibility and electrical-safety requirements for the market.
- **Behavior disclaimer:** discharge behavior, treatment width, ageing, and adhesion results vary with material lot, additives, humidity, gas quality, and hardware condition. Parameters from literature or suppliers are starting points and require validation by trials.

**Key Points**

- Plasma and corona heads use non-thermal electrical discharges to clean, activate, and sometimes coat surfaces just before bonding, painting, or printing.
- Surface energy is a necessary but not sufficient indicator of adhesion, so qualification must include adhesion testing of the actual bond or coating.
- Corona uses filamentary DBD in an air gap and suits films and simple parts, while plasma jets blow the plasma out of a nozzle and reach complex 3D geometries.
- Dose, $D = P/(w_e\,v)$, ties power, effective width, and speed together, and the process window has both a lower limit (insufficient activation) and an upper limit (damage or weak boundary layers).
- Standoff, constant tool speed, and corner handling dominate repeatability in robotic use, so path planning must account for dose, not only geometry.
- Process gas choice sets chemistry, ozone production, and cost, and gas quality directly affects discharge stability.
- Activation decays with time (hydrophobic recovery), so the hold time between treatment and the next process step must be defined and validated.
- Safety covers high voltage, ozone, gases, EMC, and hot parts, in addition to standard robot-cell safety requirements.

**Conclusion**

Plasma and corona treatment heads turn a robot into a controlled surface-preparation tool. Their value comes from matching the discharge type and gas to the substrate, setting dose through power, speed, and standoff, and keeping those variables stable along the whole path. Monitoring, defined hold times, and periodic adhesion verification keep the process within its window, and disciplined maintenance of electrodes, nozzles, gas supply, and cabling sustains repeatable results.

**Related Topics**

- Surface energy measurement and adhesion testing methods
- Atmospheric-pressure plasma-enhanced coating and precursor delivery
- Flame treatment and chemical primers as alternative surface preparation
- Dispensing and bonding tooling for adhesives and sealants
- Laser-based surface cleaning and ablation heads
- Hydrophobic recovery and process hold-time validation
- High-voltage generator design and discharge monitoring
- Hazardous-area and ozone-handling design for robotic cells