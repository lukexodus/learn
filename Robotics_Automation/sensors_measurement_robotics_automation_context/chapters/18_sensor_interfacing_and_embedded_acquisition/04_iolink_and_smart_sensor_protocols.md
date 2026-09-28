## IO-Link and Smart Sensor Protocols

### Overview

IO-Link (IEC 61131-9) is a point-to-point serial communication standard designed to bring bidirectional digital intelligence to the "last meter" of sensor and actuator wiring — the connection between a single device and its master, traditionally handled by simple analog or discrete digital signaling. Unlike fieldbuses (CAN, EtherCAT, PROFINET) that network many nodes on a shared bus, IO-Link is explicitly a point-to-point technology: each sensor/actuator connects to one port on an IO-Link master, and the master aggregates multiple such point-to-point links onto a higher-level fieldbus or Ethernet network for the rest of the control system.

This architecture lets manufacturers retrofit standard 3-wire sensor cabling with rich digital capability — process data, device parameters, diagnostics, and identification — without adopting a full fieldbus at the sensor level.

### Key Points

- **Point-to-point, not multi-drop**: Each IO-Link device has a dedicated connection to one master port; there is no bus arbitration or shared-medium contention as in CAN.
- **Backward-compatible wiring**: IO-Link reuses standard 3-wire sensor cabling (24V, GND, and a single signal wire, typically on an M12 connector) already common in industrial digital I/O — no new cable infrastructure is required to add IO-Link capability to a factory or robotic cell.
- **Three operating modes on the same physical wire**: SIO (Standard I/O — legacy binary on/off compatibility), and full IO-Link communication mode carrying cyclic process data plus acyclic parameter/diagnostic data.
- **Master aggregates multiple sensors**: An IO-Link master module typically exposes 4, 8, or 16 ports, each independently running the IO-Link protocol to its attached device, and relays aggregated data upstream via PROFINET, EtherCAT, EtherNet/IP, or similar.
- **IODD files**: Each IO-Link device ships with an IO Device Description (IODD) XML file describing its parameters, process data structure, and diagnostic codes — analogous in purpose to a CAN DBC file or an EDS file in EtherCAT/CANopen, enabling generic engineering tools to configure any compliant device without vendor-specific software.

### Physical Layer and Communication Modes

**Wiring (typical M12, 3-pin/4-pin connector):**

| Pin | Signal | Purpose |
| --- | --- | --- |
| 1 | L+ (24V) | Power |
| 3 | L- (GND) | Ground |
| 4 | C/Q | Combined communication and switching signal |
| 2 | (optional) | Auxiliary digital input/output on some devices |

The C/Q line carries either:

- **SIO mode**: A simple binary digital signal, identical to a conventional discrete sensor — ensures an IO-Link-capable sensor still functions as a plain digital I/O device on non-IO-Link-aware hardware.
- **COM mode (IO-Link communication)**: A UART-based serial protocol (typically COM1: 4.8 kbit/s, COM2: 38.4 kbit/s, COM3: 230.4 kbit/s) carrying structured cyclic and acyclic data frames, initiated by the master.

**Data types exchanged:**

- **Process Data (PD)**: Cyclic, real-time sensor readings or actuator commands (e.g., a distance sensor's measured value), analogous to CANopen PDOs.
- **Service Data (SD) / Parameter Data**: Acyclic, on-demand read/write of device configuration parameters (e.g., switching thresholds, measurement range, filter settings).
- **Events**: Asynchronous diagnostic messages (e.g., over-temperature warning, contamination detected on an optical sensor) pushed from device to master outside the regular cyclic scan.

### Master-Device Architecture

```mermaid
graph TD
    PLC["PLC / Robot Controller"] -->|PROFINET / EtherCAT / EtherNet-IP| M["IO-Link Master (4-16 ports)"]
    M -->|Port 1: Point-to-Point IO-Link| S1["Photoelectric Sensor"]
    M -->|Port 2: Point-to-Point IO-Link| S2["Pressure Sensor"]
    M -->|Port 3: Point-to-Point IO-Link| S3["Proximity Sensor"]
    M -->|Port 4: Point-to-Point IO-Link| A1["Pneumatic Valve Actuator"]
    IODD["IODD Files (per device)"] -.->|Loaded into engineering tool| ENG["Engineering / Configuration Software"]
    ENG -.->|Parameterization download| M
```

Each port on the master operates independently: Port 1's communication with its sensor has no effect on Port 2's timing or bandwidth, in contrast to a shared bus where all nodes contend for the same medium.

### Example: Reading IO-Link Process Data

Most IO-Link masters expose process data to the upstream controller via a standard fieldbus mapping, but device-level access (for configuration, diagnostics, or direct integration) is commonly available via a master's REST API or a vendor SDK.

```python
import requests

# Example: querying an IO-Link master's REST API for a port's process data
# (interface conventions vary by master vendor; this illustrates the general pattern)

MASTER_IP = "192.168.1.50"
PORT = 1

def read_process_data(port):
    url = f"http://{MASTER_IP}/iolink/port[{port}]/iolinkdevice/pdin"
    response = requests.get(url, timeout=2)
    response.raise_for_status()
    raw_data = response.json()["data"]["value"]  # hex string, e.g. "03E8"
    return raw_data

def decode_distance_sensor(raw_hex, scale=0.1):
    # Example: many distance sensors report a 16-bit unsigned value in 0.1mm units
    raw_value = int(raw_hex, 16)
    return raw_value * scale  # returns distance in mm

raw = read_process_data(PORT)
distance_mm = decode_distance_sensor(raw)
print(f"Measured distance: {distance_mm} mm")
```

**Output**: For a raw hex value of `"03E8"` (1000 decimal) with a 0.1 mm scale factor, `decode_distance_sensor` returns `100.0` mm. The exact bit-layout and scaling factor for any given device are defined in that device's IODD file, which an engineering tool parses to auto-generate the correct decode logic — this example encodes that mapping manually for illustration.

### IODD-Based Device Configuration

The IODD (IO Device Description) file — an XML document following a standardized schema — describes:

- Process data structure (bit layout, data types, units, scaling)
- Parameter set (readable/writable configuration values, valid ranges, defaults)
- Identification data (vendor ID, device ID, serial number, firmware version)
- Event/diagnostic code definitions (fault text strings mapped to numeric codes)

Because IODD is a vendor-neutral, standardized format, generic IO-Link configuration tools (independent of the master or sensor manufacturer) can load any compliant device's IODD and present a correct configuration UI without device-specific custom software — analogous to how a generic OPC-UA client can browse any compliant server's information model.

### Data Storage: Automatic Device Replacement

A distinguishing IO-Link feature is **Data Storage**: the master can store a device's full parameter set and, upon detecting a replacement device of the identical type, automatically re-download the stored configuration to the new unit without manual reconfiguration. This reduces downtime in industrial/robotic deployments where a failed sensor must be swapped quickly without a technician manually re-entering calibration or threshold settings.

```mermaid
sequenceDiagram
    participant Master
    participant OldDevice
    participant NewDevice
    Master->>OldDevice: Normal cyclic operation
    Note over OldDevice: Device fails / is removed
    Master->>Master: Detects device absence, retains stored parameter set
    NewDevice->>Master: New identical device connected
    Master->>Master: Identifies matching device type via Vendor ID / Device ID
    Master->>NewDevice: Downloads stored parameter set automatically
    NewDevice->>Master: Acknowledges configuration, resumes cyclic operation
```

### IO-Link vs. Traditional Discrete/Analog Sensing (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" font-family="sans-serif">
<text x="320" y="22" text-anchor="middle" font-size="16" font-weight="bold">IO-Link vs. Discrete Sensor Wiring (svg_diagram)</text>

<rect x="40" y="60" width="220" height="150" fill="none" stroke="#666" stroke-width="1.5" rx="6" />
<text x="150" y="80" text-anchor="middle" font-size="13" font-weight="bold">Discrete Digital Sensor</text>
<circle cx="90" cy="130" r="18" fill="#cbd5e0" />
<text x="90" y="134" text-anchor="middle" font-size="10">Sensor</text>
<line x1="108" y1="130" x2="200" y2="130" stroke="#2b6cb0" stroke-width="2" />
<text x="150" y="122" text-anchor="middle" font-size="10" fill="#2b6cb0">ON/OFF only</text>
<rect x="200" y="110" width="50" height="40" fill="none" stroke="#333" />
<text x="225" y="134" text-anchor="middle" font-size="9">PLC I/O</text>
<text x="150" y="190" text-anchor="middle" font-size="10">No diagnostics, no parameters, no ID data</text>

<rect x="360" y="60" width="240" height="150" fill="none" stroke="#666" stroke-width="1.5" rx="6" />
<text x="480" y="80" text-anchor="middle" font-size="13" font-weight="bold">IO-Link Smart Sensor</text>
<circle cx="410" cy="130" r="18" fill="#c6f6d5" />
<text x="410" y="134" text-anchor="middle" font-size="9">Sensor</text>
<line x1="428" y1="130" x2="530" y2="130" stroke="#38a169" stroke-width="2" />
<text x="480" y="118" text-anchor="middle" font-size="9" fill="#38a169">Process + Param + Diagnostics</text>
<rect x="530" y="105" width="55" height="50" fill="none" stroke="#333" />
<text x="557" y="126" text-anchor="middle" font-size="9">IO-Link</text>
<text x="557" y="140" text-anchor="middle" font-size="9">Master</text>
<text x="480" y="190" text-anchor="middle" font-size="10">Thresholds, ID, events, auto-replacement config</text>
</svg>

### Comparison with Other Sensor Interconnect Protocols

| Property | IO-Link | CAN / CANopen | 4-20 mA |
| --- | --- | --- | --- |
| Topology | Point-to-point | Multi-drop bus | Point-to-point (loop) |
| Data richness | Process + parameter + diagnostics | Process + parameter (via SDO) | Single analog value only |
| Auto-configuration | Yes (IODD + Data Storage) | Partial (EDS-based, less standardized replacement flow) | No |
| Wiring reuse | Yes (standard 3-wire sensor cable) | Requires dedicated CAN transceiver wiring | Requires shielded twisted pair |
| Typical use in robotics | End-effector sensors, discrete I/O upgrade path | Distributed motor controllers, joint sensors | Long-run analog sensors (pressure, level) |

### Common Failure Modes

| Symptom | Likely Cause |
| --- | --- |
| Device falls back to simple ON/OFF behavior | Master port configured for SIO mode instead of COM mode, or device/master IO-Link revision mismatch |
| Master cannot identify device / generic-only configuration available | Missing or incorrect IODD file loaded in engineering tool |
| Configuration not restored after sensor replacement | Data Storage not enabled on the port, or replacement device's Vendor ID/Device ID does not match original |
| Intermittent communication errors | Cable length exceeding IO-Link's specified maximum (typically 20 m), or non-shielded cable in a noisy environment |
| Process data values appear scrambled/incorrect | IODD process-data bit-layout mismatch with manually written decode logic (as opposed to using an IODD-aware parser) |

**Related Topics**

- IODD File Structure and Parsing (XML Schema)
- IO-Link Master Fieldbus Gateway Configuration (PROFINET, EtherCAT, EtherNet/IP)
- IO-Link Safety (Functional Safety Extension)
- CANopen Object Dictionary and PDO/SDO Configuration
- Comparison: IO-Link vs. AS-Interface (AS-i) for Discrete Sensor Networks
- Industrial Ethernet Fieldbus Architectures for Sensor Aggregation