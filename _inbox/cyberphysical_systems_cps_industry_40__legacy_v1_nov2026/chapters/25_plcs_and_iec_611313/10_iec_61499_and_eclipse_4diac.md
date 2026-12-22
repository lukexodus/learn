## IEC 61499 and Eclipse 4diac


### Overview

**IEC 61499** is an international standard that defines a reference architecture and a modeling language for **distributed industrial process, measurement, and control systems (IPMCS)**. Its central abstraction is the **function block (FB)**. In IEC 61499 an FB is an **event-driven** software component: it executes only when an input **event** arrives, it samples associated input **data**, and it emits output events and data when it finishes. Applications are drawn as networks of FBs and are then **mapped** onto networked devices after design. This separates *what the control application does* from *where it runs*.

IEC 61499 differs from the cyclic model of IEC 61131-3. A 61131-3 PLC repeatedly runs a **scan cycle**: it copies inputs into an input image, executes the program top to bottom, and copies the output image to the physical outputs. A 61499 runtime has no mandatory global scan. Execution is triggered by event chains, so a block that receives no event consumes no execution time.

**Eclipse 4diac** is the open-source implementation of this standard. The project started in 2007 to advance IEC 61499 for distributed IPMCS and to support research, and it is distributed under the Eclipse Public License 2.0. Its ecosystem consists of 4diac IDE for designing and configuring IEC 61499 applications, 4diac FORTE as a portable runtime, and 4diac FBE as a build environment. In Cyber-Physical Systems (CPS) and Industry 4.0 it serves as a vendor-neutral platform for software-defined automation, runtime reconfiguration, and hardware-independent control logic. [eclipse](https://projects.eclipse.org/node/8301)[jku](https://www.jku.at/lit-cyber-physical-systems-lab/news-events/detail/news/18-jahre-eine-platform-eclipse-4diac-und-eclipse-rcp-auf-der-ocx-2026/)

**Key Points**

- IEC 61499 models control software as **event-driven function blocks** composed into **distributed applications**, then mapped onto **devices and resources**.
- A function block has an **event interface**, a **data interface**, and an **internal behavior** (an Execution Control Chart plus algorithms, a composite network, or a service interface).
- The standard defines the **models and the engineering semantics**. The runtime scheduler, timing guarantees, and communication protocols are largely implementation-specific.
- Eclipse 4diac provides a graphical engineering tool (**4diac IDE**), a C++ runtime (**4diac FORTE**), and a build environment (**4diac FBE**).
- Vendor tools, edition coverage, and runtime behavior differ. Verify them against the specific tool and runtime documentation.

---

### Motivation: Why IEC 61499 Exists

| Limitation of centralized cyclic PLC design | IEC 61499 response |
| --- | --- |
| Program structure assumes one CPU and one scan | Application is **device-independent** and mapped after design |
| Inter-controller data exchange is configured separately (fieldbus mappings, handwritten messaging) | **Communication FBs** are placed in the application with explicit event and data semantics |
| Execution order is implicit in code position | Execution is triggered by **explicit event connections** |
| Reuse is by copying programs or POUs | **Composite FBs, subapplications, and adapters** encapsulate reusable behavior with explicit interfaces |
| Changing hardware often means rewriting logic | **Remapping** changes deployment without editing the application logic |
| Online reconfiguration is vendor-specific | A **management command set** (create, start, stop, delete FB instances) is part of the model |

IEC 61131-3 and IEC 61499 are complementary rather than competing in practice. IEC 61499 defines the architecture and composition, while an FB's internal algorithms are commonly written in a 61131-3 language such as Structured Text.

---

### Standard Structure and Editions

| Part | Content |
| --- | --- |
| **IEC 61499-1** | Architecture: reference models, FB types, execution model, management, and standard event FBs |
| **IEC 61499-2** | Software tool requirements: what an engineering tool must support |
| **IEC 61499-3** | Tutorial information (status differs between editions) [Unverified for current status] |
| **IEC 61499-4** | Rules for compliance profiles (portability, interoperability, configurability) |

The first edition appeared in the mid-2000s. The second edition (2012) clarified semantics and added constructs such as subapplications and adapters. A further revision has been in progress or recently published, and the exact edition, and which features a given tool supports, should be checked against the current standard [Unverified for edition status].

**Key Points**

- The standard defines **portability** (a package loads in different tools), **configurability** (devices and resources can be configured by any compliant tool), and **interoperability** (devices exchange data and events).
- A tool claiming "IEC 61499 support" may implement only a profile or an older edition, so check the compliance statement.

---

### Reference Models

#### System, Device, Resource, and Application

```mermaid
flowchart TD
    SYS[System: set of devices connected by networks] --> DEV1[Device 1: physical controller]
    SYS --> DEV2[Device 2: physical controller]
    SYS --> APP[Application: network of FBs, independent of devices]
    DEV1 --> RES11[Resource 1.1: independent execution unit]
    DEV1 --> RES12[Resource 1.2]
    DEV2 --> RES21[Resource 2.1]
    APP -. mapping .-> RES11
    APP -. mapping .-> RES21
    RES11 --> FBA[FB instances, scheduling function, event queue]
    RES21 --> FBB[FB instances, scheduling function, event queue]
    DEV1 <-->|network| DEV2
```

| Model element | Definition |
| --- | --- |
| **System** | A collection of interconnected devices and applications |
| **Device** | A physical controller with an interface to the network and, optionally, to the process (I/O). It contains one or more resources |
| **Resource** | A functional unit within a device that has independent control of its operation. It can be created, configured, started, and deleted without affecting other resources in the device |
| **Application** | A network of FBs (and subapplications) that solves a control task. It can be **distributed** across several resources and devices |
| **Mapping** | The assignment of FB instances from an application to resources. FB instances on different resources are connected across the network automatically by communication blocks |

When an application is split, the connections that cross a resource boundary are replaced at deployment time by **communication service interface FBs**. The logical application stays the same.

**Key Points**

- The **application** exists independently of the **device**. Design the logic first, then decide where it runs.
- A **resource** is the unit that is started and stopped, and it is the unit that executes event chains. In FORTE, one runtime instance typically hosts a device with one or more resources. Exact resource handling is implementation-specific.
- Remapping an FB to another resource changes which runtime executes it, so timing and communication latency change with it.

---

### Function Block Fundamentals

#### Interface: Events and Data

An IEC 61499 FB has two kinds of interface elements.

| Element | Role |
| --- | --- |
| **Event inputs** | Trigger the execution of the FB (for example `REQ`, `INIT`, `START`) |
| **Event outputs** | Signal completion or a state change to the connected FBs (for example `CNF`, `IND`, `EO`) |
| **Data inputs** | Values read when the FB executes |
| **Data outputs** | Values produced by the FB |
| **`WITH` associations** | Link data variables to events: an input `WITH` association states which data inputs are **sampled** when that event arrives, and an output `WITH` association states which data outputs are **valid** when that event is emitted |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>IEC 61499 Basic Function Block Structure (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">IEC 61499 Basic Function Block Structure (svg_diagram)</text>
<rect x="230" y="50" width="300" height="60" rx="6" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="380" y="75" text-anchor="middle" font-weight="bold">Execution Control Chart (ECC)</text>
<text x="380" y="95" text-anchor="middle" font-size="11">states, transitions, actions</text>
<rect x="230" y="110" width="300" height="170" rx="6" fill="#f5f7fa" stroke="#34495e" stroke-width="2" />
<text x="380" y="135" text-anchor="middle" font-weight="bold">Basic FB body</text>
<rect x="260" y="150" width="240" height="40" rx="4" fill="#aed6f1" stroke="#1b4f72" />
<text x="380" y="175" text-anchor="middle" font-size="11">Algorithm 1 (for example ST)</text>
<rect x="260" y="205" width="240" height="40" rx="4" fill="#aed6f1" stroke="#1b4f72" />
<text x="380" y="230" text-anchor="middle" font-size="11">Algorithm 2 and internal variables</text>
<rect x="60" y="130" width="90" height="30" rx="3" fill="#abebc6" stroke="#145a32" />
<text x="105" y="150" text-anchor="middle" font-size="11">REQ (event in)</text>
<rect x="60" y="170" width="90" height="30" rx="3" fill="#abebc6" stroke="#145a32" />
<text x="105" y="190" text-anchor="middle" font-size="11">INIT (event in)</text>
<rect x="610" y="130" width="90" height="30" rx="3" fill="#f5cba7" stroke="#6e2c00" />
<text x="655" y="150" text-anchor="middle" font-size="11">CNF (event out)</text>
<rect x="610" y="170" width="90" height="30" rx="3" fill="#f5cba7" stroke="#6e2c00" />
<text x="655" y="190" text-anchor="middle" font-size="11">INITO (event out)</text>
<line x1="150" y1="145" x2="230" y2="145" stroke="#145a32" stroke-width="2" />
<line x1="150" y1="185" x2="230" y2="185" stroke="#145a32" stroke-width="2" />
<line x1="530" y1="145" x2="610" y2="145" stroke="#6e2c00" stroke-width="2" />
<line x1="530" y1="185" x2="610" y2="185" stroke="#6e2c00" stroke-width="2" />
<rect x="60" y="230" width="90" height="30" rx="3" fill="#d6eaf8" stroke="#1b4f72" />
<text x="105" y="250" text-anchor="middle" font-size="11">PV : REAL (in)</text>
<rect x="60" y="270" width="90" height="30" rx="3" fill="#d6eaf8" stroke="#1b4f72" />
<text x="105" y="290" text-anchor="middle" font-size="11">SP : REAL (in)</text>
<rect x="610" y="230" width="90" height="30" rx="3" fill="#d6eaf8" stroke="#1b4f72" />
<text x="655" y="250" text-anchor="middle" font-size="11">OUT : BOOL</text>
<line x1="150" y1="245" x2="230" y2="245" stroke="#1b4f72" stroke-width="2" />
<line x1="150" y1="285" x2="230" y2="265" stroke="#1b4f72" stroke-width="2" />
<line x1="530" y1="245" x2="610" y2="245" stroke="#1b4f72" stroke-width="2" />
<text x="380" y="330" text-anchor="middle" font-size="11" fill="#555">Events (top, green and orange) trigger execution. Data (bottom, blue) is sampled and published according to WITH associations</text>
</svg>

By convention the graphical notation places event interfaces at the top and data interfaces at the bottom of the block, with inputs on the left and outputs on the right. Some tools draw the ECC as a separate header.

#### FB Types

| Type | Behavior | Typical use |
| --- | --- | --- |
| **Basic FB** | An **ECC** (state machine) triggers **algorithms** (for example ST) and output events | Equipment logic, controllers, small state machines |
| **Composite FB** | Internal **network of FBs** wired through the event and data interface. No ECC | Hierarchical encapsulation and reusable modules |
| **Service Interface FB (SIFB)** | Interface to something outside the FB model (hardware I/O, communication, OS, timers). Specified by **service sequence diagrams** | Sensors and actuators, `PUBLISH`/`SUBSCRIBE`, `CLIENT`/`SERVER`, console output |
| **Subapplication** | A network of FBs with its own interface that can be **distributed** across resources | Application-level structuring |
| **Adapter** | An interface type of bundled events and data (a *plug* and a *socket*) that connects two FBs in both directions with a single connection | Reduces wiring in complex interfaces (for example a command and status interface) |

Adapters, attributes, and subapplications arrived with the second edition. Their support and exact semantics vary between tools [Unverified for any given tool].

---

### Execution Model

#### Event-Driven Execution

1. An **event** arrives at an event input of an FB instance.
2. The resource's **scheduling function** selects the FB instance for execution.
3. The data inputs listed in the event's `WITH` association are **sampled**. The sampled values form a consistent snapshot for this execution.
4. For a basic FB, the **ECC** evaluates its transitions, then executes the **actions** of the entered state (running algorithms and emitting output events).
5. Output events are emitted. The `WITH`-associated data outputs are valid at that moment. The connected FBs receive the events and are scheduled in turn.

```mermaid
flowchart TD
    A[Event arrives at FB input] --> B[Scheduler selects FB instance in the resource]
    B --> C[Sample WITH-associated data inputs]
    C --> D[Evaluate ECC transitions]
    D --> E{Transition fires?}
    E -- Yes --> F[Enter new ECC state, run actions: algorithms, then emit output events]
    E -- No --> G[No action, execution ends]
    F --> H[Output events propagate to connected FB inputs]
    H --> A
```

**Key Points**

- Execution is **triggered by events**, and the **data of an input event is sampled at event arrival**. Data connections alone never trigger execution.
- Within a resource, execution of one FB instance is typically **run-to-completion**. Parallelism arises from multiple resources and devices.
- An **event chain** is the sequence of FB executions caused by one initial event.
- The standard does not prescribe one scheduling policy. How the resource orders pending events (queue discipline, threads, priorities) is **implementation-specific**.

#### Execution Control Chart (ECC)

An ECC is a state machine with:

- **States**: each has zero or more **actions** (an algorithm to run and an optional output event to emit).
- **Transitions**: each has an **event** condition and/or a **Boolean guard**, written `EventName & guard` or `1` for an unconditional transition.
- An **initial state**, commonly named `START`.

An ECC transition with condition `1` fires immediately after entering a state, so such states execute their actions and return in the same event chain.

#### Worked Example: Hysteresis Controller as a Basic FB

**Example**

Behavior: on each `REQ` event, compare the process value `PV` with the setpoint `SP` and a dead-band `DB`. Switch `OUT` on below `SP - DB` and off above `SP + DB`. Keep the previous value inside the band.

```mermaid
stateDiagram-v2
    [*] --> START
    START --> EVAL: REQ
    EVAL --> START: 1
    note right of EVAL
        Action: algorithm eval, emit CNF
    end note
```

Textual form of the algorithm (Structured Text):

```iecst
ALGORITHM eval IN ST:
IF PV < (SP - DB) THEN
    OUT := TRUE;
ELSIF PV > (SP + DB) THEN
    OUT := FALSE;
END_IF;
END_ALGORITHM
```

The same type in the XML-based type file format used by tools such as 4diac (element names follow the IEC 61499 DTD, and attributes such as graphical coordinates are tool-specific):

```xml
<FBType Name="HystCtl" Comment="Hysteresis on/off controller">
  <InterfaceList>
    <EventInputs>
      <Event Name="REQ" Type="Event">
        <With Var="PV"/>
        <With Var="SP"/>
        <With Var="DB"/>
      </Event>
    </EventInputs>
    <EventOutputs>
      <Event Name="CNF" Type="Event">
        <With Var="OUT"/>
      </Event>
    </EventOutputs>
    <InputVars>
      <VarDeclaration Name="PV" Type="REAL"/>
      <VarDeclaration Name="SP" Type="REAL"/>
      <VarDeclaration Name="DB" Type="REAL"/>
    </InputVars>
    <OutputVars>
      <VarDeclaration Name="OUT" Type="BOOL"/>
    </OutputVars>
  </InterfaceList>
  <BasicFB>
    <ECC>
      <ECState Name="START"/>
      <ECState Name="EVAL">
        <ECAction Algorithm="eval" Output="CNF"/>
      </ECState>
      <ECTransition Source="START" Destination="EVAL" Condition="REQ"/>
      <ECTransition Source="EVAL" Destination="START" Condition="1"/>
    </ECC>
    <Algorithm Name="eval">
      <ST Text="IF PV &lt; (SP - DB) THEN OUT := TRUE; ELSIF PV &gt; (SP + DB) THEN OUT := FALSE; END_IF;"/>
    </Algorithm>
  </BasicFB>
</FBType>
```

**Output**

1. `REQ` with `PV = 18.0`, `SP = 20.0`, `DB = 1.0`: `OUT` becomes TRUE (below 19.0), then `CNF` is emitted.
2. `REQ` with `PV = 20.0`: `OUT` keeps TRUE (inside the band 19.0 to 21.0), then `CNF` is emitted.
3. `REQ` with `PV = 22.0`: `OUT` becomes FALSE, then `CNF` is emitted.

**Conclusion**: the instance keeps `OUT` between executions because FB instance data persists. The hysteresis behavior depends on that persistence and on the `REQ` event rate, not on a scan cycle.

#### Standard Event Function Blocks

IEC 61499-1 defines a small library of event-handling FBs that appear in nearly every application.

| FB | Behavior |
| --- | --- |
| `E_CYCLE` | Generates periodic events with period `DT` after `START` and until `STOP` |
| `E_DELAY` | Delays an event by `DT` (cancelable with `STOP`) |
| `E_SPLIT` | Fans one event out to several event outputs (ordering of delivery is implementation-specific) |
| `E_MERGE` | Merges several events into one output event |
| `E_SWITCH` | Routes an event to one of two outputs depending on a Boolean `G` |
| `E_SR`, `E_RS` | Set-dominant and reset-dominant event latch |
| `E_PERMIT` | Passes an event only if a Boolean `PERMIT` is TRUE |
| `E_CTU` | Event-driven up-counter (`CU`, `R`, `PV`, `Q`, `CV`) |
| `E_R_TRIG`, `E_F_TRIG` | Event on rising and falling edge of a Boolean input |
| `E_RESTART` | Emits `COLD`, `WARM`, and `STOP` events at resource start and stop |
| `E_N_TABLE` | Generates a sequence of events with a delay table |

Names and pin sets follow the standard, and library implementations may add or omit blocks [Unverified for any given tool].

#### Execution Timing

For periodic activity, the `E_CYCLE` period $T_i$ plus the FB execution time $C_i$ determine the processor load. For a resource running $n$ periodic event chains:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

where $C_i$ is the worst-case execution time of chain $i$ (all FBs it triggers), and $T_i$ is its period. The load must stay below 1, and in practice with margin, to avoid event backlog. A margin of roughly 70 % is a common engineering heuristic [Inference: a rule of thumb, not a requirement of the standard].

For a distributed event chain crossing one network hop, end-to-end latency is approximately:

$$T_{e2e} \approx T_{src} + T_{net} + T_{queue} + T_{dst}$$

where $T_{src}$ and $T_{dst}$ are the chain execution times on the source and destination resources, $T_{net}$ is the network transmission and protocol delay, and $T_{queue}$ is waiting time in the destination event queue. Unlike a PLC scan cycle, no fixed upper bound is guaranteed by the standard. Real-time behavior depends on the runtime, OS, and network configuration.

**Key Points**

- Software timers such as `E_CYCLE` have a period uncertainty set by the runtime timer resolution and OS scheduling [Unverified for any given platform].
- A fan-out of one event to several FBs produces order-dependent behavior if the receivers interact. Make order explicit with sequencing (a chain through `CNF` events) rather than relying on `E_SPLIT` delivery order.

---

### IEC 61499 and IEC 61131-3 Compared

| Criterion | **IEC 61131-3** | **IEC 61499** |
| --- | --- | --- |
| **Execution trigger** | Cyclic scan or periodic tasks | **Events** |
| **Structure** | Programs, FBs, and functions within one controller configuration | **Application** (network of FBs) mapped to many devices |
| **FB invocation** | Called explicitly by the program, every scan | **Triggered** by input events, only when needed |
| **Data flow** | Variable access in shared memory | Data connections sampled by `WITH` at event arrival |
| **Distribution** | Vendor-specific communication blocks and configuration | Application distribution and communication mapping are part of the model |
| **Reconfiguration** | Vendor-specific online change | **Management commands** to create, start, stop, and delete FBs and connections |
| **Determinism** | Bounded by scan time and task configuration | Depends on the runtime scheduler (not prescribed) |
| **Typical algorithm language** | LD, FBD, ST, SFC | ST, mostly. Other languages by tool |
| **Ecosystem maturity** | Very large installed base and tool support | Smaller. Growing in research and in some vendor platforms |

**Key Points**

- The two can be combined: an IEC 61499 runtime can host FB algorithms written in a 61131-3 language, and a 61131-3 PLC can exchange data with an IEC 61499 device over OPC UA, MQTT, or a fieldbus.
- IEC 61499 raises the abstraction level (distribution and composition). It does not remove the need to design timing, interlocks, and fault behavior.

---

### Distributed Applications and Communication

When an FB network is mapped to two or more resources, a connection that crosses a resource boundary is realized with a pair of **communication SIFBs**.

| Pattern | SIFB pair | Use |
| --- | --- | --- |
| **Publish and subscribe** | `PUBLISH_n` and `SUBSCRIBE_n` (`n` is the number of data values) | One-to-many data distribution |
| **Client and server** | `CLIENT_n` and `SERVER_n` | Request and response with acknowledgement |

Typical interface pattern for a publisher: inputs `QI`, `ID`, `SD_1..SD_n`, event input `INIT` and `REQ`; outputs `QO`, `STATUS`, events `INITO` and `CNF`. The `ID` parameter is a **string that selects the communication layer and its address** (for example an IP address and port, an MQTT broker URL and topic, or an OPC UA endpoint). In 4diac FORTE the ID syntax depends on the compiled communication layers and the version, so check the runtime documentation [Unverified for syntax details].

**Example**

A temperature loop distributed across two devices:



```
Device "Sensor" (resource R1)             Device "Controller" (resource R2)
 E_CYCLE --> AIN_SIFB --> PUBLISH_1  ~~~> SUBSCRIBE_1 --> HystCtl --> DOUT_SIFB (heater)
   DT=T#500ms   (reads PV)  (ID: address A)   (ID: address A)   (SP, DB parameters)
```

**Output**

1. `E_CYCLE` emits an event every 500 ms on R1, and the analog-input SIFB reads the sensor.
2. `PUBLISH_1` sends the value through the configured communication layer, and the receiving `SUBSCRIBE_1` on R2 emits `IND` when data arrives.
3. `IND` triggers `HystCtl`, whose `CNF` event triggers the output SIFB that drives the heater.
4. The application logic (publisher to controller to actuator) is unchanged if both parts are later mapped onto one device. Only the communication blocks change, which the mapping step handles.

Latency and reliability are those of the chosen transport. Plain publish-subscribe over UDP can lose messages, and the application must tolerate loss (or use a transport with delivery guarantees).

---

### Device Management and Runtime Reconfiguration

The standard defines a **management function** inside each device that accepts commands to configure resources and FBs at runtime.

| Command | Effect |
| --- | --- |
| `CREATE` | Create an FB instance, an FB type, a connection, or a resource |
| `WRITE` | Set an input value or parameter (for example `ID` of a communication block) |
| `START` / `STOP` | Start or stop a resource or FB execution |
| `KILL` | Stop and set an FB or resource to a defined terminated state |
| `DELETE` | Remove an FB instance, connection, or resource |
| `RESET` | Return to the initial state |
| `QUERY` | Read the configuration state (FB lists, connections) |

Commands are exchanged as XML messages. Eclipse 4diac FORTE exposes this interface over TCP, with a commonly used default port of 61499 [Unverified for any given build]. A schematic request to create an FB instance looks like:

```xml
<Request ID="1" Action="CREATE">
  <FB Name="Blinker" Type="E_CYCLE"/>
</Request>
```

The device replies with a corresponding `<Response ID="1" .../>`. The 4diac IDE sends such sequences in its **deployment** step, which makes download an incremental configuration of a live runtime instead of a monolithic firmware update.

**Key Points**

- Deployment is **additive**: resources and FBs can be created and started while other resources continue to run.
- The management interface can change the control logic of a running device. Treat it as a privileged interface: restrict it by network segmentation and firewalls, and never expose it to untrusted networks [Inference: standard security practice, details of built-in protection vary by version and build].
- Reconfiguration at runtime changes control behavior and can cause transient states. Plan safe states and a controlled change procedure.

---

### Eclipse 4diac

#### Components

| Component | Role | Notes |
| --- | --- | --- |
| **4diac IDE** | Graphical engineering tool: system, application, FB type, and deployment editing | Built on the Eclipse platform (Eclipse RCP) |
| **4diac FORTE** | Portable runtime (C++) executing IEC 61499 devices and resources | Runs on desktop and embedded targets. Modules are selected at build time |
| **4diac FBE** | Build environment for producing runtime and FB artifacts | Check the project documentation for its current scope |

The IDE has grown from a research prototype in 2007 into an open-source toolchain, built on technologies such as the Eclipse Modeling Framework, GEF, Xtext, and the Eclipse Layout Kernel. [jku](https://www.jku.at/lit-cyber-physical-systems-lab/news-events/detail/news/18-jahre-eine-platform-eclipse-4diac-und-eclipse-rcp-auf-der-ocx-2026/)

#### Release Cadence

Releases 3.0 (December 2025) and 3.1 (March 2026) are listed on the project page. The 3.2 release was scheduled for June 10, 2026, and 3.3 was scheduled for September 9, 2026. I could not confirm from the sources found that 3.2 and 3.3 shipped on those dates, so check the downloads page for the current version [Unverified]. Version-specific behavior (for example UI features and library handling) should be checked against the release notes of the installed version. [Eclipse 4diac +2](https://projects.eclipse.org/node/8301)

#### Engineering Workflow

```mermaid
flowchart TD
    A[Create a 4diac system in the IDE] --> B[Add FB types: standard library, project library, or own types]
    B --> C[Build the application: place FBs, connect events and data, set parameters]
    C --> D[Define the system configuration: devices, resources, network segments]
    D --> E[Map FB instances to resources]
    E --> F[IDE inserts communication SIFBs for connections crossing resources]
    F --> G[Deploy: management commands create FBs and connections on each FORTE]
    G --> H[Run and monitor: watches, forced values, event tracing]
    H --> I[Adjust application or mapping and redeploy]
    I --> E
```

IDE editors and features commonly used in this workflow:

| Editor or feature | Purpose |
| --- | --- |
| **System explorer and navigator** | Project structure, libraries, systems, and types |
| **Application editor** | Graphical FB network (events and data) |
| **System configuration editor** | Devices, resources, network segments, parameters |
| **Mapping** | Assign FB instances to resources |
| **FB type editors** | Interface editor, ECC editor, algorithm editor (ST with syntax support), composite network editor |
| **Deployment perspective** | Select devices and download the configuration |
| **Monitoring and watches** | Observe data values and event counts in a running application |
| **Library management** | Manage libraries and their versions for a project (a unified project library wizard is described in the 3.2 release notes) |
| **Tracing support** | Event tracing, with traces from FORTE or manually triggered events described in the 3.2 notes, viewable with trace analysis tools |

#### Typical Build and Run of FORTE

FORTE is built with CMake. The exact option names change between versions, so treat the following as a schematic and follow the project documentation [Unverified for any given version].

```bash
git clone <4diac-forte repository URL>
cd forte && mkdir build && cd build
cmake .. -DFORTE_ARCHITECTURE=Posix -DFORTE_MODULE_CONVERT=ON   # select architecture and modules
make -j
./src/forte -p 61499                                           # start a device listening on the management port
```

Key build-time choices:

| Choice | Effect |
| --- | --- |
| **Architecture** | Target platform adaptation (POSIX, Windows, RTOS-based, bare metal variants) |
| **Modules** | Optional I/O, protocol, and utility FBs (for example OPC UA, MQTT, Modbus, GPIO, depending on version) |
| **Compile-time options** | Data type support, event queue sizes, logging, and similar [Unverified for any given version] |

Containerized deployment (a FORTE runtime inside a container, started with its management port reachable by the IDE) is common for development and edge scenarios. Container resource limits and OS scheduling affect timing [Inference: general container behavior].

#### First Application: Periodic Counter Output

**Example**

Goal: count timer events and print the count to the runtime console.

FB network:



```
E_RESTART.COLD --> E_CYCLE.START        (DT = T#1s)
E_CYCLE.EO     --> E_CTU.CU             (PV = 10)
E_CTU.CUO      --> OUT_ANY_CONSOLE.REQ  (LABEL = 'count', IN <-- E_CTU.CV)
```

Steps:

1. Create a system and an application in the IDE, then place `E_RESTART`, `E_CYCLE`, `E_CTU`, and `OUT_ANY_CONSOLE` from the standard library.
2. Set the `DT` input of `E_CYCLE` and the `PV` input of `E_CTU`, then connect events and the data connection `CV` to `IN`.
3. In the system configuration, add a device (a FORTE instance), then map all four FB instances to its resource.
4. Start FORTE, then deploy from the IDE.

**Output**: once per second the console prints a count that increases from 1. `E_CTU.Q` becomes TRUE when `CV` reaches `PV`. Block names, pin names, and the console block may differ slightly between library versions, so check the FB types in the installed library.

---

### Composition and Reuse

| Mechanism | Description | When to use |
| --- | --- | --- |
| **Composite FB** | A network of FBs with an external interface and no ECC | Hide internal structure, reuse an arrangement of blocks |
| **Subapplication** | A structured part of an application, with an interface. May be mapped across resources | Large applications organized into units |
| **Adapter** | Bidirectional interface type (a plug and a socket) | Bundle many event and data lines between two blocks |
| **FB type library** | Packaged FB types, data types, and adapter types | Share equipment modules across projects |
| **Attributes and comments** | Metadata on types and instances | Documentation and tool configuration |

**Example (adapter idea)**: a valve module can offer a `ValveCtl` adapter containing the command events (`OPEN`, `CLOSE`) and status events and data (`OPENED`, `CLOSED`, `FAULT`). A sequencer plugs into it with a single connection instead of six separate wires.

Guidelines:

- Use **composite FBs** for structure, and **basic FBs** for behavior that needs a state machine.
- Keep interfaces **small and stable**, and use structured data types where several values travel together.
- Prefer **explicit event sequencing** (output event of one block drives the next) to implicit dependencies on data availability.

---

### Design Patterns and Pitfalls in the Event Model

| Issue | Cause | Remedy |
| --- | --- | --- |
| FB never executes | No event reaches the event input (a data connection alone does not trigger) | Connect an event, and check the `WITH` associations |
| Stale data used | Data input not listed in the event's `WITH` association, or data changed after the event arrived | Associate every needed data input with the triggering event |
| Event storm or overload | Event loop without delay, high-frequency `E_CYCLE`, or feedback of `CNF` into `REQ` | Add rate limits (`E_DELAY`, `E_PERMIT`), size periods against $U$ |
| Order-dependent behavior | Fan-out of one event to several consumers that share data | Serialize through `CNF` chains, or merge in one FB |
| Missed initialization | Application relies on startup order | Use `E_RESTART` and `INIT` and `INITO` event handshakes for SIFBs |
| Lost messages between devices | Unreliable transport, no acknowledgement | Use acknowledged patterns (`CLIENT`/`SERVER`), sequence numbers, or a reliable transport |
| Behavior differs between runtimes | Scheduling and event-queue policy are implementation-specific | Test on the target runtime, and avoid reliance on undefined order |
| Algorithm output not updated | Algorithm does not assign the output in every branch | Assign outputs in all branches, or rely deliberately on instance persistence |
| Long algorithm stalls other FBs | Run-to-completion execution of loops and blocking calls | Keep algorithms short and bounded, and split work across events |
| ECC deadlock | State without an exiting transition, or a missing `1` transition | Review every state for an exit, and simulate |
| Deployment partly failed | Resource or FB creation error, or name clash | Inspect the deployment log, and redeploy from a clean state |
| Remapped application behaves differently | Different latency, jitter, or I/O update behavior | Re-validate timing after mapping changes |

**Debugging tools**: watch values in the IDE, event tracing, logging at the FORTE console, and forcing values (use with extreme caution, since forcing bypasses logic and can create hazards).

---

### Industry 4.0 Perspective

| Aspect | Contribution of IEC 61499 and 4diac |
| --- | --- |
| **Software-defined automation** | Control logic is independent of controller hardware and can be remapped to other devices |
| **Modular and reconfigurable production** | Management commands support adding, replacing, and reconfiguring functions at runtime |
| **Edge and container deployment** | A portable runtime can run on industrial PCs, single-board computers, and containers |
| **Interoperability** | Communication modules (for example OPC UA and MQTT, depending on the build) connect the control layer to information systems |
| **Research and prototyping** | An open platform for experiments in reconfiguration, multi-agent control, and digital twins |
| **Information-model alignment** | Mapping FB types and application structure to OPC UA information models is an active area [Speculation: maturity and standardization status vary] |

Design considerations:

- Treat **mapping, communication latency, and runtime scheduling** as part of the control design, not as an afterthought.
- Apply **IEC 62443** principles: network segmentation, authentication and encryption where the stack supports them, least privilege for management and write access.
- Do not use IEC 61499 runtimes for **personnel-safety functions** (emergency stop, light curtains, guard interlocks) unless the runtime and library are certified for that purpose. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).

#### Other IEC 61499 Tools and Runtimes

| Tool or runtime | Notes |
| --- | --- |
| **FBDK** (Function Block Development Kit) | Early reference-style tool from the standard's community |
| **nxtSTUDIO and EcoStruxure Automation Expert** | Commercial IEC 61499 engineering platforms [Unverified for current product naming and scope] |
| **ISaGRAF** | Established tool with IEC 61499 support in some versions [Unverified for current scope] |

Compatibility of FB libraries and exchange of projects across these tools is limited in practice. Differences in edition coverage, XML dialects, and runtime semantics should be expected [Unverified for any given pair of tools].

---

### Migration and Coexistence with IEC 61131-3

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Gateway coexistence** | IEC 61499 devices and 61131-3 PLCs exchange data over OPC UA, MQTT, or a fieldbus | Low risk, and a clear interface boundary |
| **Wrap legacy logic** | Existing logic remains in the PLC, while a 61499 application handles higher-level coordination | Keeps validated code, adds integration effort |
| **Port to FB types** | Reimplement equipment modules as basic or composite FBs with ST algorithms | Gains portability, needs revalidation |
| **Greenfield** | New machines are designed with 61499 from the start | Best fit for the model, limited by tool and staff experience |

**Translation notes**

- A 61131-3 function block called every scan becomes an IEC 61499 FB triggered by a periodic `E_CYCLE` event. The period replaces the scan time for that block.
- State that relied on the **scan order** must be replaced with explicit event sequencing.
- Timers and edge detection in 61131-3 become `E_DELAY`, `E_CYCLE`, `E_R_TRIG`, and `E_F_TRIG` blocks, or algorithm code. Timer semantics differ and need testing.
- Retentive data and restart behavior differ between runtimes, so define cold and warm start handling explicitly.

---

### Best Practices

- Design the **application first**, then map. Re-check timing and communication after each mapping change.
- Make every **event path explicit**, and keep `WITH` associations complete and correct.
- Keep **algorithms short, bounded, and non-blocking**. Move waiting into the event structure.
- Use **small basic FBs** with clear ECCs, and **composite FBs or subapplications** for structure.
- Handle **initialization** deliberately with `E_RESTART` and `INIT`/`INITO` handshakes.
- Size periodic load against the runtime's capacity using $U = \sum C_i / T_i$, with margin, and measure on the target.
- Choose communication patterns by **reliability needs** (acknowledged versus fire-and-forget), and define behavior on message loss.
- Define a **safe state** for every output and a defined behavior on communication or device failure.
- Restrict and monitor the **management interface**, and apply IEC 62443 practices.
- Keep FB libraries and projects in **version control**, pin library versions per project, and archive the IDE and runtime versions used.
- Test in **simulation or on a development runtime** before deployment to hardware, and re-test on the target runtime and OS.
- Do not implement **personnel-safety functions** in standard IEC 61499 logic.

**Key Points**

- IEC 61499 provides an **event-driven, distributable component model**, while IEC 61131-3 provides the cyclic, controller-centric programming model. Both are often used together.
- Correct designs depend on understanding **event triggering, `WITH` data sampling, the ECC, mapping, and communication semantics**.
- Eclipse 4diac (**IDE, FORTE, FBE**) gives a practical open-source path from design to deployment, with release-specific features documented in each release's notes.
- Timing, scheduling order, communication syntax, library contents, and edition coverage differ between tools and runtime versions. Behavior may vary by platform and version.

---

**Related Topics**

- IEC 61131-3 programming languages and the PLC scan cycle
- Function block design, libraries, and object-oriented PLC programming
- OPC UA information modeling and PubSub for control systems
- MQTT and industrial messaging patterns
- Software-defined automation and virtualized PLCs
- Containerized runtimes and orchestration at the edge
- Real-time operating systems and timing analysis for control software
- Digital twins and virtual commissioning
- Reconfigurable manufacturing systems and plug-and-produce
- Formal semantics and verification of event-driven function blocks
- PLCopen XML and cross-tool engineering data exchange
- Industrial cybersecurity (IEC 62443) for engineering and management interfaces
- Functional safety (IEC 61508, IEC 62061, ISO 13849)