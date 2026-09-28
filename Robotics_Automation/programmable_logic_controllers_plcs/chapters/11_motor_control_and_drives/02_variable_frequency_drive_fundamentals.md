## Variable Frequency Drive Fundamentals


### Overview

A variable frequency drive (VFD), also called an adjustable frequency drive (AFD) or inverter, controls the speed and torque of an AC induction motor by varying the frequency and voltage of the electrical power supplied to it. VFDs have become the dominant method of variable-speed motor control in industrial automation, offering energy savings, reduced mechanical stress, and precise process control unavailable from fixed-speed contactor-based starting.

### The Underlying Principle: Frequency and Motor Speed

The synchronous speed of an AC induction motor is determined by supply frequency and the number of motor poles:

$$N_s = \frac{120 \times f}{P}$$

Where $N_s$ is synchronous speed in RPM, $f$ is supply frequency in Hz, and $P$ is the number of motor poles. A VFD controls motor speed by electronically synthesizing an output frequency different from the fixed line frequency (50 or 60 Hz), rather than by mechanical gearing or winding reconfiguration.

### Volts-per-Hertz (V/Hz) Relationship

Because motor winding impedance is largely inductive and proportional to frequency, reducing frequency without also reducing voltage would cause magnetic saturation and excessive current draw. VFDs therefore maintain a proportional **volts-per-hertz ratio**, reducing output voltage in proportion to reduced frequency to maintain constant magnetic flux in the motor:

$$\frac{V}{f} = \text{constant}$$

This constant V/Hz relationship holds below the motor's rated (base) frequency; above base frequency, voltage cannot increase further (limited by supply/drive rating), so flux — and consequently available torque — decreases as frequency increases beyond base speed, a region referred to as the **field-weakening** or **constant power** region.

```mermaid
flowchart LR
    A[0 Hz] --> B[Base Frequency - e.g. 60Hz]
    B --> C[Above Base Frequency]
    A -->|Constant V/Hz Region| B
    B -->|Constant Power / Field Weakening Region| C
    D[Full Rated Torque Available] -.-> A
    D -.-> B
    E[Reduced Torque Available] -.-> C
```

### Internal Power Conversion Stages

A VFD converts fixed-frequency AC line power into variable-frequency AC output power through three internal stages:

**1. Rectifier (converter) stage:** Converts incoming AC line power to DC using a diode bridge or, in regenerative/active-front-end drives, an IGBT-based active rectifier capable of returning energy to the line.

**2. DC bus (intermediate circuit):** Smooths and stores the rectified DC using capacitors (and often an inductor/choke for additional filtering and harmonic reduction). The DC bus voltage is a critical internal parameter monitored for both undervoltage (line loss/sag) and overvoltage (regenerative braking) fault conditions.

**3. Inverter stage:** Uses power semiconductor switches — predominantly **IGBTs (Insulated Gate Bipolar Transistors)** in modern drives — to synthesize a variable-frequency, variable-voltage AC output waveform from the DC bus using **Pulse Width Modulation (PWM)**.

```mermaid
flowchart LR
    A[3-Phase AC Line Input] --> B[Rectifier: AC to DC]
    B --> C[DC Bus: Filter Capacitors + Choke]
    C --> D[Inverter: IGBTs + PWM Switching]
    D --> E[Variable Frequency / Variable Voltage AC Output to Motor]
```

### Pulse Width Modulation (PWM)

Rather than producing a true sine wave, the inverter stage rapidly switches DC bus voltage on and off at a high **carrier frequency** (typically 2–16 kHz), varying the width of each pulse to approximate a sinusoidal current waveform in the motor windings due to winding inductance smoothing the effective current. Higher carrier (switching) frequencies produce a smoother approximated waveform and quieter audible motor operation but increase switching losses in the drive and can increase electromagnetic interference — a design trade-off configurable on most drives.

### Control Methods

| Control Method | Principle | Characteristics |
| --- | --- | --- |
| Scalar (V/Hz) control | Open-loop; maintains constant V/Hz ratio | Simple, low cost, adequate for variable-torque loads (fans, pumps); poor low-speed torque |
| Sensorless vector control | Estimates motor flux/torque from voltage and current models without a physical feedback device | Improved low-speed torque and dynamic response over scalar control without added feedback hardware |
| Closed-loop vector control (flux vector) | Uses an encoder or resolver for direct speed/position feedback | Highest performance: precise speed regulation, full torque at zero speed, suited to demanding motion applications |
| Direct Torque Control (DTC) | Directly controls motor flux and torque via high-speed calculation, bypassing traditional PWM modulator stage | [Inference] Vendor-specific implementation details and claimed performance advantages vary by manufacturer, so DTC's specific benefits over vector control should be evaluated against the particular drive's published specifications rather than assumed universally superior |

### Key Configuration Parameters

- **Acceleration/deceleration ramp times:** Define how quickly the drive changes output frequency in response to a speed command change, directly affecting mechanical stress and process disturbance.
- **Minimum/maximum frequency limits:** Constrain the allowable output frequency range, often used to avoid mechanical resonance points in the driven equipment.
- **Motor nameplate parameters:** Rated voltage, current, frequency, power, and speed must be entered accurately (or auto-tuned) for the drive's internal motor model to function correctly, particularly for vector control modes.
- **Skip frequencies:** Allow programming narrow frequency bands the drive will not operate continuously within, used to avoid mechanical resonance.
- **Stopping method:** Ramp-to-stop, coast-to-stop, or DC injection braking, selected based on application safety and process requirements.

### PLC Interfacing Methods

**Discrete I/O control:** Simple start/stop/direction commands via digital outputs from the PLC to dedicated drive input terminals, with speed reference provided by a separate analog signal or fixed preset speeds selected via digital inputs.

**Analog speed reference:** A 4–20 mA or 0–10V signal from a PLC analog output sets the drive's speed reference proportionally.

**Fieldbus/network control (Ethernet/IP, Profinet, Modbus TCP/RTU, DeviceNet):** The PLC communicates start/stop, speed reference, and receives status/fault/actual-speed feedback over a digital network connection, reducing wiring and enabling richer diagnostic data exchange (fault codes, motor current, DC bus voltage, drive temperature) than discrete/analog methods allow.

```mermaid
flowchart TD
    A[PLC] -->|Discrete Start/Stop| B[VFD Digital Inputs]
    A -->|Analog Speed Reference 4-20mA| C[VFD Analog Input]
    A -->|Fieldbus: Start/Stop/Speed/Status| D[VFD Network Port]
    B --> E[Motor]
    C --> E
    D --> E
    D -->|Status, Fault Codes, Actual Speed| A
```

### Braking Methods

- **Coast-to-stop:** Inverter output simply stops switching; motor decelerates according to load inertia and friction alone.
- **Ramp-to-stop:** Drive controllably reduces frequency to zero following a programmed deceleration ramp.
- **DC injection braking:** After ramping down, DC current is injected into the stator windings to produce a braking torque and hold the rotor stationary.
- **Dynamic braking (braking resistor):** During deceleration of a high-inertia load, the motor acts as a generator, returning energy to the DC bus; a braking resistor and chopper circuit dissipate this excess energy as heat to prevent DC bus overvoltage trip.
- **Regenerative braking (active front end):** Rather than dissipating braking energy as heat, an active rectifier stage returns the energy to the AC supply line — more complex and costly but improves overall system energy efficiency in applications with frequent braking (e.g., cranes, centrifuges, test stands).

### Harmonics and Line-Side Considerations

The rectifier stage's non-linear current draw injects harmonic distortion back onto the AC supply, which can affect other equipment on the same electrical system and, in aggregate across many drives, contribute to utility-level power quality concerns. Mitigation techniques include:

- **AC line reactors / DC bus chokes:** Passive inductive filtering that reduces harmonic current magnitude.
- **Multi-pulse rectifier designs (12-pulse, 18-pulse):** Use phase-shifted transformer windings to cancel specific harmonic orders.
- **Active front-end (AFE) drives:** Use actively controlled rectification to produce a near-sinusoidal input current draw.

### Motor and Cable Considerations Specific to VFD Operation

- **Reflected wave / voltage overshoot:** Fast IGBT switching edges combined with cable inductance can cause voltage reflections at the motor terminals, particularly with long cable runs, potentially stressing motor winding insulation. Output filters (dV/dt filters, sine wave filters) mitigate this on long cable runs.
- **Motor bearing currents:** High-frequency common-mode voltages from PWM switching can induce circulating currents through motor bearings, causing premature bearing failure (electrical discharge machining/fluting damage) in some installations; shaft grounding rings or insulated bearings are used as mitigation where this risk is identified.
- **"Inverter-duty" rated motors:** Motors intended for VFD operation are often specifically rated with enhanced winding insulation to withstand the voltage stress characteristic of PWM waveforms, as opposed to motors designed only for direct sinusoidal line power.

### Common Fault Conditions

| Fault | Typical Cause |
| --- | --- |
| Overcurrent | Motor overload, short circuit, excessively fast acceleration ramp for the load inertia |
| Overvoltage (DC bus) | Excessive regenerative energy during deceleration without adequate braking capability |
| Undervoltage | Line power sag or loss |
| Overtemperature (drive) | Inadequate cooling/ventilation, ambient temperature exceeding rating, or high carrier frequency setting in a marginal thermal environment |
| Ground fault | Insulation breakdown in motor windings or cabling |
| Motor overload (drive-calculated) | Sustained current draw indicating mechanical overload, calculated via the drive's internal $I^2t$ thermal model |

**Related Topics:**

- Motor Starters, Contactors, and Overloads
- Closed-Loop Vector Control and Encoder Feedback Integration
- Harmonic Mitigation Techniques for VFD Installations
- Fieldbus Communication for Drives (Ethernet/IP, Profinet, Modbus)
- PID Process Control Using VFD Speed Reference Output
- Motor and Cable Selection for Inverter-Duty Applications