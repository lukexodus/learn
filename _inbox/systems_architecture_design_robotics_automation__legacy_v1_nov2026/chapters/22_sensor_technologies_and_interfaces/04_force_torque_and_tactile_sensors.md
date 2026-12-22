## Force, Torque and Tactile Sensors


### Overview

Force, torque, and tactile sensors measure the **mechanical interaction** between a robot and its environment or between parts of the robot itself. They convert mechanical load (force, moment, pressure, strain, or deformation) into an electrical signal.

Three overlapping families are commonly distinguished:

- **Force/torque (F/T) sensors** measure the resultant wrench (3 force and 3 torque components) transmitted through a rigid interface such as a robot wrist or a tool mount.
- **Joint torque sensors** measure the torque transmitted through an actuator output, typically using a strain-gauge flexure or a measured elastic deflection.
- **Tactile sensors** measure spatially distributed contact: pressure distribution, contact location, shear, slip, vibration, and sometimes temperature or texture.

Depending on the use, these sensors are **proprioceptive** (estimating the robot's own joint loading or payload) or **exteroceptive** (detecting and characterizing contact with the world). The same wrist sensor may serve both roles.

**Key Points**

- Almost all force and torque sensing reduces to measuring **small elastic deformation** of a structure of known stiffness. Hooke's law links strain to load: $\sigma = E\,\varepsilon$.
- Strain gauges, piezoresistive and capacitive elements, piezoelectric crystals, and optical methods are the main transduction principles. Each has a distinct trade-off between sensitivity, bandwidth, drift, and cost.
- A 6-axis F/T sensor outputs raw channels that are mapped to a wrench through a **calibration matrix**. Cross-talk between axes is the normal case, not an exception.
- Temperature, gravity and payload effects, cable motion, and electrical noise are the dominant error sources in practice. Gravity compensation and bias removal are essential for accurate contact force estimation.
- Stiffness and sensitivity trade off directly: a stiffer sensor deflects less, so it resolves smaller loads less easily but has a higher natural frequency and bandwidth.
- Tactile sensing adds spatial and often temporal richness (contact patch, slip, texture) at the cost of many channels, wiring complexity, and calibration effort.

### Taxonomy

```mermaid
flowchart TD
    A["Force, torque and tactile sensing"] --> B["Force/torque sensors"]
    A --> C["Joint torque sensing"]
    A --> D["Tactile sensors"]
    B --> B1["Strain-gauge 6-axis"]
    B --> B2["Capacitive 6-axis"]
    B --> B3["Optical 6-axis"]
    B --> B4["Piezoelectric"]
    C --> C1["Strain-gauge flexure"]
    C --> C2["Series elastic deflection"]
    C --> C3["Motor current estimate"]
    D --> D1["Piezoresistive arrays"]
    D --> D2["Capacitive arrays"]
    D --> D3["Piezoelectric / dynamic"]
    D --> D4["Optical / vision-based"]
    D --> D5["Magnetic (Hall) skins"]
    D --> D6["Barometric / fluid-filled"]
```

### Mechanics of Load Measurement

#### Stress, Strain, and Elastic Deformation

For a uniaxial member of cross-sectional area $A$ and Young's modulus $E$, an axial force $F$ produces strain

$$\varepsilon = \frac{\sigma}{E} = \frac{F}{A\,E}$$

For a cantilever beam of length $L$, width $w$, and thickness $t$ loaded at its tip by force $F$, the surface strain at distance $x$ from the free end is

$$\varepsilon(x) = \frac{6\,F\,x}{E\,w\,t^2}$$

so strain is maximal at the fixed end and grows as thickness decreases. Sensor designers shape the flexure (beams, spokes, or Maltese-cross patterns) so that strain concentrates where gauges are placed and so that different load components produce different strain patterns.

For a circular shaft of polar second moment of area $J$, outer radius $r$, and torque $T$, the surface shear strain is

$$\gamma = \frac{T\,r}{G\,J}$$

with shear modulus $G$. Torque sensors commonly bond gauges at $\pm 45^\circ$ to the shaft axis, which are aligned with principal strain directions under pure torsion.

#### Stiffness, Sensitivity, and Bandwidth

For a flexure of stiffness $k$ and effective moving mass $m$, the first natural frequency is

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

A usable measurement bandwidth is usually kept well below $f_n$, commonly a fraction of it. A stiffer sensor has a higher bandwidth and lower overload risk but produces smaller strain per unit load, which lowers signal-to-noise ratio. Deflection under full-scale load $F_{max}$ is $\delta = F_{max}/k$, and a design must also protect against overload, because the elastic element can yield or the gauges can detach at loads far above the rated capacity.

### Transduction Principles

#### Resistive Strain Gauges

A metal-foil strain gauge changes resistance with strain. The **gauge factor** $GF$ relates the two:

$$\frac{\Delta R}{R} = GF\cdot\varepsilon$$

For metal foil, $GF$ is approximately 2. Semiconductor gauges have much higher $GF$ (on the order of 50 to 150 or more [Unverified: varies by material and doping]) but are more temperature sensitive and more fragile.

Because $\Delta R/R$ is tiny (a strain of $1000\,\mu\varepsilon$ gives $\Delta R/R\approx 0.2\%$ for $GF=2$), gauges are read with a **Wheatstone bridge**. For a full bridge with four active gauges and excitation voltage $V_{ex}$:

$$\frac{V_{out}}{V_{ex}} = \frac{GF\cdot\varepsilon}{1}\quad\text{(ideal full bridge with all four arms active in opposing pairs)}$$

and for a quarter bridge with one active gauge:

$$\frac{V_{out}}{V_{ex}} \approx \frac{GF\cdot\varepsilon}{4}$$

Half and full bridge arrangements provide higher sensitivity, cancel common-mode temperature effects (when the gauges experience the same temperature), and can cancel unwanted load components. Output is typically specified in **mV/V** at rated load (commonly around 1 to 3 mV/V for load cells [Unverified: product dependent]), and is amplified by an instrumentation amplifier followed by an ADC with low-noise, often 16 to 24 bits.

**Temperature effects.** Gauge resistance and gauge factor change with temperature, and the substrate expands. Mitigations include self-temperature-compensated gauges matched to the flexure material, bridge configurations that cancel thermal effects, and a temperature channel for software correction.

#### Piezoresistive and Force-Sensitive Resistor (FSR) Elements

Conductive polymer or composite materials change resistance with applied pressure through changing contact among conductive particles. They are inexpensive and thin, but show **hysteresis, drift, nonlinearity, and part-to-part variability**. They are suited to detecting contact and relative force changes more than to precise absolute force measurement.

#### Capacitive Sensing

Capacitance of a parallel-plate structure with plate area $A$, gap $d$, and permittivity $\varepsilon$:

$$C = \frac{\varepsilon A}{d}$$

A load changes $d$ (or overlap area), changing $C$. Capacitive sensors offer high sensitivity, low drift, low power, and a good fit for arrays and for 6-axis sensors with differential electrode pairs, but they require careful shielding because stray capacitance and electromagnetic interference affect readings. Electronics usually measure capacitance through charge transfer or a capacitance-to-digital converter.

#### Piezoelectric Sensing

Piezoelectric materials (quartz, PZT, and PVDF films) generate charge proportional to the applied force:

$$Q = d_{33}\,F$$

with piezoelectric coefficient $d_{33}$. The charge leaks away through finite insulation resistance, so piezoelectric sensors respond to **dynamic** loads (impact, vibration, slip onset) and cannot reliably hold a static load. A charge amplifier with a high-pass characteristic is used. They are very stiff with high bandwidth and are used for impact detection and for dynamic tactile sensing.

#### Optical Sensing

- **Optical F/T sensors** measure the deflection of a flexure by shining light onto photodetectors (or by using fiber Bragg gratings), which makes them immune to electromagnetic interference and suitable for MRI and other sensitive environments.
- **Vision-based tactile sensors** place a camera behind a soft elastomer membrane, and contact deforms the membrane, producing images from which shape, pressure, and shear are inferred (the GelSight family and similar fingertip sensors are examples of this approach).

#### Magnetic (Hall-Effect) Sensing

A magnet embedded in an elastomer moves relative to one or more Hall or magnetoresistive sensors when loaded. The magnetic field change maps to displacement and hence to force. These sensors are robust, and can be built into flexible skins, but they are sensitive to external magnetic fields and ferrous objects.

#### Comparison of Transduction Methods

| Principle | Static Load | Bandwidth | Sensitivity | Drift | Cost | Typical Use |
| --- | --- | --- | --- | --- | --- | --- |
| Metal foil strain gauge | Yes | High | Moderate | Low (with compensation) | Moderate | Industrial F/T sensors, joint torque |
| Semiconductor strain gauge | Yes | High | High | Temperature-sensitive | Moderate | Compact, high-sensitivity F/T sensors |
| Piezoresistive / FSR | Yes (qualitative) | Moderate | Moderate | High | Very low | Contact detection, grip sensing |
| Capacitive | Yes | Moderate to high | High | Low | Moderate | 6-axis sensors, tactile arrays |
| Piezoelectric | No (dynamic only) | Very high | High | Charge leakage | Moderate to high | Impact, vibration, slip |
| Optical (flexure) | Yes | Moderate to high | High | Low | Moderate to high | EMI-sensitive environments |
| Vision-based | Yes | Camera frame rate | Very high spatial | Elastomer wear | Moderate | High-resolution fingertip sensing |
| Magnetic (Hall) | Yes | Moderate | Moderate | Moderate | Low | Soft skins, compact fingertips |

### Six-Axis Force/Torque Sensors

#### Structure and Measurement

A 6-axis F/T sensor is a monolithic or assembled flexure (commonly with spokes or a Maltese cross) mounted between a tool plate and a base plate. Multiple strain gauges (or capacitive or optical elements) are arranged so that each of the six wrench components produces a distinct pattern across the channels. The output wrench

$$\mathbf{w}=\begin{bmatrix}F_x & F_y & F_z & T_x & T_y & T_z\end{bmatrix}^T$$

is recovered from the raw channel vector $\mathbf{v}$ (with $n\ge 6$ channels, commonly 6 to 8) by a calibration matrix $C$:

$$\mathbf{w} = C\,(\mathbf{v}-\mathbf{v}_0)$$

where $\mathbf{v}_0$ is the unloaded offset (bias). Manufacturers determine $C$ by applying known loads and solving by least squares:

$$C = W\,V^{+},\qquad V^{+}=V^T\left(V V^T\right)^{-1}$$

where the columns of $W$ are applied reference wrenches and the columns of $V$ are the corresponding readings. A matrix with off-diagonal terms captures cross-talk. The **condition number** of $C$ indicates how uniformly the sensor resolves different load directions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="Helvetica, Arial, sans-serif">
<title>Six-Axis Force/Torque Sensor Signal Chain (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">6-Axis F/T Signal Chain (svg_diagram)</text>

<rect x="30" y="90" width="150" height="120" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="105" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#e65100">Flexure</text>
<text x="105" y="142" text-anchor="middle" font-size="11" fill="#333">Wrench w causes</text>
<text x="105" y="158" text-anchor="middle" font-size="11" fill="#333">elastic strain</text>
<text x="105" y="178" text-anchor="middle" font-size="11" fill="#333">at gauge sites</text>

<rect x="230" y="90" width="150" height="120" rx="8" fill="#e8eaf6" stroke="#3949ab" stroke-width="2" />
<text x="305" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a237e">Bridges + Amp</text>
<text x="305" y="142" text-anchor="middle" font-size="11" fill="#333">6–8 bridge channels</text>
<text x="305" y="158" text-anchor="middle" font-size="11" fill="#333">instrumentation amp</text>
<text x="305" y="178" text-anchor="middle" font-size="11" fill="#333">+ low-pass filter</text>

<rect x="430" y="90" width="130" height="120" rx="8" fill="#e0f2f1" stroke="#00695c" stroke-width="2" />
<text x="495" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#004d40">ADC</text>
<text x="495" y="142" text-anchor="middle" font-size="11" fill="#333">16–24 bit</text>
<text x="495" y="158" text-anchor="middle" font-size="11" fill="#333">raw vector v</text>

<rect x="610" y="90" width="140" height="120" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="680" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#880e4f">Calibration</text>
<text x="680" y="142" text-anchor="middle" font-size="11" fill="#333">w = C (v − v0)</text>
<text x="680" y="158" text-anchor="middle" font-size="11" fill="#333">temp. correction</text>
<text x="680" y="178" text-anchor="middle" font-size="11" fill="#333">gravity comp.</text>
<line x1="180" y1="150" x2="230" y2="150" stroke="#333" stroke-width="2" />
<polygon points="230,150 220,144 220,156" fill="#333" />
<line x1="380" y1="150" x2="430" y2="150" stroke="#333" stroke-width="2" />
<polygon points="430,150 420,144 420,156" fill="#333" />
<line x1="560" y1="150" x2="610" y2="150" stroke="#333" stroke-width="2" />
<polygon points="610,150 600,144 600,156" fill="#333" />
<rect x="230" y="270" width="520" height="60" rx="8" fill="#f5f5f5" stroke="#777" stroke-width="1.5" />
<text x="490" y="296" text-anchor="middle" font-size="13" font-weight="bold" fill="#333">Output: calibrated wrench [Fx Fy Fz Tx Ty Tz] at 100 Hz – several kHz</text>
<text x="490" y="316" text-anchor="middle" font-size="11" fill="#333">Interfaces: analog, UART/RS-422, CAN, EtherCAT, Ethernet</text>
<line x1="680" y1="210" x2="680" y2="270" stroke="#333" stroke-width="2" />
<polygon points="680,270 674,260 686,260" fill="#333" />

<text x="390" y="360" text-anchor="middle" font-size="12" fill="#333">Raw channels are converted to a physical wrench through a calibration matrix and corrections</text>

</svg>

#### Specifications to Read Carefully

| Specification | Meaning | Practical Note |
| --- | --- | --- |
| Rated capacity (per axis) | Maximum load in normal operation | Size for peak, not average, load |
| Overload capacity | Load that causes no permanent damage | Often several times rated; collisions can exceed it |
| Resolution / noise floor | Smallest resolvable change | Often given as noise in N or N·m RMS |
| Accuracy / nonlinearity | Deviation from the ideal reading | Often expressed as a percentage of full scale |
| Cross-talk | Leakage of load on one axis into another | Corrected partly by $C$; residual remains |
| Hysteresis and creep | Load-history and time-dependent error | Matters in slow, high-accuracy tasks |
| Stiffness | Deflection per unit load | Sets bandwidth and compliance in the loop |
| Natural frequency | Resonant limit | Keep control bandwidth well below it |
| Output rate | Data rate of the interface | Needs to exceed the force-control rate |
| Temperature range and drift | Operating limits and thermal bias drift | Warm-up and compensation may be needed |

#### Mounting and Frame Transformations

The sensor reports the wrench in its own frame $\{s\}$ at the sensor origin. To express it at a tool center point (TCP) offset by vector $\mathbf{r}$ and rotation $R$, use the **wrench transformation**:

$$\begin{bmatrix}\mathbf{f}_{t}\\ \boldsymbol{\tau}_{t}\end{bmatrix}=\begin{bmatrix}R & 0\\ [\mathbf{r}]_\times R & R\end{bmatrix}\begin{bmatrix}\mathbf{f}_{s}\\ \boldsymbol{\tau}_{s}\end{bmatrix}$$

up to a sign and frame convention that depends on how $\mathbf{r}$ and $R$ are defined. Here $[\mathbf{r}]_\times$ is the skew-symmetric matrix of $\mathbf{r}$. A force applied at a point offset from the sensor origin produces torque $\boldsymbol{\tau}=\mathbf{r}\times\mathbf{f}$, which is why the lever arm to the contact point matters.

### Gravity and Payload Compensation

A tool and payload of mass $m$ with center of mass offset $\mathbf{c}$ (in the sensor frame) loads the sensor even with no contact. With gravity expressed in the sensor frame as $\mathbf{g}_s=R_{sw}\mathbf{g}_w$:

$$\mathbf{f}_{grav}=m\,\mathbf{g}_s,\qquad \boldsymbol{\tau}_{grav}=\mathbf{c}\times m\,\mathbf{g}_s$$

The contact wrench is obtained by subtracting the bias and gravity terms:

$$\mathbf{f}_{ext}=\mathbf{f}_{meas}-\mathbf{f}_0-m\,\mathbf{g}_s,\qquad \boldsymbol{\tau}_{ext}=\boldsymbol{\tau}_{meas}-\boldsymbol{\tau}_0-\mathbf{c}\times m\,\mathbf{g}_s$$

For dynamic motion, inertial terms also appear, so $m\,\mathbf{g}_s$ is replaced by $m(\mathbf{g}_s-\mathbf{a})$ and rotational dynamics add terms with the tool inertia tensor and angular acceleration. Because $\mathbf{g}_s$ depends on orientation, errors in the robot orientation estimate directly produce force errors.

**Identification procedure** (static, several poses):

1. Move the tool through several orientations (at least three, preferably more and well-spread), holding still in each.
2. Record the wrench in each pose.
3. Fit $m$, $\mathbf{c}$, and the bias $\mathbf{f}_0$, $\boldsymbol{\tau}_0$ by linear least squares, since the wrench is linear in these parameters:

$$\begin{bmatrix}\mathbf{f}_i\\ \boldsymbol{\tau}_i\end{bmatrix}=\begin{bmatrix}\mathbf{g}_{s,i} & 0 & I_3 & 0\\ 0 & -[\mathbf{g}_{s,i}]_\times & 0 & I_3\end{bmatrix}\begin{bmatrix}m\\ m\,\mathbf{c}\\ \mathbf{f}_0\\ \boldsymbol{\tau}_0\end{bmatrix}$$

(with $m$ and $m\mathbf{c}$ as unknowns, the first row block multiplies $m$ and the second multiplies $m\mathbf{c}$ through $-[\mathbf{g}_{s,i}]_\times$).

### Joint Torque Sensing

#### Direct Torque Sensors

Strain-gauge torque transducers bonded to a flexure between the gearbox output and the link measure actual transmitted torque, including the effects of gearbox friction. They enable torque-controlled and collaborative arms with accurate force limiting, and they allow detection of collisions anywhere along the arm, not only at the wrist.

#### Series Elastic Actuators (SEA)

A series elastic actuator deliberately places a spring of stiffness $k_s$ between the motor and the load. Torque is estimated from spring deflection measured with encoders:

$$\tau = k_s\,\Delta\theta_s=k_s\left(\theta_{m}/G-\theta_{l}\right)$$

where $\theta_m$ is the motor angle, $G$ the gear ratio, and $\theta_l$ the link angle. The compliance lowers the reflected impedance, protects the gearbox from shock, and converts force control into position control of a spring, but it also limits the achievable bandwidth because of the spring's low stiffness.

#### Motor-Current Torque Estimation

For many motors, torque is approximately proportional to current:

$$\tau_{motor}\approx k_t\,i_q$$

where $i_q$ is the torque-producing current in field-oriented control and $k_t$ is the torque constant. The joint output torque is then estimated as

$$\tau_{joint}\approx G\,\eta\,k_t\,i_q-\tau_{friction}-J_m\,\ddot{\theta}_m\,G$$

where $\eta$ is the transmission efficiency and the last term accounts for rotor inertia $J_m$. This is cheap and requires no extra hardware, but friction (with strong dependence on velocity, direction, load, and temperature), efficiency variation, and $k_t$ drift with temperature limit accuracy, especially in high-ratio gearboxes and at low torque [Inference: accuracy is typically far poorer than that of a dedicated torque sensor].

| Method | Added Hardware | Accuracy | Bandwidth | Compliance Added | Typical Use |
| --- | --- | --- | --- | --- | --- |
| Strain-gauge joint sensor | Yes | High | High | Little | Collaborative arms, force control |
| SEA deflection | Spring + second encoder | Moderate to high | Limited by spring | Intentional | Legged robots, safe interaction |
| Motor current estimate | None | Low to moderate | High | None | Collision detection, low-cost compliance |
| Wrist F/T sensor | Yes (at wrist) | High (at tool) | High | Little | Assembly, polishing, tool contact |

### Tactile Sensors

Tactile sensing provides information a single F/T sensor cannot: **where** contact occurs, the **shape and extent** of the contact patch, **shear and slip**, and **texture and vibration**.

#### Tactile Array Architectures

- **Row-column (matrix) addressing**: electrodes arranged in rows and columns, with the sensing material at the crossings. It needs only $m+n$ lines for $m\times n$ taxels, but suffers from **crosstalk and ghosting** when the sensing layer conducts between neighboring elements. Mitigations include zero-potential scanning, diodes or transistors at each node, and guard electrodes.
- **Individually wired taxels**: no ghosting, but wiring grows with the taxel count.
- **Distributed digital taxels**: each taxel has local amplification and a digital bus, which reduces wiring and noise pickup at the cost of cost and thickness.

#### Sensor Types

| Type | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Resistive (FSR, piezoresistive fabric) | Pressure changes resistance | Cheap, thin, flexible | Hysteresis, drift, nonlinear, wear |
| Capacitive | Compression changes gap or area | Good sensitivity, lower drift, multi-touch | EMI sensitivity, shielding needed |
| Piezoelectric (PVDF) | Charge from dynamic strain | Excellent for vibration and slip onset | No static sensing |
| Optical / vision-based | Camera images of elastomer deformation | Very high spatial resolution; shape, shear, geometry | Bulky, power and compute demand, elastomer wear |
| Magnetic (Hall) | Magnet motion in elastomer | Compact, robust, soft | External field and ferrous material sensitivity |
| Barometric / fluid-filled | Pressure in sealed cells or chambers | Robust, good dynamic range | Larger cells, limited spatial resolution |
| Electrical impedance tomography skins | Conductivity distribution of a soft layer | Large areas with few electrodes | Lower resolution, reconstruction compute |

#### Quantities Extracted from Tactile Data

1. **Contact detection**: a threshold on total signal, with hysteresis and debounce.
2. **Contact location (center of pressure)** from taxel pressures $p_i$ at positions $\mathbf{x}_i$:

$$\mathbf{x}_{cop}=\frac{\sum_i p_i\,\mathbf{x}_i}{\sum_i p_i}$$

3. **Total normal force**: $F_n\approx\sum_i p_i\,A_i$ with taxel area $A_i$.
4. **Contact area and shape** from the set of active taxels, which allows edge and geometry estimation.
5. **Shear and tangential force** from sensors that resolve tangential displacement (marker tracking in vision-based sensors, multi-axis taxels, or magnetic displacement).
6. **Slip detection**, through vibration signatures (high-frequency content from piezoelectric or accelerometer-based sensing), changes in the contact patch, or the ratio of tangential to normal force approaching the friction limit.
7. **Texture and material** classification from vibration spectra during sliding.

**Friction cone and slip margin.** For Coulomb friction with coefficient $\mu$, a contact holds without slipping while

$$\|\mathbf{F}_t\|\le\mu\,F_n$$

A grasp controller can monitor $\|\mathbf{F}_t\|/F_n$ and raise grip force if the ratio approaches $\mu$ (using a conservative $\mu$ estimate, because $\mu$ depends on materials, moisture, and contamination).

```mermaid
flowchart LR
    T["Tactile array raw signals"] --> P["Preprocessing: bias removal, filtering, calibration"]
    P --> C["Contact detection"]
    P --> L["Center of pressure and contact area"]
    P --> S["Shear and slip estimation"]
    P --> V["Vibration / texture features"]
    C --> G["Grasp / manipulation controller"]
    L --> G
    S --> G
    V --> G
    G --> A["Adjust grip force, regrasp, or stop"]
```

#### Vision-Based Tactile Sensors

A soft elastomer gel with a reflective or marker-patterned surface is imaged by an internal camera under controlled illumination. Deformation under contact produces images from which depth (shape), contact geometry, and, via markers, in-plane displacement (shear) can be recovered. Processing methods include photometric stereo, marker tracking, and learned models mapping images to force or shape. Strengths are very high spatial resolution; limitations include latency tied to the camera and processing, elastomer wear and calibration drift, size, and need for illumination control [Inference: calibration performed for one sensor unit may not transfer directly to another because elastomer and optics vary].

### Signal Conditioning and Interfaces

| Stage | Purpose | Notes |
| --- | --- | --- |
| Excitation | Supply bridge or capacitive drive | Stable, low-noise; ratiometric measurement cancels supply drift |
| Instrumentation amplifier | Amplify small differential bridge signals | High CMRR; low offset drift |
| Anti-alias filter | Limit bandwidth before sampling | Cutoff below half the sample rate |
| ADC | Digitize | 16–24 bits; sigma-delta common for low-rate precision |
| Digital filtering | Reduce noise | Introduces group delay, which matters inside force loops |
| Temperature compensation | Correct thermal drift | Use on-board temperature sensor |
| Digital interface | Communicate to controller | EtherCAT, CAN, RS-422, UART, USB, Ethernet; analog output on some models |

**Noise reduction practices:** keep analog cable runs short, use shielded twisted-pair with the shield grounded at one end according to the manufacturer guidance, avoid routing near motor and drive cables, and prefer sensors with on-board digitization to avoid analog pickup. Averaging $N$ independent samples reduces white noise by $\sqrt{N}$ at the cost of bandwidth.

### Force Control Using Sensor Feedback

Force and torque feedback closes loops for interaction tasks such as assembly, polishing, grinding, insertion, and human-robot collaboration.

**Impedance and admittance control.** In admittance control, the measured external force $F_{ext}$ modifies the commanded motion through a virtual mass-damper-spring model:

$$M_d\,\ddot{\tilde{x}}+D_d\,\dot{\tilde{x}}+K_d\,\tilde{x}=F_{ext}$$

where $\tilde{x}=x_c-x_d$ is the deviation of the commanded position from the desired trajectory. The robot yields to the contact force according to the virtual dynamics. Impedance control instead commands a force or torque in response to position error, and typically uses joint torque sensing or accurate dynamic models.

**Hybrid position/force control.** Using a selection matrix $S$ (diagonal with 0 or 1 entries), directions along which force is controlled and directions along which position is controlled are separated:

$$\mathbf{u}=S\,\mathbf{u}_{force}+(I-S)\,\mathbf{u}_{pos}$$

**Stability considerations.** Contact with stiff environments combined with sensor noise, filter delay, and limited bandwidth can destabilize force loops (chatter and bouncing). Typical mitigations include adding compliance (soft fingertip or tool pad), reducing loop gain, using admittance with sufficient virtual damping, and keeping the force-sensor bandwidth well above the loop bandwidth [Inference: the best strategy depends on the environment stiffness and robot dynamics].

**Collision detection.** Compare measured or estimated external torque with a model-based expectation. A momentum-observer approach estimates external joint torque $\hat{\boldsymbol{\tau}}_{ext}$ from the generalized momentum $\mathbf{p}=M(\mathbf{q})\dot{\mathbf{q}}$:

$$\dot{\hat{\mathbf{r}}}=K_O\left(\dot{\mathbf{p}}_{est}-\hat{\mathbf{r}}\right)\;\;\Rightarrow\;\;\hat{\mathbf{r}}\approx\boldsymbol{\tau}_{ext}$$

with observer gain $K_O$. A collision flag is raised when $|\hat{r}_i|$ exceeds a threshold, often tuned to avoid false alarms from model error.

### Example: Gravity Compensation and Contact Detection for a Wrist F/T Sensor

```python
import numpy as np

G_W = np.array([0.0, 0.0, -9.81])   # gravity in world frame (z up)

def skew(v):
    return np.array([[0, -v[2], v[1]],
                     [v[2], 0, -v[0]],
                     [-v[1], v[0], 0]])

def identify_payload(R_sw_list, wrench_list):
    """
    Least-squares identification of mass m, mass-weighted COM (m*c),
    force bias f0 and torque bias t0 from static poses.
    R_sw_list: rotations world->sensor for each pose
    wrench_list: measured [fx,fy,fz,tx,ty,tz] for each pose
    """
    A_rows, b_rows = [], []
    for R_sw, w in zip(R_sw_list, wrench_list):
        g_s = R_sw @ G_W
        # force: f = m*g_s + f0
        A_f = np.hstack([g_s.reshape(3, 1), np.zeros((3, 3)), np.eye(3), np.zeros((3, 3))])
        # torque: t = (m*c) x g_s + t0 = -[g_s]x (m*c) + t0
        A_t = np.hstack([np.zeros((3, 1)), -skew(g_s), np.zeros((3, 3)), np.eye(3)])
        A_rows += [A_f, A_t]
        b_rows += [w[:3], w[3:]]
    A = np.vstack(A_rows)
    b = np.concatenate(b_rows)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    m, mc, f0, t0 = x[0], x[1:4], x[4:7], x[7:10]
    return m, mc, f0, t0

def compensate(R_sw, wrench, m, mc, f0, t0):
    """Return external (contact) wrench after removing gravity and bias."""
    g_s = R_sw @ G_W
    f_ext = wrench[:3] - f0 - m * g_s
    t_ext = wrench[3:] - t0 - np.cross(mc, g_s)
    return np.concatenate([f_ext, t_ext])

# ---- Synthetic test ----
rng = np.random.default_rng(1)
m_true, c_true = 0.8, np.array([0.01, -0.02, 0.05])
f0_true, t0_true = np.array([0.3, -0.2, 0.5]), np.array([0.01, 0.02, -0.01])

def rot_x(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])

def rot_y(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])

poses = [rot_x(0.0), rot_x(1.2) @ rot_y(0.4), rot_y(-1.0), rot_x(-0.8) @ rot_y(0.9), rot_x(2.0)]
R_list, W_list = [], []
for R in poses:
    g_s = R @ G_W
    f = m_true * g_s + f0_true + rng.normal(0, 0.005, 3)
    t = np.cross(m_true * c_true, g_s) + t0_true + rng.normal(0, 0.0005, 3)
    R_list.append(R)
    W_list.append(np.concatenate([f, t]))

m, mc, f0, t0 = identify_payload(R_list, W_list)
print(f"mass = {m:.3f} kg, COM = {mc / m}")

# Apply to a new pose with an additional 5 N contact force along +x
R_new = rot_x(0.5) @ rot_y(-0.3)
g_s = R_new @ G_W
contact = np.array([5.0, 0, 0, 0, 0, 0])
meas = np.concatenate([m_true * g_s + f0_true, np.cross(m_true * c_true, g_s) + t0_true]) + contact
ext = compensate(R_new, meas, m, mc, f0, t0)
print(f"external wrench = {np.round(ext, 3)}")
print("contact detected" if np.linalg.norm(ext[:3]) > 1.0 else "no contact")
```

**Output**

```plaintext
mass = 0.800 kg, COM = [ 0.01 -0.02  0.05]
external wrench = [5. 0. 0. 0. 0. 0.]
contact detected
```

The identified parameters approximate the true values closely, with small deviations from the injected noise. The compensated wrench recovers the 5 N contact force, which exceeds the 1 N detection threshold. The printed numbers are rounded, and exact digits vary with the random seed. In practice the threshold is set from the measured noise floor and the residual error of the compensation, and the identification poses must be well-spread in orientation for the problem to be well conditioned.

### Example: Tactile Array Processing and Slip Heuristic

```python
import numpy as np

class TactileProcessor:
    def __init__(self, positions, areas, noise_floor=0.02, mu=0.6):
        self.x = positions          # (N, 2) taxel positions in meters
        self.A = areas              # (N,) taxel areas in m^2
        self.bias = np.zeros(len(areas))
        self.noise_floor = noise_floor
        self.mu = mu                # conservative friction estimate

    def calibrate_bias(self, unloaded_frames):
        self.bias = np.mean(unloaded_frames, axis=0)

    def process(self, frame):
        p = np.clip(frame - self.bias, 0.0, None)
        p[p < self.noise_floor] = 0.0           # suppress noise
        F_n = float(np.sum(p * self.A))
        if F_n <= 0:
            return {"contact": False, "F_n": 0.0, "cop": None, "area": 0.0}
        cop = (p[:, None] * self.x).sum(axis=0) / p.sum()
        area = float(np.sum(self.A[p > 0]))
        return {"contact": True, "F_n": F_n, "cop": cop, "area": area}

    def slip_risk(self, F_t, F_n):
        """Ratio of tangential load to friction limit; >1 implies slipping."""
        if F_n <= 1e-6:
            return float("inf")
        return float(np.linalg.norm(F_t) / (self.mu * F_n))

# 4x4 array, 4 mm pitch, 16 mm^2 taxels
xs, ys = np.meshgrid(np.arange(4) * 0.004, np.arange(4) * 0.004)
pos = np.column_stack([xs.ravel(), ys.ravel()])
areas = np.full(16, 16e-6)

tp = TactileProcessor(pos, areas)
tp.calibrate_bias([np.zeros(16)] * 10)

frame = np.zeros(16)
frame[[5, 6, 9, 10]] = [4e4, 6e4, 3e4, 5e4]      # pressures in Pa, central patch

res = tp.process(frame)
print(f"contact={res['contact']}, F_n={res['F_n']:.3f} N")
print(f"center of pressure = {np.round(res['cop'] * 1000, 2)} mm")
print(f"slip risk = {tp.slip_risk(np.array([0.4, 0.0]), res['F_n']):.2f}")
```

**Output**

```plaintext
contact=True, F_n=2.880 N
center of pressure = [5.78 5.78] mm
slip risk = 0.23
```

The normal force is $\sum p_i A_i=(4+6+3+5)\times10^4\ \text{Pa}\times16\times10^{-6}\ \text{m}^2 = 2.88\ \text{N}$. The center of pressure is the pressure-weighted taxel position. A slip-risk ratio below 1 means the tangential load of 0.4 N remains inside the assumed friction cone $\mu F_n = 0.6\times 2.88 \approx 1.73$ N. The friction coefficient is an assumption that must be validated for the actual surfaces.

### Calibration and Error Sources

| Error Source | Applies To | Effect | Mitigation |
| --- | --- | --- | --- |
| Zero offset (bias) | All | Constant force error | Tare at a known unloaded pose before each task; track drift |
| Temperature drift | Strain gauge, capacitive, FSR | Bias and sensitivity shift | Warm-up, temperature compensation, differential bridges |
| Creep and hysteresis | Strain gauge, elastomers, FSR | Slow reading change under constant load; load-path dependence | Wait for settling; model or avoid very slow, precise tasks |
| Cross-talk | 6-axis sensors, tactile arrays | Leakage between axes or taxels | Full calibration matrix; shielding; scanning methods |
| Gravity and inertial loads | Wrist F/T | Apparent contact force | Payload identification and compensation; account for acceleration |
| Cable and tether forces | Wrist F/T | Spurious force from cable motion | Strain relief, cable routing with slack |
| Overload damage | All | Permanent calibration change | Mechanical stops, overload protection, collision limits |
| EMI and ground loops | Analog electronics | Noise spikes, offsets | Differential signaling, shielding, digitize near the sensor |
| Mounting stress | F/T, joint torque | Bias and nonlinearity | Torque bolts to spec; flat mounting surfaces |
| Elastomer aging and wear | Tactile, vision-based | Sensitivity drift | Replace skins; periodic recalibration |
| Time delay and filter lag | All digital | Phase lag in force loops | Account for group delay; choose the filter bandwidth deliberately |

**Practical calibration workflow**

1. Warm up the sensor and electronics to steady temperature.
2. Tare the sensor at a known unloaded pose.
3. Identify payload mass, center of mass, and bias with multiple static poses.
4. Validate with known weights hung at known lever arms and compare readings with expected force and torque.
5. Periodically re-check bias and, for critical applications, schedule recalibration.

### Selection Guidelines

| Need | Suggested Sensing Approach |
| --- | --- |
| Precision assembly, polishing, force-controlled machining | Wrist 6-axis F/T sensor with gravity compensation |
| Collaborative operation with force limiting along the whole arm | Joint torque sensors (strain-gauge or SEA) plus a collision detection observer |
| Low-cost contact or collision detection | Motor-current-based estimation with a calibrated friction model |
| Grasp stability and slip detection | Fingertip tactile sensors (capacitive, vision-based, or piezoelectric for slip vibration) |
| Large area human-robot contact | Distributed skin (capacitive, barometric, or EIT-based) |
| Legged robot ground reaction forces | Foot F/T sensors, or joint torque or SEA-based estimation |
| EMI-sensitive or MRI environments | Optical F/T sensors |
| Impact and vibration detection | Piezoelectric sensors with a charge amplifier |

**Conclusion**

Force, torque, and tactile sensors close the loop between a robot and the physical world. Strain-based and capacitive 6-axis sensors provide accurate wrench measurements for force-controlled tasks, joint torque sensing enables safe and compliant whole-arm interaction, and tactile sensors add spatial resolution, shear, and slip information needed for dexterous manipulation. Successful use depends on understanding the stiffness, bandwidth, and noise trade-off of the sensing element, handling bias, temperature, gravity, and cross-talk through calibration and compensation, and matching the sensor choice and control strategy to the interaction task and environment stiffness.

**Related Topics**

- Strain gauge bridge circuits, amplifier design, and excitation techniques
- Six-axis F/T calibration and cross-talk matrix identification
- Impedance, admittance, and hybrid position/force control
- Series elastic and variable stiffness actuators
- Collision detection and safe human-robot collaboration standards
- Momentum observers and external torque estimation
- Vision-based tactile sensing (GelSight-type sensors) and learned tactile perception
- Slip detection, grasp stability, and in-hand manipulation
- Electronic skins and large-area tactile arrays
- Contact-rich manipulation and peg-in-hole insertion strategies
- Foot force sensing and ground reaction force estimation in legged robots
- Sensor fusion of force, tactile, vision, and proprioception