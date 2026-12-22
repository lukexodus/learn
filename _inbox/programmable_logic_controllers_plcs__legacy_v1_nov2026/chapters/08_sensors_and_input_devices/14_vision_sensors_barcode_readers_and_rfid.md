## Vision Sensors, Barcode Readers, and RFID


### Overview

Vision sensors, barcode readers, and RFID readers are the **identification and inspection** layer of a PLC system. They give the controller information that discrete and analog sensors cannot: what an item is, whether it is correct, where it is, and what its history is.

| Technology | Primary Question Answered | Typical PLC Use |
| --- | --- | --- |
| Vision sensor / smart camera | Is it present, correct, undamaged, in tolerance, and where is it? | Inspection, gauging, robot guidance, code reading |
| Barcode / 2D code reader | What is this item (read-only optical label)? | Traceability, routing, recipe selection, sorting |
| RFID | What is this item, and what data does it carry (read/write, no line of sight)? | Work-in-process tracking, tool ID, pallet/carrier ID, asset tracking |

All three produce **data**, not just on/off states. Integration therefore requires handshakes, string and structure handling, timing analysis, and plausibility checks, in addition to the wiring knowledge needed for simple sensors.

### Technology Comparison

| Criterion | Vision | Barcode / 2D Code | RFID (HF/LF industrial) | RFID (UHF) |
| --- | --- | --- | --- | --- |
| Line of sight required | Yes | Yes | No | No |
| Data capacity | N/A (derives measurements) | Bytes to a few KB | Bytes to tens of KB | EPC 96 bits typical, plus user memory |
| Rewritable | N/A | No | Yes | Yes (user memory) |
| Typical read distance | mm to meters (optics) | cm to ~1 m (reader dependent) | mm to ~1 m | Up to several meters |
| Multiple items at once | Yes (in field of view) | Yes (imagers) | Limited | Yes (bulk inventory) |
| Tolerates dirt on label | Moderate | Low to moderate (2D error correction helps) | High (tag can be sealed) | High |
| Metal / liquid sensitivity | Reflections, glare | Reflections | Low to moderate (shielded or on-metal tags) | High (detuning, absorption) |
| Tag/label cost per item | None | Very low (print) | Moderate to high | Low to moderate |
| Typical latency | 10 ms to hundreds of ms | 10 to 100 ms | 10 to 100 ms per command [vendor-dependent] | Tens of ms per inventory round |

```mermaid
flowchart TD
    A["Need to identify, verify, or track items?"] --> B{"Need pass/fail on appearance, dimensions, or presence?"}
    B -->|"Yes"| V["Vision sensor or smart camera"]
    B -->|"No, identification only"| C{"Clear line of sight and printable label surface?"}
    C -->|"Yes, read-only data is enough"| D["Barcode or 2D code reader"]
    C -->|"No, or data must be updated in process"| E{"Metal or liquid near the tag?"}
    E -->|"Yes"| F["HF or LF RFID, on-metal tags, FRAM data carriers"]
    E -->|"No, many tags or longer range"| G["UHF RFID"]
    V --> H["Add code reading if identification is also required"]
```

---

### Vision Sensors

#### Vision Sensor, Smart Camera, and PC-Based Systems

| Class | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Vision sensor** | Compact, preconfigured device with a fixed set of tools and a web or wizard-based setup | Fast to deploy, low cost, discrete I/O and fieldbus output | Limited tool flexibility and processing power |
| **Smart camera** | Camera, processor, lighting control, and I/O in one housing, running a configurable vision program | Flexible tools, scripting, multiple jobs (recipes) | Processing limited by embedded hardware |
| **PC-based / embedded vision** | One or more cameras on a PC or industrial controller | Highest performance, many cameras, deep-learning options, 3D | Higher cost and integration effort, OS maintenance |
| **3D sensor** | Laser line profiler, stereo, structured light, or time-of-flight | Height, volume, flatness, bin picking | Cost, occlusion, calibration |

#### System Components

A complete vision station has five elements:

1. **Image sensor**: CMOS (dominant) or CCD. Specified by resolution, pixel size, bit depth, frame rate, and shutter type. **Global shutter** exposes all pixels simultaneously and is preferred for moving parts. **Rolling shutter** exposes line by line and distorts fast motion.
2. **Lens**: Sets field of view (FOV), working distance (WD), depth of field (DOF), and distortion. Telecentric lenses remove perspective error for precision gauging.
3. **Illumination**: Usually the most important design choice. Good lighting makes the feature of interest high contrast so that simple algorithms work reliably.
4. **Processor and software**: Runs the inspection tools and returns results.
5. **Communication and I/O**: Trigger input, strobe output, pass/fail outputs, and industrial Ethernet or serial links to the PLC.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Vision Inspection Station (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">Vision Inspection Station (svg_diagram)</text>
<rect x="270" y="40" width="160" height="40" rx="4" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="350" y="65" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">PLC</text>
<rect x="320" y="110" width="60" height="36" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="350" y="132" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">CAM</text>
<rect x="340" y="146" width="20" height="12" fill="#cfd8e8" stroke="#333" stroke-width="1.2" />
<rect x="328" y="158" width="44" height="5" fill="#f2c94c" stroke="#333" stroke-width="1" />
<polygon points="350,163 300,240 400,240" fill="none" stroke="currentColor" stroke-width="1.2" stroke-dasharray="5,4" />
<rect x="40" y="240" width="620" height="16" fill="#bbbbbb" stroke="#333" stroke-width="1.5" />
<rect x="110" y="212" width="50" height="28" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<rect x="325" y="212" width="50" height="28" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<rect x="520" y="212" width="50" height="28" fill="#e8e8e8" stroke="#333" stroke-width="1.5" />
<rect x="186" y="170" width="28" height="16" rx="2" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="200" y="182" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">PE</text>
<line x1="200" y1="186" x2="200" y2="240" stroke="currentColor" stroke-width="1.2" stroke-dasharray="3,3" />
<rect x="505" y="170" width="80" height="24" rx="3" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<text x="545" y="186" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Ejector</text>
<line x1="545" y1="194" x2="545" y2="206" stroke="currentColor" stroke-width="1.5" />
<polygon points="539,204 551,204 545,212" fill="currentColor" />
<circle cx="70" cy="282" r="12" fill="#f3f3f3" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="270" x2="70" y2="256" stroke="currentColor" stroke-width="1.5" />
<path d="M350 80 L350 110" fill="none" stroke="currentColor" stroke-width="1.2" />
<path d="M270 70 L200 70 L200 170" fill="none" stroke="currentColor" stroke-width="1.2" />
<path d="M430 60 L545 60 L545 170" fill="none" stroke="currentColor" stroke-width="1.2" />
<path d="M58 282 L20 282 L20 50 L270 50" fill="none" stroke="currentColor" stroke-width="1.2" />
<g font-family="sans-serif" font-size="11" fill="currentColor">
<text x="358" y="98">Ethernet / discrete I/O</text>
<text x="388" y="132">Smart camera</text>
<text x="206" y="125">Trigger (DI)</text>
<text x="551" y="120">Reject (DO)</text>
<text x="26" y="160">Encoder to HSC</text>
<text x="180" y="182" text-anchor="end">Photoeye</text>
<text x="312" y="172" text-anchor="end">Strobe light</text>
<text x="350" y="205" text-anchor="middle">FOV</text>
<text x="350" y="274" text-anchor="middle">Conveyor</text>
<text x="70" y="310" text-anchor="middle">Encoder</text>
<text x="350" y="334" text-anchor="middle">Encoder counts track each part from the camera to the ejector;</text>
<text x="350" y="350" text-anchor="middle">the PLC fires the reject when the failed part reaches the ejector.</text>
</g>
</svg>

#### Area Scan and Line Scan

- **Area scan** cameras capture a full 2D image per trigger. They suit discrete parts, presence checks, code reading, and robot guidance.
- **Line scan** cameras capture one line of pixels at a time while the object moves, building an image of arbitrary length. They suit continuous webs, sheets, rolls, and large or cylindrical objects. The line rate must match the transport speed:

$$f_{line} = \frac{v}{s_{along}}$$

where $v$ is surface speed and $s_{along}$ is the desired object-space pixel size along the motion direction.

**Example**: A web moves at 2 m/s (2000 mm/s) and the required resolution along the motion is 0.1 mm per pixel:

$$f_{line} = \frac{2000}{0.1} = 20{,}000\ \text{lines/s}$$

Line scan systems normally take their line trigger from an encoder so that pixel spacing stays constant when the web speed changes.

#### Optics and Resolution

For working distance much larger than focal length, the thin-lens approximation gives:

$$FOV \approx \frac{W_{sensor} \cdot WD}{f}$$

The object-space pixel size (scale) is:

$$s = \frac{FOV}{N_{px}}$$

To detect a feature of size $d_{min}$ reliably, it should span several pixels:

$$s \le \frac{d_{min}}{k}, \qquad k = 3\ \text{to}\ 5$$

Measurement accuracy relies on sub-pixel edge interpolation, but the achievable gauge accuracy is typically a fraction of a pixel and also depends on lens distortion, lighting stability, and calibration [Inference: commonly cited sub-pixel performance is on the order of 0.1 to 0.25 pixel under good conditions; verify against the vendor specification].

Approximate depth of field:

$$DOF \approx \frac{2\,N\,c\,(m+1)}{m^{2}}$$

where $N$ is the lens f-number, $c$ is the acceptable blur circle (often taken as one pixel pitch), and $m = W_{sensor}/FOV$ is the magnification.

**Example**: Inspect a 60 mm wide part for 0.2 mm defects, allowing positional variation so that the FOV width is 80 mm. The sensor is 1280 × 1024 pixels with width 7.2 mm (pixel pitch 5.6 µm), and a standard 25 mm lens is chosen.

- Scale: $s = 80 / 1280 = 0.0625$ mm/pixel
- Defect size in pixels: $0.2 / 0.0625 = 3.2$ pixels, which meets $k \ge 3$
- Working distance: $WD \approx \frac{f \cdot FOV}{W_{sensor}} = \frac{25 \times 80}{7.2} \approx 278$ mm
- Magnification: $m = 7.2/80 = 0.09$
- Depth of field at $N = 5.6$ and $c = 0.0056$ mm: $DOF \approx \frac{2 \times 5.6 \times 0.0056 \times 1.09}{0.0081} \approx 8.4$ mm

Parts whose height varies by more than about 8 mm would need a smaller aperture (more light), a longer-DOF design, or a telecentric lens.

**Motion blur** during exposure:

$$B_{px} = \frac{v \cdot t_{exp}}{s}$$

**Example**: A conveyor moves at 500 mm/s with $s = 0.0625$ mm/pixel. To keep blur at or below 0.5 pixel:

$$t_{exp} \le \frac{0.5 \times 0.0625}{500} = 62.5\ \mu s$$

This is why strobed LED lighting is standard on moving lines: it freezes motion without requiring a very sensitive sensor.

#### Lighting Techniques

| Technique | Setup | Best For | Notes |
| --- | --- | --- | --- |
| Backlight | Light behind the part | Silhouettes, hole presence, edge gauging | Highest contrast for outlines; hides surface detail |
| Bright field (directional front light) | Light at moderate angle | General presence, color, print | Prone to glare on shiny parts |
| Dark field (low angle) | Light at a shallow angle | Scratches, engraving, embossed text, DPM codes | Features scatter light into the lens |
| Diffuse dome | Hemispherical diffuser | Curved, shiny, or textured surfaces | Removes hot spots; needs close working distance |
| Coaxial (on-axis) | Light through a beam splitter along the lens axis | Flat, reflective surfaces | Defects appear dark on a bright background |
| Structured light / laser line | Projected pattern or line | Height, shape, 3D profile | Triangulation geometry limits working range |
| Polarized light | Crossed polarizers | Reduces specular glare on metal, glass, and plastic | Reduces overall intensity |
| Wavelength selection | Red, green, blue, or infrared LEDs and bandpass filters | Color contrast control, ambient-light rejection | Use a filter matched to the LED to suppress plant lighting |

Practical rules: shield the station from ambient and sunlight, use constant-current LED drivers (or well-regulated strobe controllers), and re-check lighting after any change in part finish or LED aging.

#### Vision Tools

| Tool | Function | Typical Output to PLC |
| --- | --- | --- |
| Presence/absence, brightness | Mean intensity or contrast in a region | Pass/fail |
| Pixel count / area | Counts pixels in a gray or color range | Count, pass/fail |
| Blob analysis | Segments connected regions | Count, area, centroid, orientation |
| Edge and caliper | Finds edges along search lines | Distance, width, angle |
| Pattern / geometric matching | Matches a trained model, tolerates rotation and scale | Score, X, Y, angle |
| OCR / OCV | Reads or verifies printed characters | String, pass/fail |
| Color inspection | Compares color in a color space | Color distance, pass/fail |
| Code reading | Decodes 1D and 2D symbols | String, grade |
| Surface defect detection | Finds scratches, stains, voids | Defect count, size |
| Deep-learning classification / anomaly detection | Learns appearance from labeled images | Class, confidence score [requires representative training data; behavior varies by vendor and model] |

A common pattern-matching score is **normalized cross-correlation**:

$$NCC = \frac{\sum (I - \bar{I})(T - \bar{T})}{\sqrt{\sum (I - \bar{I})^{2} \sum (T - \bar{T})^{2}}}$$

where $I$ is the image window, $T$ is the trained template, and bars denote means. The score is insensitive to uniform brightness and contrast changes. Geometric (edge-based) matchers are generally more robust to partial occlusion and nonlinear lighting changes.

#### 2D and 3D Vision

- **2D** vision measures in the image plane. Height and tilt are unobserved, so scale errors arise if the part height varies.
- **Laser triangulation (line profile)**: A laser line is viewed at an angle, and the line's displacement encodes height. The part must move (or the sensor scan) to build a full surface.
- **Stereo and structured light**: Reconstruct depth from disparity or pattern distortion. Used for bin picking and volume measurement.
- **Time-of-flight cameras**: Measure per-pixel distance from light round-trip time. Lower resolution, useful for presence, palletizing, and gross volume.

#### Calibration and Coordinate Systems

Raw measurements are in pixels. Conversion to millimeters uses a calibration target (dot grid or checkerboard) that also corrects lens distortion and perspective. For a simple 2D affine mapping:

$$\begin{bmatrix} x_{mm} \\ y_{mm} \end{bmatrix} = \begin{bmatrix} a & b \\ c & d \end{bmatrix} \begin{bmatrix} x_{px} \\ y_{px} \end{bmatrix} + \begin{bmatrix} t_x \\ t_y \end{bmatrix}$$

For **vision-guided robotics**, a hand-eye calibration determines the transform between the camera frame and the robot base or tool frame. The vision system then sends part poses ($X$, $Y$, rotation) in robot coordinates, and the PLC or robot controller applies them as offsets.

#### Triggering, Timing, and Tracking

Image acquisition must be synchronized with part presence. Common triggering methods:

- **Hardware trigger** from a photoeye or proximity sensor (most deterministic)
- **Encoder-based trigger** (fixed distance interval) for continuous lines
- **Software/fieldbus trigger** from the PLC (adds scan-time jitter)
- **Free-run with presence detection** inside the camera (simplest, lowest determinism)

Total latency from trigger to result:

$$t_{latency} = t_{trig} + t_{exp} + t_{read} + t_{proc} + t_{comm} + t_{scan}$$

where the terms are trigger delay, exposure, sensor readout, processing, communication, and PLC scan/update time.

A time-based reject delay computed from latency is fragile:

$$t_{delay} = \frac{D - v \cdot t_{latency}}{v}$$

where $D$ is the distance from camera to ejector. If the conveyor speed varies, the part reaches the ejector at an unpredictable time. **Encoder-based tracking** is preferred: an *incremental encoder* produces pulses proportional to conveyor travel, and a *high-speed counter (HSC)* accumulates them. The PLC latches the counter at the trigger instant and fires the ejector when the count advances by the camera-to-ejector distance expressed in counts.

**Example**: With $D = 600$ mm, 10 counts per mm (6000 counts), and a latched trigger count of 120,000, the reject for a failed part is due when the counter reaches 126,000, regardless of speed changes.

```mermaid
sequenceDiagram
    participant PE as Photoeye
    participant PLC as PLC
    participant CAM as Smart Camera
    participant LT as Strobe Light
    PE->>PLC: Part detected, latch encoder count
    PLC->>CAM: Trigger pulse
    CAM->>LT: Strobe output during exposure
    CAM->>CAM: Expose, read out, process
    CAM->>PLC: Result valid, Pass/Fail, data
    PLC->>CAM: Clear trigger, acknowledge
    PLC->>PLC: Queue reject target count if failed
```

#### PLC Interface Options

| Interface | Description | Notes |
| --- | --- | --- |
| Discrete I/O | Trigger, Ready, Busy, Pass, Fail, Strobe | Simple and deterministic; no measurement data |
| Industrial Ethernet cyclic I/O | EtherNet/IP, PROFINET, EtherCAT, or Modbus TCP, mapping bits and registers | Standard for result values and job selection |
| TCP/UDP socket or serial ASCII | Result strings and commands | Requires parsing; handle partial and concatenated messages |
| OPC UA | Structured data model, including OPC UA companion specifications for machine vision | Good for MES-level data and recipes |
| GigE Vision / GenICam, USB3 Vision | Camera-to-PC image acquisition standards | For PC-based vision, not direct PLC I/O |
| Image archive (FTP/SMB/HTTP) | Stores failed or all images | Useful for traceability; plan storage and network load |

**Typical data map** [illustrative; actual layout is vendor-specific]:

| Direction | Item | Type |
| --- | --- | --- |
| PLC → Camera | Trigger | BOOL |
| PLC → Camera | Job (recipe) number | INT |
| PLC → Camera | Reset / clear error | BOOL |
| Camera → PLC | Ready, Busy | BOOL |
| Camera → PLC | Result valid (strobed with result data) | BOOL |
| Camera → PLC | Pass / Fail | BOOL |
| Camera → PLC | Error / status code | WORD |
| Camera → PLC | Measured values (width, angle, count) | REAL / DINT |
| Camera → PLC | Part pose X, Y, angle | REAL |
| Camera → PLC | Inspection counter (to detect missed or duplicate results) | DINT |

Include an **inspection counter** or sequence number in the data so the PLC can confirm that each result belongs to the part that was triggered.

#### Structured Text: Inspection Handshake

The function block below issues a trigger, waits for the camera to be ready, waits for a valid result with a timeout, and counts consecutive failures. A timeout is treated as a failed inspection (fail-safe).

```iecst
FUNCTION_BLOCK FB_VisionInspect
VAR_INPUT
    Start         : BOOL;           // Rising edge requests an inspection
    CamReady      : BOOL;           // Camera ready to accept a trigger
    CamBusy       : BOOL;           // Camera acquiring or processing
    ResultValid   : BOOL;           // Result bits are valid
    ResultPass    : BOOL;           // TRUE = pass (valid when ResultValid)
    TriggerPulse  : TIME := T#10ms; // Trigger pulse width
    ReadyTimeout  : TIME := T#2s;
    ResultTimeout : TIME := T#500ms;
    MaxConsecFail : INT  := 5;
    Reset         : BOOL;
END_VAR
VAR_OUTPUT
    Trigger       : BOOL;
    Busy          : BOOL;
    Done          : BOOL;           // One-scan pulse: result available
    Pass          : BOOL;
    Fail          : BOOL;
    Timeout       : BOOL;           // Latched until Reset
    ConsecFails   : INT;
    FailAlarm     : BOOL;           // Latched until Reset
END_VAR
VAR
    State     : INT;                // 0 Idle, 10 WaitReady, 20 Trigger, 30 WaitResult, 40 WaitClear
    rStart    : R_TRIG;
    tonReady  : TON;
    tonPulse  : TON;
    tonResult : TON;
END_VAR

rStart(CLK := Start);
Done := FALSE;

tonReady(IN := (State = 10), PT := ReadyTimeout);
tonPulse(IN := (State = 20), PT := TriggerPulse);
tonResult(IN := (State = 30), PT := ResultTimeout);

IF Reset THEN
    State := 0;
    Trigger := FALSE;
    Busy := FALSE;
    Pass := FALSE;
    Fail := FALSE;
    Timeout := FALSE;
    ConsecFails := 0;
    FailAlarm := FALSE;
END_IF;

CASE State OF
    0: // Idle
        Trigger := FALSE;
        IF rStart.Q AND NOT Timeout THEN
            Pass := FALSE;
            Fail := FALSE;
            Busy := TRUE;
            State := 10;
        END_IF;

    10: // Wait until the camera can accept a trigger
        IF CamReady AND NOT CamBusy THEN
            State := 20;
        ELSIF tonReady.Q THEN
            Timeout := TRUE;
            Busy := FALSE;
            State := 0;
        END_IF;

    20: // Hold the trigger for the configured pulse width
        Trigger := TRUE;
        IF tonPulse.Q THEN
            Trigger := FALSE;
            State := 30;
        END_IF;

    30: // Wait for a valid result
        IF ResultValid THEN
            Pass := ResultPass;
            Fail := NOT ResultPass;
            Done := TRUE;
            IF Fail THEN
                ConsecFails := ConsecFails + 1;
            ELSE
                ConsecFails := 0;
            END_IF;
            IF ConsecFails >= MaxConsecFail THEN
                FailAlarm := TRUE;
            END_IF;
            State := 40;
        ELSIF tonResult.Q THEN
            Timeout := TRUE;
            Fail := TRUE;          // Fail-safe: no result is treated as a failure
            Done := TRUE;
            Busy := FALSE;
            State := 0;
        END_IF;

    40: // Wait for the camera to clear its result-valid flag
        IF NOT ResultValid THEN
            Busy := FALSE;
            State := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

A run of consecutive failures usually indicates a process or station problem (lighting failure, lens dirt, wrong job) rather than bad product, so the alarm output can stop the line or notify maintenance.

#### Structured Text: Encoder-Based Reject Tracking

The block queues a reject target count for each failed part and fires the ejector when the encoder count reaches it. Signed subtraction handles 32-bit counter wrap-around on most platforms.

```iecst
FUNCTION_BLOCK FB_RejectTracker
VAR_INPUT
    EncoderCount   : DINT;            // Free-running HSC value
    TriggerCount   : DINT;            // HSC value latched at the inspection trigger
    RegisterFail   : BOOL;            // Rising edge queues a reject for that part
    DistanceCounts : DINT;            // Camera-to-ejector distance in counts
    PulseTime      : TIME := T#80ms;  // Ejector pulse duration
    Reset          : BOOL;
END_VAR
VAR_OUTPUT
    RejectCmd      : BOOL;
    QueueDepth     : INT;
    Overflow       : BOOL;
END_VAR
VAR
    Queue    : ARRAY[0..15] OF DINT;
    Head     : INT;
    Tail     : INT;
    rReg     : R_TRIG;
    tpEject  : TP;
    Fire     : BOOL;
END_VAR

rReg(CLK := RegisterFail);

IF Reset THEN
    Head := 0;
    Tail := 0;
    QueueDepth := 0;
    Overflow := FALSE;
END_IF;

IF rReg.Q THEN
    IF QueueDepth < 16 THEN
        Queue[Head] := TriggerCount + DistanceCounts;
        Head := (Head + 1) MOD 16;
        QueueDepth := QueueDepth + 1;
    ELSE
        Overflow := TRUE;
    END_IF;
END_IF;

Fire := FALSE;
IF QueueDepth > 0 THEN
    // Signed difference tolerates counter wrap-around
    IF (EncoderCount - Queue[Tail]) >= 0 THEN
        Fire := TRUE;
        Tail := (Tail + 1) MOD 16;
        QueueDepth := QueueDepth - 1;
    END_IF;
END_IF;

tpEject(IN := Fire, PT := PulseTime);
RejectCmd := tpEject.Q;
END_FUNCTION_BLOCK
```

[Behavior note: DINT overflow behavior in arithmetic is platform-dependent. Verify wrap-around handling on the target PLC, or use the platform's counter-difference or modulo functions. Two reject events falling in consecutive scans can merge into a single ejector pulse, so size the pulse and part spacing accordingly. The ejector must also be positioned and timed against part length.]

#### Commissioning Workflow

1. Define the inspection requirement: features, tolerances, defect size, throughput (parts per minute), and acceptable false-reject and false-accept rates.
2. Calculate the FOV, resolution, and exposure time, then select the sensor, lens, and light.
3. Mount rigidly, shield from ambient light, and set working distance and focus.
4. Capture a representative image set, including good parts, marginal parts, and known defects.
5. Calibrate pixels to millimeters if measurements are reported.
6. Configure tools and tolerances, using locator tools first so that inspection regions follow the part.
7. Validate with a statistically meaningful sample, and record false rejects and false accepts.
8. Map I/O, set job numbers for each product variant, and implement the handshake and reject tracking in the PLC.
9. Archive the job and settings, and define a procedure for lens cleaning, light replacement, and revalidation.

#### Vision Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Intermittent false failures | Lighting drift, ambient light, part position variation, dirty lens | Re-check lighting stability, add shielding, widen locator search, clean optics |
| Image blurred | Out of focus, motion blur, vibration | Refocus, shorten exposure or add strobe, stiffen mounting |
| Overexposed highlights on shiny parts | Specular reflection | Use diffuse dome, polarizers, or change light angle |
| Camera misses triggers | Trigger arrives while busy, trigger pulse too short, ready signal ignored | Monitor Ready/Busy, lengthen pulse, add queueing |
| Result belongs to the wrong part | No sequence matching, latency not accounted for | Add inspection counter, use encoder tracking |
| Measurements drift | Thermal movement, lens shift, calibration change | Recalibrate, check mechanical rigidity, use a reference target |
| Slow cycle | Large images, heavy tools, network delays | Reduce ROI, simplify tools, check network utilization |
| Communication drops | Network issues, duplicate IP, cable | Check addressing, switch ports, cable, and device diagnostics |

---

### Barcode Readers

#### Symbologies

A **symbology** defines how characters are encoded in bars or modules.

| Symbology | Type | Character Set | Typical Use |
| --- | --- | --- | --- |
| Code 39 | 1D | Alphanumeric subset | Legacy industrial, automotive labels |
| Code 128 | 1D | Full ASCII, high density | Shipping, logistics, general industrial |
| GS1-128 | 1D | Code 128 with GS1 Application Identifiers | Supply chain labels |
| EAN-13 / UPC-A | 1D | Numeric | Retail point of sale |
| ITF-14 / Interleaved 2 of 5 | 1D | Numeric | Corrugated cartons |
| Data Matrix (ECC 200) | 2D matrix | Full ASCII/binary, up to 3116 numeric digits | Small parts, electronics, DPM, healthcare |
| QR Code | 2D matrix | Numeric, alphanumeric, binary, up to 7089 numeric digits | Consumer scanning, tracking, URLs |
| PDF417 | 2D stacked | Text and binary, up to about 1850 alphanumeric characters | ID documents, shipping |
| Aztec Code | 2D matrix | Full ASCII/binary | Tickets, transport |
| MaxiCode | 2D matrix | Fixed structure | Parcel sorting |

2D codes use **Reed-Solomon error correction**, so they can still decode when part of the symbol is damaged or obscured. QR Code offers four selectable levels (L, M, Q, H) recovering approximately 7%, 15%, 25%, and 30% of codewords.

#### Reader Technologies

| Technology | Principle | Reads | Notes |
| --- | --- | --- | --- |
| Laser scanner | Moving laser beam, single detector | 1D | Long range, high scan rate; sensitive to poor print contrast |
| Linear imager | LED-lit linear sensor | 1D | No moving parts |
| 2D area imager | Image sensor plus decoding software | 1D and 2D | Omnidirectional, multiple codes per image |
| Camera-based fixed-mount reader | Smart camera optimized for code reading | 1D, 2D, DPM | Best for difficult codes, speed, and multi-code reading |
| Omnidirectional tunnel | Multiple imagers around a conveyor | 1D, 2D | Parcel and carton sorting |
| Handheld scanner | Operator-aimed | 1D, 2D | Manual stations, exception handling |

#### Symbol Geometry and Reader Selection

The **X-dimension** is the width of the narrowest bar (1D) or the module size (2D). It determines the required reader resolution:

$$PPM = \frac{X}{s}$$

where $PPM$ is pixels per module (or per narrowest bar) and $s$ is the object-space pixel size. As a rule of thumb, 2D readers need roughly 3 to 4 or more pixels per module for robust decoding, with additional margin for motion, tilt, and low contrast [Inference: exact minimums vary by decoder; verify against the reader datasheet].

The width of a Code 128 symbol with $n$ data characters (excluding start, check, and stop) is:

$$L = (11n + 35)\,X$$

plus a **quiet zone** (blank margin) of at least $10X$ on each side.

**Example (Code 128)**: With $n = 12$ and $X = 0.25$ mm:

- Symbol length: $(11 \times 12 + 35) \times 0.25 = 167 \times 0.25 = 41.75$ mm
- Quiet zones: $2 \times 2.5 = 5$ mm
- Total label width required: 46.75 mm

**Example (Data Matrix on a conveyor)**: A 16 × 16 module Data Matrix with a 1-module quiet zone is 18 modules wide. With $X = 0.4$ mm, the footprint is $18 \times 0.4 = 7.2$ mm. Positional variation of ±10 mm gives a required FOV width of about 27 mm, so a 40 mm FOV is chosen. A 1280-pixel-wide imager then gives $s = 40/1280 = 0.03125$ mm/pixel, so $PPM = 0.4/0.03125 = 12.8$ pixels per module, which is comfortable.

**Dwell time** for a moving code in the FOV:

$$t_{dwell} = \frac{FOV}{v}$$

At $v = 500$ mm/s, $t_{dwell} = 40/500 = 80$ ms. This must exceed the exposure plus decode time for at least one frame, preferably several for redundancy.

**Output** (summary of the example calculations):

| Parameter | Value |
| --- | --- |
| Code 128 total width (12 chars, $X$ = 0.25 mm) | 46.75 mm |
| Data Matrix pixels per module | 12.8 |
| Dwell time in a 40 mm FOV at 500 mm/s | 80 ms |

#### Print Quality and Verification

A **reader** decodes a code. A **verifier** is a calibrated instrument that grades symbol quality against a standard.

- **ISO/IEC 15416** grades linear symbols. **ISO/IEC 15415** grades 2D matrix symbols. Grades run from 4.0 (A) to 0.0 (F), and the overall grade is the lowest of the parameter grades. For 1D, parameters include decode, symbol contrast, minimum reflectance, edge contrast, modulation, defects, and decodability. For 2D they include symbol contrast, modulation, fixed pattern damage, axial non-uniformity, grid non-uniformity, and unused error correction.
- Grades are reported with measurement conditions (for example aperture, wavelength, and lighting angle), because the same symbol can grade differently under different conditions.
- Application standards (such as GS1 specifications) define minimum acceptable grades [verify the governing standard for your application].
- Typical causes of poor grades: low print contrast, bar gain or loss from printer settings, insufficient quiet zone, label wrinkles, and substrate reflectivity.

#### Direct Part Marking (DPM)

DPM puts codes directly on parts by dot peen, laser etching, inkjet, or chemical or electrochemical etching. Because contrast depends on surface finish and marking process, DPM reading typically needs dark-field, dome, or low-angle lighting and image-based readers. Quality guidance is provided by ISO/IEC TR 29158 (AIM DPM-1-2006). Train the reader on samples from production, not on ideal laboratory marks.

#### Check Digits and Structured Data

Many symbologies include a **check digit** for error detection. For GTIN-13 (EAN-13), weights alternate 1, 3, 1, 3, … from the left over the first 12 digits:

$$C = (10 - (S \bmod 10)) \bmod 10, \qquad S = \sum_{i=1}^{12} w_i d_i$$

with $w_i = 1$ for odd positions and $3$ for even positions.

**Example**: For data digits 4 0 0 6 3 8 1 3 3 3 9 3:

$$S = 4 + 0 + 0 + 18 + 3 + 24 + 1 + 9 + 3 + 9 + 9 + 9 = 89$$



$$C = (10 - 9) \bmod 10 = 1$$

The full GTIN-13 is 4006381333931.

**GS1 Application Identifiers (AIs)** prefix data fields in GS1-128 and GS1 Data Matrix. Common AIs: `(01)` GTIN, `(10)` batch/lot, `(17)` expiration date (YYMMDD), `(21)` serial number, `(00)` SSCC (shipping container code). Variable-length fields are terminated by the **FNC1 separator**, delivered as the ASCII Group Separator (0x1D), which is a non-printable character that PLC string parsing must handle explicitly.

Readers can also prepend an **AIM symbology identifier** (ISO/IEC 15424), for example `]C0` for standard Code 128, `]C1` for GS1-128, `]d1` for Data Matrix ECC 200, `]d2` for GS1 Data Matrix, and `]Q1` for QR Code. This lets the PLC verify that the code type matches the expected format.

#### Interfaces and Data Handling

| Interface | Description | Notes |
| --- | --- | --- |
| RS-232 / RS-485 | ASCII string with configurable prefix/suffix (for example STX/ETX or CR/LF) | Match baud rate, parity, and terminators; handle partial messages |
| USB (HID keyboard, CDC virtual COM) | Common for handheld scanners | Keyboard-wedge mode is poor for PLCs; prefer serial or Ethernet |
| Ethernet TCP/IP | Read string over a socket, plus a command port | Plan for reconnects and message framing |
| EtherNet/IP, PROFINET, Modbus TCP | Cyclic data in input/output assemblies | Includes status and handshake bits |
| IO-Link | Process data in the master's I/O image | Simple wiring and parameter replacement |
| Discrete I/O | Trigger, Good Read, No Read outputs | No data content; used for simple routing |

Practical data handling rules:

- Use an **external trigger** (photoeye) or serial software trigger for deterministic reads. Continuous reading needs duplicate filtering.
- Use a **new-data handshake**: either a toggle bit that changes with each read or a read counter, so the PLC does not process the same string twice or miss one.
- Configure a defined **No Read** string or status bit, and treat it as an exception path (divert, hold, or request manual entry).
- Validate **length, character set, check digit, and symbology identifier** before accepting data.
- Strip terminators and non-printable characters deliberately. Be aware that PLC string types have platform-specific maximum lengths and may treat embedded control characters differently.
- Log read results (time, code, read quality grade if available) for traceability.

#### Structured Text: GTIN-13 Validation

Serial and fieldbus data frequently arrives as a byte array, so the function block accepts ASCII codes.

```iecst
FUNCTION_BLOCK FB_Gtin13Check
VAR_INPUT
    Data   : ARRAY[1..13] OF BYTE;   // ASCII codes of received characters
    Length : INT;                    // Number of characters received
END_VAR
VAR_OUTPUT
    Valid     : BOOL;                // Length, digits, and check digit all correct
    CheckCalc : INT;                 // Calculated check digit
    FormatErr : BOOL;                // Wrong length or non-digit character
END_VAR
VAR
    i, d, Sum : INT;
    Digits    : ARRAY[1..13] OF INT;
END_VAR

Valid := FALSE;
FormatErr := (Length <> 13);
Sum := 0;
CheckCalc := 0;

IF NOT FormatErr THEN
    FOR i := 1 TO 13 DO
        d := BYTE_TO_INT(Data[i]) - 48;      // ASCII '0' is 48
        IF (d < 0) OR (d > 9) THEN
            FormatErr := TRUE;
        END_IF;
        Digits[i] := d;
    END_FOR;
END_IF;

IF NOT FormatErr THEN
    FOR i := 1 TO 12 DO
        IF (i MOD 2) = 1 THEN
            Sum := Sum + Digits[i];          // Weight 1
        ELSE
            Sum := Sum + 3 * Digits[i];      // Weight 3
        END_IF;
    END_FOR;
    CheckCalc := (10 - (Sum MOD 10)) MOD 10;
    Valid := (CheckCalc = Digits[13]);
END_IF;
END_FUNCTION_BLOCK
```

**Output**:

| Input String | FormatErr | CheckCalc | Valid |
| --- | --- | --- | --- |
| 4006381333931 | FALSE | 1 | TRUE |
| 4006381333932 | FALSE | 1 | FALSE |
| 40063813339A1 | TRUE | 0 | FALSE |
| 400638133393 (12 chars) | TRUE | 0 | FALSE |

[Behavior note: `BYTE_TO_INT` and string-to-byte handling differ between PLC platforms. Adapt the conversion to the platform's character and string functions.]

#### Barcode Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| Frequent No Read | Poor print quality, low contrast, insufficient quiet zone, wrong reader focus, glare | Verify the symbol grade, adjust angle (a slight tilt avoids specular reflection), check focus |
| Reads wrong data or wrong symbology | Multiple codes in view, misconfigured symbologies | Enable only expected symbologies, use symbology IDs and ROI |
| Reads vary with position or speed | Dwell time too short, motion blur, narrow FOV | Recalculate dwell time, use a faster shutter or strobe, widen FOV |
| Missing or extra characters in PLC | Terminator mismatch, string length limit, control characters | Inspect raw bytes, verify prefix/suffix, handle GS (0x1D) |
| Duplicate reads | Continuous mode, no handshake | Use trigger mode, toggle bit, or duplicate-filter time |
| Reader stops responding after configuration scans | Accidental programming barcodes | Disable or lock configuration-by-barcode; restore a saved configuration |
| DPM code unreliable | Wrong lighting, surface variation | Use dark-field or dome lighting, train on production samples |

---

### RFID

#### Operating Principle

An RFID system consists of a **reader** (with antenna) and a **tag** (transponder) holding a chip and an antenna. The tag is identified or accessed by radio communication, without line of sight.

- **Inductive (near-field) coupling** (LF and HF): The reader antenna is a coil that generates an alternating magnetic field. The tag coil couples to it like a transformer, powers the chip, and communicates back by **load modulation** (switching its load changes the current in the reader coil).
- **Backscatter (far-field) coupling** (UHF and microwave): The reader radiates an electromagnetic wave. The tag harvests power from it and communicates by **modulating its reflection** (backscatter) of the carrier.

The on-axis magnetic field of a circular coil with $N$ turns, current $I$, and radius $a$ at distance $d$ is:

$$H(d) = \frac{N I a^{2}}{2\,(a^{2} + d^{2})^{3/2}}$$

For $d \gg a$, the field falls as $1/d^{3}$, which is why near-field read range is of the same order as the antenna dimensions and falls off sharply beyond it.

The boundary between near field and far field is approximately:

$$r_{nf} = \frac{\lambda}{2\pi}, \qquad \lambda = \frac{c}{f}$$

- At 13.56 MHz, $\lambda \approx 22.1$ m, so $r_{nf} \approx 3.5$ m. Practical HF read distances are well inside the near field.
- At 915 MHz, $\lambda \approx 0.328$ m, so $r_{nf} \approx 5.2$ cm. UHF tags are normally operated in the far field.

#### Frequency Bands

| Band | Frequency | Coupling | Typical Read Range [datasheet-dependent] | Characteristics |
| --- | --- | --- | --- | --- |
| LF | 125 to 134.2 kHz | Inductive | Up to about 10 cm to 50 cm | Tolerates metal and liquid better than UHF; low data rate; animal ID uses 134.2 kHz (ISO 11784/11785) |
| HF | 13.56 MHz | Inductive | Up to about 10 cm (ISO 14443) to about 1 m (ISO 15693) | Most common for industrial identification; well-defined read zone; reasonably tolerant of water |
| UHF | 860 to 960 MHz (EU 865 to 868 MHz, US 902 to 928 MHz) | Backscatter | Up to several meters (passive) | Fast, long range, bulk reading; sensitive to metal and water |
| Microwave | 2.45 GHz | Backscatter / active | Meters to tens of meters (active) | Mostly active tags; line-of-sight effects |

Frequency allocations and power limits are region-specific, so verify local regulations.

#### Tags

| Tag Type | Power Source | Typical Use |
| --- | --- | --- |
| Passive | Harvested from the reader field | Most industrial and logistics applications |
| Semi-passive (battery-assisted) | Battery runs the chip; communication still by backscatter | Sensor tags, longer range |
| Active | Battery runs chip and transmitter | Real-time location, vehicle and container tracking |

**Memory technology** matters in production tracking. **EEPROM** tags have limited write endurance (typically on the order of 10^5 to 10^6 write cycles [vendor-specific]). **FRAM** tags have much higher endurance (on the order of 10^10 or more cycles [vendor-specific]) and fast writes, which suits tags that are updated at every station.

**UHF EPC Gen2 memory banks**:

| Bank | Name | Content |
| --- | --- | --- |
| 00 | Reserved | Kill and access passwords |
| 01 | EPC | Electronic Product Code (commonly 96 bits), protocol control bits |
| 10 | TID | Tag identifier (chip manufacturer and model, often a unique serial) |
| 11 | User | Optional user data |

**Form factors**: labels and inlays, hard tags, tags potted for high temperature or chemical exposure, **on-metal tags** (with a spacer or ferrite layer to prevent detuning), and tags embedded in tools, carriers, and pallets.

#### Standards

| Standard | Scope |
| --- | --- |
| ISO/IEC 18000-2 | LF air interface |
| ISO/IEC 14443 | HF proximity cards (about 10 cm; basis of many contactless cards and NFC) |
| ISO/IEC 15693 | HF vicinity cards (longer range; widely used for industrial tags) |
| ISO/IEC 18000-3 | HF air interface (13.56 MHz) |
| ISO/IEC 18000-63 | UHF Type C (aligned with EPCglobal UHF Class 1 Gen2) |
| EPCglobal Gen2 / Gen2v2 | UHF protocol and EPC data standard (v2 adds authentication and privacy features) |
| ISO 11784 / 11785 | Animal identification (LF) |
| ISO/IEC 18092 | NFC |
| ISO/IEC 29167 series | Air-interface security (crypto suites) |

#### Reader and Antenna Configurations

- **Industrial RFID readers** are designed for selective read/write of individual tags at fixed stations, often with a dedicated command set (Read, Write, Inventory, Lock) accessed through fieldbus function blocks. Antennas may be integrated or external.
- **UHF readers** commonly support multiple antenna ports with multiplexing, and report EPC, TID, RSSI (received signal strength), phase, and timestamps.
- **Antenna polarization**: linear antennas give higher range if the tag aligns with the polarization. Circular polarization tolerates any tag rotation at roughly 3 dB lower gain relative to a matched linear pair.
- **Gating**: the reader is enabled only while the target is in the zone (trigger from a photoeye or PLC), avoiding unintended reads of nearby tags.

#### Anti-Collision

Reading many tags at once requires a collision-avoidance protocol.

- **UHF Gen2** uses a **slotted ALOHA** scheme controlled by a parameter $Q$. The reader announces $2^{Q}$ slots, and each tag picks a random slot. Collisions are resolved in subsequent rounds. The best throughput is obtained when the number of slots is close to the number of tags:

$$Q_{opt} \approx \log_{2}(N)$$

The theoretical maximum efficiency of slotted ALOHA is $1/e \approx 0.368$.

**Example**: For 30 tags in the field, $Q_{opt} = \log_2 30 \approx 4.9$, so $Q = 5$ (32 slots).

- **HF (ISO 15693 and 14443)** use inventory procedures with time slots or binary-tree arbitration.

Industrial applications that need deterministic one-tag reads should prevent more than one tag from entering the zone, for example by spacing carriers or limiting antenna range.

#### Read Range and Environmental Effects

For UHF, the forward link (reader powering the tag) is typically limiting. The free-space maximum range is:

$$d_{max} = \frac{\lambda}{4\pi}\sqrt{\frac{EIRP \cdot G_{tag} \cdot \tau}{P_{th}}}$$

where $EIRP$ is the reader's effective isotropic radiated power, $G_{tag}$ is tag antenna gain, $\tau$ is the power transmission coefficient (impedance match), and $P_{th}$ is the minimum power the tag chip requires.

**Example**: At 915 MHz ($\lambda \approx 0.328$ m), $EIRP = 4$ W, $G_{tag} = 1.64$ (2.15 dBi), $\tau = 0.8$, and $P_{th} = -18$ dBm $\approx 15.8$ µW:

$$d_{max} = \frac{0.328}{4\pi}\sqrt{\frac{4 \times 1.64 \times 0.8}{15.8 \times 10^{-6}}} \approx 0.0261 \times 575 \approx 15\ \text{m}$$

This is an ideal free-space upper bound. Real installations typically achieve a fraction of this because of multipath, detuning by the tagged item, polarization mismatch, and reverse-link limits [Inference: practical ranges are commonly several meters].

Regulatory power limits vary by region (commonly about 2 W ERP in Europe and 4 W EIRP in the United States), so verify local rules.

| Environment | Effect | Mitigation |
| --- | --- | --- |
| Metal near tag | Detuning, reflections, shielded signal | On-metal tags, spacers, ferrite, test with the actual part |
| Water or high-moisture products | Absorbs UHF energy | Use HF/LF, position tag away from product, tune power |
| Metal-in-metal mounting (HF/LF) | Reduced field | Flush-mount versions, shielded tags, non-metal spacers |
| Nearby readers | Interference | Dense-reader modes, frequency hopping, antenna spacing, time-division operation [consult manual] |
| Electrical noise (VFDs, welders) | Reduced sensitivity | Separate cabling, grounding, shielded antenna cable |
| High temperature or chemicals | Tag damage | Select tags rated for the exposure |

#### Dynamic Reading in Motion

For a tag moving through the read zone, the command (read or write) must complete before the tag leaves it:

$$t_{dwell} = \frac{L_{zone}}{v} \ge k \cdot t_{cmd}$$

where $L_{zone}$ is the effective reliable read zone length, $v$ is tag speed, $t_{cmd}$ is command execution time (which grows with the number of bytes and with writes), and $k$ is a safety factor (commonly at least 2 to 3).

**Example**: A 120 mm reliable zone and a speed of 0.5 m/s give $t_{dwell} = 0.12/0.5 = 240$ ms. If a 16-byte read takes about 40 ms [illustrative; vendor-specific timing], then $k = 240/40 = 6$, which is comfortable. A 128-byte write that takes about 300 ms would not fit, so the line would need to stop, slow down, or use a longer zone, or the data written should be minimized.

Where possible, store only an ID on the tag and keep the full record in a database keyed by that ID. This limits tag memory access to a short, fast read.

#### PLC Interface Options

| Interface | Description | Notes |
| --- | --- | --- |
| Fieldbus function blocks (PROFINET Ident profile, EtherNet/IP AOIs, vendor libraries) | Command, status, and data buffers mapped into I/O with vendor-supplied blocks | Preferred for read/write stations; simplifies handshakes |
| IO-Link | Reader as an IO-Link device with process data | Simple wiring, suitable for single-tag stations |
| Ethernet TCP/IP, serial ASCII | Reader-specific command protocol | Needs custom parsing |
| LLRP (Low Level Reader Protocol) | Standard UHF reader control protocol | Typically handled by middleware, not the PLC directly |
| OPC UA, MQTT | Structured data to MES or cloud, including OPC UA companion specifications for automatic identification devices | Suited to IT/OT integration |
| Discrete I/O | Tag present / read OK | Minimal; no data |

**Command interface pattern** [illustrative; actual signals are vendor-specific]:

| Direction | Item | Type |
| --- | --- | --- |
| PLC → Reader | Command request / execute | BOOL |
| PLC → Reader | Command code (Read, Write, Inventory, Lock) | INT/BYTE |
| PLC → Reader | Start address, length | INT |
| PLC → Reader | Write data buffer | BYTE array |
| Reader → PLC | Ready | BOOL |
| Reader → PLC | Done / Error | BOOL |
| Reader → PLC | Error code | WORD |
| Reader → PLC | Tag present, tag ID | BOOL, BYTE array |
| Reader → PLC | Read data buffer | BYTE array |

Hold the command request until the reader reports Done or Error, then drop it and wait for the reader to clear its flags. Check byte and word ordering and buffer sizes for each platform.

#### Tag Data Model

Keep tag contents compact, versioned, and protected against corruption.

| Offset (bytes) | Field | Size | Notes |
| --- | --- | --- | --- |
| 0 | Format version | 1 | Allows future layout changes |
| 1 | Product / carrier ID | 4 | Key into a database |
| 5 | Recipe / variant | 2 | Selects the process program |
| 7 | Station completion flags | 2 | One bit per process step |
| 9 | Last-station timestamp | 4 | Seconds since a defined epoch |
| 13 | Quality flags / counters | 1 | For example rework count |
| 14 | CRC-16 | 2 | Detects corruption |

[Illustrative layout.] Validate the CRC after every read. Write and verify, and design so that an interrupted write cannot leave inconsistent data, for example by writing data first and the CRC or a validity flag last.

#### Structured Text: RFID Command Handshake

This function block runs one read or write command against a reader using a Ready/Done/Error handshake, with a timeout and retries.

```iecst
FUNCTION_BLOCK FB_RfidCommand
VAR_INPUT
    Execute       : BOOL;            // Rising edge starts a command
    CmdCode       : INT;             // Vendor-defined: for example 1 = Read, 2 = Write
    TagAddress    : INT;             // Start address in tag memory
    DataLength    : INT;             // Number of bytes
    ReaderReady   : BOOL;
    ReaderDone    : BOOL;
    ReaderError   : BOOL;
    ReaderErrCode : WORD;
    CmdTimeout    : TIME := T#1s;
    MaxRetries    : INT  := 2;
END_VAR
VAR_OUTPUT
    CmdReq        : BOOL;            // Command request to the reader
    CmdCodeOut    : INT;
    AddressOut    : INT;
    LengthOut     : INT;
    Busy          : BOOL;
    Done          : BOOL;
    Fault         : BOOL;
    ErrCode       : WORD;            // 16#FFFF = PLC-side timeout
    Retries       : INT;
END_VAR
VAR
    State  : INT;                    // 0 Idle, 10 WaitReady, 20 Active, 25 Retry, 30 WaitClear
    rExec  : R_TRIG;
    tonCmd : TON;
END_VAR

rExec(CLK := Execute);
tonCmd(IN := (State = 20), PT := CmdTimeout);

CASE State OF
    0: // Idle
        CmdReq := FALSE;
        IF rExec.Q THEN
            Done := FALSE;
            Fault := FALSE;
            ErrCode := 16#0000;
            Retries := 0;
            CmdCodeOut := CmdCode;
            AddressOut := TagAddress;
            LengthOut := DataLength;
            Busy := TRUE;
            State := 10;
        END_IF;

    10: // Wait until the reader is ready and its flags are clear
        IF ReaderReady AND NOT ReaderDone AND NOT ReaderError THEN
            CmdReq := TRUE;
            State := 20;
        END_IF;

    20: // Command active
        IF ReaderDone THEN
            CmdReq := FALSE;
            Done := TRUE;
            State := 30;
        ELSIF ReaderError OR tonCmd.Q THEN
            CmdReq := FALSE;
            IF ReaderError THEN
                ErrCode := ReaderErrCode;
            ELSE
                ErrCode := 16#FFFF;
            END_IF;
            IF Retries < MaxRetries THEN
                Retries := Retries + 1;
                State := 25;
            ELSE
                Fault := TRUE;
                State := 30;
            END_IF;
        END_IF;

    25: // Drop the request, wait for the reader to clear the error, then retry
        IF NOT ReaderError THEN
            State := 10;
        END_IF;

    30: // Wait until the reader clears Done/Error before accepting a new command
        IF NOT ReaderDone AND NOT ReaderError THEN
            Busy := FALSE;
            State := 0;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

After `Done` goes TRUE for a read command, copy the reader's data buffer into the tag data structure, check the CRC, and only then act on the content. For a write command, perform a read-back verification where the process requires it.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitReady: Execute rising edge
    WaitReady --> Active: Reader ready, request set
    Active --> WaitClear: Reader done
    Active --> Retry: Error or timeout, retries left
    Active --> WaitClear: Error or timeout, no retries left
    Retry --> WaitReady: Reader error cleared
    WaitClear --> Idle: Reader flags cleared
```

#### RFID Commissioning Workflow

1. Select frequency and tag type based on range, metal and liquid exposure, memory size, write frequency, and temperature.
2. Mount a representative tag on the real carrier or product and test read and write behavior before finalizing the design.
3. Position antennas for a consistent, repeatable tag-to-antenna distance and orientation, and keep clear of metal that detunes the field.
4. Set reader power, data rate, antenna gating, and (UHF) session, Q, and filtering to restrict reads to the intended tags.
5. Measure the real read zone by moving a tag through it at line speed.
6. Establish the tag memory layout, add versioning and CRC, and implement read, write, and verify routines with retries.
7. Define exception handling: no tag, unreadable tag, CRC failure, unknown ID, and duplicate ID.
8. Test with all product variants, tag orientations, and neighboring equipment operating, and document the final settings.

#### RFID Troubleshooting

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| No read | Tag outside zone, wrong frequency/standard, power too low, detuned tag | Test with a known good tag, verify standard and antenna type, check power and cable |
| Intermittent read | Marginal range, orientation, metal nearby, speed too high | Re-measure the read zone, use on-metal tags, lower speed or increase dwell |
| Reads neighboring tags | Zone too large, power too high | Reduce power, gate the antenna, add shielding or spacing |
| Write errors or corrupt data | Tag moved during write, low field strength, noise | Increase dwell, verify and retry, move writes to a stationary position |
| CRC failures | Partial writes, tag memory wear, interference | Check write sequence, replace EEPROM tags with FRAM where updated often |
| Range varies by product | Product contents or packaging detuning tags | Retune tag placement and test per product |
| Readers interfere with each other | Overlapping fields or channels | Increase spacing, use dense-reader mode, stagger reading times |
| Reader offline | Network or fieldbus configuration, power, firmware mismatch | Check addressing, device names, diagnostics, and firmware compatibility |

---

### Integration Architecture

```mermaid
flowchart LR
    CAM["Smart camera"] -->|"EtherNet/IP or PROFINET"| PLC["PLC"]
    BCR["Barcode reader"] -->|"Ethernet, serial, or fieldbus"| PLC
    RFID["RFID reader and antenna"] -->|"Fieldbus, IO-Link, or Ethernet"| PLC
    ENC["Encoder"] --> PLC
    PLC --> HMI["HMI / SCADA"]
    PLC -->|"OPC UA, MQTT, or SQL"| MES["MES / traceability database"]
    CAM -. "Images of failures" .-> ARC["Image archive"]
```

Typical traceability flow: the barcode or RFID read identifies the item, the PLC selects the matching vision job or recipe, the vision result and measured data are recorded against the item ID, and the PLC writes the updated status back to the RFID tag or MES record. Time-stamp every event and keep identification, inspection results, and rejection decisions linked by a unique item key.

### Cybersecurity and Data Integrity

- Change default credentials, disable unused services (web servers, FTP, Telnet), and restrict access to a management VLAN or firewall zone.
- Disable or protect configuration-by-barcode on scanners so a printed label cannot reconfigure a reader.
- Treat scanned and tag data as untrusted input: validate length, character set, format, and check digits before using it in logic, recipes, or database queries.
- Use password-protected and locked tag memory where supported. A tag's unique ID alone is not an authentication credential, because many tags can be cloned [for high-security applications, consider tags with cryptographic authentication].
- Log configuration changes, firmware versions, and image or data archives, and back up reader and camera configurations after validation.
- Segment camera image traffic from time-critical control traffic to avoid network congestion.

### Safety and Regulatory Considerations

- **Optical safety**: Barcode scanners and laser line sensors are classified under IEC 60825-1 (typically Class 1 or 2 for scanners). LED illumination is evaluated under IEC 62471. Intense strobed or pulsed lighting can cause discomfort or, in sensitive individuals, trigger photosensitive reactions, so shield and position it away from operators.
- **RF regulations**: RFID equipment must meet local radio regulations on frequency, power, and spectrum access (for example ETSI EN 302 208 in Europe and FCC Part 15 in the United States) [verify current requirements for the deployment region].
- **Functional safety**: Standard vision sensors, barcode readers, and RFID readers are not safety devices. Safety functions such as guard interlocking and presence monitoring require certified devices, for example safety light curtains, certified safety camera systems, or RFID-coded safety switches (IEC 60947-5-3).
- Use fail-safe logic: a missing result, a timeout, or an unreadable code should lead to a safe, defined state (reject, hold, or stop), never to a default "pass".
- Behavior of timing, buffering, and handshakes varies by device model and firmware, so verify against the manufacturer documentation.

**Key Points**

- Vision sensors verify and measure; barcode and RFID identify. Combine them when both identification and inspection are needed.
- Good lighting and correct optics determine vision reliability. Size the resolution so that the smallest feature spans at least 3 to 5 pixels, and keep motion blur below about 0.5 to 1 pixel by using strobed lighting.
- Use hardware triggers and encoder-based tracking for rejects instead of time delays, and match each result to its part with a counter.
- For barcodes, match the reader resolution to the X-dimension, maintain quiet zones, verify symbol quality to ISO/IEC 15415 or 15416, and validate length, symbology, and check digits in the PLC.
- 2D codes use Reed-Solomon error correction and tolerate damage that would defeat 1D codes.
- RFID frequency choice is a trade-off: LF and HF suit selective, metal-tolerant, short-range read/write; UHF suits long-range and bulk reading but is sensitive to metal and water.
- Keep tag data compact, versioned, and protected by a CRC. Use FRAM tags when memory is rewritten often.
- Design handshakes (trigger/ready/done/error, toggle bits, counters) with timeouts, retries, and fail-safe defaults.
- Treat all external identification data as untrusted input and secure the devices on the network.
- None of these devices is a safety device unless it is specifically certified for the safety function.

**Related Topics**

- Machine vision lighting and lens selection in depth
- Deep-learning-based inspection and anomaly detection
- Robot guidance and hand-eye calibration
- 3D vision: laser profiling, structured light, and stereo
- GS1 standards and serialization/traceability regulations
- Barcode and 2D symbol grading and verification practices
- UHF RFID antenna design, portals, and dense-reader environments
- RFID in work-in-process tracking and asset management
- OPC UA companion specifications for machine vision and automatic identification
- IO-Link sensor integration and parameter management
- Industrial network segmentation and OT cybersecurity
- Encoder-based product tracking and high-speed counters
- Functional safety sensing and certified safety camera systems