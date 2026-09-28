## Infrared Proximity Sensors

### Physical Principle

An infrared (IR) proximity sensor detects the presence or distance of a nearby object by emitting infrared light and analyzing the reflected signal received from the target, using either simple reflection-intensity detection or geometric triangulation, depending on sensor class.

**Key Points**

- The emitter is typically an infrared LED (commonly at 850 nm or 940 nm wavelength, outside the visible spectrum) driven in a modulated pulse pattern rather than continuous illumination, to allow the receiver to distinguish the sensor's own emitted signal from ambient IR sources (sunlight, incandescent lighting) via synchronous detection.
- Two fundamentally distinct sensing architectures exist: reflective intensity-based sensing (measuring received light amplitude, which varies with both distance and target reflectivity) and triangulation-based sensing (measuring the angular position of the reflected spot on a position-sensitive detector, which yields distance largely independent of target reflectivity/color).

### Reflective Intensity-Based IR Sensors

An emitter LED and a photodiode/phototransistor receiver are mounted side-by-side; the receiver measures the intensity of IR light reflected back from a nearby object, which decreases with both increasing distance and decreasing target reflectivity.

**Key Points**

- Output is fundamentally ambiguous between distance and reflectivity: a distant, highly reflective (light-colored, glossy) target can produce the same received intensity as a closer, poorly reflective (dark, matte) target, making this sensor type suitable primarily for binary presence/absence detection at a fixed calibrated threshold rather than precise distance measurement.
- Simple, low-cost, and widely used for basic object detection in consumer electronics, line-following robots (detecting a contrasting line via differential reflectivity), and short-range presence sensing in automation.
- Modulated (pulsed) emission combined with a synchronously-gated receiver amplifier (detecting only signal at the specific pulse frequency) provides substantial rejection of ambient light interference, a standard design technique across nearly all commercial reflective IR sensors.

### Triangulation-Based IR Ranging Sensors

An emitter LED projects a narrow beam at a fixed angle relative to a receiver containing a position-sensitive detector (PSD) or linear image sensor; the position at which the reflected spot lands on the detector shifts geometrically as target distance changes, independent of target reflectivity (which affects signal amplitude but not the geometric spot position).

$$L = \frac{f \cdot D}{d}$$

Where $L$ is the position of the reflected spot on the detector, $f$ is the effective focal length of the receiver lens, $D$ is the baseline separation between emitter and receiver, and $d$ is the distance to the target—illustrating that spot position is a function of distance via triangulation geometry.

`(svg_diagram)` — Triangulation-based IR ranging geometry:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 220">
<title>IR Triangulation Ranging Geometry (svg_diagram)</title>
<rect x="30" y="150" width="20" height="30" fill="#555" />
<text x="15" y="195" font-size="9" fill="#333">Emitter</text>
<rect x="100" y="150" width="20" height="30" fill="#555" />
<text x="85" y="195" font-size="9" fill="#333">Receiver+PSD</text>
<rect x="280" y="60" width="15" height="90" fill="#999" />
<text x="270" y="50" font-size="9" fill="#333">Target (near)</text>
<line x1="40" y1="150" x2="287" y2="100" stroke="#b5651d" stroke-width="1.5" />
<line x1="287" y1="100" x2="110" y2="160" stroke="#b5651d" stroke-width="1.5" stroke-dasharray="3,2" />
<rect x="330" y="20" width="15" height="90" fill="#ccc" />
<text x="320" y="15" font-size="9" fill="#333">Target (far)</text>
<line x1="40" y1="150" x2="337" y2="60" stroke="#8a4a12" stroke-width="1.5" />
<line x1="337" y1="60" x2="112" y2="170" stroke="#8a4a12" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="105" y="140" font-size="8" fill="#333">Spot shifts on detector with distance</text>
</svg>

**Key Points**

- Because output distance is derived from geometric spot position rather than raw received intensity, triangulation sensors provide significantly more accurate and largely reflectivity-independent distance measurement compared to simple intensity-based sensors, at higher cost and typically limited to short-to-medium range (centimeters to roughly one meter, depending on model).
- The triangulation geometry inherently imposes a minimum sensing distance (the beam and detector field of view must geometrically overlap) and a practical maximum range limited by decreasing angular resolution at greater distances, producing a characteristic non-linear (often inverse-proportional) relationship between true distance and raw sensor output that typically requires linearization via a lookup table or calibration curve.
- Historically widely used in low-cost robotics (e.g., hobbyist and educational mobile robot platforms) for short-range obstacle detection and simple distance estimation due to a favorable balance of cost, ease of interfacing (often a simple analog voltage output), and reasonable accuracy over their rated range.

### Time-of-Flight (ToF) IR Ranging

A more advanced IR ranging approach measuring the time delay (or phase shift of a modulated signal) between emission and reception, directly yielding distance via the same time-of-flight principle used in ultrasonic ranging but using light rather than sound.

**Key Points**

- Direct ToF sensors measure discrete pulse round-trip time directly (often using high-speed single-photon avalanche diode, SPAD, receiver arrays), while indirect ToF (iToF) sensors measure the phase shift between a continuously modulated emitted signal and its received reflection, from which distance is computed.
- ToF sensing provides distance measurement largely independent of target reflectivity (similar to triangulation, but via a different physical mechanism) and can achieve longer range and better performance in ambient light compared to simple triangulation, with modern compact ToF sensor modules commonly integrated as single small packages for embedded and robotics applications.
- [Inference] ToF sensors have become increasingly prevalent in compact robotics and consumer devices relative to older triangulation-based IR modules, given continued cost reduction and miniaturization of ToF sensor ICs, though triangulation sensors remain in use for simple, low-cost applications not requiring ToF-level precision.

### Comparison of IR Sensing Approaches

| Characteristic | Reflective Intensity | Triangulation | Time-of-Flight |
| --- | --- | --- | --- |
| Distance accuracy | Poor (confounded with reflectivity) | Moderate-good | Good |
| Reflectivity independence | No | Largely yes | Largely yes |
| Typical range | Very short (cm) | Short-medium (cm to ~1m) | Short-medium-long (cm to several m) |
| Output type | Binary/analog intensity | Analog or digital distance | Digital distance |
| Relative cost | Lowest | Moderate | Moderate |

### Comparison to Other Proximity/Ranging Technologies

**Key Points**

- Compared to ultrasonic ranging, IR-based methods (particularly triangulation and ToF) generally offer narrower beam divergence and correspondingly finer spatial/angular resolution, but are more susceptible to interference from ambient IR sources (direct sunlight is a common practical limitation) and can be confounded by transparent, highly specular, or very dark/IR-absorbing target surfaces.
- Compared to capacitive proximity sensing, IR-based sensors typically provide longer standoff sensing distance and, in triangulation/ToF variants, actual distance measurement rather than simple binary presence detection, but require an unobstructed optical path and are affected by target optical properties in ways capacitive sensing is not.

### Application Context in Robotics & Automation

**Example**

A small mobile robot uses an array of reflective intensity-based IR sensors around its perimeter for simple, low-cost obstacle detection at short range, sufficient for basic collision avoidance behaviors, while a forward-facing compact ToF IR sensor module provides more precise distance measurement to the nearest obstacle directly ahead for speed-modulation and stopping-distance calculations as the robot approaches walls or objects—illustrating a common practical pattern of combining a low-cost binary sensing tier with a higher-precision ranging sensor for different behavioral functions on the same platform.

**Key Points**

- Standard applications: short-range object presence detection, line-following (differential reflectivity sensing), edge/cliff detection in mobile robots (detecting the absence of expected floor reflection), compact distance measurement in space-constrained robotic end-effectors, and ambient light-tolerant close-range ranging in consumer and industrial devices.
- Reflective intensity sensors remain widely used where only binary presence/absence detection is needed and cost is a primary constraint, while triangulation and ToF variants are selected when actual distance measurement accuracy is required.

**Related Topics**

- Ultrasonic Ranging Sensors
- Capacitive Proximity Sensors
- LiDAR Sensing Principles
- Photoelectric (Optical) Proximity Sensors
- Mobile Robot Obstacle Avoidance Architectures
- Line-Following Sensor Design
- Sensor Fusion for Multi-Modal Distance Perception