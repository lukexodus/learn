## Process Monitoring and Closed Loop Control in Deposition


### Scope and Definitions

**Directed Energy Deposition (DED)** is an additive manufacturing process class in which focused thermal energy (laser, electron beam, or plasma/electric arc) melts feedstock (powder or wire) as it is deposited onto a substrate or previous layer. Variants include laser powder DED (LP-DED, also called LENS or DMD), laser wire DED, electron beam wire DED (EBAM), and wire arc additive manufacturing (WAAM).

| Term | Meaning |
| --- | --- |
| **In-situ monitoring** | Measuring the process during the build, without stopping it |
| **Process signature** | A measured quantity (melt pool area, peak temperature, acoustic energy) that correlates with part quality |
| **Open-loop control** | Parameters are fixed in advance (G-code, recipe) and do not react to measurements |
| **Closed-loop control** | Measurements are compared with a reference and parameters are adjusted automatically to reduce the error |
| **Intra-layer (real-time) control** | Correction within a single track or layer, on millisecond to second timescales |
| **Layer-to-layer (inter-layer) control** | Correction applied between layers using the previous layer's measurements |
| **Qualification** | Collecting evidence that process output stays within specification |

**Key Points**

- Monitoring answers "what is the process doing?" Control answers "what should the process do next?"
- A control loop is only as good as its sensor: noise, latency, calibration drift, and the sensor's relationship to the quantity that actually matters (defect, microstructure, geometry) set the achievable performance.
- DED has strong thermal memory. Heat accumulates as geometry grows, so a fixed parameter set that works on layer 1 often drifts out of window by layer 50.
- Fast actuators (laser power) regulate thermal variables. Slow actuators (powder feed, Z increment, dwell time) regulate geometry and mass deposition.

### Why Monitoring and Control Are Needed

#### Sources of Process Variation

- **Thermal:** heat accumulation, changing conduction paths (thin walls vs. bulk), start/stop and corner effects, preheat drift, and interpass temperature.
- **Material delivery:** powder flow fluctuations, nozzle clogging, powder moisture or batch variation, catchment efficiency changes with standoff, and wire feed slip.
- **Geometric:** layer-height drift, standoff error, substrate distortion, and toolpath deviations from axis acceleration.
- **Environmental:** oxygen and moisture level in the chamber, shield gas flow, lens contamination, and plume or spatter occlusion.
- **Machine:** laser power drift, optics thermal lensing, robot or CNC compliance, and arc instability in WAAM.

#### Defects, Signatures, and Corrective Actions

| Defect or condition | Typical in-situ signature | Typical corrective action |
| --- | --- | --- |
| Heat accumulation / overheating | Melt pool area and peak temperature rise, cooling rate falls | Reduce power, increase speed, insert dwell or interpass cooling |
| Lack of fusion / insufficient energy | Melt pool area and temperature fall, weak emission | Increase power, reduce speed, flag region for NDT |
| Layer-height drift | Profile scanner shows height deviation from the nominal | Adjust Z increment, feed rate, or speed (layer-to-layer) |
| Powder starvation / clog | Sudden drop in pool size and emission, powder stream imaging anomaly | Pause, purge nozzle, alert operator |
| Gas porosity / keyholing | Spatter bursts, acoustic and emission spikes, pool instability | Adjust power and gas flow, flag for inspection |
| Oxidation | Spectral line changes, discoloration, chamber O2 rise | Increase shielding, hold deposition |
| Cracking | Acoustic transients, high thermal gradients | Preheat, reduce cooling rate (reliable in-situ detection is limited [Inference]) |
| Corner overheating | Pool grows where the axes decelerate | Feedforward power scheduling tied to velocity |

### Process Physics Linking Signals to Quality

#### Mass Balance and Geometry

For powder DED, the deposited cross-sectional area per track is:

$$A = \frac{\eta_c\,\dot{m}}{\rho\,v}$$

where $\eta_c$ is catchment efficiency, $\dot{m}$ is powder mass flow, $\rho$ is density, and $v$ is travel speed. For wire DED with complete transfer:

$$A = \frac{\pi d_w^{2}}{4}\,\frac{v_w}{v}$$

where $d_w$ is wire diameter and $v_w$ is wire feed speed. For a wall-like layer of width $w$, the effective layer height is approximately $h \approx A/w$. For a single track on a flat substrate, a parabolic cap model gives $A = \tfrac{2}{3}wh$.

Height scales as $1/v$ and linearly with feed rate, which is why speed and feed are natural geometric actuators.

#### Energy Input

Common DED energy metrics are:

$$E_s = \frac{P}{v\,d_b} \quad \text{(specific energy, J/mm}^2\text{)} \qquad E_m = \frac{P}{\dot{m}} \quad \text{(energy per unit mass, J/g)}$$

where $P$ is absorbed or nominal power and $d_b$ is beam diameter. These are proxies, and the thermal state can still drift at constant $E_s$ because of accumulated heat.

#### Moving Point-Source Temperature (Rosenthal Solution)

For a point source moving at speed $v$ on a semi-infinite body with constant properties:

$$T-T_0=\frac{\eta P}{2\pi k R}\exp\!\left[-\frac{v\,(R+\xi)}{2\alpha}\right]$$

with $\xi = x - vt$, $R=\sqrt{\xi^{2}+y^{2}+z^{2}}$, absorptivity $\eta$, thermal conductivity $k$, and thermal diffusivity $\alpha$. It captures the scaling (pool size grows with $P$, shrinks with $v$) but neglects latent heat, temperature-dependent properties, and finite geometry, so it is useful for feedforward intuition, not precise prediction.

#### Solidification Variables

$$\dot{T} = G\,R, \qquad R = v\cos\theta$$

Here $G$ is the thermal gradient at the solidification front, $R$ is the solidification front velocity, and $\theta$ is the angle between the scan direction and the front normal. The ratio $G/R$ influences the solidification mode (planar, cellular, columnar dendritic, equiaxed), and $G\cdot R$ sets microstructure scale. Cooling rate and gradient are therefore the monitoring targets when microstructure is the control objective.

#### Lumped Heat Accumulation

$$\rho c_p V\frac{dT}{dt}=\eta P-h_c A_s\,(T-T_\infty), \qquad \tau_{th}=\frac{\rho c_p V}{h_c A_s}$$

As a part grows, $V$ increases faster than the cooling surface $A_s$ for compact geometries, so the effective thermal time constant grows and steady-state temperature rises. Thin walls behave differently because conduction into the substrate dominates early and is lost as the wall grows. This explains why identical parameters give different pool sizes at different build heights.

### Sensing Modalities

| Modality | Measured quantity | Typical rate (vendor/system dependent) | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Coaxial CMOS camera (visible/NIR) | Melt pool shape, area, intensity | 100 Hz to several kHz (windowed) | Rich 2D data, travel-direction independent view | Saturation, plume/spatter, intensity is not calibrated temperature |
| Off-axis camera | Pool, deposit profile, powder stream | 30 Hz to kHz | Flexible placement, 3D context | View changes with scan direction, occlusion |
| Single-color pyrometer | Spot temperature or radiance | kHz to tens of kHz | Fast, simple, robust | Depends on emissivity, single point |
| Two-color (ratio) pyrometer | Temperature from the intensity ratio | kHz to tens of kHz | Less sensitive to emissivity (grey-body assumption) | Wavelength-dependent emissivity and plume absorption bias it |
| Thermal camera (LWIR microbolometer / MWIR) | 2D temperature field, cooling behavior | Tens of Hz (microbolometer), hundreds of Hz (cooled) | Thermal history, interpass temperature | Emissivity uncertainty, lower rate, cannot resolve pool peak well |
| Photodiodes / spectrometers | Integrated emission, spectral lines, plasma | kHz to MHz | High bandwidth, composition-related cues | Indirect, needs correlation with defects |
| Laser line scanner / triangulation | Surface height profile | 100 Hz to several kHz profiles | Direct geometry, layer-height control | Needs line-of-sight, reflective surfaces and heat haze degrade it |
| Optical coherence tomography (OCT) | Surface or keyhole depth | kHz to hundreds of kHz | High-resolution depth | Expensive, integration complexity |
| Acoustic emission (airborne/structure-borne) | Pops, cracks, porosity events | Up to hundreds of kHz | Event-sensitive | Noisy shop environment, hard to localize [Inference on defect specificity] |
| Powder flow sensors | Mass flow, stream stability | Hz to tens of Hz | Direct feed diagnostics | Measures feeder or hose, not catchment |
| Arc electrical signals (WAAM) | Voltage, current, droplet transfer | kHz to tens of kHz | Cheap, directly tied to process | Needs interpretation per transfer mode |
| Chamber O2/H2O sensors | Atmosphere quality | ~Hz | Oxidation risk gating | Slow, bulk measurement |
| Thermocouples, strain gauges, DIC | Part and substrate temperature, distortion | Hz to tens of Hz | Ground truth for calibration | Contact or setup effort, limited spatial coverage |

#### Pyrometry Equations

Spectral radiance of a surface with emissivity $\epsilon$ follows Planck's law:

$$L_\lambda(T)=\epsilon\,\frac{C_1}{\lambda^{5}}\,\frac{1}{\exp\!\left(\frac{C_2}{\lambda T}\right)-1}, \qquad C_2 = 1.4388\times10^{-2}\ \text{m·K}$$

When $\exp(C_2/\lambda T)\gg 1$, the Wien approximation applies. Using two wavelengths $\lambda_1,\lambda_2$, the signal ratio is:

$$\frac{I_1}{I_2}=\frac{\epsilon_1}{\epsilon_2}\left(\frac{\lambda_2}{\lambda_1}\right)^{5}\exp\!\left[\frac{C_2}{T}\left(\frac{1}{\lambda_2}-\frac{1}{\lambda_1}\right)\right]$$

Solving for temperature under the grey-body assumption $\epsilon_1=\epsilon_2$:

$$T=\frac{C_2\left(\frac{1}{\lambda_2}-\frac{1}{\lambda_1}\right)}{\ln\!\left[\frac{I_1}{I_2}\left(\frac{\lambda_1}{\lambda_2}\right)^{5}\right]}$$

Practical consequences:

- Emissivity changes between solid, liquid, oxidized, and rough surfaces. Two-color methods reduce but do not remove this error.
- Calibrate against a blackbody furnace or a known melting-point plateau (for example, the liquidus arrest on a thermal cycle), and recheck after optics changes.
- Window and lens contamination attenuates both bands similarly, which the ratio partly cancels. Wavelength-dependent plume absorption does not cancel.

#### Wire Arc Specifics

- Voltage and current are sampled at high rates (kHz or above) to classify transfer mode (short-circuit, globular, spray) and arc stability.
- Interpass temperature is measured by contact thermocouple or pyrometer to gate the start of the next layer.
- Bead geometry is measured by laser line scanners or passive vision with narrow-band filters that suppress arc light.

#### Electron Beam Specifics

- Beam current, accelerating voltage, focus current, and deflection are logged directly from the machine.
- IR or visible imaging through shielded viewports tracks the deposit and pool, with allowance for vacuum chamber constraints.

### Sensor Integration and Calibration

#### Coaxial vs. Off-Axis

| Aspect | Coaxial | Off-axis |
| --- | --- | --- |
| View relative to the pool | Fixed, direction-independent | Rotates relative to the scan direction |
| Optics | Shares the beam path, needs notch/band filters against the laser line | Independent optics, easier to protect |
| Occlusion | Powder stream and plume still interfere | Nozzle, wire, and part geometry can block the view |
| Calibration | Fixed geometry, simple pixel scale | Needs perspective correction per pose |

#### Calibration Checklist

1. **Spatial:** image a grid target at the working distance to get the pixel size (µm/pixel) and distortion.
2. **Radiometric/thermal:** blackbody or reference-source calibration to map gray level or signal to temperature, and record the exposure and gain used.
3. **Temporal:** hardware trigger or shared clock so each frame or sample maps to a toolpath position and machine state.
4. **Coordinate registration:** transform sensor data into part coordinates using the toolpath, tool offsets, and any torch or nozzle rotation.
5. **Verification:** compare pool size or temperature against known single-track experiments and ground-truth cross-sections.

#### Sampling Requirement

To resolve features of size $\Delta x$ along the path at speed $v$, the sampling rate must satisfy:

$$f_s \ge \frac{v}{\Delta x}$$

For $v=20$ mm/s and $\Delta x=0.05$ mm, $f_s \ge 400$ Hz. Real systems should add margin for filtering and event detection.

#### Latency Budget

$$\tau_{total}=\tau_{sensor}+\tau_{proc}+\tau_{comm}+\tau_{act}+\tau_{process}$$

where $\tau_{process}$ includes physical delays such as powder transport through the hose and the thermal response of the pool. Powder transport lag is often on the order of a second or more depending on hose length and gas flow, which makes powder feed unsuitable as a fast loop actuator.

### Signal Processing and Feature Extraction

#### Typical Pipeline

1. Pre-filter: dark-frame subtraction, hot-pixel masking, ND or HDR handling, median or Gaussian smoothing.
2. Segmentation: threshold at a calibrated isotherm (preferred) or a fraction of peak intensity (fallback), then extract the largest connected contour.
3. Features: area, width perpendicular to travel, length along travel, centroid, peak intensity or temperature, ellipse axes, gradient magnitude at the edge.
4. Temporal features: moving average or EWMA of features, derivatives, cooling rate between two thresholds along the track.
5. State estimation: Kalman filter or observer to merge a noisy measurement with a model prediction.
6. Quality flags: saturation, spatter detection, frame dropout, out-of-range values.

#### Code Example: Melt Pool Feature Extraction

```python
import cv2
import numpy as np

def melt_pool_features(frame, px_um, travel_dir_deg, abs_threshold=None, rel_threshold=0.5):
    """Extract melt pool features from one coaxial frame (2D array).

    abs_threshold : gray level matching a calibrated isotherm (preferred).
    rel_threshold : fallback fraction of the frame peak if no calibration exists.
    travel_dir_deg: scan direction in image coordinates (x right, y down).
    """
    img = cv2.GaussianBlur(frame.astype(np.float32), (5, 5), 0)
    thr = abs_threshold if abs_threshold is not None else rel_threshold * img.max()
    mask = (img >= thr).astype(np.uint8)

    contours, _ = cv2.findContours(mask, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_NONE)
    if not contours:
        return None
    c = max(contours, key=cv2.contourArea)
    area_px = cv2.contourArea(c)
    if len(c) < 5 or area_px < 5:
        return None

    pts = c.reshape(-1, 2).astype(np.float64)
    theta = np.deg2rad(travel_dir_deg)
    along = np.array([np.cos(theta), np.sin(theta)])
    across = np.array([-np.sin(theta), np.cos(theta)])

    mm_per_px = px_um / 1000.0
    length = np.ptp(pts @ along) * mm_per_px
    width = np.ptp(pts @ across) * mm_per_px
    area = area_px * mm_per_px ** 2

    m = cv2.moments(c)
    cx, cy = m["m10"] / m["m00"], m["m01"] / m["m00"]
    peak = float(img[mask.astype(bool)].max())

    return {
        "area_mm2": area,
        "width_mm": width,
        "length_mm": length,
        "centroid_px": (cx, cy),
        "peak_gray": peak,
        "saturated": bool(frame.max() >= np.iinfo(frame.dtype).max) if np.issubdtype(frame.dtype, np.integer) else False,
    }
```

**Notes:** the width and length are defined relative to the travel direction because a coaxial image does not rotate with the toolpath. Threshold choice changes absolute values, so use the same calibrated isotherm for the reference and for the feedback signal.

### Data Fusion, Anomaly Detection, and Machine Learning

#### Statistical Process Control

For a monitored feature $x_k$ with in-control mean $\mu_0$ and standard deviation $\sigma$:

$$z_k=\lambda x_k+(1-\lambda)z_{k-1}, \qquad \text{limits: } \mu_0 \pm L\sigma\sqrt{\frac{\lambda}{2-\lambda}}$$

This is an EWMA chart. It detects small persistent shifts (slow heat accumulation) better than Shewhart charts. CUSUM serves similarly for detecting mean shifts. Baselines should be built per geometry class (thin wall, solid block, corner), since the in-control distribution depends on local thermal conditions.

#### Machine Learning Approaches

- **Supervised classification:** CNNs or gradient boosting on pool images and signals, labeled by CT, metallography, or surface inspection. Labeling is the main bottleneck.
- **Unsupervised / one-class detection:** autoencoders or isolation forests trained only on nominal builds, flagging deviations.
- **Regression:** predicting local temperature, cooling rate, or hardness proxies from signals.
- **Physics-informed hybrids:** a reduced-order thermal model supplies features or residuals, and a data-driven model corrects what the model misses.
- **Data fusion:** combining pool imaging, pyrometry, and acoustic channels, with timestamps aligned to toolpath coordinates.

Typical pitfalls:

- Class imbalance (defects are rare) and label-location mismatch between sensor and CT.
- Distribution shift across machines, materials, or optics changes. Generalization of a trained model across machines is unverified without retraining [Inference].
- Models trained on one geometry may misfire on another because the thermal baseline differs.

### Closed-Loop Control Fundamentals

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 310" width="900" height="310" font-family="sans-serif" font-size="13">
<rect width="900" height="310" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Closed-Loop DED Control Architecture (svg_diagram)</text>
<text x="20" y="139" fill="#222">r(t)</text>
<line x1="55" y1="135" x2="174" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="190" cy="135" r="14" fill="#fff" stroke="#333" stroke-width="2" />
<text x="190" y="140" text-anchor="middle" fill="#222">Σ</text>
<text x="160" y="126" fill="#222">+</text>
<text x="198" y="170" fill="#222">−</text>
<line x1="204" y1="135" x2="238" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="212" y="126" fill="#222">e</text>
<rect x="240" y="105" width="130" height="60" rx="6" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="305" y="131" text-anchor="middle" fill="#111" font-weight="bold">Controller</text>
<text x="305" y="150" text-anchor="middle" fill="#111">PID / ILC / MPC</text>
<line x1="370" y1="135" x2="408" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="382" y="126" fill="#222">u</text>
<rect x="410" y="105" width="130" height="60" rx="6" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="475" y="131" text-anchor="middle" fill="#111" font-weight="bold">Actuators</text>
<text x="475" y="150" text-anchor="middle" fill="#111">P, v, feed, Z</text>
<line x1="540" y1="135" x2="578" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="580" y="105" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#333" stroke-width="2" />
<text x="650" y="131" text-anchor="middle" fill="#111" font-weight="bold">DED Process</text>
<text x="650" y="150" text-anchor="middle" fill="#111">melt pool + deposit</text>
<line x1="720" y1="135" x2="850" y2="135" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="790" y="126" fill="#222">y(t)</text>
<text x="856" y="139" fill="#222">Part</text>
<circle cx="760" cy="135" r="3" fill="#333" />
<polyline points="760,135 760,240 542,240" fill="none" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<rect x="410" y="210" width="130" height="60" rx="6" fill="#f5f5f5" stroke="#333" stroke-width="2" />
<text x="475" y="236" text-anchor="middle" fill="#111" font-weight="bold">Sensors</text>
<text x="475" y="255" text-anchor="middle" fill="#111">vision, pyrometer</text>
<polyline points="410,240 190,240 190,151" fill="none" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="300" y="232" fill="#222">y_m(t)</text>
<line x1="650" y1="70" x2="650" y2="103" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="650" y="42" text-anchor="middle" fill="#222">Disturbances d(t)</text>
<text x="650" y="58" text-anchor="middle" fill="#222" font-size="11">powder flow, heat buildup, standoff</text>
</svg>

#### Loop Elements

- **Reference $r$:** target melt pool area, peak temperature, cooling rate, or layer height.
- **Controller:** converts the error $e=r-y_m$ into actuator commands $u$.
- **Plant:** the DED process, whose dynamics combine fast optical and thermal response (pool, milliseconds to hundreds of ms), medium thermal accumulation (seconds to minutes), and slow material delivery lag.
- **Measurement $y_m$:** sensor output including noise and latency, which is not the same as the true $y$.

#### Plant Model for Tuning

A common identified model for pool size response to laser power is first order plus dead time (FOPDT):

$$G(s)=\frac{K\,e^{-\theta s}}{\tau s+1}$$

where $K$ is the process gain, $\tau$ the time constant, and $\theta$ the dead time. Identify these from a power step test, fitting the pool-size response.

#### Actuator Characteristics (Order of Magnitude, System Dependent)

| Actuator | Variables influenced | Typical response | Notes |
| --- | --- | --- | --- |
| Laser power (analog/fieldbus) | Heat input, pool size, temperature | Sub-ms to ms | Fastest and the primary thermal actuator |
| Travel speed (CNC/robot) | Heat per length, mass per length | Tens to hundreds of ms | Limited by axis acceleration and path blending |
| Wire feed speed | Mass deposition rate | Tens to hundreds of ms | Servo-controlled, good for geometry |
| Powder feed rate | Mass deposition, pool size | Seconds (transport lag) | Slow, suited to layer-level correction |
| Z increment / standoff | Layer height, catchment, spot size | Per layer (or per track) | Geometry correction between layers |
| Carrier/shield gas flow | Stream shape, shielding, cooling | Seconds | Used for atmosphere control |
| Dwell / interpass pause | Interpass temperature | Seconds to minutes | Major heat accumulation lever |
| Arc current/voltage (WAAM) | Heat input, bead shape | ms | Coupled to wire feed in synergic modes |
| Preheat / active cooling | Global thermal state | Minutes | Slow, supervisory use |

#### Choosing the Control Objective

- **Melt pool size (area or width):** robust, geometry-linked, and the most common intra-layer target.
- **Peak or mean pool temperature:** more directly tied to metallurgy but sensitive to calibration and emissivity.
- **Cooling rate:** the best microstructure proxy, but noisier and harder to measure.
- **Layer height / deposit profile:** geometric accuracy, controlled layer-to-layer or track-to-track.
- **Interpass temperature:** a supervisory target in WAAM and large-volume builds.

### Control Strategies

#### On-Off (Bang-Bang) Control

Switch power between two levels around the setpoint. It is simple but produces limit cycles and thermal cycling, and is rarely sufficient where microstructure matters.

#### PID Control

$$u(t)=K_p e(t)+K_i\int_0^{t}e(\tau)\,d\tau+K_d\frac{de(t)}{dt}$$

Discrete form with sample time $T_s$:

$$u_k=K_p e_k+K_i T_s\sum_{j\le k}e_j+K_d\frac{e_k-e_{k-1}}{T_s}$$

Implementation guidance:

- Use derivative on measurement with a low-pass filter, since pool signals are noisy.
- Add anti-windup, because laser power saturates at its limits.
- Pre-load the integrator with a feedforward (nominal) power so the loop starts near the operating point.
- For FOPDT plants, lambda (IMC) tuning for a PI controller gives:

$$K_c=\frac{\tau}{K(\lambda+\theta)}, \qquad T_i=\tau$$

where $\lambda$ is the desired closed-loop time constant, and $\lambda \ge \theta$ is a common robust choice. As a rule of thumb, PI(D) works well when $\theta/\tau$ is below about 1. When dead time dominates, use a Smith predictor or MPC.

#### Smith Predictor

For a controller $C_0(s)$ designed for the delay-free plant, with plant model $G_m(s)$ and delay estimate $\theta_m$:

$$C(s)=\frac{C_0(s)}{1+C_0(s)\,G_m(s)\left(1-e^{-\theta_m s}\right)}$$

It is useful for slow actuators such as powder feed, but it is sensitive to dead-time model error.

#### Feedforward and Gain Scheduling

- Feedforward uses known disturbances, for example scheduling power with local speed so corners and start/stop segments receive consistent energy, or using a thermal model's predicted heat buildup.
- Gain scheduling changes controller gains with the operating condition (build height, track type, material), since $K$ and $\tau$ vary across a build.
- Feedforward plus feedback is the standard combination: feedforward handles predictable effects and feedback handles the remainder.

#### Iterative Learning Control (ILC)

When the same toolpath repeats layer after layer, ILC uses the previous layer's error to correct the next:

$$u_{k+1}(s)=Q\big(u_k(s)+L\,e_k(s)\big)$$

where $k$ is the layer index and $s$ is the position along the path. With $Q=I$ and error $e_k=y_d-Gu_k$, the error evolves as:

$$e_{k+1}=(I-GL)\,e_k$$

which converges when $\|I-GL\|<1$. A $Q$ filter (below unity, low-pass) trades perfect convergence for robustness to noise and unmodeled dynamics. ILC is well suited to layer-height correction because disturbances (such as a corner overbuild) repeat spatially from layer to layer.

#### Model Predictive Control (MPC)

At each step, solve for a sequence of future inputs:

$$\min_{u}\ \sum_{i=1}^{N_p}\|y_{k+i}-r_{k+i}\|_Q^{2}+\sum_{i=0}^{N_c-1}\|\Delta u_{k+i}\|_R^{2}$$

subject to the model dynamics and constraints such as $P_{min}\le P\le P_{max}$ and $|\Delta v|\le a_{max}$. MPC handles actuator limits, delays, and multi-variable coupling (power, speed, and feed acting on width and height together). Its cost is the computation and the dependence on model quality, which for DED is typically a reduced-order thermal model [Inference on real-time suitability, which varies by model and hardware].

#### Adaptive Control and Online Identification

When $K$ and $\tau$ drift during the build, recursive least squares (RLS) can track the model parameters:

$$\hat\theta_k=\hat\theta_{k-1}+K_k\big(y_k-\phi_k^{T}\hat\theta_{k-1}\big)$$



$$K_k=\frac{P_{k-1}\phi_k}{\lambda_f+\phi_k^{T}P_{k-1}\phi_k}, \qquad P_k=\frac{1}{\lambda_f}\big(P_{k-1}-K_k\phi_k^{T}P_{k-1}\big)$$

where $\lambda_f$ is a forgetting factor. The identified parameters feed a self-tuning PI or MPC. Persistent excitation is required, and a bad estimate during a quiet period can destabilize the loop, so bound the parameter range.

#### Fuzzy, Neural, and Reinforcement Learning Control

- **Fuzzy logic:** encodes operator rules ("if the pool is large and rising, reduce power moderately") without a plant model.
- **Neural network controllers / inverse models:** learned maps from desired geometry to parameters.
- **Reinforcement learning:** learns policies through simulation or experiment, but safety, sample efficiency, and qualification are open issues for production [Inference].

#### Hierarchical (Multi-Rate) Control

Practical systems combine loops at different rates: fast intra-layer thermal control, layer-to-layer geometry correction, and supervisory logic that pauses or alarms.

```mermaid
flowchart TD
    subgraph SENSE["Sensing Layer"]
        S1["Coaxial camera and pyrometer"]
        S2["Laser line scanner or OCT"]
        S3["Photodiode and acoustic"]
        S4["Machine signals: P, v, feed, arc V and I"]
    end
    subgraph PROC["Processing Layer"]
        P1["Calibration and time sync"]
        P2["Feature extraction"]
        P3["State estimation and filtering"]
        P4["Anomaly detection"]
    end
    subgraph CTRL["Control Layer"]
        C1["Intra-layer controller: PID or MPC"]
        C2["Layer-to-layer controller: ILC and height correction"]
        C3["Supervisor: alarms, pause, quarantine flag"]
    end
    subgraph ACT["Actuation Layer"]
        A1["Laser or arc power"]
        A2["Speed and feed overrides"]
        A3["Z increment and replanned toolpath"]
        A4["Dwell and cooling"]
    end
    PLANT["DED process and part"]
    S1 --> P1
    S2 --> P1
    S3 --> P1
    S4 --> P1
    P1 --> P2 --> P3 --> P4
    P3 --> C1
    P3 --> C2
    P4 --> C3
    C1 --> A1
    C1 --> A2
    C2 --> A3
    C3 --> A4
    A1 --> PLANT
    A2 --> PLANT
    A3 --> PLANT
    A4 --> PLANT
    PLANT --> S1
    PLANT --> S2
    PLANT --> S3
```

### Control by Process Type

| Process | Common monitored signals | Common control levers | Notes |
| --- | --- | --- | --- |
| LP-DED | Coaxial pool imaging, pyrometer, line scanner, powder flow | Laser power, speed, powder feed, Z increment | Powder transport lag limits feed as a fast actuator |
| Laser wire DED | Pool imaging, wire position, line scanner | Power, wire feed, speed | Wire-to-pool alignment must be monitored |
| WAAM | Arc voltage/current, pyrometer or thermocouple (interpass), bead scanner | Current/voltage, wire feed, speed, interpass wait, torch height | Interpass temperature gating is a major lever |
| EBAM | Beam signals, IR imaging, wire/deposit imaging | Beam power or current, focus, deflection, wire feed, speed | Commercial implementations use imaging feedback on beam power (version and vendor dependent) |

Research and commercial lines of work (verify citation details before reuse):

- Melt pool optical monitoring and feedback on laser power in laser deposition (for example work at Sandia and at the University of Michigan on closed-loop direct metal deposition).
- Mechatronic and fuzzy/PID approaches to laser powder deposition (University of Waterloo).
- Thermal-model-based layer-to-layer control (Missouri S&T).
- ILC-based height control for laser metal-wire deposition with 3D scanning (Chalmers).
- Fraunhofer ILT work on coaxial sensors in cladding heads.
- Commercial closed-loop packages on DED systems and electron beam systems (for example melt pool monitors and image-based beam power control), whose features vary by vendor and version.

### Implementation Architecture

#### Hardware and Software Considerations

- **Real-time layer:** keep fast loops on a deterministic platform (PLC, EtherCAT-based motion controller, FPGA, or real-time Linux) rather than a general-purpose OS.
- **Interface to the machine:** laser power through an analog or fieldbus setpoint, and speed or feed through CNC override channels or robot controller interfaces. Check how the control system treats overrides during blended path segments.
- **Data pipeline:** timestamped streams logged with toolpath coordinates, layer index, and machine state, then stored in a structured format (for example HDF5 or time-series databases) for traceability.
- **Communication:** OPC UA or a fieldbus for machine data, with image data handled locally to avoid bandwidth and latency problems.
- **Safety:** hard interlocks and power limits independent of the controller, watchdogs for sensor dropout, and a safe fallback action (hold last good value or revert to the nominal recipe).

#### Layer-to-Layer Replanning

For geometry control, a scanner measures the deposited layer, the residual against the nominal surface is computed, and the next layer's Z, speed, feed, or toolpath is adjusted (adaptive slicing). Hybrid machines can additionally machine back to a datum between layers.

### Worked Example: Layer-Height Drift

**Example**

Given: powder feed $\dot m=12$ g/min, catchment $\eta_c=0.6$, density $\rho=7.9$ g/cm³ (7.9×10⁻³ g/mm³), speed $v=10$ mm/s, track width $w=2.0$ mm.

1. Feed in g/s: $\dot m=12/60=0.2$ g/s, so the caught mass flow is $0.6\times0.2=0.12$ g/s.
2. Cross-section: $A=\dfrac{0.12}{7.9\times10^{-3}\times10}=1.52$ mm².
3. Effective layer height: $h\approx A/w=1.52/2.0=0.76$ mm.

If catchment is actually 10% higher than assumed, each layer grows 0.076 mm more than the programmed Z increment of 0.76 mm. After 20 layers the standoff has drifted by about 1.5 mm, which can move the deposit outside the nozzle's working window and further change catchment and spot size, so the drift can accelerate. Measuring layer height with a line scanner and correcting the Z increment (or speed/feed) after each layer removes the accumulation.

### Code Example: PID Control of Melt Pool Area

The simulation uses a first-order plant with dead time, a +20% gain disturbance at 3 s (heat accumulation), sensor noise, and a PI controller tuned by lambda tuning.

```python
import numpy as np
from collections import deque

class PID:
    def __init__(self, kp, ki, kd, u_min, u_max, dt, bias=0.0, tf=0.02):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.u_min, self.u_max, self.dt = u_min, u_max, dt
        self.integral = bias            # pre-loaded with nominal (feedforward) value
        self.alpha = dt / (tf + dt)     # derivative low-pass coefficient
        self.d_state = 0.0
        self.prev_meas = None

    def step(self, setpoint, measurement):
        e = setpoint - measurement
        if self.prev_meas is None:
            self.prev_meas = measurement
        d_raw = -(measurement - self.prev_meas) / self.dt   # derivative on measurement
        self.d_state += self.alpha * (d_raw - self.d_state)
        self.prev_meas = measurement

        u_raw = self.kp * e + self.integral + self.kd * self.d_state
        u = min(max(u_raw, self.u_min), self.u_max)
        # Conditional integration: skip when saturated and error pushes further into saturation
        if u == u_raw or e * (u_raw - u) < 0:
            self.integral += self.ki * e * self.dt
        return u

# Plant: melt pool area [mm^2] responds to laser power [W]
dt, t_end = 0.01, 8.0
tau, theta, K0 = 0.15, 0.05, 0.0025       # s, s, mm^2/W
P_NOM, area_sp = 800.0, 2.0
n_delay = int(round(theta / dt))

lam = 0.10                                  # desired closed-loop time constant [s]
kc = tau / (K0 * (lam + theta))             # lambda-tuned PI gain  [W/mm^2]
ki = kc / tau                               # integral gain [W/(mm^2 s)]

pid = PID(kc, ki, 0.0, u_min=300.0, u_max=1200.0, dt=dt, bias=P_NOM)
rng = np.random.default_rng(0)

area = K0 * P_NOM                           # start at the setpoint
buf = deque([P_NOM] * n_delay)              # transport delay buffer
area_log, p_log = [], []

for k in range(int(t_end / dt)):
    t = k * dt
    K = K0 * (1.2 if t >= 3.0 else 1.0)     # heat accumulation raises process gain
    meas = area + rng.normal(0.0, 0.02)     # noisy sensor
    p_cmd = pid.step(area_sp, meas)
    p_applied = buf.popleft()
    buf.append(p_cmd)
    area += dt / tau * (K * p_applied - area)
    area_log.append(area)
    p_log.append(p_cmd)

area_log, p_log = np.array(area_log), np.array(p_log)
tail = slice(-100, None)                    # last 1 s
print(f"closed-loop: area = {area_log[tail].mean():.3f} mm^2, power = {p_log[tail].mean():.1f} W")
print(f"open-loop  : area = {K0 * 1.2 * P_NOM:.3f} mm^2 at fixed {P_NOM:.0f} W")
print(f"peak area after disturbance = {area_log[300:].max():.3f} mm^2")
```

**Output**

Expected behavior (steady-state values follow from the plant gain; transient values depend on tuning and noise realization):



```
closed-loop: area = 2.00 mm^2, power = 667 W   (approximately, noise dependent)
open-loop  : area = 2.400 mm^2 at fixed 800 W
peak area after disturbance = well below the 2.4 mm^2 open-loop excursion
```

The controller compensates the 20% gain increase by lowering power to about $2.0/(0.0025\times1.2)\approx 667$ W.

### Code Example: Layer-to-Layer ILC on Speed

Because $h\propto 1/v$, linearizing gives $\Delta h=-(h/v)\,\Delta v$. To cancel a height error $h-h_{ref}$ with learning gain $\gamma$, the speed update is:

$$v_{k+1}(s)=v_k(s)\left[1+\gamma\,\frac{h_k(s)-h_{ref}}{h_{ref}}\right]$$

```python
gamma = 0.5
d = 1.2          # multiplicative disturbance: deposition 20 % higher than planned at this location
u = 1.0          # normalized speed multiplier v / v0

for layer in range(1, 7):
    r = d / u                       # h / h_ref (height scales as 1/v)
    err = (r - 1.0) * 100.0
    print(f"layer {layer}: speed x{u:.5f}  height error {err:+.2f} %")
    u = u * (1.0 + gamma * (r - 1.0))
```

**Output**



```
layer 1: speed x1.00000  height error +20.00 %
layer 2: speed x1.10000  height error +9.09 %
layer 3: speed x1.15000  height error +4.35 %
layer 4: speed x1.17500  height error +2.13 %
layer 5: speed x1.18750  height error +1.05 %
layer 6: speed x1.19375  height error +0.52 %
```

In this toy model the speed multiplier error shrinks by a factor $(1-\gamma)$ per layer, so the height error roughly halves each layer for $\gamma=0.5$. In practice, noise, speed limits, and the effect of speed on width and thermal state require filtering ($Q<1$), bounds on $v$, and limits on layer-to-layer change.

### Performance Metrics and Validation

| Metric | Definition | Use |
| --- | --- | --- |
| Integral absolute error (IAE) | $\int \lvert e(t)\rvert\,dt$ | Overall tracking quality |
| RMSE of the controlled variable | $\sqrt{\tfrac{1}{N}\sum e_k^{2}}$ | Variation around the reference |
| Overshoot, settling time | Step-response shape | Transient behavior after disturbances |
| Actuator effort / saturation time | Fraction of time at limits | Control authority adequacy |
| Process capability of geometry | Cp/Cpk of layer height or width | Production readiness |
| Detection performance | True/false positive rates against NDT | Monitoring reliability |

Validation practices:

- Compare closed-loop against open-loop builds on the same geometry, including deliberately seeded disturbances (power drops, powder interruption, geometry changes).
- Correlate in-situ signals with CT, metallography, hardness maps, and dimensional scans, with spatial registration to part coordinates.
- Repeat across machine states and powder lots to check robustness.

### Failure Modes and Best Practices

- **Sensor blindness:** saturated pixels, plume or spatter occlusion, contaminated windows, so include quality flags and fallback logic.
- **Emissivity and calibration drift:** recalibrate on a schedule and after optics service.
- **Delay-induced oscillation:** high gain with unmodeled dead time causes oscillation, so measure total loop latency and retune.
- **Actuator saturation and windup:** use anti-windup and check that the reference is reachable.
- **Loop interaction:** power, speed, and feed all affect both width and height, so decouple or use MIMO methods.
- **Control fighting physics:** over-aggressive power reduction can cause lack of fusion even while the pool size metric is on target, so enforce bounds based on process windows.
- **Over-fitting thresholds:** choose isotherm thresholds on physical grounds (calibrated temperatures) rather than tuning to one build.
- **Traceability:** log every controller action with position and time, since a controlled part's parameters differ from the recipe.

Best practices:

1. Characterize the plant (step tests) before designing a controller.
2. Combine feedforward with feedback and keep the loops at appropriate rates.
3. Keep a supervisory layer that can pause, alarm, or flag regions for inspection.
4. Treat monitored data as evidence for qualification, with documented sensor calibration and uncertainty.

### Standards and Qualification Context

- ISO/ASTM 52900 defines AM terminology, including DED.
- ASTM F3187 is the guide for directed energy deposition of metals and covers process control and monitoring considerations (confirm the current revision).
- NASA-STD-6030 addresses additive manufacturing requirements for spaceflight hardware, including process control and in-process monitoring expectations (confirm the current revision).
- Customer or regulator qualification typically requires a documented monitoring plan, calibration records, and defined acceptance limits for monitored signals.

**Conclusion**

Process monitoring in DED turns thermal, geometric, and material-delivery behavior into measurable signatures, and closed-loop control uses them to hold melt pool state and geometry within a window despite heat accumulation and feed disturbances. Effective systems pair fast thermal loops (laser power, speed) with slower geometric loops (Z, feed, ILC), account for sensor latency and calibration limits, and validate against destructive and NDT evidence.

**Related Topics**

- Melt pool thermal modeling and reduced-order models for feedforward control
- Adaptive slicing and toolpath replanning from measured geometry
- Digital twins for DED process planning and monitoring
- Machine learning for defect prediction and anomaly detection in DED
- Interpass temperature management in WAAM
- Powder delivery systems, nozzle design, and catchment efficiency
- Residual stress and distortion monitoring (DIC, thermocouples, strain gauges)
- Hybrid additive-subtractive manufacturing with in-process probing
- Qualification and certification of DED parts (ASTM F3187, NASA-STD-6030)
- Model predictive control and iterative learning control in additive manufacturing