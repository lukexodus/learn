## Fiber Optic PROFIBUS and Optical Links


### Overview

PROFIBUS DP normally runs on a shielded twisted-pair **RS-485** physical layer. Copper has limits that fiber removes: segment length shrinks as baud rate rises, electromagnetic interference (EMI) can corrupt telegrams, and ground potential differences between plant areas can damage transceivers or inject noise. **Fiber-optic PROFIBUS** replaces some or all copper trunk runs with optical fiber while the stations on each end continue to speak ordinary RS-485 PROFIBUS.

Fiber is introduced through **optical link modules (OLM)**, **optical link plugs (OLP)**, and **fiber-capable repeaters or couplers**. These devices convert between the RS-485 electrical signal and light pulses, and they are transparent to the PROFIBUS protocol: no change is needed in the master, slaves, or GSD files. They do, however, add signal delay, so the bus timing parameters must be adjusted.

**Reasons to use fiber:**

- **Galvanic isolation:** no electrical connection exists between plant areas, so ground loops and ground potential differences are eliminated.
- **EMI immunity:** light is unaffected by electromagnetic fields from drives, welders, and switching equipment.
- **Lightning and surge protection:** fiber does not carry surge energy between buildings.
- **Distance:** glass fiber spans kilometers, far beyond the 100 m copper limit at 12 Mbit/s.
- **Explosion-hazard separation and corrosion resistance:** useful in hazardous or chemically aggressive areas (always subject to the applicable certification of the specific device).
- **Redundant topologies:** ring structures with automatic switchover.

**Trade-offs:** higher component cost, specialized termination and installation skills, added latency per optical hop, and the need for a separate power supply at the optical module.

---

### Optical Physical Layer Fundamentals

#### Signal Conversion

An optical link module contains a transmitter (LED or laser diode) and a receiver (photodiode) for each optical port, plus RS-485 transceivers on its electrical port. The PROFIBUS telegram is not decoded: the module detects the start of activity on one side, converts the bit stream, and forwards it, much as an RS-485 repeater does.

PROFIBUS uses **NRZ** (non-return-to-zero) coding, with an idle state on the line. Optical links must therefore represent three conditions: logic 1, logic 0, and idle. Many OLMs use **light on / light off** keying, where light is present during one logic level and absent during the other, and the module's electronics distinguish idle from data by timing and by signal state. Exact encoding is vendor-specific.

#### Fiber Types

| Fiber type | Core / cladding | Typical wavelength | Typical reach | Typical use |
| --- | --- | --- | --- | --- |
| Plastic optical fiber (POF) | 980 µm / 1000 µm | ~650 nm (red LED) | Tens of meters (about 50 m) | Inside cabinets, short machine-level runs |
| Polymer-clad silica / hard-clad silica (HCS, PCF) | 200 µm / 230 µm | ~650 nm | Up to about 400 m | Plant-floor runs, tougher than POF |
| Glass multimode (gradient index) | 50/125 µm or 62.5/125 µm | 850 nm | Up to a few kilometers | Building and campus links |
| Glass single-mode | 9/125 µm | 1300 nm or 1310 nm | Tens of kilometers (product-dependent) | Long-haul and campus-wide links |

All figures above are typical and vary by product. The data sheet's **optical power budget** governs the real limit.

**Connector types** include BFOC/ST (bayonet), SC, SC-RJ, and the Simplex/Duplex connectors used with POF and PCF. The connector must match the module's port.

#### Optical Power Budget

The power budget determines whether a link works. The link attenuation, including all losses, must stay below the budget between transmitter output power $P_{TX}$ and receiver sensitivity $P_{RX,min}$, with a safety reserve:

$$P_{budget}=P_{TX}-P_{RX,min}$$



$$A_{link}=\alpha\,\ell+N_{conn}\,A_{conn}+N_{splice}\,A_{splice}$$



$$A_{link}+M_{sys}\le P_{budget}$$

where:

- $\alpha$ is the fiber attenuation in dB/km,
- $\ell$ is the link length in km,
- $N_{conn}$ and $A_{conn}$ are the number and loss of connector pairs (dB),
- $N_{splice}$ and $A_{splice}$ are the number and loss of splices (dB),
- $M_{sys}$ is the system margin covering aging, temperature, repairs, and contamination (commonly 3 dB or more, depending on the manufacturer).

**Example:** a glass multimode link with the following assumed values (illustrative, taken from no specific product):

- $P_{TX}=-15$ dBm and $P_{RX,min}=-31$ dBm, so $P_{budget}=16$ dB
- Fiber: 3.0 dB/km at 850 nm, length 2.0 km, so 6.0 dB
- Two connector pairs at 0.5 dB each, so 1.0 dB
- Four splices at 0.1 dB each, so 0.4 dB
- $A_{link}=6.0+1.0+0.4=7.4$ dB
- With $M_{sys}=3$ dB, the total is 10.4 dB, which is below 16 dB, so the link is feasible with 5.6 dB spare.

Also respect the **maximum receiver input power**: very short links with strong transmitters can overload the receiver, and some modules require an optical attenuator or an adjustable output power setting.

---

### Optical Link Components

#### Optical Link Modules (OLM)

An OLM is a DIN-rail or cabinet-mounted device with:

- **One RS-485 port** (typically a 9-pin D-sub) that connects to a PROFIBUS segment,
- **Two or more optical ports** for fiber trunks,
- An **external 24 V DC supply** (often with redundant supply inputs),
- **Switches or software settings** for baud rate range, fiber type, link-monitoring mode, and signal-quality thresholds,
- **LEDs** and a **signalling contact** (relay) for diagnostics.

Typical OLM families offer 2, 3, or 4 optical channels, giving star, line, and ring topologies. An OLM is not a PROFIBUS station: it has no address and is not visible to the master.

#### Optical Link Plugs (OLP)

An OLP is a small module that plugs directly into the 9-pin D-sub connector of a station. It converts that station's RS-485 port to a POF or PCF fiber pair. It is typically powered from the station's 5 V pin, so no separate supply is required. Each OLP provides one fiber-pair link, which makes it suitable for a line of devices connected by short plastic or HCS fiber. Specific models limit the baud rate and the number of OLPs in series.

#### Fiber-Optic Repeaters and Couplers

Some repeaters offer one copper port and one fiber port, or two fiber ports. Field-rated (IP65/IP67) variants support distributed installations. Behavior is similar to an OLM but may lack ring or redundancy features.

#### Media Converters and Segment Couplers

Fiber media converters are also used to extend PROFIBUS PA or DP/PA segments in process plants, and some intrinsically safe variants exist for hazardous areas. Always follow the device certification and applicable standards.

---

### Topologies

#### Star Topology

A central OLM with several optical channels connects to remote OLMs, each serving a copper segment.

- Advantages: a failed branch does not interrupt the others, simple to extend, and easy to troubleshoot.
- Disadvantage: the central OLM is a single point of failure.

#### Line (Bus) Topology

OLMs are chained in series, each with two optical ports (one upstream, one downstream) and one electrical port.

- Advantages: minimal fiber, natural for linear plants such as conveyors and pipelines.
- Disadvantages: every OLM on the path adds delay, and a break or power failure cuts off everything downstream.

#### Ring Topology (Redundant)

OLMs are arranged in a closed loop. If a fiber break or OLM failure occurs, the ring reconfigures into a line.

- Advantages: a single fault does not interrupt communication, and the break can be reported via the signalling contact.
- Disadvantages: more fiber and OLM channels, and the **switchover time** during reconfiguration can reach a significant fraction of the watchdog time (see timing).

In a typical ring implementation, one OLM acts as the ring monitor (in some product families, any OLM can be set to be the redundancy manager, while in others all members are equal). The details depend on the product.

#### Redundant Optical Rings with Master Redundancy

Optical rings protect the physical path, while PROFIBUS **master redundancy** or **segment-coupler redundancy** protect against equipment failure. A fully redundant architecture typically uses both.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Redundant optical ring with copper segments (svg_diagram)</title>
<rect width="760" height="360" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#000000">Redundant Optical Ring with Copper Segments (svg_diagram)</text>
<rect x="160" y="60" width="440" height="230" rx="30" ry="30" fill="none" stroke="#1565c0" stroke-width="3" stroke-dasharray="8 4" />
<text x="380" y="180" text-anchor="middle" fill="#1565c0">Optical ring (fiber pairs)</text>
<rect x="335" y="44" width="90" height="34" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="380" y="65" text-anchor="middle" fill="#000000">OLM 1</text>
<rect x="555" y="150" width="90" height="34" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="600" y="171" text-anchor="middle" fill="#000000">OLM 2</text>
<rect x="335" y="272" width="90" height="34" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="380" y="293" text-anchor="middle" fill="#000000">OLM 3</text>
<rect x="115" y="150" width="90" height="34" fill="#fde9c9" stroke="#333333" stroke-width="2" />
<text x="160" y="171" text-anchor="middle" fill="#000000">OLM 4</text>
<line x1="380" y1="44" x2="380" y2="30" stroke="#333333" stroke-width="2" />
<rect x="350" y="34" width="60" height="0" fill="none" />
<line x1="645" y1="167" x2="700" y2="167" stroke="#333333" stroke-width="3" />
<rect x="700" y="140" width="50" height="54" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="725" y="162" text-anchor="middle" fill="#000000">Slaves</text>
<text x="725" y="178" text-anchor="middle" fill="#000000">Seg. B</text>
<line x1="115" y1="167" x2="60" y2="167" stroke="#333333" stroke-width="3" />
<rect x="10" y="140" width="50" height="54" fill="#dbe9f7" stroke="#333333" stroke-width="2" />
<text x="35" y="162" text-anchor="middle" fill="#000000">Master</text>
<text x="35" y="178" text-anchor="middle" fill="#000000">Seg. A</text>
<line x1="380" y1="306" x2="380" y2="330" stroke="#333333" stroke-width="3" />
<rect x="340" y="330" width="80" height="26" fill="#e8f5e9" stroke="#333333" stroke-width="2" />
<text x="380" y="347" text-anchor="middle" fill="#000000">Slaves Seg. C</text>
</svg>

In the diagram, each OLM connects its local RS-485 copper segment (with terminations at the segment ends) and passes traffic around the ring in both directions.

---

### Timing Impact of Optical Links

#### Sources of Delay

Each optical hop adds:

- **Signal propagation in fiber:** about 5 µs/km (refractive index around 1.46–1.5, so roughly 4.9–5.0 ns/m),
- **Conversion delay:** the time for the OLM electronics to detect, regenerate, and retransmit the signal. This is specified by the vendor, often as a number of bit times or microseconds, and typically differs for the electrical-to-optical and optical-to-electrical directions.
- **Direction switching:** the module needs time to detect which side is transmitting and to release the other side.

Because PROFIBUS is a request/response protocol, each request and response crosses every OLM on the path, so the delay is counted **twice**.

#### Slot Time and Related Parameters

The master retries after a timeout equal to the **slot time** $T_{SL}$. A simplified lower bound on the slot time is

$$T_{SL}\gtrsim T_{SDR(max)}+2\,T_{TD}+T_{SM}$$

where $T_{SDR(max)}$ is the maximum station delay of responder, $T_{TD}$ is the one-way transmission delay including all cable, repeater, and optical delays, and $T_{SM}$ is a safety margin. A more exact accounting must also include the sync time and the master's own processing.

The one-way delay across a path is approximately

$$T_{TD}=\ell_{cu}\,t_{cu}+\ell_{fo}\,t_{fo}+\sum_{i=1}^{N_{OLM}}t_{OLM,i}$$

where $t_{cu}\approx5$ ns/m, $t_{fo}\approx5$ ns/m for glass, and $t_{OLM,i}$ is the delay of each module as given by its manufacturer.

#### Worked Example

**Scenario:** 12 Mbit/s network. A one-way path crosses 2 OLM pairs, meaning 4 OLM conversions in total (copper-to-fiber and fiber-to-copper at each end of two fiber links), 300 m of copper in total, and 1.5 km of fiber.

Assume (for illustration only) each OLM conversion adds 3 bit times at 12 Mbit/s.

- $T_{bit}=1/12\text{ MHz}=83.3$ ns
- OLM delay: $4\times3\times83.3\text{ ns}=1.0\ \mu s$
- Copper: $300\times5\text{ ns}=1.5\ \mu s$
- Fiber: $1500\times5\text{ ns}=7.5\ \mu s$
- $T_{TD}=1.0+1.5+7.5=10.0\ \mu s$ (about 120 bit times)
- The delay contribution to slot time is $2\,T_{TD}=20\ \mu s$ (about 240 bit times).

The slot time must therefore be raised by roughly 240 bit times compared with a pure single-segment copper network of similar station counts. The OLM conversion figure above is an assumed, vendor-dependent value labelled **[Inference]** for the purpose of the example, and the actual number must come from the data sheet.

Engineering tools (for example, the master's configuration software) allow entering the number of OLMs or repeaters and the fiber length, and compute $T_{SL}$, $T_{TR}$, and the min/max $T_{SDR}$ accordingly.

#### Ring Switchover Time and Watchdog

When a ring breaks, the OLMs detect loss of light or link-monitoring failure and reconfigure. During that time, telegrams can be lost. The **switchover time** must be shorter than the **watchdog (response monitoring) time** of the slaves; otherwise slaves may go to a safe state or fail. Increase the watchdog time at the master to cover switchover, or select the OLM monitoring mode that minimizes reconfiguration. Typical specifications quote switchover times in the millisecond range, but they depend on the product, baud rate, and ring size.

---

### Link Monitoring and Diagnostics

Optical link modules provide several diagnostic mechanisms, depending on the product:

- **LED indicators:** show power, link status per port, signal quality, and which side is transmitting.
- **Signalling contact (relay):** opens or closes on loss of power, fiber break, low signal quality, or ring redundancy loss. Wire it to a PLC input so faults are reported to the control system.
- **Signal quality measurement:** estimated optical receive level or bit-error indicator, often shown as a traffic-light style LED (good, marginal, poor).
- **Link monitoring modes:** the module sends periodic test pulses or monitors idle light and detects a broken fiber even when no PROFIBUS telegram is active.
- **Diagnostic repeaters and management:** some product lines expose diagnostics through SNMP, web interfaces, or proprietary tools; availability varies.

#### Idle-State Handling

With **light-on-idle** or **light-off-idle** conventions, monitoring behavior differs: with light-off-idle (typical for point-to-point links), a break is indistinguishable from idle unless a monitoring pulse is used. Enable the module's monitoring mode on ring and line topologies so the link can detect breaks and trigger redundancy switching.

#### Typical Troubleshooting Table

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Link LED off | Dead fiber, reversed TX/RX, no power | Check polarity (TX to RX), connectors, and supply |
| Signal quality LED in warning | Dirty connector, excessive bend, aging fiber, low margin | Clean connectors, inspect bend radius, measure with OTDR or power meter |
| Frequent retries or errors after commissioning | Bus parameters not updated for OLM delay | Recalculate slot time and related parameters |
| Receiver overload (strong signal) | Short link with high-output transmitter | Use attenuator or lower-power setting |
| Intermittent errors with temperature changes | Marginal power budget, connector problem | Increase margin, re-terminate connector |
| Ring does not reconfigure | Wrong redundancy mode, mixed OLM versions | Check mode, firmware, and manufacturer compatibility |
| Slaves drop out at ring failure | Watchdog shorter than switchover time | Increase watchdog time |

---

### Installation Practices

#### Cabling and Handling

- Respect the **minimum bend radius** (often about 10 times the cable diameter under installation load and around 5 times, or larger, in static operation; follow the cable data sheet).
- Respect the **maximum pulling force** and avoid crushing, kinking, and twisting.
- Use **strain relief** on cables and protect fiber against rodents and mechanical damage where needed (armored cable or conduit).
- Keep fiber ends **clean and capped** until connection. Contamination is the most common cause of poor links.
- Inspect connectors with a microscope or inspection scope, and clean with lint-free wipes and approved cleaning tools.

#### Termination and Splicing

- **Fusion splicing** gives the lowest loss (about 0.05 to 0.1 dB) and is the standard method for glass fiber.
- **Mechanical splices and field-installable connectors** are convenient but typically have higher and less consistent loss.
- POF and some PCF connectors can be terminated in the field with simple crimp-and-cut tools, but loss depends strongly on the quality of the cut and polish.
- Document each splice and connector in a fiber test report.

#### Testing

- **Optical power meter and light source:** measure end-to-end insertion loss and compare it with the power budget.
- **OTDR (optical time-domain reflectometer):** locates breaks, bends, and bad splices, and measures loss per event. Dead zones near the instrument may need launch cables.
- **Visual fault locator:** a red laser that reveals breaks and tight bends in short runs, mainly for POF and short glass links.

#### Power and Grounding

- Provide the OLM with a **stable 24 V DC supply** within the specified tolerance. Where available, connect both supply inputs for redundancy, from separate power sources.
- Since fiber is galvanically isolating, **ground each copper segment locally** according to PROFIBUS installation practice, and do not bond shields across fiber links.
- Terminate each copper segment at both ends, and remember that an OLM's RS-485 port is a segment end if the OLM is placed at the end of a copper line, so its termination must be enabled (or an external terminator installed). The OLM's own 5 V supply for the terminator is independent of field devices, which avoids the powered-termination problem.

---

### Design Procedure

```mermaid
flowchart TD
    A["Identify areas needing fiber: EMI, distance, isolation, or ring redundancy"] --> B["Select topology: star, line, or ring"]
    B --> C["Choose fiber type and connectors for each link"]
    C --> D["Calculate optical power budget per link with margin"]
    D --> E{"Budget met?"}
    E -- "No" --> F["Change fiber type, shorten link, or reduce connectors and splices"]
    F --> D
    E -- "Yes" --> G["Select OLM models, check baud rate support and port count"]
    G --> H["Count OLMs and fiber length on the longest path"]
    H --> I["Update bus parameters: slot time, TTR, TSDR, watchdog"]
    I --> J{"Ring topology?"}
    J -- "Yes" --> K["Check switchover time against watchdog time"]
    J -- "No" --> L["Plan terminations on copper segments"]
    K --> L
    L --> M["Install, splice, and test with power meter and OTDR"]
    M --> N["Commission, wire signalling contacts, and document"]
```

#### Step-by-Step

1. **Identify the fiber need** (EMI, distance beyond copper limits, isolation, lightning protection, or redundancy).
2. **Choose the topology** (star, line, or ring) according to availability requirements and plant layout.
3. **Select fiber type** per link from distance and environment: POF or PCF for short runs, glass multimode for building and campus, single-mode for long distances.
4. **Compute the optical power budget** for every link, including connector and splice losses, and a system reserve.
5. **Pick OLM models** that support the required baud rate (including 12 Mbit/s if used), fiber type, and number of ports. Check that OLMs from different vendors are compatible if mixed.
6. **Count OLM hops and fiber length** on the longest path between any master and slave, then enter them in the engineering tool.
7. **Set bus parameters**, including slot time, TSDR limits, target rotation time, and watchdog.
8. **Verify the switchover time** if a redundant ring is used.
9. **Plan copper-segment terminations** and cable lengths per baud rate on each copper segment.
10. **Install, test, and document** the fiber with power meter or OTDR results, OLM settings, and the diagnostic wiring.

#### Worked Example: Plant with Two Buildings

**Requirement:** a master in Building A at 1.5 Mbit/s, with 40 slaves in Building A and 40 slaves in Building B, 800 m apart, with a strong EMI environment between the buildings.

- Copper in each building stays within the 200 m segment length at 1.5 Mbit/s.
- A single glass multimode fiber pair of 800 m connects an OLM in Building A to an OLM in Building B.
- The fiber link provides isolation and EMI immunity between buildings.
- Each OLM's RS-485 port is the end of its building's copper segment, so termination is enabled at that port, and powered from the OLM supply.
- Optical budget (illustrative): $A_{link}=0.8\times3.0+2\times0.5+0.2=3.6$ dB, plus 3 dB margin gives 6.6 dB, which is well within a typical multimode OLM budget of around 15 dB or more.
- Bus parameters are recalculated for two OLM conversions each way plus 800 m of fiber ($800\times5\text{ ns}=4\ \mu s$ one way).
- Each building has fewer than 32 loads per copper segment, because OLM ports count as one load.

---

### Fiber-Optic PROFIBUS PA and Process Plants

PROFIBUS PA (MBP at 31.25 kbit/s) is normally copper, with power over the bus. Fiber is used on the **DP side** of DP/PA links and segment couplers: long distances between a control room and remote field junction boxes are bridged with an OLM on the DP network, and the PA segment is kept short and local. A fiber link cannot carry bus power for field devices, so PA segment couplers or DP/PA links always power the PA segment locally.

In hazardous areas, an optical link physically separates the explosive atmosphere from the control room. Devices and fibers must carry appropriate certification (for example, ATEX or IECEx) for the zone. Optical radiation power limits for hazardous areas are set by standards such as IEC 60079-28, and product certificates should be consulted.

---

### Standards and Interoperability Notes

- PROFIBUS fiber guidelines are published by PI (PROFIBUS & PROFINET International) in installation and design documentation, which also covers optical network design and OLM use. Consult the current PI guideline for definitive requirements.
- The **IEC 61158 / IEC 61784** series defines PROFIBUS physical layers. The RS-485 physical layer (Type 3 in IEC 61158) is combined with vendor optical modules, so optical link behavior is largely **vendor-specific**, not fully standardized for interoperability between manufacturers. [Inference] Mixing OLMs from different manufacturers in one link or ring is generally risky and often unsupported, so plan to use one family across a ring.
- Fiber cabling must follow general standards such as IEC 60793 (fibers), IEC 60794 (cables), and IEC 61754 (connectors), and structured cabling practices.
- Optical safety: LED sources in these modules are low-hazard, but laser-based single-mode modules may fall under laser safety classes (IEC 60825-1). Do not look into the end of a live fiber.

---

### Comparison: Copper vs Fiber PROFIBUS

| Aspect | Copper RS-485 | Fiber (OLM/OLP) |
| --- | --- | --- |
| Max segment at 12 Mbit/s | 100 m | Up to km (glass), product-dependent |
| EMI immunity | Moderate (shielding dependent) | Excellent |
| Galvanic isolation | None (unless isolated repeater) | Inherent |
| Added delay per hop | Low (repeater) | Higher (conversion plus fiber) |
| Cost | Low | Higher |
| Redundancy | Needs extra cabling and devices | Ring topologies available |
| Field termination | Simple | Needs skill and tools |
| Power over cable | Not on RS-485 DP | Not possible |
| Typical use | Machines, cabinets, short runs | Plant backbones, EMI zones, long distance |

---

**Key Points**

- Fiber-optic PROFIBUS uses **OLMs, OLPs, or fiber repeaters** to convert between RS-485 and light. The protocol, GSD files, and addresses are unchanged.
- Fiber provides **galvanic isolation, EMI immunity, and long reach**, at higher cost and with extra delay.
- The **optical power budget** (transmit power minus receiver sensitivity, against fiber, connector, and splice losses plus a margin) must be met on every link.
- Supported **topologies** are star, line, and redundant ring.
- Every OLM and fiber kilometer adds delay, so **slot time and related bus parameters must be recalculated**, counting the delay in both directions.
- For rings, the **switchover time** must be shorter than the slaves' **watchdog time**.
- Each **copper segment** attached to an OLM still needs correct termination, and the OLM provides independent power for it.
- Optical module behavior and interoperability are **vendor-specific**, so use one product family per link or ring and follow the data sheet.
- Wire the OLM **signalling contact** to the PLC for fault reporting.
- Test installed fiber with a **power meter and OTDR**, and keep connectors clean.

**Conclusion**

Fiber-optic PROFIBUS extends the network beyond copper's distance and EMI limits and separates plant areas electrically, while leaving the protocol itself unchanged. Reliable designs depend on a correct optical power budget, careful topology selection, updated timing parameters that include all optical delays, and attention to ring switchover versus watchdog time. Because exact figures such as conversion delay, optical budgets, and switchover times are product-specific, treat the numbers here as illustrative and take final values from the chosen module's documentation.

**Related Topics**

- PROFIBUS bus parameters and timing (slot time, TSDR, TTR, watchdog) in detail
- PROFIBUS redundancy: media redundancy, master redundancy, and segment coupler redundancy
- DP/PA links, segment couplers, and FISCO design
- RS-485-IS and intrinsically safe PROFIBUS
- Fiber-optic fundamentals: attenuation, dispersion, connectors, and splicing
- OTDR and optical power meter testing methods
- PROFIBUS diagnostics: signal quality, bus analyzers, and telegram statistics
- Industrial Ethernet fiber links (PROFINET) for comparison