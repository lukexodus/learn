## Message Instruction Usage


### Overview

The Message (`MSG`) instruction is the Logix5000 mechanism for **explicit (unscheduled) messaging**. It sends a one-time request to another device on demand and waits for a response. Explicit messaging uses the Common Industrial Protocol (CIP), the object-oriented application protocol shared by EtherNet/IP, ControlNet, and DeviceNet. A CIP request addresses an object by Class, Instance, and Attribute, or addresses a symbolic tag by name, and the target returns data or a status.

`MSG` is available in Studio 5000 Logix Designer for ControlLogix, CompactLogix, and related Logix5000 controllers. It handles several jobs:

- Controller-to-controller data exchange (tag read and write)
- Communication with legacy PLC-5, SLC 500, and PLC-2 devices
- Reading and writing device parameters (drives, I/O modules, third-party CIP devices)
- Reconfiguring I/O modules at runtime
- Generic CIP service calls (identity, diagnostics, resets, custom services)

**Key Points**

- `MSG` is an output instruction that triggers on a false-to-true transition of the rung condition.
- Each `MSG` instruction requires its own tag of data type `MESSAGE`. Never share one `MESSAGE` tag between two instructions.
- Messaging is unscheduled and non-deterministic. Use it for event-driven, infrequent, or bulk data, not for tightly timed control interlocks.
- The status bits `.EN`, `.EW`, `.ST`, `.DN`, `.ER`, and `.TO` describe the message lifecycle. `.ERR` and `.EXERR` hold error codes.
- The communication path is a list of port/address pairs that routes the message through chassis, networks, and bridges to the target.
- Message size per request is limited (typically about 488 bytes of user data for CIP Data Table messages). Larger transfers require multiple messages or another mechanism.
- Tag-level access control (External Access) on the destination can block writes. Security design matters for any write message.

### Fundamental Concepts

#### Explicit vs. Implicit Messaging

| Characteristic | Explicit Messaging (`MSG`) | Implicit Messaging (I/O, Produced/Consumed Tags) |
| --- | --- | --- |
| Triggering | On demand, program-controlled | Cyclic at a configured Requested Packet Interval (RPI) |
| Timing | Best effort, variable latency | Scheduled, predictable update rate |
| Connection | Connected (Class 3) or unconnected (UCMM) | Connected (Class 1, typically UDP multicast or unicast) |
| Payload | Request/response with a service code | Fixed-format data image |
| Typical use | Parameters, diagnostics, occasional data, legacy devices | Real-time I/O, interlock data between controllers |
| Resource cost | Uses a connection only while active, or while cached | Uses a connection continuously |

#### Connected vs. Unconnected Messages

- **Connected message**: The controller opens a CIP connection (via Forward Open) to the target before exchanging data. This lowers the overhead of repeated messages and is the default for CIP Data Table and PLC-5/SLC typed messages. The connection consumes resources in each module along the path.
- **Unconnected message**: The request is sent through the Unconnected Message Manager (UCMM) with no persistent connection. Each request carries routing overhead. This suits infrequent, one-off requests, and is the default for CIP Generic unless **Connected** is checked.

#### Cached Connections

With **Cache Connections** enabled, the controller keeps the connection open after the message completes, so subsequent messages to the same target avoid a new Forward Open. It is generally appropriate for messages that repeat often, and a poor fit for messages sent rarely, because cached connections stay allocated in the controller and path modules. The number of connections a controller can cache is limited and varies by controller family and firmware.

#### When to Use `MSG` vs. Alternatives

| Need | Preferred Mechanism |
| --- | --- |
| Deterministic controller-to-controller data | Produced/Consumed tags |
| Remote I/O points | Adapter/I/O module configuration (implicit) |
| Occasional parameter reads/writes | `MSG` (CIP Generic or CIP Data Table) |
| Large arrays, infrequent refresh | `MSG` split into multiple blocks |
| Legacy PLC-5/SLC data | `MSG` (PLC5/SLC typed) |
| Runtime module reconfiguration | `MSG` (Module Reconfigure) |

### The MESSAGE Data Type and Status Bits

Every `MSG` instruction points to a tag of type `MESSAGE`. Logix Designer stores configuration (message type, path, source, destination) and runtime status in this structure.

#### Common Members

| Member | Type | Purpose |
| --- | --- | --- |
| `.EN` | BOOL | Enable: set when the message is triggered and cleared when it completes or errors |
| `.EW` | BOOL | Enable Waiting: message is enabled but waiting to be transmitted (for example queued or awaiting a connection) |
| `.ST` | BOOL | Start: the message has been transmitted and is in progress |
| `.DN` | BOOL | Done: message completed successfully |
| `.ER` | BOOL | Error: message failed; see `.ERR` and `.EXERR` |
| `.TO` | BOOL | Timeout: set by the program to abort an in-progress message |
| `.EN_CC` | BOOL | Cache connection enable (reflects the **Cache Connections** setting) |
| `.ERR` | INT | Error code (CIP general status or Rockwell-specific code) |
| `.EXERR` | DINT | Extended error code (additional status) |
| `.ERR_SRC` | DINT | Error source information (version-dependent) |
| `.DN_LEN` | INT | Length of data transferred on completion (units depend on message type) |
| `.REQ_LEN` | INT | Length of the request |
| `.Path` and related members | various | Stored communication path and addressing |

Reference these members by name in code. Do not rely on bit positions inside the `.FLAGS` word, because layouts can change between versions.

#### Message Lifecycle

The following state diagram shows the typical lifecycle. Exact bit timing and clearing behavior may vary by controller family and firmware revision.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Enabled: Rung false to true
(.EN = 1)
    Enabled --> Waiting: Message queued
(.EW = 1)
    Waiting --> InProgress: Transmitted
(.ST = 1)
    InProgress --> Done: Response OK
(.DN = 1)
    InProgress --> Error: Failure or timeout
(.ER = 1, .ERR/.EXERR set)
    Done --> Idle: .EN cleared
    Error --> Idle: .EN cleared
    Idle --> Enabled: Re-trigger clears .DN/.ER
and starts a new message
```

#### Execution Semantics

1. When the rung-condition-in transitions from false to true, the controller sets `.EN` and queues the message.
2. While the message is waiting for resources, `.EW` is set. Once transmission begins, `.ST` is set.
3. The message continues to completion even if the rung condition goes false after triggering.
4. On success `.DN` is set. On failure `.ER` is set and `.ERR`/`.EXERR` are populated.
5. `.DN` and `.ER` remain set until the next time the message is triggered. A stale `.DN` or `.ER` from a previous message can look like a fresh result unless the program accounts for it (see Trigger and Sequencing Patterns).
6. If the rung goes true again while the message is still enabled, the request is ignored. The rung must go false and then true again after the message completes.
7. Setting `.TO` from program logic aborts an in-flight message and results in an error indication (a timeout error code).

### Message Types

| Message Type | Target | Typical Use |
| --- | --- | --- |
| CIP Data Table Read | Logix controller (symbolic tag access) | Read tags from another Logix controller |
| CIP Data Table Write | Logix controller | Write tags to another Logix controller |
| CIP Generic | Any CIP device | Arbitrary service, class, instance, attribute calls |
| Module Reconfigure | Local or remote I/O module | Push updated configuration data to a module |
| PLC5 Typed Read/Write | PLC-5 | Typed logical addressing (for example `N7:0`) |
| PLC5 Word Range Read/Write | PLC-5 | Address-range-based access |
| PLC2 Unprotected Read/Write | PLC-2 compatible devices | Legacy word addressing |
| PLC3 Typed Read/Write | PLC-3 compatible devices | Legacy typed access |
| SLC Typed Read/Write | SLC 500 / MicroLogix | Typed logical addressing |
| Block-Transfer Read/Write | 1771 block-transfer modules (via compatible scanners) | Legacy remote I/O block transfer |

The set of selectable types and fields varies by controller family and Logix Designer version.

### Configuring an MSG Instruction in Logix Designer

#### Step-by-Step Procedure

1. Add an `MSG` instruction to a ladder rung (or call `MSG(tag)` in Structured Text).
2. Create a tag of data type `MESSAGE` when prompted, or select an existing one.
3. Click the ellipsis (**...**) button in the instruction to open **Message Configuration**.
4. On the **Configuration** tab, choose the **Message Type** and fill in the source/destination parameters.
5. On the **Communication** tab, define the **Path** (use **Browse** to select a module from the I/O tree where available) and set **Cache Connections** and other options.
6. On the **Tag** tab, review the tag name and scope.
7. Download, go online, and monitor the `.EN`, `.DN`, `.ER`, and `.ERR` members.

#### Configuration Tab Fields by Type

| Message Type | Key Fields |
| --- | --- |
| CIP Data Table Read | Source Element (tag in remote controller), Number of Elements, Destination Element (local tag) |
| CIP Data Table Write | Source Element (local tag), Number of Elements, Destination Element (tag in remote controller) |
| CIP Generic | Service Type or Service Code, Class, Instance, Attribute, Source Element, Source Length, Destination Element |
| Module Reconfigure | Module selection (path to module); configuration is taken from the module's configuration tag |
| PLC5/SLC Typed Read | Source Element (for example `N7:0`), Number of Elements, Destination Element (local tag) |
| PLC5/SLC Typed Write | Source Element (local tag), Number of Elements, Destination Element (for example `N7:50`) |

#### Communication Tab Options

| Option | Description |
| --- | --- |
| Path | Routing path to the target (see Communication Path Syntax) |
| Communication Method | CIP, CIP With Source ID, or DH+ (legacy) |
| Cache Connections | Keep the connection open after completion for repeated messages |
| Large Connection | Use larger packets where supported by all devices in the path (hardware/firmware dependent) |
| Connected (CIP Generic) | Use a connected message rather than unconnected |

### Communication Path Syntax

A path is a comma-separated list of **port, address** pairs. Each pair describes one hop. The first value is the outgoing port on the current device, and the second is the link address of the next device (a chassis slot, an IP address, or a node number).

#### Common Path Examples

| Scenario | Path | Hop Breakdown |
| --- | --- | --- |
| Module in the same chassis, slot 3 | `1, 3` | Backplane port 1, slot 3 |
| ControlLogix to remote Logix controller via a local EtherNet/IP module in slot 2 | `1, 2, 2, 192.168.10.20, 1, 0` | (1,2): backplane to slot 2; (2, IP): Ethernet port 2 to target; (1,0): remote backplane slot 0 |
| CompactLogix with embedded Ethernet to a remote Logix controller | `2, 192.168.10.20, 1, 0` | (2, IP): embedded Ethernet port; (1,0): remote controller slot 0 |
| To a PLC-5E or SLC 5/05 with embedded Ethernet | `1, 2, 2, 192.168.10.30` | Path ends at the IP address (no backplane hop) |
| Via ControlNet module in slot 4, to node 7, then to slot 2 | `1, 4, 2, 7, 1, 2` | (2, 7): ControlNet port, node 7 |
| Using an I/O tree module name | `LocalENET, 2, 192.168.10.20, 1, 0` | Module name replaces the first backplane hop (name-based paths are resolved by Logix Designer) |

Port numbers and slot assignments depend on the specific hardware. Port 2 on many Ethernet and ControlNet modules is the network port, and port 1 is the backplane. Confirm with the **Browse** dialog or the module documentation.

#### Path Topology Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="Message Path Topology (svg_diagram)">
<title>Message Path Topology (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0f172a">Message Path Topology (svg_diagram)</text>

<rect x="20" y="50" width="250" height="150" rx="8" fill="#e2e8f0" stroke="#334155" stroke-width="2" />
<text x="145" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">ControlLogix Chassis (Source)</text>
<rect x="40" y="90" width="100" height="70" rx="4" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="90" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Controller</text>
<text x="90" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Slot 0 (MSG)</text>
<rect x="160" y="90" width="90" height="70" rx="4" fill="#bbf7d0" stroke="#166534" stroke-width="1.5" />
<text x="205" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">EtherNet/IP</text>
<text x="205" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Slot 2</text>
<line x1="140" y1="125" x2="160" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="145" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Hop 1: port 1, slot 2</text>

<rect x="320" y="95" width="110" height="60" rx="6" fill="#fde68a" stroke="#92400e" stroke-width="1.5" />
<text x="375" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Ethernet</text>
<text x="375" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Switch</text>
<line x1="250" y1="125" x2="320" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="285" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">port 2</text>

<rect x="490" y="50" width="250" height="150" rx="8" fill="#e2e8f0" stroke="#334155" stroke-width="2" />
<text x="615" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">CompactLogix (Destination)</text>
<rect x="520" y="90" width="190" height="70" rx="4" fill="#bfdbfe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="615" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Controller, Slot 0</text>
<text x="615" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">IP 192.168.10.20</text>
<line x1="430" y1="125" x2="520" y2="125" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="475" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">IP</text>
<text x="615" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Hop 2: port 2, IP | Hop 3: port 1, slot 0</text>

<rect x="140" y="230" width="480" height="48" rx="6" fill="#f1f5f9" stroke="#334155" stroke-width="1.5" />
<text x="380" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Path: 1, 2, 2, 192.168.10.20, 1, 0</text>
<text x="380" y="270" text-anchor="middle" font-family="Courier New, monospace" font-size="11" fill="#0f172a">(1,2) backplane to slot 2 | (2,IP) Ethernet | (1,0) remote slot 0</text>
</svg>

### CIP Data Table Read and Write

CIP Data Table messages exchange tag data between two Logix controllers by symbolic name. The remote tag is addressed by name in the remote controller's tag database, so no data table mapping is needed.

#### Rules and Constraints

- **Matching data types**: The source and destination should use the same data type (for example `DINT[10]` to `DINT[10]`). Mismatches commonly produce a data type mismatch error (typically `ERR 16#00FF`, `EXERR 16#2107`).
- **Remote tag access**: The remote tag must be addressable by name. Controller-scoped tags are the simplest case. Program-scoped tags can be referenced with the `Program:<ProgramName>.<TagName>` syntax. Verify behavior for your firmware.
- **External Access**: Each tag has an External Access attribute (**Read/Write**, **Read Only**, or **None**). A CIP Data Table Write to a tag that is not Read/Write is rejected, typically with a privilege or permission error.
- **Array bounds**: The number of elements plus the starting index must stay within the array on both sides, or the message fails with an out-of-range error.
- **User-defined types**: Both controllers must define the structure identically (same members, types, and order). Keep the data type definition under shared version control.
- **BOOL data**: Avoid messaging individual `BOOL` tags. Pack related bits into a `DINT` and access them as bits locally.
- **STRING data**: The `STRING` definitions on both sides must match. If lengths differ, use a custom identical string type or restructure the data.
- **Size limit**: A single CIP Data Table message typically carries roughly 488 bytes of user data. Treat this as approximate, and verify for your network type, module revision, and whether **Large Connection** is available.

Data volume per message:

$$B = N \times S$$

where $B$ is the payload in bytes, $N$ is the number of elements, and $S$ is the element size in bytes (`DINT` and `REAL` are 4 bytes, `INT` is 2 bytes). For a 488-byte limit with `DINT` elements:

$$N_{max} = \left\lfloor \frac{488}{4} \right\rfloor = 122$$

#### Example: Reading a DINT Array from a Remote Controller

**Example**

Scenario: A ControlLogix controller reads ten production counters from a CompactLogix controller at `192.168.10.20`.

Remote controller (CompactLogix) tags:

```text
Remote_Data : DINT[10]    // Controller scope, External Access = Read/Write (or Read Only for read-only access)
```

Local controller (ControlLogix) tags:

```text
Read_PLCB   : MESSAGE
From_PLCB   : DINT[10]
Start_Read  : BOOL
```

Message Configuration:

| Field | Value |
| --- | --- |
| Message Type | CIP Data Table Read |
| Source Element | `Remote_Data[0]` |
| Number of Elements | `10` |
| Destination Element | `From_PLCB[0]` |
| Path | `1, 2, 2, 192.168.10.20, 1, 0` |
| Cache Connections | Checked (if repeated frequently) |

Ladder logic (neutral text):

```text
XIC(Start_Read)XIO(Read_PLCB.EN)MSG(Read_PLCB);
```

**Output**

After a successful execution:

```text
Read_PLCB.DN     = 1
Read_PLCB.ER     = 0
Read_PLCB.ERR    = 16#0000
From_PLCB[0..9]  = values copied from Remote_Data[0..9]
```

#### Example: Writing a Command Array to a Remote Controller

**Example**

| Field | Value |
| --- | --- |
| Message Type | CIP Data Table Write |
| Source Element | `To_PLCB[0]` (local `DINT[4]`) |
| Number of Elements | `4` |
| Destination Element | `Cmd_From_A[0]` (remote `DINT[4]`, External Access = Read/Write) |
| Path | `2, 192.168.10.20, 1, 0` (when the source CompactLogix has an embedded Ethernet port) |

If the remote tag's External Access is set to **Read Only**, the write fails and `.ER` is set. Write messages should be gated with interlocks and data validation, since a message write can change remote machine state.

### Trigger and Sequencing Patterns

Because `MSG` triggers on a rung transition and keeps stale `.DN`/`.ER` states between executions, reliable programs gate and sequence messages deliberately.

#### Pattern 1: Single-Shot On Demand

```text
XIC(Operator_Request)XIO(Msg_A.EN)MSG(Msg_A);
```

The `XIO(Msg_A.EN)` contact prevents re-triggering while the message is active. The rung must go false and true again for a new execution.

#### Pattern 2: Periodic Polling with a Timer

Using a timer to space messages avoids flooding the network and controller.

```text
// Rung 0: delay between messages (timer runs only while the message is idle)
XIO(Poll_Msg.EN)TON(Poll_Timer,?,?);          // Poll_Timer.PRE = 1000 (ms)

// Rung 1: trigger message when the timer is done
XIC(Poll_Timer.DN)XIO(Poll_Msg.EN)MSG(Poll_Msg);
```

When `Poll_Msg.EN` sets, the timer rung goes false and the timer resets. After the message completes and `.EN` clears, the timer starts a new interval.

#### Pattern 3: Continuous Cycling (Use with Care)

```text
XIO(Msg_A.EN)MSG(Msg_A);
```

This re-triggers the message immediately each time `.EN` clears. It can saturate message resources and network bandwidth, so add a timer delay (Pattern 2) unless you deliberately need back-to-back messages.

#### Pattern 4: Handling Stale `.DN` and `.ER`

Use a one-shot on the completion bits so completion logic runs once per message:

```text
[XIC(Msg_A.DN),XIC(Msg_A.ER)]ONS(Msg_A_ONS)OTL(Msg_A_Complete);
XIC(Msg_A.ER)ONS(Msg_A_Err_ONS)MOV(Msg_A.ERR,Last_ERR)MOV(Msg_A.EXERR,Last_EXERR);
```

#### Pattern 5: Chained Sequence of Messages

Chaining several messages so only one is active at a time reduces connection and queue pressure.

```text
// Start the chain periodically
XIC(Poll_Timer.DN)XIO(Msg_A.EN)XIO(Msg_B.EN)XIO(Msg_C.EN)OTL(Go_A);

// Message A
XIC(Go_A)XIO(Msg_A.EN)MSG(Msg_A);
[XIC(Msg_A.DN),XIC(Msg_A.ER)]ONS(A_ONS)OTU(Go_A)OTL(Go_B);

// Message B
XIC(Go_B)XIO(Msg_B.EN)MSG(Msg_B);
[XIC(Msg_B.DN),XIC(Msg_B.ER)]ONS(B_ONS)OTU(Go_B)OTL(Go_C);

// Message C
XIC(Go_C)XIO(Msg_C.EN)MSG(Msg_C);
[XIC(Msg_C.DN),XIC(Msg_C.ER)]ONS(C_ONS)OTU(Go_C);
```

Each stage advances on either `.DN` or `.ER`, so a failed message does not stall the chain. Log errors separately.

#### Pattern 6: Structured Text Invocation

```text
IF Poll_Timer.DN AND NOT Read_PLCB.EN THEN
    MSG(Read_PLCB);
END_IF;

IF Read_PLCB.ER THEN
    Last_ERR   := Read_PLCB.ERR;
    Last_EXERR := Read_PLCB.EXERR;
END_IF;
```

[Inference] In Structured Text the instruction is evaluated as enabled whenever the statement executes, so its trigger behavior differs from the ladder rung-transition model. Confirm trigger behavior on your firmware revision, and prefer ladder for `MSG` where possible.

#### Pattern 7: Message Timeout Watchdog

```text
// Timer runs while the message is enabled
XIC(Poll_Msg.EN)TON(Msg_WD,?,?);               // Msg_WD.PRE = 5000 (ms)
// Abort the message if it takes too long
XIC(Msg_WD.DN)OTE(Poll_Msg.TO);
```

Aborting a message via `.TO` produces an error state that the program should handle the same way as any other failure.

### CIP Generic Messaging

CIP Generic lets the controller issue any CIP service to any object on any CIP device.

#### Fields

| Field | Description |
| --- | --- |
| Service Type | Predefined service (for example Get Attribute Single) or **Custom** |
| Service Code | Hex service code (for custom services) |
| Class | CIP object class (hex) |
| Instance | Instance number (hex) |
| Attribute | Attribute number (hex) |
| Source Element | Local tag containing request data (for set or custom services) |
| Source Length | Request data length in **bytes** |
| Destination Element | Local tag that receives response data |

#### Common Service Codes

| Service | Code (hex) |
| --- | --- |
| Get Attributes All | `01` |
| Set Attributes All | `02` |
| Reset | `05` |
| Get Attribute Single | `0E` |
| Set Attribute Single | `10` |

#### Identity Object (Class `01`, Instance `01`)

| Attribute | Name | Data Type |
| --- | --- | --- |
| `1` | Vendor ID | UINT |
| `2` | Device Type | UINT |
| `3` | Product Code | UINT |
| `4` | Revision (major, minor) | 2 x USINT |
| `5` | Status | WORD |
| `6` | Serial Number | UDINT |
| `7` | Product Name | SHORT_STRING |

#### Example: Reading a Device Serial Number

**Example**

Local tags:

```text
Get_Serial   : MESSAGE
Serial_Data  : DINT[1]
```

Message Configuration:

| Field | Value |
| --- | --- |
| Message Type | CIP Generic |
| Service Type | Get Attribute Single |
| Service Code | `0E` |
| Class | `1` |
| Instance | `1` |
| Attribute | `6` |
| Destination Element | `Serial_Data` (`DINT`) |
| Path | `1, 2, 2, 192.168.10.50` |

Ladder logic:

```text
XIC(Read_Identity)XIO(Get_Serial.EN)MSG(Get_Serial);
```

**Output**

```text
Get_Serial.DN    = 1
Serial_Data[0]   = serial number (UDINT, interpreted as DINT bits)
Get_Serial.DN_LEN = 4 (bytes returned for CIP Generic; verify for your firmware)
```

#### Example: Reading a Device Parameter

Many drives and devices expose a Parameter Object (commonly class `0F` hex), where the instance equals the parameter number and attribute `1` holds the value. For example, to read parameter number 41:

| Field | Value |
| --- | --- |
| Service Type | Get Attribute Single (`0E`) |
| Class | `F` |
| Instance | `29` (parameter 41 in hex) |
| Attribute | `1` |

Class, instance, and attribute numbering, scaling, and data sizes are device-specific. Always verify them in the device's CIP object documentation. Instance and class fields are entered in hexadecimal.

#### Connected vs. Unconnected CIP Generic

- Leave **Connected** unchecked for occasional requests.
- Check **Connected** (and consider **Cache Connections**) when the same target is polled regularly.

### Module Reconfigure

The **Module Reconfigure** message type sends the current contents of a module's configuration tag to the module, so a configuration change takes effect without downloading the project or inhibiting the module.

**Example**

Scenario: Changing the input range of an analog input channel at runtime.

1. Set the configuration member in the module's tag, for example `Local:3:C.Ch0Config.RangeType := 5;` (member names and values vary by module).
2. Trigger a Module Reconfigure message pointed at the module:

```text
XIC(Apply_Config)XIO(Reconfig_Msg.EN)MSG(Reconfig_Msg);
```

| Field | Value |
| --- | --- |
| Message Type | Module Reconfigure |
| Path | `Local_Module_Name` (select via **Browse** or use the module name) |

3. Check `.DN` and `.ER`. Remote chassis modules reached through a bridge are reconfigured with a path that includes the bridge hops.

Configuration data changes may briefly disturb module operation, and not every module parameter can be changed at runtime. Consult the module documentation for what is configurable on the fly.

### Messaging with PLC-5, SLC 500, and PLC-2 Devices

#### Outbound: Logix to Legacy

For PLC-5 and SLC 500 processors, select **PLC5 Typed Read/Write** or **SLC Typed Read/Write**. Use logical addresses (`N7:0`, `F8:0`, `B3:0`) in the legacy device's addressing syntax.

**Example**

Read 10 integers from `N7:0` in a PLC-5E over EtherNet/IP:

| Field | Value |
| --- | --- |
| Message Type | PLC5 Typed Read |
| Source Element | `N7:0` |
| Number of Elements | `10` |
| Destination Element | `From_PLC5[0]` (`INT[10]`) |
| Path | `1, 2, 2, 192.168.10.30` |

Data type mapping guidelines:

| Legacy File Type | Suggested Logix Tag Type |
| --- | --- |
| Integer (`N`) | `INT` array |
| Float (`F`) | `REAL` array |
| Binary (`B`) | `INT` array |
| String (`ST`) | Compatible string structure (check element definition) |

Data conversion behavior when the Logix tag type differs from the legacy file width may vary. Use `INT` and `REAL` arrays where possible to avoid conversion surprises.

#### Inbound: Legacy to Logix

A PLC-5 or SLC 500 can message a Logix controller using logical addressing. The Logix controller must define a **PLC/SLC message map** (in Logix Designer under the **Logic** menu, **Map PLC/SLC Messages**), which assigns each legacy file number to a Logix tag. For example, file `N7` can be mapped to a controller-scoped `INT[100]` tag so the legacy device reads and writes `N7:0` through `N7:99`.

#### Legacy MSG Differences on Other Platforms

| Platform | Messaging Mechanism |
| --- | --- |
| PLC-5 / SLC 500 | `MSG` instruction with an `MG` data file control block |
| Logix5000 | `MSG` instruction with a `MESSAGE` tag |
| Micro800 (CCW) | Function blocks such as `MSG_CIPGENERIC` and `MSG_CIPSYMBOLIC` |

### Legacy and Specialty Message Types

- **Block-Transfer Read/Write**: Used with 1771-series block-transfer modules through compatible scanner hardware. Configuration includes rack, group, and slot addressing. Use only where legacy hardware remains.
- **DH+ messaging**: Uses the **DH+** communication method with link and node addressing through a DH+-capable module. Node numbers on DH+ are octal. Verify module documentation.
- **ControlNet routing**: Paths use the ControlNet module's network port and the destination node's MAC ID (for example `1, 4, 2, 7, 1, 2`).
- **Serial (DF1)**: A message to a device on a controller serial port uses DF1 settings and a path that references the controller's serial port. Details depend on the controller and the target device.

### Error Handling and Diagnostics

#### Core Diagnostic Members

| Member | What It Tells You |
| --- | --- |
| `.ER` | Whether the message failed |
| `.ERR` | Primary error code |
| `.EXERR` | Extended error detail |
| `.ERR_SRC` | Error source details (version-dependent) |
| `.DN_LEN` | Amount of data transferred |

The **Error** tab in Message Configuration shows a human-readable description of `.ERR` and `.EXERR` while online.

#### Frequently Seen Error Codes

Codes are typically derived from CIP general status values, and meanings can vary by device and firmware. Treat the table as a starting point and confirm against the controller's instruction reference and the target device's documentation.

| `.ERR` (hex) | `.EXERR` (hex) | Typical Meaning | Typical Action |
| --- | --- | --- | --- |
| `16#0002` | n/a | Resource unavailable on the target | Reduce concurrent requests, check target connection capacity |
| `16#0004` | `0` | Unknown or misspelled tag or segment | Verify tag name, scope, and array syntax |
| `16#0005` | n/a | Path destination unknown (class/instance not found) | Verify Class and Instance |
| `16#0008` | n/a | Service not supported | Confirm the service code for this object |
| `16#0010` | n/a | Device state conflict | Check the target's mode (for example Program mode) |
| `16#000F` | n/a | Permission or privilege violation | Check External Access and security settings |
| `16#0013` | n/a | Insufficient request data | Increase Source Length or provide the required data |
| `16#0014` | n/a | Attribute not supported | Verify the attribute number |
| `16#0015` | n/a | Too much data | Reduce Source Length |
| `16#00FF` | `16#2104` | Address out of range | Check element count and start index |
| `16#00FF` | `16#2105` | Access beyond end of object | Reduce the element count |
| `16#00FF` | `16#2107` | Data type mismatch | Match source and destination types |
| `16#0203` | n/a | Connection timed out | Check target power, network, and path |
| `16#0204` | n/a | Unconnected message timed out | Check path, IP address, and device availability |
| `16#0301` | n/a | No buffer or connection resources in a path module | Reduce concurrent messages, use caching wisely |
| `16#0311` | n/a | Port in the path is invalid or unavailable | Correct the port number in the path |
| `16#0312` | n/a | Link address in the path is invalid | Correct the slot, IP, or node |
| `16#0315` | n/a | Invalid segment type in the path | Fix path syntax |

#### Troubleshooting Flow

```mermaid
flowchart TD
    A[Message fails: .ER = 1] --> B{.ERR value?}
    B -->|Timeout 0203 / 0204| C[Verify device power, IP address, network reachability]
    C --> C2[Ping target, check switch, check path hops]
    B -->|Path error 0311 / 0312 / 0315| D[Verify port numbers, slots, IP, node addresses]
    B -->|Tag error 0004| E[Verify tag name, scope, array index, spelling]
    B -->|Type or range 00FF| F[Match data types, check element count and array size]
    B -->|Privilege 000F| G[Check External Access on destination tag, security settings]
    B -->|Resources 0301 / 0002| H[Reduce concurrent messages, review connection usage and caching]
    B -->|Other| I[Consult controller and device documentation for the code]
    C2 --> J[Retrigger message and observe .DN / .ER]
    D --> J
    E --> J
    F --> J
    G --> J
    H --> J
    I --> J
```

#### Error Logging Pattern

Capture diagnostic data on each failure so intermittent faults can be analyzed later:

```text
XIC(Msg_A.ER)ONS(Msg_A_ERR_ONS)
    MOV(Msg_A.ERR,Log_ERR[Log_Idx])
    MOV(Msg_A.EXERR,Log_EXERR[Log_Idx])
    ADD(Log_Idx,1,Log_Idx);
```

Wrap `Log_Idx` with a limit check so the log array is not overrun.

### Performance, Capacity, and Resource Planning

#### Resource Considerations

- **Connections**: Each connected message uses a connection in the controller and every communication module along the path. Cached connections remain allocated until closed. Check connection capacity in the controller and module specifications.
- **Message queue**: Controllers process a limited number of messages concurrently. Additional enabled messages wait (`.EW` set) until resources free up. Capacity varies by controller family and firmware.
- **Communication time slice**: `MSG` processing depends on the controller's communication servicing. In controllers running only periodic tasks with high CPU utilization, messages can be delayed. Review the **System Overhead Time Slice** setting if messaging is sluggish.
- **Network traffic**: Explicit messages are unscheduled and compete with other traffic. On ControlNet, they consume unscheduled bandwidth.
- **Packet size**: Large payloads increase round-trip time. Splitting into fewer, larger messages versus many small ones is a trade-off between resource use and latency.

#### Estimating Refresh Time

For a sequence of $M$ messages executed one at a time, the approximate time to refresh all data is:

$$T_{refresh} \approx \sum_{i=1}^{M} \left( T_{msg,i} + T_{gap,i} \right)$$

where $T_{msg,i}$ is the round-trip completion time of message $i$ and $T_{gap,i}$ is the programmed delay or scan latency before the next message starts. Actual $T_{msg}$ depends on network load, path length, and target responsiveness, so measure it in the actual system. [Unverified] Typical values are on the order of tens to hundreds of milliseconds, but they vary widely.

#### Tuning Guidelines

| Goal | Approach |
| --- | --- |
| Fewer connection resources | Disable caching for infrequent messages; serialize messages |
| Lower latency for repeated messages | Enable caching; avoid unnecessary path hops |
| Reduce load | Poll only what changes; increase polling interval; use produced/consumed tags for fast data |
| Large data volumes | Split into multiple messages in a sequenced chain, or use another mechanism |

### Security and Safety Considerations

- **External Access**: Set destination tags to **Read Only** or **None** unless remote writes are required. This is the first line of defense against unintended writes through CIP Data Table messages.
- **Write interlocks**: Gate write messages with permissive logic, range checks, and mode checks. A message write is an unsolicited change to another controller's data.
- **Network segmentation**: Restrict who can reach controllers over EtherNet/IP. Consider CIP Security, firewalls, and industrial DMZ practices for exposed networks.
- **Controller security features**: Use the controller's authentication and authorization options (such as FactoryTalk Security and controller permission sets) where available.
- **Safety systems**: Messages are not safety-rated. Do not use `MSG` to carry safety-critical data. Use CIP Safety mechanisms for safety communication. `MSG` is generally not available in safety task routines.

### Best Practices and Common Pitfalls

- **One `MESSAGE` tag per `MSG` instruction.** Reusing a tag across two instructions causes conflicts and unpredictable results.
- **Always interlock with `XIO(Msg.EN)`** (or an equivalent) so a retrigger does not occur while a message is active.
- **Do not change the path or configuration while the message is enabled.** Online edits to `MSG` configuration during execution can disrupt the transaction.
- **Add a timer between repeated messages** to avoid saturating message resources, and add a watchdog using `.TO` for hung messages.
- **Handle both `.DN` and `.ER`.** Sequenced logic that waits only for `.DN` stalls forever on an error.
- **Respect stale status bits.** `.DN` and `.ER` persist until the next trigger, so use one-shots and edge detection around completion logic.
- **Match data types and structures exactly** between source and destination.
- **Pack bits into `DINT`s** rather than messaging individual `BOOL`s.
- **In Add-On Instructions, pass `MESSAGE` tags as InOut parameters.** A `MESSAGE` cannot be configured as an AOI local tag.
- **Document paths and dependencies** (IP addresses, slots) in tag descriptions, since path errors are the most common field problem.
- **Prefer produced/consumed tags** for time-critical controller-to-controller data.
- **Test with realistic faults**: unplug the target, disable the target module, and force bad tag names to verify error handling and recovery.

### Troubleshooting Checklist

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| `.ER` set immediately, `.ERR = 16#0311` | Wrong port in the path | Verify the port numbers of each hop with **Browse** |
| `.ER` set, `.ERR = 16#0312` | Wrong slot, IP, or node | Check the physical slot and IP configuration |
| Timeout errors (`0203`/`0204`) | Target offline, network issue, wrong IP | Ping the target, check the switch and cabling, verify the path |
| `.ERR = 16#0004` | Tag name wrong or not accessible | Check spelling, scope, and that the tag exists in the remote project |
| `.ERR = 16#00FF`, `.EXERR = 16#2107` | Data type mismatch | Align data types of source and destination |
| Write rejected, privilege error | Destination External Access is Read Only or None | Change External Access if writes are intended |
| `.EW` stays set for a long time | Message queue full, connections exhausted | Serialize messages, review caching and connection usage |
| Messages work on bench, fail in plant | Different IP addressing, firewalls, or hop counts | Re-verify the path and network access rules |
| Intermittent `.ER` with `0301` | Connection resource shortage in a module | Reduce simultaneous messages and cached connections |

**Conclusion**

The `MSG` instruction is the flexible, general-purpose explicit messaging tool of the Logix platform. It covers tag exchange between controllers, device parameter access, legacy PLC integration, and module reconfiguration. Reliable use depends on correct path construction, matching data types, edge-aware trigger logic, disciplined handling of `.DN`, `.ER`, and `.TO`, and awareness of connection and bandwidth limits. Because messaging is unscheduled, reserve it for event-driven and moderate-rate data, and apply tag-level security controls to any write path.

**Related Topics**

- Produced and Consumed Tags
- CIP Security and Tag External Access
- Connection Limits and Resource Planning for EtherNet/IP Modules
- Socket Object Services for Raw TCP/UDP Communication
- GSV and SSV Instructions for Controller and Module Attributes
- Add-On Instruction Wrappers for Reusable Message Handlers
- FactoryTalk Linx and RSLinx Path Configuration
- Messaging with Micro800 Controllers (`MSG_CIPGENERIC`, `MSG_CIPSYMBOLIC`)
- PLC/SLC Message Mapping in Logix Controllers
- Network Diagnostics: DLR, QoS, and Switch Configuration for Explicit Messaging