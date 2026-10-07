## Electrode Tip Dressers and Changers


### Overview

A **resistance spot welding (RSW) gun** clamps sheet metal between two replaceable copper-alloy **electrode caps**. Every weld wears the caps: the contact face widens (mushrooming), coating material from the sheet alloys onto the face, and small pits and cracks form. **Tip dressers** and **cap changers** are the automatic stations that restore the electrodes to their specified condition without an operator entering the cell.

- **Tip dresser:** a motor-driven milling cutter station. The gun closes its electrodes onto the cutter heads, which shave a thin layer off each cap face. This removes contamination and restores the face diameter and profile.
- **Cap changer:** a station that strips worn caps from the electrode adapters and presses fresh caps on, typically fed from a magazine. It is used when dressing can no longer restore the cap (length or life limit reached) or after a fault.

Together they form the **electrode maintenance loop** of a spot welding cell: weld, dress at an interval, change caps at a limit, then re-establish the geometric references the robot and gun rely on. In a servo gun, a *tip-touch measurement* (closing the electrodes with no workpiece at a defined force and recording the closed-tip encoder position) supplies the zero reference for wear compensation. This measurement is repeated after every dress and cap change.

### Why Electrodes Need Periodic Restoration

| Wear phenomenon | Mechanism | Effect on the weld |
| --- | --- | --- |
| Mushrooming | Face softens at temperature and flattens under force | Larger contact area, lower current density and pressure |
| Coating pickup and alloying | Zinc or aluminum coating alloys with the copper face | Unstable contact resistance, sticking, rough face |
| Pitting and erosion | Local melting, arcing, expulsion | Uneven face, off-center current path |
| Cracking and heat checking | Thermal cycling | Face damage, shortened cap life |
| Length loss | Deformation plus material removed by dressing | Closed-tip position shifts, affecting servo-gun references and the robot TCP |

**Example**

Take a constant current $I = 8\ \text{kA}$ and force $F = 3\ \text{kN}$, with the face growing from $d = 6\ \text{mm}$ to $d = 7\ \text{mm}$:

$$A = \frac{\pi d^2}{4}, \qquad J = \frac{I}{A}, \qquad P = \frac{F}{A}$$

- New face: $A = 28.3\ \text{mm}^2$, $J \approx 283\ \text{A/mm}^2$, $P \approx 106\ \text{MPa}$
- Worn face: $A = 38.5\ \text{mm}^2$, $J \approx 208\ \text{A/mm}^2$, $P \approx 78\ \text{MPa}$

**Conclusion:** a 1 mm growth in face diameter lowers both current density and pressure by about 26.5% at unchanged settings, because $A$ scales with $d^2$ and $1 - (6/7)^2 \approx 0.265$. Dressing restores the face area, and current steppers only partially hide the drift between dresses.

### Terminology

- **Electrode cap (tip):** the replaceable wear part that touches the sheet. It is a hollow copper-alloy cup with an internal taper, pressed onto the adapter (electrode holder).
- **Adapter / shank / holder:** the tapered stub that carries the cap and contains the **cooling water tube**.
- **Face profile:** the contact face shape (flat, truncated-cone, radiused or domed) and its diameter.
- **Dressing interval ($n$):** welds between dress cycles.
- **Cap life:** welds (or dresses) between cap changes.
- **Usable length allowance ($\Delta L_{use}$):** the length that may be removed from one cap before it must be replaced. It is set by the minimum wall thickness over the water cavity and by the process specification.
- **Loss per dress ($r$):** cap length removed in one dress cycle.
- **Tip-touch:** defined above. The difference between successive tip-touch readings, taken at the same force and temperature, gives the combined length loss of both caps.
- **Current stepper:** a weld-controller function that raises current (or time) with the cap's weld count to offset face growth. It is reset after dressing or cap change.
- **TCP (Tool Center Point):** the reference point the robot controller positions. On a spot gun it is usually at the fixed electrode tip, so fixed-cap length changes must be reflected in it.

### Electrode Cap and Adapter Interface

#### Cap Geometry and Taper Joint

Caps are retained by a **tapered friction fit** between the cap's internal cone and the adapter's external cone. Cap dimensions and face types are standardized (ISO 5821 and related standards), and the electrode taper fit is commonly a 1:10 taper (ISO 1089 addresses it; verify the current edition and any RWMA equivalent). Common cap families:

| Cap type | Characteristic | Typical use |
| --- | --- | --- |
| Straight, truncated-cone face | Symmetrical, robust | General body-in-white steel |
| Straight, flat or domed (radiused) face | Different current-density profile | Coated steel, aluminum (domed) |
| Offset (bent) | Reaches around obstructions, needs angular orientation | Tight access spots |
| Special and long-reach | Application-specific | Specific vehicle or product structures |

#### Mechanics of the Friction Taper

For a taper with half-angle $\alpha$ (a 1:10 diametral taper gives $\tan\alpha = 0.05$, so $\alpha \approx 2.86^\circ$) and friction coefficient $\mu$, a simplified wedge model relates axial force to contact normal force $N$.

Seating (pressing the cap on):

$$F_{seat} = N\,(\sin\alpha + \mu\cos\alpha)$$

Removal (pulling the cap off), assuming the contact normal force is unchanged:

$$F_{rem} = N\,(\mu\cos\alpha - \sin\alpha)$$

The joint is **self-holding** when:

$$\mu > \tan\alpha$$

**Example**

With $\alpha = 2.86^\circ$ and $\mu = 0.15$: $\sin\alpha = 0.0499$, $\cos\alpha = 0.9988$.

$$\frac{F_{seat}}{N} = 0.0499 + 0.1498 = 0.1997, \qquad \frac{F_{rem}}{N} = 0.1498 - 0.0499 = 0.0999$$

For a seating force of 1000 N, $N \approx 5007\ \text{N}$ and $F_{rem} \approx 500\ \text{N}$.

**Conclusion:** the taper is self-holding ($0.15 > 0.05$), and the idealized removal force is about half the seating force. Real removal force is usually lower if the contact pressure relaxes after seating, and higher after hot service, pickup, or fretting. Values depend on surface finish, lubrication, and temperature [Inference]. During welding, the axial clamp force seats the cap further, which is why removal tooling must be sized for a cap that has been in service, not a freshly pressed one.

#### Cooling Water Tube Position

The water tube inside the adapter ends a defined distance from the cap's internal surface. Two consequences follow:

- Too-long caps or incorrectly positioned tubes change the **wall thickness between coolant and face**, which changes electrode temperature.
- As a cap shortens through dressing, the face approaches the coolant and thermal conditions improve, but the remaining wall weakens. The **minimum cap length** protects both.

A cap that is not fully seated leaves a gap at the taper, which raises electrical resistance, overheats the joint, and lets the cap loosen.

### Tip Dressers

#### Function and Principle

A tip dresser removes a thin layer from each face so that the face is clean, flat or radiused to the specified profile, and the specified diameter. The gun closes at reduced force onto two opposed cutter heads, typically driven together by one motor, so both electrodes are dressed in one cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 480" width="860" height="480" role="img" aria-labelledby="dresserT">
<title id="dresserT">Dual-Head Tip Dresser with Gun Electrodes (svg_diagram)</title>
<rect width="860" height="480" fill="#ffffff" stroke="#b0bec5" />
<text x="430" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#263238">Dual-Head Tip Dresser with Gun Electrodes (svg_diagram)</text>
<line x1="240" y1="70" x2="240" y2="420" stroke="#90a4ae" stroke-dasharray="6 4" />
<rect x="225" y="70" width="30" height="80" fill="#d98a4e" stroke="#37474f" />
<polygon points="225,150 255,150 249,180 231,180" fill="#b5651d" stroke="#37474f" />
<rect x="215" y="182" width="50" height="14" fill="#455a64" stroke="#263238" />
<rect x="150" y="196" width="180" height="88" fill="#cfd8dc" stroke="#37474f" />
<line x1="240" y1="198" x2="240" y2="282" stroke="#37474f" stroke-width="3" stroke-dasharray="5 3" />
<line x1="340" y1="240" x2="240" y2="240" stroke="#37474f" stroke-width="4" />
<rect x="340" y="214" width="80" height="52" fill="#ffb74d" stroke="#37474f" />
<rect x="215" y="284" width="50" height="14" fill="#455a64" stroke="#263238" />
<polygon points="231,300 249,300 255,330 225,330" fill="#b5651d" stroke="#37474f" />
<rect x="225" y="330" width="30" height="90" fill="#d98a4e" stroke="#37474f" />
<rect x="90" y="222" width="60" height="36" fill="#eceff1" stroke="#37474f" />
<line x1="240" y1="40" x2="240" y2="68" stroke="#c62828" stroke-width="3" marker-end="url(#dArr)" />
<line x1="240" y1="450" x2="240" y2="422" stroke="#c62828" stroke-width="3" marker-end="url(#dArr)" />
<g font-family="Arial, sans-serif" font-size="13" fill="#c62828">
<text x="252" y="58">F_dress (closing)</text>
<text x="252" y="446">F_dress (closing)</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#263238">
<text x="160" y="214">Housing</text>
<text x="380" y="244" text-anchor="middle">Motor</text>
<text x="120" y="244" text-anchor="middle">Chip port</text>
<text x="278" y="172">cutter rotation ⟳</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" font-weight="bold" text-anchor="middle" fill="#c62828">
<circle cx="195" cy="115" r="9" fill="#fff" stroke="#c62828" /><text x="195" y="119">1</text>
<circle cx="290" cy="189" r="9" fill="#fff" stroke="#c62828" /><text x="290" y="193">2</text>
<circle cx="290" cy="291" r="9" fill="#fff" stroke="#c62828" /><text x="290" y="295">2</text>
<circle cx="165" cy="268" r="9" fill="#fff" stroke="#c62828" /><text x="165" y="272">3</text>
<circle cx="380" cy="200" r="9" fill="#fff" stroke="#c62828" /><text x="380" y="204">4</text>
<circle cx="70" cy="240" r="9" fill="#fff" stroke="#c62828" /><text x="70" y="244">5</text>
<circle cx="195" cy="375" r="9" fill="#fff" stroke="#c62828" /><text x="195" y="379">6</text>
</g>
<g font-family="Arial, sans-serif" fill="#263238">
<text x="470" y="70" font-size="14" font-weight="bold">Legend (dresser)</text>
<text x="470" y="98" font-size="13">1 Upper electrode: shank, adapter and cap</text>
<text x="470" y="124" font-size="13">2 Cutter heads: two opposed cutters on a spindle</text>
<text x="470" y="150" font-size="13">3 Housing with spindle and bearings</text>
<text x="470" y="176" font-size="13">4 Drive motor (pneumatic or electric)</text>
<text x="470" y="202" font-size="13">5 Chip extraction port (vacuum or bin)</text>
<text x="470" y="228" font-size="13">6 Lower electrode: shank, adapter and cap</text>
<text x="470" y="278" font-size="12" fill="#546e7a">The gun closes both caps onto the cutters at reduced force.</text>
<text x="470" y="298" font-size="12" fill="#546e7a">Each cutter head forms the face diameter and profile.</text>
<text x="470" y="318" font-size="12" fill="#546e7a">Weld current is disabled while the gun is in the dresser.</text>
</g>
</svg>

#### Dresser Construction

| Component | Function | Notes |
| --- | --- | --- |
| Cutter heads | Shave the cap face to the specified profile | Hardened tool steel or coated/carbide blades, often 2 to 4 blades per head |
| Drive motor | Rotates the cutters | Pneumatic vane motor or electric motor, sometimes with speed control |
| Spindle and bearings | Carry cutting loads | Sealed against chips and coolant |
| Housing | Mounts heads, guides chips, allows gun alignment | Often includes a gun-entry guide |
| Chip management | Removes copper chips | Vacuum extraction or collection bin, with level sensing in some units |
| Mounting base | Positions dresser in the cell | Fixed stand with adjustable height and orientation, or a swing-arm mount |
| Sensors | Dresser running, speed OK, cutter life, chip bin full | Interface via robot or PLC I/O |

Copper chips are conductive. Uncontrolled chips can bridge terminals, fall into cables or connectors, or short insulated components. Chip collection and periodic cleaning are therefore electrical-safety measures as well as housekeeping.

#### Dresser Types

| Type | Description | Typical strengths | Typical limitations |
| --- | --- | --- | --- |
| Stationary dual-head | Two opposed cutters, both electrodes dressed in one gun closure | Fast, standard for robot cells | Gun must present both caps coaxially with the cutters |
| Stationary single-head | One cutter, electrodes dressed sequentially | Compact, flexible for asymmetric guns | Longer cycle |
| Pneumatic-driven | Air motor | Simple, no motor wiring | Speed depends on air pressure and load |
| Electric-driven | Electric motor, often with speed control | Stable speed, load monitoring possible | More wiring and cost |
| Gun- or arm-mounted [Inference] | Dresser carried by the gun or robot | Saves travel to a station | Adds mass and inertia to the robot; availability varies by vendor |
| Manual/portable | Hand-held dressing tool | Maintenance, offline use | Operator-dependent, not for production cycles |

Availability, parameters, and designs vary by manufacturer and model.

#### Cutter Geometry and Face Profile

The cutter's internal shape sets the face the cap receives after dressing:

- **Face diameter:** set by the cutter's flat bottom, so it is restored whenever the cap is cut down to the full cutter profile.
- **Cone angle / radius:** sets how rapidly the face grows per millimeter of length lost, and the stiffness of the cap nose.
- **Cutter match:** the cutter must match the cap family (straight, offset, domed). An incorrect cutter gives an incorrect face and can leave a burr ring.

Face finish matters. A very rough dressed face acts as a pickup site and sticks, while a smooth face from sharp blades gives more stable contact resistance [Inference].

#### Cutting Mechanics and Dress Time

The number of blade passes per second is:

$$f_c = \frac{z\,n}{60}$$

with $z$ blades and spindle speed $n$ in rpm. For an axial feed rate $v$ (set by gun force or programmed closing speed), the chip thickness per blade pass is approximately:

$$h \approx \frac{v}{f_c}$$

and the time to remove a depth $r$ is:

$$t_{cut} \approx \frac{r}{v}$$

**Example**

With $z = 2$, $n = 600\ \text{rpm}$, $v = 0.1\ \text{mm/s}$, $r = 0.15\ \text{mm}$:

$$f_c = 20\ \text{Hz}, \qquad h = \frac{0.1}{20} = 0.005\ \text{mm}, \qquad t_{cut} = \frac{0.15}{0.1} = 1.5\ \text{s}$$

**Conclusion:** cutting takes a fraction of the total dress event, which also includes transfer to the dresser, cutter spin-up, dwell, retraction, and tip-touch. Typical spindle speeds, feed rates, and dress forces vary widely by dresser and cap material [Inference]. Use the manufacturer's values.

#### Dressing Parameters

| Parameter | Effect | Guidance |
| --- | --- | --- |
| Dress force (gun) | Sets cutting rate and cutter load | Reduced relative to weld force; excess force overloads the cutter and marks the face |
| Dress time or depth | Sets material removed | Long enough to remove the contaminated layer, no more |
| Cutter speed | Sets finish and heat | Must be at speed before the gun closes |
| Dress interval $n$ | Sets face growth between dresses | Bounded by the face-growth limit (see strategy) |
| Dwell at bottom | Improves face flatness | A short dwell is usual; long dwell wastes cap length |
| Approach speed | Limits impact on cutter | Soft approach; servo guns can slow down before cutter contact |

#### Dress Cycle

```mermaid
flowchart TD
    A["Dress trigger: weld count, monitor alarm, or program step"] --> B["Robot moves gun to dresser, gun open"]
    B --> C["Weld current disabled, dresser ready check"]
    C --> D["Cutter starts and reaches speed"]
    D --> E["Gun closes on cutter heads at dress force"]
    E --> F["Timed or position-limited cut"]
    F --> G["Gun opens, cutter stops"]
    G --> H["Tip-touch measurement"]
    H --> I{"Loss per dress inside expected band?"}
    I -- "Yes" --> J["Update wear state and TCP, reset current stepper"]
    I -- "Too small" --> K["Warn: cutter worn or no cut, retry once"]
    I -- "Too large" --> L["Warn: sticking cap, wrong force, or cutter fault"]
    K --> D
    L --> M["Hold for inspection"]
    J --> N{"Cap-change limit reached?"}
    N -- "No" --> O["Return to production"]
    N -- "Yes" --> P["Request cap change"]
```

#### Dress Quality and Verification

| Check | Method | What it reveals |
| --- | --- | --- |
| Face diameter | Carbon paper or pressure-film imprint, optical or calibrated gauge | Correct profile, cutter wear |
| Coaxiality / alignment | Imprint symmetry, gun-closing check | Dresser positioning error, arm misalignment |
| Face finish | Visual, roughness gauge | Dull cutter, chatter |
| Length removed | Tip-touch before and after | Whether the cutter is cutting and how much |
| Burr ring | Visual | Wrong cutter, excessive force |

Some cells add in-line laser or vision inspection of the cap geometry [Inference: availability varies by supplier].

**Example**

A servo gun reports tip-touch positions before and after a dress (both at the same calibration force): 80.000 mm and 80.300 mm. The total loss is $r = 0.300\ \text{mm}$, so each cap lost about 0.15 mm under an equal-split assumption. With an accept band of 0.15 to 0.50 mm total, a reading of 0.05 mm indicates the cutter did not cut (dull blades, no spindle speed, or the gun did not close fully), while 0.70 mm suggests an excessive cut, a cap that stuck to the cutter, or a force error.

### Electrode Cap Changers

#### Function

A cap changer removes both caps from the gun and installs fresh ones. Changing is triggered when any of these occur:

- the cap **life count** (welds or dresses) reaches its limit,
- the **cumulative length loss** reaches the allowance $\Delta L_{use}$,
- the face **cannot be restored** by dressing (deep pitting, cracking, persistent sticking),
- a **quality monitor** flags degraded welds that dressing does not cure,
- a **fault** occurs (cap loose, cap missing, collision).

#### Construction

| Component | Function |
| --- | --- |
| Removal heads (upper and lower) | Grip or engage the cap and strip it from the adapter |
| Clamp / jaw mechanism | Pneumatic or spring-loaded jaws that hold the cap during removal |
| Scrap chute / bin | Receives spent caps |
| Magazine / hopper and feeder | Stores fresh caps and presents them correctly oriented |
| Insertion station | Holds the new cap at the correct position and orientation while the gun presses the adapter in |
| Sensors | Cap present, magazine level, jaw position, changer ready |
| Mounting and guarding | Fixed station with guarding, scrap collection, and operator access for refill |

#### Removal Methods

| Method | Principle | Notes |
| --- | --- | --- |
| Axial pull-off | Jaws clamp the cap and the gun retracts, pulling the cap off | Common; needs gripping features or a shoulder |
| Lateral strip (shear-off) | A blade or fork strikes the cap sideways at the base | Fast; impact loads on the adapter and gun |
| Twist-and-pull [Inference] | Jaws rotate the cap to break the friction joint, then pull | Reduces axial force; needs compatible cap features |
| Manual puller | Hand tool | Maintenance and recovery, not production |

The method must suit the cap family, gun stiffness, and adapter taper. Strip and pull loads pass through the gun, so the changer should not exceed the gun's rated side and axial loads.

#### Cap Supply and Insertion

- **Orientation:** straight caps are fed open-end first. Offset caps also need **angular orientation** about the electrode axis so that the offset points the right way.
- **Presentation:** fresh caps are held in a locating cup or clamp so that the adapter can enter the cap mouth without binding.
- **Seating:** the gun presses the adapter into the cap at a programmed force and holds it, which seats the taper. The force must be high enough to seat fully but below structural limits of the gun and adapter.
- **Cooling connection:** the water tube should engage the cap cavity correctly. A bent or damaged water tube shows up here as a seating resistance or a leak.

#### Cap Change Sequence

```mermaid
flowchart TD
    A["Change request: life limit, length limit, face not restorable, or fault"] --> B["Gun moves to changer, open gap, weld disabled"]
    B --> C["Removal heads engage both caps"]
    C --> D["Caps stripped and dropped to scrap chute"]
    D --> E{"Caps removed? check by gun closing or sensor"}
    E -- "No" --> F["Retry removal up to limit, then fault"]
    F --> C
    E -- "Yes" --> G["Magazine presents new caps, correct orientation"]
    G --> H["Gun inserts adapters into caps and presses to seat"]
    H --> I{"Caps seated and present?"}
    I -- "No" --> J["Retry seating or fault: check taper, water tube, orientation"]
    J --> G
    I -- "Yes" --> K["Dress new caps if required, tip-touch to set new reference"]
    K --> L["Clear wear state and counters, reset stepper, verify TCP"]
    L --> M["Resume production"]
```

#### Verification After Changing

- **Presence:** a sensor in the changer, or a closing check by the gun (for example a reference closing position or an electrical continuity test between the electrodes).
- **Seating:** a gun-closing position check. A cap that is not fully seated leaves a small gap, so the closed-tip position differs from the expected value.
- **Reference reset:** the first tip-touch with new caps becomes the zero reference for cumulative length loss.
- **Counters:** weld count, dress count, cumulative loss, and stepper state are cleared.
- **TCP:** the fixed-electrode TCP offset is re-established because a new cap has a different length from the worn one.

#### Manual Changing

Maintenance staff use cap pullers and driver tools. Good practice:

- Use a puller designed for the cap, not pliers or pry bars that damage the adapter taper.
- Clean and inspect the adapter taper for scoring and fretting before pressing a new cap.
- Check the water tube position and condition.
- Seat the cap with the correct tool and, where specified, a defined force. Do not hammer the cap on.
- Re-run tip-touch and verify the TCP afterward.

### Dress and Change Strategy

#### Interval Limits

Face growth between dresses limits how long a cap can weld before it must be dressed. With an empirical growth rate $g$ (mm of face diameter per weld) and a maximum allowed face diameter $d_{max}$:

$$n_{max} = \left\lfloor \frac{d_{max} - d_0}{g} \right\rfloor$$

[Inference: face growth is often nonlinear and accelerates with pickup, so the linear model is a first approximation. Determine the interval from production data for each stack and schedule.]

Cap life in welds follows from how many dresses the usable length allows:

$$N_d = \left\lfloor \frac{\Delta L_{use}}{r} \right\rfloor, \qquad W_{cap} = n \cdot N_d$$

The time overhead per weld:

$$\tau_{ovh} = \frac{t_d}{n} + \frac{t_c}{W_{cap}}$$

where $t_d$ is the total dress-event time (including transfer) and $t_c$ is the total cap-change-event time.

Longer intervals reduce overhead and extend cap life in welds, but they are bounded by $n_{max}$, which is a process constraint. Note that $r$ is assumed constant, although more material usually has to be removed after a longer interval.

**Example**

Given: $d_0 = 6.0\ \text{mm}$, $d_{max} = 6.5\ \text{mm}$, $g = 0.02\ \text{mm/weld}$, $r = 0.15\ \text{mm}$, $\Delta L_{use} = 4.0\ \text{mm}$ per cap, $t_d = 6\ \text{s}$, $t_c = 30\ \text{s}$, average weld-to-weld time 3.0 s, cap cost $0.80 each (two per change), cutter set $60 with a life of 15,000 dresses.

$$n_{max} = \left\lfloor \frac{0.5}{0.02} \right\rfloor = 25, \qquad N_d = \left\lfloor \frac{4.0}{0.15} \right\rfloor = 26, \qquad W_{cap} = 25 \times 26 = 650$$



$$\tau_{ovh} = \frac{6}{25} + \frac{30}{650} = 0.24 + 0.046 = 0.286\ \text{s/weld} \approx 9.5\%\ \text{of a 3.0 s cycle}$$

Consumables per 1000 welds: caps $\approx 1000 \times 1.60/650 = \$2.46$, cutters $\approx 1000 \times (60/15000)/25 = \$0.16$, total about $2.62.

**Conclusion:** at the face-growth limit, dress and cap-change activity costs roughly 10% of weld-cycle time, while consumable cost per weld is small. Cycle time and quality risk, not hardware cost, usually dominate the interval decision.

**Example**

The following Python model evaluates these relations and sweeps the dress interval. All values are illustrative.

```python
import math
from dataclasses import dataclass

@dataclass
class Process:
    d0_mm: float = 6.0             # dressed face diameter
    d_max_mm: float = 6.5          # largest face diameter allowed at weld time
    growth_mm_per_weld: float = 0.02
    removal_mm: float = 0.15       # cap length removed per dress (per cap)
    usable_mm: float = 4.0         # usable length per cap before change
    t_dress_s: float = 6.0         # dress event incl. transfer
    t_change_s: float = 30.0       # cap-change event incl. transfer
    t_cycle_s: float = 3.0         # average weld-to-weld time
    cap_cost: float = 0.80
    cutter_cost: float = 60.0
    cutter_life_dresses: int = 15000

def max_interval(p: Process) -> int:
    return math.floor(round((p.d_max_mm - p.d0_mm) / p.growth_mm_per_weld, 9))

def evaluate(p: Process, n: int) -> dict:
    dresses = math.floor(round(p.usable_mm / p.removal_mm, 9))
    welds_per_cap = n * dresses
    overhead_s = p.t_dress_s / n + p.t_change_s / welds_per_cap
    face_mm = p.d0_mm + p.growth_mm_per_weld * n
    cost_per_1000 = 1000 * (2 * p.cap_cost / welds_per_cap
                            + p.cutter_cost / p.cutter_life_dresses / n)
    return {"welds_per_cap": welds_per_cap,
            "overhead_s": overhead_s,
            "overhead_pct": 100 * overhead_s / p.t_cycle_s,
            "face_mm": face_mm,
            "cost_per_1000": cost_per_1000,
            "ok": round(face_mm, 6) <= p.d_max_mm}

p = Process()
print(f"Max dress interval from face-growth limit: {max_interval(p)} welds")
for n in (10, 25, 50):
    r = evaluate(p, n)
    status = "OK" if r["ok"] else "EXCEEDS LIMIT"
    print(f"n={n:>3}  welds/cap={r['welds_per_cap']:>5}  "
          f"overhead={r['overhead_s']:.3f} s/weld ({r['overhead_pct']:.2f}%)  "
          f"face={r['face_mm']:.2f} mm  cost/1000={r['cost_per_1000']:.2f}  {status}")
```

**Output**



```
Max dress interval from face-growth limit: 25 welds
n= 10  welds/cap=  260  overhead=0.715 s/weld (23.85%)  face=6.20 mm  cost/1000=6.55  OK
n= 25  welds/cap=  650  overhead=0.286 s/weld (9.54%)  face=6.50 mm  cost/1000=2.62  OK
n= 50  welds/cap= 1300  overhead=0.143 s/weld (4.77%)  face=7.00 mm  cost/1000=1.31  EXCEEDS LIMIT
```

**Conclusion:** dressing every 10 welds wastes cycle time and cap life, dressing every 25 welds sits at the face-growth limit, and dressing every 50 welds looks cheapest but breaks the face-diameter limit, so it is not a valid option.

#### Change Criteria Summary

| Criterion | Typical implementation | Comment |
| --- | --- | --- |
| Weld count per cap | Counter in the weld controller or PLC | Simple; does not see abnormal wear |
| Dress count per cap | Counter in the robot or PLC | Closely linked to length loss |
| Cumulative length loss | From tip-touch (servo guns) | Direct; needs reliable measurement |
| Minimum cap length | Geometric or measured | Protects cooling wall thickness and cap strength |
| Quality-monitor trigger | Resistance, displacement, or nugget-size alarm | Catches deterioration independent of counts |
| Fault recovery | Cap missing, loose, or stuck | Always triggers a change or inspection |

### Integration with Robot, Servo Gun, and Weld Controller

#### Interface Signals

| Signal | Direction | Purpose |
| --- | --- | --- |
| Dresser ready / speed OK | Dresser to robot or PLC | Gun may enter and close only when the cutter is at speed |
| Dresser start / stop | Robot or PLC to dresser | Controls cutter rotation |
| Cutter wear / life alarm | Dresser to supervisory system | Plan cutter replacement |
| Chip bin full / extraction fault | Dresser to supervisory system | Prevents chip buildup |
| Weld inhibit | Robot or PLC to weld controller | No current while the gun is in a dresser or changer |
| Changer ready / busy / fault | Changer to robot or PLC | Sequencing and recovery |
| Cap present (removal, insertion) | Changer sensors to robot or PLC | Verifies the change steps |
| Magazine low | Changer to supervisory system | Refill before stock runs out |
| Dress count / cap count | Weld controller or PLC | Triggers dress and change requests |

Signal names and protocols depend on the vendor. Fieldbus or industrial Ethernet is common between the robot, weld controller, and PLC.

**Example**

The following vendor-neutral robot pseudocode shows a guarded dress routine with post-dress measurement and wear update:



```
PROC DressAndCheck()
    MoveJ  pDresserApproach, vFast, zone20, tGun     // gun open, clear of dresser
    MoveL  pDresserPos,      vSlow, fine,   tGun     // electrodes straddle the cutter heads
    WeldEnable(FALSE)                                 // no current near the dresser
    IF NOT DresserReady THEN RaiseFault("DRESSER_NOT_READY")
    DresserStart()
    WaitFor DresserAtSpeed TIMEOUT 2.0
    GunClose(force := F_dress, time := t_dress)       // reduced force, timed or position-limited
    GunOpen(gap := 20)
    DresserStop()
    TipTouch(force := F_cal)                          // re-measure closed-tip position
    loss := TipTouchValue - TipTouchPrev              // combined loss of both caps
    IF loss < LOSS_MIN OR loss > LOSS_MAX THEN RaiseWarning("DRESS_LOSS_OUT_OF_BAND")
    UpdateWearState(loss)                             // moving/fixed compensation and TCP
    ResetStepper()
    dressCount := dressCount + 1
    IF dressCount >= MAX_DRESSES OR cumulativeLoss >= LOSS_LIMIT THEN
        RequestCapChange := TRUE
    ENDIF
    MoveL  pDresserApproach, vSlow, fine, tGun
    WeldEnable(TRUE)
ENDPROC
```

The order of stopping the cutter relative to retracting the gun is vendor-specific. Some cells retract while the cutter still spins, others stop first.

#### Servo Gun and TCP Compensation

- **Moving-electrode loss** extends the gun's approach end-position and stroke.
- **Fixed-electrode loss** must be applied to the **robot TCP** along the electrode axis, so the fixed tip still lands on the sheet surface.
- Tip-touch measures only the sum of the two. Splitting it evenly is an approximation that assumes symmetric wear. Where wear is asymmetric, measure the fixed-tip loss directly against a reference surface.
- Use the same calibration force and a consistent gun temperature for every tip-touch. A different force changes the elastic deflection included in the reading, which appears as false wear.

**Conclusion:** dressing and cap changing are only complete when the tip-touch reference, TCP, stepper, and counters have all been updated. A physically perfect dress with stale references produces misplaced welds and wrong force timing.

#### Pneumatic Guns

Guns without encoder feedback cannot measure length loss directly. Wear compensation is then done mechanically (for example by an equalizing mechanism with stroke margin) or by a fixed correction per dress. Count-based triggers and periodic manual length checks carry more weight, and a tip-touch equivalent may use a gun-closed sensor or a reference-block measurement [Inference: vendor implementations differ].

### Material-Specific Considerations

| Material | Electrode-maintenance considerations |
| --- | --- |
| Uncoated mild steel | Long dress intervals, modest pickup |
| Zinc-coated (galvanized, galvannealed) steel | Zinc alloys with copper and builds up on the face; shorter intervals and current steppers are common |
| High-strength and press-hardened steels | Higher force and current accelerate wear; cap material and cutter choice may differ |
| Aluminum | Rapid pickup and pitting; much more frequent dressing, specific cap shapes and cutters, and shorter cap life [Inference: details depend on alloy and supplier] |
| Mixed stacks | The worst-case material usually sets the dressing interval |

Cap material classes (for example CuCrZr, dispersion-strengthened copper) are covered by ISO 5182. A harder cap resists deformation but may be harder to dress and to strip.

### Cell Layout and Placement

| Consideration | Guidance |
| --- | --- |
| Location | Close to the weld zone to minimize transfer time, but outside spatter and part-handling paths |
| Orientation | The gun must reach the dresser with both electrodes coaxial with the cutters, without dress-pack strain |
| Reach and singularities | Verify in offline simulation, including the gun's open gap and cap-changer approach |
| Access | Operator access for cutter change, magazine refill, and chip bin emptying without entering the robot envelope |
| Guarding | Rotating cutters and moving jaws are inside guarded zones or behind interlocked guards |
| Utilities | Compressed air, electrical supply, extraction, and scrap handling |
| Separation of dresser and changer | A combined unit saves floor space. Separate units add flexibility |
| Redundancy | Critical lines may keep a spare dresser or a manual fallback |

### Commissioning Procedure

1. **Mechanical installation:** secure the dresser and changer, check levelling, and verify there are no interferences in the gun's motion envelope.
2. **Utilities and signals:** connect air, power, extraction, and I/O. Verify ready, speed OK, and fault signals.
3. **Teach positions:** teach dresser and changer positions with the gun open, electrodes coaxial with the cutters or removal heads. Verify alignment with imprint checks at low force.
4. **Cutter and cap compatibility:** confirm the cutter profile and cap family match.
5. **Dress parameters:** set cutter speed, dress force, time or depth, and approach speed. Run test dresses and verify face diameter and finish.
6. **Loss measurement:** run tip-touch before and after dressing to establish the expected loss per dress and the accept band.
7. **Cap-change test:** run the full change sequence several times, checking removal, insertion, seating, and orientation for offset caps.
8. **Reference and TCP:** set the new-cap reference, verify the TCP, and run test welds.
9. **Interlocks:** verify that weld current is inhibited in the dresser and changer, and that the gun cannot close on a stopped or faulty cutter.
10. **Interval validation:** determine $n$ and cap-life limits by weld-quality testing (peel tests, nugget measurement), not by calculation alone.
11. **Documentation:** record parameters, teach positions, calibration data, and acceptance results.

### Maintenance

| Interval | Task |
| --- | --- |
| Every shift | Check chip bin and extraction, inspect the dressed face, verify magazine stock, listen for abnormal noise |
| Per cutter life or monthly | Inspect and replace cutter blades, clean housing and guides |
| Periodic | Lubricate per manufacturer, check spindle runout, check jaw wear and clamp force in the changer |
| Periodic | Inspect adapter tapers for scoring and fretting, check water-tube condition |
| Periodic | Verify alignment with imprints, verify tip-touch repeatability |
| After any crash or repair | Re-verify teach positions, alignment, and TCP |

Log cutter life, loss per dress, changer retries, and cap-change causes. Rising retry counts or a drifting loss per dress signal wear before failures occur.

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| Loss per dress near zero | Dull or chipped cutter, cutter not at speed, gun not fully closing, wrong force | Replace cutter, check speed and air supply, verify gun closing |
| Loss per dress too large | Excess dress force or time, sticking cap dragged by cutter, wrong cutter | Reduce force and time, inspect caps and cutter |
| Uneven or off-center face | Misaligned dresser position, arm misalignment, worn pivots (X-type) | Re-teach position, check gun alignment, replace bushings |
| Burr ring or rough face | Dull cutter, excess force, wrong cutter profile | Replace cutter, adjust parameters, verify cutter type |
| Face grows faster than expected | Heavy pickup, low cooling flow, high current, wrong cap material | Check cooling, review schedule, shorten dress interval |
| Cap not removed | Jaws worn, cap seized by heat and pickup, insufficient strip force | Inspect jaws, check adapter and cap condition, retry within limits |
| Cap removed but not dropped / jam | Chute blocked, scrap buildup | Clear chute, add scrap sensing |
| New cap not seated | Dirty or damaged taper, wrong orientation, insufficient seating force | Clean and inspect taper, verify orientation, check seating force |
| New cap loose or falls off | Worn taper, fretting, incorrect cap type | Replace adapter, verify cap type, re-seat |
| Magazine jam or double feed | Deformed caps, debris, wrong magazine adjustment | Clear jam, inspect caps, adjust feed |
| Offset cap misoriented | Orientation mechanism fault, incorrect insertion pose | Re-teach, inspect orienting feature |
| Water leak at cap | Bent water tube, cracked cap, poor seating | Replace tube or cap, check seating |
| Chips in cell electronics | Extraction failure, full bin | Clean, restore extraction, add level monitoring |
| Arc or spark in dresser | Weld current not inhibited | Verify weld inhibit interlock |
| Weld position shifts after a change | TCP not updated for new fixed cap, reference not reset | Re-run tip-touch, update TCP and wear state |
| Repeated out-of-band loss warnings | Stale reference, temperature or force mismatch in tip-touch | Standardize calibration force and temperature |

### Safety and Standards

**Hazards**

- **Rotating cutters:** entanglement and cutting hazards. The dresser must have guarding and interlocks, and must not be accessible while the robot is operating.
- **Crushing and shearing:** gun closing, changer jaws, and strip mechanisms create pinch points.
- **Hot parts and chips:** freshly dressed caps, hot chips, and spatter.
- **Electrical:** dresser motor supply, sensors, and welding current. Weld current must be inhibited during dressing and cap changing.
- **Noise and dust:** dressing is noisy, and extraction should manage fine copper dust.
- **Pneumatic energy:** stored air in cylinders and jaws.
- **Loose caps:** caps that are not fully seated can be ejected under force.

**Relevant standards (verify current editions and applicability)**

- ISO 10218-1 and ISO 10218-2: safety for industrial robots and robot systems.
- IEC 62135-1: safety requirements for resistance welding equipment.
- ISO 13849-1: safety-related parts of control systems, relevant where interlocks carry a safety function.
- ISO 14120 and ISO 13857: guards and safety distances.
- ISO 4414: general rules for pneumatic fluid power systems.
- ISO 5821, ISO 5182, and ISO 1089: electrode caps, materials, and taper fit.

Apply lockout/tagout for maintenance and base the design on a documented risk assessment. Applicable requirements depend on jurisdiction and application, so confirm them with a qualified safety assessor.

### Common Pitfalls

- Dressing at an interval longer than the face-growth limit to save cycle time.
- Not re-measuring tip-touch after every dress and cap change.
- Comparing tip-touch readings taken at different forces or temperatures.
- Assuming an equal moving/fixed wear split when wear is asymmetric, and leaving the fixed-electrode TCP uncorrected.
- Dressing with a cutter that does not match the cap profile or that is dull.
- Using excessive dress force that overloads the cutter and marks the face.
- Forgetting to inhibit weld current while the gun is in the dresser or changer.
- Seating new caps on a damaged or dirty taper, or with the wrong orientation for offset caps.
- Ignoring the minimum cap length, which overheats thin walls or weakens the cap.
- Letting chips accumulate in or near the dresser.
- Not resetting the current stepper and counters after dressing or cap change.
- Setting the dress interval from calculation alone, without weld-quality validation.

**Key Points**

- A tip dresser restores the cap face (diameter, profile, cleanliness) using motor-driven cutters. A cap changer replaces caps when dressing cannot restore them.
- Face growth lowers current density and pressure at fixed settings ($A \propto d^2$), so dressing is a process-quality function as well as a maintenance task.
- The cap-to-adapter taper is self-holding when $\mu > \tan\alpha$, and seating and removal forces follow the simplified wedge relations $F_{seat} = N(\sin\alpha + \mu\cos\alpha)$ and $F_{rem} = N(\mu\cos\alpha - \sin\alpha)$.
- The dress interval is bounded by $n_{max} = \lfloor (d_{max} - d_0)/g \rfloor$, cap life by $W_{cap} = n \cdot \lfloor \Delta L_{use}/r \rfloor$, and time overhead by $t_d/n + t_c/W_{cap}$.
- Dress and change events are complete only after tip-touch, wear state, TCP, stepper, and counters are updated.
- Loss per dress from tip-touch is a diagnostic. Near-zero means no cut and a large value means over-cut or a sticking cap.
- Weld current must be inhibited while the gun is in the dresser or changer, and the cutter must be at speed before the gun closes.
- Material and coating drive interval and cap-life choices, and the result must be validated with weld-quality testing.
- Rotating cutters, pinch points, hot chips, and conductive copper chips require guarding, interlocks, and housekeeping.

**Related Topics**

- Servo gun force control and electrode wear compensation
- Spot welding gun configurations (C-type, X-type) and structural stiffness
- Electrode cap materials, geometries, and standards
- Current steppers and adaptive weld control
- Weld lobe determination and nugget quality evaluation
- Robot TCP calibration and tool data identification
- Dress pack design and cable management for spot welding guns
- Aluminum and multi-material resistance spot welding
- Predictive maintenance and condition monitoring for welding cells
- Safety design and guarding for resistance welding cells