## Implementing PROFINET, EtherNet/IP, and EtherCAT Devices


### Overview

PROFINET, EtherNet/IP, and EtherCAT are the three most widely deployed industrial Ethernet protocols for cyclic I/O. All three move process data between a controller (PLC, IPC, motion controller) and field devices (I/O blocks, drives, sensors), and each has a different answer to the question of how real-time behavior is achieved on top of Ethernet.

| Aspect | PROFINET (PROFINET IO) | EtherNet/IP (CIP) | EtherCAT |
| --- | --- | --- | --- |
| Governing body | PROFIBUS & PROFINET International (PI) | ODVA | EtherCAT Technology Group (ETG) |
| Real-time mechanism | Prioritized layer-2 frames (RT), time-slotted (IRT), TSN | CIP over UDP (implicit I/O) and TCP (explicit messaging) | Processing on the fly: one frame passes through all slaves |
| Device role names | IO-Controller, IO-Device, IO-Supervisor | Scanner (originator), Adapter (target) | Master (MainDevice), Slave (SubDevice) |
| Transport | EtherType `0x8892` (RT), UDP/IP for acyclic and discovery | TCP/UDP ports 44818 (explicit), 2222 (implicit I/O) | EtherType `0x88A4` (or EtherCAT in UDP, port 0x88A4) |
| Device description | GSDML (XML) | EDS (INI-style text) | ESI (XML) |
| Typical hardware for devices | Standard MAC (RT) or ASIC/FPGA with switch (IRT) | Standard MAC with 2-port switch (for DLR) | ESC (EtherCAT Slave Controller) is effectively required |
| Typical minimum cycle | Around 1 ms (RT), sub-ms down to 31.25 µs send clock (IRT) | Requested Packet Interval, commonly 1 to 100 ms | Roughly 100 µs and below with distributed clocks |
| Topology | Line, star, ring (MRP) | Star, line, ring (DLR) | Line, ring, tree, star |
| Synchronization | IEEE 1588 / IRT / 802.1AS | CIP Sync (IEEE 1588) | Distributed Clocks (DC) |

This reference covers:

- Common device architecture and design decisions
- Protocol-specific mechanisms and device state machines
- Device implementation steps and code patterns for each protocol
- Device description files, conformance, and certification
- Multiprotocol design, testing, security, and pitfalls

**Key Points**

- A conformant device needs more than a working stack: it needs the correct device description file, identity values, conformance test results, and often a membership and vendor ID from the governing organization.
- EtherCAT slaves require dedicated slave controller hardware; PROFINET RT and EtherNet/IP devices can run on a standard MAC, although embedded switches are practically required for line topology.
- Figures, port numbers, and register values should be confirmed against the current specification edition and silicon datasheet [Unverified: details may differ between specification versions and vendor stacks].

---

### Common Device Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Industrial Ethernet Device Architecture (svg_diagram)</text>
<rect x="40" y="50" width="700" height="56" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="390" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Device Application</text>
<text x="390" y="96" text-anchor="middle" fill="#1a1a1a">I/O handling, control, parameters, diagnostics, safety application</text>
<rect x="40" y="120" width="700" height="56" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="390" y="146" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Data Model and Process Image</text>
<text x="390" y="166" text-anchor="middle" fill="#1a1a1a">Modules/slots (PROFINET), CIP objects and assemblies (EtherNet/IP), object dictionary and PDOs (EtherCAT)</text>
<rect x="40" y="190" width="220" height="110" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="150" y="216" text-anchor="middle" font-weight="bold" fill="#1a1a1a">PROFINET stack</text>
<text x="150" y="238" text-anchor="middle" fill="#1a1a1a">RPC, CM, cyclic RT/IRT,</text>
<text x="150" y="258" text-anchor="middle" fill="#1a1a1a">alarms, DCP, LLDP, SNMP,</text>
<text x="150" y="278" text-anchor="middle" fill="#1a1a1a">MRP, I&amp;M</text>
<rect x="280" y="190" width="220" height="110" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="390" y="216" text-anchor="middle" font-weight="bold" fill="#1a1a1a">EtherNet/IP stack</text>
<text x="390" y="238" text-anchor="middle" fill="#1a1a1a">CIP objects, connection</text>
<text x="390" y="258" text-anchor="middle" fill="#1a1a1a">manager, encapsulation,</text>
<text x="390" y="278" text-anchor="middle" fill="#1a1a1a">TCP/IP, DLR, ACD</text>
<rect x="520" y="190" width="220" height="110" rx="8" fill="#e0e7ff" stroke="#4338ca" stroke-width="2" />
<text x="630" y="216" text-anchor="middle" font-weight="bold" fill="#1a1a1a">EtherCAT slave stack</text>
<text x="630" y="238" text-anchor="middle" fill="#1a1a1a">AL state machine, mailbox,</text>
<text x="630" y="258" text-anchor="middle" fill="#1a1a1a">CoE/FoE/EoE, PDO mapping,</text>
<text x="630" y="278" text-anchor="middle" fill="#1a1a1a">SyncManager, DC</text>
<rect x="40" y="314" width="700" height="56" rx="8" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="390" y="340" text-anchor="middle" font-weight="bold" fill="#1a1a1a">OS Abstraction and Drivers</text>
<text x="390" y="360" text-anchor="middle" fill="#1a1a1a">RTOS tasks, timers, memory pools, MAC/ESC/ASIC driver, NVM</text>
<rect x="40" y="384" width="700" height="56" rx="8" fill="#e5e7eb" stroke="#374151" stroke-width="2" />
<text x="390" y="410" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Hardware</text>
<text x="390" y="430" text-anchor="middle" fill="#1a1a1a">MCU/SoC/FPGA, PHYs, 2-port switch or ESC, magnetics, oscillator</text>
</svg>

#### Design Decisions Common to All Three

| Decision | Options | Considerations |
| --- | --- | --- |
| Silicon | MCU with integrated MAC/switch, MCU with integrated ESC, communication ASIC, FPGA with IP, external module | Cycle time, cost at volume, certification path |
| Stack source | Open source, commercial source license, pre-certified module | Licensing, support, conformance effort |
| Process image handling | Direct application access, double buffering, mutex-protected copy | Data consistency across a cycle |
| Task priorities | ISR, cyclic task, protocol task, application, background | Deterministic cyclic path with non-real-time work isolated |
| Time base | Local timer, PTP clock, EtherCAT DC | Required synchronization accuracy |
| Non-volatile storage | Parameters, identity, IP/name, calibration | Wear, atomic writes, factory reset |
| Firmware update | Bootloader, FoE (EtherCAT), web, PROFINET/CIP file services | Secure, recoverable update path |

#### Data Consistency Between Network and Application

The cyclic data exchange runs asynchronously to the application. A cycle-consistent snapshot is typically produced with one of these approaches:

| Technique | Description |
| --- | --- |
| Triple buffering (ESC SyncManager buffered mode) | Hardware provides a consistent buffer handover; no software locking |
| Double buffer with index swap | Producer writes inactive buffer, then atomically swaps an index |
| Mutex-protected copy | Simple; keep critical sections short and use priority inheritance |
| Cycle-synchronous exchange | The application copies input/output data at a fixed point in each cycle triggered by a sync event |

---

### PROFINET IO Device Implementation

#### Roles and Conformance Classes

A **PROFINET IO-Device** exposes a modular structure of **slots** and **subslots**, each carrying input and/or output data. An **IO-Controller** establishes an **Application Relationship (AR)** with the device and, within it, one or more **Communication Relationships (CRs)**.

| Concept | Description |
| --- | --- |
| AR (Application Relationship) | Logical connection between controller and device, established through DCE/RPC over UDP |
| IOCR (IO Communication Relationship) | Cyclic data channel; Input CR (device to controller) and Output CR (controller to device) |
| Alarm CR | Carries acyclic alarms (diagnosis, process, pull/plug) |
| Record data | Acyclic read/write of parameters and diagnostics through RPC |
| API (Application Process Identifier) | Namespace for profiles; API 0 is the default |
| Module / Submodule | GSDML-level descriptions of pluggable or virtual units |
| I&M (Identification and Maintenance) | Standardized device identification records (I&M0 to I&M4 and beyond) |

| Conformance class | Capabilities |
| --- | --- |
| CC-A | Basic RT cyclic and acyclic communication, alarms, DCP, LLDP |
| CC-B | CC-A plus network diagnostics (SNMP), topology detection (LLDP), and media redundancy client (MRP) |
| CC-C | CC-B plus IRT with isochronous real-time and synchronized cycles; requires ASIC or FPGA support |
| CC-D | TSN-based communication (PROFINET over TSN) [Unverified: naming and availability follow the current PI specification] |

#### Communication Stack Elements

| Function | Protocol / mechanism |
| --- | --- |
| Device discovery and naming | **DCP** (Discovery and Configuration Protocol): Ethernet layer-2, identifies devices by name, sets name and IP |
| Neighborhood detection | **LLDP** (IEEE 802.1AB) exchanges chassis/port identity; supports topology-based naming |
| Connection establishment | **DCE/RPC** (UDP) for Connect, Control (parameter end, application ready), Read, Write, Release |
| Cyclic data | **RT_CLASS_1** frames (EtherType `0x8892`, VLAN priority 6), with a **FrameID** identifying the data stream, cycle counter, data status, and transfer status |
| Alarms | **RTA** (RT Acyclic) frames with acknowledgment |
| Network management | **SNMP** (MIB-II, LLDP MIB, PROFINET MIB) |
| Ring redundancy | **MRP** (Media Redundancy Protocol, IEC 62439-2) with a ring manager (MRM) and clients (MRC) |
| Time sync (CC-C, TSN) | IEEE 1588 / 802.1AS and the IRT scheduler |

#### Connection Sequence

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify (multicast)
    D->>C: DCP Identify response (name, IP, vendor/device ID)
    C->>D: DCP Set (name and IP, if required)
    C->>D: RPC Connect request (AR, IOCRs, expected configuration)
    D->>C: RPC Connect response (accepted or errors)
    C->>D: RPC Write (parameters, record data)
    C->>D: RPC Control: Parameter End
    D->>C: RPC Control response
    Note over D: Device prepares application
    D->>C: RPC Control (from device): Application Ready
    C->>D: Control response
    loop Every cycle
        C->>D: Output CR (RT frame)
        D->>C: Input CR (RT frame)
    end
    D->>C: Alarm (RTA) on event
    C->>D: Alarm acknowledgment
```

#### Cyclic Frame Layout (RT_CLASS_1)

| Field | Size | Content |
| --- | --- | --- |
| Destination / Source MAC | 12 bytes | Unicast or multicast |
| VLAN tag (optional but typical) | 4 bytes | PCP = 6 for RT |
| EtherType | 2 bytes | `0x8892` |
| FrameID | 2 bytes | Identifies the CR (for example `0xC000` to `0xFBFF` for RT_CLASS_1 unicast) |
| Cyclic data | 40 to 1440 bytes | IO data with IOPS/IOCS per submodule |
| Cycle counter | 2 bytes | Increments at a unit of 31.25 µs |
| Data status | 1 byte | Primary/backup, data valid, provider state, problem indicator |
| Transfer status | 1 byte | Reserved/zero |

Each submodule's data is followed by an **IOPS** (provider status) or **IOCS** (consumer status) byte indicating good or bad data. The cyclic payload is therefore a concatenation of `[data][IOPS]` blocks for inputs and `[IOCS]` bytes for output consumer status, in an order defined during Connect.

**Cycle timing**

The **send clock** is a multiple of 31.25 µs, and the **reduction ratio** (RR) determines the actual update interval:

$$T_{update} = T_{sendclock} \times RR$$

**Example**

With a send clock factor of 32 (1 ms send clock) and a reduction ratio of 4:

- $T_{sendclock} = 32 \times 31.25\ \mu s = 1\ ms$
- $T_{update} = 1\ ms \times 4 = 4\ ms$

**Output**

| Quantity | Value |
| --- | --- |
| Send clock | 1 ms |
| Reduction ratio | 4 |
| Update time | 4 ms |

The device also monitors the controller: if no valid frame arrives within the **data hold factor** times the update time, the device declares a watchdog timeout, aborts the AR, and applies the configured fail-safe output state.

#### Implementation Steps for an IO-Device

1. **Select silicon and stack** (CC-A/B with standard MAC and embedded switch, or CC-C with an IRT-capable ASIC/FPGA). Obtain a PROFINET stack and a Vendor ID from PI.
2. **Define the device model**: modules, submodules, data lengths, parameters, and diagnosis definitions.
3. **Create the GSDML** file describing the device access point (DAP), modules, submodules, I/O data, parameters, and I&M support. Validate it with PI's GSDML checker.
4. **Integrate the stack** with OS/driver ports: raw Ethernet send/receive, timers, non-volatile storage, and LLDP/SNMP data.
5. **Implement the application callbacks**: connect, parameter end, application ready, read/write record, alarm handling, and release.
6. **Implement the cyclic data path** with consistent input/output buffers and correct IOPS/IOCS handling.
7. **Support name and IP assignment** through DCP, including "reset to factory" via DCP and local storage of the station name.
8. **Implement diagnostics and alarms** (channel diagnostics, extended channel diagnostics, pull/plug).
9. **Run PI's conformance test** (PROFINET Certification Tester) and submit to a PI-accredited test lab.

#### Application Callback Pattern

The pattern below mirrors the callback structure of open-source stacks such as p-net. Names, signatures, and required fields differ between stacks and versions, so treat it as a structural sketch [Unverified: API varies by stack and version].

```c
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

/* Process image shared between the stack callback context and the application */
typedef struct {
    uint8_t inputs[4];     /* device -> controller */
    uint8_t outputs[4];    /* controller -> device */
} process_image_t;

static process_image_t pi;

/* Called by the stack when the controller sends the Connect request.
 * The device validates that the expected module/submodule identifiers match what it can provide. */
int app_connect_ind(uint32_t arep, int *result)
{
    (void)arep;
    /* check expected configuration against the plugged modules; set *result on error */
    *result = 0;
    return 0;
}

/* Called when the controller signals Parameter End: parameters written via record data
 * are complete, and the device should now prepare its application and then call the
 * stack's "application ready" function. */
int app_parameter_end_ind(uint32_t arep)
{
    (void)arep;
    /* apply parameters, prepare outputs in a safe state, then:
       stack_application_ready(arep);  (placeholder) */
    return 0;
}

/* Cyclic output data from the controller (the stack copies it into the buffer).
 * 'iops' is the provider status the controller supplied for this submodule. */
void app_new_output_data(const uint8_t *data, uint16_t len, uint8_t iops)
{
    if (len == sizeof(pi.outputs)) {
        if (iops == 0x80) {                           /* 0x80 = GOOD in IOPS encoding */
            memcpy(pi.outputs, data, len);
        } else {
            memset(pi.outputs, 0, len);               /* configured fail-safe value */
        }
    }
}

/* Cyclic input data provided to the stack */
void app_get_input_data(uint8_t *data, uint16_t len, uint8_t *iops)
{
    if (len == sizeof(pi.inputs)) memcpy(data, pi.inputs, len);
    *iops = 0x80;                                     /* data valid */
}

/* Acyclic record data (example: index 0x1234 holds a device parameter block) */
int app_read_record(uint16_t index, uint8_t *buf, uint16_t *len)
{
    if (index == 0x1234) {
        memset(buf, 0xAA, 8);
        *len = 8;
        return 0;
    }
    return -1;                                        /* unknown index: stack reports error */
}

/* Called when the AR is torn down or the watchdog expires */
void app_release_ind(uint32_t arep)
{
    (void)arep;
    memset(pi.outputs, 0, sizeof(pi.outputs));        /* apply fail-safe state */
}
```

**Key Points**

- The device must never leave outputs in an undefined state: apply the fail-safe values on AR abort, watchdog expiry, and when IOPS signals bad data.
- Parameter handling must be completed *before* signaling application-ready, because the controller treats that event as the start of valid cyclic exchange.
- PROFINET relies on correct **station name** assignment; names follow DNS-label rules (lowercase letters, digits, hyphen, dot) and are stored persistently.

#### GSDML Skeleton

```xml
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile">
  <ProfileBody>
    <DeviceIdentity VendorID="0x0000" DeviceID="0x0001">
      <InfoText TextId="T_DeviceInfo"/>
      <VendorName Value="Example Vendor"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Example IO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..4"
            ModuleIdentNumber="0x00000001" MinDeviceInterval="32"
            ImplementationType="Example" DNS_CompatibleName="example-io"
            FixedInSlots="0" ObjectUUID_LocalIndex="1">
          <!-- IO data, parameter records, I&M support, MRP, SNMP flags -->
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList>
        <!-- Module items with submodule identification numbers and data lengths -->
      </ModuleList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

This is a structural illustration only; a valid GSDML must follow the schema of the current GSDML version, with complete DAP attributes, text and graphics references, and a correct vendor ID.

#### IRT and TSN Considerations

CC-C devices require a hardware scheduler, hardware timestamping, and cut-through forwarding in the embedded switch. The stack runs the application on a cycle clock derived from the synchronized time. For these devices the practical route is a certified IRT ASIC or FPGA IP with the vendor's reference stack, since the time-slot scheduling is implemented in hardware [Inference: based on typical industry practice].

---

### EtherNet/IP Adapter Implementation

#### CIP Model

EtherNet/IP uses the **Common Industrial Protocol (CIP)**, an object-oriented protocol carried over standard TCP/IP and UDP/IP. A device exposes a set of **CIP objects**, each with **class**, **instance**, and **attribute** addressing and a set of **services** (Get_Attribute_Single, Set_Attribute_Single, and so on).

| Required / common object | Class code | Purpose |
| --- | --- | --- |
| Identity | `0x01` | Vendor ID, device type, product code, revision, status, serial number, product name |
| Message Router | `0x02` | Routes explicit messages to objects |
| Assembly | `0x04` | Groups attributes into data blocks used for I/O connections |
| Connection Manager | `0x06` | Opens and closes connections (Forward_Open / Forward_Close) |
| TCP/IP Interface | `0xF5` | IP configuration, host name, interface configuration |
| Ethernet Link | `0xF6` | Link status, speed, counters, MAC address |
| DLR | `0x47` | Device Level Ring state and configuration |
| QoS | `0x48` | DSCP and 802.1Q settings |
| Parameter | `0x0F` | Device parameters for configuration tools |
| Device-profile-specific objects | Varies | For example discrete I/O, motor data, drive objects |

#### Encapsulation and Port Usage

| Channel | Transport | Port | Purpose |
| --- | --- | --- | --- |
| Explicit messaging | TCP | 44818 | Connected and unconnected request/response (configuration, diagnostics) |
| Discovery (ListIdentity) | UDP | 44818 | Device discovery |
| Implicit I/O messaging | UDP | 2222 | Cyclic I/O data (class 0/1 connections), typically unicast or multicast |

Explicit messages are wrapped in the **EtherNet/IP encapsulation header** (24 bytes), whose commands include `RegisterSession` (0x0065), `SendRRData` (0x006F), and `SendUnitData` (0x0070).

#### Connection Establishment

A scanner opens an I/O connection by sending a **Forward_Open** (service `0x54`) to the Connection Manager. The request specifies:

| Field | Meaning |
| --- | --- |
| Requested Packet Interval (RPI) | Cyclic production interval for each direction (microseconds) |
| Network connection parameters | Connection type (point-to-point or multicast), priority, data size, fixed/variable |
| Transport class and trigger | Class 1 (cyclic, with sequence count) or class 3; cyclic, change-of-state, or application-triggered |
| Connection path | Class `0x04`, instance for configuration, consuming (output), and producing (input) assembly instances |
| Connection timeout multiplier | Number of missed packets tolerated before timeout |

```mermaid
sequenceDiagram
    participant S as Scanner (Originator)
    participant A as Adapter (Target)
    S->>A: TCP connect (44818), RegisterSession
    A->>S: Session handle
    S->>A: SendRRData: Forward_Open (assembly paths, RPI, sizes)
    A->>A: Validate path, sizes, RPI, ownership
    A->>S: Forward_Open response (connection IDs, API)
    loop Every RPI
        S->>A: UDP 2222: O to T data (connection ID, sequence)
        A->>S: UDP 2222: T to O data (connection ID, sequence)
    end
    S->>A: Forward_Close (or timeout)
    Note over A: Connection timeout triggers fail-safe output state
```

#### Assembly Objects and the I/O Image

Assembly instances map a set of attributes to a contiguous byte array. Typical layouts:

| Assembly | Direction | Instance | Content |
| --- | --- | --- | --- |
| Output assembly | Scanner to adapter (consuming) | e.g. 100 | Output bits/words, commands |
| Input assembly | Adapter to scanner (producing) | e.g. 101 | Input bits/words, status |
| Configuration assembly | Scanner to adapter at open | e.g. 102 | Configuration data transferred with Forward_Open |
| Heartbeat / listen-only | Scanner to adapter | Standard values (such as 254 for heartbeat) | Connection without output data |

The adapter rejects a Forward_Open whose connection path or data sizes do not match its assembly definitions, with a general status of `0x01` and an extended status such as `0x0109` (invalid connection size) [Unverified: confirm extended status codes in the CIP specification].

#### Implementation Steps for an Adapter

1. **Obtain a Vendor ID** from ODVA and choose device type and product code.
2. **Select a stack** (for example the open-source OpENer, or a commercial adapter stack) and a TCP/IP stack (lwIP or equivalent).
3. **Implement the mandatory objects** (Identity, Message Router, Assembly, Connection Manager, TCP/IP Interface, Ethernet Link) and, for conformance, **QoS**, plus **DLR** if ring support is claimed.
4. **Define assembly instances** and bind them to the application's input/output buffers.
5. **Implement the application callbacks**: connection open/close, I/O data received, connection timeout.
6. **Create the EDS** (Electronic Data Sheet) describing identity, assemblies, connection paths, parameters, and supported connection types.
7. **Set the network behavior**: TCP/IP defaults, ACD (Address Conflict Detection), multicast handling, DSCP marking, and hardware support for IGMP.
8. **Run ODVA conformance tests** (CTT) and apply for the compliance mark.

#### Adapter Application Pattern (OpENer-style)

The structure below follows the callback model used by open-source adapters. Names and signatures are version-specific [Unverified: API varies by stack and version].

```c
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#define INPUT_ASSEMBLY_NUM    101U
#define OUTPUT_ASSEMBLY_NUM   100U
#define CONFIG_ASSEMBLY_NUM   102U

#define INPUT_SIZE   8U
#define OUTPUT_SIZE  8U

static uint8_t input_data [INPUT_SIZE];    /* produced by the adapter (T to O) */
static uint8_t output_data[OUTPUT_SIZE];   /* consumed by the adapter (O to T) */

/* The stack registers each assembly with a pointer and length at start-up.
 * Pseudo-API: assembly_create(instance, buffer, length) */
extern void assembly_create(uint16_t instance, uint8_t *buf, uint16_t len);

void app_init(void)
{
    assembly_create(INPUT_ASSEMBLY_NUM,  input_data,  INPUT_SIZE);
    assembly_create(OUTPUT_ASSEMBLY_NUM, output_data, OUTPUT_SIZE);
    /* configuration assembly with its own buffer, plus identity values:
       vendor ID, device type, product code, revision, serial number, product name */
}

/* Called by the stack just after new consumed data arrives */
bool app_after_assembly_data_received(uint16_t instance)
{
    if (instance == OUTPUT_ASSEMBLY_NUM) {
        /* apply output_data[] to the hardware outputs */
    }
    return true;
}

/* Called by the stack right before sending produced data */
bool app_before_assembly_data_send(uint16_t instance)
{
    if (instance == INPUT_ASSEMBLY_NUM) {
        /* refresh input_data[] with current sensor values and status */
    }
    return true;
}

/* Connection lifecycle */
void app_io_connection_opened(void)  { /* enable outputs, reset watchdog state */ }
void app_io_connection_closed(void)  { memset(output_data, 0, OUTPUT_SIZE); /* fail-safe */ }
void app_io_connection_timed_out(void){ memset(output_data, 0, OUTPUT_SIZE); /* fail-safe */ }
```

**Key Points**

- Implicit I/O runs over **UDP with a sequence count** and no retransmission, so the device must detect lost or duplicate packets using the sequence number and rely on the connection timeout for supervision.
- The connection timeout equals the RPI multiplied by a multiplier (set in Forward_Open); expiry should force outputs to a defined state.
- Multicast I/O requires IGMP support in the network and correct TTL/DSCP settings. The embedded switch or the TCP/IP stack must handle multicast group membership.
- **Address Conflict Detection (ACD)** is part of the TCP/IP Interface object behavior in current ODVA specifications [Unverified: confirm the required behavior in the edition used].

#### Device Level Ring (DLR)

DLR is a ring protocol for EtherNet/IP devices with an embedded two-port switch. A **ring supervisor** sends **Beacon** frames in both directions; if the beacons stop arriving on one port, the ring is broken, and nodes reconfigure forwarding. **Beacon-based** nodes need hardware forwarding rules (a dedicated multicast address for beacons and the ability to forward or filter on both ports). Recovery times are typically in the low-millisecond range [Unverified: depends on configuration and hardware]. Implementers of ring-capable devices usually use silicon with a DLR-capable switch.

#### EDS Skeleton

```plaintext
[File]
DescText = "Example Adapter";
CreateDate = 01-01-2026;
ModDate = 01-01-2026;
Revision = 1.1;

[Device]
VendCode = 0;               $ Replace with the ODVA-assigned Vendor ID
VendName = "Example Vendor";
ProdType = 0x0C;            $ Communications adapter (example device type)
ProdTypeStr = "Communications Adapter";
ProdCode = 1;
MajRev = 1;
MinRev = 1;
ProdName = "Example IO Adapter";

[Connection Manager]
Connection1 =
    0x04010002,             $ Trigger and transport (cyclic, class 1)
    0x44640405,             $ Connection parameters (O to T and T to O)
    ,,                      $ Size fields
    0x20 04 24 66 2C 64 2C 65, $ Path: config, consuming, producing assemblies (example)
    "Exclusive Owner",
    "",
    "";
```

The exact connection and path encoding follows the EDS specification of ODVA. The above only illustrates the general layout and is not a complete, validated file.

---

### EtherCAT Slave Implementation

#### EtherCAT Slave Model

An **EtherCAT slave** consists of the **ESC** (EtherCAT Slave Controller, hardware), the **Process Data Interface (PDI)** toward the local application, and the **slave stack** (often Beckhoff's Slave Stack Code (SSC) or a commercial equivalent) that implements the application layer.

| Element | Function |
| --- | --- |
| ESC | Processes frames on the fly; includes FMMUs, SyncManagers, DC unit, and process data RAM |
| FMMU | Maps logical frame addresses to physical ESC memory |
| SyncManager | Coordinates exclusive access to ESC memory areas (mailbox mode or buffered mode) |
| Distributed Clocks | Local system time, SYNC0/SYNC1 outputs, LATCH inputs |
| EEPROM (SII) | Identity, mailbox configuration, SyncManager defaults, PDO descriptions |
| PDI | SPI, parallel (8/16-bit), on-chip bus, or digital I/O |
| AL state machine | Init, Pre-Operational, Safe-Operational, Operational, Bootstrap |
| Mailbox protocols | CoE (CANopen over EtherCAT), FoE (file), EoE (Ethernet over EtherCAT), SoE, AoE, VoE |

#### AL State Machine

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: Mailbox SyncManagers configured, mailbox active
    PreOp --> SafeOp: PDO mapping, process data SyncManagers and FMMUs configured
    SafeOp --> Op: Master sends valid outputs, DC locked if used
    Op --> SafeOp: Error or master request
    SafeOp --> PreOp: Master request
    PreOp --> Init: Master request
    Init --> Boot: Firmware update (FoE)
    Boot --> Init: Update complete
```

| State | Allowed communication | Outputs |
| --- | --- | --- |
| Init | No mailbox, no process data | Safe |
| Pre-Operational | Mailbox (CoE, FoE, EoE) | Safe |
| Safe-Operational | Mailbox and input process data (device sends inputs) | Safe |
| Operational | Mailbox, inputs, and outputs | Active |
| Bootstrap | Mailbox with FoE for firmware | Safe |

The AL state is requested by the master by writing the AL Control register (`0x0120`) and reported by the slave in the AL Status register (`0x0130`), with an AL Status Code register (`0x0134`) for the error cause. A slave refuses a requested transition and sets the error indicator bit if its configuration check fails.

#### Process Data Path

- **SyncManager 0 and 1** are normally the mailbox (receive and send).
- **SyncManager 2** typically carries outputs (master to slave), buffered mode.
- **SyncManager 3** typically carries inputs (slave to master), buffered mode.

Application software accesses the SyncManager memory through the PDI. In buffered mode, the buffer handover occurs when the last byte of the configured area is read (outputs) or written (inputs), so each cycle's access must cover the entire area.

#### Operating Modes

| Mode | Trigger | Use |
| --- | --- | --- |
| **Free Run** | Application's own timer | Non-critical I/O |
| **SM-synchronous** | SyncManager event (new output data) | Process outputs when the frame arrives |
| **DC synchronous** | SYNC0 (and optionally SYNC1) event from the DC unit | Synchronous motion and measurement across slaves |

With **DC**, each slave's ESC maintains a system time aligned to a reference clock (usually the first DC-capable slave). The master measures propagation delays through the ring and writes offsets and delays into each ESC. SYNC0 pulses at a configured cycle time and shift time then trigger the local application in all slaves in the same instant, with accuracy commonly in the sub-microsecond range [Unverified: depends on PHY latency compensation and oscillator quality].

#### Slave Stack Integration (SSC-style Pattern)

Beckhoff's **Slave Stack Code** is generated with the SSC Tool from a configuration (vendor, device, mailbox protocols, PDO mapping, ESC type, PDI), then compiled with the application. The generated code calls a small set of hardware access functions and application callbacks. The pattern below illustrates the architecture [Unverified: names and structure vary by SSC version].

```c
#include <stdint.h>
#include <stdbool.h>

/* ---- Hardware access layer (placeholders for PDI access) ---- */
extern void HW_EscRead (void *dst, uint16_t esc_addr, uint16_t len);
extern void HW_EscWrite(const void *src, uint16_t esc_addr, uint16_t len);

/* ---- Process data objects (mapped via the OD and PDO mapping) ---- */
typedef struct {
    uint16_t controlword;
    int32_t  target_position;
} __attribute__((packed)) out_pdo_t;     /* RxPDO: master to slave */

typedef struct {
    uint16_t statusword;
    int32_t  actual_position;
} __attribute__((packed)) in_pdo_t;      /* TxPDO: slave to master */

static out_pdo_t out_pdo;
static in_pdo_t  in_pdo;

/* Called by the stack at each process data cycle (SM event or SYNC0) */
void APPL_InputMapping(uint16_t *pData)
{
    /* Copy application inputs into the TxPDO image written to the ESC */
    in_pdo.statusword       = /* read from application */ 0x0237;
    in_pdo.actual_position  = /* read encoder */ 0;
    *(in_pdo_t *)pData = in_pdo;
}

void APPL_OutputMapping(uint16_t *pData)
{
    /* Copy the received RxPDO image into the application */
    out_pdo = *(out_pdo_t *)pData;
}

/* Called after outputs were received; the application executes its control loop here */
void APPL_Application(void)
{
    /* e.g. run drive state machine, position loop, then update in_pdo */
}

/* State transition checks. Return 0 for acceptance or an AL status code on failure */
uint16_t APPL_StartMailboxHandler(void)  { return 0; }
uint16_t APPL_StartInputHandler(uint16_t *pIntMask)  { (void)pIntMask; return 0; }   /* Pre-Op to Safe-Op */
uint16_t APPL_StartOutputHandler(void)   { return 0; }                                /* Safe-Op to Op */
uint16_t APPL_StopOutputHandler(void)    { /* set outputs safe */ return 0; }
uint16_t APPL_StopInputHandler(void)     { return 0; }
```

**Key Points**

- The device identity (Vendor ID, Product Code, Revision, Serial) appears in three places that must agree: the SII EEPROM, the CoE object `0x1018`, and the ESI file.
- Hardware access latency over the PDI directly limits the achievable cycle time; SPI-based designs commonly use DMA and burst transfers, and parallel or on-chip PDI is preferred for the shortest cycles.
- The **AL Status Code** gives the master a precise cause for a refused transition (for example invalid configuration or mailbox error), so implement the relevant checks and return meaningful codes.

#### CoE Object Dictionary for EtherCAT Slaves

EtherCAT reuses the CANopen object dictionary model (CiA 301) over the mailbox.

| Index range | Content |
| --- | --- |
| `0x1000`–`0x1018` | Device type, error register, names, identity |
| `0x1600`–`0x17FF` | RxPDO mapping |
| `0x1A00`–`0x1BFF` | TxPDO mapping |
| `0x1C00`–`0x1C33` | SyncManager communication types and synchronization parameters |
| `0x6000`–`0x9FFF` | Device profile objects (for example CiA 402 drive profile) |
| `0xF000`–`0xFFFF` | Modular device profile and device information |

The objects `0x1C32` (SM2 output synchronization) and `0x1C33` (SM3 input synchronization) report and configure the synchronization mode, cycle time, shift time, and calculation/copy time. Masters read them to determine the slave's timing capabilities.

#### Implementation Steps for a Slave

1. **Choose the ESC** (standalone chip, MCU with integrated ESC, or FPGA IP) and the **PDI**.
2. **Obtain an EtherCAT Vendor ID** from the ETG and decide on a product code.
3. **Design the hardware**: PHYs with matching MII/RMII interface, SII EEPROM, clock source, strap pins, link LEDs (link/activity and RUN/ERR indicators as required), isolation magnetics.
4. **Generate the slave stack** (SSC Tool or a commercial stack) with the chosen mailbox protocols and PDO configuration.
5. **Implement the application** and hardware access layer; confirm access timing.
6. **Create the ESI file** from the same source as the stack configuration and program the **EEPROM** with the matching identity and default configuration.
7. **Bring up** with a master, verify AL transitions, and examine SyncManager and FMMU configuration.
8. **Validate DC behavior** if used: measure SYNC0 jitter and offset between slaves.
9. **Run the ETG Conformance Test Tool** (CTT), fix findings, and complete the certification path.

#### ESI Skeleton

```xml
<EtherCATInfo Version="1.2">
  <Vendor>
    <Id>#x00000000</Id>
    <Name>Example Vendor</Name>
  </Vendor>
  <Descriptions>
    <Devices>
      <Device>
        <Type ProductCode="#x00000001" RevisionNo="#x00000001">Example Drive</Type>
        <Name>Example Drive</Name>
        <Sm Enable="1" StartAddress="#x1000" ControlByte="#x26" DefaultSize="128">MBoxOut</Sm>
        <Sm Enable="1" StartAddress="#x1080" ControlByte="#x22" DefaultSize="128">MBoxIn</Sm>
        <Sm Enable="1" StartAddress="#x1100" ControlByte="#x64">Outputs</Sm>
        <Sm Enable="1" StartAddress="#x1400" ControlByte="#x20">Inputs</Sm>
        <RxPdo Sm="2" Fixed="1" Mandatory="1">
          <Index>#x1600</Index><Name>Outputs</Name>
          <Entry><Index>#x6040</Index><SubIndex>0</SubIndex><BitLen>16</BitLen><Name>Controlword</Name><DataType>UINT</DataType></Entry>
          <Entry><Index>#x607A</Index><SubIndex>0</SubIndex><BitLen>32</BitLen><Name>Target position</Name><DataType>DINT</DataType></Entry>
        </RxPdo>
        <TxPdo Sm="3" Fixed="1" Mandatory="1">
          <Index>#x1A00</Index><Name>Inputs</Name>
          <Entry><Index>#x6041</Index><SubIndex>0</SubIndex><BitLen>16</BitLen><Name>Statusword</Name><DataType>UINT</DataType></Entry>
          <Entry><Index>#x6064</Index><SubIndex>0</SubIndex><BitLen>32</BitLen><Name>Actual position</Name><DataType>DINT</DataType></Entry>
        </TxPdo>
        <Mailbox><CoE SdoInfo="1" PdoAssign="0" PdoConfig="0"/></Mailbox>
        <Dc><OpMode><Name>DC</Name><Desc>DC-Synchron</Desc><AssignActivate>#x0300</AssignActivate></OpMode></Dc>
      </Device>
    </Devices>
  </Descriptions>
</EtherCATInfo>
```

The SyncManager start addresses, control bytes, and entries are illustrative and must match the ESC memory map, the SII EEPROM, and the stack configuration of the actual design.

#### SII EEPROM Content (Key Items)

| Category | Content |
| --- | --- |
| Configured Station Alias, checksum | Header (first 8 words, with checksum) |
| Vendor ID, Product Code, Revision, Serial Number | Device identity |
| Bootstrap and standard mailbox configuration | Offsets and sizes |
| Supported mailbox protocols | CoE, FoE, EoE flags |
| Strings | Device name, group, image name |
| General | CoE details, flags, physical port types |
| FMMU and SyncManager defaults | Initial configuration for the ESC |
| PDO descriptions (optional) | Used by the master for configuration without CoE access |

An incorrect or corrupt SII leaves the slave stuck in Init with an error indication, so the EEPROM content should be generated by tooling and verified in production test.

---

### Process Data Handling and Real-Time Behavior

#### Cycle Time Budget

For a device with a host MCU and an interface that exposes the process image, the application cycle must satisfy:

$$T_{cycle} \ge t_{access} + t_{app} + t_{margin}$$

where $t_{access}$ is the time to read outputs and write inputs over the interface (for example SPI to an ESC), $t_{app}$ is the application execution time, and $t_{margin}$ covers interrupt latency and jitter.

**Example**

An EtherCAT slave with an SPI PDI at 30 MHz, a 12-byte input image and a 12-byte output image, 3 bytes of command overhead per access, and 4 µs of software overhead per access:

- Per access: $8(12 + 3)/30 \times 10^6 = 4.0\ \mu s$, plus 4 µs overhead gives 8.0 µs
- Two accesses (outputs and inputs): 16.0 µs
- With $t_{app} = 40\ \mu s$ and $t_{margin} = 30\ \mu s$: $T_{cycle,min} = 16 + 40 + 30 = 86\ \mu s$

**Output**

| Quantity | Value |
| --- | --- |
| PDI access time (both transfers) | 16 µs |
| Application time | 40 µs |
| Margin | 30 µs |
| Minimum cycle supported | ≈ 86 µs |

A realistic cycle specification would include more margin than this minimum and be validated by measurement under worst-case load.

#### Protocol-Specific Timing Summary

| Protocol | Timing parameter | Device impact |
| --- | --- | --- |
| PROFINET RT | Send clock times reduction ratio; data hold factor | Device sends inputs at its update time and monitors outputs against the watchdog |
| PROFINET IRT | Isochronous cycle with reserved bandwidth | Hardware scheduler and synchronized application timing |
| EtherNet/IP | RPI per direction; connection timeout multiplier | Device produces at the RPI, tolerates the multiplier-defined number of missed packets |
| EtherCAT | Master cycle time; SM or SYNC0 trigger; shift time | Application must complete within the available window between output arrival and input capture |

---

### Redundancy and Topology

| Feature | PROFINET | EtherNet/IP | EtherCAT |
| --- | --- | --- | --- |
| Ring redundancy | MRP (IEC 62439-2) | DLR (ODVA) | Cable redundancy via a second master port; slaves with two or more ports close the loop automatically |
| Seamless redundancy | MRPD (with IRT), HSR/PRP variants [Unverified] | PRP/HSR support in some products | Hot connect and redundancy support through the master |
| Device requirement | 2-port embedded switch | 2-port embedded switch | 2 or more ESC ports with automatic loop closure |
| Topology detection | LLDP | LLDP and CIP objects | Master scans and compares to configuration |

Devices with embedded switches must also handle **spanning-tree-free** operation: PROFINET and EtherNet/IP rings assume a defined ring manager or supervisor rather than general RSTP, and the stack disables or does not forward the wrong protocol frames on ring ports.

---

### Multiprotocol Devices

Many products must support several protocols from a single hardware design.

| Approach | Description | Trade-off |
| --- | --- | --- |
| Multiprotocol ASIC or communication module | Firmware selects the protocol at boot; the host sees a common process-data interface | Fastest development, protocol stacks licensed per protocol |
| Programmable real-time subsystem (for example PRU-style units) | Firmware-defined MAC functions per protocol | Flexible; requires a vendor-provided firmware and stack |
| Separate boards per protocol | Common application board plus protocol-specific interface boards | Simple but costly |
| Gateway architecture | Protocol-neutral internal data model with per-protocol adapters | Needs a clear mapping layer |

**Design guidelines**

- Define a protocol-neutral **internal process image** (inputs, outputs, parameters, diagnostics) and write one adapter per protocol that maps it to modules/assemblies/PDOs.
- Treat device identity (vendor ID, product code, serial number) per protocol, since each organization issues its own vendor ID.
- Align diagnostic models: PROFINET channel diagnostics, CIP status attributes, and EtherCAT emergency/error codes can be fed from a common internal fault list.
- Keep **network configuration** separate: PROFINET uses a station name and DCP, EtherNet/IP uses BOOTP/DHCP or static IP in the TCP/IP Interface object, EtherCAT slaves have no IP address by default.

---

### Safety Protocols Over These Networks

| Network | Safety protocol | Layer approach |
| --- | --- | --- |
| PROFINET | PROFIsafe | Black channel with safety PDU, CRC, consecutive number, watchdog, and authenticity (F-Address) |
| EtherNet/IP | CIP Safety | Safety connections with time stamps, CRCs, and connection identifiers |
| EtherCAT | FSoE (Fail Safe over EtherCAT) | Safety container in the process data with CRC, connection ID, watchdog, and sequence |

All three follow the **black channel** principle: the standard communication path is treated as untrusted, and the safety layer detects corruption, loss, duplication, delay, and insertion. A device that offers safety functions generally requires a certified safety stack, a defined safety development process (IEC 61508, IEC 61784-3), and independent assessment [Inference: based on typical industry practice]. Safety data shares the process image with standard data, so the safety application must be isolated from the non-safety application in memory and in timing.

---

### Security Considerations

| Measure | Application |
| --- | --- |
| Network segmentation | Isolate control networks into zones with defined conduits (IEC 62443) |
| Secure boot and signed firmware updates | Protect against unauthorized firmware |
| Disable unused services | Web servers, FTP, SNMP write access, and unused mailbox protocols |
| Protocol security features | PROFINET Security Classes, CIP Security (TLS/DTLS-based) for EtherNet/IP, EtherCAT Security (ETG.5003 series) [Unverified: adoption and maturity vary by protocol and vendor] |
| Strict input validation | All frames and records from the network are untrusted; validate lengths and indices |
| Rate limiting | Protect against flooding of acyclic services or discovery traffic |
| Access control | Write protection for configuration, role-based access for engineering tools |
| Logging | Record connection events and configuration changes |

Standard cyclic communication on all three protocols has no authentication by default, so the surrounding network architecture carries significant security responsibility.

---

### Conformance and Certification

| Protocol | Organization | Device description | Test tool and process |
| --- | --- | --- | --- |
| PROFINET | PI | GSDML | PROFINET Certification Tester; test at a PI Test Lab; certificate and listing |
| EtherNet/IP | ODVA | EDS | ODVA Conformance Test Tool (CTT); test at an ODVA-authorized lab; compliance mark |
| EtherCAT | ETG | ESI | ETG EtherCAT Conformance Test Tool (CTT); certification at an ETG test center is recommended (and in some cases required for use of the logo) |

**Preparation checklist**

1. Vendor ID registered with the organization.
2. Device description file validated against the current schema and checker.
3. Identity values consistent across firmware, description file, and (for EtherCAT) EEPROM.
4. Run the conformance tool in-house, including negative tests, before the formal test.
5. Check electrical and EMC requirements (IEC 61000-4 series) and cable/connector requirements of the protocol.
6. Plan for re-testing after significant firmware, stack, or hardware changes.

---

### Testing and Debugging

| Activity | PROFINET | EtherNet/IP | EtherCAT |
| --- | --- | --- | --- |
| Frame capture | Wireshark with PROFINET dissector; hardware taps | Wireshark with ENIP and CIP dissectors | Wireshark with EtherCAT dissector; inline or mirrored capture |
| Controller / master for testing | Vendor PLC or open-source IO-controller test tools | Scanner software, ODVA tools, or open-source test scanners | TwinCAT, SOEM, IgH, acontis EC-Master |
| Engineering tool | Vendor engineering environments (GSDML import) | RSLinx / Studio 5000 or equivalents (EDS import) | TwinCAT, EtherCAT configuration tools (ESI import) |
| Timing verification | GPIO and oscilloscope; cycle counters | Packet timestamps at the RPI | SYNC0 jitter with oscilloscope; DC diagnostics |
| Fault injection | Cable pull, ring break, name/IP changes, malformed records | Forward_Open with wrong sizes, timeouts, multicast loss | Link loss, AL error flags, EEPROM corruption, wrong PDO mapping |

#### EtherCAT Bring-Up with SOEM (Master Side)

A quick way to verify a slave from a Linux host is a SOEM-based test, shown in the earlier ecosystem examples; the typical checks are slave count, identity from the SII, AL state progression to Operational, and a stable working counter during cyclic exchange.

```plaintext
# Typical host-side checks (conceptual)
1. Bring up the interface and run the SOEM slaveinfo utility:
   sudo ./slaveinfo eth0 -map
2. Confirm: Vendor ID / Product Code / Revision match the ESI.
3. Confirm: input and output sizes match the PDO mapping.
4. Move the slave to OPERATIONAL and monitor the working counter for 10+ minutes.
```

---

### Common Pitfalls

| Pitfall | Applies to | Effect | Remedy |
| --- | --- | --- | --- |
| Description file does not match firmware | All | Configuration refused or wrong data layout | Generate the description file and firmware configuration from one source |
| Missing fail-safe output behavior | All | Outputs hold stale values on connection loss | Apply a defined safe state on AR abort, connection timeout, or AL state exit |
| Signaling application-ready too early | PROFINET | Controller starts cyclic exchange before the device is ready | Complete parameterization before application-ready |
| Duplicate or unstable station names / IP addresses | PROFINET, EtherNet/IP | Device unreachable or connection conflicts | Persist names, implement ACD, and handle DCP/BOOTP/DHCP correctly |
| Incorrect IOPS/IOCS handling | PROFINET | Bad data accepted as valid | Evaluate provider/consumer status for every submodule |
| Not matching Forward_Open sizes | EtherNet/IP | Connection rejected | Validate sizes, paths, and RPI; return the correct extended status |
| Weak multicast handling | EtherNet/IP | Flooding or lost I/O | Support IGMP and set the multicast TTL and filtering appropriately |
| Wrong ESC SyncManager or FMMU setup | EtherCAT | Transition to Safe-Op or Op refused | Validate against the ESI and ESC datasheet; return AL status codes |
| Corrupt or missing SII EEPROM | EtherCAT | Slave remains in Init | Automate EEPROM programming and verify content in production |
| PHY latency not compensated | EtherCAT DC, PROFINET IRT | Constant synchronization offset | Use PHYs with known latency and apply the compensation |
| Reading or writing only part of a buffered area | EtherCAT | No buffer handover; stale data | Access the full configured area in each cycle |
| Slow PDI access | EtherCAT | Application misses the cycle | Use DMA and burst access, or move to a parallel or on-chip PDI |
| Running the stack and application at similar priority | All | Starvation and jitter | Assign priorities by criticality and test under load |
| Assuming protocol certification covers the full product | All | Product-level failure in field | Include hardware, EMC, and integration tests |
| Open default services | All | Security exposure | Disable unused services and harden configuration |

---

### Conclusion

PROFINET, EtherNet/IP, and EtherCAT devices share the same architectural skeleton: a hardware interface (MAC with switch, or ESC), a protocol stack that terminates the protocol and exposes a data model, and an application that supplies and consumes process data under real-time constraints. They differ in the details that dominate implementation effort: PROFINET centers on the AR/CR model and the connect sequence with GSDML modules; EtherNet/IP on CIP objects, assemblies, and the Forward_Open connection with an EDS; and EtherCAT on the ESC hardware, the AL state machine, SyncManagers, and distributed clocks with an ESI and SII EEPROM. A robust product keeps the description files and firmware consistent, enforces fail-safe behavior, isolates the cyclic path from non-real-time work, validates timing by measurement, hardens the device against untrusted network input, and plans conformance testing as an integral part of the schedule.

**Next Steps**

- Select the silicon and protocol stack for the target protocols and confirm the achievable cycle times on an evaluation platform.
- Define a protocol-neutral process image and the mapping to modules (PROFINET), assemblies (EtherNet/IP), and PDOs (EtherCAT).
- Create and validate the device description files (GSDML, EDS, ESI) alongside the firmware configuration.
- Implement fail-safe behavior, diagnostics, and parameter persistence, then run in-house conformance tools.
- Plan vendor ID registration, certification lab bookings, EMC testing, and the security hardening checklist.

**Related Topics**

- PROFINET IO device stack architecture, DCP, LLDP, and MRP
- PROFINET IRT and PROFINET over TSN scheduling
- CIP object model, assemblies, and Forward_Open details
- Device Level Ring (DLR) and EtherNet/IP embedded switch design
- EtherCAT Slave Controller registers, SyncManagers, FMMUs, and distributed clocks
- CoE, FoE, and EoE mailbox protocols
- CiA 402 drive profile over EtherCAT and CANopen
- Industrial Ethernet ASICs, FPGAs, and network controllers
- Open-source and commercial protocol stacks
- Real-time operating systems for industrial communication
- Functional safety protocols: PROFIsafe, CIP Safety, FSoE
- IEC 62443 secure development for communication devices
- Conformance testing and certification workflows (PI, ODVA, ETG)