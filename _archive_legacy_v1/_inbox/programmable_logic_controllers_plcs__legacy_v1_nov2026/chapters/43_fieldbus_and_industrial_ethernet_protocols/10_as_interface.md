## AS Interface

### Overview

The Actuator Sensor Interface (AS-i, also written ASi) is a low-cost, single-master fieldbus for the lowest level of an automation hierarchy. It connects binary and simple analog sensors and actuators, such as proximity switches, push buttons, valves, indicator lamps and motor starters, to a PLC over one two-wire cable. That cable carries both data and power, so a typical installation replaces a conventional parallel wiring harness and its junction boxes with one yellow cable and piercing-connection modules.

**Key Points**

- One master polls up to 31 slaves (62 with A/B addressing) in a deterministic, cyclic way.
- The yellow cable is unshielded, polarity-protected, profiled and carries data and about 30 V DC power together.
- Topology is free (line, tree, star), and no bus termination resistors are needed.
- The classic generations (specifications 2.0, 2.1 and 3.0, collectively "ASi-3") use 4 data bits per slave per direction.
- The ASi-5 generation raises device count, data width and speed and is designed to coexist with ASi-3 on the same cable.
- AS-i Safety at Work carries safety-related signals (emergency stops, door switches, light curtains) on the same cable as standard signals.
- A PLC normally sees AS-i through a master module or a fieldbus gateway that maps slave data into the PLC process image.

### Standards and Organization

- AS-i is standardized in IEC 62026-2 (low-voltage controlgear, controller-device interfaces). The earlier European standard was EN 50295.
- The specification and device certification are maintained by the AS-International Association.
- Specification generations are referred to as 2.0, 2.1, 3.0 and, more recently, ASi-5.

### Physical Layer

#### Cable and Power

| Item | Typical value (ASi-3) |
| --- | --- |
| Medium | Yellow profiled 2-wire flat cable, 2 × 1.5 mm², unshielded |
| Connection method | Insulation-piercing contacts in the module base; the profile prevents reverse polarity |
| Bus power | About 30 V DC from an AS-i power supply (specification range roughly 26.5 to 31.6 V), PELV |
| Slave operating voltage | About 18.5 to 31.6 V at the slave terminals |
| Current capacity | Commonly limited to about 8 A on the yellow cable; common supply ratings are 2.4 to 8 A |
| Bit rate | 167 kbit/s (bit time about 6 µs) |
| Segment length | 100 m without repeaters; up to 300 m with repeaters/extenders [vendor and device dependent] |
| Termination | None required |
| Auxiliary power | Optional black cable (24 V DC) or red cable (230 V AC) for high-current actuators |

The AS-i power supply is a special supply with integrated data decoupling (inductors/impedance). It keeps the low-impedance supply output from shorting the data pulses on the cable. A standard 24 V DC supply must never be wired directly to the yellow cable.

#### Topology

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="100%" role="img">
<title>AS-i Network Topology (svg_diagram)</title>
<rect width="760" height="340" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">AS-i Network Topology (svg_diagram)</text>
<rect x="30" y="50" width="130" height="50" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="95" y="80" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">PLC</text>
<rect x="210" y="50" width="150" height="50" rx="6" fill="#dbe9ff" stroke="#1f4e99" />
<text x="285" y="72" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">AS-i Master</text>
<text x="285" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">(module or gateway)</text>
<line x1="160" y1="75" x2="210" y2="75" stroke="#1f4e99" stroke-width="2" />
<text x="185" y="45" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">backplane / Ethernet</text>
<rect x="480" y="50" width="170" height="50" rx="6" fill="#e6f5e6" stroke="#2e7d32" />
<text x="565" y="72" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">AS-i Power Supply</text>
<text x="565" y="90" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">30 V DC + data decoupling</text>
<line x1="285" y1="100" x2="285" y2="190" stroke="#555555" stroke-width="2" />
<line x1="565" y1="100" x2="565" y2="190" stroke="#555555" stroke-width="2" />
<line x1="40" y1="190" x2="720" y2="190" stroke="#d4a800" stroke-width="8" />
<text x="40" y="165" font-family="Arial, sans-serif" font-size="12" fill="#111111">Yellow AS-i cable (data + power)</text>
<line x1="90" y1="190" x2="90" y2="260" stroke="#555555" stroke-width="2" />
<line x1="230" y1="190" x2="230" y2="260" stroke="#555555" stroke-width="2" />
<line x1="370" y1="190" x2="370" y2="260" stroke="#555555" stroke-width="2" />
<line x1="510" y1="190" x2="510" y2="260" stroke="#555555" stroke-width="2" />
<line x1="650" y1="190" x2="650" y2="260" stroke="#555555" stroke-width="2" />
<rect x="30" y="260" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="90" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Slave 1</text>
<text x="90" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Sensor I/O module</text>
<rect x="170" y="260" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="230" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Slave 2</text>
<text x="230" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Valve terminal</text>
<rect x="310" y="260" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="370" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Slave 3</text>
<text x="370" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Analog module</text>
<rect x="450" y="260" width="120" height="50" rx="6" fill="#ffe0e0" stroke="#b71c1c" />
<text x="510" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Slave 4</text>
<text x="510" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Safe input (E-stop)</text>
<rect x="590" y="260" width="120" height="50" rx="6" fill="#fff4d6" stroke="#8a6d00" />
<text x="650" y="282" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Slave 5</text>
<text x="650" y="299" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Motor starter</text>
<text x="380" y="330" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#111111">Optional black cable: 24 V DC auxiliary power for actuators</text>
</svg>

### Data Link Layer

#### Telegram Structure

AS-i uses a strict master-call / slave-response scheme. Every exchange consists of a short master call followed by a short slave response.

- **Master call (14 bits):** start bit (ST), control bit (CB), 5 address bits (A4 to A0), 5 information bits (I4 to I0), parity bit (PB) and end bit (EB).
- **Slave response (7 bits):** start bit, 4 data bits (I3 to I0), parity bit and end bit.
- Pauses separate the two frames (nominally about 3 bit times after the master call and 1 bit time after the response).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 230" width="100%" role="img">
<title>AS-i Poll Telegram Timing (svg_diagram)</title>
<rect width="600" height="230" fill="#ffffff" stroke="#999999" />
<text x="300" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#111111">AS-i Poll Telegram Timing (svg_diagram)</text>
<text x="180" y="62" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Master call: 14 bits (about 84 µs)</text>
<text x="450" y="62" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Slave response: 7 bits (about 42 µs)</text>
<rect x="40" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="60" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="80" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="100" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="120" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="140" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="160" y="75" width="20" height="30" fill="#dbe9ff" stroke="#1f4e99" />
<rect x="180" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="200" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="220" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="240" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="260" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="280" y="75" width="20" height="30" fill="#eeeeee" stroke="#555555" />
<rect x="300" y="75" width="20" height="30" fill="#eeeeee" stroke="#555555" />
<text x="50" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">ST</text>
<text x="70" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">CB</text>
<text x="90" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">A4</text>
<text x="110" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">A3</text>
<text x="130" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">A2</text>
<text x="150" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">A1</text>
<text x="170" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">A0</text>
<text x="190" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I4</text>
<text x="210" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I3</text>
<text x="230" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I2</text>
<text x="250" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I1</text>
<text x="270" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I0</text>
<text x="290" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">PB</text>
<text x="310" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">EB</text>
<rect x="320" y="75" width="60" height="30" fill="#ffffff" stroke="#999999" stroke-dasharray="4 3" />
<text x="350" y="94" font-family="Arial, sans-serif" font-size="9" text-anchor="middle" fill="#111111">pause</text>
<rect x="380" y="75" width="20" height="30" fill="#fff4d6" stroke="#8a6d00" />
<rect x="400" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="420" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="440" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="460" y="75" width="20" height="30" fill="#e6f5e6" stroke="#2e7d32" />
<rect x="480" y="75" width="20" height="30" fill="#eeeeee" stroke="#555555" />
<rect x="500" y="75" width="20" height="30" fill="#eeeeee" stroke="#555555" />
<text x="390" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">ST</text>
<text x="410" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I3</text>
<text x="430" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I2</text>
<text x="450" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I1</text>
<text x="470" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">I0</text>
<text x="490" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">PB</text>
<text x="510" y="94" font-family="Arial, sans-serif" font-size="8" text-anchor="middle" fill="#111111">EB</text>
<rect x="520" y="75" width="20" height="30" fill="#ffffff" stroke="#999999" stroke-dasharray="4 3" />
<line x1="40" y1="125" x2="540" y2="125" stroke="#555555" stroke-width="1.5" />
<text x="290" y="145" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Total per slave: about 25 bit times × 6 µs = 150 µs</text>
<text x="300" y="185" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Blue: control/address Green: data bits Gray: parity/end</text>
<text x="300" y="205" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">Nominal timing; exact pause lengths vary by specification tolerance.</text>
</svg>

#### Signal Coding

The bit stream is Manchester-coded and sent as alternating pulses. The pulses are sine-squared shaped, which keeps their spectrum narrow and limits radiated emissions. A receiving station detects them as current-pulse edges on the cable. A master call is answered only by the addressed slave, so the cable is never driven by two transmitters at once.

### Communication Cycle

The master polls every active slave address in turn. Each poll takes about 150 µs, and the cycle includes two extra management slots. The cycle time for a segment with $N$ slaves is approximately:

$$T_{cycle} \approx (N + 2) \times 150\,\mu s$$

For a full 31-slave segment, $T_{cycle} \approx 4.95\,ms$, commonly quoted as 5 ms.

In the A/B extended addressing mode, A slaves and B slaves are polled in alternating cycles. A slave's data is therefore refreshed every other cycle, giving roughly 10 ms for a full 62-slave network.

```mermaid
flowchart TD
    A[Master starts cycle] --> B[Poll slave address n]
    B --> C{Response received and parity OK?}
    C -- Yes --> D[Store input nibble, send output nibble]
    C -- No --> E[Retry, then flag slave as faulted]
    D --> F{More addresses?}
    E --> F
    F -- Yes --> B
    F -- No --> G[Management slots: diagnostics, parameters, new-slave search]
    G --> H[Update PLC process image via gateway]
    H --> A
```

### Addressing and Slave Profiles

#### Addresses

- A new slave leaves the factory with address 0. The master treats address 0 as "unaddressed".
- Normal slave addresses are 1 to 31. In A/B mode they become 1A to 31A and 1B to 31B, which doubles the maximum slave count to 62.
- Two slaves must never share the same address on one network. A duplicate-address error is one of the most common commissioning faults.
- Addresses are set through the master, a handheld addressing unit, an addressing socket on the slave, or software tools.

#### Data per Slave

- Classic standard slaves exchange 4 input bits and 4 output bits per cycle.
- With extended addressing, one master-call bit becomes the A/B selection bit. A single network then provides at most 248 binary inputs and 186 binary outputs [exact figures follow the specification generation].
- Analog values (typically 16-bit) are transferred as segments spread over several cycles, so analog update times are much longer than the binary cycle.

#### Profiles

Each slave identifies itself with a profile made of the following codes:

- IO code: the input/output bit configuration.
- ID code: the device type.
- Extended ID codes 1 and 2: further classification.

The master compares the configured and detected profiles during startup, which prevents the wrong device type from silently taking over an address.

### Master Operation

#### Phases

```mermaid
flowchart TD
    A[Power-on / Offline phase] --> B[Startup: detection phase]
    B --> C[Detect slaves on cable → LDS]
    C --> D[Activation phase]
    D --> E{Protected mode?}
    E -- Yes --> F[Normal operation with configuration check against LPS]
    E -- No --> G[Configuration mode: all detected slaves activated]
    F --> H{Config error?}
    H -- Yes --> I[Flag error, keep valid slaves running]
    H -- No --> F
    I --> F
    G --> F
```

#### Slave Lists

| List | Meaning |
| --- | --- |
| LDS | List of Detected Slaves: addresses that currently respond |
| LPS | List of Projected Slaves: the configured, expected set |
| LAS | List of Activated Slaves: those actually being cyclically exchanged |
| LPF | List of Peripheral Faults: slaves reporting a local periphery fault |

- In protected mode, the master activates only slaves that appear in the LPS and match the expected profile.
- In configuration mode, the master activates everything it detects. This mode is used during commissioning and for building the LPS.
- Many masters can automatically assign the old address to a replacement slave that arrives with address 0 if exactly one slave is missing. This is called automatic address assignment (single-slave replacement). Support depends on master and mode.

### Specification Generations

| Feature | Spec 2.0 | Spec 2.1 | Spec 3.0 |
| --- | --- | --- | --- |
| Maximum slaves | 31 | 62 (A/B) | 62 (A/B) |
| Binary I/O | 124 in / 124 out | 248 in / 186 out | 248 in / 186 out |
| Cycle time | ≤ 5 ms | ≤ 10 ms with 62 slaves | ≤ 10 ms with 62 slaves |
| Analog handling | Not standardized in the core data path | Standard analog profile over several cycles | Extended analog and combined data transfer over several cycles |
| Backward compatibility | Base generation | Compatible with 2.0 slaves | Compatible with 2.0 and 2.1 slaves |

The exact feature list per generation varies between device vendors. Check the master and slave certificates for the profiles actually supported.

### ASi-5

ASi-5 is the newest AS-i generation. It was developed to deliver higher data width and faster transmission while keeping the one-cable, free-topology concept.

- The device count rises from 62 to 96, the data bandwidth is four times higher, and the cycle time drops from 5 ms to 1.2 ms for 24 nodes. Data width per device is scalable from 16 bits up to 32 bytes. [bihl-wiedemann](https://www.bihl-wiedemann.de/fileadmin/content/03_Unternehmen/News/ASi-5/Kick-off_for_ASi-5.pdf)
- A single system can have up to 96 devices per master and a process data image of up to 3,072 bytes. [as-interface](https://www.as-interface.net/en/asi-5-old/technology)
- The network length doubles to 200 m per line. [bihl-wiedemann](https://www.bihl-wiedemann.de/fileadmin/content/03_Unternehmen/News/ASi-5/Kick-off_for_ASi-5.pdf)
- To remain compatible with ASi-3 on the same cable, ASi-5 data uses a frequency range above the ASi-3 channel, which occupies roughly 50 kHz to 500 kHz. Time-division multiplexing yields cycle times of 2.5, 3.8 or 5 ms for 48, 72 or 96 slaves. [renesas](https://renesas.com/en/document/whp/asi-5-empowers-industry-40-applications-tons-features-and-easy-integration-options)
- Acyclic services and an additional diagnostic channel run in parallel with process data, which allows channel-accurate diagnostics. [computer-automation](https://www.computer-automation.de/industrial-communication/starting-signal-for-asi-5.htm)
- ASi-5 emphasizes IO-Link integration for intelligent sensors and actuators and OPC UA connectivity for cloud and IT access. [computer-automation](https://www.computer-automation.de/industrial-communication/images/data-pipeline-asi-5-1.htm)

Classic ASi-3 and ASi-5 slaves can coexist in one installation. Whether a given master supports both generations depends on the product.

### AS-i Safety at Work

AS-i Safety at Work adds safety-related communication on the standard yellow cable, without a separate safety fieldbus.

- **Safe slaves** (emergency stop buttons, door switches, light curtains, safe outputs) look like normal slaves on the bus.
- **Safety monitor:** a separate safety monitor listens to the bus and evaluates the safe slaves' data. Each safe input slave sends a defined code sequence spread over several consecutive cycles. The monitor detects any deviation from the expected sequence and switches its safe outputs to the safe state.
- **Safety levels:** safety components are typically certified to SIL 3 (IEC 61508/62061) and PL e / Category 4 (ISO 13849-1). The claimed level applies to the certified component and the whole installed safety function, not to AS-i alone.
- **Standard coexistence:** safe and non-safe slaves share the same cable and the same cycle.

### Slave Types

- **Input modules:** 2 to 4 inputs, M8/M12 connectors, for proximity sensors, limit switches and push buttons.
- **Output modules:** relay or transistor outputs for lamps, small valves and contactors.
- **Combined I/O modules:** mixed inputs and outputs in one housing.
- **Valve terminals:** pneumatic manifolds with an integrated AS-i slave chip.
- **Analog modules:** 4 to 20 mA, 0 to 10 V, temperature inputs, using the analog profile.
- **Integrated sensors:** sensors with a built-in AS-i chip that connect directly to the yellow cable.
- **Special devices:** motor starters, frequency converters, indicator columns and safe slaves.

### PLC Integration

#### Integration Methods

- **PLC communication module:** a master module plugged into the PLC rack or I/O station. Examples are Siemens CM AS-i Master modules for S7 and ET 200 families [model names change over time; check current catalogs].
- **Fieldbus gateway:** a standalone master that exposes AS-i data to the PLC through PROFINET, PROFIBUS, EtherNet/IP, Modbus TCP, EtherCAT or CC-Link.
- **Embedded master:** an AS-i master integrated into a controller or PC-based control system.

#### Process Image Mapping

The master presents a process image to the PLC. The exact byte layout is vendor-specific. A common pattern is 16 bytes per direction, with each byte holding two slave nibbles. The example below assumes this layout with even addresses in the low nibble and odd addresses in the high nibble. Real masters vary, so always consult the master's documentation.

**Example**

```st
FUNCTION GetSlaveNibbleIn : BYTE
VAR_INPUT
    Image : ARRAY[0..15] OF BYTE;  // input image from the AS-i master
    Addr  : USINT;                 // slave address 1..31
END_VAR
VAR
    b : BYTE;
END_VAR

b := Image[Addr / 2];
IF (Addr MOD 2) = 0 THEN
    GetSlaveNibbleIn := b AND 16#0F;
ELSE
    GetSlaveNibbleIn := SHR(b, 4) AND 16#0F;
END_IF;
END_FUNCTION
```

```st
// Slave 5: sensor module. Bit 0 = part present.
// SlaveOk[5] comes from the master's LAS/diagnostic bits; AsiMasterOk is the master status.
IF AsiMasterOk AND SlaveOk[5] THEN
    PartPresent := (GetSlaveNibbleIn(Image := AsiIn, Addr := 5) AND 16#01) <> 0;
ELSE
    PartPresent := FALSE;   // fail to a defined state when the slave is missing
    SlaveFaultLatched := TRUE;
END_IF;
```

**Output**

With slave 5 present and its input bit 0 high, `PartPresent` becomes TRUE. If slave 5 drops off the cable, `PartPresent` is forced to FALSE and a fault is latched for the HMI or alarm system.

Always qualify AS-i data with the master's diagnostic bits (LAS, LPF, configuration error). A missing slave otherwise looks like "all inputs off", which may be an unsafe assumption.

### Commissioning Procedure

1. Plan the segment: slave count, cable length, current budget and whether safety slaves are needed.
2. Install the yellow cable, using piercing modules and respecting polarity profiles.
3. Connect the AS-i power supply (with data decoupling) and the master. Use exactly one data-decoupled supply per segment.
4. Power up and verify that the master shows bus activity and no short-circuit or overload indication.
5. Address each new slave (factory address 0) with a handheld addressing device or the master's addressing function. Document the address-to-function list.
6. Put the master in configuration mode, read the detected slaves, then store the configuration (LPS).
7. Switch to protected mode and confirm there are no configuration errors.
8. Map the process image in the PLC project and test each input and output.
9. Commission and validate Safety at Work functions separately, using the safety monitor tools and the safety validation procedure.

### Design Rules and Sizing

**Example: Voltage drop and current budget**

Copper resistivity is about $0.0172\,\Omega\,mm^2/m$, so one 1.5 mm² conductor has about $11.5\,\Omega/km$. For a 100 m run, the loop (out and back) resistance is:

$$R_{loop} \approx 2 \times 100\,m \times 11.5\,\Omega/km = 2.3\,\Omega$$

If all slaves are lumped at the far end drawing a total of 2 A:

$$\Delta V = I \times R_{loop} = 2\,A \times 2.3\,\Omega = 4.6\,V$$

With a 30 V supply, the voltage at the far end is about 25.4 V, which stays above the 18.5 V minimum slave voltage.

**Output**

The design passes the voltage check with roughly 7 V margin. The result is a conservative worst case, because real installations spread the load along the cable.

Additional rules of thumb:

- Keep the sum of all slave currents below the supply rating, with margin.
- Slaves that draw high currents (for example valves, lamps) should use the black auxiliary power cable.
- Keep the total cable length of all branches within the segment limit (100 m, or the extended length with repeaters).
- Keep data cables apart from power lines carrying high currents or switching loads [EMC behavior depends on the installation].
- Use a repeater or extender when you must exceed the segment length. Placement rules vary by product.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Master shows configuration error | Missing or wrong-profile slave, address mismatch with LPS | Compare LDS with LPS; confirm slave type and address |
| Slave not detected | Address 0 duplicates, broken contact, polarity or piercing fault | Check module seating; re-address; test cable continuity |
| Intermittent slave dropouts | Low bus voltage, long cable, EMC noise, loose piercing contact | Measure voltage at far end; inspect cable and module contacts |
| Data not refreshing | Cycle time increased, A/B alternation, master overloaded | Review the slave count; consider the cycle time formula |
| Short-circuit or overload LED | Over-current, shorted module, wiring fault | Isolate branches; measure supply current |
| Two supplies on one segment | Missing data decoupling between supplies | Use only one decoupled supply per segment, or follow the vendor's rules for multi-supply setups |

An AS-i bus analyzer or a master with built-in diagnostics can show signal quality, error counters and voltage trends. This helps catch marginal installations before they fail.

### Comparison with Related Technologies

| Technology | Typical level | Data per node | Strengths | Limits |
| --- | --- | --- | --- | --- |
| AS-i (ASi-3) | Sensor/actuator | 4 bits in/out | One cable for data and power, very cheap wiring | Small data size, single master |
| ASi-5 | Sensor/actuator | 16 bits to 32 bytes | Higher data width and speed, ASi-3 compatible | Newer device base, supplier dependent |
| IO-Link | Sensor/actuator (point-to-point) | Up to 32 bytes per port | Rich parameterization and diagnostics | Needs an IO-Link master, one device per port |
| PROFIBUS DP | Field level | Bytes to kilobytes | Mature, fast, wide device range | Needs shielded cable and termination, separate power |
| DeviceNet | Field level | Up to 8 bytes per message | Data and power on one trunk | Cabling and device cost higher than AS-i |

### Security and Reliability Notes

- AS-i itself has no authentication or encryption. Protect the master and its gateway (network segmentation, access control), because anyone with access to the gateway can read or write slave data.
- Plan for loss of the master. Many slave outputs go to a safe state (typically off) when polling stops, but the behavior is device-dependent and must be verified.
- Safety functions must be validated as a complete safety loop, including the safety monitor and its outputs.

**Conclusion**

AS-i reduces wiring effort and commissioning time at the sensor/actuator level by combining data and power on one yellow cable with a simple, deterministic master-slave protocol. The ASi-3 generation fits discrete I/O well, ASi-5 widens it toward more data and faster cycles, and Safety at Work adds safety signals on the same cable. A PLC engineer should size the network with the cycle time and voltage-drop calculations, qualify every AS-i value with master diagnostics, and validate safety functions as a complete loop.

**Related Topics**

- IO-Link master and device integration
- PROFINET and EtherNet/IP gateway configuration for AS-i masters
- PROFIBUS DP and DeviceNet fieldbus comparison
- AS-i Safety at Work: safety monitor configuration and validation
- AS-i power supply design, repeaters and extenders
- Fieldbus diagnostics and network troubleshooting tools
- OPC UA connectivity for AS-i data
- Industrial network security for gateways

**Next Steps**

- Practice addressing slaves and building an LPS on a training master.
- Map an AS-i process image into a PLC project and write fault-qualified I/O handling.
- Work through a cycle time and voltage-drop calculation for a real machine layout.
- Study a safety monitor configuration for an emergency stop and door interlock circuit.