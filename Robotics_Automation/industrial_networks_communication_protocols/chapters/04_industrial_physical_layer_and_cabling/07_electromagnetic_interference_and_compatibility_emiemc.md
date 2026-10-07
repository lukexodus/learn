## Electromagnetic Interference and Compatibility (EMI/EMC)


### Overview

**Electromagnetic interference (EMI)** is unwanted electrical energy that disturbs the operation of a circuit, device, or communication link. **Electromagnetic compatibility (EMC)** is the ability of equipment to function correctly in its electromagnetic environment without introducing intolerable disturbances into that environment. In industrial networks, EMC determines whether Ethernet frames, fieldbus telegrams, analog loops, and safety signals arrive intact next to variable-frequency drives (VFDs), welders, relays, contactors, switching power supplies, and wireless transmitters.

EMC has two complementary halves:

- **Emissions:** limiting the disturbance a device generates, conducted along cables or radiated through space.
- **Immunity (susceptibility):** ensuring a device keeps operating within specification when exposed to disturbances.

**Key Points**

- Every EMI problem has three elements: a **source** (aggressor), a **coupling path**, and a **victim** (receiver). Removing or weakening any one of the three solves the problem.
- Industrial environments are classified more severely than residential or office environments, so industrial-grade immunity levels (IEC 61000-6-2) are higher, and industrial emission limits (IEC 61000-6-4) are more permissive than for residential equipment.
- Communication links fail gradually: first the error counters rise (CRC, retransmissions), then throughput drops, then links flap, then devices lock up or are damaged. Diagnostic counters are the earliest warning sign.
- Good EMC is mostly designed in through layout, cable selection, shielding, filtering, and segregation. It is rarely fixed cheaply after installation.
- Detailed grounding, shield termination, and bonding methods are closely tied to EMC. This topic covers the EMC framework, and the practices below refer to those methods in summary.

### The Source–Path–Victim Model

(svg_diagram) The chain of interference is shown below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-labelledby="spv">
<title id="spv">EMI Source, Coupling Path, and Victim (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">EMI Source, Coupling Path, and Victim (svg_diagram)</text>

<rect x="30" y="70" width="180" height="130" rx="6" fill="#f5d9d9" stroke="#933" stroke-width="2" />
<text x="120" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#611">Source (aggressor)</text>
<text x="120" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">VFD output edges</text>
<text x="120" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Contactor arcs</text>
<text x="120" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Welders, SMPS</text>
<text x="120" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Radio transmitters</text>

<rect x="300" y="70" width="180" height="130" rx="6" fill="#fff3cd" stroke="#a80" stroke-width="2" />
<text x="390" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#640">Coupling path</text>
<text x="390" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Conducted (shared cable / ground)</text>
<text x="390" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Capacitive (E-field)</text>
<text x="390" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Inductive (H-field)</text>
<text x="390" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Radiated (far field)</text>

<rect x="570" y="70" width="180" height="130" rx="6" fill="#d9e6f5" stroke="#345" stroke-width="2" />
<text x="660" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#123">Victim (receiver)</text>
<text x="660" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Ethernet PHY</text>
<text x="660" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">RS-485 / CAN transceiver</text>
<text x="660" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">Analog input, encoder</text>
<text x="660" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333">PLC CPU, sensors</text>

<line x1="210" y1="135" x2="298" y2="135" stroke="#333" stroke-width="3" />
<polygon points="298,135 288,129 288,141" fill="#333" />
<line x1="480" y1="135" x2="568" y2="135" stroke="#333" stroke-width="3" />
<polygon points="568,135 558,129 558,141" fill="#333" />


<text x="120" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#611">Suppress: filters, snubbers,</text>

<text x="120" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#611">slower edges, shielded output</text>

<text x="390" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#640">Break the path: segregation,</text>

<text x="390" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#640">shielding, bonding, isolation</text>

<text x="660" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#123">Harden: balanced signaling,</text>

<text x="660" y="248" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#123">filters, error detection, fiber</text>

<text x="390" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555">Removing or weakening any one of the three elements reduces the interference.</text>

</svg>

### Electromagnetic Environment

#### Disturbance Types

| Category | Description | Typical Sources | Frequency Range |
| --- | --- | --- | --- |
| **Continuous narrowband** | Sinusoidal or modulated carrier | Radio transmitters, handheld radios, wireless devices | kHz to GHz |
| **Continuous broadband** | Noise-like energy across a wide band | Switching power supplies, VFD switching, brush motors | kHz to hundreds of MHz |
| **Transient (fast)** | Short high-amplitude bursts | Relay and contactor contact bounce, inductive load switching | Nanosecond edges, MHz content |
| **Surge (slow high-energy)** | Microsecond-to-millisecond high-energy pulses | Lightning-induced, power-system switching, capacitor bank switching | Microsecond to millisecond |
| **Electrostatic discharge (ESD)** | Very fast, high-voltage discharge | Personnel, moving materials | Sub-nanosecond rise, wide spectrum |
| **Low-frequency conducted** | Harmonics, voltage dips, interruptions, flicker | Rectifiers, VFDs, arc furnaces, large motor starts | 50/60 Hz to a few kHz |
| **Magnetic field (power frequency)** | Fields around heavy current conductors | Busbars, transformers, high-current cables | 50/60 Hz and harmonics |

#### Key Industrial Sources

- **Variable-frequency drives:** PWM outputs switch at 2–16 kHz (or higher with SiC/GaN devices) with edge rates of several kV/µs, producing broadband common-mode noise from tens of kHz to well above 100 MHz through motor cable capacitance.
- **Switching power supplies:** switching frequency and harmonics from 20 kHz to several MHz.
- **Relays, contactors, and solenoids:** interrupting inductive currents produces arcs and fast transients on contacts. Suppress them with RC snubbers, diodes, or varistors.
- **Welding equipment:** arc-based broadband bursts with high radiated energy.
- **Radio transmitters:** handheld radios, wireless sensor systems, Wi-Fi, cellular, and RFID readers.
- **Electrostatic discharge:** low-humidity environments, plastic and textile handling.
- **Lightning and power-system switching:** surges on power and long data cables.

### Coupling Mechanisms

| Mechanism | Physical Process | Dominant Range | Typical Countermeasures |
| --- | --- | --- | --- |
| **Conductive (common impedance)** | Two circuits share a conductor, so current from one creates a voltage in the other | DC to MHz | Separate returns, mesh bonding, dedicated supplies, filtering |
| **Capacitive (electric field)** | Stray capacitance couples changing voltage into a nearby conductor | kHz to hundreds of MHz | Shielding, distance, balanced circuits |
| **Inductive (magnetic field)** | Changing current in one loop induces voltage in another loop | Power frequency to MHz | Twisted pair, small loop area, distance, ferromagnetic conduit |
| **Radiated (electromagnetic wave)** | Cables and traces act as antennas | Above about 30 MHz for typical cable lengths | Shield, filter, short cables, enclosure |

Capacitive coupling current into a victim conductor is:

$$I_{n} = C_{s}\,\frac{dV}{dt}$$

Inductive coupling voltage into a victim loop is:

$$V_{n} = M\,\frac{dI}{dt}$$

where $C_s$ is the stray capacitance, $M$ is the mutual inductance between the aggressor and the victim loops, $dV/dt$ is the aggressor voltage slew rate, and $dI/dt$ is the aggressor current slew rate. Both grow with the edge rate, which is why faster switching devices worsen EMI even at the same power level.

**Common mode versus differential mode.** A cable pair carries a wanted **differential-mode (DM)** signal between the two conductors. Interference usually appears as **common-mode (CM)** voltage, equal on both conductors relative to ground. A balanced receiver rejects CM noise according to its **common-mode rejection ratio**:

$$CMRR = 20\log_{10}\left(\frac{A_{d}}{A_{cm}}\right)\ \text{dB}$$

Cable and connector imbalance converts CM noise into DM noise, which the receiver cannot reject. The conversion is measured as **longitudinal conversion loss (LCL)** or **transverse conversion loss (TCL)**. Poorly terminated shields, untwisted pair ends, and asymmetric connectors degrade this balance.

**Antenna behavior.** A cable becomes an efficient antenna when its length approaches a fraction of the wavelength:

$$\lambda = \frac{c}{f}$$

A 1 m cable is a quarter-wave resonator near 75 MHz, and a 10 m cable resonates near 7.5 MHz. Free-space wavelength is used here. In a cable with velocity factor below 1, the resonance frequency drops slightly.

### Decibel Units in EMC

EMC levels use logarithmic units:

| Unit | Definition | Use |
| --- | --- | --- |
| dBV | $20\log_{10}(V / 1\ \text{V})$ | Voltage |
| dBµV | $20\log_{10}(V / 1\ \mu\text{V})$ | Conducted emissions |
| dBµA | $20\log_{10}(I / 1\ \mu\text{A})$ | Current probes |
| dBµV/m | $20\log_{10}(E / 1\ \mu\text{V/m})$ | Radiated electric field |
| dBm | $10\log_{10}(P / 1\ \text{mW})$ | Power |

Conversion between dBV and dBµV: $V_{dB\mu V} = V_{dBV} + 120$.

For example, 1 mV corresponds to $20\log_{10}(1000) = 60\ \text{dB}\mu\text{V}$.

### EMC Standards Framework

EMC requirements are organized in tiers: basic standards define test methods, generic standards set limits by environment, and product-family standards set limits for specific equipment.

| Standard | Scope |
| --- | --- |
| **IEC 61000-4-x** | Basic test and measurement methods (immunity tests) |
| **IEC 61000-6-2** | Generic immunity for industrial environments |
| **IEC 61000-6-4** | Generic emission for industrial environments |
| **IEC 61000-6-1 / 6-3** | Generic immunity and emission for residential, commercial, and light-industrial environments |
| **CISPR 11 (EN 55011)** | Emission limits for industrial, scientific, and medical (ISM) equipment (Group 1/Group 2, Class A/Class B) |
| **CISPR 32 (EN 55032)** | Emission limits for multimedia equipment (IT and network equipment) |
| **CISPR 35 (EN 55035)** | Immunity of multimedia equipment |
| **IEC 61800-3** | EMC for adjustable-speed electrical power drive systems (categories C1 to C4) |
| **IEC 61131-2** | PLC equipment requirements, including EMC |
| **IEC 61326-1** | EMC requirements for measurement, control, and laboratory equipment |
| **IEC 61918 / IEC 61784-5** | Installation of communication networks in industrial premises |
| **ISO/IEC 11801-3** | Generic cabling for industrial premises, including MICE classification |
| **IEC 62305** | Lightning protection |
| **IEC 60204-1** | Electrical equipment of machines |
| **FCC Part 15** | US emission limits for unintentional radiators (Class A/Class B) |
| **EU EMC Directive 2014/30/EU** | Legal framework for placing equipment on the EU market (CE marking) |
| **UKCA / other regional schemes** | UK and other regional conformity marking |

Class A limits apply to industrial and commercial locations, while Class B limits are stricter and apply to residential environments.

**The MICE classification** (ISO/IEC 11801-3, Mechanical, Ingress, Climatic/Chemical, Electromagnetic) assigns each environment a severity level from 1 to 3 for each category. The **E (electromagnetic)** categories are:

| Class | Description | Typical Location |
| --- | --- | --- |
| E1 | Office and light-commercial environments | Offices, control rooms |
| E2 | Light-industrial environments | Light manufacturing, warehouses |
| E3 | Industrial environments | Heavy machinery, drives, welding |

Environments E1, E2, and E3 correspond to increasing severity for the same disturbances. Numeric limits for each class (for example conducted common-mode voltage and radiated field strength) are given in ISO/IEC 11801-3 and IEC 61918. Cabling that meets E1 levels is not automatically suitable for E3 environments. Choose shielded components and cable rated for the target class.

### Immunity Tests (IEC 61000-4 Series)

Devices for industrial use are tested for immunity to representative disturbances. The following table lists the principal tests and typical industrial test levels. Exact levels depend on the product standard, port type, and performance criterion.

| Test | Standard | Disturbance | Typical Industrial Test Level (Illustrative) |
| --- | --- | --- | --- |
| **ESD** | IEC 61000-4-2 | Electrostatic discharge | Contact ±4 kV; air ±8 kV |
| **Radiated RF immunity** | IEC 61000-4-3 | Radiated field 80 MHz to 6 GHz, AM modulated | 10 V/m (industrial); 3 V/m (light) |
| **Electrical fast transient (EFT/burst)** | IEC 61000-4-4 | 5 kHz/100 kHz bursts of fast pulses | Signal ports ±1 kV; power ports ±2 kV |
| **Surge** | IEC 61000-4-5 | 1.2/50 µs voltage and 8/20 µs current pulses | Signal ±1 kV (line-to-ground); power ±2 kV (line-to-ground) |
| **Conducted RF immunity** | IEC 61000-4-6 | Induced RF on cables, 150 kHz to 80 MHz | 10 V (industrial) |
| **Power-frequency magnetic field** | IEC 61000-4-8 | 50/60 Hz magnetic field | 30 A/m (industrial) |
| **Voltage dips and interruptions** | IEC 61000-4-11 / -4-29 | Mains sags and drop-outs | Per product standard |
| **Ring wave** | IEC 61000-4-12 | Oscillatory wave | Per product standard |

Test levels above are illustrative of commonly used industrial values, and the exact figures for a product depend on the applicable standard version and port classification [Inference: verify against IEC 61000-6-2 and the relevant product standard].

**Performance criteria** used in immunity reporting:

| Criterion | Meaning |
| --- | --- |
| **A** | Normal performance within the specification limits during and after the test |
| **B** | Temporary degradation or loss of function during the test; self-recovery afterward without operator intervention |
| **C** | Temporary loss of function that requires operator intervention or system reset |

Industrial communication devices commonly need criterion A for ESD and radiated immunity, and criterion B for fast transient and surge, but the specific requirement is defined by the product standard or the customer.

### Emission Control

#### Conducted and Radiated Emissions

- **Conducted emissions** are measured on power and signal ports using a line impedance stabilization network (LISN), typically from 150 kHz to 30 MHz. The result is compared with quasi-peak and average limits in dBµV.
- **Radiated emissions** are measured with antennas in an anechoic chamber or open-area test site from 30 MHz to 1 GHz and above, compared with limits in dBµV/m at a defined distance (often 10 m for Class A, 3 m or 10 m depending on the standard).

Representative Class A quasi-peak limits under CISPR 11 or CISPR 32 fall in the range of roughly 60–80 dBµV for conducted emissions and 40–50 dBµV/m at 10 m for radiated emissions, with details depending on the standard, the frequency band, and the equipment group [Inference: check the current edition for exact numbers].

#### Emission Reduction Techniques

| Technique | How It Works | Typical Use |
| --- | --- | --- |
| **EMI/RFI line filter** | Low-pass network that attenuates conducted noise on power lines | Drive inputs, power supplies |
| **Common-mode choke** | Coupled windings impede CM current but pass DM current | Power and data lines, USB, Ethernet magnetics |
| **Ferrite cores** | Lossy magnetic material converts high-frequency current into heat | Retrofit on cables |
| **Snubbers (RC, varistor, diode)** | Limit voltage spikes across inductive loads | Relay and solenoid coils, contactors |
| **Slew-rate control** | Slower edges reduce high-frequency content | Transceiver and driver design, VFD dv/dt filters |
| **Spread-spectrum clocking** | Spreads energy across a band to reduce peak emission | Switching converters, clocks |
| **Shielded enclosures** | Contain radiated emissions | Drives, gateways |
| **Sine/dv/dt output filters** | Smooth PWM motor voltage | Long motor cables |
| **PCB layout** | Short loops, continuous ground plane, controlled impedance | Device design |

### Cable and Signal-Level Immunity

Well-chosen cable and signaling reduce EMC sensitivity.

| Approach | Benefit |
| --- | --- |
| **Twisted pair** | Small loop area and alternating loop polarity cancel magnetic pickup |
| **Balanced differential signaling** | The receiver rejects CM noise (Ethernet, RS-485, CAN) |
| **Shielded cable (F/UTP, SF/UTP, S/FTP)** | Blocks electric-field coupling and provides a path for CM current |
| **Galvanic isolation** | Breaks ground loops and blocks CM voltage (transformers, optocouplers, digital isolators) |
| **Fiber optic cable** | Immune to EMI; provides complete galvanic isolation |
| **Current-loop signaling (4–20 mA)** | Low impedance and insensitivity to voltage drops |
| **Digital transmission with error detection** | CRC, retransmission, and redundant paths tolerate bursts |

Ethernet transformers (magnetics) supply isolation, commonly rated to 1500 V AC, and CM chokes that suppress CM currents. Shielded RJ45 and M12 connectors that bond to chassis are recommended in E3 environments.

### System-Level EMC Practices

**Key Points**

1. **Classify cables and segregate them.** Keep noisy cables (motor, welding, high-current) away from sensitive cables (fieldbus, Ethernet, analog, encoder). Use separate metallic trays or a grounded metal divider. Cross at 90° when crossing cannot be avoided.
2. **Use the right cable.** Choose shielded twisted-pair cable with a construction suited to the environment (foil plus braid for wide-band shielding, flexible types for moving parts).
3. **Terminate shields properly.** Use 360° contact at connector shells and cabinet entries, and avoid long pigtail connections.
4. **Build a low-impedance bonding network.** Bond cabinets, machine frames, cable trays, and structural steel with short, wide straps on clean unpainted metal.
5. **Filter at the boundary.** Install EMC line filters at the cabinet entry and at drive inputs, and keep filtered and unfiltered wiring physically apart.
6. **Use shielded, symmetrical motor cable** for VFDs, terminated 360° at both the drive and the motor, and keep it short.
7. **Suppress inductive loads.** Add RC snubbers or diodes across coils and contactors.
8. **Use fiber or isolation** for links between separately earthed structures, across high-noise areas, or where high common-mode voltage is expected.
9. **Protect against surges** with properly earthed surge protective devices at entry points and zone boundaries.
10. **Keep enclosure openings small.** Use conductive gaskets on doors, and filter or shield cable penetrations. Slots and apertures act as slot antennas at a wavelength comparable to their longest dimension.
11. **Layout matters.** Group circuits by noise level inside cabinets, put filters and shield clamps at the cable entry, and keep power and signal wiring in separate ducts.
12. **Plan wireless coexistence.** Assign channels to avoid overlap among Wi-Fi, Bluetooth, IEEE 802.15.4, and industrial wireless systems, and keep antennas away from noisy drives.

#### Shielding Effectiveness of Enclosures and Apertures

An enclosure aperture of maximum dimension $\ell$ leaks strongly at frequencies where $\ell \approx \lambda/2$. The approximate shielding effectiveness of a slot is:

$$SE_{slot} \approx 20\log_{10}\left(\frac{\lambda}{2\ell}\right)\ \text{dB}\quad (\ell < \lambda/2)$$

For a 10 cm slot, the half-wavelength frequency is about 1.5 GHz, and at 300 MHz ($\lambda$ = 1 m) the estimate is $20\log_{10}(1/0.2) \approx 14$ dB, so long seams degrade a box that has otherwise strong metal walls. Multiple small holes are better than one long slot, and gasketed seams or overlapping joints help.

Absorption loss of a solid metal wall increases with thickness $t$:

$$A = 8.686\,\frac{t}{\delta}\ \text{dB}$$

where $\delta$ is the skin depth. For copper at 1 MHz ($\delta \approx 66\ \mu m$), a 0.5 mm wall gives more than 60 dB of absorption. Low-frequency magnetic fields (50/60 Hz) penetrate non-magnetic metal, so they need high-permeability steel or physical separation.

### Ethernet and Fieldbus Susceptibility

Different communication technologies tolerate noise differently.

| Technology | Noise-Robustness Features | Typical Weak Points |
| --- | --- | --- |
| **100BASE-TX / 1000BASE-T** | Balanced pairs, transformer isolation, CRC and retransmission, adaptive equalization and echo cancellation | Poor shield termination, damaged pair twist, high CM noise above transformer rating |
| **10GBASE-T** | Higher-order modulation needs a high signal-to-noise ratio | Sensitive to alien crosstalk and external noise; requires Cat6A shielded in noisy places |
| **RS-485 / PROFIBUS DP** | Differential signaling, wide CM range (−7 to +12 V) | Missing termination or biasing, long stubs, ground potential differences beyond the CM range |
| **CAN / CANopen** | Differential, dominant/recessive robust arbitration, extensive error handling | Sample-point/timing violations at long lengths, stubs |
| **Analog 4–20 mA** | Current loop, low impedance | Ground loops, shield pigtails |
| **Analog voltage (0–10 V)** | Simple | High-impedance and susceptible to induced noise |
| **Fiber optic** | Immune to EMI | Connector contamination (not EMI) |
| **Wireless (Wi-Fi, 802.15.4, WirelessHART)** | Channel diversity, coding, retransmission | RF interference, co-channel congestion, obstruction |

A useful conceptual budget compares the received signal-to-noise ratio to the ratio the receiver needs:

$$SNR_{margin} = SNR_{received} - SNR_{required}$$

The noise contributions from crosstalk, EMI, and thermal noise add in power (not in dB), so a strong external disturbance can consume the entire margin even in an otherwise compliant channel.

### Practical Assessment Example

**Example**

The following Python script analyzes how a cable's shield current and a voltage-scaled disturbance affect the noise margin of a receiver, and estimates the common-mode noise converted to differential noise through cable imbalance. Values are illustrative only.

```python
import math

def db_to_ratio(db):
    return 10 ** (db / 20.0)

def cm_to_dm(v_cm_volts, tcl_db):
    """Differential noise created by imbalance (TCL) from a common-mode voltage."""
    return v_cm_volts / db_to_ratio(tcl_db)

def noise_margin(v_signal_diff, v_noise_diff, snr_required_db):
    snr_db = 20 * math.log10(v_signal_diff / v_noise_diff)
    return snr_db, snr_db - snr_required_db

def capacitive_injection(c_stray_pf, dv_dt_v_per_us):
    """I = C * dV/dt, returns milliamps."""
    c = c_stray_pf * 1e-12
    dvdt = dv_dt_v_per_us * 1e6
    return c * dvdt * 1e3

# Illustrative case: 100 Mb/s Ethernet next to a VFD motor cable
v_signal = 1.0           # V differential at receiver (nominal ~1 V p-p)
v_cm = 20.0              # V common-mode disturbance seen at the port
snr_req = 24.0           # dB required for low error rate (illustrative)

print(f"Capacitive injection: {capacitive_injection(10, 5000):.1f} mA "
      f"(10 pF, 5 kV/us)")
print()
print(f"{'TCL (dB)':>9} | {'DM noise (mV)':>14} | {'SNR (dB)':>9} | {'Margin (dB)':>11} | Status")
for tcl in (30, 40, 50, 60, 70):
    v_dm = cm_to_dm(v_cm, tcl)
    snr, margin = noise_margin(v_signal, v_dm, snr_req)
    status = "OK" if margin >= 0 else "FAIL"
    print(f"{tcl:9d} | {v_dm * 1000:14.1f} | {snr:9.1f} | {margin:11.1f} | {status}")
```

**Output**



```
Capacitive injection: 50.0 mA (10 pF, 5 kV/us)

 TCL (dB) |  DM noise (mV) |  SNR (dB) |  Margin (dB) | Status
       30 |          632.5 |       4.0 |       -20.0 | FAIL
       40 |          200.0 |      14.0 |       -10.0 |  FAIL
       50 |           63.2 |      24.0 |         0.0 |     OK
       60 |           20.0 |      34.0 |        10.0 |     OK
       70 |            6.3 |      44.0 |        20.0 |     OK
```

The example shows why balance (high TCL) and shielding matter: with the same common-mode disturbance, a link with 30–40 dB of imbalance fails while a link with 60 dB or more retains healthy margin. Real receivers also reject common-mode noise in their transformers and equalizers, so the numbers illustrate the trend and are not a prediction for a specific product.

### EMC Design and Compliance Workflow

```mermaid
flowchart TD
    A["Define electromagnetic environment<br/>(MICE class E1 / E2 / E3)"] --> B["Identify sources, paths, victims"]
    B --> C["Select components with adequate<br/>immunity and emission ratings"]
    C --> D["Design layout:<br/>zoning, segregation, bonding network"]
    D --> E["Choose cable and connector<br/>shield type, termination, filters"]
    E --> F["Add protection:<br/>SPDs, snubbers, isolation, fiber"]
    F --> G["Install and terminate<br/>per installation guideline"]
    G --> H["Verify: bonding, shield continuity,<br/>cable certification"]
    H --> I["Commission and monitor<br/>error counters under load"]
    I --> J{"Errors or emissions<br/>within limits?"}
    J -- "Yes" --> K["Document baseline and<br/>declare conformity (CE / UKCA / FCC)"]
    J -- "No" --> L["Diagnose: locate source, path, victim"]
    L --> M["Apply fix: filter, shield, separate,<br/>bond, isolate"]
    M --> H
```

### Diagnosing EMI in the Field

A structured approach finds the source, path, and victim faster than trial-and-error.

1. **Characterize the symptom.** Record when it occurs (drive start, welding, time of day, machine position, temperature), which devices are affected, and which counters rise (CRC, FCS, alignment, dropped frames, watchdog trips).
2. **Correlate with events.** Use switch or PLC logs, cycle timing, and drive state to link errors to a source.
3. **Check the basics first.** Verify shield terminations, connector shells, bonding straps, cable segregation, termination resistors on serial buses, and cable damage.
4. **Measure.** Use tools appropriate to the frequency range and disturbance type.
5. **Isolate by substitution.** Temporarily swap in shielded or fiber cable, insert a ferrite or isolator, shut down a suspected source, or reroute a cable and watch the counters.
6. **Fix one variable at a time**, and re-measure to prove the effect.

| Tool | Use |
| --- | --- |
| **Cable certifier** | Length, wire-map, crosstalk, return loss, shield continuity |
| **Clamp-on ammeter (mA range)** | Shield and PE currents that indicate ground loops and CM currents |
| **RF current probe with spectrum analyzer** | Frequency content of CM current on a cable |
| **Near-field probes (E and H)** | Locate radiating components and leaking seams |
| **Oscilloscope (differential probe)** | Waveform, ringing, and noise bursts on data lines and supplies |
| **Power quality analyzer** | Harmonics, sags, transients on mains |
| **Protocol analyzer / switch diagnostics** | Error type, timing, and location of corrupted frames |
| **Thermal camera** | Overloaded filters, terminals, and shields |
| **Handheld RF spectrum analyzer** | Detects in-band wireless interference |

### Troubleshooting

| Symptom | Likely Cause | Actions |
| --- | --- | --- |
| Ethernet CRC errors increase when a drive starts | Motor cable coupling into data cable, poor shield termination, no drive output filtering | Separate cables, terminate shields 360°, use shielded symmetrical motor cable, add output filter |
| Random reboots of a PLC or gateway | Power-line transients or brown-outs, ESD, or ground potential difference | Add line filter or UPS, check earth bonding, add surge protection, use isolated supply |
| Analog readings noisy or offset | Ground loop, capacitive coupling, unshielded cable | Use twisted shielded pair, ground the shield correctly, isolate the signal, filter the input |
| Fieldbus node drops when a relay switches | Coil transients coupling into the bus | Fit snubbers across coils, separate wiring, use shielded cable |
| Wireless link degrades near machines | Broadband noise in the band, co-channel interference | Change channel or band, relocate antenna, shield the noise source |
| Link speed drops from 1 Gb/s to 100 Mb/s | Excess noise or cable damage | Certify cable, check shielding and connectors, inspect routing |
| Radiated emission test failure | Unshielded cable acting as an antenna, seam leakage, switching noise | Add shielding or ferrites, improve gasketing, filter I/O ports |
| Sporadic errors during storms | Surge or induced transient | Add SPDs, fiber, and equipotential bonding |
| Encoder or servo faults at high speed | Drive noise on feedback cable | Use dedicated shielded twisted-pair feedback cable, separate from motor cable |

Actual behavior depends on the specific equipment, installation, and environment. Treat these actions as starting points for verification with measurement.

### Common Mistakes

| Mistake | Consequence | Better Practice |
| --- | --- | --- |
| Treating EMC as an afterthought | Costly rework, failed compliance tests | Consider EMC from the start of design |
| Long pigtail shield connections | Loss of high-frequency shielding | Use 360° shield contacts |
| Mixing power and signal cables in the same bundle | Crosstalk and induced noise | Segregate by EMC class |
| Painted or oxidized bonding surfaces | High-impedance bonds | Bare metal contact and corrosion protection |
| Long ground straps or single-point ground for fast signals | High impedance at high frequency | Short, wide mesh bonds |
| Unshielded motor cables | Radiated and conducted interference from the drive | Symmetrical shielded cable, terminated at both ends |
| No suppression across coils | Fast transients | RC snubbers, diodes, or varistors |
| Relying on ferrites alone | Partial fix, does not address the root cause | Combine with shielding, filtering, and layout |
| Ignoring wireless interference | Intermittent link loss | Survey spectrum and plan channels |
| Assuming CE marking alone guarantees plant-level compatibility | Interaction problems appear after installation | Verify the installed system, since individual product compliance does not cover every combination |

### Conclusion

EMI/EMC engineering rests on one principle: every disturbance needs a source, a coupling path, and a victim, and reliable industrial networks manage all three. Emissions are limited at the source with filters, snubbers, and shielded, symmetrical cabling. Coupling paths are interrupted through segregation, shielding, bonding, and isolation. Victims are hardened with balanced signaling, error detection, and appropriately rated components. The compliance framework of IEC 61000, CISPR, and IEC 61918 with the MICE environment classification provides the vocabulary and test levels that let designers, installers, and manufacturers agree on requirements. Because behavior in a real plant depends on layout, cable routing, equipment mix, and operating state, verification by measurement and monitoring of error counters is essential. The applicable standards, protocol installation guidelines, and manufacturer documentation remain the authoritative sources for final design decisions.

**Related Topics**

- Grounding, shielding, and bonding practices
- Cable segregation classes and separation distances (IEC 61918)
- VFD installation for EMC: motor cable design, filters, and bearing current mitigation
- Surge protection and lightning protection zones (IEC 62305, IEC 61643)
- Galvanic isolation for RS-485, CAN, and analog inputs
- EMC pre-compliance testing and near-field probing techniques
- CE marking, EMC Directive, and technical documentation
- Wireless coexistence and spectrum planning in industrial plants
- Ethernet magnetics, common-mode chokes, and PHY-level noise immunity
- Power quality: harmonics, dips, and interruptions