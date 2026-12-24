## Redundancy and fault tolerance design


### Overview

Redundancy and fault tolerance design encompasses the engineering principles and architectural patterns used to ensure a system continues to perform its intended function—or fails in a defined, safe manner—despite the occurrence of component failures. This discipline underlies both safety-critical system design (where fault tolerance prevents hazardous failures) and high-availability system design (where fault tolerance minimizes downtime), and provides the architectural foundation referenced by functional safety frameworks such as IEC 61508, ISO 13849, and IEC 61511.

### Core Concepts: Faults, Errors, and Failures

| Term | Definition |
| --- | --- |
| Fault | The underlying defect or abnormal condition (e.g., a broken wire, a software bug, a worn bearing) |
| Error | A deviation from correct system state caused by a fault, which may or may not yet be observable at the system output |
| Failure | The system's inability to perform its required function, as observed at the system boundary |

[Confirmed] This fault-error-failure chain is a foundational concept in reliability and fault-tolerant systems engineering, distinguishing the root cause (fault) from its internal manifestation (error) and its externally observable consequence (failure); a fault does not necessarily propagate to become an observable failure if adequate fault tolerance mechanisms intervene before the error reaches the system's output or safety-relevant behavior.

### Failure Mode Classification

| Classification | Description |
| --- | --- |
| Safe failure | A failure that does not lead to a hazardous condition, or that leads directly to a defined safe state |
| Dangerous failure | A failure that could lead to a hazardous condition if not otherwise mitigated |
| Detected failure | A failure identified by diagnostic mechanisms (self-test, monitoring) |
| Undetected failure | A failure not identified until a demand occurs or a proof test is performed |

[Confirmed] The combination of these classifications—particularly "dangerous undetected" (DU) failures—is central to functional safety calculations (as referenced in Safety Integrity Level determination), since a dangerous failure that remains undetected until an actual demand on the safety function occurs represents the failure mode of greatest concern: the system appears to be functioning normally while actually being unable to perform its safety function when needed.

### Redundancy Types

| Redundancy Type | Description | Example |
| --- | --- | --- |
| Hardware redundancy | Duplicate physical components performing the same function | Dual pressure sensors, redundant power supplies |
| Software redundancy | Multiple independently developed software implementations performing the same computation | Diverse software voting in flight control systems |
| Information redundancy | Additional data (checksums, error-correcting codes) enabling detection/correction of data corruption | CRC checks on communication protocols, ECC memory |
| Time redundancy | Repeating a computation or measurement at different times to detect transient faults | Re-reading a sensor value multiple times before acting on it |
| Functional/diverse redundancy | Achieving the same protective function through fundamentally different technical means | A mechanical pressure relief valve as a backup to an electronic pressure trip |

[Inference] Diverse (functional) redundancy is generally considered particularly effective against common-cause failures compared to identical hardware redundancy, since two identical redundant components are more likely to share a common design defect, manufacturing flaw, or environmental sensitivity than two components based on fundamentally different technology or design principles—this is a widely cited rationale for using diverse redundancy in the highest-consequence safety applications, though it typically comes at increased engineering and maintenance complexity compared to identical-component redundancy.

### Redundancy Voting Architectures

**Key Points**

- As referenced in safety instrumented system design, voting architectures are commonly described using MooN notation (M out of N), indicating how many of N redundant channels must agree/detect a condition for the system to act.

#### Common Voting Architectures

```mermaid
flowchart TD
    subgraph "1oo1 - No Redundancy"
        A1[Channel A] --> AO[Output]
    end
    subgraph "1oo2 - Either Trips"
        B1[Channel A] --> BOR{OR}
        B2[Channel B] --> BOR
        BOR --> BO[Output]
    end
    subgraph "2oo2 - Both Must Agree"
        C1[Channel A] --> CAND{AND}
        C2[Channel B] --> CAND
        CAND --> CO[Output]
    end
    subgraph "2oo3 - Majority Vote"
        D1[Channel A] --> DV{Voter}
        D2[Channel B] --> DV
        D3[Channel C] --> DV
        DV --> DO[Output]
    end
```

[Confirmed] As discussed in relation to safety instrumented systems, the choice of voting architecture reflects a trade-off between safety availability (probability the protective function activates when genuinely needed) and operational availability/spurious trip avoidance (probability the function does not activate unnecessarily), with 1oo2-style architectures favoring safety availability, 2oo2-style architectures favoring spurious trip avoidance at some cost to safety availability, and 2oo3 majority-voting architectures commonly used to improve both dimensions simultaneously relative to simpler two-channel designs.

### Common Cause Failure (CCF) Considerations

**Key Points**

- [Confirmed] A common cause failure is a single failure event or root cause that simultaneously affects multiple redundant channels, defeating the reliability benefit that redundancy is intended to provide; common cause failures are a critical consideration in redundant system design specifically because naive reliability calculations that assume complete independence between redundant channels will substantially overstate actual achieved reliability if common cause failure potential is not addressed.
- Common cause failure sources include shared power supplies, shared environmental exposure (temperature, vibration, electromagnetic interference affecting all channels identically), shared design or manufacturing defects, shared maintenance errors, and shared software (in the case of identical redundant software implementations).

#### Common Cause Failure Mitigation Strategies

| Mitigation Strategy | Description |
| --- | --- |
| Physical separation | Routing redundant cabling through separate paths, physically separating redundant equipment |
| Diverse technology/design | Using different sensor technologies, manufacturers, or software implementations for redundant channels |
| Independent power supplies | Ensuring redundant channels do not share a single point of power failure |
| Staggered maintenance | Avoiding simultaneous maintenance/testing of all redundant channels, which could introduce a common human error |
| Environmental hardening/separation | Protecting redundant channels from a common environmental stressor that could affect all channels simultaneously |

[Confirmed] The beta factor model is a commonly used simplified method for incorporating common cause failure into quantitative reliability calculations, representing the fraction of a component's failure rate attributable to common cause events (affecting all redundant channels) versus independent random failures, with IEC 61508's methodology providing a structured checklist-based approach for estimating an appropriate beta factor based on the specific common cause mitigation measures implemented in a given design.

### Fail-Safe vs Fail-Operational Design Philosophy

| Design Philosophy | Behavior Upon Failure | Typical Application |
| --- | --- | --- |
| Fail-safe | System transitions to a defined safe state upon failure, ceasing to perform its normal function | Most industrial safety functions (e.g., E-stop circuits, safety interlocks) |
| Fail-operational | System continues to perform its function (potentially in a degraded mode) despite a failure, deferring the safe-state transition | Systems where an immediate stop would itself be hazardous or highly disruptive (e.g., aircraft flight control, some continuous process operations) |

[Confirmed] Fail-safe design is generally the more common and simpler approach for most industrial machinery and process safety applications, since bringing the system to a defined safe (typically de-energized or stopped) state is usually an acceptable and lower-risk response to a detected fault; fail-operational design is generally reserved for applications where stopping immediately would itself introduce unacceptable risk (such as an aircraft in flight, which cannot simply "stop"), and fail-operational systems typically require higher levels of redundancy (since the system must continue functioning correctly even after a fault, rather than merely detecting the fault and shutting down).

#### Fail-Safe State Determination Examples

| Component | Fail-Safe State | Rationale |
| --- | --- | --- |
| Solenoid valve (spring-return) | De-energized position closes/opens to safe flow state | Loss of power/signal returns valve to defined safe position without relying on continued power |
| Normally-closed safety relay contact | Contact opens on loss of power, removing power from hazardous equipment | Ensures loss of control power results in equipment de-energization rather than continued operation |
| Motor contactor | De-energized state disconnects motor power | Loss of control signal stops motor rather than allowing uncontrolled continued operation |

[Inference] The consistent design principle across these examples is that the fail-safe state is generally achieved through the de-energized or unpowered condition of the relevant component, since relying on continued power or signal to maintain a safe state would mean a loss of power itself (a very common failure mode) could result in an unsafe rather than safe outcome—this "de-energize to trip" or "energize to operate" principle is a widely applied convention in safety system design specifically because power loss is generally considered one of the more probable failure scenarios a system must gracefully handle.

### Diagnostic Coverage and Self-Testing

**Key Points**

- [Confirmed] Diagnostic coverage refers to the proportion of a component's or subsystem's dangerous failure modes that are automatically detected through built-in self-test, monitoring, or comparison mechanisms, as opposed to remaining undetected until a proof test or an actual demand reveals them.
- Higher diagnostic coverage generally allows a system architecture to achieve better overall safety performance (lower effective PFD or PFH) for a given level of hardware redundancy, since detected dangerous failures can typically be addressed (through alarm, safe-state transition, or repair) before they combine with a genuine hazardous demand.

#### Diagnostic Techniques

| Technique | Description |
| --- | --- |
| Comparison/cross-checking | Comparing redundant channel outputs against each other to detect disagreement indicating a fault |
| Watchdog timers | Monitoring that a processor or software routine executes within expected timing, detecting hangs or logic faults |
| Self-test routines | Periodic or continuous internal test sequences exercising component functionality without requiring external demand |
| Range/plausibility checking | Verifying sensor readings fall within physically plausible ranges, flagging implausible values as likely faults |

### Redundancy at Different System Levels

| Level | Redundancy Example |
| --- | --- |
| Component level | Dual sensors measuring the same process variable |
| Subsystem level | Redundant PLCs in a hot-standby or dual-redundant configuration |
| System level | Entirely duplicate production lines or cells providing backup capacity |
| Network level | Redundant network topology (e.g., Device Level Ring in EtherNet/IP, or redundant Profinet media redundancy protocol rings) allowing continued communication despite a single cable/switch failure |

[Confirmed] As discussed in relation to industrial network protocols, ring-based network topologies (such as EtherNet/IP's Device Level Ring or Profinet's Media Redundancy Protocol) provide network-level fault tolerance by allowing a ring supervisor to detect a break in the ring and reconfigure communication paths, maintaining network connectivity despite a single point of failure in the network media—illustrating that redundancy and fault tolerance principles apply across multiple levels of a system's architecture, not only at the sensor/logic/actuator level of a specific safety function.

### Redundancy Cost-Benefit Considerations

[Inference] While redundancy generally improves reliability and/or safety performance, it also introduces additional cost (duplicate hardware, more complex installation and wiring), additional complexity (voting logic, common-cause failure analysis, more complex maintenance procedures), and in some voting architectures (such as 1oo2), increased spurious trip rate—meaning redundancy is generally applied selectively, proportional to the criticality of the function and the risk reduction actually required, rather than uniformly applied to every component in a system regardless of its safety or reliability significance; this proportionality principle is broadly consistent with the risk-based approach underlying functional safety standards, where the required level of redundancy/fault tolerance (e.g., the hardware fault tolerance requirements specified for different Safety Integrity Levels or Performance Levels) scales with the assessed risk the function must address.

### Fault Tolerance in Software Systems

- **N-version programming**: Multiple independently developed software implementations of the same function run in parallel, with their outputs compared/voted, intended to reduce the likelihood that a single software design defect affects all versions identically.
- **Recovery blocks**: A primary software module's output is checked against an acceptance test; if the check fails, an alternative module attempts the same function.
- **Graceful degradation**: Software designed to continue providing reduced but still useful functionality when a fault is detected, rather than failing completely.

[Inference] N-version programming and diverse software redundancy approaches are generally considered effective against certain classes of software common-cause failure (a shared design defect affecting identical software copies), but [Unverified] the actual achieved diversity benefit depends heavily on whether the independently developed implementations genuinely avoid correlated errors—since independently developed teams working from the same (potentially flawed or ambiguous) specification have sometimes been observed in published research to make correlated mistakes despite nominal implementation independence, a documented concern in software fault tolerance literature that should temper overly optimistic assumptions about the reliability improvement diverse software redundancy actually achieves in any specific application.

### Common Pitfalls in Redundancy and Fault Tolerance Design

| Pitfall | Description |
| --- | --- |
| Overlooking common cause failures | Assuming statistical independence between redundant channels without adequately addressing shared failure sources |
| Redundancy without diagnostic coverage | Adding redundant channels without adequate means to detect when one channel has failed, potentially leaving the system running on a single functioning channel unknowingly |
| Inconsistent fail-safe state design | Failing to verify that all components in a safety function genuinely fail to the intended safe state under all credible failure modes (e.g., power loss, signal loss, mechanical failure) |
| Excessive spurious trips from redundancy architecture | Selecting a voting architecture (e.g., 1oo2) that improves safety integrity but generates unacceptable nuisance trip rates for the specific application, without considering alternative architectures |

**Related Topics**

- Safety instrumented systems (redundancy architectures and common cause failure analysis in the SIS-specific context)
- Reliability engineering and FMEA (failure mode classification and quantitative reliability modeling underlying redundancy design)
- Risk assessment methodologies (determining the required level of redundancy/fault tolerance for a given risk level)
- Industrial network protocols (Profinet, Modbus, EtherNet/IP) (network-level redundancy architectures such as DLR and MRP)
- ISO 10218 and ISO/TS 15066 standards (hardware fault tolerance requirements within Performance Level architectures for robot safety functions)