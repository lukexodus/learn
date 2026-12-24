## Off-Road and Agricultural Robot Simulation


### Overview

**Off-road and agricultural robot simulation** models autonomous or semi-autonomous machines operating on deformable, uneven, and vegetated terrain: tractors, harvesters, sprayers, weeding robots, orchard and vineyard platforms, legged and tracked platforms, and mining, forestry, and construction vehicles. Unlike structured road or warehouse settings, the environment itself is a dominant source of dynamics and uncertainty: soil deformation, slip, slope, mud, crops, canopy occlusion, dust, and weather.

A **simulation** is a numerical model of vehicle, environment, and task executed over time. A **digital twin** couples such a model to field telemetry (GNSS, implement sensors, soil and yield maps) so that predictions track a real machine or farm. Three layers are typically simulated together:

1. **Terrain and vehicle physics** (terramechanics, suspension, tracks and wheels, implements)
2. **Perception and autonomy** (localization, crop-row and obstacle detection, planning, control)
3. **Agronomic and operational systems** (coverage planning, crop growth, task scheduling, fleet logistics)

**Key Points**

- **Terramechanics** (tire/track-soil interaction) is the defining physics gap versus on-road simulation: rigid-ground assumptions produce large errors in traction, slip, sinkage, and energy prediction.
- Perception in fields faces **repetitive textures, vegetation variability, lighting extremes, occlusion by canopy, and dust**, making photorealistic and synthetic-data-driven simulation important.
- Agricultural tasks are dominated by **coverage and row-following**, not point-to-point navigation, so path planning and control have a distinct structure (headland turns, implement geometry, overlap).
- Fidelity should match the question: coverage and logistics studies can use kinematic models, traction and energy studies require terramechanics, and perception studies require sensor-realistic rendering.

### Application Domains

| Domain | Typical Platforms | Simulation Focus |
| --- | --- | --- |
| Row-crop agriculture | Autonomous tractors, sprayers, planters, harvesters | Row following, implement control, coverage planning, soil compaction |
| Specialty crops (orchards, vineyards, greenhouses) | Narrow tracked and wheeled platforms, robotic pickers | Canopy perception, tight-row navigation, manipulation |
| Precision weeding and spraying | Small field robots, vision-guided sprayers | Plant detection, actuation timing, dose control |
| Livestock | Feed-pushing, barn-cleaning robots | Structured-but-organic indoor navigation |
| Forestry | Forwarders, harvesters, cable and legged platforms | Slope, log handling, obstacles, GNSS-denied canopy |
| Mining, quarry, construction | Haul trucks, excavators, dozers | Loose-material dynamics, load cycles, site logistics |
| Planetary and disaster-response rovers | Wheeled, tracked, legged | Soft-soil traversability, energy, hazard detection |

### Layered Architecture

```mermaid
flowchart TD
    subgraph L4["Layer 4: Agronomic & Operational"]
        CROP[Crop growth & field state]
        MISSION[Mission / coverage planner]
        FLEET[Fleet & logistics: fuel, seed, harvest carts]
        WX[Weather & soil moisture]
    end
    subgraph L3["Layer 3: Autonomy"]
        LOC[Localization: GNSS-RTK + IMU + visual/lidar]
        PER[Perception: rows, plants, obstacles, traversability]
        PLN[Planning: coverage, headland turns, local avoidance]
        CTL[Control: path tracking, implement, hitch]
    end
    subgraph L2["Layer 2: Vehicle & Implement Physics"]
        VD[Vehicle dynamics: wheeled, tracked, articulated, legged]
        TM[Terramechanics: soil-tire/track interaction]
        IMP[Implement & hitch dynamics]
        PWR[Powertrain, hydraulics, energy]
    end
    subgraph L1["Layer 1: Environment"]
        TER[Terrain: heightmap, soil type, slope, roughness]
        VEG[Vegetation & crops: rows, canopy, obstacles]
        SNS[Sensor models: RGB, multispectral, lidar, radar, GNSS, IMU]
    end
    CROP --> MISSION --> PLN
    WX --> TER
    FLEET --> MISSION
    LOC --> PLN
    PER --> PLN
    PLN --> CTL --> VD
    VD --> TM --> TER
    IMP --> VD
    PWR --> VD
    TER --> SNS
    VEG --> SNS
    SNS --> LOC
    SNS --> PER
    VD --> SNS
```

### Vehicle Kinematics and Dynamics

#### Kinematic Models

**Skid-steer / differential drive** (tracked and small wheeled robots) with left and right track speeds $v_L, v_R$ and effective track width $b$:

$$v = \frac{v_R + v_L}{2}, \qquad \omega = \frac{v_R - v_L}{b}$$

On soft soil, skid-steer motion involves significant lateral slip, so an **instantaneous center of rotation (ICR)** model with a calibrated offset is preferred over ideal kinematics:

$$\dot{x} = v_x\cos\theta - v_y\sin\theta, \qquad \dot{y} = v_x\sin\theta + v_y\cos\theta, \qquad \dot{\theta} = \omega$$

with $v_y \neq 0$ from lateral slip.

**Ackermann / bicycle model** (tractors, larger wheeled vehicles) with wheelbase $L$ and steering angle $\delta$:

$$\dot{\theta} = \frac{v}{L}\tan\delta$$

**Articulated steering** (loaders, forestry machines, some tractors) with articulation angle $\gamma$, front and rear body lengths $L_f, L_r$:

$$\dot{\theta}_f = \frac{v\sin\gamma + L_r\dot{\gamma}}{L_f\cos\gamma + L_r}$$

The exact form depends on the joint geometry and reference point [Inference: confirm against the specific machine's kinematic derivation before use].

#### Slip and Traction

Longitudinal slip ratio for a driven wheel with angular speed $\omega_w$, radius $r$, and forward speed $v$:

$$i = \frac{r\omega_w - v}{r\omega_w} \quad (\text{driving}), \qquad i = \frac{r\omega_w - v}{v} \quad (\text{braking})$$

Sideslip angle at a wheel or track: $\beta = \arctan(v_y / v_x)$. Slip reduces effective speed, wastes energy, and causes odometry drift that dominates localization error in the field.

#### Rigid-Body Dynamics on Uneven Terrain

The vehicle is a multibody system with mass $m$, inertia tensor $J$, and suspension. In the inertial frame:

$$m\,\dot{\mathbf{v}} = m\mathbf{g} + \sum_i \mathbf{F}_{contact,i} + \mathbf{F}_{implement} + \mathbf{F}_{drag}$$



$$J\,\dot{\omega} = \sum_i \mathbf{r}_i \times \mathbf{F}_{contact,i} + \boldsymbol{\tau}_{implement} - \omega \times (J\omega)$$

Rollover risk on slopes is assessed with the **static stability factor** and, dynamically, with the lateral load-transfer ratio:

$$LTR = \frac{F_{z,R} - F_{z,L}}{F_{z,R} + F_{z,L}}, \qquad |LTR| \to 1 \Rightarrow \text{wheel lift-off}$$

A static tip-over lateral slope angle satisfies $\tan\phi_{tip} = t / (2h_{cg})$, where $t$ is track width and $h_{cg}$ center-of-gravity height.

### Terramechanics

#### Concept

**Terramechanics** studies the interaction between a vehicle's running gear and deformable terrain (soil, sand, snow, mud). Key phenomena: **sinkage** (vertical penetration), **compaction resistance**, **shear failure** (limiting traction), **bulldozing resistance**, and **slip-sinkage** (sinkage increasing with slip).

#### Bekker Pressure-Sinkage Model

Pressure $p$ under a plate of width $b$ at sinkage $z$:

$$p = \left(\frac{k_c}{b} + k_\phi\right) z^{n}$$

where $k_c$ (cohesive modulus), $k_\phi$ (frictional modulus), and $n$ (sinkage exponent) are soil parameters identified with a bevameter test.

#### Mohr-Coulomb Shear Strength and Janosi-Hanamoto Shear Stress

Maximum shear strength:

$$\tau_{max} = c + \sigma\tan\phi$$

with cohesion $c$, normal stress $\sigma$, and internal friction angle $\phi$. Shear stress as a function of shear displacement $j$ (Janosi-Hanamoto):

$$\tau(j) = \tau_{max}\left(1 - e^{-j/K}\right)$$

where $K$ is the shear deformation modulus. Integrating shear stress over the contact patch yields **drawbar pull**:

$$DP = F_{thrust} - R_{compaction} - R_{bulldozing}$$

and drawbar-pull-versus-slip curves determine achievable traction and efficiency:

$$\eta_{tract} = \frac{DP \cdot v}{T\,\omega_w} = \frac{DP}{F_{thrust}}(1 - i)$$

#### Wong-Reece Wheel-Soil Model

For a rigid wheel of radius $r$, entry angle $\theta_1$, and exit angle $\theta_2$, normal and shear stress distributions along the contact arc are integrated to give vertical load $W$, drawbar pull $DP$, and torque $T$:

$$W = r b\int_{\theta_2}^{\theta_1}\left(\sigma(\theta)\cos\theta + \tau(\theta)\sin\theta\right)d\theta$$



$$DP = r b\int_{\theta_2}^{\theta_1}\left(\tau(\theta)\cos\theta - \sigma(\theta)\sin\theta\right)d\theta$$

Tracks are modeled as segmented or continuous contact patches; tire flexibility for pneumatic tires adds a further stiffness and contact-shape model.

#### Fidelity Tiers for Soil Interaction

| Tier | Method | Fidelity | Cost |
| --- | --- | --- | --- |
| Rigid ground + friction | Coulomb friction on a heightmap | Low; no sinkage or realistic slip | Very low |
| Empirical terramechanics | Bekker/Wong-Reece analytical wheel or track models | Medium; good for traction and energy | Low to medium |
| Terramechanics + terrain deformation | Analytical model + dynamic heightmap update (ruts, compaction) | Medium to high | Medium |
| Discrete Element Method (DEM) | Particle-level soil simulation | High; captures flow, clumping, digging | Very high |
| Continuum / MPM / FEM | Material Point Method, Finite Elements | High; captures large deformation | High |
| Data-driven / learned | Neural surrogates trained on DEM/field data | Variable | Low at inference, high to train |

[Inference: real-time simulation of full-vehicle DEM is generally impractical; hybrid approaches use DEM offline to calibrate faster analytical models.]

**Soil parameter calibration** is a core task: identify $(k_c, k_\phi, n, c, \phi, K)$ from bevameter or cone-penetrometer data, or fit them to measured drawbar-pull and sinkage from field runs using least-squares or Bayesian methods. Soil properties vary with moisture, compaction history, and season, so simulation should treat them as distributions.

### Terrain and Environment Modeling

#### Terrain Representation

| Representation | Description | Notes |
| --- | --- | --- |
| Heightmap (DEM raster) | 2.5D elevation grid | Fast; cannot represent overhangs or caves |
| Triangle mesh / point cloud | Full 3D geometry | Rocks, banks, tree trunks |
| Layered terrain | Height + soil type + moisture + roughness layers | Enables spatially varying terramechanics |
| Procedural generation | Noise-based (Perlin/fractal) or rule-based terrain | Scalable randomized test worlds |
| Photogrammetric / survey-derived | Built from drone or LiDAR scans of a real field | Digital-twin fidelity |

Surface roughness is often characterized by a power spectral density of elevation, with the ISO 8608 road-roughness classification adapted to off-road:

$$G_d(n) = G_d(n_0)\left(\frac{n}{n_0}\right)^{-w}$$

where $n$ is spatial frequency (cycles/m), $n_0$ a reference frequency, and $w$ a waviness exponent (commonly about 2) [Unverified: off-road exponents vary substantially by terrain type].

#### Vegetation and Crop Modeling

- **Procedural crop rows**: parameterized by row spacing, plant spacing, height, and growth stage.
- **Plant models**: L-systems, parametric 3D meshes, or scanned assets; randomized to avoid overfitting perception to identical plants.
- **Growth stage variation**: emergence, vegetative, flowering, and maturity produce very different appearance, and a perception system must handle all stages.
- **Weeds and clutter**: randomized weed density and species mixtures for weeding-robot training and evaluation.
- **Deformable vegetation**: crops bending under the vehicle or robot, with simple spring-damper or physics-based stalk models.

#### Weather, Lighting, and Atmospheric Effects

Sun angle and time of day, cloud cover, low sun glare, rain, fog, dust plumes from the vehicle, and mud splatter on sensors. Sensor attenuation in fog or rain can be modeled with a Beer-Lambert form for lidar:

$$P(r) = P_0\,\frac{\rho}{r^2}\,e^{-2\alpha r}$$

with extinction coefficient $\alpha$ depending on particle size and density [Unverified: real weather effects on lidar and radar are more complex than single-scattering attenuation].

### Sensor Simulation

| Sensor | Agricultural/Off-Road Role | Simulation Considerations |
| --- | --- | --- |
| GNSS-RTK | Centimeter-level positioning in open fields | Multipath near buildings or tree lines, canopy blockage, base-station link loss, fix-to-float transitions, latency |
| IMU | Attitude and dynamics | Vibration-induced noise and bias, heavy engine and terrain excitation |
| Wheel/track encoders | Odometry | Slip-induced error; poor reliability on soft soil |
| RGB camera | Row detection, plant and weed classification, obstacle detection | Lighting variation, shadows, dust, motion blur, lens contamination |
| Multispectral / NIR camera | Vegetation indices (NDVI), stress detection | Spectral response, calibration, illumination normalization |
| 3D lidar | Obstacle and terrain mapping | Vegetation permeability, dust, rain, rolling ground returns |
| Radar | Robust obstacle detection in dust/fog | Multipath, sparse resolution, ground clutter |
| Stereo/depth camera | Plant geometry, terrain | Textureless regions, sunlight interference |
| Thermal camera | Animal/human detection, crop stress | Emissivity, ambient temperature |
| Soil and implement sensors | Draft force, depth, seed rate, moisture | Signal noise, calibration |

**Vegetation index example** (NDVI) computed from near-infrared and red reflectance:

$$NDVI = \frac{\rho_{NIR} - \rho_{Red}}{\rho_{NIR} + \rho_{Red}}$$

Values near $+1$ indicate dense healthy vegetation; near $0$ bare soil.

**Sim-to-real gap** is the systematic difference between simulated and real data or vehicle behavior that causes performance in simulation to diverge from performance in the field. In agriculture, the largest gaps are terramechanics, vegetation appearance and permeability, and weather. Mitigations: calibrate soil parameters, use domain randomization for plant appearance and lighting, augment with real imagery, and validate perception on real data.

### Localization and Mapping

- **GNSS-RTK + IMU fusion (EKF)**: the primary open-field solution; simulate fix-quality states, latency, and outages.
- **Visual/lidar-inertial odometry and SLAM**: needed under canopy, in orchards, and in forestry where GNSS degrades; repetitive row structure causes perceptual aliasing.
- **Row-based localization**: use detected crop rows as a lateral reference (cross-track error from vision) fused with GNSS.
- **Slip-aware odometry**: estimate slip online so wheel odometry remains usable.

Error-state EKF measurement update for a GNSS position fix:

$$K_k = P_{k|k-1}H^\top\left(H P_{k|k-1}H^\top + R_{GNSS}\right)^{-1}$$

with $R_{GNSS}$ switched by fix quality (RTK-fixed, RTK-float, DGPS, standalone), a key mechanism to simulate degraded conditions.

### Perception Tasks and Synthetic Data

| Task | Output | Simulation Role |
| --- | --- | --- |
| Crop-row detection | Row centerlines, cross-track error | Generate labeled rows across growth stages and lighting |
| Plant/weed segmentation | Per-pixel or per-instance classes | Synthetic labeled datasets with randomized species, density, and occlusion |
| Fruit/vegetable detection | Bounding boxes, ripeness | Synthetic canopy with occlusion, varied lighting |
| Traversability estimation | Cost map from geometry and appearance | Simulate slip and sinkage as labels |
| Obstacle detection | Humans, animals, rocks, equipment | Rare-event injection for safety testing |
| Terrain classification | Soil, grass, mud, gravel, water | Material-labeled terrain |

**Domain randomization** varies texture, lighting, camera pose, weather, plant morphology, and background so that models trained on synthetic data generalize to real fields. Best practice combines large synthetic datasets with a smaller real dataset for fine-tuning and evaluation on held-out real images.

### Path Planning for Agricultural Tasks

#### Coverage Path Planning (CPP)

The objective is to cover the field area with the implement while minimizing overlap, skips, non-working travel, and turns. Common structure: **boustrophedon (back-and-forth) decomposition** into swaths of implement width $w$, with headland passes for turning.

Number of swaths across a field of width $W$ with overlap fraction $\epsilon$:

$$N_{swaths} = \left\lceil \frac{W}{w(1-\epsilon)} \right\rceil$$

Field efficiency:

$$\eta_{field} = \frac{t_{effective}}{t_{total}} = \frac{A/(w\,v_{work})}{t_{total}}$$

where $A$ is worked area and $v_{work}$ working speed.

Headland turn types: **U-turn**, **fishtail (bulb)**, **Ω-turn**, and **K-turn**, selected by minimum turning radius $R_{min}$ and row spacing. For tight rows a "skip-row" strategy uses $k$ rows between passes. The turning cost can be estimated with Dubins-path length between headland poses:

$$L_{Dubins} = \min\{LSL, RSR, LSR, RSL, RLR, LRL\}$$

#### Obstacle-Aware and Terrain-Aware Planning

- Cost maps combine geometric obstacles, slope, roughness, and **predicted slip and energy cost**.
- Traversability-aware planners minimize a weighted cost:

$$J = \int_{path}\left(w_d + w_s\,s(x) + w_r\,r(x) + w_e\,e(x)\right)dl$$

with distance, slope $s$, roughness $r$, and energy $e$ terms.

- For tracked or articulated vehicles, kinodynamic planners (Hybrid A*, lattice planners, RRT*/MPC) respect curvature and articulation limits.

#### Multi-Machine Coordination

Fleet applications: multiple tractors or robots working the same field (field decomposition), harvester-and-cart logistics (unloading-on-the-go with a grain cart), and swarms of small robots. The harvester-cart problem is a **rendezvous** planning problem with unloading duration constraints.

### Control

- **Path tracking**: pure pursuit, Stanley controller, and MPC. Pure pursuit steering for lookahead distance $L_d$ and heading error to the lookahead point $\alpha$:

$$\delta = \arctan\!\left(\frac{2L\sin\alpha}{L_d}\right)$$

- **Stanley controller** with cross-track error $e$ and heading error $\psi_e$:

$$\delta = \psi_e + \arctan\!\left(\frac{k\,e}{v}\right)$$

- **Slip-compensating control**: adaptive or MPC with online slip estimation, important on slopes and in mud.
- **Implement control**: hitch position, depth control (draft and position control), section control for sprayers/planters (switching sections on/off to avoid overlap), and variable-rate application driven by prescription maps.
- **Speed scheduling**: reduce speed on slopes, in curves, and near obstacles.
- **Stability supervision**: rollover and traction-loss prevention layers that override the tracker.

### Simulation Platforms

| Platform | Strengths | Notes |
| --- | --- | --- |
| Gazebo (Classic / Harmonic) | Open source, ROS integration, ODE/Bullet/DART physics | Custom terramechanics plugins commonly needed; heightmap terrain |
| NVIDIA Isaac Sim | GPU physics (PhysX), RTX sensors, USD scenes | Strong synthetic-data pipeline (Replicator); off-road assets available; [Unverified] built-in terramechanics coverage varies by version |
| Project Chrono (incl. Chrono::Vehicle, SCM) | Open source, high-fidelity multibody dynamics, Soil Contact Model (SCM), DEM | Well suited to terramechanics research; ROS and synthetic-sensor modules available |
| AGX Dynamics (Algoryx) | Commercial, real-time multibody + granular/soil physics | Used for construction, forestry, and mining simulators |
| Unity / Unreal-based | Photorealistic rendering, vegetation, weather | Perception-focused; physics fidelity varies |
| CARLA-derived off-road environments | Traffic-centric base, extensible | Adaptation required for terramechanics |
| Webots | Cross-platform, ROS 2 interface, outdoor worlds | Simpler physics |
| MuJoCo / PyBullet / Genesis | Fast rigid-body and learning workflows | RL for legged/manipulator platforms; soft soil requires custom models |
| Simulink / MATLAB (Vehicle Dynamics, Simscape Multibody) | Model-based design, code generation | Powertrain and hydraulics modeling |
| FieldSim-style crop/farm simulators (e.g., APSIM, DSSAT, AquaCrop) | Agronomic crop-growth modeling | Not robot simulators; couple through data exchange [Unverified: coupling interfaces vary] |
| AnyLogic / SimPy | Logistics and fleet DES | Harvest logistics, machine scheduling |

[Unverified] Versions, capabilities, and licensing change; verify against current documentation before selection.

### Worked Example: Terramechanics-Based Drawbar Pull and Slip

A compact Python implementation of a simplified Bekker/Janosi-Hanamoto wheel model that computes drawbar pull and traction efficiency versus slip.

**Example**

```python
import numpy as np

# ---- Soil parameters (illustrative sandy-loam-like values; identify from bevameter data in practice) ----
kc, kphi, n = 5.3e3, 1.52e6, 0.7        # Bekker moduli and exponent (SI-consistent units)
c, phi = 1.7e3, np.radians(29.0)        # cohesion (Pa), internal friction angle
K = 0.025                                # shear deformation modulus (m)

# ---- Wheel parameters ----
r, b = 0.35, 0.25                        # radius (m), width (m)
W = 1500.0                               # vertical load (N)

def wheel_forces(slip, n_theta=200):
    """Simplified Wong-Reece style integration; returns (sinkage, drawbar_pull, torque)."""
    # Solve sinkage z0 from vertical load balance using a bisection on entry angle
    def vertical_load(theta1):
        theta2 = 0.0
        thetas = np.linspace(theta2, theta1, n_theta)
        z = r * (np.cos(thetas) - np.cos(theta1))
        sigma = (kc / b + kphi) * np.clip(z, 0, None) ** n
        j = r * ((theta1 - thetas) - (1 - slip) * (np.sin(theta1) - np.sin(thetas)))
        tau = (c + sigma * np.tan(phi)) * (1 - np.exp(-np.abs(j) / K)) * np.sign(j)
        Wint = r * b * np.trapz(sigma * np.cos(thetas) + tau * np.sin(thetas), thetas)
        DP = r * b * np.trapz(tau * np.cos(thetas) - sigma * np.sin(thetas), thetas)
        T = r**2 * b * np.trapz(tau, thetas)
        return Wint, DP, T

    lo, hi = 1e-3, np.radians(60)
    for _ in range(60):
        mid = 0.5 * (lo + hi)
        Wint, _, _ = vertical_load(mid)
        if Wint < W:
            lo = mid
        else:
            hi = mid
    theta1 = 0.5 * (lo + hi)
    Wint, DP, T = vertical_load(theta1)
    sinkage = r * (1 - np.cos(theta1))
    return sinkage, DP, T

print(f"{'slip':>6} {'sinkage_mm':>11} {'DP_N':>9} {'DP/W':>7} {'eff':>6}")
for s in (0.02, 0.05, 0.10, 0.20, 0.30, 0.50):
    z, DP, T = wheel_forces(s)
    omega_w = 1.0                                   # rad/s reference; efficiency is scale-invariant
    v = r * omega_w * (1 - s)
    eff = (DP * v) / (T * omega_w) if T > 1e-6 else float("nan")
    print(f"{s:6.2f} {z*1000:11.1f} {DP:9.1f} {DP/W:7.3f} {eff:6.3f}")
```

**Output** (illustrative shape only)

```plaintext
  slip  sinkage_mm      DP_N    DP/W    eff
  0.02         ...       ...     ...    ...
  0.05         ...       ...     ...    ...
  ...
```

**Key Points**

- Expected qualitative behavior: drawbar pull rises with slip and saturates near the shear-strength limit, while traction efficiency peaks at moderate slip (typically around $0.1$ to $0.2$ on many soils) and then declines as energy is lost to slip.
- The model is a simplification (fixed exit angle, uniform soil, no bulldozing or slip-sinkage); production models add these effects and use calibrated parameters.
- Numerical results depend strongly on soil parameters, so the values above are illustrative placeholders. Behavior may vary with implementation and parameter choices.

### Worked Example: Coverage Planning With Headland Turns

Generates a boustrophedon coverage path with headlands for a rectangular field and estimates field efficiency.

```python
import numpy as np

def boustrophedon(width_m, length_m, implement_w, overlap=0.05, headland_w=None, speed_work=2.5,
                  speed_turn=1.2, r_min=4.0):
    """Rectangular field: swaths run along `length_m`; returns waypoints, distances, and time estimates."""
    eff_w = implement_w * (1 - overlap)
    hl = headland_w if headland_w is not None else 2 * r_min
    work_len = length_m - 2 * hl                 # working length per swath (between headlands)
    n = int(np.ceil((width_m - 2 * hl) / eff_w))
    xs = hl + eff_w * (np.arange(n) + 0.5)

    waypoints, work_dist, turn_dist = [], 0.0, 0.0
    for i, x in enumerate(xs):
        y0, y1 = (hl, length_m - hl) if i % 2 == 0 else (length_m - hl, hl)
        waypoints += [(x, y0), (x, y1)]
        work_dist += abs(y1 - y0)
        if i < n - 1:
            dx = abs(xs[i + 1] - x)
            # U-turn approximated as semicircle if dx >= 2 r_min else a fishtail (~ 1.6 x semicircle)
            turn_len = np.pi * dx / 2 if dx >= 2 * r_min else 1.6 * np.pi * r_min
            turn_dist += turn_len

    t_work = work_dist / speed_work
    t_turn = turn_dist / speed_turn
    area = width_m * length_m
    worked_area = work_dist * implement_w
    return {
        "swaths": n,
        "work_dist_m": round(work_dist, 1),
        "turn_dist_m": round(turn_dist, 1),
        "time_min": round((t_work + t_turn) / 60, 1),
        "field_efficiency": round(t_work / (t_work + t_turn), 3),
        "coverage_ratio": round(worked_area / area, 3),
        "waypoints": waypoints,
    }

res = boustrophedon(width_m=200, length_m=400, implement_w=6.0, overlap=0.05)
print({k: v for k, v in res.items() if k != "waypoints"})
```

**Key Points**

- Turn cost dominates when swaths are short or turning radius is large, motivating headland planning, skip-row patterns, and field-shape-aware decomposition (for irregular polygons use trapezoidal or Morse decomposition per convex cell).
- Real planners also handle terrain slope (contour-parallel passes to limit erosion and rollover), obstacles, entry/exit gates, and implement-specific constraints such as trailer offset.

### Worked Example: Row-Following With Slip in Simulation

A minimal simulation of a tracked robot following a crop row with lateral slip disturbance using a Stanley controller.

```python
import numpy as np

dt, T_end = 0.02, 40.0
v = 1.5                                  # m/s
L = 1.2                                  # effective wheelbase for bicycle abstraction
k_stanley = 1.8
x, y, th = 0.0, 0.8, 0.0                 # start 0.8 m off the row centerline (y = 0)
rng = np.random.default_rng(1)

def slip_disturbance(t):
    # Terrain-induced lateral drift (m/s): slope + random soil variation
    return 0.10 * np.sin(0.2 * t) + 0.03 * rng.standard_normal()

errs = []
for k in range(int(T_end / dt)):
    t = k * dt
    e = -(y - 0.0)                       # cross-track error to row centerline (y = 0), sign convention: positive steers +y
    psi_e = -th                          # row heading = 0
    delta = np.clip(psi_e + np.arctan2(k_stanley * e, max(v, 0.1)), -0.5, 0.5)
    th += v / L * np.tan(delta) * dt
    x += v * np.cos(th) * dt
    y += (v * np.sin(th) + slip_disturbance(t)) * dt
    errs.append(y)

errs = np.array(errs)
print(f"Steady-state RMS cross-track error (last 10 s): {np.sqrt(np.mean(errs[-500:]**2))*100:.1f} cm")
```

**Key Points**

- Steady-state error under persistent lateral drift is a standard test for integral or slip-compensating action; in practice, add feedforward from the estimated slope and an adaptive slip-angle term.
- Replace the disturbance with terramechanics-driven lateral forces for higher fidelity, and add GNSS latency and noise to test estimator-controller interaction.

### Implementation Pattern: ROS 2 Field-Robot Stack in Simulation

```mermaid
sequenceDiagram
    participant Sim as Simulator (Gazebo / Isaac Sim / Chrono)
    participant Bridge as Sim-ROS 2 bridge
    participant Loc as Localization (robot_localization EKF, RTK GNSS)
    participant Per as Perception (row / plant / obstacle)
    participant Nav as Nav2 or custom coverage navigator
    participant Impl as Implement controller (section control, depth)
    participant Mission as Mission manager / farm management system

    Sim->>Bridge: GNSS, IMU, camera, lidar, odometry, clock
    Bridge->>Loc: /gps/fix, /imu, /odom
    Bridge->>Per: images, point clouds
    Loc->>Nav: map/odom/base_link transforms
    Per->>Nav: row centerline, obstacle and traversability layers
    Mission->>Nav: coverage plan (swaths, headlands)
    Nav->>Bridge: /cmd_vel
    Nav->>Impl: pose + swath state
    Impl->>Bridge: implement commands (sections, depth, rate)
    Bridge->>Sim: actuation
    Sim->>Mission: coverage map, yield/application log
```

Typical setup outline:

```bash
# ROS 2 workspace (distribution and package names vary; verify against current documentation)
sudo apt install ros-$ROS_DISTRO-robot-localization ros-$ROS_DISTRO-navigation2 \
                 ros-$ROS_DISTRO-nav2-bringup ros-$ROS_DISTRO-ros-gz

# GNSS + IMU fusion: two EKFs (odom-frame local, map-frame global) with navsat_transform_node
ros2 launch robot_localization ekf.launch.py

# Field coverage navigation: Nav2 with a coverage-planner plugin (e.g., Opennav Coverage)
ros2 launch nav2_bringup navigation_launch.py params_file:=field_nav2_params.yaml
```

[Unverified] Package availability, plugin names (for example, coverage-planner plugins for Nav2), and launch arguments change across ROS 2 releases; consult current documentation.

### Agronomic and Environmental Coupling

- **Soil compaction**: repeated heavy traffic increases bulk density and reduces yield. A simple compaction indicator is contact pressure and axle load versus soil precompression stress; simulation can accumulate a compaction map along the vehicle's traffic pattern and compare **controlled-traffic farming** (fixed wheel lanes) against random traffic.
- **Erosion and slope**: contour-following passes and slope limits reduce runoff.
- **Crop growth models**: couple to a process-based crop model (for example, daily-time-step models such as APSIM/DSSAT) for yield outcomes of operational decisions (timing, application rates) [Unverified: integration path is project-specific].
- **Precision application**: prescription maps drive variable-rate seeding, fertilizing, and spraying; the twin evaluates application accuracy under speed, latency, and boom-dynamics effects.
- **Spray drift**: wind, boom height, nozzle type, and speed affect deposition; simplified Gaussian-plume or empirical drift models estimate off-target deposition and support regulatory compliance analysis [Inference: simple models give order-of-magnitude estimates only].

### Energy and Powertrain Modeling

Required power at the drawbar plus rolling and grade terms:

$$P_{req} = \left(DP + R_{roll} + m g\sin\alpha + \tfrac{1}{2}\rho C_d A v^2\right)v \;+\; P_{implement} + P_{aux}$$

Engine or battery power then follows from drivetrain efficiency:

$$P_{source} = \frac{P_{req}}{\eta_{drivetrain}}$$

Battery-electric and hybrid platforms simulate state of charge, thermal limits, and charging logistics; diesel platforms simulate fuel consumption with engine maps. Implement power (PTO, hydraulics) is often a large share of the total, so it must be modeled explicitly.

### Safety and Compliance

Off-road autonomy safety concerns include humans and animals in the field, remote operation boundaries, and slopes and ditches.

- **Human/animal detection**: simulate people at varying distances, partial occlusion in crops, and lying or crouching postures; measure detection range against required stopping distance $d_{stop} = v\,t_{react} + v^2/(2a_{brake}) + d_{margin}$, where braking deceleration is lower on loose or wet soil.
- **Geofencing and no-go zones**: boundary enforcement under GNSS error and dropout.
- **Safe-state behaviors**: controlled stop, implement disengage, and lost-link handling.
- **Standards and frameworks**: ISO 18497 (safety of highly automated agricultural machines), ISO 25119 (safety-related parts of control systems for tractors and machinery), ISO 13849, ISO 12100 (risk assessment), and ISO 17225-related equipment standards are relevant references; ISO 26262 is on-road-oriented but sometimes referenced by analogy [Unverified: confirm current editions and applicability by jurisdiction and machine class].

### Metrics and Evaluation

| Category | Metrics |
| --- | --- |
| Navigation | Cross-track error (mean, RMS, max), heading error, row-departure count, turn completion time |
| Coverage | Coverage ratio, overlap percentage, skipped area, field efficiency |
| Traction and energy | Slip ratio distribution, drawbar pull, fuel/energy per hectare, stuck events |
| Perception | Row detection accuracy, plant/weed precision and recall, obstacle detection range and miss rate, false-stop rate |
| Task quality | Application accuracy, planting spacing error, harvest loss, crop damage percentage |
| Safety | Minimum distance to humans/obstacles, e-stop count, rollover margin (LTR), geofence breaches |
| Productivity | Hectares per hour, working time ratio, downtime, interventions per hour |
| Soil impact | Compaction index, rut depth |

Report distributions across many randomized fields, weather conditions, and soil parameters, with confidence intervals:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2}\frac{s}{\sqrt{n}}$$

### Validation and Calibration

- **Soil parameter identification**: bevameter, cone penetrometer, or fit to field drawbar-pull and sinkage logs; represent spatial and moisture variability with distributions.
- **Vehicle model validation**: compare simulated speed, slip, turning radius, and energy against instrumented field runs on known soils and slopes.
- **Perception validation**: evaluate models trained or tested on synthetic data using held-out real field imagery, across growth stages and lighting.
- **Digital twin of a real field**: ingest drone photogrammetry, RTK survey elevation, soil-sample maps, and historical yield maps to build the terrain and parameter layers.
- **Sensitivity analysis**: identify which parameters (soil cohesion, moisture, GNSS noise, canopy density) most influence success metrics.
- **Regression testing**: fixed seeds, versioned terrain and scenario libraries, and CI comparison of KPIs.

### Common Pitfalls

- **Rigid-ground assumption**: overestimating traction, underestimating slip, and producing unrealistically accurate odometry.
- **Uniform soil**: real fields vary in moisture, compaction, and texture, causing localized loss of traction that uniform models miss.
- **Identical plants and repetitive textures**: perception models overfit and fail on real variability.
- **Perfect GNSS**: ignoring multipath, tree-line masking, and fix degradation hides a primary failure mode.
- **Ignoring implement dynamics**: trailer sway, hitch forces, and boom flex change tracking error and application accuracy.
- **Static crops**: omitting growth-stage changes and crop deformation misses seasonal performance differences.
- **Neglecting weather**: rain-wetted soil changes traction dramatically; dust and mud degrade sensors.
- **Turning cost neglected in coverage planning**: minimizing path length alone produces inefficient plans.
- **Single-run conclusions**: stochastic terrain and sensor effects require replications.
- **Over-trusting simulated safety margins**: braking performance on wet or loose soil is much worse than on dry hardpan.

**Conclusion**

Off-road and agricultural robot simulation extends general mobile-robot simulation with deformable-terrain physics (terramechanics), vegetation-rich perception, agronomic task structure (coverage, row following, implements), and environmental variability. Effective practice matches fidelity to the decision, calibrates soil and vehicle parameters against field data, uses domain-randomized synthetic data validated on real imagery, evaluates stochastic performance across many terrain, weather, and soil conditions, and couples the vehicle model to agronomic and logistics models. Real-world behavior varies with soil, weather, hardware, and configuration.

**Related Topics**

- Terramechanics: Wong-Reece models, SCM in Project Chrono, DEM soil calibration
- Traversability estimation with learned slip and sinkage prediction
- Coverage path planning for irregular fields (Morse and trapezoidal decomposition)
- Visual-inertial and lidar SLAM in orchards, vineyards, and forests
- Plant phenotyping and synthetic crop dataset generation (Isaac Sim Replicator, Blender pipelines)
- Robotic harvesting and manipulation simulation (grasp planning, soft-fruit handling)
- Legged and tracked robot locomotion on deformable terrain
- Multi-robot field coordination and harvest logistics optimization
- Crop growth model coupling (APSIM, DSSAT) and precision-agriculture prescription maps
- ISO 18497 and ISO 25119 safety cases for autonomous agricultural machinery
- Construction, mining, and forestry machine simulation (AGX Dynamics, Chrono granular)
- Teleoperation and remote supervision of field robot fleets