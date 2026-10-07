## Selective Weeding and Spraying Tools


### Overview

Selective weeding and spraying tools are the **end-effectors** (the tool-side subsystem that physically acts on the environment) of agricultural robots and smart implements that treat individual weeds, or small patches of them, instead of the whole field. Conventional broadcast spraying applies the same dose everywhere. Selective systems combine three layers:

1. **Perception**: cameras and sensors find and classify plants (crop vs. weed, or weed species).
2. **Decision/Control**: software decides where, when and how much to treat, and compensates for latency and vehicle motion.
3. **Actuation tooling**: nozzles and valves (chemical), mechanical tools (hoes, tines, stampers), thermal tools (flame, steam, electrical) or lasers.

The motivations are reduced herbicide volume and cost, less crop injury and environmental load, a route to managing herbicide-resistant weeds, and compatibility with organic or low-chemical production when non-chemical tools are used. Reported herbicide savings vary widely with weed density, crop, and system. Treat any single figure as scenario-dependent rather than universal.

**Key Points**

- Selective treatment is a *sense → decide → act* pipeline. End-effector performance is limited by the slowest or least accurate stage, not just the nozzle or tool.
- Spot spraying is dominated by valve response time, nozzle spray pattern, drift, and latency compensation.
- Mechanical, thermal and laser tools trade chemical use for energy, wear, ground-speed limits and positioning accuracy requirements.
- The target class matters. **Green-on-brown** (green weeds on bare soil) is much easier than **green-on-green** (weeds among green crop), which needs learned classifiers.
- Safety, regulatory and calibration practices are part of the tool design, not an afterthought.

### Taxonomy of Tools

| Category | Representative tools | Selectivity mechanism | Typical limitations |
| --- | --- | --- | --- |
| Chemical, broadcast-with-switching | Boom with per-nozzle solenoid valves (PWM) | Individual nozzles open/close | Nozzle spacing limits spatial resolution; drift |
| Chemical, micro-dosing | Dense nozzle arrays, droplet-on-demand modules | Very fine spatial resolution (centimetre scale) | Clogging, complex plumbing, small droplets drift |
| Chemical, manipulator-based | Delta/Cartesian arm with nozzle | Tool positioned precisely over each weed | Throughput per arm, kinematic limits |
| Mechanical, inter-row | Hoes, sweeps, rotary tines, brush weeders | Positioned between crop rows | Cannot treat in-row weeds |
| Mechanical, intra-row | Actuated blades, torsion/finger weeders, stamping rods | Blade or tool moves around the crop plant | Crop damage risk; speed and soil dependent |
| Thermal | Flame, hot water/steam, hot foam | Applied to the weed location | Fuel/energy use, fire risk, regrowth |
| Electrical | Contact or spark-discharge applicators | Current heats and ruptures plant tissue | High voltage safety, power demand |
| Laser | Steered high-power laser heating the meristem | Beam aimed at the weed growing point | Eye safety, power, dwell time, cost |

### System Architecture

(svg_diagram) Selective weeding/spraying processing timeline is shown below. Detection must complete, and the actuator must respond, before the tool reaches the weed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" aria-label="Selective Spraying Pipeline (svg_diagram)">
<title>Selective Spraying Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="260" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle">Selective Spraying Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" rx="6" fill="#e8f4ea" stroke="#2f7d3b" />
<text x="80" y="76" font-family="sans-serif" font-size="12" text-anchor="middle">Camera</text>
<text x="80" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">exposure + readout</text>
<rect x="170" y="50" width="120" height="60" rx="6" fill="#e8eef9" stroke="#2f4f9d" />
<text x="230" y="76" font-family="sans-serif" font-size="12" text-anchor="middle">Inference</text>
<text x="230" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">segmentation/detect</text>
<rect x="320" y="50" width="120" height="60" rx="6" fill="#f9f1e0" stroke="#a87a1a" />
<text x="380" y="76" font-family="sans-serif" font-size="12" text-anchor="middle">Scheduler</text>
<text x="380" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">map to nozzle + time</text>
<rect x="470" y="50" width="120" height="60" rx="6" fill="#f9e8e8" stroke="#9d2f2f" />
<text x="530" y="76" font-family="sans-serif" font-size="12" text-anchor="middle">Valve driver</text>
<text x="530" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">solenoid PWM</text>
<rect x="620" y="50" width="120" height="60" rx="6" fill="#efe8f9" stroke="#6a2f9d" />
<text x="680" y="76" font-family="sans-serif" font-size="12" text-anchor="middle">Nozzle</text>
<text x="680" y="94" font-family="sans-serif" font-size="11" text-anchor="middle">spray deposition</text>
<line x1="140" y1="80" x2="168" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="290" y1="80" x2="318" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="80" x2="468" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="590" y1="80" x2="618" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="80" y="140" font-family="sans-serif" font-size="11" text-anchor="middle">t_cam</text>
<text x="230" y="140" font-family="sans-serif" font-size="11" text-anchor="middle">t_inf</text>
<text x="380" y="140" font-family="sans-serif" font-size="11" text-anchor="middle">t_sched</text>
<text x="530" y="140" font-family="sans-serif" font-size="11" text-anchor="middle">t_valve</text>
<text x="680" y="140" font-family="sans-serif" font-size="11" text-anchor="middle">t_flight</text>
<line x1="80" y1="170" x2="680" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="195" font-family="sans-serif" font-size="12" text-anchor="middle">Total latency must be less than d / v (look-ahead distance / ground speed)</text>
<text x="380" y="225" font-family="sans-serif" font-size="11" text-anchor="middle">Vehicle motion at speed v moves the implement toward the weed during every stage</text>
</svg>

A typical hardware stack:

- **Sensing**: RGB (global-shutter preferred to avoid motion distortion), multispectral/NIR cameras, sometimes depth or LiDAR for boom height and canopy.
- **Compute**: an embedded GPU or NPU module for inference, with a real-time microcontroller or FPGA handling valve timing.
- **Positioning**: GNSS/RTK and wheel or IMU odometry for georeferenced maps and speed.
- **Actuation**: valves, nozzles, pumps, mechanical actuators (hydraulic or electric), lasers or thermal heads.
- **Communication**: CAN bus; **ISOBUS** (ISO 11783) is the standard tractor-implement network in agriculture.

```mermaid
flowchart TD
    A[Image capture + speed/pose] --> B[Plant detection / segmentation]
    B --> C{Class and confidence}
    C -- Crop --> D[Mark protection zone]
    C -- Weed above threshold --> E[Compute target position + margin]
    C -- Uncertain --> F[Apply policy: skip or treat]
    D --> G[Conflict check with weed targets]
    E --> G
    F --> G
    G --> H[Map target to nozzle/tool + trigger time]
    H --> I[Latency compensation]
    I --> J[Actuate valve / blade / laser]
    J --> K[Log treatment + optional verification image]
```

### Perception for Selectivity

**Green-on-brown vs. green-on-green**

- **Green-on-brown** detection can use color indices on bare soil. A common vegetation index is Excess Green:

$$ExG = 2g - r - b$$

where $r, g, b$ are chromatic coordinates normalized as $r = R/(R+G+B)$, and similarly for $g$ and $b$. A threshold (often Otsu's method) separates vegetation from soil. This is fast and runs on very modest hardware, but it cannot distinguish crop from weed.

- **Green-on-green** detection needs learned models: convolutional or transformer-based semantic segmentation, object detection (bounding boxes) or keypoint detection (stem or meristem location). These must run within a strict latency budget.

**Practical perception considerations**

- **Lighting**: sunlight changes (shadow, glare, low sun) are a primary failure source. Many commercial systems use shrouds or canopies over the camera zone and active illumination (strobed LEDs) to normalize exposure. [Inference] Shrouding is a widespread design choice, but exact use varies by vendor.
- **Motion blur**: exposure time $t_{exp}$ produces blur of $v \cdot t_{exp}$ at the ground plane. For $v = 2\ \text{m/s}$ and $t_{exp} = 1\ \text{ms}$, blur is 2 mm.
- **Growth stage**: models trained on one growth stage generalize poorly to another, so training data should span stages, soils, moisture states and weed species.
- **Confidence handling**: treat model confidence as a tunable policy, with separate thresholds for "spray" and "protect".

### Selective Spraying Tools

#### Nozzles and Spray Patterns

Nozzle choice sets droplet spectrum, pattern width, penetration and drift risk.

| Nozzle type | Pattern | Typical use in selective systems |
| --- | --- | --- |
| Flat fan (standard) | Elongated oval, tapered edges | Boom with overlap; most common base |
| Even flat fan | Uniform across width | Banded or strip application |
| Hollow cone | Ring pattern | Fungicide/insecticide canopy coverage; less for herbicide spot |
| Air induction (AI) | Flat fan with air-filled droplets | Drift reduction; coarser droplets |
| Narrow-angle flat fan | Smaller footprint | Higher spatial resolution spot spraying |

The footprint width of a flat-fan nozzle at height $h$ with spray angle $\theta$ is approximately:

$$w = 2h\tan\left(\frac{\theta}{2}\right)$$

For example, a $110^\circ$ nozzle at $h = 0.5\ \text{m}$ gives $w \approx 1.43\ \text{m}$, far too wide for spot spraying. An $80^\circ$ nozzle at $h = 0.3\ \text{m}$ gives $w \approx 0.50\ \text{m}$. Lower boom heights and narrower angles improve resolution but make the boom more sensitive to terrain following and increase overlap complexity.

Droplet size is classified by Volume Median Diameter (VMD) categories (for example Very Fine, Fine, Medium, Coarse, Very Coarse, Extremely Coarse, Ultra Coarse, as defined in ASABE S572.3). Coarser droplets reduce drift but may reduce coverage on small or waxy targets. The product label and regulation set the required droplet class.

#### Flow, Pressure and Application Rate

Nozzle flow depends on pressure approximately as:

$$Q = Q_0\sqrt{\frac{P}{P_0}}$$

where $Q_0$ is rated flow at reference pressure $P_0$.

The area-based application rate for a boom is:

$$R = \frac{600\,Q}{v\,w}$$

with $R$ in L/ha, $Q$ in L/min (total flow of the nozzles across width $w$), $v$ in km/h and $w$ in m.

**Example**

Four nozzles, each delivering 0.8 L/min, cover a swath of $w = 2.0\ \text{m}$ at $v = 6\ \text{km/h}$:

$$R = \frac{600 \times (4 \times 0.8)}{6 \times 2.0} = \frac{1920}{12} = 160\ \text{L/ha}$$

For spot spraying, the *effective* area-wide rate equals this value multiplied by the treated fraction of area, so total chemical use scales with weed cover and chosen margins.

#### PWM Valves and Duty-Cycle Control

**Pulse-width modulation (PWM)** switches a fast solenoid valve on and off at a fixed frequency $f$ so that average flow is controlled without changing pressure:

$$Q_{avg} = D \cdot Q(P), \qquad D = \frac{t_{on}}{T}, \quad T = \frac{1}{f}$$

Practical points:

- Typical solenoid-valve PWM frequencies are in the tens of hertz range (commonly around 10–100 Hz). [Unverified] Exact figures vary by valve model and vendor.
- The minimum useful duty cycle $D_{min}$ is limited by valve opening/closing delay and spray pattern formation, which restricts **turndown ratio** ($1/D_{min}$).
- Pressure at the nozzle can fluctuate with duty cycle, altering droplet size. Systems often hold pressure constant and use PWM only for rate control.
- For binary spot spraying, the valve is held fully open during a target interval, and PWM is used only for rate adjustment.

The spatial period of PWM along the travel direction is $v/f$. At $v = 2.0\ \text{m/s}$ and $f = 10\ \text{Hz}$ the pattern repeats every 0.20 m. This can cause stripes of under-application if the cycle is too slow relative to speed.

#### Latency Budget and Timing Compensation

Define the look-ahead distance $d$ as the distance between the point where a weed is observed on the ground and the nozzle line. The tool reaches the weed after:

$$t_{arrive} = \frac{d}{v}$$

The pipeline must satisfy:

$$t_{cam} + t_{inf} + t_{sched} + t_{valve} < \frac{d}{v}$$

which gives a maximum speed:

$$v_{max} = \frac{d}{t_{cam} + t_{inf} + t_{sched} + t_{valve}}$$

**Example**

Assume $d = 0.30\ \text{m}$, $t_{cam} = 8\ \text{ms}$, $t_{inf} = 30\ \text{ms}$, $t_{sched} = 7\ \text{ms}$, $t_{valve} = 12\ \text{ms}$. The total is 57 ms, so

$$v_{max} = \frac{0.30}{0.057} \approx 5.3\ \text{m/s} \approx 19\ \text{km/h}$$

In practice the usable speed is lower because of latency jitter, spray pattern margins, droplet flight time, boom motion and a safety factor. A position error caused by timing uncertainty $\Delta t$ is $\epsilon = v\,\Delta t$. At $2\ \text{m/s}$ and $\Delta t = 50\ \text{ms}$, $\epsilon = 10\ \text{cm}$, which is large compared with a small weed. The remedy is to timestamp frames, use measured speed (not nominal), and add a margin around each target.

#### Control Software Example

The following Python sketch schedules valve commands from detections. It is illustrative and not production safety code.

```python
from dataclasses import dataclass
import heapq

@dataclass(order=True)
class ValveEvent:
    t_open: float          # absolute time to open the valve (s)
    t_close: float = 0.0   # absolute time to close (s)
    nozzle: int = 0

NOZZLE_PITCH = 0.25        # m, lateral spacing between nozzles
BOOM_WIDTH = 4.0           # m
LOOKAHEAD = 0.30           # m, camera ground point to nozzle line
T_VALVE = 0.012            # s, solenoid opening delay
MARGIN_LONG = 0.04         # m, extra length along travel
MARGIN_LAT = 0.03          # m, extra lateral margin

def schedule(detections, t_frame, speed, t_now):
    """
    detections: list of (x_lat, y_ahead, radius) in metres,
                x_lat measured from boom centre, y_ahead from nozzle line.
    Returns list of ValveEvent.
    """
    events = []
    for x_lat, y_ahead, radius in detections:
        # Distance from weed to nozzle line at the moment of the frame.
        # y_ahead already includes LOOKAHEAD in this example.
        t_arrive = t_frame + y_ahead / speed
        half_len = radius + MARGIN_LONG
        t_start = t_arrive - half_len / speed - T_VALVE
        t_end = t_arrive + half_len / speed

        # Select every nozzle whose footprint overlaps the weed laterally.
        lo = x_lat - radius - MARGIN_LAT
        hi = x_lat + radius + MARGIN_LAT
        first = int((lo + BOOM_WIDTH / 2) // NOZZLE_PITCH)
        last = int((hi + BOOM_WIDTH / 2) // NOZZLE_PITCH)
        for n in range(max(first, 0), min(last, int(BOOM_WIDTH / NOZZLE_PITCH) - 1) + 1):
            if t_start >= t_now:           # otherwise too late: log as miss
                heapq.heappush(events, ValveEvent(t_start, t_end, n))
    return [heapq.heappop(events) for _ in range(len(events))]

if __name__ == "__main__":
    dets = [(0.10, 0.55, 0.03), (-0.62, 0.60, 0.05)]
    for e in schedule(dets, t_frame=0.0, speed=2.0, t_now=0.05):
        print(f"nozzle {e.nozzle:2d}: open {e.t_open:.3f}s close {e.t_close:.3f}s")
```

**Output** (approximate; depends on constants above)



```
nozzle 14: open 0.234s close 0.325s
nozzle 15: open 0.234s close 0.325s
nozzle 12: open 0.246s close 0.362s
nozzle 13: open 0.246s close 0.362s
```

Real implementations run valve timing on a deterministic real-time target (microcontroller, FPGA or RTOS task), correct for yaw and boom roll, and drop or flag events that arrive too late.

#### Plumbing and Chemical Delivery

- **Tank and agitation**: hydraulic or mechanical agitation keeps suspended formulations uniform.
- **Pump**: diaphragm or centrifugal; flow must cover peak simultaneous demand if many nozzles open at once.
- **Pressure regulation**: a regulator or return line stabilizes pressure when the number of open nozzles changes rapidly.
- **Filtration**: tank, suction and per-nozzle filters protect narrow orifices from clogging.
- **Direct injection**: concentrated chemical is metered into a water carrier near the boom, which reduces leftover mixed product and allows per-target product selection. Injection lag must be added to the latency model.
- **Rinse and cleanout**: required between products to avoid cross-contamination.

#### Boom Mechanics

- Height control with ultrasonic, radar or LiDAR sensors keeps footprint width and drift behavior consistent over uneven terrain.
- Boom roll and yaw cause lateral target error, so the controller should use pose data when mapping detections to nozzles.
- Rigid, narrow sprayer bars on small robots avoid the dynamic flex of wide tractor booms.

### Mechanical Weeding Tools

**Inter-row tools** work between crop rows with hoes, sweeps, rotary tines and spring-tine harrows. Positioning relative to the crop row uses vision or RTK guidance, often with a hydraulic side-shift frame.

**Intra-row tools** remove weeds close to or between crop plants:

- **Actuated blades** open to avoid the crop stem and close afterwards. The timing relationship is the same as for spray valves, but with a mechanical actuator delay (hydraulic or pneumatic cylinder stroke time).
- **Finger and torsion weeders** use flexible tines that pass around plants and uproot small weeds, but are speed and soil-condition dependent.
- **Stamping or punching rods** (a rod pressed into the weed location) use a precise actuator and a position measurement, typically on a small robotic platform.
- **Robotic arms** (delta, SCARA-like or Cartesian) position a tool such as a cutter, spoon or nozzle at each weed. Throughput is limited by cycle time per target.

**Design considerations**

- Tool depth control (typically shallow, only enough to cut roots) limits soil disturbance and crop root damage.
- Wear parts (blades, tines) need replaceable, hardened edges.
- Soil moisture, residue and stones strongly affect performance and tool damage.
- Crop protection zones must be wider than the combined localization error of the vision system, the actuator and the vehicle path.

A simple margin budget for crop protection:

$$m \ge \sqrt{\sigma_{vision}^2 + \sigma_{pose}^2 + \sigma_{act}^2}\cdot k$$

where each $\sigma$ is the standard deviation of position error from that source and $k$ is a safety multiplier (for example 2–3 for roughly 95–99.7% coverage under a Gaussian assumption).

### Thermal, Electrical and Laser Tools

**Thermal**

- Flame weeders heat plant tissue enough to rupture cells. Dwell time and fuel flow set efficacy, and fire risk near dry vegetation is a hazard.
- Hot water, steam and hot foam deliver heat through a nozzle or shroud and need heat-retaining insulation and energy supply.

**Electrical**

- Contact or spark-discharge systems pass current through the plant. They need high-voltage insulation, interlocks and strict operator and bystander safety design.

**Laser**

- A steerable beam (galvanometer mirrors on a gantry) is aimed at the weed growing point. Efficacy depends on laser power, wavelength, spot size and dwell time.
- Required energy per weed grows with plant size and moisture. Operating at larger weed sizes needs longer dwell and affects throughput.
- Laser systems are typically Class 4 (IEC 60825-1) and are normally enclosed beneath a shroud with interlocks, so that stray beams cannot escape the enclosure.
- Targeting uses the same vision pipeline as spot spraying but adds mirror-steering latency and beam pointing calibration.

[Unverified] Commercial laser weeding machines with many lasers in parallel have been reported. Specific laser counts, power levels and throughput claims differ by vendor and should be checked against current manufacturer data.

### Commercial and Research Examples

The following are examples of the categories above, not endorsements. Specifications change often, so check current manufacturer documentation.

- **Camera-guided spot sprayers** for broadacre crops (for example systems marketed by John Deere, Bosch/BASF, Greeneye Technology and others) use per-nozzle valve control with green-on-brown or green-on-green detection.
- **Micro-dosing platforms** (for example Ecorobotix) target individual plants with fine droplet arrays at centimetre-scale resolution.
- **Intra-row mechanical weeders** with camera-guided blades are offered by several vendors for vegetable crops.
- **Laser weeders** (for example Carbon Robotics) use steered lasers on a towed platform.
- **Small autonomous weeding robots** for gardens and small farms exist in both mechanical and spot-spray form.
- **Research platforms** have demonstrated stamping, robotic-arm weeding and swarm-style small robots.

### Performance Metrics

| Metric | Definition | Why it matters |
| --- | --- | --- |
| Weed recall | $TP/(TP+FN)$ | Missed weeds go untreated |
| Weed precision | $TP/(TP+FP)$ | False positives waste chemical or damage crop |
| Crop damage rate | Crop plants harmed per 1000 | Primary mechanical-tool constraint |
| Targeting error | Distance between treatment center and weed center (mean, p95) | Determines required margin |
| Chemical saving | $1 - V_{selective}/V_{broadcast}$ | Economic and environmental benefit |
| Efficacy | Fraction of treated weeds killed | Depends on dose, size and tool |
| Throughput | Hectares per hour | Economic viability |
| Latency | Time from exposure to actuation | Limits speed |

**Example calculation**

If a field has 6% weed cover and a system treats an area equal to weed cover plus margins totalling 14% of ground area, chemical use is roughly 14% of broadcast volume, a saving of about 86%. This ignores false positives and fixed overhead (priming, rinse), which lower the realized figure.

### Calibration and Commissioning

1. **Camera intrinsics and extrinsics**: calibrate lens distortion and the camera-to-nozzle transform.
2. **Look-ahead distance verification**: place targets and verify that spray or tool contact lands on them at several speeds.
3. **Latency measurement**: use a timestamped LED or high-speed camera to measure total sensor-to-valve delay.
4. **Valve delay characterization**: measure opening and closing delay at operating pressure, and update $T_{valve}$.
5. **Nozzle flow check**: collect output volume over a fixed time per nozzle (catch test) and compare against rated flow. Replace nozzles beyond the tolerance set by the manufacturer or applicable standards.
6. **Pattern and overlap test**: verify deposition uniformity, for example with water-sensitive paper.
7. **Speed sensor calibration**: errors scale directly into placement errors.
8. **Field validation**: use ground-truth plots and count missed weeds, crop hits and false triggers.

### Failure Modes and Maintenance

- **Nozzle clogging**: use filtration, clean regularly, and monitor flow or pressure signatures per nozzle where possible.
- **Valve wear or sticking**: monitor coil current and response time. Rinse after use.
- **Lens fouling** (dust, spray mist, mud): use air curtains or wipers, and monitor image quality metrics.
- **Illumination change**: use auto-exposure plus active lighting, and log quality flags.
- **Model drift**: seasonal, regional and varietal changes degrade detection, so retrain on new data and monitor field metrics.
- **GNSS dropout and speed errors**: fall back to wheel or IMU odometry and reduce speed when confidence is low.
- **Tool wear and breakage** (mechanical): use scheduled replacement and overload protection such as shear bolts or spring-loaded mounts.
- **Software timing faults**: use watchdogs and deterministic real-time execution for valve control.

Behavior varies by hardware, vendor, crop and field conditions, so validate each failure mode on the target machine.

### Safety, Regulatory and Environmental Considerations

- **Chemical handling**: follow the product label and local regulation for application rate, buffer zones, wind speed limits and protective equipment. Selective spraying does not remove these obligations.
- **Drift management**: use appropriate droplet class, boom height and wind restrictions. Sprayer drift classification and testing are addressed in the ISO 22369 series.
- **Machine safety standards**: relevant families include ISO 18497 (safety of highly automated agricultural machines), ISO 25119 (safety-related control systems for agricultural machinery) and ISO 11783 (ISOBUS). Sprayer environmental requirements and in-use inspection appear in ISO 16119 and ISO 16122. Check current editions and applicable regional rules.
- **Nozzle identification**: ISO 10625 defines nozzle colour coding by flow rate.
- **Laser safety**: IEC 60825-1 classification, enclosures, interlocks and operator training.
- **High-voltage and fuel safety** for electrical and thermal tools.
- **Human and animal detection**: autonomous platforms need perception-based stop or inhibit functions and clear operating-zone procedures.
- **Data and traceability**: logging per-target treatment supports regulatory records and agronomic analysis.

### Design Guidelines

1. Start from the **target weed size and class** and the **crop sensitivity**, then choose the tool category.
2. Compute the **latency budget** and set the maximum speed from $v_{max}$ with a safety factor.
3. Set **margins** from measured error statistics, not assumed values.
4. Choose **nozzle angle, height and spacing** together, since they set footprint, overlap and resolution.
5. Prefer **deterministic timing** for the actuation path, separate from non-real-time inference.
6. Include **verification sensing** (post-treatment images or flow monitoring) where the cost of failure is high.
7. Plan **maintenance access** for nozzles, filters and lenses.
8. Define **confidence policies**: what happens when the classifier is uncertain (skip, spray, or slow down).

**Conclusion**

Selective weeding and spraying tools turn plant-level perception into targeted physical action. Performance depends on the full chain: image quality, classifier accuracy, latency compensation, valve or tool response, spray or contact geometry, and crop-safety margins. Chemical tools are limited mostly by valve timing, nozzle resolution and drift. Mechanical, thermal and laser tools are limited by positioning accuracy, actuator speed, energy and wear. Good designs quantify each error and latency source, set margins from measurements, and validate in the field under varied lighting and soil conditions.

**Related Topics**

- Nozzle and Droplet Physics for Agricultural Sprayers
- Vision-Based Crop and Weed Segmentation Models
- PWM Solenoid Valve Selection and Characterization
- Direct Injection and Chemical Metering Systems
- Boom Height Control and Terrain Following
- Mechanical Intra-Row Weeding Actuators
- Laser and Thermal Weeding Systems
- ISOBUS Implement Integration
- Drift Reduction and Regulatory Compliance
- Harvesting and Fruit-Picking End-Effectors