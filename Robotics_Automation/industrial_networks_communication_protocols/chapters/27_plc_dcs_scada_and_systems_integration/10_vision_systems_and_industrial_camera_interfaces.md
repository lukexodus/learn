## Vision Systems and Industrial Camera Interfaces


### Introduction and Scope

An industrial **machine vision system** acquires images of a product or process, analyzes them with software, and returns a decision or measurement to the automation system. Typical tasks include presence/absence checks, dimensional gauging, code reading, surface inspection, robot guidance, and assembly verification. In a plant, the vision system is an intelligent sensor that sits between the physical process and the control hierarchy:

- A **PLC** (Programmable Logic Controller) sequences the machine, generates triggers, and consumes pass/fail or coordinate results.
- A **DCS** (Distributed Control System) may receive quality results as part of batch or continuous process records.
- **SCADA** (Supervisory Control and Data Acquisition), **MES** (Manufacturing Execution System), and historian systems archive results and images for traceability.
- A **robot controller** receives corrected poses for vision-guided motion.

"Camera interface" has two meanings in practice. The **camera-to-host interface** carries image data from the sensor to the processing unit (GigE Vision, USB3 Vision, Camera Link, CoaXPress). The **vision-to-automation interface** carries triggers, parameters, and results between the vision system and the PLC, robot, or SCADA (discrete I/O, PROFINET, EtherNet/IP, Modbus TCP, OPC UA, TCP/UDP sockets). A complete integration must address both.

**Key Points**

- Vision integration is a timing problem as much as an imaging problem: the exposure instant, the trigger source, the processing time, and the result delivery latency together determine whether a decision reaches the actuator in time.
- The camera-to-host link must be chosen by bandwidth, cable length, determinism, and cost. The vision-to-automation link must be chosen by latency, data volume, and the PLC platform.
- Hardware triggers give repeatable exposure timing. Software triggers over a network add variable latency.
- Image quality is dominated by optics and lighting. Software cannot reliably recover information that was never captured.
- Result handshakes need the same discipline as any PLC interface: explicit acknowledge, heartbeat, timeouts, and defined behavior on communication loss.
- Interface standards (GenICam, GigE Vision, USB3 Vision, CoaXPress, Camera Link HS, OPC UA Machine Vision) separate the application from vendor-specific hardware.
- All timing, bandwidth, and distance figures are indicative. Actual values depend on camera model, firmware, drivers, network design, and software configuration, so verify them against vendor documentation and by measurement.

---

### System Architecture

A vision system consists of an optical chain, an acquisition chain, a processing platform, and an integration layer.

| Block | Function | Examples |
| --- | --- | --- |
| Illumination | Creates contrast, controls ambient influence | LED ring, bar, backlight, dome, coaxial, structured light, strobe controller |
| Optics | Forms the image on the sensor | Lens, extension tubes, telecentric lens, filters, polarizers |
| Sensor / camera | Converts light to digital data | Area-scan, line-scan, 3D profile, smart camera |
| Acquisition interface | Moves pixels to the host | GigE Vision, USB3 Vision, Camera Link, CoaXPress, MIPI |
| Processing platform | Runs image analysis | Smart camera, embedded vision controller, industrial PC with frame grabber, GPU edge device |
| Integration layer | Exchanges triggers, parameters, and results | Discrete I/O, fieldbus, OPC UA, TCP/UDP, REST/MQTT |
| Storage and analytics | Archives images and results | Image server, historian, MES, quality database |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 500" width="760" height="500" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Vision System Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="500" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Vision System Architecture (svg_diagram)</text>
<rect x="40" y="44" width="680" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="380" y="66" text-anchor="middle" fill="#111111" font-weight="bold">SCADA / MES / Historian / Image Archive</text>
<text x="380" y="84" text-anchor="middle" fill="#111111" font-size="12">OPC UA, MQTT, REST, file/SMB (non real-time)</text>
<rect x="40" y="124" width="320" height="60" rx="6" fill="#e6f4ea" stroke="#2b8a3e" />
<text x="200" y="149" text-anchor="middle" fill="#111111" font-weight="bold">PLC / DCS</text>
<text x="200" y="168" text-anchor="middle" fill="#111111" font-size="12">Trigger generation, sequencing, reject logic</text>
<rect x="400" y="124" width="320" height="60" rx="6" fill="#fff4e5" stroke="#e8590c" />
<text x="560" y="149" text-anchor="middle" fill="#111111" font-weight="bold">Robot Controller / Motion</text>
<text x="560" y="168" text-anchor="middle" fill="#111111" font-size="12">Vision-guided poses, encoder source</text>
<line x1="200" y1="94" x2="200" y2="124" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<line x1="560" y1="94" x2="560" y2="124" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<rect x="40" y="214" width="680" height="40" rx="20" fill="#fff9db" stroke="#f08c00" />
<text x="380" y="231" text-anchor="middle" fill="#111111" font-weight="bold">Automation network</text>
<text x="380" y="247" text-anchor="middle" fill="#111111" font-size="12">PROFINET | EtherNet/IP | Modbus TCP | OPC UA | TCP/UDP sockets | discrete I/O</text>
<line x1="200" y1="184" x2="200" y2="214" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<line x1="560" y1="184" x2="560" y2="214" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<rect x="40" y="284" width="680" height="96" rx="8" fill="#f8f9fa" stroke="#495057" stroke-width="2" />
<text x="60" y="303" fill="#111111" font-weight="bold">Vision Controller / Smart Camera / Edge PC</text>
<rect x="52" y="314" width="150" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="127" y="338" text-anchor="middle" fill="#111111" font-weight="bold">Acquisition</text>
<text x="127" y="356" text-anchor="middle" fill="#111111" font-size="11">Trigger, buffers, ISP</text>
<rect x="222" y="314" width="150" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="297" y="338" text-anchor="middle" fill="#111111" font-weight="bold">Image Processing</text>
<text x="297" y="356" text-anchor="middle" fill="#111111" font-size="11">Rules, CNN, 3D</text>
<rect x="392" y="314" width="150" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="467" y="338" text-anchor="middle" fill="#111111" font-weight="bold">Result Engine</text>
<text x="467" y="356" text-anchor="middle" fill="#111111" font-size="11">Pass/fail, coordinates</text>
<rect x="562" y="314" width="146" height="56" rx="6" fill="#f3e8ff" stroke="#7048e8" />
<text x="635" y="338" text-anchor="middle" fill="#111111" font-weight="bold">Comms Interface</text>
<text x="635" y="356" text-anchor="middle" fill="#111111" font-size="11">Fieldbus, sockets</text>
<line x1="380" y1="254" x2="380" y2="284" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<rect x="40" y="414" width="150" height="40" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="115" y="438" text-anchor="middle" fill="#111111">Camera + Lens</text>
<rect x="215" y="414" width="150" height="40" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="290" y="438" text-anchor="middle" fill="#111111">Lighting / Strobe</text>
<rect x="390" y="414" width="150" height="40" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="465" y="438" text-anchor="middle" fill="#111111">Trigger Sensor</text>
<rect x="565" y="414" width="155" height="40" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="642" y="438" text-anchor="middle" fill="#111111">Encoder / Product</text>
<line x1="115" y1="380" x2="115" y2="414" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<line x1="290" y1="380" x2="290" y2="414" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<line x1="465" y1="380" x2="465" y2="414" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<line x1="642" y1="380" x2="642" y2="414" stroke="#444444" stroke-width="2" marker-end="url(#varr)" />
<text x="380" y="480" text-anchor="middle" fill="#333333" font-size="11">Hardwired trigger and reject signals typically run in parallel with the network for deterministic timing.</text>
</svg>

---

### Imaging Fundamentals

#### Sensor Technologies

| Sensor Type | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| CMOS global shutter | All pixels exposed simultaneously | Moving objects without distortion | Slightly higher noise and cost than rolling shutter [varies by model] |
| CMOS rolling shutter | Rows exposed sequentially | Low cost, high sensitivity | Skew and distortion on fast-moving objects, flash timing constraints |
| CCD | Charge transferred to a common readout | Mature, uniform response | Largely superseded by CMOS in new industrial designs |
| Line-scan | Single or few rows, image built by relative motion | Very high resolution on continuous webs and conveyors | Requires encoder-synchronized motion and strong lighting |
| 3D profile / laser triangulation | Laser line viewed at an angle | Height and shape measurement | Occlusion and reflective-surface issues |
| Time-of-flight / stereo / structured light | Distance from timing, disparity, or pattern deformation | Depth maps for bin picking and volume | Resolution and accuracy vary by method and surface |
| Hyperspectral / SWIR / thermal | Wavelengths beyond visible | Material sorting, moisture, temperature | Specialized optics and cost |

#### Resolution, Field of View, and Pixel Size

The required sensor resolution follows from the field of view (FOV) and the smallest feature to detect. A rule of thumb is to cover the smallest feature with at least 3 to 4 pixels for reliable detection and more for measurement [Inference: practical guidance, not a standard].

$$N_{pix} = \frac{FOV}{\Delta_{min}} \times k$$

where $\Delta_{min}$ is the smallest feature size and $k$ is the pixels per feature (commonly 3 to 4 for detection).

**Example**

To inspect a 120 mm wide part for defects of 0.2 mm using $k = 4$:

$$N_{pix} = \frac{120}{0.2} \times 4 = 2400\ \text{pixels}$$

A sensor with at least 2400 pixels across the 120 mm dimension is required. A 5 MP camera (2448 × 2048) just meets this and offers no margin, so a larger sensor or a smaller FOV is advisable.

The **pixel size on the object** (spatial resolution) is:

$$\text{object pixel size} = \frac{FOV}{N_{pix,sensor}}$$

#### Optics

For a thin lens, the magnification and the working distance relate as follows:

$$m = \frac{h'}{h} = \frac{f}{WD - f}, \qquad \frac{1}{f} = \frac{1}{WD} + \frac{1}{s'}$$

where $m$ is magnification, $h'$ is the image (sensor) size, $h$ is the object size, $f$ is focal length, $WD$ is the working distance from the lens to the object, and $s'$ is the image distance.

A practical form to select a focal length:

$$f \approx \frac{WD \cdot w_{sensor}}{FOV + w_{sensor}}$$

where $w_{sensor}$ is the sensor width. This approximation applies for a simple lens at moderate magnification.

**Example**

For a sensor width of 8.8 mm (a 2/3 inch format), a required FOV of 120 mm, and a working distance of 400 mm:

$$f \approx \frac{400 \times 8.8}{120 + 8.8} = \frac{3520}{128.8} \approx 27.3\ \text{mm}$$

A standard 25 mm lens is the nearest choice and gives a slightly larger FOV (about 130 mm, depending on the actual working distance).

**Depth of field and aperture.** Closing the aperture (larger f-number $N$) increases depth of field but reduces light and increases diffraction blur. Diffraction limits the usable aperture as pixels get smaller. The approximate Airy disk diameter is:

$$d_{Airy} \approx 2.44\,\lambda\,N$$

For $\lambda = 550$ nm and $N = 8$, $d_{Airy} \approx 10.7\ \mu m$, which exceeds the pixel size of many modern sensors (2 to 5 µm). Choose the aperture as a compromise between depth of field, light, and resolution.

**Telecentric lenses** have constant magnification over a depth range and minimal perspective error, which makes them the preferred choice for gauging and measurement.

**Lens mounts and sensor compatibility.** Common industrial mounts are C-mount, CS-mount, and F-mount. Match the lens image circle to the sensor diagonal so the corners are not vignetted.

#### Lighting

Lighting creates contrast, and it is the most effective lever for reliable inspection.

| Technique | Arrangement | Typical Use |
| --- | --- | --- |
| Bright-field front light | Light directed at the part from the camera side | General inspection, presence |
| Dark-field | Low-angle light, only scattered light reaches the lens | Scratches, engraved text, surface defects |
| Backlight | Light behind the part | Silhouette gauging, hole detection |
| Coaxial / diffuse axial | Light through a beam splitter along the optical axis | Flat reflective surfaces, print on shiny parts |
| Dome / cloudy-day | Diffuse hemispherical illumination | Curved or glossy parts, uniform lighting |
| Structured light | Projected line or pattern | 3D shape, height |
| Polarized light | Crossed polarizers on light and lens | Remove glare from shiny surfaces |
| Strobe | Short, intense pulses | Freeze motion, overpower ambient light |

- **Wavelength choice:** match the LED color to the target. A red light on a red part reduces contrast, while a complementary color increases it. Infrared light reduces sensitivity to visible ambient light.
- **Ambient light control:** shrouds, filters (band-pass), and strobing reduce the influence of factory lighting and sunlight.
- **Strobe sizing:** LED strobes can be overdriven for short pulses, but they must stay within the manufacturer's duty-cycle and thermal limits.

#### Exposure and Motion Blur

Motion blur in the image, in pixels, is:

$$B_{pix} = \frac{v \cdot t_{exp}}{\text{object pixel size}}$$

where $v$ is the object speed and $t_{exp}$ is the exposure time (or strobe pulse width).

**Example**

A conveyor at $v = 0.5$ m/s with an object pixel size of 0.1 mm and a requirement of at most 0.5 pixel blur:

$$t_{exp} \le \frac{0.5 \times 0.1\ \text{mm}}{500\ \text{mm/s}} = 100\ \mu s$$

An exposure of 100 µs or less is required, which usually calls for strobed lighting or a high-power continuous source plus a global-shutter sensor.

---

### Camera-to-Host Interfaces

#### Interface Comparison

| Interface | Standard | Typical Max Throughput (indicative) | Typical Max Cable Length (indicative) | Power over Cable | Determinism / Notes |
| --- | --- | --- | --- | --- | --- |
| GigE Vision (1 GbE) | GigE Vision, GenICam | ~115 MB/s payload (~0.9 Gbit/s) | 100 m copper | PoE option | Packet-based over UDP, uses standard NICs and switches |
| GigE Vision (2.5/5/10 GbE) | GigE Vision | ~290 / 580 / 1150 MB/s | 100 m copper (varies by cable category), longer on fiber | PoE option on lower rates | Needs suitable NICs, cables, and switches |
| USB3 Vision | USB3 Vision, GenICam | ~380–400 MB/s (USB 3.0) | ~3–5 m passive, longer with active or fiber extension | Yes (bus power) | Simple plug-and-play, host controller dependent |
| Camera Link (Base/Full/80-bit) | Camera Link | ~255 / 680 / 850 MB/s | ~10 m (decreases at higher rate) | PoCL option | Dedicated frame grabber, very low latency, jitter-free trigger |
| Camera Link HS | Camera Link HS | Up to several GB/s depending on lanes | Copper ~15 m, fiber longer | No | High speed, frame grabber required |
| CoaXPress (CXP-6 / CXP-12 / CXP-12 multi-link) | CoaXPress | 0.6 / 1.2 GB/s per link, scalable with links | ~100 m at CXP-6, shorter at CXP-12 [cable dependent] | PoCXP option | Frame grabber required, trigger and power over coax |
| MIPI CSI-2 | MIPI Alliance | Several Gbit/s | A few centimetres to short flex cables | Board level | Embedded vision, not a general plant interface |
| FireWire (IEEE 1394) | IIDC | Legacy | Legacy | Yes | Largely obsolete for new designs |

Figures are typical published capabilities. Real throughput depends on protocol overhead, packet size, host performance, and cable quality.

#### Choosing an Interface

| Requirement | Suggested Interface |
| --- | --- |
| Long cable runs (up to 100 m), multiple cameras on a network | GigE Vision |
| Short run, high bandwidth, low cost, desktop or inspection station | USB3 Vision |
| Very high bandwidth, hard real-time trigger, long runs with coax | CoaXPress |
| Legacy line-scan or very low latency with a frame grabber | Camera Link or Camera Link HS |
| Embedded or board-level product integration | MIPI CSI-2 |
| Single-cable power and data in a plant | GigE with PoE, USB3 with bus power, CoaXPress with PoCXP |

#### Bandwidth Calculation

The required camera data rate is:

$$R = W \times H \times \frac{b}{8} \times f_{fps}$$

where $W$ and $H$ are the image width and height in pixels, $b$ is the bits per pixel (for example 8 for Mono8, 24 for RGB8, 12 for Mono12 packed), and $f_{fps}$ is the frame rate.

**Example**

A 5 MP monochrome camera (2448 × 2048, 8 bit) at 60 fps:

$$R = 2448 \times 2048 \times 1 \times 60 \approx 300.8\ \text{MB/s}$$

This exceeds 1 GbE (about 115 MB/s) and is close to the limit of USB3 (about 380 MB/s in practice). Options are a 5 GbE or 10 GbE link, USB3, reducing the frame rate or region of interest (ROI), or using binning or decimation.

The maximum frame rate on a given link is:

$$f_{max} = \frac{R_{link,eff}}{W \times H \times b/8}$$

For 1 GbE with $R_{link,eff} \approx 115$ MB/s, the same camera reaches about $115/5.01 \approx 23$ fps.

**Multi-camera sharing.** The total of all cameras' data rates on one link must stay below the effective link rate with margin. Staggering exposure and transmit times, or using separate NIC ports, avoids bursts.

#### GigE Vision Specifics

GigE Vision is built on UDP and defines a **GVCP** (GigE Vision Control Protocol) for device control and a **GVSP** (GigE Vision Streaming Protocol) for image data. The camera exposes a GenICam feature set through an XML description file.

- **Discovery and addressing:** cameras obtain an IP by DHCP, link-local, or a persistent static address. A stable IP plan avoids discovery problems.
- **Packet size and jumbo frames:** larger packets (commonly 8 to 9 kB, called jumbo frames) reduce CPU load and overhead. The NIC, all switches, and the camera must support the configured MTU.
- **Packet delay (inter-packet delay):** spreads the packets of one frame over time to avoid overrunning the switch or NIC buffers when several cameras share an uplink.
- **Packet resend:** lost GVSP packets can be requested again. Persistent resends indicate congestion or a faulty link.
- **Dedicated NIC:** use a separate network adapter for cameras, disable power-saving features, and increase the receive buffers.
- **Multicast and action commands:** GigE Vision supports multicast streaming and **Action Commands** for synchronous software triggering of several cameras. The jitter is typically larger than with hardware triggers [Inference: depends on network and device].
- **IEEE 1588 PTP:** some cameras support time synchronization through PTP for scheduled acquisition [device dependent].
- **Firewall and security:** stream and control ports are dynamic, so add rules for the camera NIC and avoid exposing it to routed networks.

#### USB3 Vision Specifics

- Bulk transfers with a defined protocol. Host controller and driver quality strongly affect reliability, so use controller chipsets recommended by the camera vendor.
- Active or fiber-optic extensions can lengthen the cable but add cost and latency.
- Locking connectors (screw or latch) are recommended for vibration environments.
- USB power management must be disabled to avoid dropouts.

#### CoaXPress and Camera Link HS Specifics

- CoaXPress carries image data, control, trigger, and power on coaxial cable and aggregates multiple links for higher throughput. Frame grabbers manage the high-rate stream and often offer on-board pre-processing and trigger generation.
- The trigger is an **in-band, low-jitter** signal that is typically more deterministic than software triggering over a network.

#### GenICam and Camera Features

**GenICam** (Generic Interface for Cameras, maintained by the EMVA) standardizes how applications control cameras regardless of the interface:

| Component | Purpose |
| --- | --- |
| GenApi | Describes camera features in an XML file and gives a uniform API |
| SFNC (Standard Features Naming Convention) | Standard feature names such as `ExposureTime`, `Gain`, `PixelFormat`, `TriggerMode` |
| GenTL | Transport layer interface between the producer (driver) and the consumer (application) |
| GenCP | Generic control protocol used by USB3 Vision and others |
| GenDC | Container format for complex payloads such as multi-component data [recent addition] |
| PFNC (Pixel Format Naming Convention) | Standard pixel format names |

Typical SFNC features for acquisition control include `AcquisitionMode`, `TriggerSelector`, `TriggerMode`, `TriggerSource`, `TriggerActivation`, `TriggerDelay`, `ExposureMode`, `ExposureTime`, `AcquisitionFrameRate`, and `LineSelector`/`LineMode` for digital I/O.

---

### Triggering and Synchronization

Accurate triggering ensures the camera sees the product at the correct position and with controlled exposure.

#### Trigger Sources

| Trigger Source | Description | Latency / Jitter (indicative) |
| --- | --- | --- |
| Hardware trigger (opto-isolated input) | Photoelectric sensor or PLC output wired to the camera | Microseconds typical; low jitter |
| Hardware trigger on a frame grabber | Trigger distributed through a grabber or CoaXPress link | Sub-microsecond to microseconds |
| Encoder-based trigger | Pulse counter or divider generates a trigger every N counts | Position-based; independent of speed |
| Software trigger over network | A command sent over GigE or USB | Hundreds of microseconds to milliseconds, variable |
| Free-run | Camera acquires continuously | Not synchronized with the part |
| Action command / PTP-scheduled | Network-based synchronized trigger | Depends on hardware support [device dependent] |
| Fieldbus-triggered (PLC output bit through I/O) | PLC sets a bit, vision controller reads it | Bound by PLC scan and I/O update time (milliseconds) |

A trigger on the leading edge of a sensor signal has jitter of $\pm t_{jitter}$. This produces an image-position error of:

$$\Delta x = v \cdot t_{jitter}$$

**Example**

At $v = 1$ m/s and $t_{jitter} = 2$ ms (a PLC fieldbus trigger), $\Delta x = 2$ mm. A hardware trigger with 20 µs jitter gives $\Delta x = 20\ \mu m$. For a measurement that needs better than 0.1 mm position repeatability in the image, the hardware trigger is required.

#### Trigger Chain Timing

The latency from the physical event to the result consists of several terms:

$$T_{total} = T_{sensor} + T_{trig} + T_{exp} + T_{readout} + T_{xfer} + T_{proc} + T_{comm} + T_{act}$$

where the terms are sensor response, trigger propagation, exposure, sensor readout, image transfer, processing, result communication, and actuator response.

The total time must be shorter than the time the product takes to travel from the camera to the decision point (for example a reject ejector):

$$T_{total} < \frac{d_{cam \rightarrow act}}{v}$$

**Example (reject station)**

Camera-to-ejector distance $d = 0.6$ m at $v = 0.5$ m/s gives 1.2 s of available time. The chain contains 0.1 ms exposure, 15 ms readout, 25 ms transfer, 80 ms processing, 10 ms communication (hardware output), and 30 ms actuator delay, in total about 160 ms. This leaves a margin of about 1.04 s. In practice, the reject is **position-tracked**, so the system queues the result and fires the ejector when the encoder position of the part reaches the ejector, rather than relying on fixed delays.

#### Strobe and Flash Control

- **Strobe output.** The camera or controller provides an output that is active during exposure (`ExposureActive` or `StrobeOut`). This lets lighting fire only during exposure.
- **Strobe controllers.** An external controller supplies the high-current pulse for LED overdrive and generates the delay relative to the trigger.
- **Rolling shutter caution.** Flash must be active while all rows are exposed. A global shutter avoids this restriction.
- **Safety.** High-intensity LED and laser sources can have eye-safety implications. Follow IEC 62471 (photobiological safety of lamps) and IEC 60825-1 (lasers) classifications and the manufacturer's guidance.

#### Encoder-Synchronized Line-Scan Acquisition

For a line-scan camera, the line rate must follow the object speed so the pixels are square:

$$f_{line} = \frac{v}{\text{object pixel size}}$$

**Example**

For $v = 2$ m/s and an object pixel size of 0.05 mm:

$$f_{line} = \frac{2000\ \text{mm/s}}{0.05\ \text{mm}} = 40{,}000\ \text{lines/s}$$

At 4096 pixels per line (8 bit), the data rate is $40{,}000 \times 4096 = 163.8$ MB/s. This is above 1 GbE but within USB3, CoaXPress, or Camera Link.

An encoder with $N_{ppr}$ pulses per revolution on a roller of diameter $D$ gives pulses per mm of $N_{ppr}/(\pi D)$. A pulse divider or multiplier in the camera or frame grabber converts the encoder resolution to the required line trigger spacing. Direction detection from quadrature signals prevents image artifacts during reversals.

#### Multi-Camera Synchronization

| Method | Description | Typical Use |
| --- | --- | --- |
| Common hardware trigger | One signal fanned out to all cameras | Most reliable, simple |
| Daisy-chain / trigger distribution | Cameras relay the trigger | Reduces wiring |
| Action commands over GigE | Network-broadcast synchronized trigger | Many cameras without wiring, lower precision |
| PTP time-scheduled acquisition | Cameras share a time base and expose at a scheduled time | Large installations, 3D multi-camera setups |
| Frame grabber synchronization | Grabber distributes trigger and clock | Multi-link high-speed systems |

---

### Processing Platforms

| Platform | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Smart camera | Camera with embedded processor and software | Compact, simple, direct fieldbus I/O | Limited compute and flexibility |
| Vision controller / compact vision system | Dedicated embedded unit with multiple camera ports | Multi-camera, industrial I/O and fieldbus, deterministic | Vendor software ecosystem |
| Industrial PC with frame grabber | General PC with grabber and software | High performance, flexible | Requires IT-grade maintenance, OS patching |
| PC with GigE / USB3 cameras | Standard NICs or USB ports | Low cost, scalable | Driver and OS jitter, CPU load |
| Edge AI device (GPU/NPU/FPGA) | Accelerated inference | Deep-learning inspection, high throughput | Power, thermal design, model lifecycle management |
| Camera with on-sensor or FPGA pre-processing | Early image processing in hardware | Very low latency, reduced bandwidth | Limited algorithm set |
| Cloud / on-premise analytics server | Offline or batch analysis | Scalable training and analytics | Not suited for real-time decisions |

**Selection criteria**

- Deterministic decision time against the process cycle.
- Number of cameras and total data rate.
- Algorithm requirements: classical rule-based tools, deep learning, or 3D processing.
- Environmental ratings: IP67 enclosures, temperature, vibration, and shock.
- Lifecycle, long-term availability, and software license model.
- Integration options: fieldbus interfaces, OPC UA, SDK availability.

---

### Image Processing Pipeline

A typical pipeline for rule-based inspection:

1. **Acquisition:** receive frame with metadata (timestamp, trigger counter, encoder position).
2. **Pre-processing:** flat-field and shading correction, lens distortion correction, noise filtering, contrast adjustment.
3. **Localization:** locate the part or feature with pattern matching, edge detection, blob analysis, or a trained model.
4. **Measurement or classification:** gauge distances, check presence, read codes, or classify defects.
5. **Decision:** compare against tolerances, apply pass/fail logic.
6. **Output:** send results, coordinates, and optionally images to the automation system and archive.

```mermaid
flowchart LR
    A["Trigger"] --> B["Illumination and exposure"]
    B --> C["Sensor readout and transfer"]
    C --> D["Pre-processing"]
    D --> E["Localization"]
    E --> F["Measurement or classification"]
    F --> G["Pass/fail and coordinates"]
    G --> H["Result to PLC or robot"]
    G --> I["Image and data archive"]
```

#### Common Algorithms

| Task | Techniques | Notes |
| --- | --- | --- |
| Part localization | Normalized cross-correlation, geometric (edge-based) pattern matching, feature matching | Geometric matching is robust to lighting changes |
| Edge and gauging | Sub-pixel edge detection, caliper tools | Sub-pixel accuracy commonly 1/10 to 1/20 pixel for good contrast [Inference: depends on SNR and lighting] |
| Blob analysis | Thresholding, connected components, area and shape features | Needs stable contrast |
| Code reading | 1D barcodes, 2D Data Matrix and QR codes | Verification per ISO/IEC 15415 and ISO/IEC 15416 or AIM DPM standards for quality grading |
| OCR / OCV | Template-based or learned recognition | Character verification checks print quality |
| Surface inspection | Statistical, texture, anomaly detection | Deep learning excels at variable defects |
| Deep-learning classification, detection, segmentation | CNNs, object detectors, segmentation networks | Requires training data and validation |
| 3D analysis | Point cloud processing, height maps, registration | Used in bin picking, volume, and flatness |

**Pixel-to-world calibration.** Convert pixel coordinates to physical units with a calibration target (dot grid or checkerboard). The calibration estimates the camera intrinsics (focal length, principal point, distortion) and the pose of the plane relative to the camera. For a planar object at a fixed distance, a simple scale and rotation or a homography maps pixels $(u, v)$ to world coordinates $(X, Y)$:

$$\begin{bmatrix} X' \\ Y' \\ W \end{bmatrix} = H \begin{bmatrix} u \\ v \\ 1 \end{bmatrix}, \qquad X = X'/W,\quad Y = Y'/W$$

where $H$ is a 3 × 3 homography matrix.

**Measurement uncertainty.** A gauging system's accuracy is limited by pixel resolution, lens distortion, calibration error, thermal drift, and lighting repeatability. A **gauge repeatability and reproducibility (GR&R)** study is the usual way to verify that a vision gauge meets a tolerance. A common guideline is that measurement error should be a small fraction of the tolerance (often 10 %) [Inference: industry rule of thumb].

#### Deep Learning in Industrial Vision

- **Strengths:** handles variable appearance, complex textures, and defects that are hard to define with rules.
- **Data needs:** labelled images that represent normal variation and the defect classes. Anomaly-detection approaches need only good samples but may give less specific classification.
- **Validation:** hold out a test set that reflects production conditions, and track precision, recall, and false-reject/false-accept rates per defect class.
- **Deployment:** version the model, record which model produced each result, and plan retraining when the product or lighting changes (model drift).
- **Inference time:** measure on the target hardware with realistic batch size and image resolution. Inference time depends on the network, precision (FP32, FP16, INT8), and accelerator.
- **Explainability and audit:** store the image, the model version, and the confidence score for traceability, especially in regulated industries.

---

### Vision-to-Automation Interfaces

#### Interface Options

| Interface | Direction | Typical Latency (indicative) | Typical Content | Notes |
| --- | --- | --- | --- | --- |
| Discrete I/O (24 V) | Both | Sub-millisecond to a few ms | Trigger in, pass/fail out, ready, busy | Deterministic, minimal data, simple |
| PROFINET | Vision as I/O device | 2–32 ms cyclic | Control/status words, small result blocks | GSDML file, Siemens platforms |
| EtherNet/IP | Vision as adapter | 2–50 ms cyclic (RPI) | Assemblies with result registers | EDS file, Rockwell platforms |
| Modbus TCP | Server or client | 10–100 ms | Register-based results | Universal, no real-time guarantee |
| EtherCAT | Vision as slave (some products) | Sub-millisecond to ms [vendor dependent] | Process data | Less common in vision products |
| TCP/UDP socket (ASCII, binary, XML) | Both | 1–50 ms | Variable-length results, coordinates, strings | Flexible, requires protocol design |
| OPC UA / OPC UA Machine Vision | Server | 10 ms to seconds | Structured data, state, recipe, results | Vendor-neutral model |
| REST / MQTT | Both | 100 ms to seconds | Results, metadata, images by reference | IT/IIoT integration |
| File/FTP/SMB | Vision to server | Seconds | Images and logs | Archive only |
| Serial (RS-232/RS-485) | Both | 10–100 ms | ASCII results | Legacy devices |

#### Typical Signals

| Direction | Signal | Meaning |
| --- | --- | --- |
| PLC → Vision | Trigger | Starts an acquisition and inspection |
| PLC → Vision | Job / recipe number + strobe | Selects the inspection program |
| PLC → Vision | Reset / clear | Clears results and faults |
| PLC → Vision | Heartbeat | Toggling bit that confirms the PLC is alive |
| Vision → PLC | Ready | System can accept a trigger |
| Vision → PLC | Busy | Acquisition and processing in progress |
| Vision → PLC | Result valid / Done | Result data is valid and can be read |
| Vision → PLC | Pass / Fail | Inspection decision |
| Vision → PLC | Fault / Warning | Camera, lighting, or software problem |
| Vision → PLC | Result counter | Increments with each new result for synchronization |
| Vision → PLC | Heartbeat | Confirms the vision system is alive |

#### Handshake Pattern

A robust sequence uses a trigger, a ready/busy indication, and a valid result flag with acknowledgment:

```mermaid
sequenceDiagram
    participant P as PLC
    participant V as Vision System
    P->>V: Trigger = 1 (job number valid)
    V-->>P: Busy = 1, Ready = 0
    V->>V: Acquire, process
    V-->>P: Result data + Result Valid = 1, Busy = 0
    P->>P: Read result data and counter
    P->>V: Result Ack = 1 (or Trigger = 0)
    V-->>P: Result Valid = 0, Ready = 1
```

- **Result counter.** An increasing counter lets the PLC detect a missed or duplicated result.
- **Result with a position tag.** Return the encoder value latched at the trigger or exposure instant, so the PLC can place the result at the correct position in a tracking queue even if the result arrives later.
- **Timeout.** If no valid result arrives within the expected time, the PLC must flag an error and apply a defined safe reaction (for example reject the part or stop the line).
- **Fail-safe default.** On loss of communication or on a camera fault, treat the part as failed or unknown, not as passed.

#### Result Data Design

Choose a fixed, documented structure so the PLC logic stays simple.

| Field | Type | Notes |
| --- | --- | --- |
| ResultCounter | UINT / DINT | Increments per inspection |
| Status | WORD | Bits: valid, pass, fail, timeout, error |
| JobID | INT | Active inspection program |
| X, Y | REAL or scaled DINT | Position in mm or scaled units |
| Angle | REAL or scaled INT | Orientation in degrees |
| Score | REAL or scaled INT | Match or confidence score |
| Measurement[n] | REAL array | Gauged dimensions |
| CodeString | STRING[n] | Decoded code content |
| Timestamp | LTIME or DINT | Acquisition time or encoder count |

- **Data consistency.** Multi-word values (REAL, DINT) must be read atomically. Use a result-valid handshake and read the block only while the valid flag is high.
- **Byte and word order.** Siemens platforms use big-endian, while many cameras and Rockwell platforms use little-endian. Verify by sending the IEEE 754 value 1.0 (`0x3F800000`) and comparing.
- **Scaling.** If the data is carried as integers, document the scale (for example, 0.01 mm per count) and the signed range.
- **String format.** For string results, define the delimiter, encoding (ASCII or UTF-8), maximum length, and termination.

#### OPC UA Machine Vision

The **OPC UA Companion Specification for Machine Vision** (OPC 40100, a joint effort of VDMA and the OPC Foundation) defines a standard information model for vision systems. It covers:

- **Part 1:** common model for the vision system state machine, recipes (configurations), jobs, results, and diagnostics.
- Further parts and extensions address related functions such as the asset-management and the result-transfer concepts [verify current parts and release status on the OPC Foundation site].

Typical elements include a **VisionSystem** object with a state machine (for example Initialized, Ready, Operating, Error), methods such as `SelectModeAsync`, `StartSingleJobAsync`, `StartContinuousAsync`, `StopAsync`, and `ReleaseResultsAsync`, and result objects with metadata such as identifier, timestamp, and the result content. Method and node names should be confirmed against the specification version supported by the device. Using the standard model reduces custom integration work, but support varies across vendors, so check the vendor's declared conformance.

#### Machine Vision Software Interfaces

- **GenICam/GenTL** standardize cameras and drivers.
- **Vendor SDKs** (C, C++, C#, Python, .NET) provide device control and image access.
- **Open-source libraries** such as OpenCV and Halide are widely used for image processing, along with PyTorch and ONNX Runtime for deep learning inference [verify version-specific APIs].
- **Standard camera APIs on Linux** include Video4Linux2 for UVC devices (not usually used for high-end industrial cameras).
- **Platform-independent harvesters** (for example the open-source Harvester for Python) wrap GenTL producers.

---

### Vision-Guided Robotics Integration

A vision system supplies the robot with the position and orientation of a part so the robot can pick, place, or process it. The accuracy of the result depends on calibration, latency, and a clear definition of coordinate frames.

#### Camera Mounting

| Configuration | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed (eye-to-hand) | Camera mounted in the cell, looking at the workspace | Simple, stable calibration, fast | Needs a clear field of view, limited resolution at large areas |
| Robot-mounted (eye-in-hand) | Camera on the robot flange | Flexible view and variable resolution | Calibration relies on robot kinematics, motion blur and cable management |
| Hybrid | Fixed overview and robot-mounted detail | Coarse-to-fine localization | More complex |

#### Calibration

**Intrinsic calibration** determines the lens and sensor parameters (focal length, principal point, distortion coefficients). **Extrinsic or hand-eye calibration** determines the transform between the camera and the robot.

For an **eye-in-hand** setup, hand-eye calibration solves:

$$A\,X = X\,B$$

where $A$ is the relative motion of the robot flange between two poses, $B$ is the relative motion of the camera (derived from the calibration target), and $X$ is the unknown transform from the flange to the camera. Several robot poses with the target in view give an overdetermined system that is solved by established methods.

For an **eye-to-hand** setup, the unknown is the transform from the robot base to the camera:

$$A\,X = Z\,B$$

where $Z$ is the camera pose in the base frame and $X$ the target pose relative to the flange [consult a hand-eye calibration reference for the exact formulation of the chosen method].

The pose of a detected part in the robot base frame is then a product of transforms:

$${}^{B}T_{P} = {}^{B}T_{C}\,{}^{C}T_{P}$$

where $B$ is the robot base, $C$ is the camera, and $P$ is the part. For an eye-in-hand configuration with the flange pose ${}^{B}T_{F}$ at the instant of exposure:

$${}^{B}T_{P} = {}^{B}T_{F}\,{}^{F}T_{C}\,{}^{C}T_{P}$$

**Capture-time pose.** The robot flange pose must be recorded at the exposure instant and not at the result-delivery instant. Use the controller's latched position or a time-stamped pose.

#### Conveyor Tracking

For a moving conveyor, the pick position is corrected with the encoder displacement since image capture:

$$X_{pick}(t) = X_{img} + \Delta E(t)\cdot k_{enc}$$

where $X_{img}$ is the position at the image capture, $\Delta E(t)$ is the encoder count difference since capture, and $k_{enc}$ is the mm per count scale. This removes the dependency on the vision processing latency.

A 15 mm error from 50 ms of latency at 0.3 m/s ($\Delta x = v\,\tau$) is typical when encoder latching is not used.

#### Interface Data for Robot Guidance

| Field | Description |
| --- | --- |
| Pose (X, Y, Z, Rx, Ry, Rz or X, Y, θ) | Position and orientation in the agreed frame |
| Frame ID / Calibration ID | Which calibration was used |
| Part type and score | Which model matched, and its confidence |
| Encoder or time stamp | For tracking and latency correction |
| Grasp candidate index | For bin picking with multiple candidates |
| Reachability / collision flag | Pre-check from the vision or planning software |

Vendor-specific robot interfaces (socket messaging, fieldbus registers, offset instructions) and conventions for units and rotation representations differ, so define and test them explicitly. A pose of Euler angles in one system may map to a quaternion or rotation vector in another.

**3D vision and bin picking.** Depth sensors and point-cloud processing generate candidate grasps. The system must check collisions, gripper clearance, and robot reachability. Cycle time then includes scanning, planning, and motion, so the vision-to-robot interface needs to return a list of candidates rather than a single pose.

---

### Integration with PLC, DCS, and SCADA

**PLC layer.** The PLC owns the machine sequence. It issues triggers, selects recipes, evaluates results, and handles rejects. It should treat the vision system as a device with a defined state machine, and it should not depend on implicit timing.

**DCS layer.** Vision appears in DCS-controlled processes in applications such as packaging lines, pharmaceutical serialization, glass and film inspection, and web-based processes. A typical pattern is a packaged unit with a standard I/O image or OPC UA connection, with quality results flowing into batch records and alarm handling.

**SCADA and MES layer.** Supervisory systems should consume summarized data, not raw images, in real time:

- Pass/fail counts, reject rates, and defect-category statistics.
- Trends of measurements and drift in gauged values.
- Alarms for camera faults, lighting degradation, or out-of-range scores.
- Recipe/product changeover status.
- Links to stored images for the failed units.

**Image storage and traceability.**

| Storage Strategy | Description | Considerations |
| --- | --- | --- |
| Store all images | Every inspected unit | Large storage demand, simple audit |
| Store failures only | Only rejected or uncertain units | Small footprint, may hinder retraining on "good" data |
| Sample good images | Periodic or random subset | Supports drift analysis and retraining |
| Store with metadata | Image plus result, job, serial number, model version, and time | Enables traceability by serial number or batch |

The storage rate is:

$$S = \frac{W \times H \times b}{8 \times c} \times f_{insp}$$

where $c$ is the compression ratio and $f_{insp}$ is the number of stored images per second.

**Example**

A 5 MP 8-bit image (about 5 MB raw) with JPEG compression of about 5:1 yields about 1 MB per image. At 2 stored images per second over a 16-hour shift (57,600 s), the volume is about 115 GB per day. Retention policy, tiered storage, and lossless versus lossy compression decisions follow from the quality and regulatory requirements.

**Time synchronization.** Use NTP or PTP so vision timestamps, PLC events, and SCADA alarms can be correlated.

**Recipe management.** A recipe typically contains a job (the inspection program), camera settings (exposure, gain), lighting settings, calibration references, and tolerance limits. The PLC or MES selects the recipe by number, and the vision system should confirm the active recipe version in the result data. Changing a recipe can invalidate the validation, so version control and change approval apply.

---

### Standards and Regulations

| Standard / Body | Scope |
| --- | --- |
| GenICam (EMVA) | Camera control and feature naming |
| GigE Vision, USB3 Vision, CoaXPress, Camera Link, Camera Link HS (A3, JIIA) | Camera-to-host transport |
| EMVA 1288 | Method to characterize sensor and camera performance (quantum efficiency, noise, dynamic range) |
| OPC UA for Machine Vision (OPC 40100) | Standard information model for vision systems |
| IEC 61131-3 | PLC programming languages |
| IEC 62471, IEC 60825-1 | Photobiological and laser safety |
| IEC 61000-6-2, IEC 61000-6-4 | EMC immunity and emission for industrial environments |
| IEC 60529 | IP ratings for enclosures |
| ISO/IEC 15415, ISO/IEC 15416, ISO/IEC 29158 (AIM DPM-1-2006 historically) | Barcode and 2D symbol print quality and direct part marking quality |
| ISO 10218, ISO 13849-1, IEC 62061 | Robot safety and safety-related control systems |
| IEC 62443 | Industrial cybersecurity |
| FDA 21 CFR Part 11, EU GMP Annex 11, GAMP 5 | Electronic records and computerized system validation in regulated industries |

The EMVA 1288 parameters, such as signal-to-noise ratio (SNR), allow different cameras to be compared on a common basis:

$$SNR = \frac{\mu_y - \mu_{y.dark}}{\sigma_y}$$

where $\mu_y$ is the mean grey value, $\mu_{y.dark}$ is the mean dark value, and $\sigma_y$ is the temporal standard deviation. The exact EMVA 1288 formulation uses photon-based quantities, so consult the standard for the full model.

**Safety note.** Machine vision is not a safety function unless the specific product is certified as a safety device. Safety-rated vision systems (for example safety camera systems for area monitoring) are designed and certified to IEC 61496 and related standards, and they are distinct from inspection cameras. Never use a standard inspection camera as the sole protection for personnel.

---

### Networking and Infrastructure

**Camera network design (GigE Vision)**

- **Separate networks.** Isolate the camera network from the plant control network, either on a dedicated NIC and switch or on a separate VLAN.
- **Managed switches.** Use industrial-grade managed switches with sufficient buffer memory, non-blocking backplanes, and support for jumbo frames, IGMP snooping (for multicast), and QoS.
- **Link capacity.** Sum the average and peak data rates of all cameras sharing an uplink. If the sum exceeds the link rate, use more ports, link aggregation, or higher-speed uplinks.
- **Cabling.** Use industrial shielded Cat 5e/6 (or better for multi-gigabit) with locking M12 X-coded or screw-lock RJ45 connectors for vibration. Use flex-rated cable for moving applications such as robot-mounted cameras.
- **PoE.** Use PoE (IEEE 802.3af/at/bt) for single-cable power and data where the camera supports it, and verify the power budget of the switch.
- **EMC.** Route camera and network cables away from motor power cables, use shielded cables with proper termination, and follow the equipotential bonding plan.

**Host tuning (Windows and Linux)**

| Setting | Purpose |
| --- | --- |
| Jumbo frames (MTU 9000 or as supported) | Fewer packets, lower CPU load |
| NIC receive buffers and interrupt moderation | Prevent packet loss under burst load |
| Disable power saving on NICs and USB controllers | Avoid dropouts |
| High-performance power plan | Avoid CPU frequency scaling jitter |
| Process priority and CPU affinity | Reduce scheduling jitter for acquisition threads |
| Filter or performance driver from the camera vendor | Bypasses part of the OS network stack to lower CPU load [vendor dependent] |
| Real-time or isolated cores on Linux (for example `isolcpus`, PREEMPT_RT) | Lower latency variance [Inference: improvement depends on configuration] |

**Typical ports and frame types** (defaults; verify in vendor documentation)

| Protocol | Transport |
| --- | --- |
| GigE Vision control (GVCP) | UDP 3956 |
| GigE Vision streaming (GVSP) | Dynamic UDP port negotiated at stream start |
| EtherNet/IP | TCP 44818 (explicit), UDP 2222 (implicit I/O) |
| PROFINET | EtherType 0x8892 (RT), UDP 34962–34964 (acyclic and RPC) |
| Modbus TCP | TCP 502 |
| OPC UA | TCP 4840 (binary) |
| MQTT | TCP 1883 / 8883 (TLS) |
| PTP (IEEE 1588) | UDP 319 / 320, or EtherType 0x88F7 for Layer 2 |

---

### Cybersecurity

Vision systems often run on general-purpose operating systems, expose web or remote-desktop interfaces, and handle sensitive product or recipe data, so they need explicit protection.

- Apply **IEC 62443** zones and conduits. Place cameras and vision controllers in a cell zone and connect them to the plant network through a firewall or DMZ.
- **Disable unused services** (web servers, remote access tools, FTP) and change default credentials on cameras and controllers.
- Use **OPC UA with signing and encryption** and certificate management for supervisory links. Avoid anonymous access.
- **Segment image archives** from control networks. Image servers should accept data from the vision system but not reach back into the control network.
- **Patch management.** Plan operating-system and driver updates with validation, because an update can change timing or break camera drivers. Keep a tested rollback image.
- **Firmware control.** Camera firmware updates can change behavior. Record versions with each validated configuration.
- **Backup and integrity.** Back up recipes, calibrations, and models, and keep checksums to detect unauthorized changes.
- **Physical access.** Restrict access to camera ports, USB ports, and switch ports.
- **Data protection.** Images can contain personal data (for example operators in view) or proprietary product information, so apply the applicable privacy and confidentiality requirements.

---

### Code Examples

#### PLC Side: Vision Inspection Handshake (IEC 61131-3 Structured Text)

This function block triggers an inspection, waits for the result with a timeout, and applies a fail-safe default. Signal names must be mapped to the vision system's real I/O image.

```iecst
FUNCTION_BLOCK FB_VisionInspect
VAR_INPUT
    xExecute     : BOOL;               // Level request; rising edge starts an inspection
    iJobNo       : INT;                // Inspection program / recipe number
    xVsReady     : BOOL;               // From vision: ready for trigger
    xVsBusy      : BOOL;               // From vision: busy
    xVsValid     : BOOL;               // From vision: result data valid
    xVsPass      : BOOL;               // From vision: pass flag
    xVsFault     : BOOL;               // From vision: fault active
    uiVsCounter  : UINT;               // From vision: result counter
    tReadyTO     : TIME := T#1S;       // Max wait for Ready or Busy
    tResultTO    : TIME := T#2S;       // Max wait for result
END_VAR
VAR_OUTPUT
    xTrigger     : BOOL;               // To vision: trigger
    iJobOut      : INT;                // To vision: job number
    xResultAck   : BOOL;               // To vision: result acknowledged
    xBusy        : BOOL;
    xDone        : BOOL;
    xPass        : BOOL;               // Valid only when xDone = TRUE
    xError       : BOOL;
    iErrorId     : INT;                // 1 not ready, 2 busy timeout, 3 result timeout,
                                       // 4 vision fault, 5 duplicate counter, 6 valid release timeout
END_VAR
VAR
    eState       : INT := 0;
    rtExecute    : R_TRIG;
    fbTonReady   : TON;
    fbTonResult  : TON;
    fbTonRelease : TON;
    uiLastCount  : UINT;
END_VAR

rtExecute(CLK := xExecute);
fbTonReady(IN := (eState = 10), PT := tReadyTO);
fbTonResult(IN := (eState = 20), PT := tResultTO);
fbTonRelease(IN := (eState = 30), PT := tReadyTO);

CASE eState OF
    0:  // Idle
        xBusy := FALSE;
        xTrigger := FALSE;
        xResultAck := FALSE;
        IF NOT xExecute THEN
            xDone := FALSE;
            xError := FALSE;
            iErrorId := 0;
            xPass := FALSE;
        END_IF;
        IF rtExecute.Q THEN
            IF xVsReady AND NOT xVsFault AND NOT xVsValid THEN
                iJobOut := iJobNo;           // Job valid before trigger
                uiLastCount := uiVsCounter;  // Remember counter to detect a new result
                xTrigger := TRUE;
                xBusy := TRUE;
                eState := 10;
            ELSE
                xError := TRUE; iErrorId := 1; eState := 90;
            END_IF;
        END_IF;

    10: // Wait for the vision system to accept the trigger (Busy = 1)
        IF xVsBusy THEN
            xTrigger := FALSE;
            eState := 20;
        ELSIF fbTonReady.Q THEN
            xTrigger := FALSE; xError := TRUE; iErrorId := 2; eState := 90;
        END_IF;

    20: // Wait for a valid result
        IF xVsFault THEN
            xError := TRUE; iErrorId := 4; eState := 90;
        ELSIF xVsValid THEN
            IF uiVsCounter <> uiLastCount THEN
                xPass := xVsPass AND NOT xVsFault;   // Read the result while Valid = 1
                xResultAck := TRUE;
                eState := 30;
            ELSE
                xError := TRUE; iErrorId := 5; eState := 90;
            END_IF;
        ELSIF fbTonResult.Q THEN
            xError := TRUE; iErrorId := 3; eState := 90;
        END_IF;

    30: // Wait for the vision system to release Valid after the acknowledge
        IF NOT xVsValid THEN
            xResultAck := FALSE;
            xDone := TRUE;
            xBusy := FALSE;
            eState := 40;
        ELSIF fbTonRelease.Q THEN
            xResultAck := FALSE; xError := TRUE; iErrorId := 6; eState := 90;
        END_IF;

    40: // Done: hold the result until the request is removed
        IF NOT xExecute THEN eState := 0; END_IF;

    90: // Error: fail-safe, the part is not passed
        xBusy := FALSE;
        xTrigger := FALSE;
        xResultAck := FALSE;
        xPass := FALSE;
        IF NOT xExecute THEN eState := 0; END_IF;
END_CASE;
```

**Notes**

- The result is read while `xVsValid` is high, and the acknowledge tells the vision system it may clear the result. Without the acknowledge phase, a slow PLC can miss a short result pulse.
- The result counter check detects stale results. Because a counter that wraps through 65535 → 0 still differs from the last value, the check remains valid across the wrap.
- On any error, `xPass` stays FALSE so the part is treated as failed or unknown. The calling logic must route this to a reject or a manual check.
- A heartbeat monitor outside this block should detect a frozen vision system. Production code also needs a tracking queue keyed by encoder position for moving products.

#### PC Side: GenICam Acquisition with Harvester (Python)

This example uses the open-source **Harvester** library with a GenTL producer file (`.cti`) supplied by the camera vendor. It configures a hardware trigger and grabs one frame. Feature names follow the SFNC standard, but availability and value names vary by camera, so confirm them with the device's feature list. API details depend on the Harvester version [verify with the installed version].

```python
from harvesters.core import Harvester
import numpy as np

CTI_PATH = "/opt/vendor/lib/producer.cti"      # Vendor-supplied GenTL producer


def configure_trigger(node_map, line: str = "Line1") -> None:
    """Configure FrameStart on a hardware input line, rising edge."""
    node_map.TriggerSelector.value = "FrameStart"
    node_map.TriggerMode.value = "On"
    node_map.TriggerSource.value = line
    node_map.TriggerActivation.value = "RisingEdge"


def main() -> None:
    h = Harvester()
    h.add_file(CTI_PATH)
    h.update()                                  # Discover devices
    if not h.device_info_list:
        raise RuntimeError("No camera found")

    ia = h.create(0)                            # First device
    try:
        nm = ia.remote_device.node_map

        nm.PixelFormat.value = "Mono8"
        nm.ExposureAuto.value = "Off"
        nm.ExposureTime.value = 2000.0          # microseconds
        nm.GainAuto.value = "Off"
        configure_trigger(nm, "Line1")

        ia.start()
        try:
            # Blocks until the hardware trigger arrives or timeout (seconds)
            with ia.fetch(timeout=5.0) as buffer:
                comp = buffer.payload.components[0]
                img = comp.data.reshape(comp.height, comp.width).copy()
                print(f"Frame {comp.width}x{comp.height}, "
                      f"mean grey {np.mean(img):.1f}")
        finally:
            ia.stop()
    finally:
        ia.destroy()
        h.reset()


if __name__ == "__main__":
    main()
```

**Output** (illustrative)

```text
Frame 2448x2048, mean grey 94.3
```

**Notes**

- The buffer is copied before leaving the `with` block, because the buffer memory is returned to the producer afterwards.
- A timeout in `fetch` usually means no trigger arrived, the trigger line or polarity is wrong, or the camera is not in the expected trigger mode.
- Production acquisition should run in a dedicated thread with a queue, monitor dropped frames and resends, and apply back-pressure so the processing stage cannot starve acquisition.

#### PC Side: Result Server over TCP (Python)

This example represents a simple vision application that returns coordinates to a PLC or robot over TCP. The protocol uses a fixed ASCII grammar with a counter and an explicit status.

```python
import socket
import threading

HOST, PORT = "0.0.0.0", 5000
result_counter = 0
counter_lock = threading.Lock()


def run_inspection(job: int):
    """Placeholder: returns (ok, x_mm, y_mm, angle_deg, score)."""
    return True, 123.456, -45.678, 12.5, 0.97


def handle_client(conn: socket.socket) -> None:
    global result_counter
    conn.settimeout(10.0)                        # Drop silent clients
    buf = b""
    with conn:
        try:
            while True:
                chunk = conn.recv(256)
                if not chunk:
                    return
                buf += chunk
                while b";" in buf:
                    msg, buf = buf.split(b";", 1)
                    text = msg.decode("ascii", errors="replace").strip()
                    # Protocol: "TRIG,<job>;"  ->  "RES,<cnt>,<status>,<x>,<y>,<ang>,<score>;"
                    parts = text.split(",")
                    if len(parts) != 2 or parts[0] != "TRIG" or not parts[1].isdigit():
                        conn.sendall(b"ERR,BAD_FORMAT;")
                        continue
                    job = int(parts[1])
                    ok, x, y, ang, score = run_inspection(job)
                    with counter_lock:
                        result_counter += 1
                        cnt = result_counter
                    status = "OK" if ok else "NOK"
                    reply = f"RES,{cnt},{status},{x:.3f},{y:.3f},{ang:.2f},{score:.2f};"
                    conn.sendall(reply.encode("ascii"))
        except socket.timeout:
            return


def main() -> None:
    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((HOST, PORT))
    srv.listen(5)
    print(f"Listening on {HOST}:{PORT}")
    while True:
        conn, addr = srv.accept()
        threading.Thread(target=handle_client, args=(conn,), daemon=True).start()


if __name__ == "__main__":
    main()
```

**Notes**

- TCP is a byte stream, so the example frames messages with a terminator (`;`) and accumulates data in a buffer. Reading one `recv` per message is a common defect.
- The receive timeout acts as an application-level watchdog. A real system also needs heartbeat messages in both directions.
- The reply carries a counter and an explicit status, so the client can detect lost or duplicated results. Coordinates must be in a frame and unit agreed with the robot.
- General-purpose operating systems and Python's runtime introduce latency variation, so use this pattern for results that tolerate milliseconds of jitter, and use hardware signals for timing-critical decisions.

---

### Commissioning and Validation Workflow

```mermaid
flowchart TD
    A["Define requirements: defects, tolerances, speed, throughput"] --> B["Feasibility: sample images under candidate lighting"]
    B --> C["Select optics, camera, interface, and platform"]
    C --> D["Mechanical design: mounting, shrouding, cabling"]
    D --> E["Network and I/O design: trigger, fieldbus, addressing"]
    E --> F["Configure camera: exposure, gain, trigger, ROI"]
    F --> G["Calibrate: intrinsic, pixel-to-world, hand-eye"]
    G --> H["Develop and tune inspection jobs"]
    H --> I["Verify PLC and robot interface: handshakes, watchdogs"]
    I --> J["Validate: measurement study, false-accept and false-reject rates"]
    J --> K["Production trial with monitoring and image logging"]
    K --> L["Back up configuration, record versions, and document"]
```

**Step details**

1. **Requirements.** Specify the smallest defect, tolerance, cycle time, product variants, and the allowed rates of false reject and false accept. The cost of each error type differs, so define it up front.
2. **Feasibility.** Collect representative images (including worst-case good parts and marginal defects) under the intended lighting before buying hardware. A feasibility study with real samples prevents most project failures.
3. **Optical design.** Compute the field of view, resolution, working distance, and depth of field. Choose lighting to maximize contrast, and verify with the production part and surface finish.
4. **Interface design.** Calculate the bandwidth, check the cable length, and decide the trigger source and the result path before building.
5. **Calibration.** Use a calibration plate with known geometry, record the calibration ID, and verify with a measured reference part.
6. **Measurement system analysis.** For gauging, run a GR&R study. For pass/fail inspection, use a labelled sample set and compute the confusion matrix (true/false accepts and rejects).
7. **Fault reaction tests.** Disconnect the camera, disable the lights, stop the vision software, and cut the network. Verify that each produces the defined safe response.
8. **Production trial.** Run in shadow mode (results logged but not acted on) before enabling rejects, and review a sample of the decisions with the quality team.
9. **Documentation and version control.** Store the job, camera settings, calibration, model, firmware, and software versions together.

#### Performance Metrics

For classification and inspection, define the metrics from the confusion matrix with TP, FP, TN, and FN counts for the defect class:

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$



$$\text{False reject rate} = \frac{FP}{FP + TN}, \qquad \text{False accept (escape) rate} = \frac{FN}{FN + TP}$$

where "positive" means the system flags a defect.

**Example**

Out of 10,000 parts, 100 are truly defective. The system flags 97 defective parts correctly (TP = 97), misses 3 (FN = 3), and flags 40 good parts as defective (FP = 40), with TN = 9,860.

$$\text{Recall} = \frac{97}{100} = 97\ \%, \qquad \text{False reject rate} = \frac{40}{9900} \approx 0.40\ \%$$

If the product requires escape rates below 1 %, the recall target is met. The false rejects cost throughput, so the decision threshold is tuned with both costs in mind.

**Statistical confidence.** Zero observed escapes in $n$ defective samples do not prove a zero escape rate. With 95 % confidence, the upper bound on the escape rate is approximately $3/n$ (the "rule of three"). Validate with enough defective samples for the confidence the application needs.

---

### Diagnostics and Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| No camera found | IP or subnet mismatch, firewall, wrong NIC, power (PoE) problem, driver or producer not installed | Verify addressing, camera discovery tool, link LEDs, cable, and driver |
| Dropped frames or incomplete images | Network congestion, insufficient bandwidth, small MTU, NIC buffer overflow, CPU load | Enable jumbo frames, adjust inter-packet delay, review resend counters, dedicate a NIC |
| Intermittent disconnects | Cable fatigue or poor connector, EMI, USB power management, power supply droop | Replace with a flex-rated locking cable, check shielding, disable power saving |
| Image too dark or noisy | Exposure or gain too low, lighting degraded, wrong aperture | Check LED output and age, increase light, adjust exposure within blur limit |
| Motion blur | Exposure too long relative to speed | Compute blur in pixels, shorten exposure, use strobe |
| Inconsistent trigger position | Software trigger jitter, sensor noise on the trigger line, trigger debounce | Switch to a hardware trigger, check wiring and shielding, set debounce |
| Inspection results drift over time | Lighting aging, temperature drift, lens contamination, product variation | Add reference targets, periodic checks, clean optics, monitor intensity |
| False rejects increase | Lighting change, dirty optics, product change, model drift | Review rejected images, recalibrate threshold, retrain with new data |
| Consistent offset in robot picks | Hand-eye calibration error, wrong tool center point (TCP), unit or frame mismatch | Verify with a known pose, check calibration ID and units |
| Coordinates jump or mirror | Axis direction or handedness mismatch between camera and robot frames | Validate the sign and rotation convention with test poses |
| Wrong numeric values at the PLC | Byte or word order mismatch, scaling error | Send a known value such as 1.0 and compare |
| Result arrives late | Processing time, network delay, PLC scan, synchronous result handshake | Measure each stage with timestamps, move critical decision to a hardware output |
| Duplicate or missed results | No result counter, trigger faster than processing, handshake race | Add a counter and Busy/Ready gating, check trigger rate against processing time |
| Rolling shutter artifacts | Fast motion with a rolling shutter sensor | Use a global-shutter sensor or a strobe with correct timing |
| Barcode read failures | Poor contrast, glare, insufficient resolution per module, marking quality | Adjust lighting and polarization, verify module size in pixels, grade the code quality |

**Tools**

- Vendor camera viewers and diagnostic tools for feature inspection and stream statistics.
- **Wireshark** with GVCP/GVSP, PROFINET, EtherNet/IP, and Modbus dissectors for protocol analysis, preferably through a TAP or port mirror to avoid disturbing timing.
- An oscilloscope or logic analyzer on trigger, strobe, and exposure-active lines to measure real timing.
- Image-quality targets (grey scale, resolution charts) and a light meter to check illumination uniformity.
- Logs with timestamps at each pipeline stage to locate latency.

Behavior varies by device, firmware, and driver. Confirm settings and limits in the vendor documentation.

---

### Design Checklist and Common Pitfalls

**Selection guide**

| Requirement | Suggested Approach |
| --- | --- |
| Simple presence or code reading at a station | Smart camera with discrete I/O or fieldbus output |
| Multiple cameras with centralized processing | Vision controller or industrial PC with GigE or USB3 cameras |
| Continuous web or fast conveyor | Line-scan camera with encoder-synchronized acquisition and a high-bandwidth interface |
| High-speed, high-resolution, long-distance | CoaXPress or Camera Link HS with a frame grabber |
| Precision gauging | Telecentric optics, backlighting, calibrated system, and a GR&R study |
| Variable or complex defects | Deep-learning inspection on an edge GPU with validated models |
| Vision-guided robotics | Hand-eye calibration, encoder or pose latching at exposure, defined frame conventions |
| Traceability and analytics | OPC UA or MQTT results plus an image archive linked by serial number |

**Design checklist**

- Prove feasibility with real samples and the intended lighting before final design.
- Calculate resolution, FOV, depth of field, exposure, and motion blur.
- Calculate bandwidth for all cameras and verify cable lengths and connector types.
- Use hardware triggers and strobe control for timing-critical applications.
- Define the result structure, units, byte order, counter, and timeouts in an interface specification.
- Include heartbeat and a fail-safe default on communication loss.
- Latch encoder or robot position at exposure for tracking and guidance.
- Segment the camera network and restrict traffic through a firewall.
- Plan image storage, retention, and traceability.
- Version and back up jobs, calibrations, models, firmware, and drivers.
- Validate with measurement system analysis or labelled sample sets, and run a shadow-mode trial.

**Common pitfalls**

- Treating the software as a fix for poor lighting or optics.
- Using a software trigger over a shared network for a timing-critical decision.
- Placing cameras on a shared plant network without bandwidth planning, which causes dropped frames.
- Forgetting jumbo-frame support on one switch in the path.
- Using a rolling-shutter camera on fast-moving objects without correct strobe handling.
- Reading a result without a valid flag or counter, so stale data is used.
- Treating loss of the vision system as a pass.
- Mixing units (mm vs m, degrees vs radians), axis directions, or Euler conventions between the vision system and the robot.
- Calibrating once and not verifying again after a camera, lens, or mount is touched.
- Ignoring lighting aging and lens contamination in long-term operation.
- Deploying a deep-learning model without a production-representative validation set or a retraining plan.
- Overlooking regulatory requirements for electronic records and validation in regulated industries.
- Using a standard inspection camera as a personnel safety device.

---

**Conclusion**

Vision systems integrate optics, lighting, sensor, interface, software, and automation logic into a single decision chain. Reliable systems start with an image that has strong, repeatable contrast, and they use a camera-to-host interface whose bandwidth, cable length, and determinism match the application. They apply hardware triggering and encoder or pose latching wherever timing matters, and they exchange results with the PLC, robot, and SCADA through a documented interface that includes counters, handshakes, timeouts, and a fail-safe default. Calibration, measurement system analysis, cybersecurity, and configuration management turn a working prototype into a system that stays accurate and traceable over its production life.

**Related Topics**

- GenICam, SFNC, and GenTL programming for vendor-neutral camera control
- GigE Vision network tuning: jumbo frames, inter-packet delay, and multi-camera bandwidth planning
- CoaXPress and Camera Link HS frame grabber architecture
- Line-scan imaging and encoder synchronization for web inspection
- Hand-eye calibration methods and vision-guided robot pick-and-place
- 3D vision: laser triangulation, stereo, structured light, and bin picking
- Deep-learning inspection: dataset design, anomaly detection, and model lifecycle management
- OPC UA Companion Specification for Machine Vision in depth
- Lighting design: dark-field, polarization, and strobe controller selection
- Measurement system analysis (GR&R) and metrology for vision gauging
- Barcode and Data Matrix verification (ISO/IEC 15415, AIM DPM)
- Serialization and track-and-trace in pharmaceutical and packaging lines
- Safety-rated vision and area monitoring (IEC 61496)
- Edge computing for vision: GPU/NPU selection and inference optimization