## Safety Relays and Light Curtains


### Overview

Safety relays and light curtains are two commonly paired hardware components in machine safety systems. A safety relay is a certified logic-monitoring device (introduced briefly under emergency stop circuit design) that evaluates one or more safety input devices and controls power to hazardous equipment. A light curtain is an optoelectronic presence-sensing device that detects intrusion into a hazardous zone without requiring physical contact, commonly used to guard access points such as press brakes, robotic cells, and automated material handling equipment.

### Safety Relays

**Function and Purpose**

A safety relay module monitors dedicated safety input devices (E-stops, guard interlocks, light curtains, two-hand control stations) and controls the power to hazardous machine functions through its own certified, typically force-guided output contacts.

```mermaid
flowchart LR
    EStop[E-Stop Ch1/Ch2] --> SR[Safety Relay Module]
    Guard[Guard Interlock Ch1/Ch2] --> SR
    LC[Light Curtain OSSD Outputs] --> SR
    SR --> K1[Contactor K1]
    SR --> K2[Contactor K2]
    K1 --> Motor[Hazardous Motion]
    K2 --> Motor
```

**Key Points**

- Safety relays are purpose-built and independently certified (typically to a specific Category per ISO 13849-1 or SIL per IEC 61508), distinguishing them from general-purpose control relays that carry no such certification for safety duty.
- **Force-guided (mechanically linked) contacts**: Internal relay contacts are mechanically linked such that a normally-open and normally-closed contact pair cannot both be closed simultaneously — if one contact welds shut, the linked contact is mechanically prevented from closing, allowing the fault to be detected by external monitoring rather than silently masked.
- Most safety relays provide **dual (redundant) output contacts**, typically wired to control two independent contactors in series in the hazardous power circuit, so that a single welded/stuck contactor does not alone defeat the safety function — the second contactor still removes power.

**Contactor Feedback Monitoring**

**Key Points**

- Many safety relay circuits include a feedback loop wired through normally-closed auxiliary contacts on the external contactors (K1, K2 in the diagram above) back into the safety relay's monitoring input.
- This allows the safety relay to detect a welded or stuck contactor before allowing a subsequent reset — if the feedback contacts do not confirm the contactors have actually opened, the safety relay will not permit re-energizing, even if the E-stop or guard circuit itself appears healthy.

```mermaid
flowchart TD
    A[Safety Circuit Opens] --> B[Safety Relay Commands Contactors Open]
    B --> C{Feedback Contacts Confirm Open?}
    C -->|Yes| D[Reset Permitted]
    C -->|No - Contactor Welded| E[Reset Blocked, Fault Indicated]
```

**Reset Modes**

- **Manual monitored reset**: Requires a distinct reset pushbutton (as covered under E-stop circuit design), with the safety relay verifying the safety inputs are healthy and any contactor feedback confirms proper de-energization before allowing reset.
- **Automatic reset**: The safety relay resets as soon as the input condition clears, without a separate operator action — generally limited to lower-risk applications, per the same reasoning discussed for E-stop circuits.

**Expandable/Modular Safety Relays**

**Key Points**

- Some safety relay product lines support modular expansion, allowing a base safety relay unit to be extended with additional input or output modules to monitor more safety devices or control more contactors than the base unit alone supports.
- [Inference] As the number of monitored safety devices grows, a facility may reach a practical or economic threshold where migrating from multiple discrete safety relays to a single safety PLC (covered previously) becomes more maintainable, since a safety PLC consolidates monitoring and logic into a single certified programming environment rather than requiring proportionally more discrete relay hardware.

### Light Curtains

**Operating Principle**

A light curtain consists of a transmitter unit and a receiver unit mounted opposite each other, forming a plane of parallel infrared light beams. An object breaking any beam in the plane is detected as an intrusion.

```mermaid
flowchart LR
    subgraph Curtain["Light Curtain (svg equivalent shown separately)"]
        Tx[Transmitter] -.beam 1.-> Rx[Receiver]
        Tx -.beam 2.-> Rx
        Tx -.beam 3.-> Rx
        Tx -.beam n.-> Rx
    end
    Rx --> OSSD[OSSD Output Signal Switching Device]
    OSSD --> SafetyRelay[Safety Relay / Safety PLC]
```

**Key Points**

- **Resolution**: The minimum object diameter guaranteed to be detected, determined by the beam spacing — a finger-detection light curtain (fine resolution, closely spaced beams) is used to protect against hand/finger intrusion near a hazard point, while a coarser hand-or-body detection curtain (wider beam spacing) is used for whole-body access guarding at a larger perimeter.
- **OSSD (Output Signal Switching Device)**: The light curtain's dual, redundant, cross-monitored output signal pair, functioning analogously to the dual-channel E-stop contacts described previously — a discrepancy between the two OSSD channels, or a beam interruption, causes the OSSD to switch to the off (safe) state.
- Light curtains are a form of **presence-sensing safeguarding**, distinct from physical guarding (fixed barriers) — they allow open, unobstructed access to a workspace for material loading/unloading while still detecting hazardous intrusion, which fixed guards cannot accommodate as flexibly.

**Muting**

**Key Points**

- **Muting** is a controlled, temporary suppression of the light curtain's protective function to allow legitimate material (e.g., a pallet or workpiece) to pass through the detection zone without triggering a stop, typically during a specific, well-defined portion of the machine cycle.
- Muting is implemented using additional sensors (commonly two or four muting sensors detecting the material's presence and direction of travel) that must detect a valid, expected muting sequence before suppression is permitted — a person entering the zone in a manner inconsistent with the expected material-passage pattern should not successfully trigger muting.
- [Inference] Muting logic is one of the more safety-critical aspects of light curtain application design specifically because it deliberately and temporarily defeats the protective function, so it requires careful sensor placement and sequence validation to avoid creating an exploitable gap in protection during the muted interval.

**Blanking**

**Key Points**

- **Fixed blanking**: Permanently ignores a specific, known beam or set of beams to accommodate a fixed obstruction (e.g., a material chute) that permanently passes through part of the detection field, while the surrounding beams continue to provide protection.
- **Floating blanking**: Allows a small, defined object of known size to pass anywhere within the field (e.g., a wire or hose moving with the machine) while still detecting anything larger, such as a hand or arm.

**Response Time and Safety Distance Calculation**

**Key Points**

- Light curtains must be mounted at a minimum safety distance from the hazard, calculated so that the hazardous motion can fully stop before a person reaching through or past the detection plane can reach the hazard.
- The general safety distance formula (per standards such as ISO 13855) is:

$$S = (K \times T) + C$$

where $S$ is the minimum safety distance, $K$ is an approach speed constant (a standardized assumed hand/body approach speed), $T$ is the total system stopping time (light curtain response time plus machine stopping time), and $C$ is an additional distance factor accounting for the specific detection capability/resolution of the device.

- [Inference] Because $T$ includes both the light curtain's own response time and the full mechanical stopping time of the guarded machine, safety distance calculations must be performed for the specific machine and light curtain combination — a light curtain safety distance calculated for one machine's stopping characteristics cannot be assumed valid for a different, slower-stopping machine without recalculation.

### Integration: Light Curtain to Safety Relay/Safety PLC Wiring

**Example**

```text
// Conceptual safety relay logic incorporating a light curtain OSSD (not vendor-specific syntax)
IF OSSD_Ch1 = TRUE AND OSSD_Ch2 = TRUE THEN
    LightCurtain_Clear := TRUE;
ELSE
    LightCurtain_Clear := FALSE;
    Safe_State_Output := FALSE;  // Beam broken or fault - de-energize to trip
END_IF;

IF Muting_Sequence_Valid THEN
    LightCurtain_Clear := TRUE;  // Temporarily suppress protective function during valid muting
END_IF;

Safe_State_Output := LightCurtain_Clear AND EStop_Healthy AND Guard_Healthy;
```

This illustrates how a light curtain's OSSD status is logically combined (typically via series/AND logic) with other safety devices such as E-stops and guard interlocks, consistent with the series-wiring, single-fault-detection philosophy established under emergency stop circuit design.

### Comparative Summary

| Device | Primary Function | Key Fault Detection Mechanism |
| --- | --- | --- |
| Safety relay | Monitor safety inputs, control power via certified outputs | Force-guided contacts, contactor feedback monitoring |
| Light curtain | Presence-sensing intrusion detection without physical contact | Dual OSSD channels, beam interruption detection |

**Key Points**

- [Inference] A light curtain functions as one type of input device feeding into a safety relay or safety PLC, rather than as a standalone safety system — it requires the downstream relay/PLC logic and the connected contactors to actually remove power from the hazard once an intrusion is detected.

### Selection and Application Considerations

**Key Points**

- Light curtain resolution and mounting distance must both be selected based on a documented risk assessment and the calculated safety distance for the specific hazard and machine stopping characteristics — a light curtain purchased "off the shelf" without this calculation may be mounted too close to adequately protect against the guarded hazard.
- Environmental factors (ambient light, dust, vibration, reflective surfaces near the beam path) can affect light curtain reliability and are typically addressed through proper mounting, shielding, and manufacturer-specified environmental ratings.
- [Unverified] Specific certified SIL/Category ratings, response times, and muting sensor configurations vary considerably across manufacturers and product lines, so device-specific certification documentation should be consulted when specifying a light curtain and safety relay combination for a particular application.

**Next Steps**

- ISO 13855 safety distance calculation methodology in detail
- Muting sensor arrangements and sequence validation logic
- Two-hand control stations as an alternative presence-sensing safeguarding method
- Safety relay expansion module architectures for larger safety systems
- Integration of light curtains and safety relays with safety PLC-based architectures