## Intrinsic Safety in Ethernet-APL (2-WISE)

### Overview

**2-WISE (2-Wire Intrinsically Safe Ethernet)** is the technical concept, standardized in **IEC TS 60079-47:2021**, that defines how intrinsic safety is applied to Ethernet-APL's 10BASE-T1L physical layer, enabling field devices to be safely powered and communicate over a single twisted pair within classified explosive (hazardous) atmosphere areas. IEC TS 60079-47 specifies requirements for the construction, marking, and documentation of apparatus, systems, and installations for use with the 2-WISE concept, building on and modifying the established base intrinsic safety standards **IEC 60079-11** (intrinsically safe apparatus), **IEC 60079-14** (installation design/erection), and **IEC 60079-25** (intrinsically safe electrical systems), rather than replacing them outright.

### Key Points

- **2-WISE is a concept, not a new protection type**: It applies established intrinsic safety principles (Type of Protection "i" under IEC 60079-11) specifically to 2-wire, single-pair Ethernet-APL circuits, rather than introducing a fundamentally new hazardous-area protection method.
- **Purpose: simplify IS parameter examination**: 2-WISE is designed to simplify the examination process for intrinsic safety parameters of components and cabling within APL segments, achieved by defining universal intrinsic safety parameter limits for APL ports according to specific hazardous area requirements and a concise set of segment setup rules.
- **Precedence rule**: Where a requirement of IEC TS 60079-47 conflicts with a requirement of IEC 60079-0, IEC 60079-11, IEC 60079-14, or IEC 60079-25, the requirements of IEC TS 60079-47 take precedence for 2-WISE-specific applications.
- **Zone 0 capable**: Unlike flameproof and most other explosion-protection methods, intrinsically safe equipment (including properly certified 2-WISE devices) may be certified for use in Zone 0 hazardous areas, where explosive atmospheres are continuously or long-term present — the most demanding hazardous area classification.
- **Partial-device protection is permitted**: Parts of a 2-WISE device can be protected by any Type of Protection listed in IEC 60079-0 appropriate to the Equipment Protection Level (EPL) for the intended hazardous area; in such mixed-protection cases, IEC TS 60079-47's requirements apply only to the intrinsically safe circuits of the apparatus.

### Intrinsic Safety Fundamentals Applied to 2-WISE

Intrinsic safety, as a protection concept, works by ensuring that the electrical energy available in a circuit — even under fault conditions — is insufficient to ignite a surrounding explosive atmosphere, whether through sparking or thermal effects. Intrinsically safe apparatuses are electrical devices whose connected circuits are intrinsically safe while located in the hazardous area; associated apparatuses have both intrinsically safe and non-intrinsically-safe circuits, designed so the non-intrinsically-safe portion cannot negatively affect the intrinsically safe circuits. Certification standards for intrinsic safety designs generally require that any energy-limiting barrier circuit not exceed approved levels of voltage and current, with specified safety margins accounting for possible damage to current-limiting components.

2-WISE applies this general framework to the specific electrical characteristics of 10BASE-T1L signaling and Power over Data Line delivery over a single pair, defining the voltage and current limits, cable parameters, and construction requirements needed for an Ethernet-APL circuit to qualify as intrinsically safe.

```mermaid
flowchart TD
    A["IEC 60079-0 - General Requirements"] --> E["2-WISE (IEC TS 60079-47)"]
    B["IEC 60079-11 - Intrinsically Safe Apparatus"] --> E
    C["IEC 60079-14 - Installation Design"] --> E
    D["IEC 60079-25 - IS Electrical Systems"] --> E
    E --> F["Ethernet-APL / 10BASE-T1L Intrinsically Safe Segments"]
```

### Key Electrical Provisions

**Output Voltage Clamping**

A defining electrical safety feature in intrinsically safe 10BASE-T1L implementations is a **clamping circuit** that limits output voltage independent of internal failures of the PHY (physical layer) integrated circuit itself — meaning the voltage limitation protecting against ignition energy does not rely solely on the correct functioning of the data-transmission silicon, but is enforced by a separate, dedicated safety-relevant circuit element.

**Cable Isolation Requirements**

The cable isolation voltage must be at least 500 V AC between the conductor wires and the cable shield, per the requirements referenced from IEC 60079-11. Cable shield grounding follows one of two permitted configurations:

- **Direct grounding on both sides**, used where good potential equalization is available across the installation, or
- **Direct grounding on one side and capacitive grounding on the other side**, using a 3 to 10 nF capacitor between the shield and ground, per the Ethernet-APL Port Profile Specification.

```mermaid
flowchart LR
    A["2-WISE Cable Shield"] --> B{"Grounding Configuration"}
    B -->|"Good potential equalization available"| C["Direct ground, both ends"]
    B -->|"Otherwise"| D["Direct ground one end + 3-10 nF capacitive ground other end"]
```

### Relationship to Ethernet-APL Power Classes

2-WISE's intrinsic safety parameter limits are what constrain Ethernet-APL's spur-side power classes (Power Class A and Power Class C) to their characteristically low power budgets. Ethernet-APL spur power classes A and C are limited to approximately 0.5 W or 1 W at the field device specifically due to the intrinsic safety requirements that 2-WISE imposes — this is the direct electrical safety justification for why spur-connected field devices operate at such modest power levels compared to trunk-side Power Classes 3 and 4, which are not constrained by the same intrinsic safety parameter limits (trunk segments are typically non-intrinsically-safe or use different protection methods appropriate to their location, since trunk cabling often runs through less hazardous or non-hazardous areas before reaching the field switch).

| Aspect | Spur (Power Class A/C) | Trunk (Power Class 3/4) |
| --- | --- | --- |
| Typical intrinsic safety application | Commonly 2-WISE intrinsically safe, terminating in hazardous-area field devices | Typically non-IS or different protection method, aggregating power for multiple field switches |
| Power budget | Constrained to ~0.5–1.3 W by 2-WISE IS parameter limits | Tens of watts (57.5 W minimum for Class 3, 92 W minimum for Class 4) |
| Zone applicability | Can extend into Zone 0/1 with appropriate certification | Typically located in less hazardous or non-hazardous plant areas |

### Simplifying the Certification Process

A key stated design goal of 2-WISE is enabling device vendors to more easily build intrinsically safe devices, and supporting easy planning, validation, installation, documentation, and implementation of intrinsically safe operation of field instruments in hazardous areas. It achieves this by defining standardized, universal port profiles with fixed intrinsic safety parameter limits, rather than requiring every individual system integration to undergo bespoke, from-scratch intrinsic safety loop calculations for each specific combination of field switch, cable, and field device — a process that has historically been a significant engineering burden in traditional intrinsically safe fieldbus and 4-20mA/HART installations. By constraining the parameter space to a defined, small set of port profiles, 2-WISE allows components from different, independent vendors to be combined with greater confidence that the resulting system will meet intrinsic safety requirements without requiring a full independent system-level IS calculation for every possible device combination.

```mermaid
flowchart TD
    A["Traditional Bespoke IS Loop Calculation"] --> B["Time-intensive per-installation entity parameter matching"]
    C["2-WISE Universal Port Profiles"] --> D["Standardized, pre-validated IS parameter limits per port class"]
    D --> E["Simplified multi-vendor component combination"]
```

### Ongoing Areas of Development

Some aspects of intrinsically safe 10BASE-T1L behavior remain areas of active technical work rather than fully settled practice — for instance, dynamic arc behavior under fault conditions is noted as still being a field of research and not yet fully expressed in the actual standards, indicating that the underlying science supporting certain edge-case safety parameters continues to be refined by IEC 60079-11 and IEC 60079-47 maintenance teams in cooperation with notified certification bodies. This work is also relevant to the IEEE 802.3dg Task Force, which references 2-WISE (IEC TS 60079-47) specifications in developing hazardous-area requirements for its own scope, reflecting continued cross-organizational coordination between the IEEE Ethernet standards community and the IEC hazardous-area safety standards community. [Inference] The specific pace and outcome of this ongoing arc-behavior research, and any resulting future revisions to IEC TS 60079-47, should be verified against current IEC and IEEE 802.3 working group documentation, as this represents an actively evolving technical area rather than settled standardization.

### Example: Simplified 2-WISE Segment Design Consideration

```text
Field Device: Pressure transmitter, Zone 0 rated installation location
Required Protection: Intrinsically safe (Ex ia), per IEC 60079-11 as modified by 2-WISE

Spur Cable:
  Isolation voltage: >= 500 V AC (wire-to-shield)
  Shield grounding: one end direct ground, other end via 3-10 nF capacitor
                    (per installation's potential equalization availability)

Power Class Selection: Power Class A (max 15 VDC, 0.54 W min output)
  - Selected because Zone 0 line power is strictly limited to ~500-540 mW
    under the Ethernet-APL/2-WISE intrinsic safety constraints

Certification Requirement: Field device must hold Ex ia certification;
  field switch port must conform to the claimed Power Class A port profile
  per FieldComm Group's Power Test Specification (FCG TT10189)
```

[Inference] This example illustrates the general structure of a 2-WISE-compliant segment design consideration rather than a complete certification procedure; actual hazardous-area installation design must be performed by qualified personnel following the full requirements of IEC TS 60079-47, IEC 60079-14, and applicable local hazardous-area electrical installation regulations, with device-specific entity parameters obtained from the manufacturer's certified documentation.

### Conclusion

2-WISE, standardized as IEC TS 60079-47, provides the intrinsic safety framework underpinning Ethernet-APL's ability to deliver both 10BASE-T1L data communication and low-voltage power over a single twisted pair into classified hazardous areas up to and including Zone 0, by defining universal, pre-validated intrinsic safety parameter limits for APL ports and cabling rather than requiring bespoke per-installation intrinsic safety calculations. By building on and taking precedence over established base intrinsic safety standards (IEC 60079-11, -14, -25) specifically for 2-wire Ethernet circuits, and by directly informing the power constraints behind Ethernet-APL's spur-side Power Classes A and C, 2-WISE is a foundational element enabling process automation's long-standing hazardous-area instrumentation practices to be preserved while gaining full native Ethernet connectivity at the field device level.

**Related Topics**

- Ethernet-APL power classes and trunk/spur network architecture
- IEC 60079 series hazardous area equipment protection standards
- Equipment Protection Levels (EPL) and hazardous area zone classification
- Ethernet-APL Port Profile Specification and FieldComm Group conformance testing
- Intrinsic safety loop calculation methodology for traditional fieldbus systems
- IEEE 802.3cg 10BASE-T1L physical layer characteristics