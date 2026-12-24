## Fieldbus Physical Layer Types


### Overview

The physical layer (PhL) of a fieldbus corresponds to layer 1 of the OSI model. It defines how raw bits are turned into signals on a medium, and how stations connect, power, terminate and isolate themselves from that medium. It covers the electrical or optical signaling, the bit encoding, the cable and connector types, the topology limits, the data rates and the maximum lengths. It also covers whether the same wires can carry power, and how the system behaves in hazardous areas.

Fieldbus physical layers are specified in the **IEC 61158-2** part of the IEC 61158 series (as numbered PhL Types), in referenced standards such as TIA/EIA-485, ISO 11898 and IEEE 802.3, and in the installation guidance of **IEC 61918** and the IEC 61784-5 series. IEC 61784 profiles then pick which physical layer options a device family must implement. Physical layers fall into a few main categories:

1. Differential serial buses (RS-485 and CAN)
2. Bus-powered two-wire buses (Manchester Bus Powered, AS-Interface, Single Pair Ethernet)
3. Analog overlay signaling (HART)
4. Ethernet-based copper and optical links
5. Special media (optical fiber, coaxial cable, wireless)

### Terminology Refresher

- **IEC 61158 Type:** a numbered fieldbus protocol specification in the IEC 61158 series. Each Type can define its own PhL options, for example Type 1, Type 3 or Type 12.
- **Medium Attachment Unit (MAU):** the transceiver circuitry that couples a station to the transmission medium.
- **Segment:** a section of the bus bounded by terminations, which may be joined to other segments by repeaters.
- **Trunk and spur (drop):** the trunk is the main cable run, and a spur is a short branch from the trunk to a device.
- **Signal encoding (line coding):** the method used to represent bits as signal transitions, for example NRZ, Manchester, 4B/5B with MLT-3 or PAM-3.
- **Galvanic isolation:** electrical separation between the bus interface and the device electronics, which blocks ground loops and common-mode surges.

### Physical Layer Attributes

Every fieldbus physical layer is characterized by the same set of attributes.

| Attribute | Meaning |
| --- | --- |
| Medium | Twisted pair, coaxial cable, optical fiber, wireless |
| Signaling | Voltage mode, current mode, differential, optical intensity |
| Encoding | NRZ, Manchester, MLT-3, PAM-3, PAM-5 |
| Data rate | From 31.25 kbit/s up to gigabit range |
| Topology | Line (bus), tree, ring, star, daisy chain |
| Maximum length | Depends on data rate, cable type and number of stations |
| Power delivery | Separate supply or power over the data pair |
| Hazardous-area support | Intrinsic safety concepts such as FISCO |
| Connectors | Screw terminals, D-sub, M12, RJ45, optical connectors |

The following diagram groups the physical layers covered in this section.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img">
<title>Fieldbus Physical Layer Taxonomy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<rect x="230" y="14" width="300" height="40" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="380" y="39" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Fieldbus Physical Layers (svg_diagram)</text>
<line x1="380" y1="54" x2="380" y2="82" stroke="#444444" stroke-width="2" />
<line x1="88" y1="82" x2="672" y2="82" stroke="#444444" stroke-width="2" />
<line x1="88" y1="82" x2="88" y2="104" stroke="#444444" stroke-width="2" />
<line x1="234" y1="82" x2="234" y2="104" stroke="#444444" stroke-width="2" />
<line x1="380" y1="82" x2="380" y2="104" stroke="#444444" stroke-width="2" />
<line x1="526" y1="82" x2="526" y2="104" stroke="#444444" stroke-width="2" />
<line x1="672" y1="82" x2="672" y2="104" stroke="#444444" stroke-width="2" />
<rect x="20" y="104" width="136" height="44" rx="8" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="2" />
<text x="88" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Differential serial</text>
<rect x="20" y="152" width="136" height="150" rx="8" fill="#f6fbf7" stroke="#1e7a3c" stroke-width="1" />
<text x="88" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RS-485 bus</text>
<text x="88" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CAN (ISO 11898-2)</text>
<text x="88" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NRZ-based bits</text>
<text x="88" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">120 ohm termination</text>
<text x="88" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Multi-drop line</text>
<rect x="166" y="104" width="136" height="44" rx="8" fill="#fff4e5" stroke="#b86e00" stroke-width="2" />
<text x="234" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Bus-powered pair</text>
<rect x="166" y="152" width="136" height="150" rx="8" fill="#fffaf2" stroke="#b86e00" stroke-width="1" />
<text x="234" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MBP 31.25 kbit/s</text>
<text x="234" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">AS-Interface</text>
<text x="234" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10BASE-T1L / APL</text>
<text x="234" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Power and data</text>
<text x="234" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">on one pair</text>
<rect x="312" y="104" width="136" height="44" rx="8" fill="#fde8e8" stroke="#a02020" stroke-width="2" />
<text x="380" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Analog overlay</text>
<rect x="312" y="152" width="136" height="150" rx="8" fill="#fef6f6" stroke="#a02020" stroke-width="1" />
<text x="380" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HART (Bell 202 FSK)</text>
<text x="380" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1200 bit/s</text>
<text x="380" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">+/-0.5 mA on 4-20 mA</text>
<text x="380" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Coexists with the</text>
<text x="380" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">analog signal</text>
<rect x="458" y="104" width="136" height="44" rx="8" fill="#f1e8fd" stroke="#6a2fa0" stroke-width="2" />
<text x="526" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Ethernet-based</text>
<rect x="458" y="152" width="136" height="150" rx="8" fill="#f9f5fe" stroke="#6a2fa0" stroke-width="1" />
<text x="526" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">100/1000BASE-T</text>
<text x="526" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fiber FX / SX / LX</text>
<text x="526" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">M12 or RJ45</text>
<text x="526" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Line, ring, star</text>
<text x="526" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Point-to-point links</text>
<rect x="604" y="104" width="136" height="44" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="2" />
<text x="672" y="131" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Special media</text>
<rect x="604" y="152" width="136" height="150" rx="8" fill="#fafafa" stroke="#666666" stroke-width="1" />
<text x="672" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fiber, POF, HCS</text>
<text x="672" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Coax (ControlNet)</text>
<text x="672" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Wireless 802.15.4</text>
<text x="672" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">EMC immunity or</text>
<text x="672" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">mobility</text>
</svg>

### RS-485 (TIA/EIA-485)

RS-485 is a balanced differential signaling standard for multi-drop serial links. It is the most widespread fieldbus physical layer at the controller and device level. It is used by PROFIBUS DP (IEC 61158 Type 3), Modbus RTU, P-NET (Type 4), INTERBUS (Type 8) and CC-Link (Type 18) [Unverified: exact PhL Type assignments should be confirmed against the IEC 61158-2 edition in force].

**Key characteristics**

- Two signal wires (A and B) carry a differential voltage. A shield and ground reference are normally added.
- The line is a bus (daisy chain) that must be terminated at both physical ends with its characteristic impedance.
- A driver must be able to drive a 54 Ω load: two 120 Ω terminators in parallel give 60 Ω, and the receivers add a small extra load.
- Receivers typically detect a differential threshold of ±200 mV, which gives good noise immunity.
- PROFIBUS DP sends asynchronous NRZ characters of 11 bits each (start bit, 8 data bits, even parity, stop bit).

The following table gives the commonly published maximum segment length versus data rate for PROFIBUS DP over Type A cable (150 Ω shielded twisted pair, 0.34 mm²).

| Data rate | Max segment length |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, 12 Mbit/s | 100 m |

Up to 32 stations can share a segment, and repeaters extend the network (the PROFIBUS address range allows 126 stations in total). Spur lines should be avoided at rates above about 1.5 Mbit/s, because their reflections corrupt the high-speed signal edges. Values vary with cable quality and installation, so always check the vendor installation guide.

### Manchester Bus Powered (MBP, IEC 61158-2 Type 1)

MBP is the intrinsically safe, bus-powered physical layer of FOUNDATION Fieldbus H1 and PROFIBUS PA. It runs at 31.25 kbit/s over a two-wire shielded twisted pair that carries both data and power.

**Key characteristics**

- **Encoding:** Manchester, which is self-clocking and has no DC component. Because the signal has no DC component, it can ride on top of the supply voltage.
- **Transmission:** a transmitting device modulates its current by about ±9 mA, which produces a voltage signal of roughly 0.75 to 1.0 V peak-to-peak across the bus impedance. Receivers detect that voltage.
- **Power:** the bus supply is typically 9 to 32 V DC through a power conditioner, so field devices need no separate power wiring.
- **Termination:** a terminator of about 100 Ω in series with about 1 µF at each end of the trunk.
- **Cable:** Type A (shielded twisted pair, nominal 100 Ω at 31.25 kHz) supports segments up to about 1900 m.
- **Hazardous areas:** the FISCO (Fieldbus Intrinsically Safe Concept) model lets several intrinsically safe devices share one segment with a single certified barrier or power supply [Unverified: the number of devices per segment depends on the certified supply current and the device current draw].

IEC 61158-2 Type 1 also defines higher-speed variants at 1 Mbit/s and 2.5 Mbit/s, as well as optical options [Unverified: variant details; check the standard edition].

### CAN-Based Physical Layers (ISO 11898-2)

DeviceNet (CIP family) and CANopen use a CAN differential physical layer with dominant and recessive bus states.

- **Signaling:** two wires (CAN_H, CAN_L) with 120 Ω termination at each end.
- **Arbitration:** CAN uses bitwise arbitration, so the signal must propagate along the whole bus within one bit time. This ties the maximum bus length to the bit rate.
- **DeviceNet cabling:** a trunk-and-drop topology with four wires (two for signal, two for 24 V DC power). The common published figures for thick trunk cable are 500 m at 125 kbit/s, 250 m at 250 kbit/s and 100 m at 500 kbit/s, with up to 64 nodes.

### HART Analog Overlay (IEC 61158 Type 20)

HART superimposes digital data on a conventional 4–20 mA analog current loop, so the existing analog wiring and the digital data share one pair.

- **Modulation:** Bell 202 frequency-shift keying. A mark (logic 1) is 1200 Hz and a space (logic 0) is 2200 Hz.
- **Data rate:** 1200 bit/s.
- **Amplitude:** about ±0.5 mA around the loop current. The average of the FSK signal is zero, so the analog value is not disturbed.
- **Topology:** point-to-point (analog plus digital) or multi-drop (digital only, with devices fixed at a low loop current).

### Ethernet-Based Physical Layers (IEEE 802.3)

Real-Time Ethernet fieldbuses use standard Ethernet physical layers with industrial connectors and cabling.

| Variant | Medium | Typical limit |
| --- | --- | --- |
| 10BASE-T | Cat 3 or better twisted pair, 2 pairs | 100 m |
| 100BASE-TX | Cat 5 or better twisted pair, 2 pairs | 100 m |
| 1000BASE-T | Cat 5e or better twisted pair, 4 pairs | 100 m |
| 100BASE-FX | Multimode fiber | About 2 km |
| 100BASE-LX10 | Single-mode fiber | About 10 km |
| 1000BASE-SX / LX | Multimode / single-mode fiber | Depends on fiber grade |

**Industrial adaptations**

- M12 (D-coded for 100 Mbit/s, X-coded for gigabit) and ruggedized RJ45 connectors are used for vibration and ingress protection.
- Many RTE profiles fix the speed and duplex mode (for example 100 Mbit/s full duplex) and discourage auto-negotiation surprises.
- Many devices include two ports with an integrated switch to support line and ring topologies.
- Copper links have galvanic isolation through the Ethernet magnetics, which helps with ground-potential differences.

#### Single Pair Ethernet and Ethernet-APL

**Single Pair Ethernet (SPE)** carries Ethernet over one twisted pair. It covers short-reach variants (100BASE-T1, 1000BASE-T1) and the long-reach 10BASE-T1L (IEEE 802.3cg), which reaches up to about 1000 m at 10 Mbit/s.

**Ethernet-APL (Advanced Physical Layer)** builds on 10BASE-T1L with power delivery and intrinsic-safety provisions. It aims to bring Ethernet to process-automation field devices in hazardous areas and to replace 4–20 mA and 31.25 kbit/s fieldbus wiring over time [Unverified: the exact power classes and the document set (for example IEC TS 63444) depend on the edition].

### Optical Fiber and Coaxial Media

- **Optical fiber:** glass multimode and single-mode fiber, plastic optical fiber (POF) and hard-clad silica (HCS or PCF) are used where electromagnetic immunity, potential isolation or long distance matters. PROFIBUS, INTERBUS and SERCOS (I and II rings run at 2, 4, 8 and 16 Mbit/s) all have optical variants. Fiber also removes ground loops between distant buildings or lightning-exposed sites.
- **Coaxial cable:** ControlNet (IEC 61158 Type 2) uses RG-6 coaxial cable at 5 Mbit/s with taps on a bus topology, and fiber repeaters extend it [Unverified: tap count and segment limits vary by edition].

### Sensor-Level Physical Layers

These networks serve the lowest level of the automation hierarchy, close to sensors and actuators. They are not IEC 61784 communication profile families themselves but are often integrated through gateways.

- **AS-Interface (IEC 62026-2):** an unshielded two-wire yellow flat cable carries both data and power (about 30 V). The modulation is alternating pulse modulation. A segment is limited to 100 m, or 300 m with repeaters, and supports up to 31 (or 62 with extended addressing) slaves.
- **IO-Link (IEC 61131-9):** a point-to-point three-wire link (24 V, ground, signal) up to 20 m. It runs at 4.8 kbit/s (COM1), 38.4 kbit/s (COM2) or 230.4 kbit/s (COM3).

### Wireless Physical Layers

Wireless industrial networks such as WirelessHART (IEC 62591, based on IEEE 802.15.4 at 2.4 GHz with channel hopping and TDMA), ISA100.11a (IEC 62734) and WIA-PA (IEC 62601) are specified outside the IEC 61158-2 wired PhL Types. They suit mobile or hard-to-wire installations but typically offer lower determinism and lower throughput than wired links.

### Comparison Summary

| Physical layer | Typical speed | Topology | Powered via bus | Hazardous area | Typical use |
| --- | --- | --- | --- | --- | --- |
| RS-485 | 9.6 kbit/s to 12 Mbit/s | Line | No | Barriers needed | PROFIBUS DP, Modbus RTU |
| MBP | 31.25 kbit/s | Line, tree | Yes | FISCO supported | FF H1, PROFIBUS PA |
| CAN | Up to 1 Mbit/s | Line, trunk and drop | Yes (DeviceNet) | Limited | DeviceNet, CANopen |
| HART FSK | 1200 bit/s | Point-to-point, multi-drop | Loop powered | Yes | Smart instruments |
| Ethernet copper | 10 Mbit/s to 1 Gbit/s | Line, ring, star | Optional (PoE) | Limited | PROFINET, EtherNet/IP, EtherCAT |
| Ethernet fiber | 100 Mbit/s and above | Point-to-point, ring | No | Immune to EMI | Backbones, harsh EMC |
| 10BASE-T1L / APL | 10 Mbit/s | Trunk and spur | Yes | Designed for it | Process instruments |
| AS-Interface | 167 kbit/s | Line, tree | Yes | Limited | Binary sensors and actuators |

### Signal Encoding and Timing

Line encoding determines the clock recovery and spectrum of a physical layer.

- **NRZ:** the level directly represents the bit. It is simple and bandwidth-efficient but has no embedded clock, so UART framing or bit stuffing is required (RS-485, CAN).
- **Manchester:** a transition in the middle of every bit cell embeds the clock. For MBP at 31.25 kbit/s the bit period is:

$$T_{bit} = \frac{1}{31250} = 32\ \mu s$$

The fundamental signal frequency then lies between 15.625 kHz (alternating data) and 31.25 kHz (constant data), which is why the cable is characterized at 31.25 kHz.

- **4B/5B with MLT-3:** used by 100BASE-TX to keep the signal spectrum low enough for twisted-pair cable.
- **PAM-3 and PAM-5:** multilevel signaling used by 100BASE-T1 and 10BASE-T1L (PAM-3), and by 1000BASE-T (PAM-5).

**Propagation versus bit time.** Signals in typical twisted-pair or fiber media travel at roughly 0.65 to 0.7 of the speed of light, which is about 5 ns/m. For a link of length $L$ meters:

$$T_{prop} \approx 5\ \text{ns/m} \times L$$

At 12 Mbit/s the bit time is $83.3$ ns, and a 100 m segment has $T_{prop} \approx 500$ ns, which is about 6 bit times. This is one reason the permitted segment length drops as the data rate rises. Reflections from stubs and mismatched terminations then corrupt the edges.

### Topology, Termination, Grounding and Shielding

- **Termination:** a bus needs matched terminations at both physical ends. Missing or doubled terminations are one of the most common faults on RS-485 and CAN networks.
- **Spurs:** keep spurs short or absent at high data rates.
- **Shield grounding:** the usual practice is to connect the cable shield at each device or at the segment ends according to the installation guideline of the profile. Behavior varies with the plant's equipotential bonding concept, so follow the applicable installation profile.
- **Cable separation:** keep communication cables apart from power cables, and cross them at right angles.
- **Redundancy:** ring topologies and media redundancy protocols reduce the impact of a single cable break. They require the physical layer to support ring wiring.

The following Mermaid diagram sketches a practical selection flow.

```mermaid
flowchart TD
    A[Start: field device requirement] --> B{Process field device in hazardous area?}
    B -- Yes --> C{New installation?}
    C -- Yes --> D[Ethernet-APL / 10BASE-T1L]
    C -- No --> E[MBP 31.25 kbit/s FISCO or HART]
    B -- No --> F{Sensor or actuator level binary I/O?}
    F -- Yes --> G[AS-Interface or IO-Link]
    F -- No --> H{Deterministic high-speed control?}
    H -- Yes --> I[Ethernet copper or fiber: RTE profile]
    H -- No --> J{Low-cost multi-drop serial?}
    J -- Yes --> K[RS-485 or CAN]
    J -- No --> L{Mobile or hard to wire?}
    L -- Yes --> M[Wireless: 802.15.4 based]
    L -- No --> N[Re-evaluate requirements]
    I --> O{Severe EMC or long distance?}
    O -- Yes --> P[Use optical fiber]
    O -- No --> Q[Use shielded copper with M12 or RJ45]
```

### Practical Example: Segment Planning Calculations

The Python snippet below looks up the maximum PROFIBUS DP segment length for a data rate and checks the voltage budget at the far end of an MBP segment. The constants reflect commonly published figures and should be validated against the vendor documentation and the standard edition in force. The MBP check ignores the power-conditioner output impedance, intrinsic-safety limits, and the individual voltage margins of each device.

```python
PROFIBUS_DP_MAX_LEN_M = {
    9_600: 1200, 19_200: 1200, 45_450: 1200, 93_750: 1200,
    187_500: 1000, 500_000: 400, 1_500_000: 200,
    3_000_000: 100, 6_000_000: 100, 12_000_000: 100,
}

def h1_budget(supply_v, n_devices, i_per_dev_a, length_km,
              loop_ohm_per_km=44.0, min_dev_v=9.0):
    i_total = n_devices * i_per_dev_a
    r_loop = loop_ohm_per_km * length_km
    v_drop = i_total * r_loop
    v_end = supply_v - v_drop
    return i_total, r_loop, v_drop, v_end, v_end >= min_dev_v

rate = 1_500_000
print(f"PROFIBUS DP @ {rate} bit/s -> {PROFIBUS_DP_MAX_LEN_M[rate]} m per segment")

for length_km in (1.2, 1.9):
    i, r, vd, ve, ok = h1_budget(24.0, 12, 0.020, length_km)
    print(f"L={length_km} km  I_total={i:.3f} A  R_loop={r:.1f} ohm  "
          f"Vdrop={vd:.2f} V  V_end={ve:.2f} V  OK={ok}")
```

**Output**

```text
PROFIBUS DP @ 1500000 bit/s -> 200 m per segment
L=1.2 km  I_total=0.240 A  R_loop=52.8 ohm  Vdrop=12.67 V  V_end=11.33 V  OK=True
L=1.9 km  I_total=0.240 A  R_loop=83.6 ohm  Vdrop=20.06 V  V_end=3.94 V  OK=False
```

The voltage drop follows from $V_{drop} = I_{total} \times R_{loop}$, where the loop resistance is about $44\ \Omega/\text{km}$ for Type A cable (two conductors of about $22\ \Omega/\text{km}$ each). Twelve devices at 20 mA draw 0.24 A. Over 1.2 km the supply of 24 V still leaves about 11.3 V at the far end, but over 1.9 km the drop leaves too little voltage to run the devices. In practice the segment would need fewer devices, a higher supply voltage (where intrinsic-safety limits allow), or a shorter run.

### Common Pitfalls

- **Wrong or missing termination:** unterminated or over-terminated RS-485, CAN and MBP buses cause reflections and intermittent errors.
- **Exceeding length limits at high data rates:** PROFIBUS DP at 12 Mbit/s tolerates only about 100 m per segment.
- **Using spurs at high speed:** stubs above about 1.5 Mbit/s on RS-485 distort the signal edges.
- **Ignoring the power budget on bus-powered segments:** voltage drop, device current draw and intrinsic-safety limits must be calculated together.
- **Mixing cable types:** using cable with the wrong impedance (for example 100 Ω cable on a 150 Ω RS-485 segment) mismatches the termination.
- **Poor shield and ground practice:** shield loops and uneven potentials inject noise. Follow the installation profile (IEC 61918, IEC 61784-5).
- **Assuming auto-negotiation is harmless on RTE links:** some profiles require fixed speed and full duplex, and a mismatch causes late or lost frames.
- **Using copper where fiber is needed:** large potential differences or lightning exposure between buildings call for optical links.

**Key Points**

- The physical layer defines the signaling, encoding, medium, topology, length limits and power delivery of a fieldbus, and IEC 61158-2 plus referenced standards such as TIA/EIA-485, ISO 11898 and IEEE 802.3 specify the options.
- RS-485 is the dominant differential serial layer for device-level buses, and its segment length falls as the data rate rises.
- MBP at 31.25 kbit/s uses Manchester encoding and carries power and data on one pair, with FISCO support for hazardous areas.
- CAN layers rely on bitwise arbitration, so bus length is tied to bit rate.
- HART overlays Bell 202 FSK on a 4–20 mA loop at 1200 bit/s.
- Ethernet-based fieldbuses use 100BASE-TX, 1000BASE-T and fiber variants, while Single Pair Ethernet and Ethernet-APL extend Ethernet to long-reach, bus-powered field devices.
- Fiber and coax solve EMC, potential-equalization and distance problems, and wireless covers mobile or hard-to-wire locations at lower determinism.
- Termination, grounding, shielding and cable selection are as important as the protocol and should follow the installation profiles.

**Related Topics**

- IEC 61158-2 PhL Types in detail
- PROFIBUS DP and PA installation guidelines
- FISCO and intrinsic safety for fieldbuses
- CAN bit timing and bus length calculations
- Industrial Ethernet cabling and connectors (M12, RJ45)
- Single Pair Ethernet and Ethernet-APL
- Media redundancy and ring topologies
- IEC 61918 and IEC 61784-5 installation profiles
- Shielding, grounding and EMC in industrial networks
- WirelessHART, ISA100.11a and WIA-PA