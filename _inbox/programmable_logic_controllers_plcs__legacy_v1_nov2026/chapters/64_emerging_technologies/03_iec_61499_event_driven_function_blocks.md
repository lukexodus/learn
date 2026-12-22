## IEC 61499 Event Driven Function Blocks


### Overview

**IEC 61499** is an international standard that defines an architecture for distributed industrial process measurement and control systems (IPMCS). Its basic unit is the **function block (FB)**. An FB encapsulates data, algorithms, and a state machine behind an interface made of **events** and **data**. An FB runs only when an event arrives, so execution is event-driven. The standard also separates the *application* (a network of connected FBs) from the *system* (devices, resources, and networks), which makes it possible to distribute one application over many controllers.

IEC 61499-1 defines a generic architecture and guidelines for function blocks in distributed IPMCSs. It is presented as implementable reference models, textual syntax, and graphical representations, and the models are intended to be generic, domain independent, and extensible. One summary describes IEC 61499 as a standardized, open, event-driven distributed architecture in which function blocks are the units of encapsulation, reuse, deployment, and integration. [iec](https://webstore.iec.ch/en/publication/5506)[researchgate](https://www.researchgate.net/publication/352573102_New_Developments_in_the_IEC_61131-3_and_61499_Standards_for_Industry_40)

**Key Points**

- Execution is triggered by events. There is no mandatory global scan cycle, although periodic behavior can be created with timer event blocks.
- Function block types are reusable and platform-neutral. Instances are mapped to devices and resources at deployment time.
- The standard defines Basic, Composite, and Service Interface function blocks, plus adapters and subapplications.
- A textual exchange format allows tools from different vendors to share types, applications, and systems.
- Typical tools are Eclipse 4diac (open source) and commercial platforms. IEC 61131-3 programs and IEC 61499 applications often coexist.

### Background and Motivation

#### Limits of the Scan-Cycle Model

IEC 61131-3 programs are normally executed by a controller's cyclic scan: read inputs, solve logic, write outputs, repeat. This model is simple and predictable. It becomes awkward for large distributed systems, for software reuse across vendors, and for applications that must move between hardware platforms.

IEC 61499 was introduced in 2005 as an event-driven, component-oriented architecture, and its platform-neutral representation supports vendor-independent exchange and deployment of software components, which addresses portability and interoperability shortcomings of IEC 61131-3. Industrial adoption has been slower than the standard's alignment with Industry 4.0 requirements would suggest. [sciencedirect](https://www.sciencedirect.com/science/article/abs/pii/S0959152426001095)[sciencedirect](https://www.sciencedirect.com/science/article/abs/pii/S0959152426001095)

#### History and Parts of the Standard

| Part | Title | Notes |
| --- | --- | --- |
| IEC 61499-1 | Architecture | Core models and syntax. |
| IEC 61499-2 | Software tool requirements | Requirements for engineering tools and their handling of the library elements. |
| IEC 61499-3 | Tutorial information | Withdrawn as obsolete. |
| IEC 61499-4 | Rules for compliance profiles | Defines how implementations declare which features they support. |

The second edition of IEC 61499-1 was published on 7 November 2012 and replaced the 2005 first edition. Its technical changes concerned execution control, temporary variables, service sequences, the syntax for mapping FB instances, the syntax for segment types, function block types for interoperation with programmable controllers, and the READ and WRITE management commands. Part 3, the tutorial, was withdrawn. Sources disagree on the exact year of withdrawal (2007 or 2008). [iec](https://webstore.iec.ch/en/publication/5506)[handwiki](https://handwiki.org/wiki/IEC_61499)

A third edition has been discussed. A conference talk described improvements being considered for an upcoming third edition and issues to be addressed in compliance profiles. Check the IEC catalogue for the current published edition and status [Unverified]. For comparison, IEC 61131-3 reached its fourth edition in May 2025. [researchgate](https://www.researchgate.net/publication/352573102_New_Developments_in_the_IEC_61131-3_and_61499_Standards_for_Industry_40)[Wikipedia](https://en.wikipedia.org/wiki/IEC_61131-3)

### Core Concepts

| Concept | Description |
| --- | --- |
| Event | A named, instantaneous signal with no value. It triggers FB execution. |
| Data | Typed values (BOOL, INT, UINT, REAL, STRING, structures) carried on data connections. |
| WITH association | Links an event to the data variables that are sampled (inputs) or published (outputs) with it. |
| Function block type | A reusable definition of an interface and behavior. |
| Function block instance | A concrete use of a type, with its own internal state. |
| Basic FB (BFB) | Defines a state machine through an Execution Control Chart (ECC). |
| Composite FB (CFB) | Contains an internal network of other function blocks. |
| Service Interface FB (SIFB) | Gives access to specific hardware parts and to the platform. |
| Execution Control Chart (ECC) | A state machine with states, transitions (guarded by events and Boolean conditions), and actions. |
| Action | Within a state: an optional algorithm to run and an optional output event to emit. |
| Algorithm | Code that manipulates data. It is typically written in Structured Text, but the language is tool-defined. |
| Adapter | An interface type that bundles several events and data into a single plug and socket connection. |
| Subapplication | A reusable hierarchical grouping of FBs with its own interface. |
| Application | A network of FB instances and their connections. It is independent of hardware. |
| Device | A physical or virtual controller that hosts resources. |
| Resource | An execution container within a device. It runs a part of an application. |
| Segment | A communication network connecting devices. |
| System | Devices, segments, and applications together with the mapping of FBs to resources. |
| Management commands | Standard commands (CREATE, DELETE, START, STOP, KILL, QUERY, READ, WRITE) used to configure and control devices. [eclipse 4diac en +2](https://creators.spotify.com/pod/profile/eclipse-4diac-en) |

### Function Block Interface

The standard graphical convention places **event inputs** on the upper left and **event outputs** on the upper right. **Data inputs** are lower left and **data outputs** lower right. Vertical **WITH** lines show which data are associated with which event.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Basic Function Block Anatomy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="390" fill="#ffffff" stroke="#bdbdbd" />
<text x="380" y="30" font-size="16" font-weight="bold" text-anchor="middle" fill="#212121">Basic Function Block Anatomy (svg_diagram)</text>
<rect x="250" y="60" width="260" height="250" rx="4" fill="#f5f5f5" stroke="#37474f" stroke-width="2" />
<rect x="250" y="60" width="260" height="34" fill="#cfd8dc" stroke="#37474f" stroke-width="2" />
<text x="380" y="82" font-size="14" font-weight="bold" text-anchor="middle" fill="#263238">CTR_DEMO (Basic FB)</text>
<rect x="250" y="94" width="260" height="60" fill="#fff8e1" stroke="#37474f" />
<text x="380" y="120" font-size="12" font-weight="bold" text-anchor="middle" fill="#795548">Execution Control Chart (ECC)</text>
<text x="380" y="138" font-size="11" text-anchor="middle" fill="#212121">states, transitions, actions</text>
<rect x="250" y="154" width="260" height="156" fill="#e8f5e9" stroke="#37474f" />
<text x="380" y="222" font-size="12" font-weight="bold" text-anchor="middle" fill="#1b5e20">Algorithms</text>
<text x="380" y="240" font-size="11" text-anchor="middle" fill="#212121">CountUp, Reset</text>
<text x="380" y="266" font-size="12" font-weight="bold" text-anchor="middle" fill="#1b5e20">Internal variables</text>
<text x="380" y="284" font-size="11" text-anchor="middle" fill="#212121">retained between event executions</text>
<line x1="220" y1="112" x2="250" y2="112" stroke="#2e7d32" stroke-width="3" />
<text x="214" y="116" font-size="12" font-weight="bold" text-anchor="end" fill="#1b5e20">CU</text>
<line x1="220" y1="136" x2="250" y2="136" stroke="#2e7d32" stroke-width="3" />
<text x="214" y="140" font-size="12" font-weight="bold" text-anchor="end" fill="#1b5e20">R</text>
<line x1="510" y1="112" x2="540" y2="112" stroke="#2e7d32" stroke-width="3" />
<text x="546" y="116" font-size="12" font-weight="bold" fill="#1b5e20">CO</text>
<line x1="510" y1="136" x2="540" y2="136" stroke="#2e7d32" stroke-width="3" />
<text x="546" y="140" font-size="12" font-weight="bold" fill="#1b5e20">RO</text>
<line x1="220" y1="190" x2="250" y2="190" stroke="#1565c0" stroke-width="3" />
<text x="214" y="194" font-size="12" font-weight="bold" text-anchor="end" fill="#0d47a1">PV : UINT</text>
<line x1="510" y1="190" x2="540" y2="190" stroke="#1565c0" stroke-width="3" />
<text x="546" y="194" font-size="12" font-weight="bold" fill="#0d47a1">CV : UINT</text>
<line x1="510" y1="214" x2="540" y2="214" stroke="#1565c0" stroke-width="3" />
<text x="546" y="218" font-size="12" font-weight="bold" fill="#0d47a1">Q : BOOL</text>
<polyline points="250,112 262,112 262,190 250,190" fill="none" stroke="#37474f" stroke-width="1.5" />
<circle cx="262" cy="112" r="3" fill="#37474f" />
<circle cx="262" cy="190" r="3" fill="#37474f" />
<polyline points="510,112 498,112 498,214 510,214" fill="none" stroke="#37474f" stroke-width="1.5" />
<line x1="498" y1="190" x2="510" y2="190" stroke="#37474f" stroke-width="1.5" />
<circle cx="498" cy="112" r="3" fill="#37474f" />
<circle cx="498" cy="190" r="3" fill="#37474f" />
<circle cx="498" cy="214" r="3" fill="#37474f" />
<text x="20" y="116" font-size="11" fill="#455a64">Event inputs</text>
<text x="20" y="194" font-size="11" fill="#455a64">Data inputs</text>
<text x="640" y="116" font-size="11" fill="#455a64">Event outputs</text>
<text x="640" y="236" font-size="11" fill="#455a64">Data outputs</text>
<line x1="150" y1="344" x2="190" y2="344" stroke="#2e7d32" stroke-width="3" />
<text x="198" y="348" font-size="11" fill="#212121">Event</text>
<line x1="270" y1="344" x2="310" y2="344" stroke="#1565c0" stroke-width="3" />
<text x="318" y="348" font-size="11" fill="#212121">Data</text>
<line x1="380" y1="344" x2="420" y2="344" stroke="#37474f" stroke-width="1.5" />
<text x="428" y="348" font-size="11" fill="#212121">WITH association</text>
<text x="380" y="372" font-size="11" text-anchor="middle" fill="#455a64">WITH shown: CU-PV, CO-CV, CO-Q. RO-CV and RO-Q omitted for clarity.</text>
</svg>

**Key Points**

- The WITH association defines which data values are sampled when an input event arrives, and which data values are updated when an output event is emitted.
- Data inputs that are not associated with the triggering event are not guaranteed to be coherent with it. Rely only on WITH-associated data inside an algorithm [Inference].
- Interface names follow identifier rules from the standard and are case-insensitive in the textual syntax.

### Execution Model

#### Event-Driven Execution

When an event arrives at an FB input, the following typically occurs:

1. The runtime delivers the event to the FB instance.
2. Data inputs associated with that event through WITH are sampled.
3. The ECC evaluates transitions from the current state. A transition fires when its event condition and optional Boolean guard are satisfied.
4. On entering a state, its actions run. Each action can execute an algorithm and then emit an output event.
5. When an output event is emitted, the WITH-associated output data are updated and the event is passed to every connected input.
6. The ECC keeps evaluating transitions (normally one with the condition `1` returns it to the initial state) until it is stable.

```mermaid
sequenceDiagram
    participant Src as Event source
    participant Sched as Resource scheduler
    participant FB as Function block
    participant ECC as ECC
    participant ALG as Algorithm
    participant Next as Downstream FB
    Src->>Sched: Event CU occurs
    Sched->>FB: Deliver event CU
    FB->>FB: Sample data inputs associated by WITH
    FB->>ECC: Evaluate transitions
    ECC->>ALG: Enter state and run algorithm CountUp
    ALG-->>ECC: Algorithm complete
    ECC->>FB: Emit output event CO
    FB->>FB: Update output data associated with CO
    FB->>Sched: Queue event CO for connected inputs
    Sched->>Next: Deliver event CO
```

#### Scheduling and Semantics

The standard specifies the logical behavior of an FB. It leaves the scheduling function, which orders and dispatches events inside a resource, to the implementation. Runtimes therefore differ in details such as how simultaneous events are queued and whether event chains run to completion before the next external event is accepted. These differences are a known portability concern, and compliance profiles are a place where such issues are addressed. [researchgate](https://www.researchgate.net/publication/352573102_New_Developments_in_the_IEC_61131-3_and_61499_Standards_for_Industry_40)

Practical consequences:

- Do not depend on the order in which one output event reaches several connected inputs. Use the standard `E_SPLIT` block when order matters [Inference].
- Avoid event loops without a terminating condition. They can flood a resource.
- Keep algorithms short and bounded. A long algorithm delays every other event in the same resource.

#### Response Time and Load

For a chain of $n$ function blocks inside one resource, the time from the first event to the final output event is approximately:

$$T_{resp} = \sum_{i=1}^{n} \left( T_{sched,i} + T_{exec,i} \right)$$

For a distributed chain, add network and communication time for each hop:

$$T_{resp} = \sum_{i=1}^{n} \left( T_{sched,i} + T_{exec,i} \right) + \sum_{h} T_{net,h}$$

The processor load of a resource from event streams with rate $\lambda_j$ (events per second) and execution cost $C_j$ (seconds per event) is:

$$U = \sum_j \lambda_j C_j$$

**Example**

Four FBs each need $6\ \mu s$ of scheduling and $14\ \mu s$ of execution, so $T_{resp} = 4 \cdot 20\ \mu s = 80\ \mu s$. For event streams of 500 Hz at $40\ \mu s$, 100 Hz at $200\ \mu s$, and 10 Hz at $1\ ms$:

$$U = 500 \cdot 40\times10^{-6} + 100 \cdot 200\times10^{-6} + 10 \cdot 10^{-3} = 0.05$$

These figures are illustrative. Actual timing depends on the runtime, operating system, and hardware.

#### Comparison with a PLC Scan

In a cyclic PLC, the delay from an input change to the resulting output change is bounded by roughly one to two scan times plus I/O update time, whatever the logic does. In an event-driven runtime, the delay depends on how many FBs the event passes through and on what else is queued. Event-driven designs can react faster to individual events and consume no processor time when idle. They also make worst-case timing analysis a property of the event network and the scheduler, which must be examined deliberately.

### Function Block Kinds in Detail

#### Basic Function Blocks and the ECC

A basic FB has an interface, internal variables, algorithms, and an ECC. The ECC is the only element that decides when algorithms run. The following ECC belongs to the counter shown earlier.

```mermaid
stateDiagram-v2
    [*] --> START
    START --> S_CountUp : CU
    START --> S_Reset : R
    S_CountUp --> START : 1
    S_Reset --> START : 1
    note right of S_CountUp : Runs algorithm CountUp then emits event CO
    note right of S_Reset : Runs algorithm Reset then emits event RO
```

#### Composite Function Blocks

A composite FB wraps a network of FB instances behind an interface of its own. It has no ECC. Events entering the composite are routed internally to its component blocks. Composites support hierarchical design, such as a `Motor` composite built from start/stop logic, a fault timer, and a feedback monitor.

#### Service Interface Function Blocks

An SIFB is the boundary between FB logic and anything outside it: hardware I/O, communication stacks, files, operating system services, or IEC 61131-3 programs. Its behavior is described by **service sequences**, which show the order of input and output events. Many libraries follow a convention with initialization and request phases:

- `INIT` / `INITO`: set up the service and confirm.
- `REQ` / `CNF` for requester-style services (write, send), or `IND` for indication-style services (data arrived, input changed).
- `QI` / `QO` qualifiers and a `STATUS` output for error reporting.

The exact event and variable names are defined per block type, and the convention is common but not universal.

The second edition added function block types for interoperation with programmable controllers. These allow IEC 61499 logic to exchange events and data with IEC 61131-3 programs on the same controller. [iec](https://webstore.iec.ch/en/publication/5506)

#### Adapters

An adapter interface groups related events and data into a single plug-and-socket connection with defined directions. It reduces wiring clutter for protocols with many signals, such as a motor interface with start, stop, running, and fault signals, and supports interface-style polymorphism.

#### Standard Event Function Blocks

The standard defines a library of event-handling blocks.

| Block | Function |
| --- | --- |
| E_CYCLE | Generates periodic events at a configured interval. |
| E_DELAY | Delays an event by a configured time. |
| E_RESTART | Emits events on cold, warm, and stop transitions of a resource. |
| E_SPLIT | Duplicates one event into two sequenced output events. |
| E_MERGE | Merges two events into one output event. |
| E_SWITCH | Routes an event to one of two outputs depending on a Boolean input. |
| E_SELECT | Passes one of two event inputs depending on a Boolean input. |
| E_PERMIT | Passes an event only when a permission input is true. |
| E_SR | Set-reset event latch. |
| E_R_TRIG, E_F_TRIG | Edge-detection of Boolean data. |
| E_CTU | Event counter. |
| E_REND | Rendezvous (waits for two events). |
| E_TABLE, E_N_TABLE | Generates a sequence of timed events from a table. |

Implementations extend these. A May 2026 Eclipse 4diac update introduced new edge-detection and generic flip-flop blocks and modernized the timer block implementations. [eclipse](https://eclipse.dev/4diac/news/2026/page/4/)

### Distributed System Model

An IEC 61499 *system* separates three concerns:

1. The **application**: a network of FBs and connections that describes what the logic does.
2. The **system configuration**: devices, resources, and communication segments.
3. The **mapping**: which FB instances run in which resource.

```mermaid
flowchart TD
    APP["Application: FB network"]
    subgraph SYS["System"]
        subgraph D1["Device 1: PLC runtime"]
            R1["Resource A: part of the FB network"]
        end
        subgraph D2["Device 2: Edge controller"]
            R2["Resource B: part of the FB network"]
        end
    end
    APP -. "mapping" .-> R1
    APP -. "mapping" .-> R2
    R1 <-->|"segment: events and data"| R2
```

When a connection crosses a resource boundary, the tool inserts communication SIFBs (for example publish/subscribe or client/server blocks) that carry events and data over a network. The application designer does not rewrite the logic when a block moves to another device.

**Management commands** let tools and engineering systems control devices remotely. The second edition added the READ and WRITE commands to this set. A runtime exposes a management interface that accepts commands such as CREATE, START, and STOP to download and run an application. That interface is a powerful control channel, so restrict network access to it and consult the runtime's security documentation for the available protections. [iec](https://webstore.iec.ch/en/publication/5506)

### Relationship to IEC 61131-3

| Aspect | IEC 61131-3 | IEC 61499 |
| --- | --- | --- |
| Execution trigger | Cyclic scan or periodic tasks | Events |
| Main unit | Program, function block, function | Function block with event interface |
| Behavior description | Language code per POU | ECC state machine plus algorithms |
| Distribution | Typically one program per controller. Communication is added by libraries | Built in: application is separate from mapping |
| Portability | Source portable in principle, limited in practice by vendor libraries | Platform-neutral exchange format is part of the standard |
| Languages | LD, FBD, ST, SFC, IL (IL removed in the 4th edition, 2025) | FBD-like networks, ECC, and algorithms in tool-defined languages (often ST) |
| Typical strength | Mature, familiar, deterministic scan | Modularity, reuse, distribution |

The fourth edition of IEC 61131-3 (May 2025) removed a feature that had been deprecated in the third edition of 2013. Check the standard for the specifics of what changed. [Wikipedia](https://en.wikipedia.org/wiki/IEC_61131-3)

The two standards are complementary in practice. IEC 61499 can wrap a 61131-3 program as an SIFB, so legacy code can be kept inside a distributed architecture. The Open Process Automation Standard (O-PAS) uses both: it defines execution engines and reference function blocks for IEC 61131 and IEC 61499. [controlglobal](https://www.controlglobal.com/control/distributed-control/article/33038934/plug-and-play-products-testbeds-built-on-o-pas-foundation)

### Tools and Ecosystem

#### Eclipse 4diac

Eclipse 4diac is an open source infrastructure for IPMCSs based on IEC 61499. It includes 4diac IDE (the engineering tool), 4diac FORTE (a portable, real-time capable runtime), 4diac LIB (libraries), and 4diac SYS (sample applications). [eclipse](https://projects.eclipse.org/projects/iot.4diac/governance)

Recent developments:

- 4diac 3.0 added an interpreter for IEC 61131-3 Structured Text, so function blocks can be tested and debugged inside the IDE. [spotify](https://creators.spotify.com/pod/profile/eclipse-4diac-en)
- Release 3.1 (April 2026) modularized the IEC 61131-3 function library in FORTE, improved memory behavior, and refined OPC UA alarm handling and namespace management. [eclipse](https://newsroom.eclipse.org/node/43777)
- Release 3.2 was announced in June 2026 as the third release under a three-month cadence. Another May 2026 update introduced OpenFB, a Python-based IEC 61499 runtime for 4diac IDE. [eclipse](https://eclipse.dev/4diac/news/2026/page/4/)
- Release 3.2 modernized the ECC editor and added visual cues for mapped function blocks in the IDE. [eclipse](https://eclipse.dev/4diac/new-and-noteworthy/3.2/)

#### Commercial and Industrial Uses

Schneider Electric's EcoStruxure Automation Expert is a commercial platform based on IEC 61499 (verify current product details with the vendor). A Schneider Electric white paper presents IEC 61499 as a foundation for application portability that supports IT/OT convergence, hardware-independent software reuse, and faster engineering. [se](https://www.se.com/ww/en/download/document/998-21041914/)

#### Research Maturity

A scoping review of 373 articles from 2018 to 2025 found that the standard has evolved from a subject of theoretical debate into an enabler of cyber-physical systems. [sciencedirect](https://www.sciencedirect.com/science/article/abs/pii/S0959152426001095)

### Practical Examples

#### A Counter as a Basic Function Block Type

The following listing follows the XML exchange format used by 4diac (`.fbt`). Attribute details, identification strings, and graphical coordinates vary between tools and versions, so treat this as a reference sketch and compare it with a type created in your own tool.

**Example**

```xml
<?xml version="1.0" encoding="UTF-8"?>
<FBType Name="CTR_DEMO" Comment="Up counter with preset">
  <Identification Standard="61499-2" />
  <VersionInfo Organization="Example" Version="1.0" Author="Training" Date="2026-11-24" />
  <InterfaceList>
    <EventInputs>
      <Event Name="CU" Comment="Count up">
        <With Var="PV" />
      </Event>
      <Event Name="R" Comment="Reset" />
    </EventInputs>
    <EventOutputs>
      <Event Name="CO" Comment="Count changed">
        <With Var="CV" />
        <With Var="Q" />
      </Event>
      <Event Name="RO" Comment="Reset done">
        <With Var="CV" />
        <With Var="Q" />
      </Event>
    </EventOutputs>
    <InputVars>
      <VarDeclaration Name="PV" Type="UINT" Comment="Preset value" />
    </InputVars>
    <OutputVars>
      <VarDeclaration Name="CV" Type="UINT" Comment="Current value" />
      <VarDeclaration Name="Q" Type="BOOL" Comment="CV reached PV" />
    </OutputVars>
  </InterfaceList>
  <BasicFB>
    <ECC>
      <ECState Name="START" Comment="Initial state" x="300" y="200" />
      <ECState Name="S_CountUp" Comment="Increment" x="600" y="100">
        <ECAction Algorithm="CountUp" Output="CO" />
      </ECState>
      <ECState Name="S_Reset" Comment="Clear" x="600" y="320">
        <ECAction Algorithm="Reset" Output="RO" />
      </ECState>
      <ECTransition Source="START" Destination="S_CountUp" Condition="CU" x="450" y="130" />
      <ECTransition Source="START" Destination="S_Reset" Condition="R" x="450" y="270" />
      <ECTransition Source="S_CountUp" Destination="START" Condition="1" x="450" y="170" />
      <ECTransition Source="S_Reset" Destination="START" Condition="1" x="450" y="230" />
    </ECC>
    <Algorithm Name="CountUp" Comment="Saturating increment">
      <ST Text="IF CV &lt; 65535 THEN CV := CV + 1; END_IF;&#10;Q := CV &gt;= PV;" />
    </Algorithm>
    <Algorithm Name="Reset" Comment="Clear counter">
      <ST Text="CV := 0;&#10;Q := FALSE;" />
    </Algorithm>
  </BasicFB>
</FBType>
```

**Output**

The following event and data trace is the expected logical behavior for `PV = 3`:

| Step | Input Event | CV | Q | Output Event |
| --- | --- | --- | --- | --- |
| 1 | CU | 1 | FALSE | CO |
| 2 | CU | 2 | FALSE | CO |
| 3 | CU | 3 | TRUE | CO |
| 4 | CU | 4 | TRUE | CO |
| 5 | R | 0 | FALSE | RO |

#### An Application Network

The following network uses the counter to close a valve after a preset number of sensor pulses. Solid arrows are event connections and dashed arrows are data connections. The sensor, reset, and valve blocks are SIFBs from an I/O library. Their names and parameters depend on the platform.

```mermaid
flowchart LR
    S["SIFB: SensorIn"] -->|"IND event"| C["Basic FB: CTR_DEMO"]
    RB["SIFB: ResetButton"] -->|"IND event"| C
    C -->|"CO event"| SW["E_SWITCH"]
    C -.->|"Q data to G"| SW
    SW -->|"EO1 event"| V["SIFB: ValveOut"]
```

When `Q` becomes true, the `E_SWITCH` forwards the event from `CO` to the valve output block, which closes the valve. Because the logic is event-driven, the CPU does no work between sensor pulses.

#### Building and Running the FORTE Runtime

The following commands are an outline for a Linux host. Build options and command-line flags vary between releases, so check `forte -h` and the project's build documentation.

**Example**

```bash
git clone https://github.com/eclipse-4diac/4diac-forte.git
cd 4diac-forte
mkdir build && cd build
cmake .. -DFORTE_ARCHITECTURE=Posix -DCMAKE_BUILD_TYPE=Release
make -j"$(nproc)"

# Start the runtime and listen for the engineering tool on the management port
./src/forte -c 0.0.0.0:61499
```

The binary path can differ by version. Use `find . -name forte -type f` if `./src/forte` does not exist. In 4diac IDE, define a device whose address is `<host>:61499`, map FB instances to its resource, and use the deployment function to download and start the application. Never expose the management port to untrusted networks.

#### Containerized Runtime for Testing

**Example**

```dockerfile
FROM ubuntu:24.04 AS build
ARG FORTE_REF=main
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake git ca-certificates && rm -rf /var/lib/apt/lists/*
WORKDIR /src
RUN git clone https://github.com/eclipse-4diac/4diac-forte.git \
 && cd 4diac-forte && git checkout ${FORTE_REF} \
 && mkdir build && cd build \
 && cmake .. -DFORTE_ARCHITECTURE=Posix -DCMAKE_BUILD_TYPE=Release \
 && make -j"$(nproc)" \
 && cp "$(find . -name forte -type f -perm -u+x | head -n1)" /usr/local/bin/forte

FROM ubuntu:24.04
COPY --from=build /usr/local/bin/forte /usr/local/bin/forte
EXPOSE 61499
ENTRYPOINT ["forte", "-c", "0.0.0.0:61499"]
```

A containerized runtime is convenient for simulation, automated tests, and CI pipelines. Real-time control on production hardware requires attention to operating system scheduling, timer sources, and CPU isolation, none of which this container addresses.

### Design Patterns and Guidelines

| Pattern | Guidance |
| --- | --- |
| ECC as the control state machine | Keep one clear responsibility per basic FB. Prefer explicit states over flags in algorithms. |
| Composite for modularity | Package related FBs (for example a motor with its alarms) behind a small interface. |
| Adapters for protocols | Replace long lists of connections with one adapter plug and socket. |
| Hardware abstraction through SIFBs | Keep I/O access and communication in SIFBs so the logic remains portable. |
| Periodic tasks with E_CYCLE | Use timer events when periodic behavior is required, such as PID execution. |
| Explicit sequencing | Use `E_SPLIT`, `E_PERMIT`, and `E_REND` where the order of events matters. |
| Defensive event handling | Make algorithms idempotent where possible and bound every loop. |
| Naming and typing | Use clear event and data names and typed structures. Document units. |
| Layered applications | Separate application logic from mapping, and keep deployment concerns in the system configuration. |

### Testing, Debugging, and Lifecycle

- **Unit testing of types**: drive a single FB instance with events and check outputs against a service sequence. The standard's service sequences give a natural test specification.
- **Interpreter and replay debugging**: Recent 4diac updates improved interpreter and replay debugging in the IDE. [eclipse](https://eclipse.dev/4diac/news/2026/2026/eclipse-4diac-weekly-83/)
- **Simulation**: run the runtime on a development machine or in a container with simulated I/O SIFBs.
- **Version control**: IEC 61499 libraries and systems are stored as XML files and fit Git-based workflows. Use consistent type versions and dependency management. Release 3.1 of 4diac IDE put emphasis on library management and on evolving large IEC 61499 projects. [eclipse](https://newsroom.eclipse.org/node/43777)
- **Deployment**: automate downloads through management commands, and treat resource restarts and application upgrades as controlled changes.
- **Observability**: monitor event rates, resource utilization, and communication errors.

### Safety, Security, and Determinism

- **Functional safety**: IEC 61499 does not provide safety certification. Safety functions require certified safety controllers or certified safety runtimes, following IEC 61508 and the relevant machinery or process standards.
- **Security**: restrict management interfaces, encrypt and authenticate communication (for example OPC UA security), manage certificates, and follow IEC 62443 zone and conduit practice.
- **Determinism**: real-time behavior comes from the runtime, the operating system, and the hardware. Use real-time kernels, CPU isolation, fixed priorities, and bounded algorithms where timing matters.
- **Memory and resources**: embedded runtimes have limited memory. Plan the number of FB instances and event rates accordingly.

### Benefits, Limitations, and Adoption

**Benefits**

- Reuse of tested FB types across projects.
- Distribution and redeployment without rewriting logic.
- Natural fit for modular, reconfigurable, and software-defined architectures.
- Open exchange format and an open source toolchain.
- Event-driven execution uses CPU time only when something happens.

**Limitations**

- Timing analysis of event networks is harder than for fixed scan cycles, and tool and runtime support for it varies.
- Semantic differences between runtimes can limit practical portability, and compliance profiles do not remove them entirely.
- Fewer engineers are familiar with it than with IEC 61131-3, and fewer vendor libraries and PLC hardware platforms support it.
- Integration with existing 61131-3 code, HMIs, and diagnostic tools requires bridging.
- Industrial adoption has been slower than expected. [sciencedirect](https://www.sciencedirect.com/science/article/abs/pii/S0959152426001095)

### Common Pitfalls

- Treating an FB network as a scan-cycle program. Events do not run in a defined global order unless you build the order.
- Relying on data inputs that are not associated with the triggering event.
- Creating feedback loops without a termination condition.
- Placing long-running algorithms or blocking I/O inside a basic FB.
- Hard-coding hardware addresses in logic instead of SIFB parameters.
- Assuming that a type created in one tool imports and runs unchanged in another. Verify against the compliance profile.
- Leaving the runtime management port open to the plant network.

**Conclusion**

IEC 61499 replaces the scan-cycle model with an event-driven function block architecture designed for distribution, reuse, and portability. Its separation of application, system, and mapping lets the same logic run on different devices. Basic, composite, and service interface blocks provide a clean structure for state machines, modularity, and hardware access. The standard remains more specialized than IEC 61131-3, and portability depends on runtime semantics and compliance profiles. It is nevertheless central to open and software-defined automation, and mature open source tools such as Eclipse 4diac make it practical to learn and use.

**Related Topics**

- IEC 61131-3 programming languages and the fourth edition changes
- Eclipse 4diac IDE and FORTE runtime internals
- Execution Control Chart design and state machine modeling
- OPC UA integration and information models
- Open Process Automation Standard (O-PAS) and reference function blocks
- Virtual PLCs and software-defined automation
- Real-time Linux and scheduling for control runtimes
- IEC 61499 compliance profiles (IEC 61499-4)
- Service interface function block development for new hardware
- Modular and reconfigurable manufacturing systems

**Next Steps**

- Install Eclipse 4diac IDE and build the counter FB and the application network from this reference.
- Write a service sequence for a custom FB and turn it into automated tests.
- Run FORTE in a container and deploy the application through the management interface on an isolated network.
- Compare an equivalent control task in Structured Text on a PLC and as an IEC 61499 application, and measure response time under load.
- Review the compliance profile of your chosen runtime before planning a multi-vendor deployment.