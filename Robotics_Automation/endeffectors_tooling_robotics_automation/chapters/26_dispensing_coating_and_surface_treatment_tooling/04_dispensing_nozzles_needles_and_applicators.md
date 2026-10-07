## Dispensing Nozzles, Needles, and Applicators


### Scope and Role in Robotic Dispensing

The nozzle, needle, or applicator is the last component in the fluid path. It sets the bead's initial geometry, placement accuracy, and start/stop behavior. Valves, pumps, and meters determine how much material is delivered, while the tip determines how that material leaves the system and lands on the part.

Typical functions of the tip:

- **Shaping:** converts the internal flow channel into a defined stream, bead, ribbon, spray, film, or droplet.
- **Metering contribution:** contributes a large share of the total pressure drop in the fluid path, so tip geometry strongly affects flow rate.
- **Placement:** locates material at the TCP with a repeatable standoff and orientation.
- **Interface to the process:** manages wetting, stringing, tailing, and drool at the end of each deposit.

**Tool Center Point (TCP):** the reference point of the tool that the robot controller positions and orients. For a dispensing tool it is normally the center of the tip's exit plane, and its calibration accuracy sets bead placement accuracy.

**Gauge (G):** a needle size designation based on outer diameter. Higher gauge means a smaller needle. The gauge-to-diameter mapping follows a standard needle-gauge convention, but inner diameter also depends on wall thickness (regular, thin-wall, or ultra-thin-wall), so inner diameter must be taken from the manufacturer's data.

### Tip Taxonomy

| Type | Description | Typical materials dispensed | Limitations |
| --- | --- | --- | --- |
| Straight blunt needle (cylindrical) | Metal or plastic tube with a flat-cut exit | Adhesives, greases, solder paste, fluxes, sealants | Prone to stringing with some fluids; tip wear |
| Tapered (conical) plastic tip | Smooth conical bore that narrows toward the exit | Low- to medium-viscosity fluids, anaerobics, cyanoacrylates, UV adhesives | Lower pressure drop than needles for the same exit diameter; less rigid |
| Precision-tapered metal tip | Machined or swaged taper with polished bore | Fine-dot and line dispensing | Higher cost |
| Angled or bent needle | Needle with a bend (commonly about 45° or 90°) | Dispensing into recesses or against walls | Needs orientation control; alters TCP definition |
| Flexible/cannula tip | Soft PTFE or similar tube | Hard-to-reach locations | Flexes, which lowers placement accuracy |
| Brush applicator | Bristles carry and spread material | Primers, greases, flux | Not metered accurately; wear and contamination |
| Flat/fan (slot) nozzle | Rectangular or slot orifice | Ribbon beads, coating strips, hot-melt films | Alignment critical; edge definition depends on flow uniformity |
| Multi-orifice or comb nozzle | Several outlets in a row | Wide beads, multiple parallel lines | Flow balance among outlets is hard to hold |
| Swirl or rotary applicator | Nozzle spins or deflects the stream | Circular or spiral patterns, wide coverage | Added mechanics; bearings and seals wear |
| Roller or contact applicator | Roller transfers material | Primer, thin films | Needs contact pressure; roller wear |
| Spray nozzle (atomizing) | Breaks fluid into droplets with air or pressure | Thin coatings, release agents, conformal coatings | Overspray; booth and extraction required |
| Jet valve nozzle | Small orifice with an impact-driven droplet ejection | Low-viscosity dots and lines | Limited to droplet-based deposition |
| Static mixer nozzle | Helical elements split and recombine two components | 2K epoxies, polyurethanes, silicones | Single-use in many cases; waste at start; pressure drop |
| Hot-melt nozzle | Heated, insulated nozzle with a small orifice | Hot-melt adhesives | Burn hazard; temperature control required |

### Geometry and Its Effect on Flow

#### Orifice and Bore

The pressure drop in a tip with a circular bore of radius $R$ and length $L_n$ follows the Hagen–Poiseuille relation for a Newtonian fluid:

$$\Delta P = \frac{8 \mu L_n Q}{\pi R^4}$$

where $\mu$ is the dynamic viscosity and $Q$ is the volumetric flow rate. The $R^4$ dependence has practical consequences:

- A 10% reduction in radius (from wear deposits or partial clogging) raises the pressure needed for the same flow by about 52% for a Newtonian fluid, since $(1/0.9)^4 \approx 1.52$.
- Doubling the length doubles the pressure drop, so shorter needles reduce the pressure needed.
- Shear-thinning and yield-stress materials deviate from this relation, so measured flow versus pressure data should be used where available.

**Entrance and exit effects:** abrupt contractions at the tip entrance create additional pressure losses and local shear spikes. Tapered transitions reduce them and also limit dead zones where material can cure or accumulate.

#### Wall Shear Rate

For a Newtonian fluid in a circular bore, the apparent wall shear rate is:

$$\dot{\gamma}_w = \frac{4Q}{\pi R^3}$$

Small bores produce high shear rates, which matters for shear-sensitive materials (filled adhesives, shear-thinning pastes, cell-laden or biological fluids). Excess shear can degrade fillers, break emulsions, or heat the material. Wall shear rate is also an input to power-law flow calculations, where the Rabinowitsch correction applies for non-Newtonian fluids.

#### Filler Particle Clearance

A common rule of thumb is that the inner diameter should be several times larger than the largest filler particle, often at least 5 to 10 times [Inference: the acceptable ratio depends on particle shape, loading, and flow conditions, and should be confirmed by trials]. Violating it causes bridging, clogging, and abrasive wear.

#### Exit Face and Edge Condition

- **Flat, square-cut exit:** common for needles. Burrs or damage cause bead deflection and stringing, so deburring and inspection matter.
- **Chamfered or beveled exit:** the shape guides the material off the tip but can bias the bead direction.
- **Sharp-edge outer rim:** thin walls limit wetting of the exterior face and reduce drool.
- **Exit face wetting:** material that climbs the outside of the nozzle forms a meniscus that distorts the bead. Hydrophobic or oleophobic coatings reduce this.

(svg_diagram) Tip geometry comparison:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img">
<title>Dispensing Tip Geometry Comparison (svg_diagram)</title>
<text x="20" y="24" font-size="15" font-weight="bold" fill="currentColor">Dispensing Tip Geometry Comparison (svg_diagram)</text>
<rect x="80" y="60" width="50" height="170" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<rect x="95" y="60" width="20" height="170" fill="currentColor" fill-opacity="0.45" />
<text x="55" y="258" font-size="13" fill="currentColor">Straight needle</text>
<text x="40" y="276" font-size="12" fill="currentColor">uniform bore, long L_n</text>
<polygon points="260,60 330,60 310,230 280,230" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<polygon points="278,60 312,60 303,230 287,230" fill="currentColor" fill-opacity="0.45" />
<text x="245" y="258" font-size="13" fill="currentColor">Tapered tip</text>
<text x="225" y="276" font-size="12" fill="currentColor">lower pressure drop</text>
<path d="M 460,60 L 510,60 L 510,170 L 540,230 L 500,230 L 460,170 Z" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<text x="440" y="258" font-size="13" fill="currentColor">Angled / bent tip</text>
<text x="430" y="276" font-size="12" fill="currentColor">reach into recesses</text>
<rect x="590" y="60" width="60" height="140" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<polygon points="590,200 650,200 645,230 595,230" fill="currentColor" fill-opacity="0.2" stroke="currentColor" stroke-width="2" />
<text x="580" y="258" font-size="13" fill="currentColor">Flat / slot nozzle</text>
<text x="575" y="276" font-size="12" fill="currentColor">ribbon-shaped bead</text>
<line x1="30" y1="300" x2="650" y2="300" stroke="currentColor" stroke-dasharray="4,3" />
<text x="30" y="322" font-size="12" fill="currentColor">Dark inner shape = fluid channel; outer = tip wall. Not to scale.</text>
</svg>

### Materials and Coatings

| Material | Typical use | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Stainless steel (e.g., 304, 316) | Needles, metal tips, mixer housings | Rigid, precise, chemically robust, reusable | Can scratch parts; can be damaged on collisions |
| Polypropylene (PP) | Low-cost disposable tips | Chemical resistance, low cost | Flexible; weak for small fine-pitch placement |
| Polyethylene (PE) | Flexible tips and cannulas | Low friction | Low temperature tolerance |
| PTFE and PTFE-lined tips | Sticky or reactive fluids (cyanoacrylates, some sealants) | Low surface energy; reduces adhesion buildup | Soft; deformation under pressure |
| PEEK | High-temperature or aggressive chemistry | High strength and chemical resistance | Cost |
| Brass | General-purpose metal tips | Machinability | Reactive with some chemistries (e.g., ammoniacal or sulfur-containing compounds) |
| Ceramic and sapphire/ruby orifices | Abrasive, filled, or precision materials | Extreme wear resistance; stable orifice size | Brittle, higher cost |
| Tungsten carbide | Abrasive pastes, hot melt | Wear resistance | Brittle; heavier |
| Anti-static or conductive plastics | Electronics assembly | Reduces static buildup and ESD risk | Must match to the process |
| UV-blocking (amber/black) plastics | UV-curable adhesives | Prevents premature curing in the tip | Opaque, so flow cannot be seen |

Coatings and surface treatments:

- **PTFE, fluoropolymer, or silicone-based hydrophobic coatings:** reduce wetting of the exit face and lower stringing.
- **Electropolishing and mirror finishing:** reduce friction and trapped particles inside metal bores.
- **Hard coatings (e.g., TiN, DLC):** extend life against abrasive fillers [Unverified: coating life depends on substrate, thickness, and the specific abrasive].

Chemical compatibility must be checked against the supplier's data for every material combination. Swelling, stress cracking, leaching, and surface contamination from incompatible plastics are common field failures.

### Tip Selection Process

1. **Define the target bead:** required width, height, volume, and position tolerance (see the bead-area relation $A_b = Q/v$).
2. **Check material properties:** viscosity (and its shear and temperature dependence), filler size, cure mechanism, and chemical aggressiveness.
3. **Choose a tip diameter:** select an inner diameter that gives the needed bead width while staying within the pressure and shear limits of the dispenser and the material. Final bead width is typically about 1 to 3 times the nozzle diameter, depending on standoff, speed, and material, which is a rule of thumb rather than a guarantee.
4. **Select the tip type:** tapered tips for low pressure drop and consistent flow, straight needles for stiffness and precise reach, flat or slot tips for ribbons, static mixers for 2K materials.
5. **Choose the material:** based on chemistry, cure mechanism (UV, moisture, anaerobic), temperature, and wear.
6. **Set the standoff and orientation:** typically around half to one nozzle diameter from the surface, with the tip normal to the surface or at a set trailing angle [Inference: optimum depends on the material and process and needs trials].
7. **Plan the lifecycle:** decide on disposable versus cleaned and reused tips, and define replacement intervals.
8. **Validate:** run a trial with real parts and measure bead geometry, repeatability, and cycle behavior over time.

### Static Mixer Nozzles

Static mixers combine two components inside a disposable tube using fixed helical or baffled elements. The number of mixing elements $N_e$ determines the degree of mixing. For laminar helical (Kenics-type) mixers, the number of striations approximately doubles with each element:

$$N_{striations} \approx 2^{N_e}$$

This is an idealized relation for laminar flow, and real performance depends on viscosity ratio, flow rate, and element design. Supplier recommendations on element count should be followed.

Key properties:

- **Pressure drop:** increases with element count and viscosity. Mixer pressure drop can dominate the system pressure budget.
- **Dead volume:** the volume of mixed material remaining in the nozzle that begins to cure. It is wasted at every purge and limits the minimum shot volume.
- **Pot life and stop time:** if the material sits in the mixer longer than its working time, it can cure and block the mixer. Procedures define automatic purge or replacement intervals.
- **Ratio errors at start:** the first material out after a pause can be off-ratio, so a short purge shot is typically discarded.
- **Diameter and length:** larger-diameter mixers handle higher flow rates but have higher dead volume.

### Applicator Mechanics and Robot Integration

#### Mounting and Alignment

- **Luer-lock and Luer-slip interfaces:** standard threaded or friction fittings on syringe-type tips. Luer-lock is preferred in robotic applications because the tip is retained under pressure.
- **Quick-change holders:** keyed and repeatable receivers allow tips to be replaced without recalibrating the TCP, within the repeatability of the holder.
- **Tip alignment:** the nozzle axis must be aligned with the tool axis. Bent needles, off-axis tips, and tilted mounts introduce TCP errors that appear as bead offset and standoff variation.
- **Rigidity:** long, thin needles flex under bead drag or contact. The tip deflection under a lateral force follows the cantilever relation $\delta = F_l L^3 / (3EI)$, so reducing exposed length is the most effective stiffness measure.

#### TCP Calibration for Tips

Tips are small and cannot be located by eye accurately enough for tight tolerances. Typical methods:

- **Optical/vision calibration:** cameras image the tip from two or more directions and compute its position and axis.
- **Laser-beam break sensor:** the robot moves the tip through a beam, and the break position defines the TCP.
- **Contact probing:** the tip touches a reference plate or sensor at defined positions.
- **Automatic recalibration:** repeating the procedure after every tip change or collision keeps the TCP accurate.

#### Standoff Control and Contact Protection

- **Height sensing:** laser displacement sensors, capacitive sensors, or contact probes measure the local surface height, and the robot adjusts Z.
- **Compliant (breakaway) tip mounts:** spring-loaded or magnetic holders protect needles and parts if the nozzle collides with the workpiece, and a sensor signals the controller to stop.
- **Collision detection:** monitoring motor current, force sensors, or breakaway switches stops the robot before damage.

#### Heating and Temperature Control

- **Heated nozzles and holders:** used for hot melts and for temperature-sensitive viscosity control. Heating elements and thermocouples or RTDs close the control loop.
- **Thermal isolation:** insulating mounts protect the robot and sensors from heat, and also reduce temperature gradients that cause viscosity variation along the tip.
- **Temperature uniformity:** cold spots in the nozzle cause local viscosity changes, which show up as flow pulsation or clogging.

#### Valve Integration and Dead Volume

The distance and volume between the valve seat and the tip exit affect latency, start/stop response, and material waste. A first-order estimate of the transport delay in the tip is:

$$t_{tip} = \frac{V_{tip}}{Q}$$

where $V_{tip}$ is the internal volume downstream of the valve. Smaller internal volume gives quicker response, so low-dead-volume tips and valves mounted close to the tip are preferred for high-speed or fine-bead work.

### Wear, Clogging, and Maintenance

| Mechanism | Effect | Mitigation |
| --- | --- | --- |
| Abrasive wear | Orifice enlarges, flow increases | Ceramic or carbide orifices; replacement schedule |
| Partial clogging | Orifice narrows, flow drops, pressure rises | Filtration; flush; pressure monitoring |
| Material curing in the tip | Complete blockage | Purge on a timer; humidity control; use of low-cure-rate time windows; replace the tip |
| Skin formation (moisture-cure) | Blocked or distorted bead | Cover or dispense tip caps; periodic purge |
| Drool | Material dripping at idle | Suck-back; low-dead-volume tip; hydrophobic coating |
| Static charge | Attracts dust and distorts bead on electronics | Anti-static tips and ionization |
| Mechanical damage | Bent tip, burrs, bead deflection | Breakaway mounts; vision check at tip changes |
| Contamination | Foreign particles in the bead | Clean-room handling; sealed packaging; filtered supply |

Maintenance practices:

- Define a tip replacement interval by measured shot count or elapsed time, not by appearance alone.
- Use a nozzle wipe or cleaning station (brush, cloth, vacuum, or solvent) between cycles for sticky or curing materials.
- Monitor pressure at the valve or cartridge. A rise in pressure at constant flow signals clogging, and a drop signals wear or leakage.
- Log tip changes for traceability in regulated industries.

### Applicators Beyond Single-Point Tips

- **Roller and wheel applicators:** transfer a controlled film onto a surface by contact. The film thickness depends on roller geometry, gap, speed, and material rheology.
- **Slot-die applicators:** an internal manifold distributes the fluid across a slit to produce a uniform wide film. Manifold design (for example, coat-hanger geometry) equalizes flow across the width.
- **Brush and felt applicators:** carry fluid by capillary action and wipe it onto the surface. They suit primers and lubricants but depend on bristle condition.
- **Swirl and spiral applicators:** high-speed deflection of a hot-melt or fluid stream creates circular patterns for wide coverage with low material use.
- **Spray applicators:** atomize the fluid for thin, wide-area coverage. Key parameters are fluid pressure, atomizing air pressure, nozzle orifice size, and standoff, and fan width and spray pattern shape depend on the cap design.
- **Needle arrays and multi-tip heads:** apply multiple dots or lines in a single motion. Flow balance among outlets and alignment to the substrate are the main design problems.
- **Jet nozzles:** shape droplets by the orifice diameter and pulse parameters rather than by contact, enabling high-speed non-contact deposition of small dots.

(Mermaid) Tip selection decision flow:

```mermaid
flowchart TD
    A["Define target: deposit type and size"] --> B{"One or two component?"}
    B -->|"Two-component"| C["Static mixer nozzle"]
    B -->|"One-component"| D{"Deposit type?"}
    D -->|"Dot or short line"| E{"Viscosity and fillers?"}
    D -->|"Wide ribbon or film"| F["Slot, flat, or roller applicator"]
    D -->|"Thin coating, wide area"| G["Spray or swirl applicator"]
    E -->|"Low viscosity, no abrasive"| H["Tapered plastic tip or jet nozzle"]
    E -->|"Medium or high viscosity"| I["Straight needle or tapered metal tip"]
    E -->|"Abrasive or highly filled"| J["Ceramic, carbide, or large-bore tip"]
    C --> K["Check ID vs filler size, pressure drop, pot life"]
    H --> K
    I --> K
    J --> K
    F --> K
    G --> K
    K --> L["Select tip material and coating"]
    L --> M["Set standoff, orientation, TCP calibration"]
    M --> N["Trial: measure bead, pressure, repeatability"]
    N -->|"Pass"| O["Release with replacement schedule"]
    N -->|"Fail"| P["Adjust diameter, type, or process settings"]
    P --> B
```

### Worked Example

The script below estimates the pressure drop and wall shear rate for several needle sizes at a fixed flow rate, then checks filler clearance and static mixer striation count. Dimensions and viscosity are illustrative values and are not tied to a specific product.

**Example**

```python
import math

def pressure_drop_pa(mu, L, Q, R):
    """Hagen-Poiseuille pressure drop for a Newtonian fluid in a circular bore."""
    return 8.0 * mu * L * Q / (math.pi * R**4)

def wall_shear_rate(Q, R):
    """Apparent wall shear rate for a Newtonian fluid in a circular bore."""
    return 4.0 * Q / (math.pi * R**3)

# Illustrative inputs
mu = 20.0            # Pa*s (viscous paste/adhesive, Newtonian approximation)
Q_mm3s = 5.0         # mm^3/s volumetric flow
Q = Q_mm3s * 1e-9    # m^3/s
L = 12.7e-3          # m (needle length)
filler = 30e-6       # m (largest filler particle)

needles = {
    "Needle A (ID 0.84 mm)": 0.84e-3,
    "Needle B (ID 0.60 mm)": 0.60e-3,
    "Needle C (ID 0.41 mm)": 0.41e-3,
    "Needle D (ID 0.25 mm)": 0.25e-3,
}

print(f"{'Tip':<24}{'dP [bar]':>10}{'shear [1/s]':>13}{'ID/filler':>11}")
for name, d in needles.items():
    R = d / 2.0
    dP = pressure_drop_pa(mu, L, Q, R) / 1e5
    gd = wall_shear_rate(Q, R)
    print(f"{name:<24}{dP:>10.2f}{gd:>13.1f}{d/filler:>11.1f}")

# Effect of 10% radius loss from clogging on needle B
R0 = 0.60e-3 / 2.0
dP0 = pressure_drop_pa(mu, L, Q, R0)
dP1 = pressure_drop_pa(mu, L, Q, 0.9 * R0)
print(f"\n10% radius reduction on Needle B: pressure x{dP1/dP0:.2f}")

# Static mixer striations (idealized laminar helical mixer)
for Ne in (6, 12, 24):
    print(f"Elements = {Ne:>2} -> striations ~ 2^{Ne} = {2**Ne}")
```

**Output**

```plaintext
Tip                       dP [bar]  shear [1/s]  ID/filler
Needle A (ID 0.84 mm)         0.82         61.7       28.0
Needle B (ID 0.60 mm)         3.02        235.8       20.0
Needle C (ID 0.41 mm)        15.10       1004.0       13.7
Needle D (ID 0.25 mm)        99.97       4073.7        8.3

10% radius reduction on Needle B: pressure x1.52
Elements = 6 -> striations ~ 2^6 = 64
Elements = 12 -> striations ~ 2^12 = 4096
Elements = 24 -> striations ~ 2^24 = 16777216
```

The pressure drop rises by roughly a factor of 33 going from the largest to the smallest needle in this set, and the smallest bore also approaches the lower end of the recommended filler clearance ratio. A 10% loss of radius raises the required pressure by about 52%, which shows why pressure monitoring is a useful clog indicator. The striation count is an idealized laminar-mixing figure.

#### Generic Tip Change and Calibration Sequence

The structure below is illustrative; command names and I/O vary by controller and tool-changer.

```plaintext
; Illustrative only - syntax varies by robot controller
MOVE_J    TIP_CHANGE_STATION
PURGE_AND_CAP   ; relieve pressure, cap the old tip
RELEASE_TIP     ; quick-change holder opens
LOAD_TIP  NEW_TIP_ID
CHECK_TIP_PRESENT   ; sensor verifies tip is seated
MOVE_L    TCP_CAL_STATION
RUN_TCP_CAL  METHOD=LASER_BEAM   ; measures tip position and axis
UPDATE_TOOL  NOZZLE_TCP          ; writes the new TCP offset
PURGE_SHOT  VOLUME=0.2 mL        ; discard first material (off-ratio / air)
MOVE_L    PROCESS_START_POS
```

### Failure Modes and Troubleshooting

| Symptom | Likely causes | Typical remedies |
| --- | --- | --- |
| Flow too low at set pressure | Partial clog; undersized tip; viscosity too high; air bubble | Clean or replace tip; increase ID; warm the material; degas |
| Flow too high or growing over time | Orifice wear; tip too large; viscosity drop with temperature | Replace tip with a wear-resistant type; check temperature control |
| Bead deflected sideways | Burr or damage on tip exit; tip misalignment; material wetting the outer face | Replace tip; recalibrate TCP; use hydrophobic or thin-wall tip |
| Stringing or tailing | High viscosity or tack; insufficient suck-back; large exit face | Smaller outer diameter, coated face; add suck-back; adjust speed and lift |
| Drool at idle | Residual pressure; low-viscosity fluid; large dead volume | Suck-back; shorter, smaller tip; valve closer to tip |
| Tip clogged by cured material | Pot life exceeded; moisture ingress | Automatic purge schedule; replace tip or mixer; tip caps |
| Inconsistent bead between tips | Bore variation; different tip lots | Use matched, precision tips; calibrate flow per tip |
| Repeating pulses in the bead | Pump ripple; flexible tip; air in line | Rigid tip; degas; use smoother pump |
| Needle bent after collision | No breakaway mount | Add compliant holder and collision sensing |
| Unexpected curing in the tip (UV materials) | Ambient UV light | Use UV-blocking tip material; shield the cell |
| Material attack on plastic tip | Chemical incompatibility | Change tip material per supplier compatibility data |

### Safety, Compliance, and Handling

- **Sharp needles:** metal needles can cause puncture injuries and may carry chemical residue. Use guards, caps, and approved sharps handling.
- **Chemical hazards:** adhesives and sealants can contain sensitizers (for example, isocyanates, cyanoacrylates, epoxies). Follow the supplier's safety data sheet, provide ventilation, and use protective equipment.
- **Pressurized fluid:** a failed tip or fitting can eject material at high pressure. Use rated components and relieve pressure before service.
- **Hot-melt and heated tips:** burn hazard. Apply insulation, guards, and lockout procedures during maintenance.
- **Spray applicators:** overspray, solvent vapors, and ignition risks require extraction, grounding, and where applicable explosion-protection measures.
- **Machine safety:** perform a risk assessment per ISO 12100 and apply robot-cell requirements from ISO 10218-1 and ISO 10218-2. Safety-related control functions are typically designed to ISO 13849-1.
- **Behavior disclaimer:** flow, wetting, and wear behavior vary with material lot, temperature, humidity, and hardware condition. Parameters from literature or vendors are starting points and require validation by trials.

**Key Points**

- The tip sets the pressure drop, shear exposure, and start/stop behavior of the deposit, and the $R^4$ dependence of flow means small bore changes have large effects.
- Tapered tips reduce pressure drop and dead zones, straight needles give stiffness and reach, flat or slot nozzles make ribbons, and static mixers are required for 2K materials.
- Inner diameter must clear filler particles by a safe margin, and abrasive materials need ceramic, carbide, or sapphire orifices.
- Tip material and coating must be matched to the chemistry, cure mechanism, and wetting behavior to control stringing, drool, and buildup.
- Accurate TCP calibration, rigid mounting, standoff control, and breakaway protection keep bead placement consistent.
- Pressure monitoring, purge schedules, and defined replacement intervals manage clogging and wear.
- Static mixers need purge strategy and pot-life management to avoid blockage and off-ratio start-up material.

**Conclusion**

Nozzles, needles, and applicators are small components with large process influence. Their geometry governs pressure and shear, their materials govern wear and compatibility, and their mechanical integration governs placement accuracy. Selecting the right tip type and size for the material, calibrating its TCP, controlling standoff, and maintaining it on a defined schedule produces stable and repeatable robotic dispensing.

**Related Topics**

- Bead shape, volume control, and path planning
- Rheology of adhesives, sealants, and coatings
- Static and dynamic mixing for multi-component materials
- Jetting and non-contact dispensing valves
- Spray atomization and coating thickness control
- Tool changers and quick-change interfaces for dispensing heads
- Clog detection and predictive maintenance using pressure signals
- Vision- and laser-based TCP calibration and bead inspection