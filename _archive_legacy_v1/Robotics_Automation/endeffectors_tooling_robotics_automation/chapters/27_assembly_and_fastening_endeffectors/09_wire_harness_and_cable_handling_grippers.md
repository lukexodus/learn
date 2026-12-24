Fixing signal line routing and avoiding label overlap in the diagram.Meter-Mix-Dispense Systems for Two-Component Materials
A meter-mix-dispense (MMD) system stores two reactive components separately, delivers each at a controlled ratio (metering), blends them into a homogeneous mixture just before use (mixing), and places the result as a bead, dot, fill, or gasket (dispensing). Robots carry the dispense head, synchronise material flow with tool speed, and manage the time-critical parts of the process: purge, mixer change, open time, and assembly. This reference covers the chemistry that drives equipment requirements, the physics of metering, mixing, and flow, equipment architecture, robot integration, process control, maintenance, and safety.
Scope and Definitions
TermMeaningComponent A / BThe two reactive parts, for example resin and hardener, polyol and isocyanate, or base and catalyst. Naming conventions vary between suppliersMix ratioProportion of A to B, expressed by volume (typical for equipment settings) or by weight (typical for datasheets)MeteringDelivering each component at a controlled volumetric or mass flowMixingHomogenising the components so the reaction proceeds uniformlyPot lifeUsable life of a mixed batch. The definition varies by supplier, for example the time for viscosity to double for a defined mass at a defined temperatureGel timeTime until the mixture no longer flowsOpen time (work life)Time after dispensing during which parts can still be joined or the material still wetsFixture (handling) timeTime until the assembly can be handled without disturbing the jointDead volumeVolume between the point where A and B first meet and the nozzle exit (mixer, fittings, tip)PurgeDispensing material to waste to refresh the mixer and dead volumeShotA single discrete dispensed quantityOff-ratioDelivered ratio deviates from the setpointDispense headThe robot-carried assembly of valves, mixer, and nozzle
Key Points

The reaction starts where A and B meet. Everything downstream of that point is a consumable, time-limited volume.
Ratio accuracy is set by the metering stage, and homogeneity is set by the mixing stage. Neither can compensate for failures in the other.
Robot integration adds three problems: flow must follow tool speed, hoses add lag and pressure drop, and idle time must be tracked against pot life.
Equipment settings, tolerances, and pot life come from the material datasheet and must be validated by trials. Typical values in this reference are starting points.

Two-Component Chemistries and Dispensing Implications
ChemistryTypical useCommonly seen volume ratios (varies by product)Dispensing notesEpoxyStructural bonding, potting, encapsulation1:1, 2:1, 4:1, up to about 10:1Filled grades are abrasive. Viscosity is strongly temperature dependent. Amine hardeners can form a surface blush with moisture and CO2Polyurethane (polyol + isocyanate)Gasketing, bonding, potting, foam-in-place1:1 up to about 10:1Isocyanate reacts with moisture and can crust or crystallise. Excess moisture causes CO2 bubbles. Use dry air and barrier fluids at sealsSilicone, addition cure (platinum)Potting, gasketing, optical encapsulation1:1 and 10:1Platinum catalyst can be inhibited by sulfur, amines, and tin compounds. Avoid contaminating tools and linesMethacrylate structural adhesiveBonding plastics, composites, metals1:1, 2:1, 4:1, 10:1Short working times. Peroxide-based initiator. Low viscosity, strong odour, flammable monomerPolysulfideAerospace and glazing sealantsOften about 10:1 by weightHigh viscosity. Application life is specified by class. Requires strong ram-fed deliveryPolyureaCoatings, fast-cure linings1:1Seconds-scale gel. High-pressure, heated impingement mixingThermally conductive gap fillersBattery and electronics assemblyCommonly 1:1Very high ceramic filler content. Highly abrasive and viscous. Wear-resistant pumps are essential
Stoichiometry and Mix Ratio
Chemical Basis
For epoxy-amine systems, the parts of hardener per hundred parts of resin (phr) follow from equivalent weights:
phr=AHEWEEW×100\text{phr} = \frac{\text{AHEW}}{\text{EEW}} \times 100phr=EEWAHEW​×100
where AHEW is the amine hydrogen equivalent weight of the hardener and EEW is the epoxide equivalent weight of the resin.
For polyurethanes, the isocyanate index relates reactive groups:
Index=equivalents of NCOequivalents of OH×100\text{Index} = \frac{\text{equivalents of NCO}}{\text{equivalents of OH}} \times 100Index=equivalents of OHequivalents of NCO​×100
Example
A resin with EEW = 190 g/eq and a hardener with AHEW = 60 g/eq give phr=60/190×100≈31.6\text{phr} = 60/190 \times 100 \approx 31.6
phr=60/190×100≈31.6. About 31.6 g of hardener is needed per 100 g of resin for stoichiometric balance. Suppliers adjust formulations and publish the ratio to use, which takes precedence over a calculated value.
Mass Ratio versus Volume Ratio
Datasheets often quote mass ratios, while pumps and cartridges deliver volume. With mass ratio rm=mA/mBr_m = m_A/m_B
rm​=mA​/mB​ and densities ρA\rho_A
ρA​ and ρB\rho_B
ρB​:
rv=VAVB=rm ρBρAr_v = \frac{V_A}{V_B} = r_m \,\frac{\rho_B}{\rho_A}rv​=VB​VA​​=rm​ρA​ρB​​
The volume ratio is the setting that matters for most metering equipment. Density can change with temperature and filler settling, so verify it on the material actually in use.
Ratio Error
The deviation of a measured ratio from the setpoint is:
ε=rmeas−rsetrset×100%\varepsilon = \frac{r_{meas} - r_{set}}{r_{set}} \times 100\%ε=rset​rmeas​−rset​​×100%
For small errors, the ratio error is approximately the difference between the relative flow errors of the two sides:
εr≈εQA−εQB\varepsilon_r \approx \varepsilon_{Q_A} - \varepsilon_{Q_B}εr​≈εQA​​−εQB​​
At high ratios (for example 10:1) the minor component flows at a small rate, so a fixed absolute error on that side produces a larger relative ratio error. This is why high-ratio systems demand tighter metering of the small side.
Effects of Off-Ratio
ChemistryTypical off-ratio consequenceEpoxySoft or tacky cure, lower glass transition temperature, reduced strength, surface blushPolyurethaneExcess isocyanate leads to brittleness or foaming from moisture reaction. Excess polyol leads to soft, under-cured materialSiliconeUnder-cure or sticky surface. Unreacted catalyst or crosslinker residueMethacrylateSlow or incomplete cure, reduced adhesion
Tolerance to ratio error depends on the product. Some structural systems tolerate several percent, others much less. Use the supplier's stated tolerance and confirm properties with test specimens.
Fundamental Principles
Temperature, Viscosity, and Pot Life
Viscosity of most reactive resins follows an Arrhenius-type dependence on absolute temperature TT
T:
μ(T)=μ0exp⁡[EaR(1T−1T0)]\mu(T) = \mu_0 \exp\left[\frac{E_a}{R}\left(\frac{1}{T} - \frac{1}{T_0}\right)\right]μ(T)=μ0​exp[REa​​(T1​−T0​1​)]
A common rule of thumb is that reaction rate roughly doubles for each 10 °C rise, so pot life shortens accordingly:
tpot(T)≈tpot(T0)⋅2−(T−T0)/10t_{pot}(T) \approx t_{pot}(T_0)\cdot 2^{-(T - T_0)/10}tpot​(T)≈tpot​(T0​)⋅2−(T−T0​)/10
[Inference] This is an approximation. The real temperature dependence is set by the activation energy of the specific chemistry, and large masses self-heat through exotherm. Pot life is also a function of mass: a small volume in a mixer dissipates heat quickly, while a large mass in a cup heats itself and gels sooner.
Laminar Flow and Hose Pressure Drop
Reactive resins are viscous, so flow in hoses and mixers is laminar. The Reynolds number is:
Re=ρvDμRe = \frac{\rho v D}{\mu}Re=μρvD​
For a filled resin with ρ=1600\rho = 1600
ρ=1600 kg/m³, μ=20\mu = 20
μ=20 Pa·s, flowing at 96 mL/min through a 6.35 mm bore, Re≈0.03Re \approx 0.03
Re≈0.03, which is deep in the laminar regime. For laminar Newtonian flow in a round tube of length LL
L and diameter DD
D, the Hagen-Poiseuille relation gives:
ΔP=128 μLQπD4\Delta P = \frac{128\,\mu L Q}{\pi D^4}ΔP=πD4128μLQ​
The D−4D^{-4}
D−4 dependence makes hose bore the dominant design lever. Halving the diameter increases pressure drop 16-fold. Filled materials are often shear-thinning, so this Newtonian estimate is conservative in many cases. Material viscosity also falls with temperature, which is why heated hoses are used.
Hose Compliance and Flow Lag
Hoses expand under pressure. Treat the hose as a hydraulic resistance Rh=128μL/(πD4)R_h = 128\mu L/(\pi D^4)
Rh​=128μL/(πD4) in series with a compliance Ch=dV/dPC_h = dV/dP
Ch​=dV/dP. The response of delivered flow to a change in pump flow behaves like a first-order lag with time constant:
τ=RhCh\tau = R_h C_hτ=Rh​Ch​
Consequences for robot dispensing: at start, flow at the nozzle lags the valve opening, and at stop, stored pressure continues to push material (stringing, tailing, and drips). Low-compliance hoses (for example braided stainless over a PTFE liner), short hose runs, and valves located near the mixer all reduce τ\tau
τ and the trapped volume.
Residence Time in the Mixer
The average time mixed material spends in the dead volume at flow rate QQ
Q is:
tres=VmixQt_{res} = \frac{V_{mix}}{Q}tres​=QVmix​​
At low flow the residence time grows, which raises the risk of gel build-up inside the mixer. When the dispenser idles, the mixer contents stand still and age at the full pot-life rate. Purge or replace the mixer before the idle time approaches the material's usable life.
Static Mixing
A static mixer is a tube holding fixed elements that repeatedly split, rotate, and recombine the flow. In laminar flow, an idealised element that divides the flow in two multiplies the number of layers (striations) by two, so after nn
n elements the striation thickness is:
δn=δ02n\delta_n = \frac{\delta_0}{2^{n}}δn​=2nδ0​​
Mixing is complete when striation thickness falls below the distance molecular diffusion can bridge in the residence time. Real mixers fall short of the ideal because of wall effects, viscosity differences between A and B, and high ratios, where the minor stream is a thin sheet that must be split many times.
The pressure drop of a mixer is commonly expressed relative to an empty tube:
ΔPmixer=Z⋅ΔPempty\Delta P_{mixer} = Z \cdot \Delta P_{empty}ΔPmixer​=Z⋅ΔPempty​
where ΔPempty\Delta P_{empty}
ΔPempty​ comes from the Hagen-Poiseuille relation for the same bore and flow. The factor ZZ
Z depends on the element design. [Inference] Published values for laminar flow range from single digits for helical elements to around 100 for more intensive cross-bar designs. Use manufacturer data for real selections.
In laminar static mixing, mixing quality depends mainly on the number and design of elements, not on flow rate. Dynamic mixers differ, since rotor speed is an independent control variable.
Mixing Quality Metric
A common metric is the coefficient of variation of a tracer, such as pigment concentration:
CoV=σccˉ\text{CoV} = \frac{\sigma_c}{\bar{c}}CoV=cˉσc​​
where σc\sigma_c
σc​ is the standard deviation of concentration across the sampled volume and cˉ\bar{c}
cˉ is the mean. Acceptable CoV limits are application specific.
System Architecture
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" role="img" aria-label="Meter-mix-dispense system architecture">
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Meter-Mix-Dispense Architecture (svg_diagram)</text>
<rect x="20" y="69" width="120" height="70" fill="#ffe0b2" stroke="#e65100" stroke-width="2" />
<text x="80" y="99" text-anchor="middle" font-size="12" fill="#263238">Supply A</text>
<text x="80" y="117" text-anchor="middle" font-size="11" fill="#263238">drum or cartridge</text>
<rect x="20" y="210" width="120" height="70" fill="#bbdefb" stroke="#1565c0" stroke-width="2" />
<text x="80" y="240" text-anchor="middle" font-size="12" fill="#263238">Supply B</text>
<text x="80" y="258" text-anchor="middle" font-size="11" fill="#263238">drum or cartridge</text>
<rect x="200" y="74" width="110" height="60" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<text x="255" y="100" text-anchor="middle" font-size="12" fill="#263238">Meter A</text>
<text x="255" y="118" text-anchor="middle" font-size="11" fill="#263238">pump or piston</text>
<rect x="200" y="215" width="110" height="60" fill="#cfd8dc" stroke="#455a64" stroke-width="2" />
<text x="255" y="241" text-anchor="middle" font-size="12" fill="#263238">Meter B</text>
<text x="255" y="259" text-anchor="middle" font-size="11" fill="#263238">pump or piston</text>
<line x1="140" y1="104" x2="200" y2="104" stroke="#455a64" stroke-width="2" marker-end="url(#mmdArrow)" />
<line x1="140" y1="245" x2="200" y2="245" stroke="#455a64" stroke-width="2" marker-end="url(#mmdArrow)" />
<line x1="310" y1="104" x2="440" y2="104" stroke="#e65100" stroke-width="3" marker-end="url(#mmdArrow)" />
<polyline points="310,245 375,245 375,206 440,206" fill="none" stroke="#1565c0" stroke-width="3" marker-end="url(#mmdArrow)" />
<text x="375" y="92" text-anchor="middle" font-size="11" fill="currentColor">Heated hoses</text>
<circle cx="345" cy="104" r="9" fill="#ffffff" stroke="#455a64" />
<text x="345" y="108" text-anchor="middle" font-size="10" fill="#263238">P</text>
<circle cx="340" cy="245" r="9" fill="#ffffff" stroke="#455a64" />
<text x="340" y="249" text-anchor="middle" font-size="10" fill="#263238">P</text>
<rect x="420" y="55" width="330" height="215" fill="none" stroke="#888888" stroke-dasharray="5 4" />
<text x="585" y="50" text-anchor="middle" font-size="11" fill="currentColor">Robot-mounted dispense head</text>
<rect x="430" y="70" width="140" height="170" fill="#eceff1" stroke="#455a64" stroke-width="2" />
<rect x="440" y="82" width="120" height="44" fill="#ffe0b2" stroke="#e65100" stroke-width="1.5" />
<text x="500" y="108" text-anchor="middle" font-size="11" fill="#263238">Shut-off + check A</text>
<rect x="440" y="184" width="120" height="44" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="500" y="210" text-anchor="middle" font-size="11" fill="#263238">Shut-off + check B</text>
<polyline points="560,104 640,104" fill="none" stroke="#e65100" stroke-width="3" marker-end="url(#mmdArrow)" />
<polyline points="560,206 620,206 620,140 640,140" fill="none" stroke="#1565c0" stroke-width="3" marker-end="url(#mmdArrow)" />
<rect x="640" y="90" width="50" height="140" fill="#c8e6c9" stroke="#2e7d32" stroke-width="2" />
<text x="665" y="158" text-anchor="middle" font-size="11" fill="#263238">Static</text>
<text x="665" y="174" text-anchor="middle" font-size="11" fill="#263238">mixer</text>
<polygon points="640,230 690,230 665,262" fill="#eceff1" stroke="#263238" stroke-width="2" />
<text x="700" y="250" font-size="11" fill="currentColor">Nozzle</text>
<rect x="560" y="272" width="220" height="22" fill="#bdbdbd" stroke="#616161" stroke-width="2" />
<ellipse cx="665" cy="269" rx="22" ry="5" fill="#ffcc80" stroke="#e65100" />
<text x="670" y="312" text-anchor="middle" font-size="11" fill="currentColor">Workpiece with bead</text>
<rect x="170" y="340" width="420" height="56" fill="#fff9c4" stroke="#f9a825" stroke-width="2" />
<text x="380" y="362" text-anchor="middle" font-size="13" font-weight="bold" fill="#263238">Controller (robot + dispense PLC)</text>
<text x="380" y="382" text-anchor="middle" font-size="11" fill="#263238">Ratio monitor, flow-follows-speed, interlocks, purge logic</text>
<polyline points="170,368 160,368 160,125 200,125" fill="none" stroke="#6a1b9a" stroke-width="1.8" stroke-dasharray="5 4" marker-end="url(#mmdArrow)" />
<line x1="255" y1="340" x2="255" y2="277" stroke="#6a1b9a" stroke-width="1.8" stroke-dasharray="5 4" marker-end="url(#mmdArrow)" />
<line x1="500" y1="340" x2="500" y2="242" stroke="#6a1b9a" stroke-width="1.8" stroke-dasharray="5 4" marker-end="url(#mmdArrow)" />
<text x="265" y="318" font-size="11" fill="currentColor">control and feedback signals (dashed)</text>
<text x="410" y="424" text-anchor="middle" font-size="11" fill="currentColor">P: pressure transducer. Orange: component A path. Blue: component B path.</text>
</svg>
Subsystem Roles
SubsystemFunctionDesign notesSupplyStores A and B separatelyCartridges, pails, or drums. Follower plates, desiccant breathers, and agitators as the material requiresConditioningControls temperature and removes airHeated hoppers and hoses, chillers, degassing. Both components should be held at the same setpointMeteringDelivers each component at the commanded flowGear pumps, piston pumps, progressive cavity pumps, or dual-cartridge plungersRatio control and monitoringHolds and verifies A:BFixed mechanical ratio, independent servo drives, or flow-meter feedbackHoses and dress packConnects the fixed metering unit to the robotShort, low-compliance, appropriate bend radius, pressure ratedDispense headShuts off flow, prevents back-flow, mixes, and shapes the beadShut-off valves and check valves at the mixer inlet, replaceable mixer, nozzleController and I/OCoordinates robot and dispenserDigital I/O, analog speed command, or fieldbus. Fault and ready signalsPurge and wipe stationRefreshes the mixer and cleans the nozzleWaste container, wiper, mixer exchange magazineInspectionVerifies bead and process data2D or 3D bead scanning, shot weights, logged flow totals
Supply and Material Conditioning
Containers and Feed
FormatTypical useNotesDual-cartridgeLow-volume bonding, potting, repair, small cellsRatio fixed by cartridge geometry. Little waste. Limited volume per cartridgePails (around 20 L)Medium consumptionRam with follower plate pushes material toward the pump and excludes airDrums (around 200 L)High consumptionRam pumps or pressurised drum feed. Heating jackets for cold-sensitive materialsPressurised tanksLow-viscosity materialsPressure feed to the metering pump. Not suited to highly viscous or filled materials without a ram
Conditioning Requirements

Temperature. Hold both components at the same temperature, since viscosity and reactivity both depend on it. Unequal temperatures cause ratio drift because the pump delivers the same displaced volume but the mixture reacts differently.
Moisture control. Isocyanate and some amine hardeners react with atmospheric moisture. Use desiccant breathers, dry-air or nitrogen blankets, and sealed follower plates.
Degassing. Entrained air in a component becomes voids in the cured bead. Vacuum degassing or de-aired supply is common for potting and optical use.
Filler settling. Filled materials settle during storage. Mix or agitate before use, and keep the supply circulating if the process allows.
Filtration. Strainers protect check valves and pumps from contaminants. Filled materials generally cannot be screened without removing the filler.
Barrier fluid. On the isocyanate side, rod and seal areas often use a moisture-resistant barrier fluid to stop crust formation.

Metering Technologies
MethodPrincipleStrengthsLimitationsGear pumpMeshing gears displace fixed volume per revolutionContinuous flow, compact, servo-controllableWear with abrasive fillers, slip at low viscosity or high pressurePiston pumpCylinder and piston displace fixed volume per strokeAccurate, handles high pressure and viscosity, volume largely independent of viscosityPulsation or refill interruption unless dual-acting or alternatingProgressive cavity pumpRotor turns in an elastomer statorLow pulsation, gentle on shear-sensitive filled materialsStator wear, bulky, hysteresis at startDual-cartridge plungerCommon plunger drive pushes both cartridgesSimple, no cleaning of pumps, ratio fixed mechanicallyRatio accuracy depends on plunger area, seals, and viscosity matchingDosing cylinders with servoIndependent servo-driven cylinders per componentSoftware-set ratio, accurate shot volume, repeatableMore complex, refill logic neededFlow-meter feedbackGear, Coriolis, or similar meters in closed loopMeasures actual delivery, corrects driftCost, meter wear in abrasive fluids. Coriolis meters also give density and can reveal entrained air
Ratio Control Architectures

Fixed mechanical ratio. A single drive moves cylinders of different diameters. For plungers moving together, the volume ratio is the ratio of areas:

rv=AAAB=(DADB)2r_v = \frac{A_A}{A_B} = \left(\frac{D_A}{D_B}\right)^2rv​=AB​AA​​=(DB​DA​​)2
For example, bores of 24 mm and 7.6 mm give rv=(24/7.6)2≈9.97r_v = (24/7.6)^2 \approx 9.97
rv​=(24/7.6)2≈9.97, a nominal 10:1 cartridge. The dimensions here are illustrative.

Independent servo drives. Each side has its own drive, and the ratio is a software parameter. This allows ratio changes between products and per-side diagnostics.
Master-slave with flow feedback. A master side sets the flow and a slave side tracks it using flow-meter measurements, correcting wear and viscosity effects.
Pressure-time systems are generally unsuitable for ratio-critical two-component work because the delivered volume depends on viscosity, temperature, and back pressure.

Metering Considerations

Compressibility and leakage. Entrained air and leaky check valves cause ratio error. They show up as pressure signatures that deviate from a reference stroke profile.
Viscosity mismatch. When A and B have very different viscosities, the lower-viscosity side responds faster. The start of a cycle may then be off-ratio until flows stabilise.
Refill logic. Piston systems that refill must not interrupt a bead. Use dual-acting cylinders, alternating cylinders, or a buffer volume.
Wear. Abrasive fillers wear piston surfaces and seals. Hardened or carbide-coated surfaces and low-speed operation extend life.
Chemical compatibility. Verify seal elastomers and metal alloys against both components. Amines and isocyanates attack some elastomers and metals differently.

Mixing Technologies
Mixing typeHow it worksBest forLimitationsStatic (helical, cross-bar, and similar)Fixed elements split and recombine flowBeads and shots at moderate ratios, disposable or reusableDead volume and waste per purge. Needs adequate element count for the ratioDynamic (rotor-stator)Driven rotor shears and blends the streamsHigh ratios, small shots, viscosity mismatches, low-flow dispensingMechanical seals, drive, cleaning, higher costImpingement (high pressure)Opposed jets collide at high velocityFast-reacting polyurethane and polyurea at high outputHigh pressure, self-cleaning head, less suited to small beads
Static Mixer Selection

Element count and bore. [Inference] Manufacturers commonly offer mixers with roughly 6 to 40 elements. Higher ratios, larger viscosity differences, and more demanding homogeneity requirements usually call for more elements or a smaller bore. Confirm with supplier data and mixing trials.
Dead volume. Mixer volume sets the minimum shot size and purge waste. For very small shots, a micro static mixer or a dynamic mixer is more economical.
Orientation. Use keyed inlets so the first element sits in a repeatable orientation relative to the two streams, as the manufacturer specifies.
Material. Disposable plastic mixers eliminate cleaning. Stainless mixers can be flushed and reused for materials that can be solvent-cleaned.
Pressure drop. Added by every element. Check that the pump can deliver the flow through the mixer, the nozzle, and the hose together.

Dynamic Mix Heads
A rotor spins in a chamber where A and B are injected. The mixing intensity is controlled by rotor speed, which makes it independent of flow rate. Dynamic heads suit very small shots and large ratios, but they need seals, a motor, and a flush or purge routine. They are often combined with solvent or air flush systems.
Impingement Heads
High-pressure systems (often in the range of tens to a couple of hundred bar for polyurethane and polyurea) inject each component through small orifices so that the jets collide. A hydraulic piston cleans the mixing chamber after each shot. These are used for fast-cure, high-output work, and are less common for precise adhesive beads.
Dispense Valves and Head Design
ElementPurposeNotesShut-off valves at the mixer inletStart and stop each component at the point where they meetFewer trapped volumes between valve and mixer. Valves for A and B should actuate togetherCheck (non-return) valvesPrevent one component flowing back into the other lineEssential. Cured material in a metering line is the classic cross-contamination failureSuck-back or retractionPulls back material at stop to prevent drip and stringingCan be a plunger retraction, a valve with a retracting stem, or a servo back-strokeNozzle tipShapes the beadSelect internal diameter, length, and shape for the bead and gapPurge or recirculation portFlushes the headUsed for dynamic heads and reusable mixersPressure and temperature sensorsDetect clogging, empty supply, and thermal driftPlace sensors close to the head or on the metering sideHeating or insulationKeeps material at temperature and avoids heat soakRobot motors can heat the head and shorten pot life locally
Key Points

Locate the first contact point of A and B as close to the nozzle as possible to minimise dead volume.
Always orient the head so that the mixer outlet points downward or horizontally, which helps air escape during priming.
Thermal isolation between the head and robot flange avoids heat soak from the robot wrist.

Cartridge-Based Heads
A dual-cartridge head carries both components and a plunger drive. The ratio is set by the cartridge geometry and a common plunger. Standard ratios include 1:1, 2:1, 4:1, and 10:1. The plunger can be pneumatic (limited by plant air pressure, typically around 6 to 8 bar) or servo driven for higher force and better flow control. At the start of every new cartridge the first material to leave can be off-ratio, so dispense and discard until the mixed bead is uniform.
Robot Integration
Mounting and Hose Management

Payload. The head plus mixer and valves is a modest load. A cartridge head can add a kilogram or more, depending on volume and drive. Check payload and tool centre of gravity.
Flange. Use a standard robot flange interface such as ISO 9409-1, or a tool changer designed for fluid and signal passthrough.
Hose dress pack. Route heated hoses along the arm with defined bend radii. Avoid twisting and abrasion. Provide strain relief. Excess hose length adds pressure drop, compliance, and trapped volume.
Hose type. Choose pressure-rated, low-compliance hoses (for example braided stainless over PTFE). Check the working pressure against the maximum system pressure with the manufacturer's safety factor.
TCP. Define the tool centre point at the nozzle tip. Plastic mixers and tips can shift on replacement, so use a keyed seat, a rigid nozzle extension, and a touch-off or vision check after every mixer change.

Flow-Follows-Speed Control
For bead dispensing, material delivered per unit length must stay constant as the robot accelerates, decelerates, and corners. With bead cross-sectional area AbA_b
Ab​ and tool speed vv
v:
Q=Ab vQ = A_b \, vQ=Ab​v
The robot controller sends a speed-proportional command to the metering unit. The command is typically analog (0-10 V or 4-20 mA) or a fieldbus value. A first-order lag of time constant τ\tau
τ (set by hose compliance and resistance) requires lead compensation: command flow slightly ahead of tool motion, open valves early, and close valves early so the residual flow ends at the target position.
A bead cross-section can be estimated as a half-ellipse of width ww
w and height hh
h:
Ab≈π4whA_b \approx \frac{\pi}{4} w hAb​≈4π​wh
Measuring a section of a test bead is more reliable than estimating from nozzle size.
Motion and Path Strategy

Stand-off height. Keep the nozzle a controlled distance above the surface. Too low squashes the bead and raises pressure. Too high gives an irregular bead.
Start and end of the bead. Start flow shortly before motion to avoid a thin start, and finish with controlled suck-back to avoid blobs.
Corners. Slow in tight corners or reduce flow proportionally, so the bead does not over-deposit.
Overlaps. Closed-loop beads (gaskets) need an overlap strategy at the join. A dwell or ramped flow reduces thickness variation.
Nozzle orientation. Keep the nozzle normal to the surface and the mixer outlet pointing downward. Avoid positions where air can collect in the mixer.
Wiping. A nozzle wipe station removes residue and prevents stringing into the next cycle.

Signals Between Robot and Dispenser
SignalDirectionPurposeDispense enableRobot to dispenserOpen shut-off valves and begin meteringFlow or speed commandRobot to dispenserFlow proportional to TCP speedReadyDispenser to robotTemperatures, pressures, and material levels within limitsRatio or pressure faultDispenser to robotStop and retractLow materialDispenser to robotPrevent a new cycle from startingPurge request and purge completeBothCoordinate purge or mixer change at the stationMixer idle time and mixer ageDispenser to robotTrigger a purge or mixer exchangeShot or flow totalsDispenser to robot or supervisory systemTraceability
Cycle Logic
plaintext===MERMAID_DIAGRAM===
flowchart TD
    A["Check ready: temperatures, pressures, material level, mixer age"] --> B{"Idle time and mixer age within limit?"}
    B -- "No" --> C["Move to purge station: purge to waste or change mixer"]
    C --> D["Wipe nozzle and re-establish TCP reference"]
    B -- "Yes" --> D
    D --> E["Move to start pose with nozzle at stand-off height"]
    E --> F["Open shut-off valves with lead time and start metering"]
    F --> G["Follow path: flow command proportional to TCP speed"]
    G --> H{"Pressure, ratio, and flow within limits?"}
    H -- "No" --> I["Stop robot, close valves, raise fault, log event"]
    H -- "Yes" --> J{"End of bead?"}
    J -- "No" --> G
    J -- "Yes" --> K["Close valves early, suck back, retract"]
    K --> L["Optional bead inspection and flow total logging"]
    L --> M["Start assembly within open time"]
    M --> N["Update idle timer and mixer life counters"]
Illustrative Control Sketch
The pseudocode shows logic only. Object names and signals are hypothetical and depend on the specific robot and dispenser.
pythondef dispense_bead(robot, disp, path, bead_area_mm2, max_idle_s, lead_s):
    if disp.idle_time_s() > max_idle_s or disp.mixer_expired():
        robot.move_to(path.purge_station)
        disp.purge(volume_ml=disp.mixer_volume_ml * 2)
        robot.wipe_nozzle()

    if not disp.wait_ready(timeout_s=1.0):
        raise RuntimeError("Dispenser not ready")

    robot.move_to(path.start_above)
    robot.move_linear(path.start_at_standoff, speed=50)
    disp.open_valves(lead_time_s=lead_s)

    for seg in path.segments:
        while not seg.done:
            v = robot.move_along(seg)                       # mm/s, TCP speed
            q_ml_min = bead_area_mm2 * v * 60.0 / 1000.0    # flow follows speed
            disp.set_flow(q_ml_min)
            if disp.fault() or not disp.pressure_ok():
                disp.close_valves()
                robot.stop_and_retract()
                raise RuntimeError("Dispense fault")

    disp.close_valves(suckback=True)
    robot.retract(path.clear_height)
    disp.log_shot_total()
Process Parameters
ParameterInfluenceNotesMix ratioCure, strength, hardnessSet per datasheet and verify. Tolerance is product specificMaterial temperatureViscosity, pot life, cure speedControl both components to the same setpoint. Allow for heat soak at the headFlow rate and pressureBead size, pressure marginCheck the pump can deliver flow against hose, mixer, and nozzle dropMixer type and element countHomogeneity, pressure drop, wasteIncrease for high ratios or viscosity mismatchNozzle size and stand-offBead profileMatch to joint gap and required fillRobot speedMaterial per unit lengthTie flow to speedValve lead and close timesStart and stop accuracyTune from the hose time constant and measured bead endsSuck-back volumeDrip and stringing controlExcess suck-back can draw air into the nozzlePurge volume and idle limitWaste versus reliabilitySee the purge guidance belowHumidity and ambient temperatureMoisture-sensitive materials, cure speedControl in the cell where requiredOpen time versus cycle timeAssembly windowBudget the time from dispense to joining
Purge Guidance
A reasonable starting rule is to purge at least one to two dead volumes after an idle period, and to set an idle limit as a conservative fraction of the material's pot life. [Inference] The correct fraction and purge volume depend on the chemistry, mixer volume, and temperature, and should be set from trials with the actual material.
Process Control, Monitoring, and Verification
Signal or testWhat it revealsPressure at each metering outletClogged mixer (pressure rises), empty supply or air (pressure drops or becomes erratic), leaking check valve (signature change)Flow meter or pump encoderDelivered volume per side, ratio drift, total consumptionCoriolis densityEntrained air or filler segregationTemperature of hoses, head, and supplyViscosity changes, heat soakLevel or low-material sensorsMaterial run-outBead inspection (2D or 3D scan)Width, height, continuity, voids, placementShot weightTotal volume delivered per cycleGravimetric ratio checkActual delivered ratio, independent of equipment readingsTest specimensHardness, adhesion, and cure verification
Gravimetric Ratio Check
Dispense each component separately (bypassing the mixer) into cups for the same number of pump strokes or the same time, weigh them, and convert to a volume ratio using densities:
rmeas=mA/ρAmB/ρBr_{meas} = \frac{m_A/\rho_A}{m_B/\rho_B}rmeas​=mB​/ρB​mA​/ρA​​
Compare against the setpoint using the ratio error relation. Run this at start-up, after maintenance, after material changes, and at defined intervals.
Data and Traceability
Log per-cycle data: part identifier, material lot numbers, supply temperatures, pressures, flow totals, ratio verification results, mixer age, purge events, and faults. For safety-critical bonding, this data supports process capability studies and lot traceability.
Worked Examples
Example 1: Ratio Conversion, Flow Split, and Ratio Check
The script converts a mass ratio to a volume ratio, computes the flow demanded of each pump at several robot speeds for an assumed bead cross-section, and evaluates a gravimetric ratio check.
pythonrho_A, rho_B = 1.60, 1.05          # g/cm^3 (assumed)
mass_ratio = 100 / 25              # A:B by mass = 4.0
vol_ratio = mass_ratio * rho_B / rho_A
frac_A = vol_ratio / (1 + vol_ratio)
print(f"Volume ratio A:B = {vol_ratio:.3f} : 1 (A volume fraction = {frac_A:.3f})")

bead_area_mm2 = 8.0                # measured bead cross-section (assumed)
print(f"{'speed_mm_s':>10} {'Q_tot':>8} {'Q_A':>8} {'Q_B':>8}")
for v in (100, 200, 300):
    q = bead_area_mm2 * v * 60 / 1000.0      # mL/min
    print(f"{v:>10d} {q:>8.1f} {q*frac_A:>8.2f} {q*(1-frac_A):>8.2f}")

# Gravimetric ratio check (separate cup collection)
mA, mB = 42.4, 10.4                # g collected
r_meas = (mA / rho_A) / (mB / rho_B)
dev = (r_meas - vol_ratio) / vol_ratio * 100
print(f"Measured volume ratio = {r_meas:.3f} : 1 (deviation {dev:+.2f} %)")
tol = 5.0
print(f"Within ±{tol:.0f} % tolerance: {'PASS' if abs(dev) <= tol else 'FAIL'}")
Output
Volume ratio A:B = 2.625 : 1 (A volume fraction = 0.724)
speed_mm_s    Q_tot      Q_A      Q_B
       100     48.0    34.76    13.24
       200     96.0    69.52    26.48
       300    144.0   104.28    39.72
Measured volume ratio = 2.675 : 1 (deviation +1.92 %)
Within ±5 % tolerance: PASS
Interpretation. A 4:1 mass ratio becomes a 2.625:1 volume ratio because the resin is denser than the hardener. The flow demand scales linearly with speed, so a controller that fails to track speed will produce a bead that is thick in slow regions and thin in fast ones. The ±5 % tolerance is an example value, and the real limit comes from the material supplier.
Example 2: Mixer Residence Time and Hose Pressure Drop
The script computes residence time for an assumed 7 mL static mixer at several flows, and the Hagen-Poiseuille pressure drop for a 3 m hose carrying 64 mL/min of a 20 Pa·s Newtonian resin at different bores.
pythonimport math

# Mixer residence time
V_mix_mL = 7.0
print(f"{'Q_mL_min':>9} {'t_res_s':>8}")
for q in (5, 20, 50, 96):
    print(f"{q:>9d} {V_mix_mL / q * 60:>8.1f}")

print()

# Hose pressure drop (Newtonian, laminar)
mu = 20.0            # Pa.s
L = 3.0              # m
Q = 64e-6 / 60       # m^3/s (64 mL/min)
print(f"{'ID_mm':>6} {'dP_bar':>8}")
for d_mm in (6, 8, 10, 12):
    D = d_mm / 1000.0
    dP = 128 * mu * L * Q / (math.pi * D**4)
    print(f"{d_mm:>6d} {dP/1e5:>8.2f}")
Output
 Q_mL_min  t_res_s
        5     84.0
       20     21.0
       50      8.4
       96      4.4

 ID_mm   dP_bar
     6    20.12
     8     6.37
    10     2.61
    12     1.26
Interpretation. At 5 mL/min the material stands in the mixer for 84 seconds, which is a significant share of the pot life of a fast-curing material. This matters for small shots and slow dispensing. The hose results show the D−4D^{-4}
D−4 effect: moving from a 6 mm to a 10 mm bore cuts the pressure drop from about 20 bar to about 2.6 bar for the same flow. Real materials are often shear-thinning and temperature dependent, so use these figures only for first-pass sizing.
Cure, Open Time, and Assembly Window
Budget the time from the moment A and B meet to the moment the joint is closed:
tmix→assembly=tres+tdispense+ttransfer+tplacement<topent_{mix\to assembly} = t_{res} + t_{dispense} + t_{transfer} + t_{placement} < t_{open}tmix→assembly​=tres​+tdispense​+ttransfer​+tplacement​<topen​
where tdispenset_{dispense}
tdispense​ is the time to lay the whole bead, ttransfert_{transfer}
ttransfer​ is robot or conveyor motion before joining, and tplacementt_{placement}
tplacement​ is the time to press parts together. For long beads, the first part of the bead ages while the last is still being laid, so the available open time is shortened. Open time shortens at higher temperature, so allow for worst-case cell temperatures.
Materials of Construction, Wear, and Compatibility
ConcernGuidanceAbrasive fillers (ceramics, silica, metal powders)Use hardened steel or carbide-coated pistons and cylinders, ceramic parts where suitable, and low pump speeds. Plan for periodic replacement of seals and check valvesIsocyanate and moistureUse desiccant breathers, sealed follower plates, and barrier fluid at rod seals to prevent crust formationAminesSome attack copper alloys and certain elastomers. Check compatibilitySeal elastomersChoose from PTFE, FFKM, or other compatible compounds. Verify swelling and extraction against each componentSilicone contaminationAvoid contact between catalysts or inhibitors and the platinum-cure side. Dedicate tools and hosesHose linersPTFE-lined hoses resist chemical attack and are easy to clean. Plan replacement intervals
Cleaning, Purge, and Maintenance
TaskTypical practiceMixer replacementReplace disposable mixers on a schedule based on idle time, shift change, or pressure rise. Automate with a mixer magazine for unattended cellsNozzle wipingWipe at each cycle or at fixed intervals to prevent cured residueFlush (reusable or dynamic mixers)Use compatible solvent or flush fluid per the supplier. Handle waste and vapours per local rulesShutdownClose valves, relieve pressure, replace mixer with a fresh one or cap to avoid uncontrolled gel in the lineCheck valve inspectionInspect and replace on a schedule or when pressure signatures changeSeal and piston inspectionInspect for wear and leakage. Replace in abrasive serviceCalibrationVerify ratio gravimetrically, calibrate flow meters, check temperature sensorsHose inspectionCheck for kinks, abrasion, swelling, and cracks. Replace at defined intervals
Troubleshooting
SymptomLikely causeActionSoft or tacky cureOff-ratio, insufficient mixing, low temperature, moisture or contaminationVerify ratio gravimetrically, check the mixer and temperatures, check supply conditionStreaks or marbling in cured beadToo few elements, wrong mixer, high ratio, viscosity mismatchUse a longer or finer mixer, or a dynamic mixer. Check supply temperaturesMixer clogs or pressure climbsIdle time exceeded pot life, wrong purge scheduleShorten idle limit, replace mixer, adjust purge routineVoids, bubbles, or spittingAir in supply, cartridge change, leaking suction, moisture reaction, cavitationBleed system, use follower plates, degas, check seals, reduce moisture exposureRatio drift over timePump wear, check valve leakage, temperature change, filler settlingRecalibrate, service pumps and valves, agitate or recirculateBead size variesFlow not tied to speed, hose compliance, temperature change, stand-off errorEnable flow-follows-speed, add lead compensation, stabilise temperature, recheck stand-offStringing or drip at stopStored hose pressure, insufficient suck-backAdd or increase suck-back, close valves earlier, use stiffer hosesCured material in one metering lineBack-flow through missing or leaking check valveInstall or replace check valves, flush or replace affected hose and valvesCrust or crystals on rods (isocyanate side)Moisture exposureRestore barrier fluid and desiccant, clean sealsPremature gel in the headHeat soak from robot or ambient, long idleInsulate or cool the head, shorten idle limit, change mixerPump wear in filled materialAbrasive fillerUse hardened or carbide-coated parts, lower speed, schedule replacementErratic flow at startLead or lag between A and B, air in linesAdd start-up purge, check priming, check viscosity matching
Selection Guide
plaintext===MERMAID_DIAGRAM===
flowchart TD
    A["Define material, ratio, viscosity, filler, and consumption"] --> B{"Consumption per day"}
    B -- "Low, small shots" --> C["Dual cartridge on robot with servo or pneumatic plunger"]
    B -- "Medium to high" --> D{"Abrasive filler or high viscosity?"}
    D -- "Yes" --> E["Ram or follower-plate feed with piston or progressive cavity metering"]
    D -- "No" --> F["Gear or piston metering from pails or drums"]
    E --> G{"Mix ratio and shot size"}
    F --> G
    C --> G
    G -- "Moderate ratio, bead or fill" --> H["Static mixer with replaceable elements"]
    G -- "High ratio or very small shot" --> I["Dynamic mix head or micro static mixer"]
    G -- "Very fast cure, high output" --> J["High-pressure impingement mix head"]
CriterionConsiderationsDaily consumptionSets cartridge versus bulk feed and how often supplies must be changedMix ratioSets mixer type, element count, and the accuracy needed on the minor sideViscosity and fillersSets pump type, hose bore, wear protection, and feed methodShot size and bead lengthSets mixer volume and the tolerance for wastePot life and cycle timeSets purge interval, mixer-change strategy, and head locationCell layoutDecides between head-mounted cartridges and fixed metering with hoses to the robotPayloadCompare head, hose, and drive mass with the robot ratingProcess monitoringPressure, flow, and ratio sensors required for the quality planCleanability and wasteDisposable mixers, flush systems, and handling of uncured waste
Comparison with Alternative Approaches
ApproachStrengthsLimitationsTwo-component MMDFast, controllable cure, high strength, long shelf life of each componentRatio control, mixer waste, pot-life management, cleaningPremixed and frozen two-componentNo mixing equipment at point of useCold chain, thaw time, limited work life after thawOne-component moisture cureSimple supply, no mixingSlower cure, depends on humidity, limited depth of cureOne-component heat cureNo mixing, long open timeNeeds oven or heating step, may damage heat-sensitive partsHot-meltFast set, no cureLimited strength, heat on substrate, temperature limits in servicePressure-time dispensingSimple, low costNot suited to two-component ratio control
Safety, Health, and Compliance

Chemical hazards. Many hardeners and isocyanates are skin and respiratory sensitisers or corrosive. Review the safety data sheet for each material. Use ventilation, appropriate gloves and eye protection, and defined spill procedures.
Pressure hazards. Hoses, fittings, and cylinders store pressure. Use rated components, protect against hose whip, and provide pressure relief before maintenance.
Heated surfaces. Heated hoses and heads present burn hazards.
Flammable solvents. If flush solvents or monomers are flammable, perform a hazardous-area risk assessment and use equipment suitable for the classified zones.
Robot safety. Apply a documented risk assessment under ISO 12100 and the robot standards ISO 10218-1 and ISO 10218-2. Provide guarding and safe retract poses. Design safety-related control functions to the performance level the risk assessment requires, for example per ISO 13849-1.
Electrical. Follow machine electrical safety requirements such as IEC 60204-1 for the control panel and heated hose circuits.
Uncured waste. Reactive waste can generate heat, so dispose of it according to the supplier's guidance and local regulations.
Fault handling. On a fault, close valves, stop the robot, and retract. Do not leave the nozzle over a part with flow still active.

Regulations and standards change, so verify current editions and local requirements for each installation.
Conclusion
Meter-mix-dispense systems work when three stages are matched to the material: metering delivers each component at the correct ratio, mixing homogenises the streams within a small dead volume, and the dispense head places the mixture while the clock on pot life runs. Robot integration adds flow synchronisation with tool speed, hose-lag compensation, purge and mixer-change logic, and verification of ratio and bead quality. The practical design rules follow from the physics: keep hoses short and large-bore, keep the first contact point of A and B close to the nozzle, hold both components at the same temperature, protect against back-flow with check valves, and track idle time against pot life. Parameters, tolerances, and wear intervals vary by material and equipment, so validate them with trials and monitor them in production.
Related Topics

Static mixer design and element geometries
Dynamic mix heads and flush systems
High-pressure impingement mixing for polyurethane and polyurea
Pump selection for abrasive and highly filled materials
Heated hoses and thermal management of reactive materials
Flow-follows-speed control and start/stop compensation
Bead inspection with 2D and 3D vision
Ratio monitoring and closed-loop metering with Coriolis meters
Cartridge-based dispensing and cartridge exchange automation
Rheology of filled and shear-thinning adhesives
Pot life, exotherm, and cure kinetics of epoxy, polyurethane, and silicone systems
Process capability and traceability for adhesive bonding
Safe handling of isocyanates and amine hardeners