## Explicit and Implicit Messaging


### Overview

**Explicit messaging** and **implicit messaging** are the two fundamental message types of the **Common Industrial Protocol (CIP)**, which is the application layer used by **EtherNet/IP**, **DeviceNet**, **ControlNet**, and **CompoNet**. The two types serve different purposes within a single PLC communication system:

- **Implicit messaging (I/O messaging)** carries time-critical, cyclic process data. The meaning of the data is agreed in advance when a connection is opened, so each packet carries almost no descriptive overhead.
- **Explicit messaging** carries on-demand, request/response transactions. Each message states what it wants (a service code and an object path), so it is self-describing and flexible, but heavier and slower.

A PLC programmer uses both constantly, often without noticing. Remote I/O modules, drives, and controller-to-controller produced/consumed tags use implicit messaging. `MSG` instructions, device configuration through a web tool, parameter reads, and diagnostics use explicit messaging.

The terms "explicit" and "implicit" are also used loosely in other contexts (for example, PROFINET's cyclic versus acyclic services, or Modbus transactions). This reference focuses on the CIP definitions, with comparisons to other protocols where useful. Details such as limits, defaults, and port behavior vary by protocol version, vendor, and product, so verify against the specification and device documentation.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| **CIP (Common Industrial Protocol)** | An object-oriented application-layer protocol that defines objects, services, and data types, independent of the network below it. |
| **EtherNet/IP** | The adaptation of CIP onto standard Ethernet, TCP/IP, and UDP/IP. |
| **Object / Class / Instance / Attribute** | CIP models a device as a set of object classes. Each class has instances, and each instance has attributes (data values) and supports services. |
| **Service** | An operation performed on an object, identified by a service code (for example, Get_Attribute_Single = 0x0E). |
| **Connection** | A logical channel, set up before data flows, with agreed parameters (size, rate, timeout). |
| **Connection Manager** | The CIP object (class 0x06) that processes connection requests such as Forward_Open. |
| **Originator / Target** | The originator opens a connection. The target accepts it. |
| **Scanner / Adapter** | Roles of a controller that initiates I/O connections (scanner) and a device that serves I/O (adapter). |
| **Assembly object** | CIP object (class 0x04) that groups data from several objects into one block for I/O exchange. |
| **RPI / API** | Requested Packet Interval and Actual Packet Interval of an I/O connection. |
| **Encapsulation** | The EtherNet/IP wrapper (24-byte header) that carries CIP messages over TCP or UDP. |

### The CIP Object Model

Understanding explicit messaging requires the CIP object addressing scheme.

```mermaid
flowchart TD
    D["Device"] --> C1["Class 0x01 Identity"]
    D --> C2["Class 0x04 Assembly"]
    D --> C3["Class 0x06 Connection Manager"]
    D --> C4["Class 0xF5 TCP/IP Interface"]
    D --> C5["Class 0xF6 Ethernet Link"]
    C1 --> I1["Instance 1"]
    I1 --> A1["Attribute 1: Vendor ID"]
    I1 --> A2["Attribute 2: Device Type"]
    I1 --> A3["Attribute 3: Product Code"]
    I1 --> A4["Attribute 7: Product Name"]
    C2 --> I2["Instance 100 (input data)"]
    C2 --> I3["Instance 101 (output data)"]
    I2 --> A5["Attribute 3: Data"]
```

A path to a single value is expressed as **Class / Instance / Attribute**. For example, reading the Product Name of a device is a `Get_Attribute_Single` service sent to class 0x01, instance 1, attribute 7. Class codes listed above are standard CIP assignments, but not every device implements every object.

**Common services:**

| Service code | Name | Purpose |
| --- | --- | --- |
| 0x01 | Get_Attributes_All | Read all attributes of an instance |
| 0x0E | Get_Attribute_Single | Read one attribute |
| 0x10 | Set_Attribute_Single | Write one attribute |
| 0x4C | (Class-specific) | Some objects define their own services, for example the Logix tag read services |
| 0x4D | (Class-specific) | As above |
| 0x54 | Forward_Open | Establish a connection |
| 0x4E | Forward_Close | Close a connection |
| 0x5B | Large_Forward_Open | Establish a connection with a larger data size |
| 0x52 | Unconnected_Send | Route an unconnected message through intermediate nodes |

The Logix-specific read/write tag services (0x4C and 0x4D) belong to the Logix controller's own symbolic tag interface and are not part of the generic CIP object library. Treat their use as platform-specific.

### Explicit Messaging

#### Characteristics

- **Request/response:** The originator sends a request and the target sends a response. Every request is acknowledged with a response (success or error).
- **Self-describing:** The message contains the service code, the object path (class, instance, attribute), and any data.
- **Non-cyclic:** It happens when the application asks for it, not at a fixed period.
- **TCP-based on EtherNet/IP:** Explicit messages normally travel over a TCP connection (port 44818), which provides reliable, ordered delivery with retransmission. Some devices also accept UDP explicit messages on port 44818.
- **Variable size:** The payload can vary per message.
- **Not time-critical:** Latency depends on TCP, device processing, and network conditions, and is not bounded by a configured period.

#### Connected and Unconnected Explicit Messaging

| Type | Description | Use |
| --- | --- | --- |
| **Unconnected explicit messaging** | The request is sent without first establishing a CIP connection. Each message carries the full routing information. In EtherNet/IP, it uses the encapsulation command SendRRData, and routing across several hops uses Unconnected_Send. | Occasional requests, one-off configuration, and diagnostics. Lower resource use, but each message carries more overhead and can be rejected if the target has no free message buffers. |
| **Connected explicit messaging** | A CIP connection is opened first (Forward_Open, Transport Class 3), and subsequent messages reference the connection ID. It uses SendUnitData. | Repeated message exchange to the same target, where lower per-message overhead and reserved resources are valuable. It consumes a connection in each device. |

#### Encapsulation Commands

EtherNet/IP wraps every CIP message in a 24-byte encapsulation header with fields including the command, length, session handle, status, sender context, and options.

| Command | Code | Purpose |
| --- | --- | --- |
| RegisterSession | 0x0065 | Open an encapsulation session over TCP, returning a session handle |
| UnRegisterSession | 0x0066 | Close the session |
| ListIdentity | 0x0063 | Discover devices and read identity information |
| ListServices | 0x0004 | Query the encapsulation services supported |
| SendRRData | 0x006F | Send an unconnected request and receive the reply |
| SendUnitData | 0x0070 | Send connected data (explicit or implicit, using a connection ID) |

#### Message Flow

```mermaid
sequenceDiagram
    participant O as Originator (PLC or tool)
    participant T as Target (device)
    O->>T: TCP 44818: RegisterSession
    T-->>O: Reply with session handle
    O->>T: SendRRData: Get_Attribute_Single (class 0x01, instance 1, attribute 7)
    T-->>O: Reply: success, data = product name
    O->>T: SendRRData: Set_Attribute_Single (class, instance, attribute, value)
    T-->>O: Reply: success or general status code
    O->>T: UnRegisterSession
```

#### CIP Message Structure (Simplified)

| Field | Request | Response |
| --- | --- | --- |
| Service code | 1 byte | 1 byte (request service with bit 7 set, for example 0x8E) |
| Path size | 1 byte (in 16-bit words) | Reserved byte |
| Request path | Class, instance, attribute segments | General status byte |
| Request data | Service-dependent | Additional status size, then additional status and response data |

The **General Status** byte in a response reports the outcome. The following values are standard:

| Code | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x01 | Connection failure |
| 0x04 | Path segment error (a path element was not understood) |
| 0x05 | Path destination unknown (the class, instance, or attribute does not exist) |
| 0x08 | Service not supported |
| 0x09 | Invalid attribute value |
| 0x0E | Attribute not settable |
| 0x0F | Privilege violation |
| 0x13 | Not enough data |
| 0x14 | Attribute not supported |
| 0x15 | Too much data |

Codes beyond this set exist, and many failures also return an **extended status** value. Consult the device manual and the CIP specification for the complete list.

#### Typical Uses

- Reading device identity, firmware revision, and serial number.
- Reading and writing device parameters (drive speed reference limits, ramp times).
- Reading diagnostic counters and fault logs.
- Reading and writing controller tags from another controller or HMI (platform-specific services).
- Triggering one-time actions (reset, save configuration).
- Configuring connection parameters and network settings.

### Implicit Messaging

#### Characteristics

- **Connection-based and cyclic:** A connection is established once with Forward_Open, then data is exchanged at the configured RPI.
- **Pre-agreed data format:** The sizes and meaning of the data are defined by the connection configuration (the assembly instances in the connection path), so the packet does not describe its own contents.
- **UDP-based on EtherNet/IP:** Data flows in UDP datagrams, using port 2222 by default, which avoids TCP's acknowledgment and retransmission delay. Reliability is handled by sequence counts and connection timeouts instead.
- **Unicast or multicast:** Data in the T→O direction can be multicast so several consumers receive it. The O→T direction is typically unicast. See the next section for details.
- **Low overhead:** Minimal headers keep packets short and the processing fast.
- **Supervised:** Each side monitors the other with a connection timeout.

#### Connection Establishment

An implicit connection is opened with **Forward_Open**, usually sent as an explicit unconnected message. Its key parameters:

| Parameter | Description |
| --- | --- |
| **O→T and T→O RPI** | The requested production period for each direction |
| **O→T and T→O connection parameters** | Size, transport type (point-to-point or multicast), priority, and fixed or variable size |
| **Timeout multiplier** | The encoded factor (0–7) that sets the connection timeout relative to the RPI |
| **Transport class and trigger** | For example, Class 1 cyclic, or Class 0 |
| **Connection path** | The application path (for example, configuration assembly, output assembly, and input assembly instance numbers) |
| **Connection serial number, vendor ID, originator serial number** | Together, a unique connection identifier |

The target replies with the **connection IDs** and the **API** for each direction. These IDs are then carried in every I/O packet so the receiver can match data to its connection.

```mermaid
sequenceDiagram
    participant S as Scanner (originator)
    participant A as Adapter (target)
    S->>A: Explicit (TCP): RegisterSession
    A-->>S: Session handle
    S->>A: Explicit: Forward_Open (RPI, sizes, assemblies 100/101/102)
    A-->>S: Forward_Open reply: connection IDs, API
    loop Every RPI
        S->>A: Implicit (UDP 2222): output data, with Run/Idle header and sequence count
        A-->>S: Implicit (UDP 2222): input data, with sequence count
    end
    Note over S,A: Explicit messaging remains available on TCP in parallel for parameters and diagnostics
    S->>A: Explicit: Forward_Close
```

#### I/O Data Packet Content

An implicit I/O data frame (Transport Class 1) typically contains:

| Field | Purpose |
| --- | --- |
| **Connection ID** | Identifies the connection |
| **Sequence count** (16-bit) | Detects duplicate or out-of-order packets |
| **Run/Idle header** (32-bit, in the O→T direction only, if the connection requests it) | Indicates whether the originator is in Run or Idle (Program) mode |
| **Application data** | The content of the assembly |

Because the receiver already knows the format, the overhead is small. For a connection exchanging $S$ bytes of payload, the approximate on-wire frame size (including Ethernet, IP, UDP, EtherNet/IP common packet format, and CIP overhead) is $S + H$ bytes, where $H$ is around 80–100 bytes including preamble, FCS, and inter-frame gap. [Inference: the exact overhead depends on whether the Run/Idle header and the sequence count are present.]

#### Assemblies and Configuration Data

An I/O connection path generally names up to three assembly instances:

| Assembly | Direction | Content |
| --- | --- | --- |
| **Output (consuming) instance** | O→T | Data the target consumes (commands, setpoints, output states) |
| **Input (producing) instance** | T→O | Data the target produces (status, measured values, input states) |
| **Configuration instance** | O→T, sent once with the Forward_Open | Parameters applied to the device at connection start |

The numbers (for example, 100 for input, 150 for output, 151 for configuration) and sizes are **defined by the vendor** and appear in the EDS file and the device manual. A wrong instance number or a size mismatch causes the Forward_Open to be rejected.

#### Timeout and RPI

The connection timeout is:

$$T_{timeout} = RPI \times 2^{(m + 2)}, \quad m \in \{0, 1, \ldots, 7\}$$

where $m$ is the encoded timeout multiplier, giving factors of 4, 8, 16, 32, 64, 128, 256, and 512 times the RPI. For example, RPI = 10 ms and $m = 1$ gives $10 \times 8 = 80$ ms. [Inference: some vendor tools express the multiplier as a number of missed packets, rather than the encoded value.]

#### Multicast and Network Considerations

- A T→O connection can use **multicast**, so that several nodes (for example, an owner controller and a listen-only controller) consume the same input data stream.
- **Managed switches with IGMP snooping and an IGMP querier** restrict multicast to subscribed ports. Unmanaged switches flood multicast to all ports.
- **QoS (DSCP/802.1p)** can prioritize I/O traffic over explicit traffic. CIP defines default DSCP values, and support depends on the device and switch.
- The **IP TTL** of CIP multicast packets defaults to 1 in many implementations, so traffic does not cross routers without configuration. [Inference: verify TTL behavior with the specific device.]

### Side-by-Side Comparison

| Aspect | Explicit messaging | Implicit messaging |
| --- | --- | --- |
| **Purpose** | Configuration, diagnostics, parameters, occasional data | Real-time cyclic process data |
| **Pattern** | Request/response | Producer/consumer, cyclic |
| **Timing** | On demand, not bounded | Periodic at the RPI |
| **Transport (EtherNet/IP)** | TCP (port 44818), sometimes UDP 44818 | UDP (port 2222) |
| **Reliability mechanism** | TCP acknowledgment and retransmission, plus CIP response | Sequence counts and connection timeout, with no per-packet acknowledgment |
| **Message content** | Self-describing (service, class, instance, attribute) | Format fixed at connection time (assembly) |
| **Overhead per message** | Higher | Low |
| **Size** | Variable | Fixed per connection (or variable within a limit) |
| **Typical size limit** | About 500 bytes per standard message, larger with Large Forward Open (connected) | About 500 bytes standard, around 4000 with Large Forward Open |
| **Connection state** | Can be unconnected (per message) or connected (Class 3) | Always connected (Class 0 or 1) |
| **Multicast** | No | Yes (T→O) |
| **Failure detection** | Response timeout or error status | Connection timeout |
| **Typical PLC feature** | `MSG` instruction, tool-based parameter access | I/O configuration tree, produced/consumed tags |
| **Resource use** | Buffers per message, or a connection if connected | A connection with reserved bandwidth and a packet rate |

### Choosing the Right Message Type

| Requirement | Recommended type |
| --- | --- |
| Sensor values, actuator commands, drive control word and speed reference updated every few ms | Implicit |
| Controller-to-controller shared status at a fixed rate | Implicit (produced/consumed tags) |
| Reading a fault log, firmware revision, or serial number | Explicit |
| Occasional parameter change (for example, a ramp time) | Explicit |
| Writing a recipe to a device on demand | Explicit |
| Reading controller tags that are not produced | Explicit (`MSG` or an OPC/HMI driver) |
| Data that must be timestamp-coherent across many nodes | Implicit (with multicast), and CIP Sync if precise time is needed |
| A parameter that changes continuously and matters to the process | Implicit (include it in the assembly, if the device allows) |

**Rule of thumb:** If the data must be fresh at a regular rate, use implicit. If the data is needed rarely or its form varies, use explicit. Avoid polling explicit messages at a high rate, because they consume more device processing and network resources than implicit exchange and have no bounded timing.

### Programming Explicit Messaging in a PLC

#### The Logix MSG Instruction

In Rockwell Automation Logix 5000 controllers, explicit messaging is performed with the **MESSAGE (`MSG`)** instruction, configured through a message control structure of type `MESSAGE`. Menu names and options vary by software version, so this is a general outline.

**Configuration elements:**

| Element | Description |
| --- | --- |
| **Message type** | For example, *CIP Generic*, *CIP Data Table Read*, *CIP Data Table Write*, and *Module Reconfigure* |
| **Service type** | For CIP Generic, a service such as Get Attribute Single, Set Attribute Single, or Custom (with a service code entry) |
| **Class, Instance, Attribute** | The object path, entered in hexadecimal |
| **Source / Destination** | Source element (data to send) and destination element (data returned) |
| **Communication path** | A routing path to the target (for example, `1, 0, 2, 192.168.1.20, 1, 0` or a browsed module name). Port numbers and addressing depend on the chassis and module. |
| **Connected option** | Whether a connected (Class 3) transaction is used |
| **Cache connections** | Keeps the connection open between executions to speed repeated messages |

**Status bits of the message control structure (names vary by platform):**

| Bit | Meaning |
| --- | --- |
| `.EN` | The instruction is enabled |
| `.EW` | Enabled and waiting (message is queued or in progress) |
| `.DN` | Done, the message completed successfully |
| `.ER` | Error, the message failed |
| `.ERR` | Error code (for example, a CIP general status) |
| `.EXERR` | Extended error code |

**Example: Reading a device's serial number with a CIP Generic message (illustrative)**

Configuration (not code): Message Type = CIP Generic, Service Type = Get Attribute Single, Class = 0x01, Instance = 1, Attribute = 6 (Identity object serial number), Destination = a DINT tag. Verify attribute numbers in the device manual.

**Example: Structured Text pattern for triggering a message safely**

```pascal
// Rung-style trigger logic: send once per request, and wait for completion.
// ReadSerial is a MESSAGE tag. Trigger_Read is a BOOL request.
// Names are illustrative.

IF Trigger_Read AND NOT ReadSerial.EN AND NOT ReadSerial.EW THEN
    // Start the message instruction (executed every scan while enabled)
    MSG(ReadSerial);
ELSE
    MSG(ReadSerial);   // keep executing so the instruction completes
END_IF;

IF ReadSerial.DN THEN
    Serial_Valid  := TRUE;
    Trigger_Read  := FALSE;       // consume the request
ELSIF ReadSerial.ER THEN
    Serial_Valid  := FALSE;
    Msg_ErrorCode := ReadSerial.ERR;
    Msg_ExtError  := ReadSerial.EXERR;
    Trigger_Read  := FALSE;
END_IF;
```

In practice, `MSG` is typically called with a controlling condition and handled with one-shot logic. In Structured Text on Logix, the instruction is called in the program with `MSG(tagname)` and the conditional enable is managed by logic that sets the structure's enable. The control flow shown above is an illustration of the pattern (request, wait, handle done and error) and not an exact vendor syntax. Check the instruction reference for your platform.

**Message queue and arbitration practices:**

- Only **one message of a given control structure** can be active at a time, and controllers limit the number of simultaneous messages. Verify the limit for the specific controller and communication module.
- Stagger or sequence messages to avoid exceeding the buffer capacity (queueing delays or `.ER` conditions result).
- Use a **message sequencer** (state machine or a rotating index) to run several reads to the same target one after another.
- Always implement an **error and timeout handler**: check `.ER`, retry with a limit, then raise an alarm.
- Do not trigger `MSG` instructions continuously (every scan) for data that implicit messaging can deliver.

#### Reading and Writing Device Parameters via Explicit Messaging

Many drives and devices expose parameters through the **Parameter object (class 0x0F)** or vendor-specific objects, while others require direct class/instance/attribute addressing. The device manual provides the mapping. A drive commonly accepts a speed reference through the cyclic assembly (implicit) and exposes acceleration time through an explicit parameter write.

**Example (illustrative values):** Write the acceleration time of a drive.

| Field | Value |
| --- | --- |
| Service | Set_Attribute_Single (0x10) |
| Class | 0x0F (Parameter object) |
| Instance | Parameter number from the manual (for example, 140) |
| Attribute | 1 (value) |
| Data | 10.0 s encoded as the device specifies (for example, a scaled integer of 100) |

A write to non-volatile storage may have a limited write-cycle life, so repeated frequent writes of the same parameter should be avoided. Check whether the device stores parameters in EEPROM or RAM. [Inference: the behavior is vendor-dependent.]

### Programming Implicit Messaging in a PLC

Implicit messaging is configured, not coded. The controller's I/O configuration tree creates the connections, and the program works with the resulting tags.

#### Steps (General Approach for a Generic EtherNet/IP Adapter)

1. **Add the module** to the controller's I/O configuration. Use an **EDS-based device profile** when the vendor provides it, or a **Generic Ethernet Module** profile when it does not.
2. **Set the module IP address** and, for a generic profile, the **comm format** (data type, for example SINT or DINT).
3. For a generic profile, enter the **assembly instance numbers and sizes** for input, output, and configuration, exactly as the vendor documents them.
4. **Set the RPI** to match the process need and the device's minimum supported value.
5. **Select connection options**, such as unicast or multicast, and whether to inhibit the module or to fault the controller on connection loss.
6. **Download** the project and verify the connection is healthy (the module status indicator shows *Running* and the module's `ConnectionFaulted` bit is 0).
7. **Map the data**: the module creates controller-scoped tags (for example `Module:I.Data[0]` and `Module:O.Data[0]`). Use them in the program or copy them to descriptive tags.

#### Handling the Data in Structured Text

**Example: Unpacking an input assembly and checking connection health**

This example assumes a generic module `Drive1` with input data as a SINT or DINT array. Word and byte layout depend on the device. Platform tag names and aliases vary.

```pascal
// Input assembly layout (assumed, defined by the device manual):
//   Drive1:I.Data[0] bits: 0 = Ready, 1 = Running, 2 = Fault
//   Drive1:I.Data[1] = actual speed (INT, 0.1 Hz units)

IF Drive1:I.ConnectionFaulted THEN
    Drive_DataValid := FALSE;
    Drive_Ready     := FALSE;
    Drive_Running   := FALSE;
    Drive_SpeedHz   := 0.0;
ELSE
    Drive_DataValid := TRUE;
    Drive_Ready     := (Drive1:I.Data[0] AND 16#0001) <> 0;
    Drive_Running   := (Drive1:I.Data[0] AND 16#0002) <> 0;
    Drive_Fault     := (Drive1:I.Data[0] AND 16#0004) <> 0;
    Drive_SpeedHz   := INT_TO_REAL(Drive1:I.Data[1]) / 10.0;
END_IF;

// Output assembly: command word and speed reference
Drive1:O.Data[0] := Drive_CmdWord;          // bit 0 = Run command, bit 1 = Reset, etc.
Drive1:O.Data[1] := REAL_TO_INT(Drive_SetpointHz * 10.0);
```

**Output:** If the drive reports `Data[1] = 450`, then `Drive_SpeedHz` evaluates to 45.0 Hz. Removing the drive's Ethernet cable makes `ConnectionFaulted` become TRUE after the connection timeout, and the logic substitutes safe values.

#### Using a Generic Module with the Data Layout Determined by the Vendor

When the EDS file is unavailable, a "generic Ethernet module" requires exactly the assembly instance numbers and sizes. Typical symptoms of a mismatch are a module fault with an extended status such as an invalid connection size, an invalid assembly instance, or an electronic keying mismatch. [Inference: extended status values are vendor- and product-specific, and the controller's fault description or the device manual explains them.]

### Combined Use of Both Message Types

Most real applications use both, simultaneously and independently on the same device.

```mermaid
flowchart LR
    PLC["PLC (scanner/originator)"]
    DRV["Drive (adapter/target)"]
    TOOL["Engineering tool or HMI"]
    PLC <==>|"Implicit I/O (UDP 2222): command word, speed reference, status, actual speed"| DRV
    PLC -->|"Explicit MSG (TCP 44818): occasional parameter write and diagnostic read"| DRV
    TOOL -->|"Explicit (TCP 44818): configuration, firmware, identity"| DRV
```

**Typical division for a variable-frequency drive:**

| Data | Message type | Reason |
| --- | --- | --- |
| Run/stop command, speed reference | Implicit | Continuous, time-sensitive |
| Status word, actual speed, motor current | Implicit | Continuous, used by the control logic |
| Ramp times, current limit, motor nameplate | Explicit (or configuration assembly) | Set once or rarely |
| Fault history, serial number, firmware revision | Explicit | On-demand diagnostics |
| Firmware update | Explicit (or a vendor tool) | Rare, large, non-real-time |

Both message types share the same device network interface, so explicit traffic that is too frequent can degrade the device's ability to handle I/O connections. Controllers and devices prioritize I/O connections, but they have finite processing capacity.

### Capacity, Resource, and Timing Considerations

#### Connection Budgets

Each connection (implicit, or connected explicit) uses one of a limited number of **CIP connections** in the originator, the target, and any communication module in between. Controllers and modules specify their maximum connections and **packets per second (PPS)** capacity. Both limits must be respected during design. Unconnected explicit messages do not hold a connection but consume buffer capacity while in progress.

#### Bandwidth and Packet Rate Estimate

For an implicit connection with payload $S$ bytes and period $RPI$ (seconds), the per-direction bit rate is approximately:

$$B \approx \frac{8\,(S + H)}{RPI}$$

and the packet rate is $1/RPI$ per direction.

**Example:** 30 adapters, each with a 20-byte input and a 20-byte output exchanged at RPI = 10 ms, with $H = 90$ bytes:

$$B_{dir} = 30 \times \frac{8 \times (20 + 90)}{0.010} = 30 \times 88{,}000 = 2.64\ \text{Mbit/s per direction}$$

The controller sends 30 packets and receives 30 packets every 10 ms, which means 3000 packets/s in each direction, or 6000 packets/s in total. The PPS rating of the controller's communication interface is typically the first limit reached, and not the link bandwidth, so it must be checked against the module's specification.

#### Latency and Age of Data

For implicit data, the worst-case age at the consumer's program can be approximated as:

$$T_{age,max} \approx T_{task,P} + RPI + T_{net} + T_{task,C}$$

where $T_{task,P}$ is the producer's data update interval, $T_{net}$ is the network transit delay, and $T_{task,C}$ is the consumer's task period. For explicit messaging, the response time is:

$$T_{resp} = T_{queue} + T_{net,req} + T_{proc} + T_{net,resp}$$

where $T_{queue}$ depends on the controller's message scheduling, $T_{proc}$ is the target's processing time (which can vary widely among devices), and the explicit message is not scheduled at a fixed rate. [Inference: both expressions are first-order approximations that assume no packet loss or retransmission.]

**Example:** An explicit read with 5 ms queueing, 0.5 ms each way on the network, and 15 ms of device processing takes about $5 + 0.5 + 15 + 0.5 = 21$ ms, but the measured value can vary from one execution to the next. A control loop needing deterministic 10 ms update cannot rely on this and needs an implicit connection.

### Reliability, Error Handling, and Security

#### Error Handling Matrix

| Failure | Explicit behavior | Implicit behavior |
| --- | --- | --- |
| Target not reachable | TCP connect timeout or message error (`.ER`) | Forward_Open fails, or connection faults after timeout |
| Target rejects the request | CIP general status (for example 0x05 path destination unknown) with possible extended status | Forward_Open rejected with an extended status (for example, invalid size or instance) |
| Packet loss | TCP retransmits automatically | Lost packets are skipped, and a timeout occurs only after the allowed consecutive misses |
| Target overloaded | Slow response, or a resource-unavailable status | Increased jitter, timeouts, or connection refusal |
| Originator enters Program mode | No effect on explicit messages | Run/Idle flag changes. The adapter applies its configured program-mode output action. |

#### Fail-Safe and Data Validity

- For implicit I/O, define the **output action on communication loss** (hold, clear, or a fail-safe value), and the **program-mode action** per module, and test them.
- For explicit messaging, do not treat a failed or incomplete message as a valid value. Keep the previous value flagged as stale, and raise an alarm after repeated failures.
- A write transaction that times out may or may not have been applied by the device, so the application should read the value back to verify before retrying a non-idempotent action. [Inference: whether a service is safe to repeat depends on the object and service.]
- Standard implicit or explicit messaging must not carry safety functions. Safety data uses **CIP Safety**, which adds its own CRC, time stamps, and connection supervision (black channel principle).

#### Security

CIP messages are not authenticated or encrypted in a standard EtherNet/IP network by default. This means any device that can reach the network might send an explicit Set_Attribute_Single to a target, or open an I/O connection, unless countermeasures are used.

| Measure | Purpose |
| --- | --- |
| **Network segmentation** (VLANs, firewalls, zones and conduits per IEC 62443) | Limit who can reach controllers and devices |
| **Firewall rules by port** (TCP 44818 for explicit and UDP 2222 for implicit) and, where supported, deep packet inspection of CIP services | Block unnecessary or write services from untrusted zones |
| **CIP Security** | Provides device authentication (X.509 certificates), message integrity, and optionally encryption (TLS for explicit/TCP, DTLS for implicit/UDP), where devices implement it |
| **Device hardening** | Disable unused services, protect configuration changes with passwords or a controller key switch position |
| **Controller protection features** | Some controllers restrict external writes to tags or the use of CIP Generic messaging, depending on firmware and configuration |

Support for CIP Security depends on both the controller and the device, so verify availability.

### Troubleshooting

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| `MSG` instruction `.ER` with general status 0x05 | Wrong class, instance, or attribute for the device | Device manual, EDS file, address in hex versus decimal |
| `MSG` error 0x08 | Service not supported by that object or device | Service code, whether the object supports it |
| `MSG` error 0x0E or 0x0F | Attribute is read-only, or access is restricted | Attribute access rules, controller or device privileges |
| `MSG` stays in `.EW` or times out | Wrong communication path, device not reachable, buffers exhausted | Path syntax, ping, other messages in progress, message count |
| Module shows a fault immediately after download | Forward_Open rejected: wrong assembly instance or size, keying mismatch, RPI out of range | Extended status in the module fault description, EDS revision, electronic keying setting |
| Connection runs then faults intermittently | Network congestion, multicast flooding, cable or switch faults, RPI too fast | Switch port statistics, IGMP configuration, error counters, increase RPI |
| Input data looks wrong but the connection is healthy | Layout or byte order assumption wrong, scaling mismatch | Assembly layout in the manual, data type (SINT, INT, DINT), unit and scaling |
| I/O fine, but explicit reads very slow | Device prioritizes I/O, explicit buffer shared, large queue of messages | Number and rate of messages, stagger messages |
| Explicit messages work, but implicit does not | UDP 2222 blocked by a firewall, multicast filtered, wrong connection type | Firewall and switch settings, unicast versus multicast |
| Messages work in one direction only | Asymmetric routing or firewall, missing session registration | Routing, firewall rules, session establishment |

**Useful tools:** The controller's module properties and connection diagnostics, device web pages, Wireshark with the `enip` and `cip` dissectors, managed-switch statistics, and vendor network tools.

**Example: Wireshark display filters (illustrative)**

```text
enip.command == 0x006f     # SendRRData (unconnected explicit messages)
enip.command == 0x0070     # SendUnitData (connected messaging)
cip.service == 0x54        # Forward_Open requests
udp.port == 2222           # implicit I/O data
tcp.port == 44818          # explicit messaging and sessions
```

Display filter field names differ between Wireshark versions, so confirm them in the version in use.

### Explicit and Implicit Concepts in Other Protocols

| Protocol | Approximate equivalents | Notes |
| --- | --- | --- |
| **PROFINET IO** | **Cyclic data** (RT/IRT, provider/consumer) is similar to implicit I/O. **Acyclic services** (record data read/write, alarms) are similar to explicit messaging. | PROFINET uses Application Relations (AR) and Communication Relations (CR) rather than CIP connections. Acyclic access uses an index and slot/subslot addressing. |
| **PROFIBUS DP** | Cyclic data exchange (DP-V0) versus acyclic services (DP-V1 read/write) | The master polls slaves cyclically. Acyclic services share bus time. |
| **DeviceNet** | I/O messaging (polled, strobed, cyclic, change-of-state) versus explicit messaging | The same CIP concepts apply over CAN. Explicit messages use the Group 2 message type, and I/O messages are sized by 8-byte CAN frames (with fragmentation). |
| **ControlNet** | Scheduled (implicit) versus unscheduled (explicit) messaging | Scheduled traffic is guaranteed in a time-slotted network update time (NUT). |
| **EtherCAT** | Process data objects (PDO, cyclic) versus service data objects (SDO, acyclic, mailbox) | CoE (CANopen over EtherCAT) mailbox protocol carries SDO. |
| **CANopen** | PDO (cyclic or event-driven) versus SDO (request/response) | A close conceptual match to CIP implicit and explicit. |
| **IO-Link** | Process data (cyclic) versus ISDU parameters and events (acyclic) | Acyclic access is routed through the IO-Link master by the upper network's acyclic services. |
| **OPC UA** | Subscriptions and PubSub (data delivery) versus Read/Write/Call services (client/server) | A different, information-model-based architecture. |
| **Modbus** | Request/response only | No cyclic push. A master polls, and each poll is individually requested. Gateways that map Modbus to cyclic I/O present cached data to the controller. |

The analogies are conceptual, and each protocol has its own timing, addressing, and reliability rules.

### Design Guidelines

- Put **everything the control logic needs on a regular schedule** into the cyclic (implicit) assembly, and keep **rarely used or bulky data** in explicit messaging.
- Prefer **device-profile (EDS) modules** over generic profiles, because they provide validated assembly layouts, data types, and keying.
- Choose the **slowest RPI** that satisfies the process requirement, and check it against the device's minimum and the controller's connection and PPS limits.
- Use **timeout multipliers** that tolerate brief network disturbances without delaying fault detection beyond what the process tolerates.
- Use **electronic keying** at an appropriate strictness so that a replacement device matches the expected vendor, product code, and revision, or deliberately relax it for compatible replacements.
- Place **status, diagnostic bits, and heartbeat values** in the cyclic data, so the control program can detect stale data.
- Rate-limit and sequence **explicit messages**, and always handle completion, error, and timeout.
- Use **managed switches** with IGMP snooping and a querier when multicast I/O is used, and consider QoS.
- Segment the network and apply firewall rules that limit the **explicit write services** crossing zone boundaries. Evaluate CIP Security where supported.
- Document the connection list: for each connection, record the RPI, sizes, assembly instances, transport type, timeout, and fail-safe action.

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Polling explicit messages every scan for live data | Device overload, jitter, unbounded latency | Move the data to the cyclic assembly, or lengthen the interval |
| Ignoring `MSG` error codes | Silent failure and stale data | Handle `.ER`, `.ERR`, and `.EXERR`, and log or alarm |
| Wrong assembly instance or size on a generic profile | Connection refused | Use the exact vendor values or the EDS profile |
| Assuming RPI equals guaranteed latency | Missed timing requirements | Calculate the end-to-end age with task periods and network delay |
| Setting the RPI as fast as allowed on every module | Controller PPS or connection limits exceeded | Tune the RPI to the process need |
| Mixing signed, unsigned, or scaled values without checking the manual | Wrong engineering values | Verify data types and scaling against the documentation |
| Using multicast on unmanaged switches | Network flooding | Use IGMP snooping, or choose unicast |
| Repeated writes to a non-volatile parameter | Wear of device memory | Use RAM-based parameters or write only on change |
| Using standard messaging for safety functions | Non-compliant safety design | Use CIP Safety with certified devices |
| Leaving the network open to arbitrary explicit writes | Unauthorized configuration changes | Segment, filter, and use CIP Security where available |

**Key Points**

- Implicit messaging carries cyclic, time-critical I/O data over UDP with a pre-agreed format set by a connection, and explicit messaging carries on-demand request/response transactions over TCP with self-describing content.
- Both are defined by CIP, and both are used simultaneously on most EtherNet/IP devices.
- A CIP object path (class, instance, attribute) and a service code form an explicit request, and the response contains a general status byte and optional extended status.
- Implicit connections are set up with Forward_Open, which carries RPI, sizes, transport type, timeout multiplier, and assembly instances, and they are supervised by sequence counts and a timeout.
- Use implicit messaging for regular process data and explicit messaging for configuration, diagnostics, and occasional access. Avoid high-rate explicit polling.
- Capacity planning must consider connection counts and packets per second, not only bandwidth.
- Always handle errors and communication loss, define fail-safe behavior, and do not use standard messaging for safety.
- Secure explicit services through segmentation, firewalls, and CIP Security where available.

**Conclusion**

Explicit and implicit messaging give PLC networks two complementary communication channels: a flexible, self-describing request/response channel for configuration and diagnostics, and an efficient, periodic, connection-based channel for process data. Choosing the right channel for each data item, configuring connections with realistic RPIs and timeouts, checking controller capacity, supervising data validity, and securing the network are the core skills for reliable CIP-based communication programming.

**Next Steps**

- Producer/consumer messaging and produced/consumed tags in Logix controllers
- The CIP object model, EDS files, and assembly design
- The `MSG` instruction in depth: routing paths, connected versus unconnected, and message queuing
- Multicast and IGMP snooping design for EtherNet/IP networks
- CIP Sync, CIP Motion, and time-coherent data
- CIP Safety communication and safety connection supervision
- CIP Security: certificates, TLS/DTLS, and deployment planning
- PROFINET cyclic and acyclic services and record data access
- Network diagnostics with Wireshark and controller-based tools
- Controller communication module capacity planning (connections and PPS)