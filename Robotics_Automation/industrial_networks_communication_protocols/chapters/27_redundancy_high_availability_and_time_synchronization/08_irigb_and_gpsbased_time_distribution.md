## IRIG-B and GPS-Based Time Distribution


### Overview

IRIG-B (Inter-Range Instrumentation Group, Format B) is a serial time code standard originally developed for military and aerospace range instrumentation, now widely adopted in electrical power systems, substation automation, and other industrial applications requiring highly reliable, protocol-independent time distribution. Unlike NTP or PTP, which distribute time over standard Ethernet/IP networks, IRIG-B is typically distributed as a dedicated analog or digital signal over its own physical wiring, making it a distinct—and in many power system contexts, complementary—approach to time synchronization. GPS receivers are the near-universal reference source feeding IRIG-B distribution systems, providing the accurate, traceable time base that IRIG-B then disseminates to field devices.

### Why IRIG-B Persists Alongside Network-Based Timing

**Key Points**

- Many protection relays, digital fault recorders, and other legacy or specialized substation devices have long-standing native support for IRIG-B input, predating widespread Ethernet adoption in substations, and continue to be manufactured with IRIG-B ports for backward compatibility and because dedicated wiring offers independence from network congestion or network-layer faults.
- IRIG-B's dedicated point-to-point or point-to-multipoint wiring means its timing signal is not subject to Ethernet switch queuing delay, network congestion, or the network-layer failure modes that can affect NTP or even PTP if the underlying switching infrastructure is not PTP-aware.
- In many substation and industrial power applications, IRIG-B and PTP (particularly under the IEC 61850-9-3 Power Utility Profile) coexist during a transition period, or IRIG-B remains permanently in place for devices that will never be upgraded to native network-based time protocols.

### IRIG-B Signal Formats

**Key Points**

IRIG-B is defined with several format variants distinguished by how the time code is carried:

- **IRIG-B AM (Amplitude Modulated / IRIG-B12x)**: the time code is modulated onto a sine wave carrier (typically 1 kHz); this format is common because the sine wave carrier makes it straightforward to distribute over longer cable runs and is relatively immune to certain types of interference, though it carries less precise timing edges than DC-shift formats.
- **IRIG-B DC-Shift (Unmodulated / IRIG-B00x)**: the time code is represented as a DC-level pulse-width-coded signal without a carrier; this format provides sharper, more precisely defined signal transitions, enabling higher timing accuracy (commonly cited at the microsecond level) compared to the AM variant. [Inference] Exact achievable accuracy depends on the specific receiving device's edge-detection implementation.
- **IRIG-B with IEEE 1344 / C37.118 extensions**: extended versions of the IRIG-B time code that add additional fields such as year, time quality, and daylight saving time indicators, addressing limitations of the original IRIG-B format which did not natively encode the year.

| Format | Signal Type | Typical Accuracy | Common Use |
| --- | --- | --- | --- |
| IRIG-B AM (B12x) | Modulated sine wave | Milliseconds | Longer cable runs, general distribution |
| IRIG-B DC-Shift (B00x) | Pulse-width DC levels | Microseconds | High-accuracy device inputs (relays, recorders) |

### GPS as the Reference Source

**Key Points**

- **GPS-disciplined clocks/master clocks**: a dedicated time and frequency reference device incorporating a GPS receiver, providing a highly accurate and traceable time source (UTC-referenced) that serves as the Stratum 0-equivalent origin for downstream distribution.
- **Signal availability considerations**: GPS reception requires an antenna with clear sky visibility; industrial and substation installations must plan antenna placement (often on a building rooftop with cable runs down to the receiver) and account for potential signal loss during atmospheric or equipment issues, typically mitigating this with a local oscillator (e.g., an internal oven-controlled crystal oscillator, OCXO) that maintains accurate time for a period, known as "holdover," if GPS signal is temporarily lost.
- **Redundant GPS receivers**: critical installations often deploy two independent GPS-disciplined master clocks (potentially with independent antennas) to avoid a single point of failure in the site's ultimate time reference.

```mermaid
flowchart TD
    GPS[GPS Antenna] --> MC[GPS-Disciplined Master Clock]
    MC -->|IRIG-B DC-Shift| RELAY1[Protection Relay 1]
    MC -->|IRIG-B DC-Shift| RELAY2[Protection Relay 2]
    MC -->|IRIG-B AM| RECORDER[Digital Fault Recorder]
    MC -->|NTP/PTP| NET[Substation LAN]
```

### IRIG-B Distribution Architecture

**Key Points**

- **Point-to-multipoint fan-out**: a single GPS master clock commonly distributes IRIG-B to multiple downstream devices via dedicated copper (coaxial or twisted pair) wiring, sometimes through signal amplifiers/distribution units if the number of devices or cable distances exceed a single output's drive capability.
- **Fiber optic IRIG-B distribution**: in environments with significant EMI (common in substations near high-voltage switchgear) or requiring electrical isolation, IRIG-B is often distributed over fiber optic cable using IRIG-B-to-fiber converters, gaining the same noise-immunity and isolation benefits fiber provides for standard Ethernet.
- **Cable length and signal degradation considerations**: as with any analog or pulse-based signal, IRIG-B distribution over copper is subject to practical distance limitations before signal degradation affects accuracy; longer runs typically favor fiber distribution or additional signal regeneration equipment.

### IRIG-B and Time Quality/Substation Standards

**Key Points**

- **Time quality indication**: extended IRIG-B formats and associated device implementations often include a time-quality field, allowing downstream devices to determine the confidence level of the received time (e.g., whether the master clock is currently GPS-locked or operating in holdover), which is important for downstream systems to appropriately weight or flag sequence-of-events data during a holdover period.
- **Integration with IEC 61850**: while IEC 61850's preferred timing mechanism for new installations is increasingly PTP (via the IEC 61850-9-3 Power Utility Profile), many existing and newly specified substations maintain IRIG-B distribution in parallel to support legacy relays and recorders, with the GPS master clock often providing both IRIG-B and network-based time outputs simultaneously from the same reference.

### Comparison: IRIG-B vs. Network-Based Time Protocols

| Aspect | IRIG-B | NTP | PTP |
| --- | --- | --- | --- |
| Distribution medium | Dedicated wiring (copper/fiber) | Standard IP network | Standard Ethernet network |
| Typical accuracy | Milliseconds (AM) to microseconds (DC-Shift) | Low milliseconds | Sub-microsecond |
| Network dependency | None (point-to-point signal) | Full IP stack dependency | Ethernet/PTP-aware infrastructure |
| Common application | Legacy protection relays, fault recorders | General IT/OT timekeeping | Motion control, protection relay coordination (modern) |

### Design and Deployment Considerations

**Key Points**

- **Antenna placement and cable run planning**: GPS antenna installation requires unobstructed sky view, lightning protection considerations for rooftop-mounted equipment, and appropriately rated cable for the run length back to the master clock.
- **Holdover specification**: when specifying a GPS master clock, the internal oscillator's holdover accuracy and duration (how long it maintains acceptable accuracy without GPS lock) should be matched to the criticality of the application and realistic expectations for how quickly a GPS outage would be detected and addressed.
- **Distribution capacity planning**: the number of downstream IRIG-B outputs and their electrical/optical drive requirements should be assessed against the master clock's specified fan-out capacity, using distribution amplifiers where the device count exceeds a single unit's capability.
- **Coexistence planning**: where both IRIG-B and PTP/NTP are deployed from the same reference clock, verifying that all distributed time outputs remain consistent (all traceable to the same GPS reference) avoids introducing subtle timing discrepancies between legacy and modern devices on the same site.

### Common Pitfalls

- Selecting IRIG-B AM format for a device requiring microsecond-level sequence-of-events accuracy, when the AM format's coarser timing resolution cannot support the accuracy expected of DC-Shift format.
- Neglecting holdover performance when specifying a GPS master clock for a critical application, resulting in unacceptable time drift during a GPS signal outage.
- Running IRIG-B copper distribution over excessive distances or through high-EMI areas without considering fiber-based distribution, leading to signal degradation or corruption.
- Failing to plan antenna placement early in a substation or facility design, resulting in compromised GPS reception due to obstructions discovered only during installation.
- Operating with a single GPS master clock in a critical application without redundancy, leaving the entire site's time reference dependent on one device and one antenna path.

**Related Topics**

- IEEE 1588 Precision Time Protocol Architecture
- Network Time Protocol (NTP) Fundamentals
- IEC 61850 Substation Automation Communication Standards
- Digital Fault Recorders and Sequence-of-Events Analysis
- Fiber Optic Media Conversion for EMI Mitigation
- Redundant Reference Clock Design for Critical Infrastructure