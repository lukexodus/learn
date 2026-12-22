## High Level Architecture for Distributed Simulation


### Overview and Motivation

The **High Level Architecture (HLA)** is a general-purpose architecture for composing independently developed simulation applications into a single distributed simulation. Each application is called a **federate**, and the composed system is a **federation**. HLA originated in US Department of Defense modeling and simulation work in the mid-1990s, building on earlier efforts such as SIMNET, Distributed Interactive Simulation (DIS, IEEE 1278) and the Aggregate Level Simulation Protocol (ALSP). It was later standardized as **IEEE 1516** and adopted by NATO as **STANAG 4603**.

HLA does not prescribe what is simulated. It standardizes how simulators:

1. Describe the data they produce and consume (the **Object Model Template**).
2. Exchange that data (the **Interface Specification**).
3. Behave to remain interoperable (the **HLA Rules**).

**Why it matters for Cyber-Physical Systems (CPS) and Industry 4.0**

A CPS model usually spans several domains: continuous physics, discrete-event logistics, control software, communication networks, and enterprise systems. These are typically built in different tools with different time semantics. HLA offers a vendor-neutral way to couple them, with explicit support for time synchronization, dynamic membership, data filtering, and ownership handover between simulated and real components.

**Key Points**

- HLA separates **simulation logic** (in federates) from **data exchange and synchronization** (in the Runtime Infrastructure, RTI).
- Interoperability is achieved by agreeing on a **Federation Object Model (FOM)**, not by agreeing on internal model structure.
- HLA is a *distributed simulation* standard. It differs from tool-exchange standards (such as the Functional Mock-up Interface) in that it supports peer-to-peer federations with dynamic joins/resigns and several time-management strategies.

### Standards Family

| Standard | Content |
| --- | --- |
| IEEE 1516 | HLA Framework and Rules |
| IEEE 1516.1 | Federate Interface Specification (the RTI API and services) |
| IEEE 1516.2 | Object Model Template (OMT) specification and XML Data Interchange Format (DIF) |
| IEEE 1730 (DSEEP) | Distributed Simulation Engineering and Execution Process, which succeeded the earlier FEDEP (IEEE 1516.3) |
| IEEE 1516.4 | Recommended Practice for VV&A of a Federation |

**Versions**

- **HLA 1.3** (1998): the first widely deployed version.
- **IEEE 1516-2000**: formal standardization, with a revised API.
- **IEEE 1516-2010 ("HLA Evolved")**: modular FOMs, a standardized XML DIF, dynamic link compatibility (standardized C++ and Java APIs), fault tolerance (connection-loss handling), a Web Services API, and smart update-rate reduction.

A further revision of the IEEE 1516 family has been under development; check IEEE or SISO for the current edition [Unverified]. The rest of this article uses IEEE 1516-2010 terminology.

### Core Concepts

| Term | Definition |
| --- | --- |
| **Federate** | Any application (simulation, hardware-in-the-loop rig, visualizer, data logger, gateway) that interacts with the RTI |
| **Federation** | A named set of federates plus a common FOM and an RTI |
| **Federation execution** | One runtime instance of a federation on an RTI, identified by a federation name |
| **RTI** | Runtime Infrastructure, the middleware that implements the Interface Specification services |
| **FOM** | Federation Object Model, the shared vocabulary (object classes, interaction classes, datatypes) for one federation |
| **SOM** | Simulation Object Model, the description of the capabilities one federate offers (what it can publish and subscribe to) |
| **MOM** | Management Object Model, a predefined part of every FOM for observing and controlling the federation itself |
| **Object class / instance** | Persistent entities with attributes (for example, a `Conveyor` with `BeltSpeed`) |
| **Interaction class** | Transient, event-like exchanges with parameters (for example, a `JobRequest`) |
| **Federate Ambassador** | Callback interface implemented by the federate, through which the RTI delivers data and notifications |
| **RTI Ambassador** | Service interface exposed by the RTI, which the federate calls |

### Architecture

(svg_diagram) The diagram below shows the logical structure of an HLA federation for a smart-factory scenario.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>HLA Federation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">HLA Federation Architecture (svg_diagram)</text>
<rect x="20" y="45" width="150" height="75" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="95" y="75" text-anchor="middle" font-weight="bold">Plant Physics</text>
<text x="95" y="95" text-anchor="middle">(FMU wrapper)</text>
<rect x="210" y="45" width="150" height="75" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="285" y="75" text-anchor="middle" font-weight="bold">PLC / HIL Rig</text>
<text x="285" y="95" text-anchor="middle">(real-time paced)</text>
<rect x="400" y="45" width="150" height="75" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="475" y="75" text-anchor="middle" font-weight="bold">Network Simulator</text>
<text x="475" y="95" text-anchor="middle">(discrete-event)</text>
<rect x="590" y="45" width="150" height="75" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="665" y="75" text-anchor="middle" font-weight="bold">MES / Dashboard</text>
<text x="665" y="95" text-anchor="middle">(observer, logger)</text>
<rect x="20" y="130" width="150" height="40" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="95" y="155" text-anchor="middle">Federate Ambassador</text>
<rect x="210" y="130" width="150" height="40" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="285" y="155" text-anchor="middle">Federate Ambassador</text>
<rect x="400" y="130" width="150" height="40" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="475" y="155" text-anchor="middle">Federate Ambassador</text>
<rect x="590" y="130" width="150" height="40" rx="6" fill="#fff4dc" stroke="#b7791f" />
<text x="665" y="155" text-anchor="middle">Federate Ambassador</text>
<line x1="95" y1="170" x2="95" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowStart)" marker-end="url(#arrowEnd)" />
<line x1="285" y1="170" x2="285" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowStart)" marker-end="url(#arrowEnd)" />
<line x1="475" y1="170" x2="475" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowStart)" marker-end="url(#arrowEnd)" />
<line x1="665" y1="170" x2="665" y2="250" stroke="#333333" stroke-width="1.5" marker-start="url(#arrowStart)" marker-end="url(#arrowEnd)" />
<line x1="10" y1="210" x2="750" y2="210" stroke="#999999" stroke-dasharray="6,4" />
<text x="380" y="205" text-anchor="middle" font-style="italic" fill="#555555">HLA Interface Specification (RTI Ambassador calls down, Federate Ambassador callbacks up)</text>
<rect x="20" y="250" width="720" height="95" rx="8" fill="#e6f6ec" stroke="#2f855a" stroke-width="2" />
<text x="380" y="278" text-anchor="middle" font-weight="bold" font-size="15">Runtime Infrastructure (RTI)</text>
<text x="380" y="302" text-anchor="middle">Federation Mgmt | Declaration Mgmt | Object Mgmt | Ownership Mgmt</text>
<text x="380" y="322" text-anchor="middle">Time Mgmt | Data Distribution Mgmt | Support Services | MOM</text>
<rect x="20" y="365" width="720" height="45" rx="6" fill="#f3e8fb" stroke="#6b46c1" />
<text x="380" y="385" text-anchor="middle" font-weight="bold">FOM (OMT)</text>
<text x="380" y="402" text-anchor="middle">Object classes, interaction classes, datatypes, time representation, transport and order</text>
</svg>

**Architectural principles**

- Federates never communicate directly. All FOM data flows through the RTI.
- The RTI holds no simulation state. Object instance state lives in the federates.
- Each federate speaks to the RTI through the standard API and receives data through its Federate Ambassador callbacks.
- The RTI itself may be centralized, distributed, or a hybrid. The standard specifies the API and behavior, not the internal implementation.

### The HLA Rules

HLA defines ten rules, five for federations and five for federates. They are paraphrased here.

**Federation rules**

1. A federation must have a FOM documented according to the OMT.
2. All representation of simulated object instances must reside in the federates, not in the RTI.
3. All FOM data exchanged between joined federates must pass through the RTI.
4. Federates must interact with the RTI according to the HLA interface specification.
5. At any moment, an instance attribute may be owned by at most one joined federate.

**Federate rules**

6. Each federate must have a SOM documented according to the OMT.
7. Federates must be able to update or reflect instance attributes and send or receive interactions as their SOMs specify.
8. Federates must be able to transfer or accept attribute ownership dynamically, as specified in their SOMs.
9. Federates must be able to vary the conditions under which they provide attribute updates, as specified in their SOMs.
10. Federates must be able to manage local time so that they can coordinate data exchange with the rest of the federation.

### Object Model Template (OMT)

The OMT is a standardized set of tables that every FOM and SOM must use. Because the tables have a fixed structure, a tool can parse, compare, and merge object models mechanically.

| OMT component | Purpose |
| --- | --- |
| Model identification | Name, type (FOM or SOM), version, purpose, point of contact |
| Object class structure | Class hierarchy rooted at `HLAobjectRoot`, with publish/subscribe sharing |
| Interaction class structure | Hierarchy rooted at `HLAinteractionRoot` |
| Attribute table | Per attribute: datatype, update type and condition, ownership (divest/acquire), DDM dimensions, transportation, order |
| Parameter table | Parameters of each interaction class |
| Dimension table | Named ranges used for Data Distribution Management |
| Time representation | Data type for logical time and lookahead (for example, `HLAfloat64Time`) |
| User-supplied tag | Datatype of the optional tag attached to updates and interactions |
| Synchronization | Predefined synchronization point labels |
| Transportation types | Reliable or best-effort delivery |
| Switches | Default settings for the RTI's automatic behaviors |
| Datatype tables | Basic, simple, enumerated, array, fixed record, and variant record datatypes |

**Attribute properties that matter in CPS federations**

- **Transportation:** `HLAreliable` (TCP-like) versus `HLAbestEffort` (UDP-like). Use best-effort for high-rate sensor streams where the latest value supersedes older ones. Use reliable for commands and state transitions.
- **Order:** `Receive` order (delivered on arrival) versus `TimeStamp` order (delivered in timestamp sequence, subject to time management).
- **Update type and condition:** Static, Periodic, or Conditional. The condition is documentation for other federate developers, since the RTI does not enforce it.

**Example: abbreviated FOM module (IEEE 1516-2010 DIF)**

This snippet is abbreviated. A schema-valid file needs additional required elements such as `modificationDate`, `securityClassification`, `purpose`, `applicationDomain`, `description`, and `poc`.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<objectModel xmlns="http://standards.ieee.org/IEEE1516-2010"
             xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
  <modelIdentification>
    <name>SmartFactoryFOM</name>
    <type>FOM</type>
    <version>1.0</version>
  </modelIdentification>

  <objects>
    <objectClass>
      <name>HLAobjectRoot</name>
      <objectClass>
        <name>Conveyor</name>
        <sharing>PublishSubscribe</sharing>
        <attribute>
          <name>BeltSpeed</name>
          <dataType>HLAfloat64BE</dataType>
          <updateType>Conditional</updateType>
          <updateCondition>Change greater than 0.01 m/s</updateCondition>
          <ownership>DivestAcquire</ownership>
          <sharing>PublishSubscribe</sharing>
          <transportation>HLAreliable</transportation>
          <order>TimeStamp</order>
        </attribute>
        <attribute>
          <name>Load</name>
          <dataType>HLAfloat64BE</dataType>
          <updateType>Periodic</updateType>
          <updateCondition>Every control cycle</updateCondition>
          <ownership>DivestAcquire</ownership>
          <sharing>PublishSubscribe</sharing>
          <transportation>HLAbestEffort</transportation>
          <order>Receive</order>
        </attribute>
      </objectClass>
    </objectClass>
  </objects>

  <interactions>
    <interactionClass>
      <name>HLAinteractionRoot</name>
      <interactionClass>
        <name>FaultInjection</name>
        <sharing>PublishSubscribe</sharing>
        <transportation>HLAreliable</transportation>
        <order>TimeStamp</order>
        <parameter>
          <name>TargetId</name>
          <dataType>HLAunicodeString</dataType>
        </parameter>
        <parameter>
          <name>FaultCode</name>
          <dataType>HLAinteger32BE</dataType>
        </parameter>
      </interactionClass>
    </interactionClass>
  </interactions>
</objectModel>
```

### Interface Specification: Service Groups

IEEE 1516.1 organizes RTI services into seven groups.

| Service group | Responsibility | Representative services |
| --- | --- | --- |
| **Federation Management** | Create, join, resign, and destroy federation executions; synchronization points; save and restore | `createFederationExecution`, `joinFederationExecution`, `registerFederationSynchronizationPoint`, `requestFederationSave` |
| **Declaration Management** | Declare what each federate publishes and subscribes to | `publishObjectClassAttributes`, `subscribeObjectClassAttributes`, `publishInteractionClass`, `subscribeInteractionClass` |
| **Object Management** | Register, update, discover, and delete object instances; send interactions | `registerObjectInstance`, `updateAttributeValues`, `sendInteraction`, `deleteObjectInstance` |
| **Ownership Management** | Transfer attribute ownership between federates | `unconditionalAttributeOwnershipDivestiture`, `attributeOwnershipAcquisition`, `negotiatedAttributeOwnershipDivestiture` |
| **Time Management** | Coordinate logical time and ordering | `enableTimeRegulation`, `enableTimeConstrained`, `timeAdvanceRequest`, `nextMessageRequest` |
| **Data Distribution Management (DDM)** | Value-based filtering of data using regions in named dimensions | `createRegion`, `commitRegionModifications`, `subscribeObjectClassAttributesWithRegions` |
| **Support Services** | Name and handle lookups, switches, callback evocation | `getObjectClassHandle`, `evokeCallback`, `evokeMultipleCallbacks`, `enableCallbacks` |

**Callback models.** In `HLA_EVOKED` mode, callbacks are delivered only when the federate calls an evoke service, which is simpler to reason about and thread-safe. In `HLA_IMMEDIATE` mode, the RTI may invoke callbacks on its own threads, which requires explicit synchronization in the federate.

**Federation lifecycle**

```mermaid
sequenceDiagram
    participant A as Federate A Plant
    participant R as RTI
    participant B as Federate B Controller
    A->>R: connect
    A->>R: createFederationExecution with FOM
    A->>R: joinFederationExecution
    B->>R: connect
    B->>R: joinFederationExecution
    A->>R: publishObjectClassAttributes Conveyor
    B->>R: subscribeObjectClassAttributes Conveyor
    A->>R: registerObjectInstance Conveyor-1
    R-->>B: discoverObjectInstance Conveyor-1
    A->>R: enableTimeRegulation and enableTimeConstrained
    B->>R: enableTimeRegulation and enableTimeConstrained
    loop Every time step
        A->>R: updateAttributeValues with timestamp
        R-->>B: reflectAttributeValues
        A->>R: timeAdvanceRequest
        B->>R: timeAdvanceRequest
        R-->>A: timeAdvanceGrant
        R-->>B: timeAdvanceGrant
    end
    A->>R: resignFederationExecution
    B->>R: resignFederationExecution
    A->>R: destroyFederationExecution
```

### Time Management

Time management is the most distinctive part of HLA. It lets federates with different internal time semantics produce a consistent, causally ordered federation-wide result.

**Refresher: logical time.** *Logical time* (also called federation time) is a simulation-time axis shared by the federation. It is separate from wall-clock time. A federate's logical time advances only when the RTI grants it.

**Roles**

- A **time-regulating** federate sends timestamped (TSO) messages and constrains how far others may advance.
- A **time-constrained** federate receives TSO messages in order and may advance only as far as the RTI proves safe.
- A federate can be both, either, or neither. A pure observer, for example, can be constrained only. A real-time hardware rig can be neither and exchange only receive-order data.

**Lookahead.** A time-regulating federate at logical time $t$ with lookahead $L > 0$ promises that every TSO message it sends will carry a timestamp of at least $t + L$. Lookahead is what makes conservative synchronization possible. In CPS models it usually maps to a physical delay: a sensor sampling period, an actuator latency, or a network propagation delay.

**Safe advance bound.** The RTI computes, for each constrained federate $i$, the **Greatest Available Logical Time (GALT)**. It is derived from the **Lower Bound on Time Stamp (LBTS)**, the earliest timestamp any other regulating federate (or message still in transit) could still produce:

$$\text{GALT}_i = \min_{j \in R,\; j \neq i} \left( \hat{t}_j + L_j \right)$$

Here $R$ is the set of time-regulating federates, $L_j$ is the lookahead of federate $j$, and $\hat{t}_j$ is federate $j$'s current logical time, or its pending requested time when a Time Advance Request is outstanding. Messages still in transit are also accounted for. The exact treatment of pending requests, Next Message Requests, and in-transit messages is defined in IEEE 1516.1; consult it and your RTI documentation, because edge-case behavior can vary by RTI.

**Time advancement services**

| Service | Behavior |
| --- | --- |
| `timeAdvanceRequest(T)` | Request a grant to $T$. Per the standard's semantics, all TSO messages with timestamps up to and including $T$ are delivered before the grant, which requires $T < \text{GALT}$ |
| `timeAdvanceRequestAvailable(T)` | Like TAR, but the grant may be issued when $T \le \text{GALT}$, which allows zero-lookahead operation; TSO messages with timestamp $T$ may still arrive after the grant |
| `nextMessageRequest(T)` | Grant to the timestamp of the next TSO message if it is no later than $T$, otherwise to $T$ (event-driven style) |
| `nextMessageRequestAvailable(T)` | Available-variant of NMR |
| `flushQueueRequest(T)` | Deliver all queued messages without waiting for safety; supports optimistic strategies |

**Supported synchronization styles**

- **Time-stepped:** every federate advances with TAR in fixed increments. This is the most common style for CPS co-simulation.
- **Event-driven:** federates use NMR so that time jumps from event to event.
- **Optimistic:** federates process events speculatively and rely on message retraction (`retract`) and rollback. This is an advanced and rarely deployed option.
- **Mixed:** time-stepped and event-driven federates can coexist in one federation.

**Example: lockstep between a plant and a controller**

| Federate | Role | Lookahead $L$ | Step |
| --- | --- | --- | --- |
| Plant | regulating and constrained | 0.010 s | 0.010 s |
| Controller | regulating and constrained | 0.005 s | 0.010 s |

At $t = 0$, both issue `timeAdvanceRequest(0.010)`.

- For the Plant: $\text{GALT} = 0.010 + 0.005 = 0.015 > 0.010$, so the grant is issued.
- For the Controller: $\text{GALT} = 0.010 + 0.010 = 0.020 > 0.010$, so the grant is issued.

Both federates now sit at $t = 0.010$ and repeat. The positive lookahead ensures that the pending requests lift each other's bound, so neither federate stalls. With $L = 0$ and plain TAR, the strict inequality $T < \text{GALT}$ cannot be satisfied and the federate stalls. The "Available" variants exist for that case.

**Time-stepped control flow**

```mermaid
flowchart TD
    A[Start of step at logical time t] --> B[Process reflected data and interactions]
    B --> C[Advance local model by step dt]
    C --> D[updateAttributeValues with timestamp t + L or later]
    D --> E[timeAdvanceRequest for t + dt]
    E --> F{Grant received?}
    F -- No --> G[evokeMultipleCallbacks and wait]
    G --> F
    F -- Yes --> H[Set t to granted time]
    H --> I{End of run?}
    I -- No --> A
    I -- Yes --> J[resignFederationExecution]
```

**Key Points**

- A time-regulating federate that stops advancing stalls every constrained federate. One stuck federate can freeze the federation.
- Lookahead trades fidelity against parallelism. Larger lookahead allows more concurrent progress.
- Logical time does not guarantee real-time execution. Wall-clock pacing is the federate's responsibility.

### Example: Java Federate (IEEE 1516-2010 API)

This is a condensed publisher federate. API details, such as the factory-lookup mechanism and the supported time implementations, can vary by RTI vendor and version.

```java
import hla.rti1516e.*;
import hla.rti1516e.encoding.*;
import hla.rti1516e.exceptions.*;
import hla.rti1516e.time.*;
import java.io.File;
import java.net.URL;

public class PlantFederate extends NullFederateAmbassador {

    private RTIambassador rti;
    private EncoderFactory encoders;
    private HLAfloat64TimeFactory timeFactory;

    private ObjectClassHandle conveyorClass;
    private AttributeHandle beltSpeedHandle;
    private ObjectInstanceHandle conveyor;

    private volatile boolean regulating, constrained, granted;
    private volatile double logicalTime = 0.0;

    public void run() throws Exception {
        RtiFactory factory = RtiFactoryFactory.getRtiFactory();
        rti = factory.getRtiAmbassador();
        encoders = factory.getEncoderFactory();

        rti.connect(this, CallbackModel.HLA_EVOKED);

        try {
            rti.createFederationExecution("SmartFactory",
                new URL[]{ new File("SmartFactoryFOM.xml").toURI().toURL() });
        } catch (FederationExecutionAlreadyExists ignored) { }

        rti.joinFederationExecution("Plant", "PlantType", "SmartFactory");
        timeFactory = (HLAfloat64TimeFactory) rti.getTimeFactory();

        // Declaration Management
        conveyorClass   = rti.getObjectClassHandle("HLAobjectRoot.Conveyor");
        beltSpeedHandle = rti.getAttributeHandle(conveyorClass, "BeltSpeed");
        AttributeHandleSet attrs = rti.getAttributeHandleSetFactory().create();
        attrs.add(beltSpeedHandle);
        rti.publishObjectClassAttributes(conveyorClass, attrs);

        // Time Management setup
        rti.enableTimeConstrained();
        while (!constrained) rti.evokeMultipleCallbacks(0.1, 0.5);
        rti.enableTimeRegulation(timeFactory.makeInterval(0.01));
        while (!regulating) rti.evokeMultipleCallbacks(0.1, 0.5);

        conveyor = rti.registerObjectInstance(conveyorClass, "Conveyor-1");

        double step = 0.01;
        while (logicalTime < 10.0) {
            double speed = plantModelStep(step);   // user-defined physics

            AttributeHandleValueMap values =
                rti.getAttributeHandleValueMapFactory().create(1);
            values.put(beltSpeedHandle,
                encoders.createHLAfloat64BE(speed).toByteArray());

            // Timestamp must be >= current time + lookahead
            rti.updateAttributeValues(conveyor, values, new byte[0],
                timeFactory.makeTime(logicalTime + step));

            granted = false;
            rti.timeAdvanceRequest(timeFactory.makeTime(logicalTime + step));
            while (!granted) rti.evokeMultipleCallbacks(0.1, 0.5);
        }

        rti.resignFederationExecution(ResignAction.DELETE_OBJECTS);
        try { rti.destroyFederationExecution("SmartFactory"); }
        catch (FederatesCurrentlyJoined ignored) { }
        rti.disconnect();
    }

    private double plantModelStep(double dt) { return 0.5; /* placeholder */ }

    @Override public void timeConstrainedEnabled(LogicalTime t) {
        constrained = true; logicalTime = ((HLAfloat64Time) t).getValue();
    }
    @Override public void timeRegulationEnabled(LogicalTime t) {
        regulating = true; logicalTime = ((HLAfloat64Time) t).getValue();
    }
    @Override public void timeAdvanceGrant(LogicalTime t) {
        logicalTime = ((HLAfloat64Time) t).getValue(); granted = true;
    }
}
```

**Subscriber side.** A subscribing federate calls `subscribeObjectClassAttributes` and overrides the reflect callback:

```java
@Override
public void reflectAttributeValues(ObjectInstanceHandle obj,
        AttributeHandleValueMap attrs, byte[] tag,
        OrderType sentOrder, TransportationTypeHandle transport,
        LogicalTime time, OrderType receivedOrder,
        SupplementalReflectInfo info) {
    byte[] raw = attrs.get(beltSpeedHandle);
    if (raw != null) {
        HLAfloat64BE v = encoders.createHLAfloat64BE();
        try { v.decode(raw); measuredSpeed = v.getValue(); }
        catch (DecoderException e) { /* log and ignore */ }
    }
}
```

**Output** (illustrative console trace from the two-federate lockstep run)



```
[Plant]      joined federation SmartFactory
[Controller] discovered Conveyor-1
[Plant]      TAG t=0.010  speed=0.500
[Controller] reflect  t=0.010  BeltSpeed=0.500
[Controller] TAG t=0.010
```

### Ownership Management

Ownership Management lets the single owner of an instance attribute change at runtime (Rule 5 guarantees at most one owner at a time).

- **Push model:** the current owner divests, either unconditionally or through negotiated divestiture, and an interested federate acquires.
- **Pull model:** an interested federate requests acquisition, and the RTI asks the owner to release.

**CPS use cases**

- **Hardware-in-the-loop (HIL) switchover:** a simulated PLC owns `ValveCommand`, and ownership is later handed to a real PLC without changing any other federate.
- **Entity handover:** an AGV simulated by one federate in zone A is handed to another federate that models zone B.
- **Fault-tolerance experiments:** a standby federate acquires attributes when the primary resigns.

### Data Distribution Management (DDM)

**Declaration Management** filters by class: a federate receives updates for every instance of a subscribed class. **DDM** adds value-based filtering. Federates define **regions** (ranges within named **dimensions**) for their updates and subscriptions, and the RTI delivers data only where regions overlap.

Example: a factory federation defines a dimension `Zone` with range $[0, 100)$. A congestion-monitoring federate subscribes to `AGV` positions only for `Zone` $\in [20, 30)$, and the RTI never delivers positions outside that range. This reduces network and CPU load in large federations.

### Management Object Model (MOM)

The MOM is a predefined set of object and interaction classes that every federation implicitly includes. It is the standard way to introspect and control a running federation.

- `HLAmanager.HLAfederation` (an object class) exposes federation-level state, such as the list of joined federates.
- `HLAmanager.HLAfederate` (an object class) exposes per-federate state, such as counters and the federate's time.
- MOM interactions let a manager federate request reports, adjust RTI switches, and (where the RTI supports it) service-log traffic or resign a federate.

A management or monitoring federate that subscribes to MOM data is the usual basis for dashboards that track federation health.

### Federation Synchronization, Save and Restore

- **Synchronization points** are named barriers. A federate registers a point, every joined federate acknowledges it with `synchronizationPointAchieved`, and the RTI announces `federationSynchronized`. The conventional label `ReadyToRun` is used to hold all federates until each has finished initialization, which prevents late joiners from missing early updates.
- **Federation save and restore** coordinates a consistent snapshot at a chosen logical time. Each federate is responsible for serializing and restoring its own state.
- **Late joiners** obtain current values through `requestAttributeValueUpdate`, which triggers `provideAttributeValueUpdate` in the owning federate.

### Engineering Process: DSEEP

IEEE 1730 (DSEEP) defines a seven-step process for building a federation:

1. Define simulation environment objectives.
2. Perform conceptual analysis.
3. Design the simulation environment.
4. Develop the simulation environment (including the FOM, agreements, and federate modifications).
5. Integrate and test the simulation environment.
6. Execute the simulation.
7. Analyze data and evaluate results.

DSEEP is an overlay process, and the same steps apply whether the federation is HLA-based or uses another distributed-simulation architecture.

### Applying HLA to CPS and Industry 4.0

**Reference federation (digital-twin style)**

| Federate | Modeled domain | Typical time behavior |
| --- | --- | --- |
| Plant physics | Continuous dynamics, often an FMU wrapped by an adapter | Time-stepped, regulating and constrained |
| Controller software or soft-PLC | Discrete control logic | Time-stepped, regulating and constrained |
| Network simulator | Industrial Ethernet or wireless latency, loss | Event-driven (NMR), regulating and constrained |
| PLC/HIL rig | Physical controller hardware | Wall-clock paced, usually receive-order only |
| MES/ERP model | Production orders, scheduling | Event-driven |
| Dashboard / logger | Observation, data capture | Constrained only |

**Refresher: FMI and FMUs.** The Functional Mock-up Interface (FMI) is a standard for packaging a dynamic model as a **Functional Mock-up Unit (FMU)**. In co-simulation mode, a central **master algorithm** steps FMUs through communication intervals. HLA and FMI are complementary. A common pattern wraps one or more FMUs in an HLA federate, so the HLA federate acts as the FMI master for its local FMUs and the RTI coordinates between federates [Inference: this pattern is widely reported in the literature, but implementations differ].

**Design guidance**

- Map physical delays (actuation, sampling, network latency) to lookahead values. This both improves performance and models the real latency.
- Keep the FOM aligned with industrial information models such as OPC UA information models where practical, so that data semantics are reusable between simulation and the real plant [Inference].
- For HIL components, decide explicitly whether the rig is time-regulating. A wall-clock-paced federate cannot be slowed by the RTI, so it is typically excluded from time regulation and exchanges receive-order data.
- Use ownership transfer for switching between simulated and real components.
- Use synchronization points to coordinate initialization, fault-injection campaigns, and scenario restarts.

### HLA Compared with Related Approaches

| Aspect | HLA (IEEE 1516) | DIS (IEEE 1278.1) | FMI Co-Simulation | OPC UA / MQTT / DDS (runtime middleware) |
| --- | --- | --- | --- | --- |
| Purpose | Distributed simulation interoperability | Real-time entity-state exchange | Coupling model units under one master | Real-time data exchange between actual systems |
| Architecture | Federates through RTI | Broadcast PDUs, no RTI | Central master with FMUs | Pub/sub or client/server |
| Time management | Rich (conservative, optimistic, mixed) | Wall-clock only | Master-defined communication steps | Not a simulation time model |
| Data model | FOM/SOM via OMT | Fixed PDU set | Variables of FMUs | Information models or topics |
| Dynamic membership | Yes | Implicit | Typically static | Yes |
| Typical use | Large heterogeneous federations | Training and defense simulators | Engineering model integration | Production plants, digital-twin data feeds |

### RTI Implementations

| RTI | Notes |
| --- | --- |
| Portico | Open source, Java and C++ bindings, HLA 1.3 and IEEE 1516e support |
| CERTI | Open source, developed by ONERA, C++, historically strong in HLA 1.3 with partial 1516e support |
| OpenRTI | Open source C++ RTI (maintenance activity varies) |
| Pitch pRTI | Commercial, widely used in defense and industry |
| MAK RTI | Commercial, part of the MAK simulation product line |

Feature coverage, API conformance, and maintenance status change over time. Verify against each project's current documentation before committing [Unverified].

### Performance, Scalability, and Security

- **LBTS computation** requires global coordination, typically a distributed reduction. Its cost grows with the number of regulating federates and with message latency.
- **Message volume** is controlled with class-based subscription, DDM, conditional updates, and the update-rate reduction features of HLA Evolved.
- **Transport:** reliable delivery adds latency and head-of-line blocking. Best-effort suits high-rate telemetry where only the latest value matters.
- **Latency and jitter** depend on the RTI, network, and host load. HLA itself gives no hard real-time guarantee.
- **Security:** the standard does not define authentication or encryption. In Industry 4.0 deployments, protect RTI traffic with network-level controls such as VPNs, TLS tunnels, or segmentation consistent with a zone-and-conduit approach such as IEC 62443 [Inference: this is deployment guidance, not part of IEEE 1516].

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| A time-regulating federate stops advancing | Entire federation stalls | Use watchdogs, MOM monitoring, or resign stalled federates |
| Lookahead set too small or zero without Available services | Stalls or very slow progress | Choose lookahead from physical delay, or use `TARA`/`NMRA` |
| Timestamp below current time plus lookahead | RTI throws an exception | Always stamp at $t + L$ or later |
| Endianness or encoding mismatch | Corrupted values | Use the standard `HLA*BE` encoders for data types |
| Mixing `HLA_IMMEDIATE` callbacks with unsynchronized state | Race conditions | Prefer `HLA_EVOKED`, or guard shared state |
| FOM mismatch between federates | Declaration or lookup failures | Version FOM modules and validate them during integration (DSEEP step 5) |
| Late joiners missing state | Inconsistent initial conditions | Use `ReadyToRun` synchronization and attribute update requests |
| Treating logical time as wall-clock time | Wrong HIL pacing | Pace real-time federates explicitly |

**Conclusion**

HLA gives CPS and Industry 4.0 simulation projects a standardized middle layer for combining heterogeneous models: the FOM fixes shared semantics, the RTI mediates all data exchange, and Time Management preserves causality across federates with different time models. Its strengths are dynamic membership, filtering, ownership transfer, and mixed time-management styles. Its costs are the up-front effort of object-model design, the discipline needed around lookahead and time advancement, and the lack of built-in real-time guarantees and security.

**Related Topics**

- Distributed Simulation Engineering and Execution Process (DSEEP, IEEE 1730)
- Federation Object Model design and modular FOM composition
- Conservative and optimistic synchronization algorithms (Chandy-Misra-Bryant, Time Warp)
- Functional Mock-up Interface (FMI) co-simulation and HLA-FMI bridging
- Distributed Interactive Simulation (DIS) and the Test and Training Enabling Architecture (TENA)
- Hardware-in-the-loop and real-time co-simulation
- Digital twin federations
- Network co-simulation (for example, discrete-event network simulators coupled to physical models)
- RTI deployment, performance benchmarking, and secure federation operation