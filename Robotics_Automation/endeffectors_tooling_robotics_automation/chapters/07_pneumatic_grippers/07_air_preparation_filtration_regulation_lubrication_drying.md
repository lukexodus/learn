## Air Preparation (Filtration, Regulation, Lubrication, Drying)


### Overview

**Air preparation** is the set of treatment steps that turns raw compressed air from a compressor into clean, dry, correctly pressurized (and, when required, lubricated) air suitable for pneumatic components. A **pneumatic gripper** is an end-effector that uses air pressure acting on a piston to move its jaws. Its small internal passages, precision-fit pistons, and elastomer seals make it sensitive to contamination and to unstable pressure.

Raw compressed air carries several contaminants:

- **Solid particles:** atmospheric dust drawn in at the compressor intake, plus rust, scale, and pipe debris generated inside the network.
- **Liquid water and water vapor:** atmospheric humidity is concentrated by compression and condenses as the air cools.
- **Oil:** aerosols and vapor carried over from lubricated compressors, and oil vapor from the ambient air.
- **Microorganisms and odors:** relevant in food, pharmaceutical, and medical settings.

Air preparation addresses four functions:

1. **Filtration:** removes particles, liquid water, and oil aerosols.
2. **Drying:** lowers moisture content so water does not condense downstream.
3. **Regulation:** delivers a stable, adjustable working pressure.
4. **Lubrication:** adds a controlled oil mist only where a component requires it.

**Key Points**

- Most modern grippers are factory-greased ("lubricated for life") and are specified for non-lubricated air; check the datasheet before adding a lubricator.
- Contamination is a leading cause of seal wear, sticking valves, and lost grip force.
- Required air quality is defined by the gripper manufacturer; values in this document are illustrative, and ratings vary by manufacturer and model.

```mermaid
flowchart LR
    A[Compressor] --> B[Aftercooler]
    B --> C[Air receiver tank]
    C --> D[Main line filter]
    D --> E[Dryer]
    E --> F[Distribution piping]
    F --> G[Drop line with drain leg]
    G --> H[Shut-off valve]
    H --> I[Filter]
    I --> J[Regulator]
    J --> K[Lubricator - only if required]
    K --> L[Soft-start / dump valve]
    L --> M[Valve and gripper]
```

---

### Compressed Air Quality: ISO 8573-1

The international standard **ISO 8573-1** classifies compressed air purity in three categories, each with a numeric class. Air quality is written as `[particles : water : oil]`, for example `[1:4:1]`.

| Contaminant | What the Class Specifies | Lower Class Number Means |
| --- | --- | --- |
| Solid particles | Maximum particle count by size bands (sub-micron to 5 µm) | Cleaner air |
| Water | Pressure dew point (or liquid water content for the highest classes) | Drier air |
| Oil | Total oil concentration (aerosol, liquid, and vapor) | Less oil |

Indicative pressure dew point values for selected water classes (consult the current edition of the standard for authoritative figures):

| Water Class | Pressure Dew Point (approx.) |
| --- | --- |
| 1 | -70 °C or lower |
| 2 | -40 °C or lower |
| 3 | -20 °C or lower |
| 4 | +3 °C or lower |
| 5 | +7 °C or lower |
| 6 | +10 °C or lower |

**Example**

A gripper datasheet calls for air quality `[7:4:4]` (particle class 7, water class 4, oil class 4), typical of general-purpose pneumatic components. A cleanroom application might demand `[1:2:1]` or better.

**Output**

For the general-purpose case, a standard 5 µm filter plus a refrigerated dryer (giving about +3 °C pressure dew point) can meet the requirement. The cleanroom case needs sub-micron coalescing filtration and a desiccant dryer. Always verify against the current standard and the component datasheet.

---

### Filtration

#### Filter Types

| Filter Type | Removes | Typical Rating | Notes |
| --- | --- | --- | --- |
| Particulate (general-purpose) filter | Dust, rust, scale, bulk liquid water | 5 µm to 40 µm | Standard on point-of-use filter-regulator units |
| Coalescing filter | Oil and water aerosols, fine particles | 0.01 µm to 1 µm | Coalesces droplets into larger drops that drain |
| Micro-mist / sub-micron filter | Fine oil mist | Around 0.01 µm | Often installed after a coalescing filter |
| Activated carbon (adsorption) filter | Oil vapor and odors | Not a particle rating | Must be preceded by a coalescing filter; saturates over time |
| Sterile filter | Microorganisms | 0.01 µm or finer | Food, medical, pharmaceutical |
| Water separator (cyclone type) | Bulk liquid water | Not applicable | Uses centrifugal action |

#### Operating Principles

- **Centrifugal separation:** a deflector spins the air so heavier liquid droplets and particles are thrown to the bowl wall and drain into the sump.
- **Sieving (surface or depth filtration):** the element, often sintered bronze, sintered polymer, or pleated media, physically blocks particles larger than its pore size.
- **Coalescence:** fine aerosol droplets collide with fibers, merge into larger drops, and fall by gravity into the drain.
- **Adsorption:** activated carbon binds oil vapor molecules to its surface.

#### Filter Sizing

Filters are sized by rated flow at a given pressure drop. A filter operated above its rated flow experiences higher pressure drop and lower efficiency (droplets can be re-entrained).

The pressure drop across a filter element rises as it loads with contaminants:

$$\Delta P = P_{in} - P_{out}$$

A typical maintenance rule is to replace the element when $\Delta P$ reaches the manufacturer's limit or a fixed interval elapses, whichever comes first. [Inference] Many plants use roughly 0.5 to 0.7 bar as a replacement threshold for coalescing elements, but the manufacturer's limit governs.

**Example**

A filter is rated for 1,000 L/min at 0.7 MPa with a clean pressure drop of 0.02 MPa. The gripper cell needs 300 L/min free air with peaks of 600 L/min.

**Output**

The filter operates at 60 percent of its rated flow at peak, which is acceptable. Pressure drop at that flow is lower than at rated flow, leaving margin for element loading. A filter rated below 600 L/min would be undersized.

#### Drains

Collected water must be removed:

- **Manual drain:** simple but often forgotten.
- **Semi-automatic drain:** opens automatically when air pressure is removed.
- **Automatic float drain:** opens when the bowl level rises.
- **Electronic timed or level-sensing drain:** minimizes air loss compared with timed drains that vent air on every opening.

#### Bowl Materials and Safety

Polycarbonate bowls are transparent for inspection but can be attacked by certain chemicals (some solvents, compressor oils, and cleaning agents) and can crack. Metal bowls with sight glasses suit hostile environments. Use bowl guards where the manufacturer specifies them. Depressurize before removing any bowl.

---

### Drying

#### Why Dry the Air

Compression concentrates water vapor. The maximum water vapor that air can hold falls sharply with temperature; when compressed air cools in the piping, the excess condenses as liquid. Liquid water causes corrosion, washes grease from seals, freezes in cold environments, and can jam valves.

The **pressure dew point** is the temperature at which water vapor at line pressure begins to condense. A general rule is that the dryer's pressure dew point should be at least 10 °C below the lowest ambient temperature the piping or equipment will experience [Inference: common industry guidance, not a universal requirement].

#### Dryer Types

| Dryer Type | Principle | Typical Pressure Dew Point | Characteristics |
| --- | --- | --- | --- |
| Aftercooler and separator | Cools hot discharge air, condenses bulk water | Near ambient plus a few degrees | Basic, always present in compressor systems |
| Refrigerated (cycling or non-cycling) | Cools air to about +3 °C in a heat exchanger and drains condensate | About +3 °C | Most common for general industrial use; unsuitable where piping sees freezing temperatures |
| Desiccant (heatless, heated, or blower purge) | Adsorbs water on alumina, silica gel, or molecular sieve | -20 °C to -70 °C | Twin towers alternate; regeneration uses purge air or heat |
| Membrane | Semi-permeable fibers pass water vapor out | Roughly 10 to 40 °C below inlet air temperature (depends on purge) | Compact, no electricity, consumes some air, common at point of use |
| Deliquescent | Salt tablets dissolve as they absorb moisture | Modest improvement over inlet | Low cost, limited accuracy, consumable media |

#### Dryer Selection Logic

```mermaid
flowchart TD
    A[Required pressure dew point?] --> B{Below 0 C needed?}
    B -- No --> C[Refrigerated dryer]
    B -- Yes --> D{Flow and space}
    D -- Large plant-wide --> E[Desiccant dryer]
    D -- Small point-of-use --> F[Membrane dryer]
    C --> G[Add filtration before and after as needed]
    E --> G
    F --> G
```

#### Water Content Estimation

The amount of water condensed can be estimated from the saturation vapor pressure of water at the relevant temperatures. For an ideal-gas approximation, the mass of water vapor per unit volume of free air at saturation is:

$$\rho_v = \frac{P_{sat}(T)}{R_v \, T}$$

where $P_{sat}$ is the saturation vapor pressure at temperature $T$ (in kelvin) and $R_v \approx 461.5\ \text{J/(kg·K)}$ is the specific gas constant for water vapor.

**Example**

Ambient air at $T = 30\ ^\circ\text{C}$ ($303.15\ \text{K}$) and 60 percent relative humidity. The saturation vapor pressure at 30 °C is about $4.25\ \text{kPa}$.

$$P_v = 0.60 \cdot 4250 = 2550\ \text{Pa}$$



$$\rho_v = \frac{2550}{461.5 \cdot 303.15} \approx 0.0182\ \text{kg/m}^3 = 18.2\ \text{g/m}^3$$

**Output**

The ambient air carries about 18 g of water vapor per cubic meter of free air. A compressor delivering 10 m³/min of free air therefore ingests roughly 180 g of water per minute, most of which must be removed by the aftercooler, separator, and dryer. Figures are approximate and depend on the saturation pressure data used.

#### Freezing Risk

In outdoor or cold-storage installations, expansion of air at a valve or exhaust port cools it further (a Joule-Thomson effect and adiabatic expansion). Ice can form at exhaust ports and small orifices even when the supply dew point is above freezing at line temperature. Specify a dew point well below the coldest expected temperature, and consider heat-traced piping.

---

### Pressure Regulation

#### Regulator Operation

A **pressure regulator** reduces a higher, fluctuating supply pressure to a lower, stable set pressure. In a typical diaphragm regulator, the adjusting knob compresses a spring that pushes on a diaphragm and opens a valve seat. Outlet pressure acts on the underside of the diaphragm; when it reaches the set point, it balances the spring and throttles the valve.

**Key characteristics**

- **Set pressure range:** the adjustable outlet pressure span.
- **Droop (pressure drop under flow):** outlet pressure decreases as flow demand rises.
- **Supply-pressure effect:** outlet pressure varies slightly with inlet pressure changes (the reverse of the same balance).
- **Relieving vs non-relieving:** a relieving regulator vents excess downstream pressure when the setting is reduced; a non-relieving type does not vent, so pressure only falls as air is used.
- **Hysteresis:** the outlet pressure differs slightly depending on whether the set point was approached from above or below; set pressure by rising to the target.

#### Regulator Types

| Type | Description | Use in Grippers |
| --- | --- | --- |
| General-purpose diaphragm regulator | Spring-loaded, manually adjustable | Standard grip force setting |
| Precision regulator | Higher accuracy, low droop, small hysteresis | Delicate parts, repeatable force |
| Pilot-operated regulator | A small pilot regulator controls a larger main valve | High flow with stable pressure |
| Electro-pneumatic (proportional) regulator | Electrical command sets outlet pressure | Programmable grip force, multiple recipes |
| Back-pressure regulator | Controls upstream pressure by venting excess | Rare in gripper circuits |

#### Regulation and Grip Force

Grip force is approximately proportional to regulated pressure:

$$F_{grip} \approx \eta \cdot MA \cdot P \cdot A$$

where $\eta$ is mechanical efficiency, $MA$ is the mechanical advantage of the jaw linkage, $P$ is gauge pressure, and $A$ is the effective piston area.

**Example**

A gripper needs at least 60 N of grip force. Its datasheet gives 100 N at 0.6 MPa. Assuming linear scaling:

$$P_{min} = 0.6 \cdot \frac{60}{100} = 0.36\ \text{MPa}$$

With a safety margin of 1.5 on force, choose the set pressure:

$$P_{set} = 0.36 \cdot 1.5 = 0.54\ \text{MPa}$$

**Output**

Set the regulator near 0.54 MPa (5.4 bar). Supply pressure must remain comfortably above this, including droop and line losses, or the set point cannot be maintained. [Inference] Actual force may deviate from linear scaling due to seal friction and spring preload; verify with a force gauge.

#### Regulator Placement and Sizing

- Mount the regulator **close to the valve and gripper** so the set pressure reflects the pressure the gripper actually receives.
- Size for peak flow: a regulator operating near its flow limit shows heavy droop.
- Choose a set pressure at 20 to 30 percent below supply pressure or lower, so the regulator stays in its stable operating band [Inference: common practice].
- Use a **lock-out knob or tamper-resistant cap** so the setting cannot be changed accidentally.
- Add a **pressure gauge** at the outlet, and consider a **pressure switch** to detect low pressure.

#### Multi-Pressure Circuits

Cells with multiple grip forces use separate regulators (one per gripper or function), a manifold with individually regulated stations, or proportional regulators driven by the robot controller.

---

### Lubrication

#### The Non-Lubricated Trend

Historically, pneumatic components relied on oil mist delivered by a **lubricator** to reduce friction and protect seals. Modern components often use permanent internal grease and seal materials designed for dry, non-lubricated air. Reasons include:

- Reduced maintenance and oil consumption.
- Cleaner exhaust, which matters in food, electronics, and paint-sensitive processes.
- Better environmental performance and less oil contamination of the workspace.

**Key Points**

- **Do not add a lubricator unless the datasheet permits or requires it.** Adding oil mist to a component designed for dry air can degrade seals, attract dust, and wash out factory grease.
- **Once lubricated air has been used, it must generally be used continuously.** Oil mist strips the original grease; interrupting lubrication afterward can cause failures. Follow the manufacturer's guidance.

#### Lubricator Operation

A **mist lubricator** uses a venturi in the airflow. The pressure drop at the venturi draws oil up a pickup tube from the reservoir; the oil forms droplets that travel with the air.

- **Drip rate:** adjustable, typically counted in drops per unit time or per volume of air, following the manufacturer's tables.
- **Oil type:** use the specified viscosity grade (commonly a light ISO VG 32 turbine or pneumatic oil); wrong oils can swell or damage elastomer seals.
- **Placement:** downstream of the regulator, close to the consuming component, so mist does not condense out in long piping.
- **Micro-mist lubrication:** delivers very fine oil aerosol at low quantity, often for high-cycle applications.

#### When Lubrication May Still Be Needed

- Older gripper designs or heavy-duty cylinder-based actuators that specify lubricated air.
- Air motors and impact tools sharing the same line (which usually require lubrication).
- Very high cycle rates where dry seals wear quickly, only when the manufacturer permits it.

#### Mixed Lines: Lubricated and Non-Lubricated Equipment

If lubricated tools share a line with non-lubricated grippers, oil carry-over can harm the grippers. Remedies:

- Provide a **separate branch** for grippers with its own filtration (a coalescing filter to remove oil).
- Place lubricators only on the branch that feeds lubricated equipment.
- Label lines and components clearly.

```mermaid
flowchart TD
    A[Main air line after dryer] --> B[Branch 1: grippers, valves]
    A --> C[Branch 2: air motors, tools]
    B --> D[Filter and coalescing filter]
    D --> E[Regulator]
    E --> F[Non-lubricated gripper circuit]
    C --> G[Filter]
    G --> H[Regulator]
    H --> I[Lubricator]
    I --> J[Lubricated equipment]
```

---

### FRL Units (Filter-Regulator-Lubricator)

An **FRL unit** (often called a "service unit" or "air preparation unit") combines the filter, regulator, and optionally the lubricator in a modular assembly.

#### Common Configurations

| Configuration | Composition | Typical Use |
| --- | --- | --- |
| FR | Filter and regulator | Standard for non-lubricated grippers |
| FRL | Filter, regulator, lubricator | Systems requiring lubricated air |
| F-R-F | Filter, regulator, fine filter | Cleaner air for sensitive processes |
| Modular add-ons | Shut-off valve, soft-start valve, pressure switch, dust-and-oil separator, distribution block | Safety and monitoring features |

#### Recommended Order of Components

The typical sequence from supply side to load is:

1. Shut-off (and lockout) valve
2. Filter (particulate, then coalescing for finer duty)
3. Regulator
4. Lubricator (if used)
5. Soft-start and dump valve
6. Pressure switch or sensor

Reasons for this order: the filter protects the regulator from particles; the regulator sets pressure so that the lubricator operates at a consistent flow and pressure; the lubricator sits last so oil is not filtered out.

#### Sizing an FRL Unit

Pick the unit whose rated flow (at your working pressure and acceptable pressure drop) meets the total peak flow of every consumer it serves. Port size (for example G1/8, G1/4, G3/8, G1/2) should not restrict flow below the gripper's needs.

**Example**

Two grippers each use 40 L/min free air at 30 cycles per minute, with peak demand of 150 L/min each during closing, occurring at different times, plus a blow-off nozzle at 100 L/min.

Worst-case simultaneous demand (if all coincide):

$$Q_{peak} = 150 + 150 + 100 = 400\ \text{L/min}$$

**Output**

Select an FR unit rated at least 500 L/min at the working pressure to leave margin, or use separate units if the blow-off nozzle would cause pressure droop that affects grip force. Rated flow varies by manufacturer and model.

---

### Air Distribution and Piping Practices

Good preparation at the point of use does not replace good piping.

- **Slope mains** slightly (for example 1 to 2 percent) toward drain points so condensate drains away.
- **Take drop lines from the top** of the main pipe so condensate does not enter the drop; add **drain legs** and drains at low points.
- **Use ring mains** where practical to equalize pressure and reduce droop.
- **Choose non-corroding pipe** (aluminum, stainless steel, or engineered plastic rated for compressed air) to avoid rust particles; galvanized or black steel pipe sheds rust.
- **Avoid PVC** pipe for compressed air: it can fracture dangerously and shatter under stress.
- **Right-size pipes** to keep pressure drop low; undersized piping is a common cause of weak grippers.
- **Eliminate leaks.** Leaks waste energy and cause pressure fluctuations; use ultrasonic leak detection.

Approximate pressure drop through piping follows the Darcy-Weisbach relation:

$$\Delta P = f \cdot \frac{L}{d} \cdot \frac{\rho v^2}{2}$$

where $f$ is the friction factor, $L$ is pipe length, $d$ is the inner diameter, $\rho$ is air density, and $v$ is flow velocity. Halving the diameter increases the velocity fourfold at constant flow, and pressure drop rises steeply. Consult pipe-sizing charts from the compressed-air system supplier for practical selection.

---

### Monitoring and Diagnostics

- **Differential pressure gauges** across filters show element loading and indicate when to change elements.
- **Dew point sensors** verify dryer performance.
- **Pressure sensors or switches** confirm supply pressure before gripper motion is allowed.
- **Flow meters** reveal leaks and abnormal consumption.
- **Condensate drain monitoring** detects stuck drains.

A supply-pressure interlock can be expressed in controller pseudocode:

```python
def gripper_permissive(pressure_bar, min_bar=4.5, hysteresis=0.3):
    """Allow gripper motion only while supply pressure is adequate."""
    global enabled
    if not enabled and pressure_bar >= min_bar + hysteresis:
        enabled = True
    elif enabled and pressure_bar < min_bar:
        enabled = False   # stop motion, raise alarm
    return enabled

enabled = False
```

**Key Points**

- Trend filter differential pressure and dew point over time to predict maintenance rather than reacting to failures.
- Verify that alarm thresholds match the gripper's minimum operating pressure, not only the plant supply pressure.

---

### Example: Specifying Air Preparation for a Gripper Cell

**Scenario**

A robotic assembly cell uses four non-lubricated parallel grippers (each specified for air quality `[6:4:4]`) and one cleaning blow-off nozzle. The plant air comes from an oil-lubricated screw compressor with a refrigerated dryer. The cell is indoors at 15 to 35 °C, and the highest grip pressure required is 0.5 MPa. Supply pressure at the drop is 0.7 MPa.

**Step 1: Verify plant air against the requirement**

The refrigerated dryer gives roughly +3 °C pressure dew point (water class 4), which meets the requirement since the ambient minimum is 15 °C. Oil carry-over from an oil-lubricated compressor is the concern.

**Step 2: Add point-of-use filtration**

Install a 5 µm particulate filter with automatic drain, followed by a 0.01 µm coalescing filter, ahead of the regulator. This handles oil aerosol so the non-lubricated grippers are protected.

**Step 3: Regulation**

Use a precision regulator set to 0.5 MPa with a lockable knob and outlet gauge. Regulator placement is on the cell's main manifold, close to the valve terminal.

**Step 4: Lubrication decision**

Do not fit a lubricator: the grippers are specified for non-lubricated air. Keep the blow-off nozzle on the same clean supply, as it does not require oil.

**Step 5: Safety and monitoring**

Add a manual shut-off with lockout, a soft-start and dump valve, and a pressure switch set to inhibit robot motion below 0.45 MPa. Add a differential pressure indicator on the coalescing filter.

**Step 6: Sizing check**

Estimate peak simultaneous flow at 500 L/min; choose an FR module rated at 800 L/min or higher at 0.6 MPa to limit droop.

**Output**

An air preparation train of: shut-off valve, 5 µm filter with auto drain, 0.01 µm coalescing filter, precision regulator (0.5 MPa), soft-start/dump valve, pressure switch, and a differential pressure indicator. Meets the stated air quality with margin. All values are illustrative; confirm with actual datasheets and site air quality measurements.

---

### Conceptual Diagram

The raw SVG below shows a typical point-of-use air preparation train for a gripper.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, sans-serif" font-size="12">
<title>Point-of-Use Air Preparation Train (svg_diagram)</title>
<rect x="0" y="0" width="800" height="300" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Point-of-Use Air Preparation Train (svg_diagram)</text>
<line x1="0" y1="140" x2="800" y2="140" stroke="#37474f" stroke-width="3" />
<rect x="20" y="110" width="70" height="60" fill="#ffcdd2" stroke="#37474f" />
<text x="55" y="136" text-anchor="middle">Shut-off</text>
<text x="55" y="152" text-anchor="middle">valve</text>
<rect x="120" y="100" width="90" height="80" fill="#bbdefb" stroke="#37474f" />
<text x="165" y="132" text-anchor="middle">Filter</text>
<text x="165" y="148" text-anchor="middle">5 um</text>
<line x1="165" y1="180" x2="165" y2="215" stroke="#37474f" stroke-width="2" />
<text x="165" y="232" text-anchor="middle">Drain</text>
<rect x="240" y="100" width="90" height="80" fill="#b3e5fc" stroke="#37474f" />
<text x="285" y="132" text-anchor="middle">Coalescing</text>
<text x="285" y="148" text-anchor="middle">filter</text>
<line x1="285" y1="180" x2="285" y2="215" stroke="#37474f" stroke-width="2" />
<text x="285" y="232" text-anchor="middle">Drain</text>
<rect x="360" y="100" width="90" height="80" fill="#c8e6c9" stroke="#37474f" />
<text x="405" y="132" text-anchor="middle">Regulator</text>
<text x="405" y="148" text-anchor="middle">and gauge</text>
<rect x="480" y="105" width="70" height="70" fill="#fff9c4" stroke="#37474f" stroke-dasharray="5,3" />
<text x="515" y="136" text-anchor="middle">Lubricator</text>
<text x="515" y="152" text-anchor="middle">(optional)</text>
<rect x="580" y="110" width="80" height="60" fill="#ffe0b2" stroke="#37474f" />
<text x="620" y="136" text-anchor="middle">Soft-start</text>
<text x="620" y="152" text-anchor="middle">/ dump</text>
<rect x="690" y="100" width="90" height="80" fill="#e1bee7" stroke="#37474f" />
<text x="735" y="132" text-anchor="middle">Valve and</text>
<text x="735" y="148" text-anchor="middle">gripper</text>

<text x="400" y="275" text-anchor="middle">Flow direction: left to right. Dashed box = only if the gripper datasheet requires lubricated air.</text>

</svg>

---

### Maintenance Schedule and Troubleshooting

#### Preventive Maintenance

| Task | Typical Interval | Notes |
| --- | --- | --- |
| Check and drain filter bowls | Daily to weekly (manual drains) | Automatic drains still need periodic checks |
| Inspect for oil or water in the bowl | Weekly | Oil in the bowl signals compressor or coalescer problems |
| Replace particulate filter element | Per differential pressure or every 6 to 12 months | Manufacturer limit governs |
| Replace coalescing element | Per differential pressure or about yearly | Shorter in oily or humid conditions |
| Check regulator setting and gauge | Monthly, after any maintenance | Lock the knob after adjusting |
| Refill and check lubricator (if used) | Weekly to monthly | Use only the specified oil |
| Check dryer performance and condensate drain | Monthly | Dew point sensor or indicator |
| Inspect for leaks | Quarterly | Ultrasonic detector |

Intervals are indicative; usage, air quality, and manufacturer recommendations determine actual schedules.

#### Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Weak grip force | Low regulator setting, droop, clogged filter, leaks | Check pressure under flow, replace elements, fix leaks |
| Pressure swings during cycling | Regulator undersized, long or narrow piping, shared demand | Upsize regulator and tubing, add a local buffer tank |
| Water in valves and grippers | Dryer failure, stuck drain, inadequate dew point | Service dryer, fix drains, drain low points |
| Oil in gripper exhaust | Compressor oil carry-over, failed coalescer, unneeded lubricator | Replace coalescer, remove lubricator, check compressor separator |
| Gripper sticks or jerks | Grease washed out, contamination, oil mixing | Clean and re-grease per manufacturer; review air quality |
| Rapid element clogging | Rusting pipe network, upstream contamination | Inspect piping, add main-line filtration |
| Ice on exhaust ports | Dew point too high, cold environment, rapid expansion | Improve drying, reduce ambient exposure |
| Regulator creeps upward (pressure builds) | Damaged seat or contamination | Clean or replace regulator |

---

### Safety Considerations

- **Depressurize and lock out** before opening filter bowls, changing elements, or servicing any component; stored pneumatic energy can move jaws unexpectedly.
- **Bowl integrity:** inspect polycarbonate bowls for crazing, avoid contact with incompatible chemicals, and use bowl guards.
- **Set-pressure limits:** never exceed the gripper's and the components' maximum rated pressure; use relief protection where the supply can exceed it.
- **Drain water and oil responsibly:** condensate from oil-lubricated compressors is a regulated waste in many jurisdictions; follow local regulations.
- **Dump valve interaction:** dumping pressure can release the part; verify the gripper's fail-safe design.
- **Standards:** pneumatic system safety principles are addressed in ISO 4414, air quality in ISO 8573-1, and filter and regulator testing in the ISO 8573 and ISO 6358 series where applicable. Verify current editions and applicability.

---

### Practical Design Checklist

- Identify the gripper's required air quality class and lubrication policy from the datasheet.
- Measure or specify plant air quality (particles, dew point, oil) and compare to the requirement.
- Install main-line filtration and a dryer suited to the lowest ambient temperature.
- Use a point-of-use filter (and coalescing filter if oil is a concern) with reliable automatic drainage.
- Select a regulator with adequate flow, low droop, and a lockable setting, mounted close to the gripper valve.
- Add a lubricator only if required, and never mix lubricated and non-lubricated equipment on the same branch without oil removal.
- Provide shut-off, lockout, soft-start, and dump functions.
- Add a supply pressure switch or sensor and, where practical, filter differential pressure indication.
- Slope and drain piping, use corrosion-resistant pipe, and keep drops short.
- Schedule preventive maintenance and trend diagnostic data.
- Validate the completed system by measuring pressure under load, grip force, and air quality.

**Conclusion**

Air preparation protects pneumatic grippers and keeps their behavior repeatable. Filtration removes particles and liquids, drying prevents condensation and corrosion, regulation sets a stable pressure and therefore a stable grip force, and lubrication is added only where the component design requires it. The point-of-use train, the plant compressed-air system, and the piping practices work together, so a weakness in one part shows up as symptoms at the gripper. All numerical examples in this document are illustrative; air-quality requirements, flow ratings, and maintenance intervals vary by manufacturer and model, and should be confirmed from current datasheets and validated by measurement and testing.

**Related Topics**

- Pneumatic circuit design: directional valves, flow controls, and exhaust management
- Compressed air quality classes and measurement (ISO 8573 series)
- Compressor selection, receiver tank sizing, and system pressure drop
- Precision and electro-pneumatic proportional regulators for adjustable grip force
- Vacuum generation and filtration for suction grippers
- Seal materials, gripper grease, and lubrication compatibility
- Air consumption monitoring and leak management
- Cleanroom, food-grade, and hygienic pneumatic design
- Fail-safe and spring-close gripper designs
- Pneumatic safety circuits and risk assessment (ISO 4414, ISO 13849)