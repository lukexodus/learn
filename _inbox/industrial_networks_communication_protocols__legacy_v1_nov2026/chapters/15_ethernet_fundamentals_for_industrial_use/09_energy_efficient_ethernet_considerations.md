## Energy Efficient Ethernet Considerations

### Overview

Energy Efficient Ethernet (EEE) is defined by IEEE 802.3az (2010, now integrated into IEEE 802.3). It lets an Ethernet link drop its PHY transmitters and receivers into a low-power state during idle periods and wake them quickly when data arrives. It was designed for enterprise and data-center networks, where traffic is bursty and links are idle most of the time.

Industrial networks have different priorities: determinism, bounded latency, low jitter, predictable failover, and precise time synchronization. EEE trades a small, variable wake-up delay for lower idle power. Whether that trade is acceptable depends on the traffic class, the protocol, and the network zone.

**Key Points**

- EEE saves power only when the link has idle gaps longer than the sleep and wake overhead.
- EEE adds wake-up latency and potential jitter to the first frame after an idle gap, on every hop that is in Low Power Idle (LPI).
- EEE operates independently per direction, which can create path asymmetry and degrade IEEE 1588 (PTP) accuracy.
- EEE is negotiated through auto-negotiation, so forced-speed links do not use it.
- A common industrial policy is to disable EEE on real-time and synchronized segments, and to enable it only on validated, non-deterministic segments.

### Standards Foundation

IEEE 802.3az added the Energy-Efficient Ethernet mechanism (Clause 78) and the LPI signaling for the following PHY types. Later amendments extended it.

| PHY / Interface | IEEE 802.3 Clause | EEE Support |
| --- | --- | --- |
| 100BASE-TX | 24/25 | Yes (802.3az) |
| 1000BASE-T | 40 | Yes (802.3az) |
| 10GBASE-T | 55 | Yes (802.3az) |
| 1000BASE-KX, 10GBASE-KX4, 10GBASE-KR | 70/71/72 | Yes (backplane, 802.3az) |
| 2.5GBASE-T / 5GBASE-T | 126 | Yes (802.3bz) |
| 25GBASE-T / 40GBASE-T | 113 | Yes (802.3bq) |
| 40G/100G optical and backplane | various | Fast-wake LPI added by later amendments (802.3bj, 802.3bm) |
| 10BASE-Te | 14 (modified) | Reduced-amplitude 10BASE-T variant, not LPI-based |
| 100BASE-FX, 1000BASE-X optical | 26 / 36–38 | Not covered by 802.3az |
| Single-Pair Ethernet (10BASE-T1L, 10BASE-T1S, 100BASE-T1, 1000BASE-T1) | 146/147, 96, 97 | [Unverified] Varies by PHY type and amendment; verify against the specific PHY datasheet |

**Industrial relevance:** Most field-level devices (I/O modules, drives, controllers) use 100BASE-TX. They may use PHYs that technically support EEE, but vendors frequently disable or omit it. EEE is most likely to appear in the following places:

- Commercial off-the-shelf PC NICs (industrial PCs, HMIs, engineering workstations)
- Managed switches with 1000BASE-T or 10GBASE-T ports
- Industrial switches with a vendor "green" or "power-efficient" feature

### Operating Principle

#### Low Power Idle (LPI)

When the MAC has nothing to send, the transmit side asserts LPI after a configurable idle timer expires. The PHY then moves through a defined sequence of states.

1. **Sleep (Ts):** The transmitter signals to the link partner that it is entering LPI.
2. **Quiet (Tq):** Most of the transmit and receive circuitry is powered down.
3. **Refresh (Tr):** Short periodic bursts of signaling keep the link alive and let the receiver keep its timing recovery and equalizer/echo-canceller state.
4. **Wake (Tw):** When a frame is queued (LPI de-asserted), the transmitter sends wake signaling. After Tw elapses, the link returns to Active and the frame is transmitted.

Because the link is full duplex and each direction has its own transmitter, each direction enters and exits LPI independently. This is why EEE is described as asymmetric.

```mermaid
stateDiagram-v2
    [*] --> Active
    Active --> Sleep : Tx idle timer expires, LPI asserted
    Sleep --> Quiet : Ts elapsed
    Quiet --> Refresh : Tq elapsed
    Refresh --> Quiet : Tr elapsed, no data queued
    Quiet --> Wake : Frame queued, LPI de-asserted
    Refresh --> Wake : Frame queued, LPI de-asserted
    Wake --> Active : Tw elapsed
    Sleep --> Wake : Frame queued during sleep, sleep completes first
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="eee_t eee_d">
<title id="eee_t">EEE Low Power Idle Timeline (svg_diagram)</title>
<desc id="eee_d">Timeline of one transmit direction showing Active, Sleep, Quiet, Refresh and Wake phases and the corresponding power level.</desc>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">EEE Low Power Idle Timeline (svg_diagram)</text>
<text x="40" y="44" font-family="Arial, sans-serif" font-size="11" fill="#333333">PHY state (one transmit direction)</text>
<rect x="40" y="50" width="120" height="36" fill="#cfe8cf" stroke="#555555" />
<text x="100" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Active</text>
<rect x="160" y="50" width="50" height="36" fill="#f6d7a7" stroke="#555555" />
<text x="185" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ts</text>
<rect x="210" y="50" width="130" height="36" fill="#dddddd" stroke="#555555" />
<text x="275" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Quiet (Tq)</text>
<rect x="340" y="50" width="30" height="36" fill="#bcd4f6" stroke="#555555" />
<text x="355" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tr</text>
<rect x="370" y="50" width="130" height="36" fill="#dddddd" stroke="#555555" />
<text x="435" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Quiet (Tq)</text>
<rect x="500" y="50" width="30" height="36" fill="#bcd4f6" stroke="#555555" />
<text x="515" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tr</text>
<rect x="530" y="50" width="110" height="36" fill="#dddddd" stroke="#555555" />
<text x="585" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Quiet (Tq)</text>
<rect x="640" y="50" width="40" height="36" fill="#f4b6b6" stroke="#555555" />
<text x="660" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tw</text>
<rect x="680" y="50" width="60" height="36" fill="#cfe8cf" stroke="#555555" />
<text x="710" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Active</text>
<text x="40" y="112" font-family="Arial, sans-serif" font-size="11" fill="#333333">Relative PHY power</text>
<line x1="40" y1="130" x2="740" y2="130" stroke="#999999" stroke-dasharray="4 4" />
<line x1="40" y1="190" x2="740" y2="190" stroke="#999999" stroke-dasharray="4 4" />
<text x="744" y="134" font-family="Arial, sans-serif" font-size="10" fill="#333333" text-anchor="end" dy="-4">P_active</text>
<text x="744" y="194" font-family="Arial, sans-serif" font-size="10" fill="#333333" text-anchor="end" dy="14">P_LPI</text>
<polyline points="40,130 160,130 210,190 340,190 342,160 368,160 370,190 500,190 502,160 528,160 530,190 640,190 680,130 740,130" fill="none" stroke="#1f5fbf" stroke-width="2.5" />
<line x1="660" y1="236" x2="660" y2="196" stroke="#b22222" stroke-width="1.5" />
<polygon points="660,194 655,204 665,204" fill="#b22222" />
<text x="660" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b22222">Frame queued: wake starts</text>
<text x="40" y="276" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ts = sleep time, Tq = quiet time, Tr = refresh time, Tw = wake time</text>
<text x="40" y="292" font-family="Arial, sans-serif" font-size="11" fill="#333333">Frame latency penalty is approximately Tw (plus remaining Ts if the frame arrives during sleep)</text>
</svg>

#### Approximate Timing Parameters

The following values are commonly cited approximations. [Unverified] Exact normative values are in Clauses 24, 40, 55, and 78 of IEEE 802.3, and PHY datasheets differ in practice.

| PHY | Sleep time (Ts) | Wake time (Tw) | Quiet / Refresh behavior |
| --- | --- | --- | --- |
| 100BASE-TX | ≈200 µs | ≈20–30 µs | Long quiet period with short periodic refresh |
| 1000BASE-T | ≈182 µs | ≈16.5 µs | Long quiet period with short periodic refresh |
| 10GBASE-T | ≈2.9 µs | ≈4.2 µs | Shorter quiet and refresh intervals |

#### Negotiation and Control

1. **Auto-negotiation:** EEE capability is advertised during auto-negotiation, for example with Clause 28 next pages or the Clause 45 EEE registers. EEE is used only if both link partners advertise a common EEE-capable speed. Forced-speed, auto-negotiation-disabled links therefore do not use EEE.
2. **EEE registers (Clause 45):** EEE capability (MMD 3, register 3.20), EEE advertisement (MMD 7, register 7.60), and link partner EEE advertisement (MMD 7, register 7.61). [Inference] Register access paths differ by PHY and driver.
3. **LLDP EEE TLV:** The Link Layer Discovery Protocol (LLDP, IEEE 802.1AB) carries an IEEE 802.3 organizationally specific EEE TLV. It lets link partners exchange system wake-time capabilities (Tx and Rx wake time, fallback receive wake time, echo values) so each side can tune its LPI behavior.
4. **Tx idle timer (LPI entry policy):** How long the MAC waits before asserting LPI is an implementation choice. It is often adjustable (for example `tx-timer` in Linux ethtool). Short timers increase LPI usage and add more wake events. Long timers reduce savings and wake events.
5. **Frame coalescing:** Some switch silicon buffers small frames to lengthen idle gaps. This increases savings but adds deliberate latency, which is unsuitable for deterministic traffic.

**Key Points**

- LPI does not drop the link. Link status remains "up" while in LPI.
- Wake time is incurred by the first frame after an idle gap. The worst case can approach Ts + Tw if a frame arrives right after LPI assertion, because the sleep signaling must complete before wake begins. [Inference] Verify against the PHY datasheet.

### Energy Model and Savings Estimate

Let $P_{active}$ be PHY power in the active state and $P_{LPI}$ the average power in LPI (including the refresh duty cycle). With $f_{LPI}$ as the fraction of time the link spends in LPI:

$$P_{avg} = f_{LPI}\,P_{LPI} + (1 - f_{LPI})\,P_{active}$$

The fractional saving relative to always-active operation is:

$$S = \frac{P_{active} - P_{avg}}{P_{active}} = f_{LPI}\left(1 - \frac{P_{LPI}}{P_{active}}\right)$$

An approximation for $f_{LPI}$ with link utilization $\rho$ (fraction of time carrying frames), $\lambda$ the number of LPI entries per second, and $T_{timer}$ the Tx idle timer:

$$f_{LPI} \approx \max\left(0,\; 1 - \rho - \lambda\,(T_{timer} + T_s + T_w)\right)$$

A necessary condition for any benefit is that the idle gap exceeds the overhead:

$$T_{gap} > T_{timer} + T_s + T_w$$

#### Why Cyclic Industrial Traffic Is a Poor Fit

Consider a 100BASE-TX link carrying a 1 ms cyclic real-time frame. With $T_s \approx 200$ µs, $T_w \approx 30$ µs, and $T_{timer} = 100$ µs:

- $\rho \approx 0.01$ (a short frame every 1 ms)
- $\lambda = 1000$ entries per second
- $f_{LPI} \approx 1 - 0.01 - 1000 \times 330\ \mu s \approx 0.66$

The link spends about 66% of its time in LPI, but every cycle pays the wake delay on every LPI hop. With a 250 µs cycle, the idle gap (about 240 µs) is shorter than $T_{timer} + T_s + T_w$ (330 µs). The link repeatedly begins entering LPI and then wakes again, adding latency and jitter with little or no saving.

**Example**

Estimate for 200 gigabit copper ports in a plant office and utility network. The power figures are illustrative.

- $P_{active} = 0.45$ W per port, $P_{LPI} = 0.15$ W per port, $f_{LPI} = 0.85$
- Saving per port: $0.85 \times (0.45 - 0.15) = 0.255$ W
- Total: $0.255 \times 200 = 51$ W
- Annual energy: $51 \times 8760 / 1000 \approx 447$ kWh
- At $0.12/kWh: about $54 per year

**Conclusion of the example:** Direct energy savings from EEE on a typical industrial network are small compared with the cost of an unplanned production stoppage. EEE should be judged first on its risk to determinism, and only second on its energy benefit.

### Industrial Considerations

#### Latency and Jitter

- Each LPI hop can add up to roughly Tw (and in the worst case Ts + Tw) to the first frame after idle.
- In a line topology, which is common with daisy-chained industrial switches embedded in devices, latency adds per hop. Six 100BASE-TX hops each waking from LPI could add on the order of 120–180 µs of one-way delay for the first frame.
- The added delay varies from cycle to cycle depending on which hops happened to be in LPI, so the result is jitter, not just a constant offset.
- Store-and-forward switching may hide part of Tw for large frames if the egress wake begins during ingress reception. Small cyclic frames (for example 64 bytes at 100 Mb/s take about 5–7 µs) cannot hide it. [Inference] Wake initiation timing is implementation-specific.

#### Time Synchronization (IEEE 1588 / 802.1AS)

The Precision Time Protocol (PTP, IEEE 1588) synchronizes clocks by exchanging timestamped messages, and it assumes that forward and reverse path delays are symmetric.

$$\text{offset error} = \frac{d_{master\to slave} - d_{slave\to master}}{2}$$

- EEE wakes each direction independently, so a Sync message and a Delay_Req (or Pdelay) message can see different wake delays.
- With a wake asymmetry of 16.5 µs (1000BASE-T class), the offset error can reach about 8 µs. That is far larger than the sub-microsecond targets used in motion control, power-system, and telecom profiles.
- Low-rate PTP messages (for example 1 Hz Sync) almost always find the link in LPI.
- [Inference] If a PHY or MAC timestamps before the wake delay is incurred, the delay is not captured in the timestamp and appears as uncompensated error.
- **Recommendation:** disable EEE on every port in a PTP path (master, boundary clocks, transparent clocks, slaves).

#### Time-Sensitive Networking (TSN) and Scheduled Traffic

Time-Sensitive Networking (TSN) uses mechanisms such as the IEEE 802.1Qbv time-aware shaper to open and close egress gates on a schedule. A scheduled window can arrive when the port is in LPI, so the schedule's latency guarantees no longer hold. Disable EEE on all TSN-scheduled ports.

#### Link Failure Detection and Redundancy

Redundancy protocols such as the Media Redundancy Protocol (MRP, IEC 62439-2), Rapid Spanning Tree Protocol (RSTP), Parallel Redundancy Protocol (PRP), and High-availability Seamless Redundancy (HSR) rely on prompt detection of link loss or loss of frames.

- [Inference] While in the quiet phase, a receiver learns of a broken cable at the next refresh interval or at its signal-loss detection, which may be slower than detection during active transmission. This can lengthen failover time.
- Link flaps caused by EEE interoperability problems can trigger unnecessary topology changes or ring reconfigurations.

#### Interoperability and Negotiation Behavior

- Combinations of NIC, PHY, and switch silicon from different vendors can show intermittent packet loss, short link drops, or renegotiation under low traffic loads when EEE is enabled. [Unverified] Occurrence is device- and firmware-specific.
- Some devices enable EEE or vendor "Green Ethernet" by default after a firmware upgrade or OS driver update. [Inference] This can silently change network behavior.
- Because 1000BASE-T requires auto-negotiation, gigabit links in an industrial plant often negotiate EEE unless it is explicitly disabled.

#### Protocol-Specific Guidance

| Protocol / Technology | Typical requirement | EEE implication |
| --- | --- | --- |
| PROFINET IRT | Sub-microsecond jitter, scheduled communication | Disable EEE end to end |
| PROFINET RT | Cycle of roughly 1–512 ms with watchdog timeouts | Disable on controller-to-device paths; wake delay may consume the jitter budget at short cycles |
| EtherCAT | Cycles of roughly 31.25 µs to several ms, ns-level Distributed Clocks | Disable EEE on the master NIC and all in-path switches; slave controllers are typically 100BASE-TX without EEE [Inference] |
| SERCOS III, CC-Link IE TSN, POWERLINK | Deterministic cyclic or scheduled traffic | Disable EEE |
| EtherNet/IP (CIP) implicit I/O | Requested Packet Interval typically 2–100 ms | Disable on I/O paths; CIP Sync (PTP) paths require EEE disabled |
| IEC 61850 GOOSE and Sampled Values | Millisecond-class transfer times, continuous sample streams, PRP/HSR | Disable EEE |
| Modbus TCP, polled SCADA | Tolerant, typically tens to hundreds of ms | Low risk, but validate |
| OPC UA, MQTT telemetry, historians | Tolerant of ms-level variation | EEE generally acceptable |
| IP cameras, engineering workstations, office traffic | Best-effort | EEE generally acceptable |

#### Thermal and Reliability Effects

- Lower PHY dissipation reduces heat inside fanless DIN-rail switches and enclosures, which is relevant at high ambient temperatures.
- The benefit is real mainly for 1000BASE-T and 10GBASE-T ports. For 100BASE-TX, savings per port are small. [Unverified] Power figures vary widely by silicon.

#### Power over Ethernet (PoE)

LPI changes only the data-signal activity of the PHY. DC power delivery under IEEE 802.3af/at/bt continues independently of the PHY's LPI state. EEE therefore does not by itself remove PoE power from powered devices such as cameras and wireless access points.

#### Monitoring and Visibility

- Check the EEE state per port, including whether the link partner advertises EEE and whether EEE is active.
- Collect LPI entry counters where the NIC or switch exposes them. Counter names and availability are vendor-specific.
- Use LLDP to inspect EEE TLVs (wake-time values) in port neighbor data.

### Related Energy-Saving Mechanisms

EEE is only one of several mechanisms. Others may deliver larger savings with fewer determinism risks.

- **Vendor "Green Ethernet" features:** Cable-length-adaptive transmit power, link-down power-down, and idle-port power gating. These are non-standard, vary by vendor, and can have effects similar to EEE. Check them separately.
- **Administrative shutdown of unused ports:** Reduces power and also reduces attack surface. Pair it with port security policy.
- **Device-level energy management:** PROFIenergy (PROFINET profile) and similar controller-driven commands put drives, I/O, and robots into defined pause states during production breaks. This usually saves much more than link-level EEE.
- **Standards-driven energy management:** ISO 50001 energy management systems and OPC UA-based energy data models for plant-level monitoring.
- **Low-power physical layers:** 10BASE-Te (reduced amplitude) and Single-Pair Ethernet variants such as 10BASE-T1L, designed for low power by their physical layer specification.
- **Hardware selection:** Efficient switching silicon, appropriate port counts, and avoiding 10GBASE-T where fiber or DAC is possible, since 10GBASE-T is among the most power-hungry copper PHYs.

### Deployment Decision Framework

```mermaid
flowchart TD
    A["Port or segment under review"] --> B{"Carries real-time cyclic or scheduled traffic?"}
    B -- "Yes" --> X["Disable EEE"]
    B -- "No" --> C{"In a PTP or TSN path?"}
    C -- "Yes" --> X
    C -- "No" --> D{"Part of a redundancy ring or safety path?"}
    D -- "Yes" --> X
    D -- "No" --> E{"Link partners validated with EEE enabled?"}
    E -- "No" --> F["Validate interoperability, latency and stability in a test setup"]
    F --> E
    E -- "Yes" --> G["Enable EEE with documented configuration and monitoring"]
```

#### Recommended Policy by Network Zone

| Zone | Typical devices | EEE policy |
| --- | --- | --- |
| Field / cell level | Controllers, I/O, drives, motion, robots | Disable |
| Cell/area aggregation | Industrial switches, ring topologies | Disable |
| Time-synchronized or TSN segments | PTP grandmaster, boundary clocks, TSN bridges | Disable |
| Supervisory (SCADA, HMI, historian) | Servers and clients | Optional; validate before enabling |
| Plant IT / enterprise-style access | Office PCs, VoIP, cameras, Wi-Fi APs | Enable acceptable |
| Backbone or uplinks | Aggregation and core links | Generally disable (high utilization, little idle time, small benefit) |

### Configuration Examples

#### Linux: Inspect and Disable EEE

**Example**

```bash
# Show EEE state on an interface
ethtool --show-eee eth0

# Disable EEE
sudo ethtool --set-eee eth0 eee off

# Tune the Tx LPI behavior on a NIC/driver that supports it (not all do)
sudo ethtool --set-eee eth0 eee on tx-lpi on tx-timer 1000
```

**Output**

The exact format varies by ethtool version and driver.

```text
EEE settings for eth0:
        EEE status: enabled - active
        Tx LPI: 1000 (us)
        Supported EEE link modes:  100baseT/Full
                                   1000baseT/Full
        Advertised EEE link modes: 100baseT/Full
                                   1000baseT/Full
        Link partner advertised EEE link modes:  100baseT/Full
                                                 1000baseT/Full
```

After disabling, the status should show EEE as disabled and no link mode advertised.

Make the setting persistent so it survives reboot and link renegotiation. One approach is a systemd unit:

```ini
# /etc/systemd/system/disable-eee@.service
[Unit]
Description=Disable EEE on %I
After=sys-subsystem-net-devices-%i.device
BindsTo=sys-subsystem-net-devices-%i.device

[Service]
Type=oneshot
ExecStart=/usr/sbin/ethtool --set-eee %I eee off

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl enable --now disable-eee@eth0.service
```

#### Linux: Audit All Interfaces

```bash
#!/usr/bin/env bash
# Report EEE status for every physical interface
for dev in /sys/class/net/*; do
  ifc=$(basename ''$dev")
  [ -e "$dev/device" ] || continue   # skip virtual interfaces
  status=$(ethtool --show-eee ''$ifc" 2>/dev/null | awk -F': ' '/EEE status/ {print $2}')
  printf '%-12s %s\n' "$ifc'' ''${status:-unsupported}"
done
```

#### Windows: Adapter Property

The property display name and values depend on the NIC driver.

```powershell
# List advanced properties that mention EEE
Get-NetAdapterAdvancedProperty -Name "Ethernet" | Where-Object DisplayName -match "Energy|EEE|Green"

# Disable (use the DisplayName and DisplayValue reported above)
Set-NetAdapterAdvancedProperty -Name "Ethernet" -DisplayName "Energy Efficient Ethernet" -DisplayValue "Disabled"
```

#### Managed Switch (Cisco IOS-style)

Command names and defaults are platform- and software-dependent. Check the platform's configuration guide.

```text
interface GigabitEthernet1/0/10
 description PLC-cell-uplink
 no power efficient-ethernet
!
interface GigabitEthernet1/0/20
 description Office-access
 power efficient-ethernet auto
```

### Validation and Testing Procedure

1. **Baseline:** Record current EEE state on every NIC and switch port in the segment (audit script, switch inventory, LLDP).
2. **Latency and jitter test:** Use a traffic generator or a hardware-timestamping tester to send periodic frames matching the real cycle time and frame size (for example 64–128 bytes every 1 ms). Measure one-way or round-trip latency and jitter with EEE off, then on.
3. **Idle-gap test:** Send single frames after idle periods of 10 µs, 100 µs, 1 ms, 10 ms, and 100 ms, and note the latency step when LPI engages.
4. **Time-sync test:** With EEE on and off, record the PTP offset-from-master and path delay statistics over at least several hours, and compare maximum offsets against the application's requirement.
5. **Redundancy test:** Pull a cable in the quiet state and in the active state, and measure ring recovery or failover time in both cases.
6. **Stability soak test:** Run at low traffic for 24–72 hours and monitor link-flap, CRC, and renegotiation counters.
7. **Power measurement:** If energy is the objective, measure with an inline meter at realistic load, not from datasheet values. Compare the result against the risk found in steps 2–6.
8. **Document:** Record the validated NIC/switch/firmware combinations and the approved EEE state in the configuration baseline.

### Troubleshooting

| Symptom | Likely EEE-related cause | Action |
| --- | --- | --- |
| Periodic extra latency of tens of µs on the first frame after quiet | Wake time on LPI hops | Disable EEE on the path; confirm using on/off latency tests |
| Cyclic I/O watchdog or "device lost" faults at low or bursty load only | Wake delay plus jitter, or EEE interoperability drops | Disable EEE on controller NIC and in-path switches |
| PTP offset wanders or shows steps, worse at low message rates | Wake asymmetry between directions | Disable EEE on all PTP-path ports |
| Link renegotiates or flaps at low utilization | EEE/PHY interoperability | Update firmware or drivers, or disable EEE on that link |
| Ring recovery slower than specified | Slower loss detection in LPI quiet state [Inference] | Disable EEE on ring ports and retest |
| EEE re-enabled after reboot or upgrade | Default re-applied by driver, OS, or firmware | Persist the setting; audit after every update |
| No energy saving observed | Cyclic traffic shorter than $T_{timer} + T_s + T_w$, or link partner not advertising EEE | Check EEE status on both sides and traffic pattern |

### Design Guidelines

1. Treat EEE as disabled by default in OT zones and enable it only where validated.
2. Disable EEE on controller, soft-PLC, motion, and EtherCAT-master NICs. PCs often have it enabled by default.
3. Disable EEE end to end on any path used for PTP, TSN, or isochronous traffic.
4. Disable EEE on ring and redundancy ports, and re-verify failover times.
5. Include EEE in configuration baselines, change management, and firmware upgrade checks.
6. Include EEE status in factory and site acceptance test checklists.
7. Prefer device-level and port-level power management (PROFIenergy, shutting down unused ports) over link-level EEE for energy goals.
8. For fiber links, EEE under 802.3az is not applicable, so plan savings elsewhere.
9. Always verify behavior on the actual hardware combination. EEE behavior may vary by PHY, firmware, and driver version.

**Conclusion**

EEE can reduce idle power on bursty, best-effort links, but its wake-up latency, per-direction asymmetry, and interoperability variation conflict with the determinism, synchronization accuracy, and fast-failover needs of industrial control networks. A sound industrial approach is to disable EEE by default across control, synchronization, and redundancy segments. Enable it selectively on supervisory and office-type links after measurement, and pursue larger energy savings through device-level energy management and the shutdown of unused ports.

**Related Topics**

- IEEE 802.3az Clause 78 LPI signaling and PHY-specific timing
- Auto-negotiation (Clause 28 and Clause 45 EEE registers)
- LLDP EEE TLV and fast-wake negotiation
- IEEE 1588 PTP and IEEE 802.1AS timing accuracy and path asymmetry
- Time-Sensitive Networking (802.1Qbv, 802.1Qci, 802.1CB)
- Media redundancy (MRP, RSTP, PRP, HSR) and failover timing
- PROFIenergy and plant-level energy management (ISO 50001)
- Single-Pair Ethernet (10BASE-T1L, 10BASE-T1S) power characteristics
- PoE (IEEE 802.3af/at/bt) in industrial deployments
- Thermal design for fanless industrial switches
- Network baseline configuration and audit automation