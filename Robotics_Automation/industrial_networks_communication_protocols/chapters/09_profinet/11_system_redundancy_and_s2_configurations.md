## System Redundancy and S2 Configurations


### Overview

**System redundancy** in PROFINET IO protects the automation system against the failure of an **IO-Controller** (or of the path to it) by using two controllers that can both reach the same IO-Devices. It is distinct from **media redundancy**, which protects the cable and switch infrastructure (for example MRP, MRPD, PRP). System redundancy is defined by PROFIBUS & PROFINET International (PI) in the PROFINET specification (IEC 61158 and IEC 61784-2, CPF 3) and is described through a set of **AR (Application Relationship) configurations** named **S1, S2, R1, and R2**. This item focuses on **S2**, and places it alongside the other models.

**Key Points**

- System redundancy addresses **controller failure**. It does not by itself cover cable, port, or switch failure, which needs media redundancy in addition.
- The models differ in **how many ARs an IO-Device holds** and **how many IO-Devices' ARs are active** at a time: S1 (single AR, single controller), **S2** (single-device, redundant controller access through several ARs, one active), and R1/R2 (redundant ARs with primary and backup).
- In **S2**, an IO-Device supports **multiple ARs to different IO-Controllers**, but **only one AR is active for output data** at a time. The others are established but do not provide valid outputs.
- The active/passive decision is signalled through the **Data Status** byte (Primary/Backup bit) and through the **ARType/ARProperties** fields, and an explicit **switchover** is coordinated between the controllers.
- The controllers synchronise their application state (program data, process image) through a **vendor-specific synchronisation link**. The synchronisation mechanism is not defined by PROFINET.
- Behaviour of the switchover time, data continuity, and diagnostic details is vendor and product dependent [Unverified].

### Terminology

| Term | Meaning |
| --- | --- |
| **IO-Controller (IOC)** | Automation controller that establishes ARs to IO-Devices |
| **IO-Device (IOD)** | Field device that provides inputs and consumes outputs |
| **AR (Application Relationship)** | Logical relationship between one IOC and one IOD containing IO CRs, an Alarm CR, and record data access |
| **Primary / Backup** | Role of a controller (or of an AR) in a redundant pair. The primary drives outputs |
| **Redundant controller pair** | Two IO-Controllers operating as one logical system, usually linked by a synchronisation connection |
| **AR set** | The group of ARs from the different controllers to the same IO-Device |
| **Switchover** | Change of the active (primary) role from one controller to the other |
| **Shared Device** | Different submodules of one device assigned to different controllers (not the same as system redundancy) |

### Redundancy Models

PROFINET distinguishes system redundancy models by the **number of ARs and by whether the redundancy is visible to the device**.

| Model | AR structure toward an IO-Device | Typical device requirement | Notes |
| --- | --- | --- | --- |
| **S1** | One AR to one controller, with the device addressed through a **single** path. The controller pair is redundant, and after a failure the new primary re-establishes the AR | Standard IO-Device, no special feature | Redundancy transparent to the device. Switchover includes AR re-establishment, so outputs may go to the substitute state briefly |
| **S2** | **Two (or more) ARs**, one to each controller of the pair, held **simultaneously** | Device must support several ARs for the same submodules and the **redundancy Data Status** | Faster switchover, since the backup AR is already established. Only the primary AR's outputs are effective |
| **R1** | Redundant ARs over **one interface** (one network connection) | Device supports redundant ARs | Used with a single network attachment, redundancy at controller level |
| **R2** | Redundant ARs over **two interfaces** (two network connections, two networks or two ports) | Device has two interfaces, each with its own AR set | Combines controller redundancy and network path redundancy |

[Unverified] The exact naming and the detailed definitions of S1, S2, R1, and R2 should be confirmed against the current PI document "PROFINET system redundancy" and the specification edition in use. The table reflects the commonly used classification.

```mermaid
flowchart TD
    subgraph Pair[Redundant controller pair, synchronisation link between A and B]
        A[IO-Controller A: Primary]
        B[IO-Controller B: Backup]
    end
    A ==>|AR 1: active outputs| D1[IO-Device 1]
    B -.->|AR 2: established, outputs inactive| D1
    A ==>|AR 1: active outputs| D2[IO-Device 2]
    B -.->|AR 2: established, outputs inactive| D2
    A <-->|Sync link, vendor specific| B
```

### S2 Configuration in Detail

#### Principle

In an S2 configuration each IO-Device accepts **more than one AR** for the same modules and submodules, one from each controller of the redundant pair. Both ARs are established during startup, and both controllers may exchange cyclic frames with the device. The ARs are marked as **redundant** in their AR properties, and exactly one of them is designated **primary**. Only the primary AR's output data controls the device outputs. Input data is delivered to both controllers, so the backup controller always holds the current process image.

**Key Points**

- The device receives output frames from both controllers but **applies only those of the primary AR** [Unverified] the exact rule depends on the implementation of the AR state machine.
- The backup AR keeps the connection alive, including the cyclic watchdog, so a switchover does not require a new Connect sequence.
- Both ARs use the same submodule configuration, but they have **different AR UUIDs** and **different IO CR frame IDs**.
- The device reports which AR is primary through the Data Status byte and through diagnosis.

#### AR Properties Relevant to Redundancy

| Property | Meaning |
| --- | --- |
| **ARType** | Identifies the kind of AR. Redundant AR types are used to indicate that the AR belongs to a redundancy set [Unverified] exact values depend on specification edition |
| **ARProperties: StartupMode** | Legacy or advanced startup, affects how parameterisation proceeds |
| **ARProperties: DeviceAccess** | Whether the AR has only device access rights |
| **ARProperties: Supervisor takeover allowed** | Whether a supervisor may take over the AR |
| **ARProperties: ParameterizationServer** | Whether the controller or an external server parameterises the device |
| **Primary state (in ARProperties or Data Status)** | Whether this AR currently is the primary or the backup |

#### Data Status Byte in Redundancy

The **Data Status** byte in every cyclic frame communicates the role of the provider.

| Bit | Name | Use in S2 |
| --- | --- | --- |
| 0 | **State** | Primary (1) or Backup (0) provider. A controller sets this bit according to its role |
| 1 | **Redundancy** | Indicates that the frame belongs to a redundancy relationship. It is used together with the State bit |
| 2 | **Data Valid** | Data of the frame is valid |
| 4 | **Provider State** | Provider is in RUN (1) or STOP (0) |
| 5 | **Station Problem Indicator** | Problem present when 0 |

[Unverified] The interpretation of the State and Redundancy bits differs slightly between redundancy models and editions. Confirm it against the specification.

The device inspects this information in the frames it receives and the controller inspects it in the frames from the device.

### Startup Sequence

```mermaid
sequenceDiagram
    participant A as IO-Controller A (Primary)
    participant B as IO-Controller B (Backup)
    participant D as IO-Device
    A->>D: DCP Identify, Connect Request (AR 1, redundancy properties)
    D-->>A: Connect Response
    A->>D: Write parameters, Control Parameter End
    D-->>A: Application Ready
    A->>D: Cyclic outputs (Data Status: Primary)
    D-->>A: Cyclic inputs
    B->>D: DCP Identify, Connect Request (AR 2, redundancy properties)
    D-->>B: Connect Response
    B->>D: Write parameters, Control Parameter End
    D-->>B: Application Ready
    B->>D: Cyclic outputs (Data Status: Backup)
    D-->>B: Cyclic inputs
    Note over A,B: Controllers synchronise state over the sync link
```

**Key Points**

- The redundant controllers must be **engineered as a pair**. Both hold the same project, and the device configuration is identical in both.
- Each controller identifies the IO-Device by the **same NameOfStation** and typically the **same IP address**, so the device may have one IP address for both ARs. Some products define separate addresses per AR [Unverified].
- The IO-Device must declare support for **multiple ARs** (and specifically redundant ARs) in its GSDML file, typically through parameters like the number of supported ARs and the system redundancy model [Unverified] attribute names vary.

### Switchover

Switchover moves the primary role from controller A to controller B.

```mermaid
sequenceDiagram
    participant A as IO-Controller A (Primary)
    participant B as IO-Controller B (Backup)
    participant D as IO-Device
    Note over A: Failure of A (CPU fault, power loss, or network loss)
    A--xD: Cyclic frames stop
    B->>B: Detect failure (sync link loss or missing heartbeat)
    B->>D: Cyclic outputs with Data Status: Primary
    D->>D: Detect primary role change, apply outputs of AR 2
    D-->>B: Cyclic inputs continue
    D->>D: Watchdog of AR 1 expires, AR 1 aborted
```

**Trigger conditions**

| Trigger | Description |
| --- | --- |
| **Controller failure** | CPU stop, hardware defect, or power loss of the primary |
| **Loss of connection to devices** | The primary loses its network path to a defined set of devices, while the backup still has one [Unverified] policy is vendor-defined |
| **Manual switchover** | Operator or program requests a change of the primary role, for example for maintenance or firmware update |
| **Programmed switchover** | Application logic triggers it on a defined condition |

**Timing**

The interruption seen by the process depends on how quickly the backup detects the failure and how quickly the device accepts the new primary.

$$T_{switch} \approx T_{detect} + T_{decision} + T_{takeover}$$

where $T_{detect}$ is the failure detection time (sync link supervision or missing frames), $T_{decision}$ the time the backup needs to decide to become primary, and $T_{takeover}$ the time until its first frame with the primary role is applied by the device.

To avoid outputs being driven to a substitute or fail-safe state during switchover, the device's output behaviour must tolerate an interruption up to $T_{switch}$. The consumer watchdog of the device is:

$$T_{watchdog} = \text{DataHoldFactor} \cdot T_{update}$$

and a suitable design requires:

$$T_{watchdog} > T_{switch,max} + T_{margin}$$

**Example:** with $T_{update} = 8\ ms$ and $\text{DataHoldFactor} = 8$, the watchdog is $64\ ms$. If the vendor specifies a maximum switchover of $30\ ms$, the margin is $34\ ms$. Many products define much shorter or much longer times, so use the values from the controller documentation [Inference].

### Controller Synchronisation

PROFINET does not define how the two controllers keep their application state equal. Vendors implement:

| Element | Purpose |
| --- | --- |
| **Synchronisation link** | Dedicated connection (often fibre or Ethernet) carrying program state, variable values, and heartbeat |
| **Program synchronisation** | Same user program runs on both controllers, with the backup receiving updates, so that it can continue from the current state |
| **Event and process image synchronisation** | Inputs, timers, counters, and other data are mirrored |
| **Heartbeat and supervision** | Detects failure of the partner and of the sync link |
| **Split-brain protection** | Prevents both controllers from becoming primary at the same time, for example when the sync link fails but both controllers stay alive |

[Inference] Split-brain handling is safety and availability critical, and it typically uses several communication paths or a device-side arbitration where only one AR's primary claim is accepted.

### Combining System Redundancy with Media Redundancy

System redundancy protects the controller. The network still needs protection against cable and switch failure.

| Combination | Description |
| --- | --- |
| **S2 with MRP ring** | Both controllers and devices attached to a ring managed by MRP. The ring recovers from a cable break, and the redundant ARs survive if the recovery is within the watchdog |
| **S2 with two separate networks** | Each controller uses its own network path to the devices, for example via devices with two independent interfaces (see R2) |
| **R2 with PRP** | Devices with two interfaces on two parallel networks (PRP), together with redundant ARs, give seamless network redundancy and controller redundancy [Unverified] product support varies |

A typical layout attaches each controller to a different switch of the ring or of a redundant switch pair, so a single switch failure does not isolate a controller.

### Configuration Workflow

1. **Select hardware** that supports the desired redundancy model, for both controllers and IO-Devices. Check the GSDML file for multi-AR and system redundancy capability.
2. **Create the redundant controller pair** in the engineering tool. Both controllers share one project and are configured as partners.
3. **Configure the synchronisation link** (ports, cable, monitoring times) as required by the vendor.
4. **Assign IO-Devices** to the redundant system. The tool creates the ARs to both controllers and sets the redundancy properties.
5. **Set update times and data hold factors** so that the watchdog exceeds the maximum switchover time and, where applicable, the MRP recovery time.
6. **Define behaviour on switchover and failure**, including the fault-mode reaction (continue, stop) and the output behaviour of devices.
7. **Download** the configuration to both controllers. Some systems require a specific sequence, for example downloading the backup first, or use an integrated redundant download.
8. **Test** by forcing a switchover and by pulling power or network connections, observing the outputs and diagnostics.

### Diagnostics

| Indication | Meaning |
| --- | --- |
| **Primary / Backup state of each controller** | Shown by controller LEDs and diagnostic buffers |
| **Sync link status** | Link, heartbeat, and synchronisation state |
| **AR state per device** | Whether each device has one or two ARs established |
| **Data Status of frames** | Which provider is primary, visible in a protocol analyser |
| **Device diagnosis and alarms** | AR lost, module differences, and redundancy alarms |
| **Redundancy alarm** | Notification from the device when the redundancy state changes [Unverified] |

Wireshark with the PROFINET dissector displays the Data Status bits, Frame IDs of both ARs, and the AR UUIDs used in the Connect requests.

### Comparison of Availability Measures

| Measure | Protects against | Does not protect against |
| --- | --- | --- |
| **System redundancy (S2, R1, R2)** | Controller failure | Device failure, cable failure (unless combined) |
| **Media redundancy (MRP, MRPD)** | Cable, port, switch failure | Controller failure |
| **Device redundancy (redundant devices, redundant I/O)** | Device or module failure | Controller or network failure |
| **Shared Device / I-Device** | Not a redundancy mechanism, allows several controllers to share one device | Failure of any party |

A high-availability design usually combines several of these measures and analyses the remaining single points of failure, such as power supplies and the sync link.

### Worked Example: Redundant Controller Pair with Ten Devices

**System**

- Two redundant IO-Controllers, A and B, connected by a sync link.
- Ten IO-Devices that support S2 with two ARs, attached to an MRP ring together with the controllers.
- $T_{update} = 4\ ms$.
- MRP recovery profile: $200\ ms$. Vendor-stated maximum controller switchover: $50\ ms$.

**Watchdog dimensioning**

The watchdog must exceed the larger of the two recovery times plus a margin:

$$T_{watchdog} > \max(200\ ms,\ 50\ ms) + T_{margin}$$

Choosing $\text{DataHoldFactor} = 64$:

$$T_{watchdog} = 64 \cdot 4\ ms = 256\ ms > 200\ ms$$

The margin is $56\ ms$.

**Sequence of a switchover**

```plaintext
t0      Controller A fails
t0+     Controller B detects missing heartbeat on the sync link
t0+     Controller B sets Data Status to Primary and sends outputs
t0+     Each device accepts AR 2 as active provider of outputs
t0+     Device watchdog for AR 1 expires later, AR 1 aborted, diagnosis raised
Result  Process continues, cyclic data interrupted for less than the watchdog
```

[Inference] Whether outputs hold their last value during the interruption or move to a substitute value depends on the device's configured behaviour and on whether the watchdog is exceeded.

### Common Pitfalls

- **Assuming system redundancy covers network faults:** it protects against controller failure only, so combine it with MRP, MRPD, or PRP.
- **Watchdog shorter than switchover time:** devices drive outputs to substitute values on every switchover.
- **Devices without multi-AR support:** the second controller cannot establish its AR, so the device remains served by only one controller. Check the GSDML file before selecting devices.
- **Split-brain situation:** both controllers become primary after a sync link failure. Use redundant sync paths and follow vendor guidance.
- **Different project versions on the two controllers:** module configurations then differ, and AR establishment or switchover fails.
- **Ignoring the sync link as a single point of failure.**
- **Treating Shared Device as redundancy:** Shared Device divides submodules between controllers and provides no failover.
- **Not testing switchover under load:** timing measured at idle may differ from timing with full cyclic and acyclic traffic.

### Conclusion

PROFINET system redundancy raises availability by letting two IO-Controllers serve the same IO-Devices. In S2 configurations both controllers hold established ARs to each device, and only the primary AR drives the outputs, which makes switchover fast because no new connection has to be built. The redundancy state is signalled through Data Status and AR properties, while the synchronisation of the controllers' application state is a vendor-specific function. A dependable design matches the redundancy model to the capabilities of controllers and devices, dimensions watchdogs above the switchover and media recovery times, protects the sync link and network paths, and validates the behaviour through switchover tests.

**Related Topics**

- S1, R1, and R2 redundancy models in detail
- Application Relationship properties and redundant AR types
- Data Status byte and Primary/Backup signalling
- Controller synchronisation links and split-brain prevention
- MRP, MRPD, PRP, and HSR media redundancy
- Shared Device and I-Device configurations
- Data hold factor and watchdog dimensioning
- High-availability system design and single-point-of-failure analysis
- Wireshark analysis of redundant ARs