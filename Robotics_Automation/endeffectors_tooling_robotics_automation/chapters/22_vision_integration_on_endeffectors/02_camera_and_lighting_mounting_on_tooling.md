## Camera and Lighting Mounting on Tooling


### Overview

**Camera and lighting mounting on tooling** covers the mechanical, optical, electrical, and environmental design of attaching image sensors and illumination to a robot end-effector (or a tool-side fixture) so that the vision system delivers stable, repeatable images for the life of the tool. Vision performance is set as much by the mount as by the camera. A bracket that flexes, a light that shifts a few degrees, or a cable that pulls on a connector can degrade calibration, change image contrast, or cause intermittent faults.

**Key Points**

- The mount is part of the measurement chain. Any relative motion between the camera and the flange after hand-eye calibration adds error directly to the result.
- Lighting is usually the highest-leverage variable in machine vision. A well-chosen, well-placed light simplifies the software, while a poorly placed light can make a task unsolvable regardless of the algorithm.
- The tool imposes constraints that fixed installations do not have: limited payload, tight envelopes, continuous motion, vibration, cable flexing, tool changes, and proximity to the process (dust, coolant, spatter, heat).
- Good designs are kinematically defined (repeatable locating features), stiff, light, sealed, serviceable, and documented, so that a replaced camera or light can be restored to a known state.

### Design Requirements Before Choosing Hardware

| Requirement | Questions to Answer | Design Consequence |
| --- | --- | --- |
| Field of view and working distance | What area must be imaged, from how far, at what viewing angle? | Sets the lens focal length, sensor size, and camera position |
| Required resolution | What is the smallest feature to detect or the accuracy target? | Sets pixel footprint and therefore the sensor and lens combination |
| Motion during exposure | Does the tool move while imaging? At what speed? | Sets exposure time, shutter type, and light intensity |
| Occlusion by the tool | Which fingers, workpieces, or process elements enter the view? | Sets mounting angle, offset, and the need for masked regions |
| Payload and inertia | What are the mass and center-of-gravity limits at the flange? | Sets material, camera size, and the cable and light choices |
| Environment | Dust, coolant, spatter, temperature, washdown, vibration, static discharge? | Sets housing, sealing, window, and cable specifications |
| Tool changes | Is the camera part of a swappable tool? | Sets connector, calibration, and repeatable locating features |
| Safety context | Is the tool used in a collaborative application? | Sets edge geometry, mass, and protrusions |
| Serviceability | How quickly must a failed camera or light be replaced? | Sets the mount style (quick-release versus fixed) and calibration recovery |

### Camera Mounting Fundamentals

#### Degrees of Freedom and Kinematic Location

A rigid body has six degrees of freedom. A mount either constrains all six repeatably or leaves some to be set by adjustment and then locked. Two common approaches:

- **Fixed, dowel-located mount:** two dowel pins (one round, one diamond or slotted to avoid over-constraint) plus bolts locate the bracket on the tool, so removing and refitting returns it to the same pose within the tolerance of the pins.
- **Adjustable mount with lock:** a ball head, tip-tilt stage, or slotted bracket allows fine aiming and is locked afterward. It is convenient during setup but has more parts that can creep, so it is best used with positive locking (thread-locking compound, jam nuts, set screws with dog points) and witness marks.

Over-constraint (for example, several tight pins in different directions) causes stress and warping. Use the minimum set of locating features that fix the pose.

#### Stiffness and Natural Frequency

The camera on its bracket forms a spring–mass system. Its first natural frequency is approximately:

$$f_n = \frac{1}{2\pi}\sqrt{\frac{k}{m}}$$

where $k$ is the effective stiffness at the camera (N/m) and $m$ is the camera mass plus a portion of the bracket mass. A mount whose $f_n$ sits near robot vibration content or servo excitation will amplify motion and blur images or degrade servoing. Aim to place $f_n$ well above the frequencies the robot and process excite. A commonly used rule of thumb is a margin of several times, though the required margin depends on the application and should be checked by measurement.

For a cantilevered bracket (a beam of length $L$, modulus $E$, second moment of area $I$) carrying a mass $m$ at its tip, the tip stiffness is:

$$k = \frac{3EI}{L^{3}}$$

Stiffness falls with the cube of the length, so shortening the overhang is the most effective way to raise $f_n$. For a rectangular section of width $b$ and height $h$, $I = \frac{b h^{3}}{12}$, so increasing the height of the section in the bending direction is also very effective.

#### Angular Stability and Its Effect on Image Position

A small angular disturbance $\delta\theta$ of the camera shifts the image by approximately:

$$\delta u \approx f_{px}\,\delta\theta$$

pixels, where $f_{px}$ is the focal length in pixels. With $f_{px}=1000$, an angular shift of 0.1° (about 1.75 mrad) moves the image by roughly 1.75 pixels. On the workpiece at distance $Z$ this is a lateral error of:

$$\delta x \approx Z\,\delta\theta$$

For $Z = 0.3$ m the same 0.1° gives about 0.52 mm. Angular stability of the mount is therefore often more critical than translational stability, and long lever arms make it worse.

#### Thermal Effects

Mount materials expand with temperature. A bracket of length $L$ and coefficient of thermal expansion $\alpha$ changes length by:

$$\Delta L = \alpha\,L\,\Delta T$$

Mixed-material assemblies (aluminum bracket on a steel flange, for example) can also bend as a bimetallic strip if the temperature changes. Camera electronics generate heat, which warms the housing and the mount during operation, and this warm-up can shift the focus and the calibration. Options include allowing warm-up before calibration, using low-expansion materials in critical paths, thermally isolating the camera from the structure, and keeping dissipation low.

### Materials and Structural Design

| Material | Strengths | Concerns |
| --- | --- | --- |
| Aluminum alloy (machined) | Light, stiff for its weight, easy to machine, good thermal conductivity | Higher expansion than steel, softer surface, anodizing needed for wear and corrosion |
| Stainless steel | Durable, corrosion resistant, washdown suitable | Heavier |
| Carbon-fiber composite | Very high stiffness-to-weight, low expansion | Cost, anisotropy, careful bonding and inserts needed, electrically conductive |
| Titanium | High strength-to-weight, corrosion resistant | Cost, machining difficulty |
| Engineered plastics (PEEK, POM, PA) | Light, insulating, chemical resistant | Lower stiffness, creep, moisture effects, larger expansion |
| 3D-printed polymers | Fast iteration, complex geometry | Anisotropy, creep, and variable properties, so best for prototypes or low-load shrouds and covers |
| 3D-printed metal | Complex, lightweight geometry | Cost, post-processing |

Design practice:

- Keep the load path short and direct. Use ribs and closed sections instead of thin flat plates.
- Avoid unsupported cantilevers. Support the camera at two points when space allows.
- Place mounting bolts as far apart as practical to resist rotation.
- Use inserts (threaded steel or stainless inserts) in soft materials for repeated assembly.
- Specify bolt preload and locking. Vibration loosens unlocked fasteners.
- Provide relief features so that the bracket does not distort the camera body when tightened.
- Use isolation (rubber mounts or compliant washers) only when high-frequency vibration must be filtered, and accept the loss of rigidity and hand-eye stability that isolation introduces. Isolators change the camera pose with load and time.

### Camera Placement on the End-Effector

| Placement | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Side-mounted on the flange or gripper body | Camera offset from the tool axis, angled toward the tool center | Simple, easy to service, keeps the lens away from the process | Offset viewpoint, perspective distortion at close range, partial occlusion by fingers |
| Coaxial or through-the-tool | Camera views along the tool axis, through an opening or with a mirror | Straight-on view of the target, minimal parallax | Complex, sensitive to alignment, requires an aperture in the tool |
| In-palm (between fingers) | Camera in the gripper palm looking at the grasp zone | Sees the object during the grasp | Limited space, high contamination risk, short minimum focus distance |
| Mirror or prism folded path | Camera mounted parallel to the tool, with a mirror turning the view | Reduces protrusion and overall envelope | Mirror alignment and cleanliness become critical |
| Camera on an adjacent link or a bracket ahead of the tool | Camera positioned to give a wide view of the approach | Wide field of view | Longer lever arm, more vibration, higher collision exposure |
| Removable inspection head | Camera on a swappable module | Multi-purpose tooling | Needs a repeatable interface and recalibration strategy |

Choose the placement by simulating the tool geometry against the camera frustum, including the gripper closed, open, and holding the largest workpiece. A CAD frustum model with the fingers and the workpiece in each state reveals occlusion before anything is built.

#### Minimum Focus Distance and Field of View

Lens choice and mounting distance must satisfy both the field of view and the minimum object distance (MOD) of the lens. With a thin-lens approximation, the required focal length for a target of width $W_o$ at working distance $Z$ on a sensor of width $W_s$ is:

$$f \approx \frac{W_s\,Z}{W_o}$$

This is approximate and ignores lens design details, so confirm with the manufacturer's data for the chosen lens. Short working distances also require attention to depth of field, which shrinks rapidly as the lens is opened up and as magnification rises. Close-up mounting often needs a smaller aperture, and therefore more light.

### Optical Considerations for Mounting

- **Lens selection:** fixed focal length, low-distortion lenses are preferred for measurement. Lens mounts with locking screws (C-mount and CS-mount setups, for example) resist vibration better than friction-fit lenses.
- **Focus and aperture locking:** lock both after calibration, because a focus change can shift the effective focal length and principal point, and an aperture change can shift the image slightly. Mark the lock positions.
- **Lens protection:** add a window or shroud, and account for the window's optical effects, since a flat window in front of a lens adds a small refraction, can introduce reflections, and should be perpendicular to the optical axis and of optical-grade material. Coatings and tilt affect ghost reflections.
- **Filters:** band-pass filters matched to the illumination wavelength suppress ambient light. Polarizers reduce glare from shiny surfaces when combined with polarized illumination.
- **Stray light:** shrouds, baffles, and matte black interior surfaces reduce unwanted reflections inside the tool housing.
- **Sensor and shutter:** a global-shutter sensor avoids the geometric distortion that a rolling shutter creates when the camera moves during exposure.

### Lighting Fundamentals

#### Roles of Illumination

Illumination controls **contrast** between the feature of interest and the background, suppresses **ambient variation**, and determines whether the camera sees surface texture, edges, shape, or color. Its geometry (position and angle relative to the object and the camera) matters more than raw brightness.

#### Lighting Techniques

| Technique | Arrangement | Best For | Typical Issues on Tooling |
| --- | --- | --- | --- |
| Diffuse front lighting (ring, bar, dome) | Broad, soft light from the camera side | General part imaging, uniform illumination | Glare on shiny surfaces, ring light reflections in glossy parts |
| Bright-field directional | Light reflects from a flat surface into the lens | Flat, matte, or lightly textured surfaces | Hot spots on glossy parts |
| Dark-field (low-angle) | Light at a shallow angle, so only tilted features scatter into the lens | Scratches, engraving, edges, surface defects | Needs precise angle control, sensitive to standoff variation |
| Coaxial (on-axis) diffuse | Light travels along the optical axis via a beam splitter | Flat, shiny surfaces such as polished metal, glass, and wafers | Bulky, brightness loss through the splitter |
| Backlight | Light source behind the object | Silhouettes, dimensional measurement, hole and edge detection | Usually needs access to the far side, so often fixed rather than tool-mounted |
| Structured light (line, pattern) | Projected stripes or patterns | 3D shape, height, and depth | Needs calibration of the projector–camera geometry, sensitive to reflectance |
| Polarized lighting | Crossed polarizers on light and camera | Reducing specular glare | Reduces total light, requires alignment |
| Dome (cloudy day) | Diffuse hemispherical illumination | Curved, reflective parts | Large, must be close to the part |
| Strobe (pulsed) | High-intensity short pulses | Freezing motion, allowing stronger light without heating | Needs trigger synchronization with the camera |

#### Spectral Choices

| Wavelength | Typical Use | Notes |
| --- | --- | --- |
| White | General purpose, color imaging | Sensitive to ambient light, less contrast selectivity |
| Red | High contrast on many materials, common in monochrome imaging | Works well with red band-pass filters |
| Blue and green | Better fine detail (shorter wavelength) and contrast on red or brown items | Blue can degrade some plastics and may be less comfortable for nearby people |
| Infrared (near-IR, for example 850 nm or 940 nm) | Suppressing visible ambient light, imaging through some dyes | Needs IR-sensitive sensors, safety assessment for eye exposure |
| Ultraviolet | Fluorescence, marking inspection | Eye and skin safety concerns, requires suitable optics and controls |

Photobiological safety of LED illumination (IEC 62471 covers photobiological safety of lamps) and of lasers (IEC 60825-1) must be considered, especially for infrared, ultraviolet, and high-power sources and for tools operating near people. Check the product documentation and the local requirements.

#### Exposure and Light Budget

The signal a camera collects scales with the illuminance on the object, the exposure time, the lens aperture, and the surface reflectance. To first order, for a given scene, the image signal follows:

$$S \propto E\,\rho\,\frac{t_{exp}}{N^{2}}$$

where $E$ is illuminance, $\rho$ is reflectance, $t_{exp}$ is the exposure time, and $N$ is the lens f-number. Halving the f-number ratio squared changes light gathering by a factor of two per stop.

This relationship explains the trade-offs on moving tooling. Motion blur limits $t_{exp}$ (the exposure must satisfy $t_{exp} \le b_{max} Z / (f_{px} v)$ for a permitted blur $b_{max}$), depth of field needs a larger $N$, and both push the requirement onto $E$. A high-intensity, well-placed light, a strobe, or a more sensitive sensor is the response.

The inverse-square law describes light from a small source at distance $d$:

$$E \propto \frac{I}{d^{2}}$$

with $I$ the luminous intensity. A light close to the object gives strong illumination, but small changes in standoff produce large brightness changes. This matters for tooling where the working distance varies, and it favors diffuse or larger sources and consistent standoffs.

### Lighting Placement on the Tool

- **Mount the light rigidly with the camera** so that their relative geometry is fixed. Any change in angle changes shadows, highlights, and contrast, and can invalidate tuned image processing.
- **Choose the angle for the feature.** Specular highlights appear when the angle of incidence equals the angle of reflection toward the lens. Avoid this for glare-prone parts, or use it deliberately for bright-field on flat mirror-like surfaces.
- **Keep the light out of the process zone.** Spatter, coolant, and dust degrade the light window. Use covers and purge air where necessary.
- **Provide uniformity over the working distance range.** Check illumination at the nearest and farthest planned standoffs.
- **Avoid shadows from the tool.** Fingers, the workpiece, and the housing can block the light. Verify with CAD, and test with the real parts.
- **Use multiple sources** when a single source leaves shadows. Independently switchable lights allow different illumination for different tasks (for example, a diffuse light for detection and a low-angle light for surface inspection).
- **Manage heat.** High-power LEDs heat the mount, and this heat conducts to the camera. Provide heat sinking away from the camera, or use pulsed operation where possible. LED output also decreases as temperature rises, so stable drive current and thermal design matter for image consistency.
- **Ambient light rejection:** combine shrouds, a matched band-pass filter, and a bright pulsed source for illumination that overwhelms room lighting.

### Strobing and Synchronization

For moving tooling, a short, intense pulse reduces motion blur without a long exposure.

- The camera provides an **exposure-active** or **flash output** signal, or receives a **hardware trigger**. The light controller fires in sync with the exposure.
- The pulse energy $E_{pulse}=P\,t_{pulse}$ can be higher than continuous operation would allow, subject to the LED's pulsed ratings and the controller's duty cycle limits.
- Verify that the light pulse falls fully inside the sensor exposure window. With a rolling shutter, a short pulse may illuminate only part of the frame unless the sensor supports a global exposure window.
- Trigger jitter of $\Delta t$ at a camera speed $v$ shifts the recorded pose by $v\,\Delta t$, so timestamp at the exposure and pair with the robot state, as with any hand-eye pairing.
- Consider photosensitivity for nearby people when strobing at visible wavelengths at low frequencies. Consult the relevant guidance for the deployment.

### Enclosures, Windows, and Environmental Protection

#### Ingress Protection

Cameras and lights for industrial tooling are often specified by an IP rating (per IEC 60529), such as IP65, IP67, or IP69K. Ratings apply to the mated, properly sealed assembly. Confirm that the entire assembly (housing, window, connector, and cable gland) meets the rating, not only the camera body.

#### Window Design

| Aspect | Guidance |
| --- | --- |
| Material | Glass (borosilicate or tempered) resists scratching, while polycarbonate and acrylic are lighter but scratch more easily and can be affected by chemicals. Sapphire is very hard but costly. |
| Coatings | Anti-reflective coatings matched to the illumination wavelength reduce ghosting. Hydrophobic coatings help shed liquids. |
| Orientation | Mount perpendicular to the optical axis, or tilt slightly to move ghost reflections out of the field of view. |
| Thickness and flatness | Use optical-grade flatness for measurement tasks to avoid distortion. |
| Sacrificial cover | A replaceable cover glass or film protects the main window in spatter or abrasive environments. |
| Seals | Use O-rings or gaskets with compatible materials, and design compression correctly. |

#### Contamination Control

- **Air purge:** a gentle air curtain across the window keeps dust and mist away. Filter and dry the supply air, and design the airflow so that it does not disturb the process or blow contamination toward the lens.
- **Shrouds and hoods:** extended tubes or hoods shield the window from spatter and stray light.
- **Wipers and shutters:** mechanical covers can close during the process and open for imaging.
- **Cleaning access:** make the window reachable without disturbing the mount alignment.

#### Temperature, Spatter, and Chemical Exposure

- Check operating and storage temperature ranges for the camera, lens, light, and cable.
- Welding and cutting applications need spatter protection and heat shielding. Reflective covers, ceramic shields, and standoff distance reduce heat load.
- Chemical exposure (coolants, cleaning agents, oils) requires compatible housing, seals, and cable jackets.
- Washdown environments need smooth, cleanable surfaces without crevices.

### Cabling and Connectors for Camera and Light

Refer to the general practices for sensor wiring at the tool, and note these vision-specific points:

- **Interface choice:** USB3, GigE (with or without Power over Ethernet), CoaxPress, and Camera Link have different cable-length limits, bandwidth, latency, and connector types. USB cables above a few meters often need active extension. GigE with M12 X-coded or D-coded connectors and robot-rated cables is a common industrial choice. Verify the capabilities and limits in the device and standard documentation.
- **Cable rating:** use cables specified for continuous flexing and torsion, with a bend radius and torsion rating matching the wrist range of motion.
- **Strain relief at both ends:** the camera connector is a common failure point. Use right-angle or locking connectors, backshell clamps, and a fixed anchor point close to the camera so that motion is absorbed in the cable span and not at the connector.
- **Power and grounding:** high-power lights and drive electronics can inject noise into the camera's power and ground. Use separate or well-filtered supplies, ground shielding correctly, and avoid sharing a return path with strobe currents.
- **Trigger and I/O lines:** route trigger signals with shielded twisted pairs or optically isolated inputs, since a noisy trigger can cause spurious frames.
- **Hot-plugging and tool changes:** if the camera is on a swappable tool, use a connector interface designed for repeated mating, and handle link re-establishment in software.
- **Cable routing:** keep camera cables away from motor cables and, when crossing is unavoidable, cross at right angles. Fix the cable at defined points and allow a service loop through the wrist rotation range.

### Mounting Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" role="img">
<title>Camera and Lighting Mounting on a Tool (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Camera and Lighting Mounting on a Tool (svg_diagram)</text>
<rect x="60" y="60" width="200" height="26" fill="#dddddd" stroke="#555555" stroke-width="2" />
<text x="160" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Robot flange</text>
<rect x="60" y="86" width="200" height="60" fill="#eaf2ff" stroke="#3b6ea5" stroke-width="2" />
<text x="160" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Tool body / adapter plate</text>
<circle cx="90" cy="100" r="4" fill="#444444" />
<circle cx="230" cy="132" r="4" fill="#444444" />
<text x="90" y="160" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">dowel 1</text>
<text x="230" y="160" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">dowel 2</text>
<rect x="260" y="92" width="110" height="48" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="315" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Rigid bracket</text>
<rect x="370" y="88" width="90" height="56" rx="4" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="415" y="112" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Camera</text>
<text x="415" y="128" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">+ locked lens</text>
<rect x="460" y="96" width="24" height="40" fill="#b0d8ff" stroke="#3b6ea5" stroke-width="2" />
<text x="472" y="86" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">window</text>
<rect x="290" y="150" width="110" height="26" rx="4" fill="#fff8b0" stroke="#b58900" stroke-width="2" />
<text x="345" y="168" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Light (bar / ring)</text>
<line x1="472" y1="136" x2="640" y2="300" stroke="#2e7d32" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowheadCL)" />
<line x1="345" y1="176" x2="620" y2="300" stroke="#b58900" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowheadCL)" />
<rect x="560" y="300" width="200" height="22" fill="#f5c6a5" stroke="#8a5a2b" stroke-width="2" />
<text x="660" y="316" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Workpiece</text>
<text x="700" y="250" font-family="sans-serif" font-size="11" fill="#111111">Green: camera field of view</text>
<text x="700" y="268" font-family="sans-serif" font-size="11" fill="#111111">Orange: illumination path</text>
<rect x="640" y="80" width="280" height="130" rx="8" fill="#f7f7f7" stroke="#777777" stroke-width="2" />
<text x="780" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Design checks</text>
<text x="656" y="126" font-family="sans-serif" font-size="11" fill="#111111">1. Fixed camera-to-light geometry</text>
<text x="656" y="146" font-family="sans-serif" font-size="11" fill="#111111">2. Fingers and workpiece clear of view</text>
<text x="656" y="166" font-family="sans-serif" font-size="11" fill="#111111">3. Strain relief at both cable ends</text>
<text x="656" y="186" font-family="sans-serif" font-size="11" fill="#111111">4. Sealed window, replaceable cover</text>
<text x="480" y="370" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Camera and light share one stiff, dowel-located bracket so their relative pose cannot drift.</text>
</svg>

### Mass, Payload, and Collaborative Considerations

- Include the camera, lens, light, bracket, cable portion, and any purge tubing in the **payload mass and center-of-gravity** entered in the robot controller. Wrong payload data degrades collision detection and dynamic performance.
- The combined mass and the lever arm of the vision package add to the flange moment. The moment about the flange from a mass $m$ at offset $d$ is:

$$M = m\,g\,d + m\,a\,d$$

where $a$ is the acceleration component that acts perpendicular to the lever arm. Check the result against the robot's allowable payload and moment limits in its documentation, including dynamic loads.

- In collaborative applications, the vision hardware is part of the tool's contact geometry. Round edges, avoid protruding connectors and screws, use covers, and include the added mass in the speed and force assessment.
- Consider the swept envelope of the camera and light, because they can extend beyond the gripper and expand collision and pinch zones.
- LED lights can be bright enough to be uncomfortable for nearby people. Shield the direction of emission or limit intensity where people are present, and follow photobiological safety requirements.

### Calibration Interaction

- **Calibrate after the mount is final.** Any change to the bracket, lens focus, or camera position invalidates the intrinsics and the hand-eye calibration.
- **Warm up first.** Run the camera and light to thermal equilibrium before calibration, so the stored values represent operating conditions.
- **Use witness marks and reference features.** Scribe lines, paint marks, or fiducial targets fixed to the tool reveal shifts. A reference target visible to the camera at a known pose can serve as a fast drift check.
- **Store the calibration together with a mount identifier** (bracket revision, camera serial number, lens serial number, light settings).
- **Plan replacement.** Provide a documented procedure and any needed fixtures for replacing a camera, and then a verification step (such as imaging a reference target) to confirm that the pose is restored within tolerance.
- **Tool-changer repeatability:** if the camera is on a swappable tool, the changer's repeatability adds to the pose uncertainty. Check whether the application tolerates it or requires recalibration after each change or a reference-target check.

### Example: Mount and Lighting Design Calculator

**Example**

```python
import math


# ---------- Optics helpers ----------
def focal_length_mm(sensor_width_mm, working_distance_mm, object_width_mm):
    """Thin-lens approximation: f ~ Ws * Z / Wo (verify with lens data)."""
    return sensor_width_mm * working_distance_mm / object_width_mm


def pixel_footprint_mm(working_distance_mm, focal_length_px):
    return working_distance_mm / focal_length_px


def max_exposure_s(speed_mps, working_distance_m, focal_length_px, blur_px=1.0):
    """t_exp <= b_max * Z / (f_px * v)"""
    return blur_px * working_distance_m / (focal_length_px * speed_mps)


def angular_shift_px(delta_theta_deg, focal_length_px):
    return focal_length_px * math.radians(delta_theta_deg)


def lateral_error_mm(delta_theta_deg, working_distance_mm):
    return math.radians(delta_theta_deg) * working_distance_mm


# ---------- Structural helpers ----------
def cantilever_stiffness(E_pa, width_m, height_m, length_m):
    """k = 3EI/L^3, I = b h^3 / 12 (bending about the width axis)."""
    I = width_m * height_m ** 3 / 12.0
    return 3.0 * E_pa * I / length_m ** 3


def natural_frequency_hz(k_N_per_m, mass_kg):
    return math.sqrt(k_N_per_m / mass_kg) / (2.0 * math.pi)


def thermal_growth_um(alpha_per_K, length_mm, delta_T_K):
    return alpha_per_K * length_mm * delta_T_K * 1e3


# ---------- Flange moment ----------
def flange_moment_Nm(mass_kg, offset_m, accel_mps2=0.0, g=9.81):
    return mass_kg * (g + accel_mps2) * offset_m


# ---------- Lighting ----------
def relative_illuminance(d_ref_mm, d_mm):
    """Inverse-square relative to a reference distance (point-source model)."""
    return (d_ref_mm / d_mm) ** 2


def design_report():
    # Placeholder inputs: replace with the real design's values.
    Ws, Z, Wo = 6.9, 250.0, 80.0          # mm: sensor width, standoff, object width
    f_mm = focal_length_mm(Ws, Z, Wo)
    f_px = 1000.0                          # focal length in pixels (from calibration)

    print(f"Required focal length (approx.): {f_mm:.1f} mm")
    print(f"Pixel footprint at {Z:.0f} mm: {pixel_footprint_mm(Z, f_px):.3f} mm/px")

    t = max_exposure_s(speed_mps=0.25, working_distance_m=Z / 1000.0,
                       focal_length_px=f_px, blur_px=1.0)
    print(f"Max exposure for 1 px blur at 0.25 m/s: {t * 1e3:.2f} ms")

    # Bracket: aluminum plate 20 mm wide, 6 mm thick (bending direction), 50 mm overhang
    k = cantilever_stiffness(E_pa=69e9, width_m=0.020, height_m=0.006, length_m=0.050)
    fn = natural_frequency_hz(k, mass_kg=0.15)
    print(f"Bracket tip stiffness: {k / 1e3:.0f} kN/m, natural frequency: {fn:.0f} Hz")

    for dth in (0.05, 0.1):
        print(f"Angular shift {dth} deg -> {angular_shift_px(dth, f_px):.2f} px, "
              f"{lateral_error_mm(dth, Z):.3f} mm at {Z:.0f} mm")

    print(f"Thermal growth of 50 mm aluminum bracket, +15 K: "
          f"{thermal_growth_um(23e-6, 50.0, 15.0):.1f} um")

    print(f"Flange moment for 0.4 kg at 80 mm offset: "
          f"{flange_moment_Nm(0.4, 0.08):.2f} N*m (static)")

    print(f"Illuminance change if standoff varies 20 mm at 60 mm reference: "
          f"{relative_illuminance(60.0, 80.0):.2f}x (farther), "
          f"{relative_illuminance(60.0, 40.0):.2f}x (closer)")


if __name__ == "__main__":
    design_report()
```

**Output**

Illustrative results computed from the placeholder inputs in the script (not measured data). Values are rounded:

```plaintext
Required focal length (approx.): 21.6 mm
Pixel footprint at 250 mm: 0.250 mm/px
Max exposure for 1 px blur at 0.25 m/s: 1.00 ms
Bracket tip stiffness: 249 kN/m, natural frequency: 205 Hz
Angular shift 0.05 deg -> 0.87 px, 0.218 mm at 250 mm
Angular shift 0.1 deg -> 1.75 px, 0.436 mm at 250 mm
Thermal growth of 50 mm aluminum bracket, +15 K: 17.3 um
Flange moment for 0.4 kg at 80 mm offset: 0.31 N*m (static)
Illuminance change if standoff varies 20 mm at 60 mm reference: 0.56x (farther), 2.25x (closer)
```

Interpretation: a camera at 250 mm with 1000 px focal length resolves about 0.25 mm per pixel, and a 0.1° bracket shift moves the image by about 1.75 pixels, so angular stability is a primary requirement. The 1 ms exposure limit at 0.25 m/s implies a strong light or a strobe. The bracket estimate treats the camera as a point mass on a simple cantilever, so real natural frequencies also depend on joints, bolts, and camera body compliance and should be confirmed by measurement (for example, an impact hammer test or accelerometer sweep). A standoff variation of 20 mm changes illuminance by a factor of about two in this model, which motivates diffuse sources, consistent standoffs, and exposure control.

### Design and Integration Workflow

```mermaid
flowchart TD
    A[Define Task: Feature Size, Accuracy, Speed, Environment] --> B[Compute Field of View, Working Distance, and Pixel Footprint]
    B --> C[Select Camera, Lens, and Shutter Type]
    C --> D[Choose Lighting Technique and Wavelength for Contrast]
    D --> E[Place Camera and Light in CAD With Tool States and Workpiece]
    E --> F{Occlusion or Shadow in Any Tool State?}
    F -- Yes --> G[Adjust Angle, Offset, or Add Second Light or Camera]
    G --> E
    F -- No --> H[Design Stiff Kinematic Bracket and Sealed Housing]
    H --> I[Check Mass, Moment, Natural Frequency, Thermal Drift]
    I --> J{Meets Payload and Stiffness Targets?}
    J -- No --> K[Shorten Overhang, Change Material or Section, Reduce Mass]
    K --> H
    J -- Yes --> L[Route Cables With Strain Relief and Service Loop]
    L --> M[Build, Lock Focus and Aperture, Warm Up, Calibrate]
    M --> N[Validate: Image Quality, Drift, Vibration, Environment]
    N --> O{Meets Requirements?}
    O -- No --> E
    O -- Yes --> P[Document Mount Revision, Calibration, and Replacement Procedure]
```

### Failure Modes and Diagnostics

| Symptom | Likely Cause | Diagnostic Approach |
| --- | --- | --- |
| Calibration degrades over days or weeks | Loosening fasteners, bracket creep, or a bumped camera | Compare images of a fiducial with the stored reference, check witness marks and bolt torque |
| Image position jitters during motion | Low natural frequency or resonance in the mount | Log image shift against arm speed, measure with an accelerometer, stiffen the mount |
| Blurred images while moving | Exposure too long, insufficient light, or vibration | Calculate the allowed exposure, add a strobe or a stronger light, capture when stationary |
| Brightness varies between cycles | LED heating or drive drift, standoff variation, ambient light changes | Log LED temperature and current, use a constant-current driver, add shielding or a band-pass filter |
| Hot spots or glare on the workpiece | Specular reflection at a fixed angle | Change the light angle, diffuse the light, add polarizers |
| Shadows hide the feature | Tool or workpiece blocks the light | Check with CAD in all tool states, add or relocate lights |
| Focus drifts or images soften | Loose focus lock, thermal shift, or window contamination | Check the lens locks, re-focus after warm-up, clean the window |
| Ghost images or lens flare | Window reflections, stray light inside the housing | Tilt or coat the window, add baffles, use matte black interior surfaces |
| Intermittent camera dropout | Cable fatigue, connector wear, or a noisy supply | Correlate dropouts with wrist angle, inspect strain relief, check the supply and the shield |
| Random frames or false triggers | Noise on the trigger line or a shared return path | Scope the trigger, use shielded twisted pairs or isolated inputs |
| Window fouling | Dust, coolant mist, spatter | Add air purge, shroud, sacrificial cover, or a cleaning schedule |
| Camera overheating | Poor thermal path, enclosed housing, or nearby heat source | Log temperature, add heat sinking or shielding, reduce duty cycle |
| Wrong pose after a camera replacement | Non-repeatable mount or missed recalibration | Use dowel-located seats, run the reference target check, recalibrate |

### Validation Procedure

1. **Static stability test:** clamp the tool, image a fixed target repeatedly over hours, and record image position and brightness drift, including warm-up.
2. **Motion test:** run the robot through the real trajectories at operating speed and log image shift, blur, and detection rate.
3. **Vibration characterization:** measure the mount's natural frequency and response with an accelerometer or a tap test, and compare with excitation frequencies.
4. **Repeatability of removal and refit:** remove and refit the camera several times, and measure the change in target position in the image.
5. **Thermal test:** cycle the ambient and operating temperature within specification, and record calibration drift.
6. **Lighting robustness:** vary ambient light, workpiece surface finish, standoff, and orientation within the expected range, and record detection and measurement performance.
7. **Contamination test:** expose the tool to representative dust, coolant, or spatter, and evaluate window fouling, purge effectiveness, and cleaning procedure.
8. **Cable flex test:** cycle the wrist through its range with the camera streaming, and record dropped frames or errors.
9. **Ingress and environmental checks:** verify the sealing rating of the assembled unit as applicable, and inspect after exposure.
10. **Safety review:** assess the added mass, edges, protrusions, and light emission in the risk assessment for the tool.
11. **Documentation:** record drawings, torque values, lock positions, camera and lens settings, light settings, calibration data, and replacement procedure.

### Common Pitfalls

- **Treating the mount as an afterthought.** A weak bracket cancels the benefit of a good camera and calibration.
- **Adjustable mounts without locking.** Ball heads and slotted brackets creep unless positively locked.
- **Camera and light on separate structures.** Relative motion changes the lighting geometry.
- **Ignoring angular error.** A tiny tilt becomes a large error at the workpiece.
- **Choosing lighting by brightness alone.** Geometry and wavelength usually matter more.
- **Forgetting the tool states.** Testing only with the gripper open can hide occlusion or shadowing during grasp.
- **Weak cable strain relief.** The connector is often the first failure point.
- **Unmodeled thermal behavior.** LED and camera heating shift both image and calibration during warm-up.
- **Wrong payload data.** Adding the vision package without updating mass and center of gravity affects control and collision detection.
- **No drift check.** Without a reference feature, gradual misalignment goes unnoticed until parts are missed.
- **Neglecting eye safety.** Bright, infrared, or ultraviolet sources need a photobiological safety review.

**Conclusion**

Camera and lighting mounting on tooling is a mechanical, optical, thermal, and electrical design problem whose result is image stability. Effective designs start from the imaging requirements (field of view, resolution, speed, and environment), then choose a placement that avoids occlusion in every tool state, a lighting technique that gives reliable contrast, and a stiff, kinematically located bracket that keeps the camera and light in a fixed relationship. They protect optics and connectors from the process, manage mass and heat, route cables with strain relief for the full range of motion, and account for safety when the tool works near people. Calibration is only meaningful for a mount that stays put, so lock what can drift, record what was built, and verify with reference features. Actual performance depends on the specific camera, lens, light, robot, and environment, so validate the finished tool under real operating conditions.

**Related Topics**

- Eye-in-hand versus eye-to-hand configurations
- Hand-eye calibration and drift monitoring
- Lens selection, depth of field, and optical design for machine vision
- Illumination techniques and spectral selection for industrial inspection
- Strobe control and camera trigger synchronization
- Industrial camera interfaces (GigE, USB3, CoaxPress) and cabling
- Ingress protection, window design, and contamination control for sensors
- Vibration analysis and structural design of lightweight brackets
- Photobiological and laser safety for tool-mounted illumination
- Payload configuration and safety assessment of tooling with added sensors