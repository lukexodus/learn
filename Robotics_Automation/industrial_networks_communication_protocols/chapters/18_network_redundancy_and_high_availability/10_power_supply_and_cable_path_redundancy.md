## Power Supply and Cable Path Redundancy


### Overview

**Power Supply and Cable Path Redundancy** covers the duplication of the two physical dependencies that every industrial network node shares: the electrical energy that keeps it running and the physical medium (copper, fiber, conduit, tray, and route) that connects it to the rest of the network. Logical redundancy mechanisms (RSTP, MRP, PRP, HSR, controller hot-standby) only work if the physical layer beneath them fails independently. Two switches fed from one breaker, or two "redundant" fiber links laid in one conduit, provide the appearance of redundancy with a single point of failure underneath.

**Key Points**

- Redundancy must be evaluated as a chain: source, distribution, conversion, device input, port, cable, pathway, and destination. The weakest non-redundant link determines real availability.
- **Independence** (electrical, mechanical, environmental, and organizational) matters more than the count of duplicated parts.
- Failure detection and alarming of the redundant element are as important as the duplication itself, since an undetected first failure converts a redundant system into a single-path system.
- Common-cause failures (shared feeder, shared tray, shared cooling, shared maintenance action) are the dominant residual risk in well-engineered redundant systems.

### Power Supply Redundancy

#### Power Chain Model

A typical industrial power chain runs from utility/generation to the device input:

```mermaid
flowchart LR
    U1[Utility Feed A] --> ATS[Transfer Switch / Bus Tie]
    U2[Utility Feed B or Generator] --> ATS
    ATS --> UPSA[UPS A]
    ATS --> UPSB[UPS B]
    UPSA --> DBA[Distribution Panel A]
    UPSB --> DBB[Distribution Panel B]
    DBA --> PSA[24 VDC PSU A]
    DBB --> PSB[24 VDC PSU B]
    PSA --> RM[Redundancy Module<br/>Diode / MOSFET OR-ing]
    PSB --> RM
    RM --> LOAD[Switch / PLC / I/O]
```

Each stage can be duplicated, but the level at which duplication begins defines what failures are tolerated. Duplicating only the final DC power supply units (PSUs) protects against PSU failure but not against loss of the AC feeder.

#### Redundancy Levels

| Level | Protects Against | Does Not Protect Against |
| --- | --- | --- |
| Dual PSUs inside one device (internal) | PSU module failure | Upstream feeder loss if both PSUs share one source; backplane or device failure |
| Two external 24 VDC PSUs with redundancy module | PSU failure, single AC phase/breaker issue if fed from separate breakers | Shared upstream failure, wiring short downstream of the module |
| Dual AC feeds from separate breakers/panels | Breaker trip, panel failure | Loss of the upstream source common to both panels |
| Dual UPS on independent sources | UPS failure, battery failure, single-source outage | Faults in a shared downstream bus |
| Dual-feed from independent utility and generator | Utility outage | Common-mode events such as site-wide fault or lightning |

#### Redundant DC Supplies for Field Equipment

Most industrial network devices (switches, controllers, I/O, gateways) run on 24 VDC (nominal range often 18 to 32 VDC, varies by product). Two common architectures:

1. **Dual-input devices**: The device has two independent power inputs (for example PWR1/PWR2) with internal OR-ing. Each input is connected to a separate PSU on a separate AC source. The device typically provides a relay/alarm contact or diagnostic bit for loss of one input.
2. **Single-input devices with external redundancy module**: Two PSUs feed a redundancy module (diode or active MOSFET OR-ing). The module outputs to the load and provides monitoring contacts.

**Diode OR-ing voltage drop and dissipation**

A diode-based redundancy module introduces a forward drop $V_F$ and dissipates power:

$$P_{loss} = V_F \cdot I_{load}$$

For $V_F = 0.7\ \text{V}$ and $I_{load} = 10\ \text{A}$:

$$P_{loss} = 0.7 \times 10 = 7\ \text{W}$$

Active (MOSFET-based) modules reduce $V_F$ to tens of millivolts, lowering heat and preserving output voltage headroom. Typical values vary by product; consult datasheets.

#### Sizing for N+1 and 1+1

- **1+1 redundancy**: each PSU can carry 100% of the load. If one fails, the other supports the full load.
- **N+1 redundancy**: N units share the load and one extra unit provides reserve capacity.

Required per-PSU capacity for N+1, with $N$ units needed and total load current $I_{load}$:

$$I_{PSU} \ge \frac{I_{load}}{N}$$

with a total installed count of $N+1$. For a proper 1+1 design, each PSU must satisfy:

$$I_{PSU} \ge I_{load} \cdot (1 + m)$$

where $m$ is a design margin (commonly 20 to 25 percent for temperature derating and inrush, an engineering convention rather than a fixed standard).

**Example**

A cabinet load is 14 A at 24 VDC. Using 1+1 with a 25 percent margin:

$$I_{PSU} \ge 14 \times 1.25 = 17.5\ \text{A}$$

A 20 A PSU on each side satisfies this. Also verify that the PSU short-circuit/overcurrent behavior can trip the branch protection on a downstream fault, since a fault on a shared output rail can pull both PSUs down.

#### Current Sharing and Load Balancing

Without current sharing, the PSU with the slightly higher output voltage carries the entire load, and the other idles. This is acceptable for 1+1 but leaves the idle unit untested. Some PSUs support active current sharing (a sharing bus or parallel mode) so both units age equally and the health of both is continuously proven. Do not connect PSUs in parallel *without* a redundancy module or specified parallel mode, because a failed PSU can sink current from the healthy one.

#### Battery-Backed and UPS Systems

- **Online (double-conversion) UPS**: continuous inverter output, zero transfer time. Preferred for critical controllers and servers.
- **Line-interactive / offline UPS**: short transfer time (a few ms to tens of ms), which may exceed the hold-up time of some devices [Unverified, depends on device and UPS].
- **DC UPS (24 VDC buffer modules with batteries or capacitors)**: common in control cabinets; bridges short outages and allows controlled shutdown.

**Runtime estimate**

$$t_{runtime} \approx \frac{E_{batt} \cdot \eta \cdot DoD}{P_{load}}$$

Where $E_{batt}$ is nominal battery energy, $\eta$ is inverter/converter efficiency, and $DoD$ is the usable depth of discharge. For a 24 V, 40 Ah battery pack (960 Wh), $\eta = 0.9$, $DoD = 0.8$, and $P_{load} = 300\ \text{W}$:

$$t_{runtime} \approx \frac{960 \times 0.9 \times 0.8}{300} \approx 2.3\ \text{h}$$

Real runtime is lower because of battery ageing, temperature, and rate-dependent capacity (Peukert effect). Battery health testing should be scheduled and results monitored.

Battery design considerations:

- Independent battery strings per UPS; avoid one shared battery bank.
- Battery monitoring (voltage, temperature, internal resistance) with alarm integration.
- Ventilation and thermal limits (battery life roughly halves for every 8 to 10 °C above 20 to 25 °C, a common rule of thumb for lead-acid [Inference]).

#### Power over Ethernet (PoE) Redundancy

Powered devices (cameras, access points, some sensors) may receive power from the switch. Redundancy options:

- **Redundant PSUs in the PoE switch** sized for the aggregate PoE budget, not only the switch logic load.
- **PoE budget**: the total power allocated across ports must remain within the sum of remaining PSU capacity after a single PSU failure. Switches can apply **PoE priority** to shed low-priority ports during power loss.
- **Dual-uplink powered devices** are uncommon; critical devices should use dedicated power where possible.

#### Grounding, Isolation, and Protection

- **Separate feeds, common ground reference**: independent power sources should share a controlled equipotential bonding system, but ground faults must not couple both sides. Use isolated redundancy modules or PSUs with appropriate isolation.
- **Surge protective devices (SPDs)** on each feed (AC and DC), coordinated by type (per IEC 61643 categories).
- **Overcurrent protection per branch**: fuses or electronic circuit breakers (ECBs) so a downstream short does not collapse the shared DC rail.
- **Reverse polarity and backfeed protection**, particularly when two PSUs are OR-ed.
- **Separate breakers, separate labels, separate colors** for A and B feeds to reduce maintenance error.

#### Power Monitoring and Alarming

A redundant supply that has silently failed is a latent fault. Monitor:

| Signal | Source | Action |
| --- | --- | --- |
| DC OK relay/contact from each PSU | PSU / redundancy module | Alarm to PLC/SCADA on loss |
| Device power-input status | Managed switch (SNMP trap, syslog, relay output) | Alarm on single-input loss |
| UPS status (on-battery, low battery, bypass) | UPS via SNMP/Modbus/dry contacts | Alarm and graceful shutdown logic |
| Battery health | Battery monitor | Scheduled maintenance |
| Redundancy module fault | Module status contact | Alarm |

**Example: SNMP polling of a power status object (illustrative)**

```python
# Illustrative poller. OIDs are vendor-specific; the OID below is a placeholder.
# Behavior and available objects vary by device and firmware.
import time
from pysnmp.hlapi import (getCmd, SnmpEngine, CommunityData,
                          UdpTransportTarget, ContextData,
                          ObjectType, ObjectIdentity)

DEVICES = {"sw-a1": "10.0.1.11", "sw-a2": "10.0.1.12"}
PSU_STATUS_OID = "1.3.6.1.4.1.99999.1.2.1.0"   # placeholder vendor OID

def poll(host):
    it = getCmd(SnmpEngine(),
                CommunityData("public", mpModel=1),   # use SNMPv3 in production
                UdpTransportTarget((host, 161), timeout=2, retries=1),
                ContextData(),
                ObjectType(ObjectIdentity(PSU_STATUS_OID)))
    err_ind, err_stat, _, var_binds = next(it)
    if err_ind or err_stat:
        return None
    return int(var_binds[0][1])

while True:
    for name, ip in DEVICES.items():
        status = poll(ip)
        if status is None:
            print(f"{name}: unreachable")
        elif status != 1:      # 1 = both inputs OK (placeholder semantics)
            print(f"{name}: PSU degraded, status={status}")
    time.sleep(10)
```

Use SNMPv3 with authentication and encryption in production. The community string shown is for illustration only.

### Cable Path Redundancy

#### Concept

**Cable path redundancy** means providing two (or more) physically independent routes between two points so that a single physical event (cut, crush, fire, flood, dig-in, connector failure) cannot sever both. Logical redundancy protocols select which path carries traffic, but physical diversity determines whether the second path survives the same event as the first.

**Levels of path diversity**

| Level | Description | Protects Against |
| --- | --- | --- |
| Diverse cables, same tray/conduit | Two cables in the same pathway | Single cable/connector fault only |
| Diverse trays/conduits, same room | Separate pathways in same area | Local mechanical damage to one pathway |
| Diverse routes, separate building sections | Different corridors/shafts/risers | Fire, flooding, or construction damage in one zone |
| Geographically diverse routes | Different sides of a site or separate rights of way | Site-scale events, excavation damage |

#### Physical Layer Redundancy Patterns

1. **Dual-homed links to two switches** (each end device has two NICs/ports connected to two switches through separate cables).
2. **Ring topologies** (MRP, RSTP rings, DLR): the ring provides two paths between any two nodes. Physical ring closure should use a cable route that is diverse from the rest of the ring, otherwise a single cut can open the ring in two places.
3. **Parallel networks** (PRP): two fully independent LANs, with each frame sent on both; physical independence of LAN A and LAN B, including separate switches, cable trays, and power feeds, is a design requirement.
4. **Link aggregation with member diversity** (LACP/static): members routed through different cable paths and, where possible, to different line cards or chassis.
5. **Dual media types** (copper primary, fiber or wireless backup) to defeat media-specific failure modes such as EMI on copper.

```mermaid
flowchart TB
    subgraph ZONE1[Building Zone 1 - Control Room]
        CR_SWA[Core Switch A]
        CR_SWB[Core Switch B]
    end
    subgraph ZONE2[Building Zone 2 - Process Area]
        PA_SWA[Edge Switch A]
        PA_SWB[Edge Switch B]
        DEV[Dual-homed Controller]
    end
    CR_SWA ===|Route 1: North tray/conduit| PA_SWA
    CR_SWB ===|Route 2: South tray/conduit| PA_SWB
    PA_SWA --- DEV
    PA_SWB --- DEV
    CR_SWA --- CR_SWB
    PA_SWA --- PA_SWB
```

#### Route Separation Guidelines

Separation distances are set by project specifications, local codes, and standards. Common principles (verify against the applicable standard and jurisdiction):

- **Physical separation between redundant routes**: place them in separate trays or conduits, on opposite walls or sides of a corridor, and through different fire compartments where the risk assessment demands it.
- **Segregation from power cables**: separate data from power cabling to limit induced noise, following the segregation guidance of ISO/IEC 11801, EN 50174-2, and the installation guidelines of the relevant fieldbus (for example PROFINET and EtherNet/IP installation guides).
- **Avoid shared chokepoints**: cable entries, penetrations, patch panels, junction boxes, and risers where both paths converge become a single point of failure.
- **Fire protection**: fire-rated cable (circuit integrity), fire stops at penetrations, and route separation through separate fire zones for safety-critical links.
- **Mechanical protection**: armored cable, conduit, or covered tray in areas with vehicle traffic, cranes, or excavation risk.
- **Environmental hazards**: keep redundant routes from sharing exposure to hot surfaces, water, corrosive atmospheres, or vibration sources.

#### Media Selection for Reliability

| Medium | Advantages | Redundancy Considerations |
| --- | --- | --- |
| Shielded copper (Cat 5e/6/6A, industrial M12/RJ45) | Low cost, PoE capable, up to 100 m per segment | Susceptible to EMI, ground loops, and lightning-induced surge; requires careful shielding and grounding |
| Multimode fiber | Immunity to EMI, galvanic isolation, distances to hundreds of meters to a few km | Two fibers per link; use separate cables for A/B paths |
| Single-mode fiber | Long distances (kilometers to tens of km) | Diverse routing for long links is a major cost; consider ring backbones |
| Wireless (as tertiary/backup) | No cable needed | Different failure modes; latency/jitter and security considerations [Inference: suitable only for non-critical or backup paths] |

Fiber isolates ground potential differences and lightning-induced transients, which is frequently the deciding factor for links between buildings or across substations.

#### Connector and Termination Reliability

Many "cable" failures are connector failures. Mitigation:

- Use industrial-grade connectors (M12 D-coded, locked RJ45 with strain relief, IP67 where required).
- Follow termination standards (correct shield termination, strain relief, bend radius).
- Label both ends and use consistent A/B labeling and colors.
- Test at commissioning (certification with a cable tester, OTDR or optical loss test for fiber).
- Include spare patch cords and pre-terminated cables for rapid replacement.

#### Optical Link Budget

A redundant fiber path must independently meet its optical budget. Link loss:

$$L_{link} = \alpha \cdot d + N_{conn} \cdot L_{conn} + N_{splice} \cdot L_{splice}$$

The available margin is:

$$M = P_{TX} - P_{RX,min} - L_{link}$$

**Example**

A multimode link at 1310 nm: $\alpha = 1.0\ \text{dB/km}$, $d = 0.8\ \text{km}$, 4 connectors at 0.5 dB each, 2 splices at 0.1 dB each. Transmit power $-15\ \text{dBm}$, receiver sensitivity $-31\ \text{dBm}$.

$$L_{link} = 1.0 \times 0.8 + 4 \times 0.5 + 2 \times 0.1 = 3.0\ \text{dB}$$



$$M = -15 - (-31) - 3.0 = 13.0\ \text{dB}$$

A margin of several dB (commonly 3 dB or more, an engineering practice rather than a universal rule) should remain after accounting for ageing and repairs. The backup route often has more connectors or greater length than the primary, so it must be checked separately.

#### Signal Path Redundancy Beyond Ethernet

- **Fieldbus trunk redundancy** (PROFIBUS DP redundant lines, FOUNDATION Fieldbus, PROFIBUS PA rings via couplers): dual trunk cables with redundant couplers or segment protectors.
- **4-20 mA and discrete I/O**: dual field wiring to redundant I/O modules for high-integrity loops, with separate cable routes and terminations.
- **Serial (RS-485)**: dual redundant serial buses with automatic line selection.

### Integrated Design Approach

Power and cable redundancy must be designed together. Common combined failures:

- **Shared power for A and B switches**: cable diversity is wasted if both switches lose power together.
- **Shared tray for power and network**: a fire or cut takes out both the energy source and the data path.
- **UPS on one path only**: after a utility outage the "A" network stays alive while "B" dies, leaving effectively single-path operation.
- **PoE-powered edge devices with a non-UPS switch**: the network fabric survives but endpoints die.

**Design Matrix Example (A/B independence)**

| Element | Path A | Path B | Shared? |
| --- | --- | --- | --- |
| AC source | Feeder 1 / Panel A | Feeder 2 / Panel B | No |
| UPS | UPS A | UPS B | No |
| DC PSU | PSU A | PSU B | No |
| Switch | Switch A | Switch B | No |
| Cable tray | North tray | South tray | No |
| Fire compartment | Zone 1 | Zone 2 | No |
| Patch panel | Panel A | Panel B | No |
| Time/NTP source | GPS + NTP-1 | GPS + NTP-2 | Review |
| Cooling | HVAC unit 1 | HVAC unit 2 | Review |

Any row marked "Yes" is a common-cause vulnerability that must be justified or removed.

### Availability Modelling

For two independent parallel elements with availability $A_1$ and $A_2$:

$$A_{parallel} = 1 - (1 - A_1)(1 - A_2)$$

For elements in series (a chain of dependencies):

$$A_{series} = \prod_{i=1}^{n} A_i$$

**Example**

A path consists of a PSU ($A = 0.9995$), a switch ($A = 0.9998$), and a cable segment ($A = 0.9999$), in series. Each of two independent paths has:

$$A_{path} = 0.9995 \times 0.9998 \times 0.9999 \approx 0.9992$$

Two parallel paths:

$$A_{sys} = 1 - (1 - 0.9992)^2 = 1 - 6.4 \times 10^{-7} \approx 0.99999936$$

Now add a shared component with $A_{shared} = 0.9999$ (for example, a common UPS or a shared tray):

$$A_{total} = A_{shared} \cdot A_{sys} \approx 0.9999 \times 0.99999936 \approx 0.99989936$$

The shared element limits system availability to about 0.9999 regardless of how much the redundant paths improve. This illustrates why independence outweighs component count. These numbers are illustrative, and real values depend on failure data, repair times, and detection coverage.

A first-order beta-factor model for common-cause failure treats a fraction $\beta$ of each element's failure rate $\lambda$ as common to both:

$$\lambda_{CCF} = \beta \lambda$$

Typical $\beta$ values used in safety engineering range from a few percent to over ten percent, depending on the degree of separation and diversity [Inference: application-specific; see IEC 61508-6 for structured estimation].

### Failure Detection and Recovery Behavior

Redundant power and path elements should be paired with logic that detects and reacts to failure:

- **Link loss detection**: link-down interrupts, fast link pulse monitoring, and protocol-level keepalives (for example, RSTP/MRP topology change, BFD in routed segments, PRP supervision frames).
- **Power failure notifications**: relay contacts, SNMP traps, or Modbus/PLC status tags routed over a path that does not depend on the failed power source.
- **Latent fault detection**: periodic tests such as scheduled PSU pull tests, UPS battery discharge tests, and cable path verification (loop tests, link-quality counters such as CRC error rates and optical power levels).
- **Optical diagnostics (DDM/DOM)**: SFP modules report transmit/receive power and temperature, enabling early detection of degrading fiber links before hard failure.

**Example: Link-quality check on a managed switch (illustrative CLI)**

```plaintext
# Vendor CLI syntax varies; this is a generic illustration only.
show interface gigabitethernet 1/1 counters errors
show interface gigabitethernet 1/1 transceiver detail
show power inline
show environment power
```

Track error counters (CRC/FCS, alignment errors), optical Rx power trend, and PSU state in the monitoring system, and alarm on thresholds so degraded but not yet failed redundant elements are repaired before a second failure.

### Testing and Commissioning

**Test plan checklist**

1. **Single PSU removal**: pull each PSU/input in turn while under load; verify no reset, no link loss, and that an alarm is generated.
2. **Feeder loss**: open each AC breaker and each UPS input; verify transfer and alarm behavior, and battery runtime under real load.
3. **Cable cut simulation**: disconnect each primary link and measure recovery time of the network protocol in use; repeat for each ring segment and each dual-homed link.
4. **Simultaneous dual-fault checks (where permitted)**: confirm the system fails to a defined safe state rather than an undefined one.
5. **Restoration behavior**: after restoring a source or link, verify the system returns to normal without a second disturbance (avoid unintended topology reconvergence storms).
6. **Documentation verification**: as-built route drawings match the physical routes; labeling is correct; separate pathways are truly separate.
7. **Periodic re-test**: schedule recurring tests in the maintenance plan since redundancy degrades silently over time.

Behavior in test may vary with device firmware, configuration, and load, so validate on the actual installed configuration.

### Common Pitfalls

| Pitfall | Effect | Prevention |
| --- | --- | --- |
| Both PSUs on the same breaker or phase | One trip removes both | Separate breakers, preferably separate panels/UPS |
| Redundancy module missing; PSUs paralleled directly | Failed PSU drags down output or backfeeds | Use a redundancy module or PSUs specified for parallel operation |
| PSUs loaded above 50 percent each in a 1+1 design | On failure the survivor overloads | Size each PSU for 100 percent of load plus margin |
| No alarm on loss of one power input | Latent single-point failure | Wire alarm contacts/SNMP to SCADA |
| A/B cables in the same tray | One cut kills both | Separate pathways and verify on as-built drawings |
| Converging at one patch panel or junction box | Single failure point | Separate panels, cross-connect only after independent termination |
| Redundant paths with very different lengths or media | Latency asymmetry, budget mismatch | Verify latency and optical budget per path |
| Ring closed through the same route as the ring's main segment | Single cut opens the ring in multiple places | Close the ring via a diverse route |
| Ignoring EMI/ground potential differences on copper | Intermittent errors, damaged ports | Use fiber for inter-building links, proper shielding and bonding |
| Untested UPS batteries | Runtime shorter than expected | Scheduled load tests, battery monitoring |
| Maintenance actions affecting both sides | Human-caused common-cause failure | Work procedures that touch only one side at a time, clear A/B labeling |

### Design Guidelines

- Start from requirements: tolerated outage duration, recovery time, and consequences of loss for each network segment.
- Apply redundancy to the entire chain, from source to endpoint, and document the independence of each element.
- Prefer dual-input devices connected to separate supplies and separate UPS units for critical nodes.
- Size redundant supplies for the full load with margin and verify behavior after a single failure.
- Use diverse physical routes and verify them physically, not only in drawings.
- Match media to environment (fiber for EMI-heavy or inter-building links).
- Alarm and monitor every redundant element, and test them periodically.
- Keep documentation, labeling, and colors consistent to prevent maintenance errors.
- Consider cybersecurity: physical access to shared cabinets and cable pathways is an attack surface, and locked enclosures and monitored access complement redundancy (IEC 62443 physical security requirements).

### Relevant Standards and References

- IEC 62439 series: high-availability automation networks (MRP, PRP, HSR)
- ISO/IEC 11801 and EN 50173: generic cabling systems
- EN 50174-1/-2/-3: cabling installation, planning, and practices
- IEC 61918 and vendor installation guides: industrial communication cabling (PROFINET, EtherNet/IP, and others)
- IEC 61643: surge protective devices
- IEC 62040: uninterruptible power systems
- IEC 61508 and IEC 61511: functional safety and common-cause failure treatment
- IEC 62443: industrial cybersecurity, including physical protection
- NFPA 70 (NEC), IEC 60364: electrical installation rules (jurisdiction dependent)

**Conclusion**

Power supply and cable path redundancy gives logical redundancy protocols a physical foundation that can actually survive faults. Effective designs duplicate every stage of the power chain (feeder, UPS, PSU, device input) and every stage of the communication path (port, cable, pathway, termination), while eliminating shared elements that reintroduce single points of failure. Monitoring, alarming, and periodic testing keep the redundancy real over the lifetime of the installation.

**Related Topics**

- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Media Redundancy Protocol (MRP) and Ring Topologies
- Device Level Ring (DLR)
- Rapid Spanning Tree Protocol (RSTP) Convergence
- Link Aggregation and Dual-Homing
- UPS Architectures and Battery Management
- 24 VDC Power Distribution and Redundancy Modules
- Fiber Optic Link Budgeting and DDM/DOM Diagnostics
- Grounding, Bonding, and EMC in Industrial Networks
- Common-Cause Failure Analysis and Beta-Factor Modelling
- Industrial Cabling Standards and Route Segregation
- Physical Security for Industrial Network Infrastructure