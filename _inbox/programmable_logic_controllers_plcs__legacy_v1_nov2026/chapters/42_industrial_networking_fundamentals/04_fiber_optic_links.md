## Fiber Optic Links


### Overview

A **fiber optic link** transmits data as pulses of light through a thin strand of glass (or, in short-range cases, plastic) called an optical fiber. A complete link consists of a transmitter that converts electrical signals to light, a fiber path (cable, connectors, splices, patch panels), and a receiver that converts light back to electrical signals. In Ethernet, the transmitter and receiver are normally packaged together in a transceiver, or built into a media converter or an industrial switch port.

In PLC and industrial automation networks, fiber is used where copper Ethernet cannot meet the requirement: distances above 100 m, electrically noisy environments (variable-speed drives, welders, high-voltage switchgear), connections between buildings with different ground potentials, lightning-prone sites, and backbones that need high bandwidth. Fiber carries the same Ethernet frames as copper, so industrial protocols such as EtherNet/IP, PROFINET, Modbus TCP, EtherCAT, and OPC UA run over it unchanged, subject to the latency and timing limits of the protocol.

**Refresher: IEEE 802.3 Ethernet variants.** IEEE 802.3 names Ethernet physical layers by speed, signaling, and medium. For example, `100BASE-FX` is 100 Mbit/s over fiber, `1000BASE-SX` is 1 Gbit/s over short-wavelength multimode fiber, and `1000BASE-LX` is 1 Gbit/s over long-wavelength fiber.

**Refresher: decibel (dB) and dBm.** A decibel is a logarithmic ratio of two power levels. The unit dBm expresses absolute optical power relative to 1 mW, so 0 dBm equals 1 mW and −20 dBm equals 10 µW.

**Key Points**

- Fiber is immune to electromagnetic interference and provides galvanic (electrical) isolation between the two ends of a link.
- Link design is a power budget calculation: the loss of fiber, connectors, and splices must be smaller than the difference between transmitter power and receiver sensitivity, with margin.
- Multimode and single-mode fiber are not interchangeable, and transceivers must match the fiber type, wavelength, and connector.
- Connector contamination is the most common cause of fiber link problems.
- Reach, loss, and power figures in this reference are generalized. Confirm against the transceiver datasheet, the fiber specification, and the applicable standard edition.

### Principles of Light Transmission

#### Total Internal Reflection

An optical fiber has a **core** with a higher refractive index $n_1$ surrounded by a **cladding** with a lower refractive index $n_2$. Light entering the core at a shallow enough angle is reflected at the core-cladding boundary instead of escaping, and it stays guided along the fiber. This is **total internal reflection**.

The critical angle at the boundary is:

$$\theta_c = \arcsin\left(\frac{n_2}{n_1}\right)$$

Light striking the boundary at an angle (measured from the normal) larger than $\theta_c$ is totally reflected.

**Numerical aperture (NA)** describes the range of angles over which a fiber accepts light:

$$NA = \sqrt{n_1^{2} - n_2^{2}} = \sin\theta_{max}$$

where $\theta_{max}$ is the acceptance half-angle in air.

**Example:** For $n_1 = 1.480$ and $n_2 = 1.465$:

$$NA = \sqrt{1.480^{2} - 1.465^{2}} = \sqrt{2.1904 - 2.1462} = \sqrt{0.0442} \approx 0.21$$

so $\theta_{max} = \arcsin(0.21) \approx 12.1^{\circ}$. A larger NA collects more light but allows more modal dispersion in multimode fiber.

#### Fiber Structure

| Layer | Typical Material | Purpose |
| --- | --- | --- |
| Core | Doped silica glass (or plastic in POF) | Carries the light |
| Cladding | Silica glass, lower refractive index | Confines light in the core |
| Coating (primary buffer) | Acrylate, typically 250 µm outer diameter | Protects the glass from moisture and abrasion |
| Secondary buffer | Tight-buffered (900 µm) or loose-tube | Mechanical protection and handling |
| Strength members | Aramid yarn, fiberglass rods | Carry tensile load so the glass does not |
| Outer jacket | PVC, LSZH, PUR, polyethylene | Environmental protection, fire and chemical resistance |

#### Modes of Propagation

A **mode** is a distinct path or field pattern that light can take in the fiber.

| Fiber Class | Core Diameter | Modes | Dominant Limitation |
| --- | --- | --- | --- |
| Multimode (MMF) | 50 µm or 62.5 µm | Hundreds of modes | Modal dispersion limits bandwidth-distance product |
| Single-mode (SMF) | About 9 µm | One mode | Chromatic dispersion and attenuation at very long distances |

Because different modes in multimode fiber travel different path lengths, a sharp pulse spreads in time (modal dispersion). **Graded-index** multimode fiber reduces this by gradually lowering the refractive index from the center outward, so that steeper rays travel faster in the lower-index outer region and arrive nearly together with axial rays.

### Fiber Types and Standards

#### Glass Fiber Grades

| Designation | Standard Family | Core/Cladding (µm) | Typical Jacket Color (convention) | Typical Use |
| --- | --- | --- | --- | --- |
| OM1 | ISO/IEC 11801, IEC 60793-2-10 (A1b) | 62.5/125 | Orange | Legacy, short links |
| OM2 | ISO/IEC 11801 | 50/125 | Orange | Legacy, short links |
| OM3 | ISO/IEC 11801 | 50/125, laser-optimized | Aqua | 10 Gbit/s to about 300 m |
| OM4 | ISO/IEC 11801 | 50/125, laser-optimized | Aqua or violet | 10 Gbit/s to about 400 m |
| OM5 | ISO/IEC 11801, TIA-492AAAE | 50/125, wideband | Lime green | Short-wavelength division multiplexing |
| OS1 | ISO/IEC 11801 | 9/125, tight-buffered, indoor | Yellow | Indoor single-mode |
| OS2 | ISO/IEC 11801, ITU-T G.652 | 9/125, loose-tube, outdoor | Yellow | Long-distance single-mode, campus and outdoor |

Jacket colors are conventions defined in cabling standards, but manufacturers vary, so identify fiber by the printed cable marking and not by color alone.

#### Plastic and Specialty Fibers

| Type | Core/Cladding | Wavelength | Typical Reach | Industrial Relevance |
| --- | --- | --- | --- | --- |
| POF (Plastic Optical Fiber, PMMA) | 980/1000 µm | About 650 nm (red LED) | Up to about 50 m | Low-cost connections in some industrial buses and drives (for example SERCOS and some PROFINET POF solutions) |
| PCF / HCS (Polymer-Clad Silica / Hard-Clad Silica) | 200/230 µm | 650 to 850 nm | Up to about 100 m | Mid-range industrial option that tolerates field termination |
| Bend-insensitive single-mode (ITU-T G.657) | 9/125 | 1310 and 1550 nm | Same as OS2 | Tight cable routing in cabinets and enclosures |

#### Wavelength Windows

| Window | Wavelength | Typical Fiber Attenuation (glass, indicative) | Typical Use |
| --- | --- | --- | --- |
| First | 850 nm | About 2.5 to 3.5 dB/km (multimode) | Short-reach multimode (VCSEL sources) |
| Second | 1310 nm | About 0.35 to 0.5 dB/km (single-mode), about 1 dB/km (multimode) | Single-mode and multimode links to 10 km and beyond |
| Third | 1550 nm | About 0.2 to 0.3 dB/km (single-mode) | Long-haul single-mode links |

Attenuation values vary with fiber product, so use the datasheet or the standard maximum value for design.

### Optical Components

#### Light Sources

| Source | Wavelength | Fiber | Characteristics |
| --- | --- | --- | --- |
| LED | 650, 850, or 1300 nm | POF, PCF, multimode | Low cost, wide spectrum, limited modulation speed (suited to 100 Mbit/s and below) |
| VCSEL (Vertical-Cavity Surface-Emitting Laser) | 850 nm | Multimode | Low cost laser, suited to gigabit and 10-gigabit short-reach |
| FP laser (Fabry-Perot) | 1310 nm | Single-mode and multimode | Moderate cost, wider spectral width |
| DFB laser (Distributed Feedback) | 1310 or 1550 nm | Single-mode | Narrow spectrum, long reach and high speed |

Lasers and high-power LEDs emit invisible light, and viewing a live fiber end can damage the eye.

#### Photodetectors

| Detector | Characteristics |
| --- | --- |
| PIN photodiode | Common, simple, good for short and medium reach |
| APD (Avalanche Photodiode) | Internal gain, higher sensitivity, used for long-reach links, with higher cost and bias voltage |

**Receiver sensitivity** is the minimum average optical power at which the receiver still meets the specified bit error rate. A receiver also has an **overload (maximum input) power** above which it saturates and produces errors. A short link with a strong transmitter can overload the receiver, in which case an optical attenuator is needed.

#### SFP and Related Transceiver Form Factors

| Form Factor | Typical Speed | Notes |
| --- | --- | --- |
| SFP (Small Form-factor Pluggable) | 100 Mbit/s to 1 Gbit/s | Hot-pluggable, common on industrial managed switches |
| SFP+ | 10 Gbit/s | Same physical size as SFP |
| SFP28 | 25 Gbit/s | Higher-speed aggregation |
| QSFP and QSFP28 | 40 and 100 Gbit/s | Data center and large backbones, rare in plants |
| Fixed fiber port | 100 Mbit/s typical | Built into industrial switches, media converters, and some field devices |

Most SFP modules support **Digital Diagnostic Monitoring (DDM, also called DOM)**, which reports transmit power, receive power, temperature, supply voltage, and bias current. Reading these values is one of the most useful troubleshooting tools for fiber links. SFP modules designed for industrial use specify an extended operating temperature range, so confirm the rating for cabinets that run hot or cold.

### Connectors and Polish Types

#### Common Connector Styles

| Connector | Ferrule Size | Mating Style | Typical Use |
| --- | --- | --- | --- |
| LC | 1.25 mm | Push-pull latch (small form factor) | SFP transceivers, dense switches, the dominant style today |
| SC | 2.5 mm | Push-pull snap | Older switches, patch panels, telecom |
| ST | 2.5 mm | Bayonet twist-lock | Legacy industrial installations |
| FC | 2.5 mm | Threaded | Test equipment and some legacy industrial use |
| MTP/MPO | Multi-fiber (12 or 24 fibers) | Push-pull | Parallel optics, high-density trunk cabling |
| M12 fiber and hybrid variants | Various | Threaded sealed housing | Machine-mounted devices requiring IP67 |
| E-2000 and others | 2.5 mm | Push-pull with dust shutter | Specialist installations |

#### Polish Types

| Polish | Back Reflection (typical order of magnitude) | Identification | Notes |
| --- | --- | --- | --- |
| PC (Physical Contact) | About −35 dB | Often blue or beige | Rounded ferrule end |
| UPC (Ultra Physical Contact) | About −50 dB or better | Blue | Common for single-mode and multimode |
| APC (Angled Physical Contact) | About −60 dB or better | Green | 8-degree angle, used where low reflection is critical |

**APC and UPC connectors must not be mated to each other.** The different end-face geometry produces high loss and can damage the ferrules. Follow the transceiver and patch panel specification.

#### Connector Insertion Loss and Return Loss

| Parameter | Typical Value (indicative) |
| --- | --- |
| Mated connector pair insertion loss | About 0.3 to 0.75 dB (standards allow up to 0.75 dB for mated pairs in structured cabling, with quality connectors often achieving about 0.2 to 0.3 dB) |
| Fusion splice loss | About 0.02 to 0.1 dB |
| Mechanical splice loss | About 0.1 to 0.5 dB |

### Optical Ethernet Variants

| Variant | Fiber | Wavelength | Typical Standardized Reach | Industrial Role |
| --- | --- | --- | --- | --- |
| 100BASE-FX | Multimode | 1300 nm | 2 km (full duplex) | Common fiber port on industrial switches and devices |
| 100BASE-LX10 | Single-mode | 1310 nm | 10 km | Longer 100 Mbit/s links |
| 100BASE-BX10 | Single single-mode strand | 1310/1550 nm | 10 km | Bidirectional (BiDi) links over one fiber |
| 1000BASE-SX | Multimode | 850 nm | About 220 m (62.5 µm) up to about 550 m (50 µm), grade-dependent | Plant backbones and building runs |
| 1000BASE-LX | Single-mode or multimode | 1310 nm | 5 km single-mode, 550 m multimode | Campus and long plant links |
| 1000BASE-LX10 | Single-mode | 1310 nm | 10 km | Longer gigabit links |
| 1000BASE-BX10 | Single single-mode strand | 1310/1490 nm | 10 km | BiDi gigabit links |
| 10GBASE-SR | Multimode | 850 nm | 26 m (OM1) to about 400 m (OM4) | High-bandwidth aggregation |
| 10GBASE-LR | Single-mode | 1310 nm | 10 km | Backbone |
| 10GBASE-ER | Single-mode | 1550 nm | 40 km | Very long links, rarely needed inside a plant |

**Fiber port compatibility rules**

1. Both ends of a link must use the same Ethernet variant (for example 100BASE-FX at both ends).
2. Fiber type must match the transceiver: multimode transceivers on multimode fiber, single-mode transceivers on single-mode fiber.
3. Wavelength must match: a 1310 nm transmitter pairs with a 1310 nm receiver, and BiDi modules must be used in complementary pairs (for example one 1310/1550 module and one 1550/1310 module).
4. Autonegotiation of speed and duplex is generally not available on 100BASE-FX links, so the speed and full-duplex setting must be configured identically at both ends [Inference: behavior varies by device]. Gigabit fiber uses a different, fiber-specific autonegotiation for flow control and link status.
5. A multimode transmitter into single-mode fiber (or the reverse) gives poor coupling and unpredictable performance, so avoid it, except where a vendor explicitly specifies mode-conditioning for a particular transceiver.

### Link Structure and Polarity

#### Duplex Link Wiring

A standard duplex fiber link uses two fibers: one carries light in each direction. The **transmit (Tx)** port at one end must connect to the **receive (Rx)** port at the other end.

```mermaid
flowchart LR
    subgraph A["Device A"]
        A_TX["Tx"]
        A_RX["Rx"]
    end
    subgraph B["Device B"]
        B_TX["Tx"]
        B_RX["Rx"]
    end
    A_TX -- "Fiber 1" --> B_RX
    B_TX -- "Fiber 2" --> A_RX
```

If a link shows no light or no link, swapping the two fiber strands at one end (a polarity reversal) is the first correction to try. Patch panels and duplex patch cords are commonly built to the TIA-568 polarity method A, B, or C, which define whether the pair is straight or crossed through the cabling, so the number of crossovers in the chain must give an odd number of "flips" from Tx to Rx overall.

#### Single-Fiber Bidirectional (BiDi) Links

BiDi transceivers use two different wavelengths on one fiber strand, with a wavelength-division multiplexer inside the module to separate the two directions. They save fiber, but the two ends must be a matched pair.

#### Media Converters

A **media converter** converts between copper Ethernet and fiber Ethernet. It is useful for adding fiber to a device that only has an RJ45 port, but it adds one more powered device to the link and one more point of failure. Conversion in a switch with fiber ports (or SFP slots) is often preferable in new designs.

### Optical Power Budget

#### Budget Equations

The **optical power budget** (also called the loss budget) is the total loss the link can tolerate:

$$P_{budget} = P_{tx} - S_{rx}$$

where $P_{tx}$ is the minimum transmitter output power (dBm) and $S_{rx}$ is the receiver sensitivity (dBm, the minimum receive power). The **link loss** is the sum of all loss contributors:

$$L_{link} = \alpha\,d + N_{conn}\,\alpha_{conn} + N_{splice}\,\alpha_{splice}$$

where:

| Symbol | Meaning |
| --- | --- |
| $\alpha$ | Fiber attenuation coefficient (dB/km) |
| $d$ | Link length (km) |
| $N_{conn}$ | Number of mated connector pairs |
| $\alpha_{conn}$ | Loss per connector pair (dB) |
| $N_{splice}$ | Number of splices |
| $\alpha_{splice}$ | Loss per splice (dB) |

The **margin** is what remains:

$$M = P_{budget} - L_{link}$$

A design is acceptable when $M \ge M_{required}$, where the required margin allows for aging, repair splices, temperature variation, connector re-mating, and measurement uncertainty. Practitioners commonly keep 3 dB or more, but follow the project specification [Inference: the appropriate margin depends on the application and company practice].

The **received power** is:

$$P_{rx} = P_{tx} - L_{link}$$

and it must lie between the receiver sensitivity and the overload power:

$$S_{rx} \le P_{rx} \le P_{overload}$$

#### Example 1: Multimode 100BASE-FX Link Between Two Cabinets

| Parameter | Value |
| --- | --- |
| Transmitter minimum output power | −19 dBm |
| Receiver sensitivity | −31 dBm |
| Fiber | 62.5/125 µm multimode at 1300 nm, attenuation 1.0 dB/km |
| Length | 1.2 km |
| Connector pairs | 4 (two patch panels, two device connections), 0.5 dB each |
| Splices | 0 |

$$P_{budget} = -19 - (-31) = 12\ \text{dB}$$



$$L_{link} = 1.0 \times 1.2 + 4 \times 0.5 + 0 = 1.2 + 2.0 = 3.2\ \text{dB}$$



$$M = 12 - 3.2 = 8.8\ \text{dB}$$

**Output:** The margin of 8.8 dB is comfortably above a 3 dB requirement. The link is viable on loss. Whether it also meets bandwidth limits is a separate check, and 1.2 km is within the 2 km 100BASE-FX reach.

#### Example 2: Single-Mode Gigabit Link with Receiver Overload Check

| Parameter | Value |
| --- | --- |
| Transmitter output power range | −9.5 dBm (minimum) to −3 dBm (maximum) |
| Receiver sensitivity | −20 dBm |
| Receiver overload | −3 dBm |
| Fiber | OS2 at 1310 nm, 0.4 dB/km |
| Length | 0.3 km |
| Connector pairs | 2, 0.3 dB each |

Link loss:

$$L_{link} = 0.4 \times 0.3 + 2 \times 0.3 = 0.12 + 0.60 = 0.72\ \text{dB}$$

Minimum received power:

$$P_{rx,min} = -9.5 - 0.72 = -10.22\ \text{dBm}$$

Maximum received power:

$$P_{rx,max} = -3 - 0.72 = -3.72\ \text{dBm}$$

**Output:** The minimum received power of −10.22 dBm is above the sensitivity of −20 dBm, and the maximum received power of −3.72 dBm is below the overload of −3 dBm by 0.72 dB, so the receiver is not overloaded in this case, but there is little headroom. If the transmitter or the loss were slightly different, an attenuator might be required. This short single-mode link illustrates that more power is not always better.

#### Converting Between dBm and mW

$$P(\text{dBm}) = 10\log_{10}\left(\frac{P(\text{mW})}{1\ \text{mW}}\right) \qquad P(\text{mW}) = 10^{P(\text{dBm})/10}$$

**Example:** −10 dBm corresponds to $10^{-1} = 0.1$ mW, and a 3 dB loss roughly halves the power, since $10^{-0.3} \approx 0.5$.

### Bandwidth and Dispersion

Loss is not the only limit. Pulse spreading (dispersion) limits the data rate and distance.

#### Modal Bandwidth for Multimode Fiber

Multimode fiber is characterized by its **bandwidth-distance product** (for example MHz·km). The available bandwidth for a link of length $L$ is approximately:

$$BW_{link} \approx \frac{BW \cdot L_{ref}}{L}$$

where $BW$ is the bandwidth at reference length $L_{ref}$ (1 km). OM3 and OM4 fibers are laser-optimized, with effective modal bandwidths specified at 850 nm for use with VCSELs.

**Example:** A fiber with a modal bandwidth of 500 MHz·km supports roughly 500 MHz over 1 km, or roughly 1000 MHz over 500 m, which illustrates why higher speeds reduce the maximum multimode distance.

#### Chromatic Dispersion in Single-Mode Fiber

Different wavelengths travel at slightly different speeds, which spreads pulses from a source with a non-zero spectral width. The pulse broadening is:

$$\Delta t = D \cdot L \cdot \Delta\lambda$$

where $D$ is the dispersion coefficient (ps/(nm·km)), $L$ is the length (km), and $\Delta\lambda$ is the source spectral width (nm).

**Example:** At 1310 nm, $D$ is near zero in standard single-mode fiber (the zero-dispersion wavelength is around 1310 nm), so 1310 nm links tolerate long distances at low speeds. At 1550 nm, $D \approx 17$ ps/(nm·km), so a source with $\Delta\lambda = 0.1$ nm over $L = 40$ km produces $\Delta t = 17 \times 40 \times 0.1 = 68$ ps.

For the speeds and distances used in plants (typically under 10 km at 1 Gbit/s or below), loss budget is usually the controlling constraint for single-mode, and modal bandwidth is the controlling constraint for multimode at higher speeds.

### Latency and Industrial Timing

Light travels more slowly in glass than in vacuum. The propagation speed is:

$$v = \frac{c}{n_g}$$

where $c \approx 3 \times 10^{8}$ m/s and $n_g$ is the group index of the fiber (about 1.47 to 1.48). That gives roughly 4.9 to 5 µs of delay per kilometer:

$$t_{prop} = \frac{L\,n_g}{c}$$

**Example:** For a 2 km link with $n_g = 1.468$:

$$t_{prop} = \frac{2000 \times 1.468}{3 \times 10^{8}} = 9.8\ \mu\text{s}$$

**Latency contributors on a fiber link**

| Contributor | Typical Order of Magnitude |
| --- | --- |
| Propagation in fiber | About 5 µs per km |
| Transceiver and PHY processing | Hundreds of nanoseconds to a few microseconds, varying with device |
| Switch forwarding delay | Microseconds, depends on store-and-forward versus cut-through and frame length |
| Serialization of the frame | About 123 µs for a 1518-byte frame at 100 Mbit/s |

For a PROFINET or EtherNet/IP cyclic connection with update times in the millisecond range, the propagation delay of a few kilometers is negligible. For isochronous or sub-millisecond systems (PROFINET IRT, EtherCAT, TSN), the delays must be included in the timing calculation, and the vendor's limits on cable length and line length apply. Some protocols specify a maximum cable length per segment, and for fiber the maximum is often given by the protocol and device specification, not only by the optical budget.

### Fiber in Industrial Protocols and Topologies

| Context | Notes |
| --- | --- |
| PROFINET | Supports fiber as an alternative to copper, with 100BASE-FX (and fiber-optic cable types as listed in the PROFINET cabling guidelines), POF, and PCF options for specific devices |
| EtherNet/IP | Fiber links between switches and devices with fiber ports are common, and the ODVA guidelines recommend fiber for noisy environments and long distances |
| EtherCAT | Fiber can be used between segments with media converters or dedicated EtherCAT fiber couplers, and the added converter delay must be included in the timing |
| Redundant rings (MRP, DLR, RSTP, HSR, PRP) | Fiber is common for plant backbone rings because of distance and isolation, and recovery time still depends on the redundancy protocol, not the medium |
| Modbus TCP, OPC UA, MQTT | Independent of the medium, as they run over IP |
| Legacy fieldbus over fiber | PROFIBUS and some serial buses have fiber-optic repeaters and link modules for noise immunity and distance |
| Substation automation | Fiber is the norm in electrical substations because of high electromagnetic fields and voltage isolation (for example IEC 61850 networks, typically with HSR or PRP) |

**Advantages of fiber in industrial settings**

- Complete immunity to electromagnetic and radio-frequency interference.
- Galvanic isolation, so no ground loop current flows between buildings and no lightning-induced surge conducts along the cable.
- Long distances: hundreds of meters to many kilometers.
- High bandwidth potential for future upgrades.
- No crosstalk between fibers and no radiated emissions.
- Non-sparking in hazardous environments (with proper device and light-power limits for explosive atmospheres).

**Limitations**

- Higher cost of transceivers, fiber-capable devices, and test equipment.
- Field termination requires training and equipment.
- Fiber is more fragile than copper in terms of bend radius and crush, although industrial cable constructions mitigate this.
- Fiber cannot carry power, so devices need a separate power supply (hybrid cables with copper conductors exist).
- Contamination sensitivity at connectors.
- Not every field device has a fiber port, which may require media converters.

### Fiber Cable Construction for Industrial Use

| Cable Type | Construction | Application |
| --- | --- | --- |
| Tight-buffered indoor cable | 900 µm buffer directly on each fiber, aramid strength member | Indoor patch cords and riser, cabinet interconnects |
| Loose-tube outdoor cable | Fibers in gel-filled or dry water-blocked tubes | Outdoor, underground duct, and buildings in a campus |
| Armored cable | Corrugated steel tape or interlocked aluminum armor | Rodent protection, direct burial, and mechanical abuse |
| Breakout cable | Each fiber has its own jacket and strength member | Rugged routing and field termination |
| Ribbon cable | Fibers arranged in a flat ribbon | High-count backbones |
| Hybrid cable | Fibers plus copper conductors in one jacket | Remote powering of devices |
| Drag-chain fiber cable | Special construction for continuous flexing | Moving machine parts (limited bend cycles compared to copper, so check the specification) |
| Aerial figure-8 cable | Integrated messenger wire | Overhead runs between poles or buildings |
| FRP or non-metallic dielectric cable | No metallic components | Lightning-prone or high-voltage areas |

**Jacket materials**

| Material | Strengths |
| --- | --- |
| PVC | Low cost, general indoor use |
| LSZH (Low-Smoke Zero-Halogen) | Reduced toxic smoke in a fire, required in many buildings and tunnels |
| PUR (Polyurethane) | Oil, abrasion, and chemical resistance for machine environments |
| PE (Polyethylene) | Outdoor use, moisture resistance |

### Termination and Splicing

| Method | Description | Typical Loss | Notes |
| --- | --- | --- | --- |
| Pre-terminated patch cord (factory) | Connectors installed and tested at the factory | Low and consistent | Preferred for most installations |
| Fusion splice (pigtail) | A factory-polished connector pigtail is fusion spliced to the field fiber | About 0.02 to 0.1 dB splice loss | Reliable, low loss, needs a fusion splicer |
| Mechanical splice | Fibers aligned in a precision sleeve with index-matching gel | About 0.1 to 0.5 dB | Quick, lower capital cost |
| Field-installable connector | Short factory stub inside the connector joined mechanically | About 0.3 to 0.75 dB | Quick repairs, less consistent |
| Epoxy and polish connector | Connector glued and hand-polished | About 0.2 to 0.5 dB with skill | Traditional method, more labor |

**Fusion splicing steps**

1. Strip the jacket, buffer, and coating, then clean the bare fiber with isopropyl alcohol and lint-free wipes.
2. Cleave the fiber to produce a flat, perpendicular end face.
3. Place both fibers in the splicer, which aligns the cores (core alignment on better machines) and checks the cleave quality.
4. Arc-fuse the fibers, and the machine estimates the loss.
5. Protect the splice with a heat-shrink splice sleeve and store it in a splice tray.

### Cleaning and Inspection

Contamination is the leading cause of fiber link problems. A single dust particle on the core (single-mode core is about 9 µm, much smaller than a typical dust particle) can cause high loss and back reflection and can permanently damage the end face when mated.

**Inspect, clean, inspect again, then connect.**

| Step | Action |
| --- | --- |
| 1. Inspect | View the end face using a fiber inspection scope (video probe). Never use a microscope without a safety filter on a live fiber |
| 2. Dry clean | Use a click-style cleaner or lint-free wipes designed for fiber, for dust and light contamination |
| 3. Wet clean | If contamination persists, use a fiber-optic cleaning solvent (such as isopropyl alcohol of the required purity) followed by a dry wipe |
| 4. Re-inspect | Confirm that the core and cladding zones are clean and free of scratches according to the end-face standard (IEC 61300-3-35) |
| 5. Connect | Mate the connectors immediately, and fit dust caps on unused ports |

**Laser safety.** Never look into a fiber end, a transceiver port, or a connector while the system might be active. Many fiber transmitters emit infrared light that cannot be seen. Treat every fiber as live, and verify with a power meter, not with the eye. Laser safety classes are defined in IEC 60825 (for example, most communication transceivers are Class 1 under normal conditions, but exposure through magnifying optics can increase hazard).

### Testing and Certification

#### Test Methods

| Test | Equipment | What It Measures |
| --- | --- | --- |
| Visual fault locator (VFL) | Red laser pen (about 650 nm) | Finds breaks, tight bends, and bad connectors on short fibers, since the leaking light is visible |
| End-face inspection | Video microscope | Cleanliness and damage of connector end faces |
| Optical power measurement | Optical power meter | Absolute power at a point, for example transmitter output or received power |
| Optical loss test set (OLTS), also called Tier 1 certification | Light source and power meter pair | End-to-end insertion loss, compared against the link budget |
| OTDR (Optical Time Domain Reflectometer), also called Tier 2 certification | OTDR with launch and receive cables | Distance-resolved trace showing splices, connectors, bends, and breaks, and measuring length |
| Optical return loss (ORL) test | ORL meter or OTDR | Total reflected power, which matters for sensitive transceivers |
| Polarity test | VFL or tester | Confirms Tx-to-Rx continuity through patch panels |
| Transceiver DDM readout | Switch or device diagnostics | Tx power, Rx power, temperature, and bias current in live service |

#### OLTS Test and Reference Methods

1. Warm up the light source and set the correct wavelength (for example 850 nm and 1300 nm for multimode, 1310 and 1550 nm for single-mode).
2. Set a **reference** by connecting the source to the meter with the test patch cords and recording the reference power.
3. Insert the link between the patch cords (leaving the reference cords in place on the source side where the method requires) and measure the power.
4. The loss is:

$$L_{measured} = P_{ref} - P_{measured}$$

5. Compare the measured loss with the link loss budget and the standard's allowable value.

Standard test procedures include IEC 61280-4-1 (multimode) and IEC 61280-4-2 (single-mode), and TIA-568.3 and ISO/IEC 14763-3 for cabling field testing. Check the encircled flux conditions and reference method (one-jumper, two-jumper, or three-jumper) required by the project specification.

#### Reading an OTDR Trace

An OTDR sends short light pulses and records the backscattered and reflected light as a function of time, converted into distance. Typical events:

| Trace Feature | Meaning |
| --- | --- |
| Linear downward slope | Fiber attenuation, with slope equal to dB/km |
| Sharp drop with no spike | Non-reflective event (fusion splice or bend) |
| Spike followed by a step down | Reflective event (connector or mechanical splice) |
| Large spike at the end followed by noise | End of fiber, or a break (a reflective break shows a Fresnel reflection) |
| Gainer (apparent gain) | Apparent negative loss at a splice between fibers with different backscatter coefficients, which is averaged by testing from both directions |
| Dead zone | Distance after a strong reflection during which the OTDR cannot resolve events, so use launch cables |

**Distance from an OTDR measurement**

$$d = \frac{c\,t}{2\,n_g}$$

where $t$ is the round-trip time of the pulse, $n_g$ is the group index (the setting in the OTDR), and the factor of 2 accounts for the round trip. A wrong index setting gives a proportional length error.

**Example:** A reflection is observed after a round-trip time of $t = 20\ \mu\text{s}$ with $n_g = 1.468$:

$$d = \frac{3 \times 10^{8} \times 20 \times 10^{-6}}{2 \times 1.468} = \frac{6000}{2.936} \approx 2044\ \text{m}$$

#### Live Link Diagnostics with DDM

| DDM Reading | What to Check |
| --- | --- |
| Tx power far below the datasheet value | Aging or failing transceiver, or wrong module |
| Rx power near or below sensitivity | Excess loss, dirty connector, bent fiber, long link |
| Rx power above overload | Link too short for a strong transmitter, so add an attenuator |
| Rx power slowly decreasing over time | Contamination or fiber degradation building up |
| Temperature near the rated maximum | Cabinet cooling problem |
| Sudden drop in Rx power | Mechanical disturbance (bent, pinched, or disconnected fiber) |

### Troubleshooting Fiber Links

```mermaid
flowchart TD
    A["Link down or errors"] --> B{"Link LED on both ends?"}
    B -- "No" --> C{"Transceiver and fiber types match?"}
    C -- "No" --> C1["Replace with matching wavelength, mode, and speed"]
    C -- "Yes" --> D{"Tx and Rx polarity correct?"}
    D -- "No" --> D1["Swap the two fibers at one end"]
    D -- "Yes" --> E{"Light present at the far end? Use VFL or power meter"}
    E -- "No" --> E1["Check for a break, bend, or disconnected patch panel using OTDR or VFL"]
    E -- "Yes" --> F["Inspect and clean connectors, check Rx power against sensitivity"]
    B -- "Yes, but errors" --> G{"Rx power within range?"}
    G -- "Too low" --> H["Clean connectors, check loss, shorten or repair the link"]
    G -- "Too high" --> I["Add an optical attenuator"]
    G -- "In range" --> J["Check speed and duplex configuration at both ends and port counters"]
```

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No link light at either end | Wrong wavelength or fiber type, polarity reversed, broken fiber, dead transceiver | Verify transceiver part numbers, swap fibers at one end, test with VFL |
| Link up on one side only | One fiber of the pair broken or disconnected | Check each strand with a VFL or power meter |
| Link up but CRC errors | Dirty or damaged connector, marginal power, bend, aging transmitter | Inspect and clean, read DDM, test loss |
| Intermittent link flaps | Loose connector, micro-bend, failing transceiver, temperature effects | Reseat, inspect, replace transceiver, check cable strain |
| High loss on a short link | Contamination, bad splice, too-tight bend, mismatched fiber (for example 62.5 µm into 50 µm) | OTDR trace, inspection scope |
| Link works at one speed but not another | Fiber or transceiver not rated for the higher speed (for example OM1 at 10 Gbit/s) | Check fiber grade and transceiver specification |
| Works after cleaning, fails again later | Dirty environment, missing dust caps, patch panel contamination | Fit dust caps, improve housekeeping, clean on every re-mate |
| Receiver overload errors on short link | Transmitter power too high for the receiver | Check Rx power, add an attenuator |

**Mixing 62.5 µm and 50 µm multimode fiber.** Light from a 50 µm fiber entering a 62.5 µm fiber loses little power, but the reverse direction loses roughly 3 to 4 dB, because part of the larger core's light cannot enter the smaller core [Inference: the exact loss depends on launch conditions and connector quality]. Avoid mixing core sizes in one link.

### Installation Best Practices

| Practice | Reason |
| --- | --- |
| Observe the minimum bend radius, commonly about 10 times the cable outer diameter for an installed cable and 20 times under tension, or the manufacturer's value | Prevents macrobend loss and glass damage |
| Use bend-insensitive fiber for tight cabinet routing where permitted | Reduces bend loss |
| Do not exceed the rated pulling tension | Prevents fiber stretching and microcracks |
| Avoid crushing from cable ties or heavy loads | Prevents microbend loss |
| Keep dust caps on all unused connectors and ports | Prevents contamination |
| Label both ends of each fiber with the fiber ID and polarity | Speeds troubleshooting |
| Provide service loops and splice trays with strain relief | Allows re-termination |
| Separate fiber routes for redundant paths (diverse routing) | Prevents a single event from cutting both |
| Seal outdoor and underground connections against moisture | Prevents water ingress and freeze damage |
| Use rodent-resistant or armored cable where required | Prevents damage in outdoor runs |
| Record as-built documentation and test results | Provides a baseline for later diagnostics |
| Keep a spare transceiver of each type | Reduces repair time |

**Hazardous areas.** Optical radiation can ignite an explosive atmosphere if enough power is concentrated. Standards such as IEC 60079-28 limit optical power for devices in explosive atmospheres. Use approved equipment and follow the area classification rules.

### Fiber Versus Copper: Selection Guidance

| Criterion | Copper Twisted Pair | Fiber Optic |
| --- | --- | --- |
| Maximum distance (standard variants) | 100 m | 2 km to 40 km and beyond, depending on type |
| EMI immunity | Depends on shielding and grounding | Immune |
| Galvanic isolation | None | Complete |
| Lightning and surge exposure | Requires protection | Dielectric cables are immune |
| Cost of cable | Lower | Moderate |
| Cost of termination and active equipment | Lower | Higher |
| Field termination skill | Moderate | Higher |
| Power delivery (PoE) | Yes | No (needs hybrid or separate power) |
| Bend and crush tolerance | Higher | Lower, with limits to follow |
| Security against tapping | Easier to tap or induce | Harder to tap without detection, though not impossible |
| Typical use in plants | Cabinets, machine-level devices | Backbones, between buildings, noisy areas |

```mermaid
flowchart TD
    A["Select medium for a link"] --> B{"Distance over 100 m?"}
    B -- "Yes" --> F["Fiber"]
    B -- "No" --> C{"Severe EMI, high voltage, or lightning exposure?"}
    C -- "Yes" --> F
    C -- "No" --> D{"Ground potential difference between ends, for example separate buildings?"}
    D -- "Yes" --> F
    D -- "No" --> E{"Device needs PoE and has only a copper port?"}
    E -- "Yes" --> G["Shielded industrial copper"]
    E -- "No" --> H["Copper or fiber based on cost and device ports"]
```

### Worked Example: Plant Backbone Between Two Buildings

**Requirements**

- A PLC network in Building A must connect to remote I/O and a supervisory station in Building B, 650 m away.
- The buildings have separate grounding systems.
- The link must carry 1 Gbit/s and support a redundant path.
- The cable run passes through an underground duct.

**Design**

| Decision | Choice | Reason |
| --- | --- | --- |
| Medium | Single-mode OS2 fiber, loose-tube, water-blocked, armored | Distance, isolation, underground route |
| Optics | 1000BASE-LX SFP with LC connectors on managed industrial switches | 650 m exceeds multimode reach for some fiber grades, and single-mode gives margin and upgrade room |
| Redundancy | Two fiber pairs on diverse duct routes, using RSTP or the plant ring protocol | Survives one cable cut |
| Termination | Fusion-spliced pigtails in splice trays at both ends, LC patch cords to the switches | Low and stable loss |
| Test | OLTS in both directions and OTDR trace, at 1310 and 1550 nm | Certification and baseline for future diagnosis |

**Budget check**

| Parameter | Value |
| --- | --- |
| Transmitter minimum output power | −9.5 dBm |
| Receiver sensitivity | −19 dBm |
| Fiber attenuation at 1310 nm | 0.4 dB/km (design value) |
| Length | 0.65 km |
| Fusion splices | 2 at 0.1 dB each |
| Connector pairs | 4 at 0.5 dB each (two patch panels, two switch connections) |

$$P_{budget} = -9.5 - (-19) = 9.5\ \text{dB}$$



$$L_{link} = 0.4 \times 0.65 + 2 \times 0.1 + 4 \times 0.5 = 0.26 + 0.20 + 2.00 = 2.46\ \text{dB}$$



$$M = 9.5 - 2.46 = 7.04\ \text{dB}$$

**Output:** The margin of about 7 dB exceeds a 3 dB requirement. The maximum received power must also be checked against the receiver's overload limit, since the link is short. Use the transmitter's maximum output figure from the datasheet in that calculation, and add an attenuator if needed.

**Commissioning checklist**

1. Inspect and clean every connector end-face before mating.
2. Test each fiber with OLTS in both directions and with OTDR, and record the results.
3. Verify polarity and link LEDs on both ends.
4. Read DDM values and record the baseline Tx and Rx power.
5. Pull each fiber path in turn and measure the failover time of the redundancy protocol, comparing it with the application watchdog timeout.
6. Store test reports, fiber maps, and labeling documentation.

### Common Pitfalls and Gotchas

1. **Dirty connectors.** The leading cause of fiber link faults. Always inspect, clean, and re-inspect before mating, and keep dust caps on.
2. **Mismatched fiber and transceiver.** A single-mode transceiver on multimode fiber (or the reverse), or a wavelength mismatch, produces no link or marginal performance.
3. **Reversed polarity.** Tx connected to Tx and Rx to Rx gives no link. Swap the strands at one end.
4. **Ignoring receiver overload.** Short single-mode links with strong transmitters can saturate the receiver. Check maximum received power, not just the minimum.
5. **Mating APC to UPC connectors.** Different end-face geometry causes high loss and can damage ferrules.
6. **No budget margin.** Designs that meet the budget on paper with no allowance for aging, repair splices, and re-mating fail after the first repair.
7. **Violating bend radius.** Tight bends in cabinets cause macrobend loss, sometimes only at 1550 nm, which can look like a mysterious wavelength-dependent fault.
8. **Mixing 50 µm and 62.5 µm multimode.** Causes asymmetric loss and unreliable links.
9. **Forgetting speed and duplex settings on 100BASE-FX.** Without autonegotiation, a mismatch causes poor throughput and errors.
10. **Looking into live fiber.** Invisible infrared light can injure the eye. Treat every fiber as live and test with instruments.
11. **Testing with the wrong reference method.** An incorrectly referenced loss test gives wrong results. Follow the specified method.
12. **Single-direction OTDR testing.** Gainers and differences in backscatter coefficient make one-direction splice loss readings unreliable. Test in both directions and average.
13. **Underestimating moving-machine requirements.** Standard fiber cable fails quickly in a drag chain. Use cable explicitly rated for continuous flexing, and check the limits.
14. **Assuming fiber is always faster.** Propagation delay in fiber is about 5 µs per km, and media converters and transceivers add their own latency. Include them in timing calculations for isochronous systems.
15. **Using non-compliant or third-party SFPs without checking vendor support.** Some switches reject or limit modules that they do not recognize, and temperature ratings may not suit industrial cabinets.
16. **Exposed unused ports.** Open ports without dust caps accumulate contamination, and open IP67 ports lose their ingress protection.
17. **Treating redundancy as complete without diversity.** Two fibers in the same cable or duct share a single point of failure, so use separate routes where redundancy is critical.

All behavior described in this reference is generalized. Reach, attenuation, power, loss, and timing values vary by standard edition, fiber grade, transceiver, vendor, and installation conditions, so confirm each specific figure against the current standards, the fiber and cable specification, and the transceiver and device datasheets.

**Conclusion**

Fiber optic links extend industrial Ethernet beyond the limits of copper, adding long reach, immunity to electromagnetic interference, and galvanic isolation between buildings and machines. A sound link design starts with the correct fiber type and transceiver pairing, applies a loss and power budget with adequate margin (while also checking receiver overload and bandwidth limits), selects cable construction and connectors suited to the environment, and follows strict cleaning, handling, and bend-radius practice. Verification with OLTS and OTDR testing, a recorded baseline of live optical power through transceiver diagnostics, and documented, diverse routing for redundant paths turn a fiber installation into a dependable part of the plant's control network.

**Related Topics**

- Ethernet standards and copper cabling for industrial networks
- Network topologies and ring redundancy protocols (MRP, DLR, RSTP, HSR, PRP)
- SFP transceivers, media converters, and managed industrial switches
- Fiber splicing, OTDR analysis, and certification testing
- Plastic optical fiber (POF) and PCF in machine-level networks
- Electromagnetic compatibility, grounding, and surge protection
- Wavelength-division multiplexing (CWDM and DWDM) for plant backbones
- Time-Sensitive Networking (TSN) and deterministic Ethernet over fiber
- Optical safety in hazardous areas (IEC 60079-28 and IEC 60825)
- Network documentation, labeling, and commissioning practice