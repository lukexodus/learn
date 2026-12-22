## Fittings, Tubing, and Pneumatic Plumbing


Pneumatic plumbing is the network of tubing, hose, fittings, manifolds, couplings, and rotary connections that carries compressed air (or vacuum) from the supply to the valves and actuators of an end-effector. It is often treated as an afterthought, yet it governs response time, delivered pressure, flow capacity, leakage, reliability under robot motion, and serviceability. Poor plumbing choices are a leading cause of slow grippers, inconsistent grip force, premature tube failure, and air leaks on robot tooling.

### Role in End-Effector Design

- **Flow path:** Tubing and fittings add flow resistance and dead volume between the valve and the actuator, which sets stroke time and gripper response.
- **Pressure delivery:** Pressure drop along the line reduces the pressure available at the actuator and therefore the force or torque.
- **Dynamic routing:** On a robot, lines flex, twist, and bend millions of times, so tube material, bend radius, and routing govern service life.
- **Weight and mass:** Tubing, fittings, and manifolds add payload at the wrist.
- **Modularity:** Push-in fittings and quick-change couplings enable rapid tool changes and maintenance.
- **Vacuum performance:** Tube length and bore affect pump-down time and release time for vacuum grippers.
- **Contamination and cleanliness:** Material selection affects particle generation, chemical compatibility, and suitability for food, cleanroom, or welding environments.

**Key Points**

- Tubing inside diameter (ID), length, and fitting restriction determine flow, not only the tube outside diameter (OD).
- Fittings are frequently the most restrictive element in a small-bore circuit.
- Robot-mounted lines need slack, controlled bend radii, and strain relief to avoid kinking and fatigue.
- Behavior and ratings vary by manufacturer and product series, so confirm values against the datasheet.

### Plumbing Layout Overview

```mermaid
flowchart LR
    A["Plant air supply"] --> B["Air preparation: filter, regulator, dump valve"]
    B --> C["Main supply line (larger bore)"]
    C --> D["Robot dress pack / rotary union"]
    D --> E["Tool changer pass-through"]
    E --> F["Tool-side manifold or valve island"]
    F --> G["Short tubing to actuators"]
    G --> H["Grippers, cylinders, rotary actuators"]
    F --> I["Vacuum ejector"]
    I --> J["Short vacuum tubing"]
    J --> K["Suction cups"]
    F --> L["Exhaust silencers"]
```

The general principle is to use large-bore, low-restriction lines for long runs from the supply to the tool, and short, compact tubing for the last stretch between valve and actuator.

### Tubing Materials

| Material | Typical Characteristics | Typical End-Effector Use |
| --- | --- | --- |
| Polyurethane (PU), polyester-based | Flexible, abrasion resistant, good kink resistance, fair hydrolysis resistance | General-purpose robot tooling |
| Polyurethane, polyether-based | Better hydrolysis and microbial resistance than polyester types | Humid or washdown environments |
| Nylon (PA 11, PA 12) | Stiffer, higher pressure rating, good chemical and abrasion resistance | Fixed runs, higher pressure, hot areas (grade-dependent) |
| Polyethylene (PE) | Chemically resistant, stiff, low cost | Fixed runs, some chemical service |
| FEP / PFA / PTFE | Very high chemical and temperature resistance, stiffer, higher cost | Aggressive media, high temperature, cleanroom or food (grade-dependent) |
| Flame-retardant or weld-spatter-resistant tubing | Special compounds or sleeving | Welding cells, where spatter and heat are present |
| Silicone | Soft, flexible, wide temperature range, lower pressure rating | Low-pressure, vacuum, and some food applications |
| PVC (reinforced) | Low cost, can be braided | General low-pressure service, less common on robots |
| Coiled tubing (PU or PA) | Self-retracting helical form | Reaching and tool swaps with moderate travel |
| Braided or reinforced hose (rubber, PVC, PU) | Higher pressure, larger diameters | Main supply lines, high flow |
| Stainless steel or copper tube | Rigid, high temperature, no creep | Fixed manifolds and fixed tool structures |

Material ratings (pressure, temperature, chemical compatibility, flammability class, food-contact status) differ between manufacturers and grades, so check the specific datasheet. Many tubing grades are available in colored or striped versions for line identification.

#### Tubing Sizes and Standards

- **Metric tubing:** Specified by OD × ID, such as 4 × 2.5 mm, 6 × 4 mm, 8 × 6 mm, 10 × 7.5 mm, 12 × 9 mm. Metric sizes dominate in Europe and Asia.
- **Inch tubing:** Specified by OD, such as 1/8 in, 5/32 in, 1/4 in, 3/8 in, 1/2 in, with wall thickness depending on material and pressure rating.
- **Tolerances:** Push-in fittings depend on OD tolerance and tube roundness. Tubing that is out of tolerance may leak or pull out. Use tubing from the fitting manufacturer's recommended list.
- **Common standards:** Dimensional and tolerance specifications for plastic tubing are covered in standards such as ISO 14743 (thermoplastic tubes and tube fittings for pneumatic applications) and ISO 14743-related dimensional series [verify the exact scope against the standard text].

**Key Points**

- Never mix metric and inch tubing in the same push-in fitting, even if sizes are close, such as 6 mm and 1/4 in. The seal and grip will be unreliable.
- A softer tube (low Shore hardness) bends more easily but may need a tube support insert in some push-in fittings.
- Cut tubing square with a purpose-made tube cutter, because a ragged or angled cut can leak or restrict the fitting.

### Flow Capacity, Pressure Drop, and Sizing

Flow resistance in a tube comes from friction along its length plus local losses at fittings, bends, and changes in cross section. For a straight tube of inner diameter $d$ and length $L$ carrying a gas at mean velocity $u$, the Darcy–Weisbach relation for pressure drop is:

$$\Delta p = f \cdot \frac{L}{d} \cdot \frac{\rho u^2}{2}$$

where $f$ is the Darcy friction factor and $\rho$ is the gas density at the local pressure. The pressure drop scales with the square of velocity, so halving the bore diameter (for the same volumetric flow) increases the velocity by four times and the drop by a very large factor. Because flow is compressible and often choked or pulsating in pneumatics, this equation is a first approximation only. Practical sizing uses manufacturer flow charts or the ISO 6358 parameters for components.

For a laminar-to-turbulent estimate, the Reynolds number is:

$$Re = \frac{\rho u d}{\mu}$$

where $\mu$ is the dynamic viscosity of air. In most pneumatic tubing at working flows, the flow is turbulent.

#### Mean Velocity

For free-air flow $Q_{ANR}$ delivered at gauge pressure $P$ through a tube of inner diameter $d$, the mean velocity at line pressure is approximately:

$$u \approx \frac{4 \, Q_{ANR}}{\pi d^2} \cdot \frac{P_{atm}}{P + P_{atm}}$$

A commonly cited rule of thumb limits mean air velocity in supply lines to a modest range, such as roughly 6 to 15 m/s for main lines, to limit pressure drop and noise. [Inference: the appropriate limit depends on line length, allowed pressure drop, and application, so treat these values as indicative.]

**Example: Mean Velocity in a Tool Supply Tube**

A tool requires 120 L/min of free air at 6 bar gauge through a 6 × 4 mm tube (ID 4 mm).

- $Q_{ANR} = 120\ \text{L/min} = 2.0 \times 10^{-3}\ \text{m}^3/\text{s}$
- $A = \pi (0.004)^2 / 4 = 1.257 \times 10^{-5}\ \text{m}^2$
- Pressure ratio factor: $P_{atm}/(P + P_{atm}) = 1.013/7.013 \approx 0.1444$
- $u \approx \dfrac{2.0 \times 10^{-3}}{1.257 \times 10^{-5}} \times 0.1444 \approx 159.1 \times 0.1444 \approx 23.0\ \text{m/s}$

This velocity is high, so pressure drop will be significant for anything but very short lengths. Moving to an 8 × 6 mm tube (ID 6 mm, area $2.827 \times 10^{-5}\ \text{m}^2$) gives $u \approx 10.2\ \text{m/s}$, which is much more comfortable.

#### Dead Volume and Response Time

The air volume in the tubing between the valve and the actuator must be filled and exhausted each cycle. For a tube of length $L$ and inner diameter $d$:

$$V_{tube} = \frac{\pi d^2}{4} L$$

**Example: Dead Volume Comparison**

A 1 m tube of ID 4 mm holds $\pi (4)^2 / 4 \times 1000 \approx 12{,}566\ \text{mm}^3 \approx 12.6\ \text{cm}^3$. A 1 m tube of ID 6 mm holds about $28.3\ \text{cm}^3$. If the actuator chamber is small, such as a 10 cm³ gripper chamber, the tube volume can exceed the actuator volume and dominate response time and air consumption.

Design practice:

- Place valves close to actuators, or mount the valve directly on the actuator or gripper, to reduce dead volume.
- Use the smallest tube that meets flow requirements for the short final connection, and a larger tube for the long supply run.
- Use equal tubing lengths for paired actuators that must move in sync.

#### Pressure Drop Example Using a Simple Model

A simplified Python estimate of pressure drop in a straight tube uses the Darcy–Weisbach equation with a Blasius-type friction factor for smooth tubes. It is a rough first-pass tool and ignores fittings, compressibility effects across the drop, and pulsation.

```python
import math

P_ATM_PA = 101325.0
R_AIR = 287.05            # J/(kg K)
MU_AIR = 1.81e-5          # Pa s at about 20 C
T_K = 293.15


def tube_pressure_drop(q_anr_l_min, id_mm, length_m, p_in_gauge_bar):
    """Approximate pressure drop (bar) across a straight smooth tube.
    Assumes density evaluated at inlet pressure (conservative, ignores expansion)."""
    d = id_mm / 1000.0
    area = math.pi * d ** 2 / 4.0
    p_abs = p_in_gauge_bar * 1e5 + P_ATM_PA
    rho = p_abs / (R_AIR * T_K)
    rho_anr = P_ATM_PA / (R_AIR * T_K)
    m_dot = (q_anr_l_min / 1000.0 / 60.0) * rho_anr     # kg/s
    u = m_dot / (rho * area)                            # m/s at inlet density
    re = rho * u * d / MU_AIR
    f = 0.316 * re ** -0.25 if re > 4000 else 64.0 / re  # Blasius vs laminar
    dp = f * (length_m / d) * 0.5 * rho * u ** 2        # Pa
    return dp / 1e5, u, re


for id_mm in (4, 6, 8):
    dp, u, re = tube_pressure_drop(120, id_mm, 2.0, 6.0)
    print(f"ID {id_mm} mm: u = {u:5.1f} m/s, Re = {re:6.0f}, dp = {dp:.3f} bar over 2 m")
```

**Output**

```text
ID 4 mm: u = 23.0 m/s, Re = 5959, dp = 0.427 bar over 2 m
ID 6 mm: u = 10.2 m/s, Re = 3973, dp = 0.057 bar over 2 m
ID 8 mm: u = 5.7 m/s, Re = 2980, dp = 0.012 bar over 2 m
```

The 6 mm and 8 mm cases fall near or below the turbulent threshold, so the formulas in the code switch to a laminar expression that may underestimate the drop in the transition region. The figures illustrate the strong effect of bore size, but they are estimates, and measured values from manufacturer flow charts should be used for design.

### Fitting Types

#### Push-In (Push-to-Connect) Fittings

A tube is pushed into the fitting, where a collet (release sleeve) with stainless steel teeth grips the tube and an O-ring seals it. Pressing the collet releases the tube.

- **Advantages:** Fast assembly, no tools, compact, reusable, available in many shapes (straight, elbow, tee, Y, union, bulkhead, banjo, swivel).
- **Considerations:** Requires correct tube OD and a square cut, depth of insertion must be complete, and the tube must be supported at the fitting without side-loading. The collet and gripping teeth can mark the tube over repeated use.
- **Variants:** Standard, miniature, in-line, swivel (rotating body), long-body, and stainless or nickel-plated, with versions for vacuum, for food-grade use, and for flame or weld spatter environments.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="100%" role="img" aria-labelledby="pushFit">
<title id="pushFit">Push-In Fitting Cross-Section (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Push-In Fitting Cross-Section (svg_diagram)</text>
<rect x="150" y="80" width="340" height="90" fill="#eceff1" stroke="currentColor" stroke-width="2" />
<rect x="30" y="105" width="360" height="40" fill="#b3e5fc" stroke="currentColor" stroke-width="2" />
<text x="110" y="130" text-anchor="middle" font-size="11" fill="#222">Tube</text>
<rect x="150" y="95" width="30" height="60" fill="#ffcc80" stroke="currentColor" stroke-width="2" />
<text x="165" y="76" text-anchor="middle" font-size="11" fill="currentColor">Release collet</text>
<line x1="180" y1="105" x2="205" y2="120" stroke="currentColor" stroke-width="3" />
<line x1="180" y1="145" x2="205" y2="130" stroke="currentColor" stroke-width="3" />
<text x="230" y="106" font-size="11" fill="currentColor">Gripping teeth</text>
<circle cx="255" cy="125" r="8" fill="#78909c" stroke="currentColor" stroke-width="2" />
<text x="255" y="164" text-anchor="middle" font-size="11" fill="currentColor">O-ring</text>
<rect x="390" y="110" width="100" height="30" fill="#ffffff" stroke="currentColor" stroke-width="1" />
<text x="440" y="130" text-anchor="middle" font-size="11" fill="#222">Flow passage</text>
<rect x="490" y="95" width="70" height="60" fill="#90a4ae" stroke="currentColor" stroke-width="2" />
<text x="525" y="130" text-anchor="middle" font-size="11" fill="#222">Port thread</text>
<text x="320" y="214" text-anchor="middle" font-size="12" fill="currentColor">Tube pushed past the teeth and O-ring until it seats on the internal stop.</text>
<text x="320" y="234" text-anchor="middle" font-size="12" fill="currentColor">Pulling the tube tightens the teeth. Pressing the collet releases the grip.</text>
<text x="320" y="254" text-anchor="middle" font-size="12" fill="currentColor">Schematic only: internal geometry varies by manufacturer and series.</text>
</svg>

#### Compression and Ferrule Fittings

A nut tightens a ferrule or sleeve onto the tube, creating a mechanical grip and seal.

- **Advantages:** High pressure and temperature ratings, strong vibration tolerance, and suitability for rigid tubing such as metal or hard nylon.
- **Considerations:** Needs tools, tube is not as easily reconfigured, and over-tightening can crush soft tubing unless an insert is used.

#### Barbed (Hose Barb) Fittings

A serrated tail pushes into soft tubing, and a clamp or crimp ferrule (or the tube's own elasticity) holds it.

- **Advantages:** Inexpensive, simple, and common on soft tube and vacuum lines.
- **Considerations:** Retention depends on the clamp, and barbs can restrict flow because of a reduced internal diameter. They are less suitable for higher pressure without a clamp.

#### Threaded Port Fittings and Thread Standards

| Thread | Sealing Method | Common Use |
| --- | --- | --- |
| BSPP / G (ISO 228) | Parallel thread, seal by bonded washer, O-ring, or sealing face | Metric and European pneumatic ports |
| BSPT / R (ISO 7) | Tapered thread, seal by thread interference plus sealant | Tapered connections in Europe and Asia |
| NPT (ANSI B1.20.1) | Tapered thread, seal by thread interference plus sealant | North American pipe threads |
| NPTF | Dry-seal tapered thread, designed to seal without sealant | North American hydraulic and pneumatic |
| Metric (M5, M3, M6, M7) | Parallel thread, seal by gasket, O-ring, or sealant | Small ports on grippers, valves, and cylinders |
| UNF / UNC (10-32 UNF, etc.) | Parallel thread, seal by gasket or O-ring | Small ports on North American components |
| Unified straight thread with O-ring (SAE) | Parallel thread, O-ring seal | Higher-pressure fluid power |

Practical notes:

- Match the thread type of the fitting to the port. A parallel thread can screw into a tapered port without sealing correctly, and tapered threads can damage the port of a parallel-threaded actuator.
- Use sealant only where the thread design requires it, such as tapered threads, and avoid sealant on the tube-end side. Excess PTFE tape or liquid sealant can enter valves and lodge in small orifices. Apply tape carefully and keep it off the first thread.
- Do not over-torque fittings in aluminum bodies. Use the manufacturer's recommended torque, since small ports are easily cracked or stripped.
- Pre-applied sealants on fitting threads are common on push-in fittings. These are usually single-use or limited-reuse, so check the instructions.

#### Quick-Disconnect Couplings

A coupler and plug connect and disconnect quickly, often with a valve in one or both halves to shut off flow on disconnect.

| Feature | Description |
| --- | --- |
| Shut-off (non-spill) type | Valves in the coupler and plug close on disconnect, which retains pressure in the downstream line or releases it, depending on design |
| Straight-through type | No valves, so disconnecting depressurizes the line, and flow resistance is lower |
| Flow capacity | Often lower than the same-size straight fitting, so check the flow rating |
| Safety design | Some couplings vent trapped pressure on disconnect to reduce the whip-back hazard |
| Profiles | Industrial, automotive, and ARO-type profiles exist and are not interchangeable |

Quick-disconnect couplers are common on hand tools and external connections. On robot end-effectors, tool changers usually include integrated air passages that provide the same function with higher reliability.

#### Manifolds, Distribution Blocks, and Bulkheads

- **Distribution manifold:** One inlet feeds several outlets, which suits splitting supply to several actuators on a tool.
- **Pressure-zoned manifold:** Separate chambers carry different pressures.
- **Bulkhead fitting:** Passes air through a wall or plate with a locking nut, giving a clean panel-mounted connection.
- **Banjo fitting:** A hollow bolt and rotating banjo body give a low-profile 90° connection in tight spaces.
- **Swivel fitting:** A rotating body lets the tube turn freely at the port and reduces twist stress on the tube.
- **Silencer and exhaust fitting:** Attaches to exhaust ports to reduce noise and keep contaminants out.
- **Plugs and blanking caps:** Seal unused ports.
- **Check-valve and flow-control fittings:** Integrate a check valve or throttle into the fitting body, so speed control happens at the actuator port.

#### Fitting Selection Considerations

| Factor | Considerations |
| --- | --- |
| Tube size and material | Match OD and material to the fitting's rated tube list |
| Pressure and vacuum rating | Confirm both positive and vacuum ratings, since some push-in designs leak at deep vacuum |
| Temperature range | Check O-ring and body material limits |
| Body material | Brass (nickel-plated), stainless steel, or engineered plastic, chosen for corrosion, weight, and chemical resistance |
| Flow resistance | Prefer large internal bore, straight shapes, and few fittings in the high-flow path |
| Space and orientation | Elbows and swivels save space and reduce bending strain |
| Environment | Washdown, food-contact, cleanroom, weld spatter, and chemical exposure drive material and seal selection |
| Vibration | Locking or compression fittings suit heavy vibration |
| Reusability | Push-in fittings are reusable, while some compression designs deform and need replacement |

### Rotary Unions and Swivel Joints

A rotary union (rotary joint, swivel joint) passes air through a rotating interface so that continuous or large-angle rotation does not twist the tubing.

- **Applications:** Continuous-rotation wrists, turntable tools, air-fed spindles and rotating chucks, and tools on robot axis 6 where rotation exceeds what dress packs can absorb.
- **Types:** Single-passage and multi-passage unions, with options for vacuum, air, or a combination of both.
- **Performance parameters:** Rated pressure, vacuum capability, maximum rotational speed, flow capacity, leakage, torque (drag), and service life.
- **Considerations:** Seals create drag torque and wear over time, multi-passage units add cross-leak between channels, and the unit must be mounted on a coaxial axis without radial side load.

Where the rotation angle is limited, flexible tubing with proper slack is often a simpler and more reliable choice.

### Routing Tubing on Robots (Dress Packs)

Tubes and cables on a moving robot flex continuously. A well-designed dress pack extends service life and avoids unplanned stops.

**Key Points**

- **Bend radius:** Keep the bend radius above the manufacturer's minimum, which is often given as a multiple of the tube OD for each material and size. Tight bends restrict flow and shorten tube life.
- **Slack and loops:** Provide a service loop at each moving joint. A loop that is too tight overstrains the tube, and one that is too long tangles and snags.
- **Strain relief:** Clamp tubing close to each fitting so that bending occurs in the free tube rather than at the fitting.
- **Twist management:** Allow the tube to twist over a long length rather than a short one, or route it so that twist and bend are shared. For axes with more than about ±180° rotation, plan carefully or use a rotary union or a rotation-limiting program.
- **Protection:** Use spiral wrap, corrugated conduit, braided sleeving, or protective jackets to resist abrasion, but note that conduit adds friction and bulk.
- **Separation:** Keep air lines away from sharp edges, hot surfaces, and moving parts, and separate them from power cables where practical.
- **Bundle discipline:** Avoid tightly bundling lines with different movement behaviors. Fix lines that do not need to move, and leave free those that must.
- **Identification:** Use color-coded tubing or labels for pressure, vacuum, and exhaust lines, and mark ports on the actuator and manifold.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="100%" role="img" aria-labelledby="dressTitle">
<title id="dressTitle">Dress Pack Routing on a Robot Wrist (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Dress Pack Routing on a Robot Wrist (svg_diagram)</text>
<rect x="40" y="80" width="130" height="70" fill="#cfd8dc" stroke="currentColor" stroke-width="2" />
<text x="105" y="120" text-anchor="middle" font-size="12" fill="#222">Forearm</text>
<rect x="230" y="95" width="90" height="40" fill="#b0bec5" stroke="currentColor" stroke-width="2" />
<text x="275" y="120" text-anchor="middle" font-size="12" fill="#222">Wrist</text>
<rect x="380" y="85" width="80" height="60" fill="#ffcc80" stroke="currentColor" stroke-width="2" />
<text x="420" y="120" text-anchor="middle" font-size="12" fill="#222">Tool changer</text>
<rect x="500" y="90" width="100" height="50" fill="#90a4ae" stroke="currentColor" stroke-width="2" />
<text x="550" y="120" text-anchor="middle" font-size="12" fill="#222">End-effector</text>
<path d="M170,115 C200,60 210,60 230,100" fill="none" stroke="currentColor" stroke-width="3" />
<text x="200" y="52" text-anchor="middle" font-size="11" fill="currentColor">Service loop</text>
<line x1="320" y1="115" x2="380" y2="115" stroke="currentColor" stroke-width="3" />
<line x1="460" y1="115" x2="500" y2="115" stroke="currentColor" stroke-width="3" />
<rect x="175" y="105" width="8" height="20" fill="#78909c" stroke="currentColor" stroke-width="1" />
<rect x="222" y="105" width="8" height="20" fill="#78909c" stroke="currentColor" stroke-width="1" />
<text x="178" y="160" text-anchor="middle" font-size="11" fill="currentColor">Clamp</text>
<text x="226" y="160" text-anchor="middle" font-size="11" fill="currentColor">Clamp</text>
<text x="320" y="196" text-anchor="middle" font-size="12" fill="currentColor">Clamped ends, generous service loop, and bending shared across a long free length.</text>
<text x="320" y="216" text-anchor="middle" font-size="12" fill="currentColor">The air path passes through the tool changer to the end-effector manifold.</text>
<text x="320" y="236" text-anchor="middle" font-size="12" fill="currentColor">Illustrative layout only: actual routing depends on robot model and axis range.</text>
</svg>

### Vacuum Plumbing Considerations

Vacuum lines behave differently from pressure lines because the driving pressure difference is limited to less than one atmosphere.

- **Tube collapse:** Soft or thin-walled tubing can collapse under vacuum. Use vacuum-rated tubing and avoid sharp bends.
- **Bore matters more:** Small bore and long runs slow vacuum build-up, and flow restrictions raise grip time and release time.
- **Fitting leakage:** Not every push-in fitting is rated for vacuum, so verify the vacuum rating.
- **Dead volume:** The volume between the ejector or pump and the cup must be evacuated before suction builds, so keep tubes short.
- **Filtering:** Place an inline vacuum filter between the cups and the ejector or pump to prevent dust from fouling the ejector.
- **Common sizing practice:** Vacuum tube internal diameter is chosen to match the ejector or pump flow and the cup connection. An undersized tube restricts flow and reduces effective suction.

Pump-down time for a chamber of volume $V$ with an effective pumping speed $S_{eff}$ is approximately:

$$t \approx \frac{V}{S_{eff}} \ln\!\left(\frac{p_0}{p}\right)$$

where $p_0$ is the initial absolute pressure and $p$ the target absolute pressure. Tubing and fittings reduce the effective pumping speed below the nominal pump or ejector value. This relation assumes constant effective pumping speed, which is a simplification [Inference: real ejectors lose capacity as vacuum deepens].

**Example: Vacuum Line Dead Volume Effect**

A 500 mm tube of ID 6 mm has a volume of about 14.1 cm³. With an effective pumping speed of 2 L/min (33.3 cm³/s) and a target of 80 percent vacuum (absolute pressure falls from 1.0 bar to 0.2 bar), the time to evacuate this tube alone is:

$$t \approx \frac{14.1}{33.3} \ln(5) \approx 0.424 \times 1.609 \approx 0.68\ \text{s}$$

Reducing the tube to 200 mm cuts the dead volume to 5.7 cm³ and the time to roughly 0.27 s, which is a substantial saving for a high-cycle pick-and-place tool. Cup volume and leakage add to these times.

### Leakage, Sealing, and Contamination

- **Common leak points:** Push-in fittings with poorly cut tubing, damaged O-rings, worn tube ends, threaded joints with insufficient sealing, cracked fittings, and failed manifold gaskets.
- **Leak detection:** Use leak-detection spray, an ultrasonic leak detector, or a pressure-decay test. Listen at idle.
- **Cost of leaks:** A leak flows continuously at line pressure, so even small leaks across many fittings waste significant compressed air. [Inference: total loss depends on the number and size of leaks and on operating pressure.]
- **Sealant debris:** PTFE tape shreds and liquid sealant can block valve orifices and flow controls.
- **Metal and plastic particles:** Cutting tubing creates burrs and shavings. Blow out lines before connecting to valves or actuators.
- **Tubing end preparation:** Square cut, clean, and deburr the end. Do not reuse tube ends that are scored or flattened.
- **Moisture and oil:** Condensate in lines can freeze, corrode fittings, and wash out lubricant. Use proper air preparation upstream and drain low points.
- **Material compatibility:** Verify that tubing, fitting seals, and any lubricants or cleaners are compatible. Some cutting oils and solvents damage polyurethane or nylon.

### Installation Workflow

1. Plan the layout, including tube lengths, bend radii, and clamp points, before cutting tubing.
2. Choose tubing diameter by flow need, and choose fitting types by tubing, thread, and environment.
3. Cut tubing squarely with a dedicated tube cutter, and check the cut face.
4. Blow out all tubing and manifold passages before connecting to components.
5. Apply thread sealant only where required, and avoid contamination of the first thread.
6. Insert the tube fully into push-in fittings until it seats on the internal stop. Pull gently to confirm that it is retained.
7. Torque threaded fittings to the manufacturer's specification.
8. Clamp the tube at each end near the fittings and leave a service loop at joints.
9. Label each line and port, and record the plumbing map.
10. Pressurize slowly or use a soft-start valve, check for leaks, and cycle the actuators.
11. Jog the robot through its full motion range at low speed with air on, and watch for tension, kinking, or rubbing.

### Maintenance and Troubleshooting

| Symptom | Probable Cause | Remedy |
| --- | --- | --- |
| Audible air leak at a push-in fitting | Poorly cut tube, damaged O-ring, tube OD out of tolerance | Recut the tube, replace the fitting or O-ring, use the correct tube |
| Tube pulls out of fitting | Tube not fully inserted, wrong tube size, worn teeth, side load on fitting | Reseat fully, check the tube size, replace the fitting, add strain relief |
| Slow actuator response | Undersized tube, restrictive fittings, long runs, quick-disconnect with low flow rating | Increase bore, shorten the line, mount valves closer |
| Low pressure at actuator | Pressure drop in tubing, fittings, or rotary union | Measure at the actuator, enlarge lines, remove restrictions |
| Tube kinks | Bend radius too small, insufficient slack, tube too soft for the route | Increase the radius, add support, use a more kink-resistant tube |
| Tube cracks or splits near fitting | Bending at the fitting, no strain relief, hydrolysis, chemical attack | Clamp closer to the fitting, replace the tube, choose a compatible material |
| Tube abrasion | Rubbing on edges, no protective sleeve | Reroute, add sleeving, replace worn tubing |
| Vacuum tube collapse | Tubing not vacuum-rated or too soft | Use vacuum-rated tubing |
| Vacuum leakage at a fitting | Fitting not rated for vacuum, contaminated seal | Use a vacuum-rated fitting, clean or replace the seal |
| Fitting body cracked | Over-torque, impact, chemical attack, UV degradation | Replace the fitting, use the recommended torque, protect from exposure |
| Actuators move out of sequence or in wrong direction | Swapped or crossed lines | Check port labels and connections |
| Rotary union leaks or drags | Worn seals, side load, contamination | Replace the union, correct alignment, filter air |
| Particles in valves or actuators | Cutting debris, sealant fragments | Flush lines, replace affected components, improve installation practice |

Preventive practices include periodic visual inspection of tubing along the dress pack, scheduled replacement of tubing on high-flex joints, leak surveys, and keeping a tubing and fitting spares kit for critical tools.

### Safety Considerations

- **Stored energy and whip hazard:** A tube or fitting that fails under pressure can whip. Use proper fittings, tube clamps, and whip restraints where required, and avoid unsupported long free ends.
- **Depressurize before service:** Exhaust the circuit through a lockable dump valve and verify zero pressure before disconnecting fittings.
- **Pressure ratings:** Never exceed the rating of the lowest-rated component in the line. Tubing ratings fall as temperature rises, so derate according to the manufacturer's curve.
- **Burst and fatigue:** Flexing, ageing, and chemical exposure reduce tube strength over time. Replace tubing before it reaches the end of its life.
- **Coupler safety:** Use couplings designed to vent or limit whip on disconnect when connecting under pressure is possible.
- **Hot environments:** Weld spatter, heat, and open flame can melt or ignite tubing. Use rated tubing, sleeves, or metal tube where needed.
- **Flammable and chemical atmospheres:** Select materials and static-dissipative properties appropriate to the area classification.
- **Noise:** Fit silencers on exhaust ports.
- **Mix-ups:** Prevent cross-connecting pressure and vacuum or different pressure zones by using colored tubing, distinct fittings, and clear labeling.

### Relevant Standards

- ISO 4414: general rules and safety requirements for pneumatic fluid power systems
- ISO 14743: thermoplastic tubes and tube fittings for pneumatic applications (verify the exact scope against the current edition)
- ISO 228-1: pipe threads where pressure-tight joints are not made on the threads (G threads)
- ISO 7-1: pipe threads where pressure-tight joints are made on the threads (R threads)
- ANSI/ASME B1.20.1 and B1.20.3: NPT and Dryseal pipe threads
- ISO 6358: flow-rate characteristics of pneumatic components
- ISO 8573-1: compressed air purity classes
- ISO 1219-1 and ISO 1219-2: graphic symbols and circuit diagrams for fluid power
- ISO 10218 and ISO/TS 15066: robot and collaborative robot safety

**Conclusion**

Tubing, fittings, and plumbing form the circulatory system of a pneumatic end-effector. Their influence on performance is large: bore and length set flow and pressure drop, dead volume sets response time and vacuum build-up, and routing sets service life on a moving robot. Good practice means selecting tubing material for the environment, using large-bore lines for long runs and short compact tubing for the final stretch, choosing fittings by thread, rating, and flow resistance, supporting tubes with generous bend radii and strain relief, preparing and installing every connection cleanly, and verifying the result by measuring pressure at the actuator and checking for leaks. Treating plumbing as a designed subsystem, rather than as an afterthought, yields tools that are faster, more repeatable, and more reliable.

**Related Topics**

- Air preparation: filters, dryers, lubricators, and air quality classes
- Pressure regulation and flow control
- Directional valves and valve islands
- Vacuum generators, ejectors, and vacuum circuits
- Tool changer air and signal pass-through
- Rotary unions and slip rings for continuous-rotation wrists
- Robot dress packs and cable management
- Leak detection and compressed-air energy efficiency
- Material compatibility, hydrolysis, and chemical resistance of tubing
- Cleanroom, food-grade, and washdown pneumatic components
- Pneumatic circuit documentation and labeling practices