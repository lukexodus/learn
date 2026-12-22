## IO-Link Parameterization and Data Storage

IO-Link (IEC 61131-9, Single-drop digital communication interface for small sensors and actuators, SDCI) is a point-to-point serial link between one Master port and one Device. It carries three kinds of traffic: cyclic **Process Data**, acyclic **On-request Data** (parameters, commands, identification), and **Events** (diagnostics). Parameterization is the reading and writing of Device parameters over the On-request channel. **Data Storage** is the mechanism by which the Master keeps a backup copy of a Device's parameter set, so a replacement Device can be configured automatically without an engineering tool.

**Refresher (ISDU):** the Indexed Service Data Unit is the IO-Link service protocol used for acyclic read and write access to Device parameters addressed by a 16-bit Index and an 8-bit Subindex.

**Refresher (IODD):** the IO-Link Device Description is an XML file describing a Device's parameters, Process Data layout, Events, and user-interface menus. Engineering tools use it, and the Master does not need it to run Data Storage.

---

### Scope and Objectives

| Goal | Mechanism |
| --- | --- |
| Read identity and diagnostics | Standard parameters in the Device index space |
| Configure a Device | ISDU writes, optionally as a block transfer |
| Change behavior at runtime | Writes in OPERATE state, concurrent with Process Data |
| Back up Device settings | Device Data Storage (parameter upload to the Master) |
| Restore settings after replacement | Data Storage download from the Master |
| Prevent unwanted changes | Device Access Locks |
| Reset or maintain a Device | System Commands |

**Key Points**

- Parameters are **acyclic**. They share the link with Process Data but do not disturb the cyclic exchange.
- The Device owns its parameters. The Master only transports them, except for the Data Storage copy it holds.
- Data Storage is automatic and bidirectional: the Device signals changes (upload) and the Master pushes the stored set (download) on replacement.
- Behavior of Masters differs by vendor and port configuration. Statements below describe the typical, specified behavior [verify against the current IO-Link specification for your protocol revision].

---

### Parameter Model of an IO-Link Device

#### Address Space

Every parameter is addressed by an **Index** (0–65535) and an optional **Subindex** (0–255). Subindex 0 addresses the whole object. Larger Indexes use records and arrays.

| Index (hex) | Index (dec) | Content |
| --- | --- | --- |
| 0x0000 | 0 | Direct Parameter Page 1 (16 octets, protocol-level parameters) |
| 0x0001 | 1 | Direct Parameter Page 2 (vendor-specific) |
| 0x0002 | 2 | System Command |
| 0x0003 | 3 | Data Storage Index |
| 0x000C | 12 | Device Access Locks |
| 0x000D | 13 | Profile Characteristic |
| 0x000E / 0x000F | 14 / 15 | Process Data Input / Output Descriptor |
| 0x0010–0x0015 | 16–21 | Vendor Name, Vendor Text, Product Name, Product ID, Product Text, Serial Number |
| 0x0016 / 0x0017 | 22 / 23 | Hardware Revision, Firmware Revision |
| 0x0018 | 24 | Application Specific Tag |
| 0x0019 / 0x001A | 25 / 26 | Function Tag, Location Tag |
| 0x0020 | 32 | Error Count |
| 0x0024 / 0x0025 | 36 / 37 | Device Status, Detailed Device Status |
| 0x0028 / 0x0029 | 40 / 41 | Process Data Input / Output (readable copy) |
| 0x0030 | 48 | Offset Time |
| 0x0040–0x3FFF | 64–16383 | Device-specific parameters |
| 0x4000–0x4FFF | 16384–20479 | Profile-specific parameters |

[Index range boundaries and the availability of some standard Indexes depend on the protocol revision.]

#### Parameter Classes

- **Identification parameters** (Vendor Name, Product ID, Serial Number): read-only, mostly static.
- **Tag parameters** (Application Specific Tag, Function Tag, Location Tag): read/write strings that identify the Device in the plant. The common default is `***`.
- **Configuration parameters** (thresholds, filters, output logic): read/write, usually stored non-volatile in the Device, and normally included in Data Storage.
- **Dynamic parameters** (counters, operating hours, measured values): their value changes without a write and they are excluded from Data Storage.
- **Command parameters** (System Command, teach commands): writing triggers an action. They carry no persistent value.
- **Status parameters** (Device Status, Detailed Device Status, Error Count): read-only diagnostics.

#### Data Representation

- Multi-octet numeric values are transmitted **most significant octet first** (big-endian), so the 16-bit value 500 is sent as `0x01 0xF4`.
- Data types include Boolean, UInteger/Integer (up to 64 bits), Float32, String, OctetString, TimeSpan, Record, and Array. A record bundles several values under subindexes.
- The IODD gives each parameter's type, range, default, and `accessRights` (`ro`, `wo`, `rw`).

#### Device Status Values (Index 36)

| Value | Meaning |
| --- | --- |
| 0 | Device is operating properly |
| 1 | Maintenance required |
| 2 | Out of specification |
| 3 | Functional check |
| 4 | Failure |

#### Device Access Locks (Index 12)

| Lock | Effect when set |
| --- | --- |
| Parameter access lock | The Device rejects ISDU write access to parameters |
| Data Storage lock | The Device does not take part in Data Storage upload or download |
| Local parameterization lock | The Device ignores local parameter changes (for example buttons or teach inputs) |
| Local user interface lock | The Device's local UI is disabled |

The IODD `SupportedAccessLocks` element lists which locks a given Device implements.

---

### Communication Paths for Parameter Access

| Path | Used for | Addressing |
| --- | --- | --- |
| **Page channel** | Direct Parameter Pages (cycle times, identity, Master Commands) | 5-bit address within Page 1 or Page 2 |
| **ISDU channel** | All indexed parameters (Index 2 and above) | 16-bit Index, 8-bit Subindex |
| **Event channel** | Event notification (including the Data Storage upload request) | Event code |

The Device state also matters. During **PREOPERATE**, the Master exchanges only On-request Data (no valid Process Data). This is where the Master normally parameterizes the Device and runs Data Storage. In **OPERATE**, Process Data runs cyclically and ISDU traffic continues in parallel.

The number of On-request octets per M-sequence depends on the M-sequence type. Protocol revision V1.1 added types with larger On-request payloads, which speeds up large transfers [exact sizes: verify in the specification].

---

### ISDU Protocol

#### Services

| Direction | I-Service code (bits 7–4) | Meaning |
| --- | --- | --- |
| Master → Device | `0001` | Write Request, 8-bit Index |
| Master → Device | `0010` | Write Request, 8-bit Index and Subindex |
| Master → Device | `0011` | Write Request, 16-bit Index and Subindex |
| Master → Device | `1001` | Read Request, 8-bit Index |
| Master → Device | `1010` | Read Request, 8-bit Index and Subindex |
| Master → Device | `1011` | Read Request, 16-bit Index and Subindex |
| Device → Master | `0101` | Write Response, positive |
| Device → Master | `0100` | Write Response, negative |
| Device → Master | `1101` | Read Response, positive |
| Device → Master | `1100` | Read Response, negative |

The low nibble of the first octet (bits 3–0) holds the ISDU length in octets, counted including the I-Service octet and the checksum octet. A value of 1 indicates that an extended length octet follows, which is used for ISDUs longer than 15 octets [verify exact length coding].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" aria-labelledby="isdu-t1">
<title id="isdu-t1">ISDU Frame Structure (svg_diagram)</title>
<rect width="760" height="290" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">ISDU Frame Structure (svg_diagram)</text>
<text x="30" y="56" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Generic ISDU layout</text>
<rect x="30" y="64" width="130" height="50" fill="#eef3fb" stroke="#333333" />
<text x="95" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I-Service</text>
<text x="95" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">service | length</text>
<rect x="160" y="64" width="110" height="50" fill="#f4f4f4" stroke="#333333" stroke-dasharray="4,3" />
<text x="215" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">ExtLength</text>
<text x="215" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">optional</text>
<rect x="270" y="64" width="110" height="50" fill="#fdf6e8" stroke="#333333" />
<text x="325" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Index</text>
<text x="325" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">1 or 2 octets</text>
<rect x="380" y="64" width="100" height="50" fill="#f4f4f4" stroke="#333333" stroke-dasharray="4,3" />
<text x="430" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Subindex</text>
<text x="430" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">optional</text>
<rect x="480" y="64" width="150" height="50" fill="#f0f7ee" stroke="#333333" />
<text x="555" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data</text>
<text x="555" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">write request or read response</text>
<rect x="630" y="64" width="100" height="50" fill="#eef3fb" stroke="#333333" />
<text x="680" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CHKPDU</text>
<text x="680" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">checksum</text>
<text x="30" y="160" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Example: Write Request, Index 64 = 500 (16-bit)</text>
<rect x="30" y="170" width="130" height="50" fill="#eef3fb" stroke="#333333" />
<text x="95" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">0x15</text>
<text x="95" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">write, length 5</text>
<rect x="270" y="170" width="110" height="50" fill="#fdf6e8" stroke="#333333" />
<text x="325" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">0x40</text>
<text x="325" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Index 64</text>
<rect x="480" y="170" width="150" height="50" fill="#f0f7ee" stroke="#333333" />
<text x="555" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">0x01 0xF4</text>
<text x="555" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">500 (big-endian)</text>
<rect x="630" y="170" width="100" height="50" fill="#eef3fb" stroke="#333333" />
<text x="680" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">0xA0</text>
<text x="680" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">XOR of octets</text>
<text x="30" y="258" font-family="Arial, sans-serif" font-size="11" fill="#111111">Dashed boxes are absent in this frame (8-bit Index form, no Subindex). Checksum shown as an illustrative XOR; verify the exact rule in the specification.</text>
</svg>

#### ISDU Error Codes

A negative response carries an error code and an additional code.

| Code | Meaning |
| --- | --- |
| 0x8011 | Index not available |
| 0x8012 | Subindex not available |
| 0x8020 | Service temporarily not available |
| 0x8021 | Service temporarily not available, local control |
| 0x8022 | Service temporarily not available, Device control |
| 0x8023 | Access denied |
| 0x8030 | Parameter value out of range |
| 0x8031 | Parameter value above limit |
| 0x8032 | Parameter value below limit |
| 0x8033 | Parameter length overrun |
| 0x8034 | Parameter length underrun |
| 0x8035 | Function not available |
| 0x8036 | Function temporarily unavailable |
| 0x8040 | Invalid parameter set |
| 0x8041 | Inconsistent parameter set |
| 0x8082 | Application not ready |

[Verify the code list against the specification revision you target.]

#### Transport Behavior

- An ISDU larger than one M-sequence's On-request capacity is segmented over several cycles, with flow control between Master and Device.
- The Device may need time to execute a service (flash write, internal computation). It signals that it is busy, and the Master waits for the response.
- The Master applies an ISDU timeout, specified as 5 s in the standard [verify]. Writes that trigger long Device operations must complete within it or the Master reports an ISDU error.

**Example**

Encoding a write of 500 to Index 64, and the matching read:

| Frame | Octets | Notes |
| --- | --- | --- |
| Write Request | `15 40 01 F4 A0` | `0x1` service, length 5, Index 0x40, data 0x01F4, XOR checksum |
| Positive Write Response | `52 52` | `0x5` service, length 2 |
| Negative Write Response | `44 80 30 F4` | `0x4` service, length 4, error 0x80, additional code 0x30 (value out of range) |
| Read Request | `93 40 D3` | `0x9` service, length 3, Index 0x40 |
| Positive Read Response | `D4 01 F4 21` | `0xD` service, length 4, value 0x01F4 |

[The checksum values shown follow a simple XOR-over-all-octets rule. Verify against the specification before implementing a stack.]

---

### Parameterization Workflows

#### 1. Single-Parameter Access

An engineering tool, PLC function block, or Master web interface issues a read or write for one Index/Subindex. The Master tunnels it as an ISDU. The Device validates the value (range, type, length, access rights, locks) and answers positively or negatively. Typical failure responses are 0x8030 (range), 0x8023 (access denied), and 0x8011 (unknown Index).

#### 2. Startup Parameterization by the Master

During Master startup, the Device is brought through the states below. Data Storage download, if applicable, takes place while the Device is still in PREOPERATE.

```mermaid
stateDiagram-v2
    [*] --> Startup
    Startup --> Identification: Communication established
    Identification --> Preoperate: Identity validated
    Preoperate --> Preoperate: Parameterization and Data Storage via ISDU
    Preoperate --> Operate: Master Command Device Operate
    Operate --> Operate: Cyclic Process Data plus acyclic ISDU
    Operate --> Preoperate: Fallback or restart
```

#### 3. Block Parameterization

Single writes may leave the Device temporarily inconsistent (for example, a lower limit written above the old upper limit). In block parameterization, the Master sends the entire set first and the Device checks consistency before activating it. The Device must declare support in its IODD (`blockParameter="true"`).

```mermaid
sequenceDiagram
    participant T as Engineering Tool or PLC
    participant M as IO-Link Master
    participant D as IO-Link Device
    T->>M: Start block transfer
    M->>D: System Command ParamDownloadStart (0x05)
    D-->>M: Positive response
    loop For each parameter
        M->>D: ISDU Write Request
        D-->>M: Positive response, value not yet active
    end
    M->>D: System Command ParamDownloadEnd (0x06)
    D->>D: Check consistency of the parameter set
    alt Set consistent
        M->>D: System Command ParamDownloadStore (0x07)
        D->>D: Activate and store non-volatile
        D-->>M: Positive response
    else Set inconsistent
        D-->>M: Negative response (0x8041 Inconsistent parameter set)
        M->>D: System Command ParamBreak (0x08)
    end
    M-->>T: Result
```

#### 4. System Commands (Index 2)

| Command | Code | Effect |
| --- | --- | --- |
| ParamDownloadStart | 0x05 | Begin block parameter transfer |
| ParamDownloadEnd | 0x06 | End of transfer, triggers consistency check |
| ParamDownloadStore | 0x07 | Activate and store the transferred set |
| ParamBreak | 0x08 | Abort block transfer and discard the set |
| Device Reset | 0x80 | Restart the Device |
| Application Reset | 0x81 | Reset the application to a defined state |
| Restore Factory Settings | 0x82 | Reset parameters to factory defaults |
| Back-to-Box | 0x83 | Return the Device to its as-delivered state |
| Vendor-specific | 0xA0–0xFF | For example teach, calibration, or trigger commands |

[Verify code assignments and vendor range in the specification revision you target. The IODD lists which commands a given Device supports.]

#### 5. Local Parameterization

Some Devices have buttons, teach inputs, or displays that change parameters locally. After a local change, the Device's parameter set differs from the Master's backup. The Device therefore sets its upload flag and raises the Data Storage upload request Event (below), so the Master can capture the new values. The *local parameterization lock* disables this path.

#### 6. Consistency and Side Effects

Some writes change other parameters. A teach command may overwrite thresholds, for example. The IODD marks such parameters with `modifiesOtherVariables="true"` so that tools reread dependent values after the write.

**Example**

IODD excerpt showing how parameters declare Data Storage behavior:

```xml
<!-- Persistent configuration: part of Data Storage by default -->
<Variable id="V_SP1" index="64" accessRights="rw" defaultValue="500">
  <Datatype xsi:type="UIntegerT" bitLength="16">
    <ValueRange lowerValue="10" upperValue="2000"/>
  </Datatype>
  <Name textId="TN_SP1"/>
</Variable>

<!-- Dynamic counter: must not be restored onto a replacement Device -->
<Variable id="V_OperatingHours" index="67" accessRights="ro"
          dynamic="true" excludedFromDataStorage="true">
  <Datatype xsi:type="UIntegerT" bitLength="32"/>
  <Name textId="TN_OpHours"/>
</Variable>

<!-- Writing the teach value changes other parameters; tools must reread them -->
<Variable id="V_TeachValue" index="68" accessRights="wo"
          modifiesOtherVariables="true">
  <Datatype xsi:type="UIntegerT" bitLength="8"/>
  <Name textId="TN_TeachValue"/>
</Variable>
```

---

### Device Data Storage

#### Concept

Device Data Storage keeps a copy of the Device's parameter set in the Master's non-volatile memory, per port. If the Device is swapped for an identical type, the Master downloads the stored set into the new Device, and the replacement starts with the old configuration. In vendor documentation the feature also appears under names such as *Parameter Server*, *Backup/Restore*, or *Data Storage* [terminology varies by vendor].

**Key Points**

- The Device decides *what* is stored. It publishes an Index list of the parameters that belong to its Data Storage object.
- The Device decides *when* a backup is needed, through an upload flag and an Event.
- The Master decides *whether* to act, through its port configuration (upload enabled, download enabled).
- The stored object is limited to **2048 octets** in IO-Link V1.1 [verify]. The Master reserves a corresponding storage area for each port.

#### Data Storage Index (Index 3)

| Subindex | Name | Purpose |
| --- | --- | --- |
| 1 | DS_Command | Master controls the transfer (start/end of upload or download, break) |
| 2 | State_Property | Device state: upload flag and Data Storage lock |
| 3 | Data_Storage_Size | Size in octets of the Device's current parameter set |
| 4 | Parameter_Checksum | Checksum over the parameter set, used for change detection |
| 5 | Index_List | List of Index/Subindex entries that form the stored set |

[Subindex widths and the checksum algorithm (a 32-bit CRC in V1.1) should be verified in the specification.]

DS_Command values (typical): `0x01` UploadStart, `0x02` UploadEnd, `0x03` DownloadStart, `0x04` DownloadEnd, `0x05` Break.

#### Upload Request Event

When a stored parameter changes through ISDU write or local parameterization, the Device sets its upload flag and reports the standard Event **DS_UPLOAD_REQ** (code `0xFF91`, decimal 65425). The Master reacts by starting an upload if upload is enabled for that port and the Data Storage lock is not set.

#### Stored Record Format

The Master stores the Device's parameters together with header information such as the Device identity (Vendor ID, Device ID), the data size, and the checksum. Conceptually each parameter in the stored set is serialized as follows [illustrative layout; verify in the specification]:

| Field | Size |
| --- | --- |
| Index | 2 octets |
| Subindex | 1 octet |
| Length | 1 octet |
| Data | Length octets |

The size of the serialized set is:

$$S_{DS} = \sum_{i=1}^{N} (L_i + 4)$$

where $N$ is the number of stored parameters, $L_i$ is the data length of parameter $i$, and 4 is the per-entry overhead from the layout above. The set must stay within the 2048-octet limit.

#### Master-Side Configuration

| Port setting | Typical effect |
| --- | --- |
| Data Storage disabled | The Master neither uploads nor downloads |
| Backup/Restore (upload and download enabled) | Master captures changes and restores them on replacement |
| Restore only (download enabled, upload disabled) | Master pushes its stored set to the Device and never overwrites it with Device values |
| Clear Data Storage | Master deletes the stored record for the port |

In the specification, these settings correspond to two independent switches: *upload enabled* and *download enabled*. Vendors expose them under their own names. Port **inspection level** (no check, type-compatible, identical) determines whether a connected Device is accepted. Data Storage only operates on Devices accepted on the port [behavior varies by vendor].

#### Decision Logic at Startup

```mermaid
flowchart TD
    A["Device identified and port validated"] --> B{"Data Storage enabled for port"}
    B -->|No| Z["No Data Storage action"]
    B -->|Yes| C["Read State_Property and Parameter_Checksum from Index 3"]
    C --> D{"Master record empty"}
    D -->|Yes| E{"Upload enabled"}
    E -->|Yes| U["Upload parameter set to Master"]
    E -->|No| Z
    D -->|No| F{"Device upload flag set"}
    F -->|Yes| G{"Upload enabled"}
    G -->|Yes| U
    G -->|No| Z
    F -->|No| H{"Checksums equal"}
    H -->|Yes| Z
    H -->|No| I{"Download enabled"}
    I -->|Yes| W["Download stored set to Device"]
    I -->|No| Z
    U --> Y["Continue to OPERATE"]
    W --> Y
    Z --> Y
```

[Exact precedence rules and tie-breaking (for example, what happens when both the flag is set and the checksums differ) vary by Master implementation.]

#### Automatic Device Replacement

```mermaid
sequenceDiagram
    participant S as Old Device
    participant M as IO-Link Master
    participant N as New Device
    Note over S,M: Normal operation, Master holds backup
    S->>M: Event DS_UPLOAD_REQ after a parameter change
    M->>S: Upload via DS_Command and ISDU reads
    M->>M: Store parameter set and checksum for the port
    Note over S,N: Device is replaced with the same type
    M->>N: Read identity, validate port
    M->>N: Read Index 3 state and checksum
    N-->>M: Factory defaults, checksum differs
    M->>N: DS_Command DownloadStart
    M->>N: ISDU writes of the stored parameters
    M->>N: DS_Command DownloadEnd
    N->>N: Check and store parameters
    M->>N: Go to OPERATE
```

#### Replacement Scenarios

| Situation | Typical outcome |
| --- | --- |
| New identical Device with factory defaults, Master holds backup | Download restores the old configuration |
| Same Device re-plugged, unchanged | Checksums match, no transfer |
| Device parameters changed by tool or local input | Device sets upload flag, Master uploads (if enabled) |
| First commissioning, Master record empty | Master uploads the Device's current set (if enabled) |
| Device of a different type on the port | Port validation fails, or storage is replaced, depending on inspection level and vendor |
| Data Storage lock set in the Device | No upload or download |
| Factory reset performed while download is enabled and upload is disabled | Master may restore the old stored set at the next startup |

#### Excluding Data from Storage

- Dynamic values (operating hours, counters, calibration measurements) must not be restored onto a replacement Device. The Device leaves them out of its Index list, and the IODD marks them with `excludedFromDataStorage="true"`.
- The Device's own Index list is authoritative for what is stored. The IODD attribute documents it for engineering tools [Inference: tools generally do not feed the IODD to the Master for this purpose].
- Parameters that identify the *individual* unit (serial number, calibration data) belong to the Device and are not part of the stored set.

---

### Integration with Fieldbus and Higher-Level Systems

The Master exposes ISDU access to the controller through the acyclic services of its fieldbus interface. Examples are record-data services on PROFINET (commonly wrapped in PLC function blocks such as Siemens `IOL_CALL` and `IO_LINK_DEVICE`), explicit messaging on EtherNet/IP, and CoE/SDO on EtherCAT. Many Masters also offer web, REST/JSON, or OPC UA interfaces for parameter access and Data Storage management [vendor-specific; consult the Master documentation].

**Typical commissioning flow in a controller-centric architecture**

1. Import the Master's fieldbus description (for example GSDML or EDS) and the Devices' IODD files into the engineering tool.
2. Configure each port: mode, inspection level, and Data Storage setting.
3. Parameterize the Devices through the tool (ISDU writes) or write parameters from the PLC program.
4. Let the Master upload the Device configurations (Data Storage).
5. For field replacement, connect the new Device. The Master restores its parameters without an engineering tool.

---

### Timing and Throughput

ISDU transfer speed is limited by the cycle time $T_{cycle}$ and the number $n_{OD}$ of On-request octets per M-sequence. As a first-order estimate for transferring $L$ octets one way:

$$T_{transfer} \approx \left\lceil \frac{L}{n_{OD}} \right\rceil \cdot T_{cycle}$$

This ignores flow-control overhead, Device response delays, and non-volatile memory write times, which often dominate.

For a Device with $T_{cycle} = 2.3\,\text{ms}$, consider a Data Storage download of 20 parameters totaling 512 octets of data, so $S_{DS} = 512 + 20 \cdot 4 = 592$ octets:

| $n_{OD}$ | Estimated transfer time |
| --- | --- |
| 1 octet | $592 \cdot 2.3\,\text{ms} \approx 1.36\,\text{s}$ |
| 8 octets | $\lceil 592/8 \rceil \cdot 2.3\,\text{ms} = 74 \cdot 2.3\,\text{ms} \approx 170\,\text{ms}$ |

At the 2048-octet maximum with $n_{OD} = 1$, the transfer alone takes about $2048 \cdot 2.3\,\text{ms} \approx 4.7\,\text{s}$. [Illustrative estimates, not benchmarks. Real times depend on the Master, M-sequence type, and the Device's processing.]

A longer $T_{cycle}$ (set by the Master or by the Device's `MinCycleTime` in Direct Parameter Page 1) slows parameter access proportionally, since $T_{cycle} = T_{offset} + m \cdot T_{base}$ for a Device that reports its minimum cycle time as a time base and multiplier. Large parameter sets in applications that run fast cycles therefore deserve measurement.

---

### Implementation Examples

**Example**

Python helper that encodes and parses the ISDU frames from the table above:

```python
def chk(octets):
    c = 0
    for o in octets:
        c ^= o
    return c

def build_write(index: int, data: bytes) -> bytes:
    """Write Request, 8-bit Index form. Length field must be <= 15."""
    length = 1 + 1 + len(data) + 1            # I-Service + Index + data + CHKPDU
    assert length <= 15, "extended length not handled in this sketch"
    frame = bytearray([(0x1 << 4) | length, index]) + data
    frame.append(chk(frame))
    return bytes(frame)

def build_read(index: int) -> bytes:
    frame = bytearray([(0x9 \<\< 4) | 3, index])
    frame.append(chk(frame))
    return bytes(frame)

def parse_response(frame: bytes):
    assert chk(frame[:-1]) == frame[-1], "checksum mismatch"
    service = frame[0] \>\> 4
    if service == 0xD:                          # Read Response (+)
        return ("read+", int.from_bytes(frame[1:-1], "big"))
    if service == 0x5:                          # Write Response (+)
        return ("write+", None)
    if service in (0x4, 0xC):                   # Response (-)
        return ("error", (frame[1] << 8) | frame[2])
    raise ValueError("unknown service")

w = build_write(64, (500).to_bytes(2, "big"))
r = build_read(64)
print("Write req :", w.hex(" "))
print("Read req  :", r.hex(" "))

kind, val = parse_response(bytes.fromhex("d401f421"))
print(f"Read resp : {kind}, value={val}")

kind, code = parse_response(bytes.fromhex("448030f4"))
print(f"Write neg : {kind}, error={code:#06x}")
```

**Output**

```text
Write req : 15 40 01 f4 a0
Read req  : 93 40 d3
Read resp : read+, value=500
Write neg : error, error=0x8030
```

**Example**

Simulation of Data Storage serialization and the typical startup decision. This is a teaching model of the logic, not a protocol stack:

```python
import struct, zlib

def serialize(params, index_list):
    blob = b""
    for idx, sub in index_list:
        data = params[(idx, sub)]
        blob += struct.pack(">HBB", idx, sub, len(data)) + data
    return blob

def decide(record, dev_crc, upload_flag, up_en, down_en):
    if record is None:
        return "UPLOAD" if up_en else "NONE"
    if upload_flag:
        return "UPLOAD" if up_en else "NONE"
    if dev_crc != record:
        return "DOWNLOAD" if down_en else "NONE"
    return "NONE"

INDEX_LIST = [(64, 0), (65, 0), (66, 0)]           # persistent parameters only
configured = {(64, 0): (500).to_bytes(2, "big"),
              (65, 0): bytes([1]),
              (66, 0): (30).to_bytes(2, "big")}
defaults   = {(64, 0): (100).to_bytes(2, "big"),
              (65, 0): bytes([0]),
              (66, 0): (30).to_bytes(2, "big")}

blob = serialize(configured, INDEX_LIST)
print("Stored set:", blob.hex(), f"({len(blob)} octets)")

stored_crc   = zlib.crc32(blob)
default_crc  = zlib.crc32(serialize(defaults, INDEX_LIST))

print("1 first commissioning :", decide(None,       stored_crc,  False, True,  True))
print("2 unchanged Device    :", decide(stored_crc, stored_crc,  False, True,  True))
print("3 local teach change  :", decide(stored_crc, default_crc, True,  True,  True))
print("4 replaced Device     :", decide(stored_crc, default_crc, False, True,  True))
```

**Output**

```text
Stored set: 0040000201f4004100010100420002001e (17 octets)
1 first commissioning : UPLOAD
2 unchanged Device    : NONE
3 local teach change  : UPLOAD
4 replaced Device     : DOWNLOAD
```

The CRC-32 here is only a stand-in for change detection. The Parameter_Checksum algorithm used by a real Device is defined by the specification.

---

### Security and Safety Considerations

- Classic IO-Link parameter access has no cryptographic authentication in the Device protocol [Inference based on the protocol design; confirm for your revision]. Protection relies on the Device Access Locks, on physical access to the cable, and on network segmentation and access control of the Master's fieldbus and web interfaces.
- The parameter access lock and Data Storage lock prevent accidental or unauthorized changes at the Device level. They should be set once a machine is validated.
- Unintended automatic downloads can overwrite a deliberately changed configuration. Confirm the port's Data Storage setting before swapping or re-teaching Devices.
- Parameters affecting functional safety belong in dedicated safety mechanisms. Ordinary ISDU parameterization is not a safety function.

---

### Best Practices

- **Choose the Data Storage mode on purpose.** Use Backup/Restore for flexible commissioning and Restore-only for machines where the PLC project or approved configuration is the authority.
- **Exclude dynamic data** from the stored set and mark it in the IODD.
- **Keep parameter sets compact.** Large sets lengthen replacement time and approach the 2048-octet limit.
- **Define ranges and defaults** for every writable parameter in the IODD, so tools reject invalid values before any ISDU is sent.
- **Prefer block parameterization** where parameters depend on each other.
- **Test replacement.** Swap a Device on a test port and verify that the new unit reaches the same configuration without a tool.
- **Clear stale records** when a port is reassigned to a different Device type.
- **Document the Application Specific Tag and Location Tag** so that uploaded configurations remain traceable to plant locations.
- **Lock after validation.** Set the parameter access lock when commissioning is complete, if the Device supports it.

---

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Write returns 0x8030, 0x8031, or 0x8032 | Value outside the Device's range, or the IODD range differs from the firmware |
| Write returns 0x8023 | Parameter is read-only or Parameter Access Lock is set |
| Write returns 0x8011 or 0x8012 | Wrong Index or Subindex, often an IODD that does not match the firmware |
| Write returns 0x8020 to 0x8022 or 0x8036 | Device is busy, in local control, or the function is temporarily unavailable. Retry later |
| Block download ends with 0x8041 | Set is inconsistent. Check dependent parameters and limits |
| Replacement Device does not get the old settings | Data Storage disabled or download not enabled, Data Storage lock set, record empty, or Device type rejected by port validation |
| Old settings reappear after a factory reset | Download is enabled and the Master restored the stored set at the next startup |
| Backup never updates | Upload disabled, Device does not raise the upload request, or local parameterization lock prevents the trigger |
| Long delay when a port starts | Large Data Storage transfer at a slow cycle time or small On-request payload |
| Different behavior across Master brands | Vendor-specific decision logic and defaults. Consult the Master documentation |

[Behavior varies by Master firmware and Device implementation.]

---

**Conclusion**

IO-Link parameterization combines an indexed parameter model, the ISDU transport, System Commands, and Device Access Locks into a tool-independent way to configure Devices at the sensor and actuator level. Device Data Storage builds on that foundation: the Device marks its changes, the Master keeps a checksum-verified backup, and a replacement Device receives the stored set during startup. Correct use depends on three things: which parameters belong in the stored set, how each port's upload and download switches are configured, and an IODD that matches the firmware.

**Related Topics**

- IO-Link Device Description (IODD) structure and tooling
- M-sequence types, cycle time, and Master state machines
- IO-Link Events and diagnostics (Device Status, Detailed Device Status)
- IO-Link Master port configuration and inspection levels
- Fieldbus integration of IO-Link (PROFINET, EtherNet/IP, EtherCAT)
- IO-Link Safety
- IO-Link in IIoT architectures (REST, OPC UA, MQTT gateways)
- Device replacement and commissioning procedures