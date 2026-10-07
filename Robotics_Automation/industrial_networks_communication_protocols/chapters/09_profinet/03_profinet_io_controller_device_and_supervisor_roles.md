## PROFINET IO Controller, Device, and Supervisor Roles


### Overview

PROFINET IO assigns every network participant one or more **roles** that determine which communication services it initiates, which it answers, and which data it owns. Three roles are defined: the **IO-Controller**, the **IO-Device**, and the **IO-Supervisor**. Roles are logical, not physical. A single piece of hardware can hold several roles at once, and the same device can play different roles toward different partners. The role model is defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI).

**Key Points**

- The **IO-Controller** owns the automation program and establishes and drives the connection to its assigned IO-Devices.
- The **IO-Device** provides input data and consumes output data, and it answers the controller's connection requests.
- The **IO-Supervisor** is an engineering, commissioning, and diagnostics station that reaches devices for parameterisation and diagnosis, and does not run the process.
- Data exchange follows a **provider/consumer model**: each cyclic data stream has one provider and one consumer, and both directions are established within one Application Relationship.
- Connection establishment is always initiated by the controller or supervisor toward the device. A device never initiates an Application Relationship.

### Role Overview

| Role | Typical hardware | Main responsibilities | PROFIBUS analogue |
| --- | --- | --- | --- |
| **IO-Controller** | PLC, industrial PC with controller software | Runs the control program, opens ARs to devices, exchanges cyclic IO data, receives alarms, parameterises devices | Class 1 Master |
| **IO-Device** | Remote I/O, drive, valve terminal, sensor, encoder | Provides inputs, consumes outputs, raises alarms, holds device data and records | Slave |
| **IO-Supervisor** | Engineering PC, programming device, HMI, diagnostic tool | Commissioning, device naming, diagnostics, record read/write, topology inspection | Class 2 Master |

[Inference] The PROFIBUS analogues are conceptual. PROFINET differs in that connections are established by an explicit Application Relationship and data exchange is not polled.

```mermaid
flowchart TD
    SUP[IO-Supervisor: engineering, diagnostics] -->|DCP, RPC Read/Write, supervisor AR| DEV1[IO-Device 1]
    SUP -->|DCP, RPC Read/Write| DEV2[IO-Device 2]
    CTRL[IO-Controller: PLC program] -->|AR: IO CR, Alarm CR, Record Data| DEV1
    CTRL -->|AR: IO CR, Alarm CR, Record Data| DEV2
    SUP -.->|download configuration| CTRL
```

### IO-Controller

#### Responsibilities

The IO-Controller is the active party in an automation cell. Its functions include:

- **Configuration handling:** it holds the engineered configuration (which devices, which modules and submodules, which data lengths, which update times).
- **Device location:** it resolves each device by its **NameOfStation** using DCP, and assigns the IP address.
- **Connection establishment:** it opens one **Application Relationship (AR)** per device, containing one or more IO CRs, an Alarm CR, and a Record Data channel.
- **Parameterisation:** it writes parameter records to each submodule before cyclic exchange starts.
- **Cyclic exchange:** it provides output data and consumes input data at the agreed update time.
- **Alarm handling:** it receives alarms through the Alarm CR and acknowledges them.
- **Supervision:** it monitors the data hold (watchdog) time of each cyclic stream and reacts to lost frames or bad status.

#### Controller Data Model

For each connected device, the controller maintains:

| Item | Purpose |
| --- | --- |
| **AR UUID** | Identifies the Application Relationship |
| **Expected configuration** | Modules and submodules per API, slot, and subslot |
| **IO CR parameters** | Frame ID, send clock, reduction ratio, data hold factor, data length |
| **IOPS / IOCS state** | Validity of provided and consumed data per submodule |
| **Alarm state** | Pending and acknowledged alarms |

#### Connection Sequence from the Controller Side

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify (by NameOfStation)
    D-->>C: DCP Identify Response (MAC, vendor ID, device ID)
    C->>D: DCP Set (IP address, if not yet assigned)
    C->>D: RPC Connect Request (AR, IO CR, Alarm CR, expected submodules)
    D-->>C: RPC Connect Response (module diff block, if any)
    C->>D: RPC Write (parameter records)
    C->>D: RPC Control (Parameter End)
    D-->>C: RPC Control Response
    D->>C: RPC Control (Application Ready)
    C-->>D: RPC Control Response
    C-->>D: Cyclic output data (RT or IRT)
    D-->>C: Cyclic input data (RT or IRT)
```

#### Controller Behaviour on Faults

**Key Points**

- If no valid frame arrives within the data hold time, the controller marks the device's inputs as bad, raises a diagnosis, and typically tries to re-establish the AR.
- When the device reports a module difference, the controller decides according to its configuration whether to proceed, substitute, or fail the connection.
- Behaviour of the user program (for example freezing outputs, using substitute values, or stopping the CPU) is defined by the controller vendor and the engineering settings, and it varies between products.

### IO-Device

#### Responsibilities

The IO-Device is the passive party in connection establishment and the active provider of process data. Its functions include:

- **Identification:** it holds a unique **NameOfStation**, a MAC address, and a Vendor ID and Device ID.
- **Answering discovery:** it responds to DCP Identify and accepts DCP Set for name and IP parameters.
- **Neighbourhood detection:** it sends and receives LLDP frames and exposes peer data in its port submodules.
- **Accepting connections:** it accepts an AR from an authorised controller, checks the expected configuration against its real configuration, and reports differences.
- **Cyclic exchange:** it provides input data and consumes output data.
- **Alarms:** it raises diagnosis, process, plug, pull, and return-of-submodule alarms.
- **Record data:** it serves read and write requests for parameters, diagnosis, and identification records.
- **Safe state behaviour:** when the cyclic connection is lost, it moves its outputs to a defined substitute or fail-safe state.

#### Device Requirements by Feature

| Feature | Description |
| --- | --- |
| **DCP** | Mandatory; name and IP assignment and identification |
| **LLDP** | Mandatory in devices claiming Conformance Class B and above; neighbourhood data |
| **I&M0** | Mandatory identification record |
| **Alarm handling** | Diagnosis and other alarms through the Alarm CR |
| **Integrated switch** | Common; two or more ports allow line topologies |

[Unverified] The exact set of mandatory features per Conformance Class depends on the specification version and should be confirmed against the current PI documents.

#### Device Description

The device's structure and supported features are published in a **GSDML** file. Engineering tools read this file to offer modules, submodules, and parameters, and to check that the engineered configuration is valid for the device.

#### Device Behaviour on Connection Loss

If cyclic frames from the controller stop for longer than the data hold time, the device:

1. Detects the timeout on its consumer relationship.
2. Applies its configured behaviour to outputs (substitute value, last value hold, or zero) [Unverified] available options differ between devices.
3. Aborts the AR and returns to a state in which it can be reconnected.

### IO-Supervisor

#### Purpose

The IO-Supervisor is not part of the running control loop. It is a tool station that reaches the devices to commission, inspect, and diagnose them.

#### Typical Functions

| Function | Mechanism |
| --- | --- |
| **Find devices** | DCP Identify (multicast) returning names, MAC and IP addresses, and device identifiers |
| **Assign device name** | DCP Set with the NameOfStation |
| **Assign IP settings** | DCP Set of IP address, subnet mask, and gateway |
| **Reset to factory defaults** | DCP Reset communication parameters (support depends on the device) |
| **Signal a device (flash LED)** | DCP Signal, to physically locate a device |
| **Read diagnostics and I&M data** | RPC Read of standardised records |
| **Write parameters** | RPC Write to submodules |
| **Topology display and comparison** | LLDP and port submodule data, compared with the engineered topology |
| **Download configuration to controller** | Engineering protocol of the controller vendor (not standardised by PROFINET IO) |

#### Supervisor Access to Devices

A supervisor reads and writes device data through its own communication relationship. If a device already has an AR with a controller, the supervisor can usually be granted a **supervisor AR** in parallel for read access, depending on the device's capabilities.

[Unverified] The number of simultaneous ARs, including supervisor ARs, that a device accepts is device-specific and stated in its documentation and GSDML file.

**Example: Naming and Addressing a New Device**

```plaintext
1. Supervisor sends DCP Identify (all stations).
   Response: device with MAC 00:0E:8C:AA:BB:CC, no NameOfStation.
2. Supervisor sends DCP Set: NameOfStation = "io-station-01".
3. Supervisor sends DCP Set: IP 192.168.0.11, mask 255.255.255.0.
4. Controller later finds "io-station-01" by DCP Identify and opens its AR.
```

### Application Relationships and Communication Relationships

Roles interact through **Application Relationships (ARs)**. Inside an AR, several **Communication Relationships (CRs)** carry the actual traffic.

| AR type | Between | Purpose |
| --- | --- | --- |
| **IOCAR** | IO-Controller and IO-Device | Cyclic IO data, alarms, records |
| **IOSAR** | IO-Supervisor and IO-Device | Supervisor access (parameters, diagnosis) |
| **IOCAR with Shared Device or I-Device features** | Several controllers to one device, or controller to controller | Multi-controller access, see below |

| CR type | Function |
| --- | --- |
| **Input CR** | Cyclic data from device (provider) to controller (consumer) |
| **Output CR** | Cyclic data from controller (provider) to device (consumer) |
| **Alarm CR** | Acyclic alarm transport and acknowledgement |
| **Record Data** | Acyclic parameter and diagnosis access through DCE/RPC |

Each cyclic CR has its own provider, consumer, frame ID, and update cycle. Each direction carries status information: **IOPS** from the provider and **IOCS** from the consumer for each submodule.

### Provider/Consumer Timing

The update interval of a cyclic relationship is defined by the send clock and the reduction ratio:

$$T_{update} = \text{SendClockFactor} \cdot 31.25\ \mu s \cdot \text{ReductionRatio}$$

The consumer's watchdog is:

$$T_{watchdog} = \text{DataHoldFactor} \cdot T_{update}$$

**Example:** SendClockFactor $= 32$ gives a 1 ms send clock. With ReductionRatio $= 8$, $T_{update} = 8\ ms$. With DataHoldFactor $= 3$:

$$T_{watchdog} = 3 \cdot 8\ ms = 24\ ms$$

If three consecutive cycles are missed, the consumer declares a fault.

### Role Combinations

Roles are logical and can be combined or shared.

#### I-Device

An **I-Device** (intelligent device) is a controller that also presents itself as an IO-Device to a higher-level controller. It exchanges a defined data area with its superior controller while running its own subordinate IO network.

```mermaid
flowchart TD
    C1[Superior IO-Controller] -->|IO-Device role of I-Device| I[I-Device]
    I -->|IO-Controller role| D1[IO-Device A]
    I -->|IO-Controller role| D2[IO-Device B]
```

**Uses**

- Modular machine design, where each machine section has its own controller.
- Separating plant-level data exchange from local real-time control.
- Protecting know-how, since only the data interface is exposed.

#### Shared Device

A **Shared Device** allows several IO-Controllers to access different submodules of the same IO-Device. Each submodule is assigned to exactly one controller for output access, while the device keeps one AR per controller.

**Key Points**

- Typically used to split a single device between, for example, a standard controller and a safety controller.
- The device must explicitly support the feature, as declared in its GSDML file.
- [Unverified] Whether input data of a submodule may be shared read-only across several controllers depends on the device and the specification version.

#### Shared Input

A **Shared Input** allows more than one controller to read the same input submodule, while only one controller has write access to any output.

#### Controller and Supervisor in One Station

Engineering PCs often combine the IO-Supervisor role with a soft controller or a simulator. The software-defined roles in such systems remain separate at the protocol level.

### System Redundancy and Roles

In high-availability systems, two controllers can address one device.

| Model | Description |
| --- | --- |
| **S2 (single AR, redundant controllers)** | One AR active at a time between the device and the redundant controller pair [Unverified] naming and details vary between editions |
| **R1 / R2 (redundant ARs)** | Device keeps ARs to both controllers, with one primary and one backup that takes over on failure |

The device reports which AR is primary, and outputs follow the primary controller's data. Failover time depends on implementation and configuration.

### Roles and Conformance Classes

Conformance Classes define what each role must support.

| Class | Effect on roles |
| --- | --- |
| **CC-A** | Basic cyclic exchange, alarms, DCP, record data for controllers and devices |
| **CC-B** | Adds mandatory LLDP and SNMP support and topology-related features |
| **CC-C** | Adds IRT synchronisation for controllers and devices in synchronised domains |
| **CC-D** | Adds TSN-based transport [Unverified] exact requirements depend on specification version |

A controller of a given class can normally operate devices of the same or lower class, and it can use higher-class features only with devices that support them.

### Security Considerations by Role

- **Controller:** restrict who may download configurations and change the operating mode; protect access with authentication and network segmentation.
- **Device:** disable unused services, set access protection for parameters where the device offers it, and restrict which controllers may establish an AR.
- **Supervisor:** use dedicated engineering stations, restrict physical and remote access, and remove the station from production networks when not in use.

General practice is to segment the automation network into cells, filter traffic at cell boundaries, and follow defence-in-depth guidance such as IEC 62443. PI also defines Security Classes for PROFINET, whose definitions and availability depend on the specification version [Unverified].

### Worked Example: Small Production Cell

**System**

- One PLC (IO-Controller) with a Class 2 engineering PC (IO-Supervisor).
- Three IO-Devices: a remote I/O station, a drive, and a valve terminal.
- One safety controller sharing the remote I/O station as a Shared Device.

**Role assignment**

| Station | Role(s) | Notes |
| --- | --- | --- |
| PLC | IO-Controller | Three IOCARs, one to each device |
| Safety controller | IO-Controller | Own IOCAR to the shared I/O station, safety submodules only |
| Remote I/O | IO-Device | Shared Device: standard submodules to PLC, safety submodules to safety controller |
| Drive | IO-Device | Cyclic telegram plus acyclic parameter access |
| Valve terminal | IO-Device | Outputs from PLC |
| Engineering PC | IO-Supervisor | DCP naming, diagnostics, topology view |

**Commissioning workflow**

1. Supervisor discovers all devices with DCP Identify.
2. Supervisor assigns a unique NameOfStation to each device.
3. Engineering configuration is downloaded to the PLC and safety controller.
4. Each controller finds its devices by name, assigns IP addresses, and opens its ARs.
5. Each controller writes parameters and signals Parameter End.
6. Devices answer Application Ready, and cyclic exchange starts.
7. Supervisor verifies topology against the engineered layout and reads diagnostic records.

### Common Pitfalls

- **Name mismatch:** the NameOfStation stored in the device differs from the engineered name, so the controller cannot find the device.
- **Duplicate names or IP addresses** across devices or roles.
- **Unsupported role feature:** configuring Shared Device or system redundancy with a device that does not declare support in its GSDML file.
- **Supervisor interference:** a supervisor writing parameters to a device while a controller also parameterises it.
- **Ignoring IOPS/IOCS in the program:** processing input data without checking provider status.
- **Watchdog set too tight:** an aggressive data hold factor triggers spurious connection aborts on busy networks.
- **Assuming devices initiate communication:** unlike a polling master, the device only answers the controller's requests, except for alarms and its own cyclic provider frames within an established AR.

**Behaviour may vary** by product, firmware, and specification edition. Consult the device manual, GSDML file, and PI specifications.

### Conclusion

PROFINET IO separates concerns through three logical roles. The IO-Controller runs the process and drives connection establishment, cyclic exchange, and alarm handling. The IO-Device provides and consumes process data and serves identification, diagnosis, and parameter records. The IO-Supervisor gives engineers access for naming, diagnosis, and maintenance without joining the control loop. Application and Communication Relationships bind these roles together, and features such as I-Device, Shared Device, and system redundancy extend the basic model to modular machines and high-availability plants.

**Related Topics**

- DCP: device discovery, naming, and IP assignment
- Application Relationships and Communication Relationships in detail
- Shared Device, Shared Input, and I-Device configuration
- System redundancy models (S2, R1, R2)
- IOPS and IOCS handling in controller programs
- PROFINET alarms and diagnosis records
- GSDML declarations of role-related features
- PROFINET security concept and IEC 62443
- Engineering workflow: naming, configuration download, and topology comparison