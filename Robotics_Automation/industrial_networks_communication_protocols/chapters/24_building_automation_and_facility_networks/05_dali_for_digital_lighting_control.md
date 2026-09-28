## DALI for Digital Lighting Control

### Overview

DALI (Digital Addressable Lighting Interface), standardized as IEC 62386, is a purpose-built digital protocol for controlling and monitoring lighting fixtures — ballasts, LED drivers, sensors, and switches. Unlike general-purpose building automation protocols (BACnet, KNX, LonWorks) that address lighting as one of many control domains, DALI is scoped specifically to lighting, providing individually addressable, bidirectional digital control of light output, color, and status reporting at the fixture level, and is commonly integrated as a subsystem beneath a broader BAS via gateway devices.

### Physical Layer Fundamentals

**Key Points**

- DALI uses a two-wire bus (polarity-insensitive in most implementations), operating at a fixed 1200 bps (baud rate is a permanent characteristic of the protocol, not a configurable parameter as in RS-485-based fieldbuses)
- The bus is not RS-485-based; DALI uses **Manchester encoding** on a bus with defined voltage levels distinct from typical RS-485 differential signaling, and does not require the same termination-resistor practices common to RS-485 networks
- A single DALI line (per IEC 62386) supports up to **64 individually addressable control gear devices** (ballasts/drivers) and up to 64 addressable control devices (sensors, switches) in newer multi-master DALI-2 configurations, with power for the bus typically supplied by a dedicated DALI power supply (bus power is separate from and not intended to power the light fixtures themselves)
- Wiring topology is flexible (free topology similar in spirit to LonWorks TP/FT-10, rather than a strict daisy-chain bus), simplifying installation in typical lighting retrofit and new-construction wiring scenarios

### Individual Addressing and Group/Broadcast Commands

```mermaid
flowchart LR
    Ctrl[DALI Controller/Gateway] -->|Individual Address 0-63| D1[Ballast 1]
    Ctrl -->|Individual Address 0-63| D2[Ballast 2]
    Ctrl -->|Group Address 0-15| D3[Ballast 3 - Group 2]
    Ctrl -->|Group Address 0-15| D4[Ballast 4 - Group 2]
    Ctrl -->|Broadcast| D1
    Ctrl -->|Broadcast| D2
    Ctrl -->|Broadcast| D3
    Ctrl -->|Broadcast| D4
```

**Key Points**

- Each control gear device on a DALI line is assigned a unique **Short Address** (0-63), allowing individual fixtures to be addressed, dimmed, or queried independently — a capability standard analog 0-10V dimming or simple relay-based lighting control cannot provide, since those schemes address circuits/zones rather than individual fixtures
- **Group Addressing** (16 groups per line, 0-15) allows a single command to control multiple fixtures assigned to the same group simultaneously, useful for zone-based control (e.g., "all fixtures in this group dim to 50%") without needing to issue 64 individual commands
- **Broadcast Commands** address every device on the line regardless of individual or group assignment, commonly used for facility-wide functions such as an "all lights off" command during unoccupied hours or an emergency scenario
- Devices can belong to multiple groups simultaneously, and individual, group, and broadcast addressing coexist on the same bus, giving lighting designers considerable flexibility in how zones and control logic are structured without requiring separate physical wiring per zone

### Bidirectional Status Feedback and Queries

**Key Points**

- Unlike simple analog dimming control (0-10V), which is inherently one-directional (a controller sends a signal but receives no confirmation), DALI supports **query commands**, allowing a controller to request a fixture's current status — actual light level, lamp/driver fault status, operating hours, and (for many modern LED drivers) energy consumption data
- This bidirectional capability is significant for facility management: fault conditions (a failed lamp/driver, a fixture reporting an unexpected state) can be detected and reported automatically to a supervisory system, rather than relying solely on visual inspection or occupant reports, supporting predictive maintenance practices in large lighting installations
- Status queries commonly integrate with a broader BAS or lighting management system via a DALI gateway, surfacing fixture-level diagnostic information as, for example, BACnet objects or KNX Group Objects for facility-wide monitoring alongside HVAC and other building systems

### DALI-2 and Certification

**Key Points**

- **DALI-2** (the current generation of the IEC 62386 standard family) formalizes standardized control device types (push-button, occupancy sensor, light sensor, multi-sensor) in addition to the original standard's control gear (ballast/driver) specifications, and introduces formal, independently tested **certification** through the DALI Alliance, addressing interoperability inconsistencies that existed in earlier, less strictly certified DALI implementations
- Under DALI-2, **multi-master** operation is formally supported, allowing more than one control device (e.g., multiple sensors or switches) to initiate bus commands, whereas earlier DALI implementations more commonly assumed a single controlling master device — this shift meaningfully improves flexibility for distributed sensor/switch-driven lighting control scenarios
- **Device Types**, standardized within the IEC 62386 part-numbering scheme (e.g., Part 102 for control gear, Part 103 for control devices, Part 2xx series for specific lamp/driver technology extensions, Part 3xx series for specific input device extensions), define the specific command sets and behaviors expected for a given category of DALI device, giving integrators a documented basis for expected interoperable behavior similar in spirit to BACnet's device profiles or KNX's Datapoint Types

### Example: DALI Command Frame Structure

| Field | Bits | Purpose |
| --- | --- | --- |
| Start Bit | 1 | Frame synchronization |
| Address Byte | 8 | Short address, group address, or broadcast indicator |
| Command/Data Byte | 8 | Command code (e.g., "set level to X") or data value |
| Stop Bits | 2 | Frame termination |

**Key Points**

- The compact 16-bit (address + command) forward frame structure reflects DALI's narrow, purpose-built scope compared to more general-purpose fieldbus frame formats — since a lighting command set (set level, fade, query status, recall preset) is a much smaller and more constrained command vocabulary than general building automation object/property models require
- **Backward frames** (device responses to queries) use a similarly compact structure, an 8-bit data byte returned in response to a query command, keeping bus transaction times short and consistent with the protocol's slow, fixed 1200 bps rate

### Integration with Broader Building Automation Systems

```mermaid
flowchart TB
    subgraph DALILine["DALI Line (up to 64 devices)"]
        B1[Ballast/LED Driver 1]
        B2[Ballast/LED Driver 2]
        S1[Occupancy Sensor]
    end
    GW[DALI Gateway]
    subgraph BAS["Building Automation System"]
        BACnetSup[BACnet Supervisory Controller]
    end
    DALILine --- GW
    GW -->|BACnet Objects: AI/AO/BI/BO| BACnetSup
```

**Key Points**

- A **DALI gateway** commonly bridges one or more DALI lines to a broader BAS protocol (BACnet, KNX, or a proprietary lighting management system), mapping individual DALI addresses/groups to corresponding BACnet objects or KNX Group Addresses, so a facility-wide supervisory system can incorporate lighting control and status alongside HVAC, access control, and other building subsystems within a unified operator interface
- [Inference] Because a single DALI line is limited to 64 addressable control gear devices, larger facilities typically deploy multiple DALI lines (often organized by floor or zone) each connected to its own gateway or gateway channel, rather than attempting to serve an entire large facility from a single DALI segment
- Scene and preset functionality (storing multiple fixtures' light levels as a named "scene" recallable via a single command) is commonly implemented at either the DALI controller/gateway level or within capable control gear itself, supporting common lighting design requirements such as presentation modes, daylight harvesting presets, or time-of-day lighting scenarios

### Comparison to Analog and Simpler Digital Lighting Control

| Aspect | 0-10V Analog Dimming | DALI |
| --- | --- | --- |
| Addressability | Circuit/zone level (all fixtures on a wire respond together) | Individual fixture (up to 64 per line) |
| Feedback | None (open-loop) | Bidirectional status/fault query supported |
| Wiring | Dedicated control wire pair per zone/circuit | Shared bus wiring across up to 64 devices |
| Fault Diagnostics | Not inherently supported | Lamp/driver fault reporting supported |
| Typical Scale | Simple zoned spaces | Complex multi-zone commercial/institutional lighting |

**Key Points**

- [Inference] The individual addressability and bidirectional diagnostics of DALI are generally cited as the primary justifications for its higher relative cost and installation complexity compared to simple 0-10V analog dimming, particularly favoring DALI adoption in larger commercial and institutional projects where per-fixture control granularity, energy reporting, and proactive fault detection provide clearer operational value than in small, simple lighting zones

### Related Topics

- IEC 62386 Part-Numbering Scheme and Device Type Extensions
- DALI-2 Certification Process via the DALI Alliance
- DALI Gateway Integration Patterns with BACnet and KNX
- Daylight Harvesting and Occupancy-Based Lighting Control Strategies
- Emergency Lighting Testing and Reporting via DALI (IEC 62386 Part 202/-application extensions)
- Scene and Preset Programming for Commercial Lighting Control Systems