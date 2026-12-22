## PROFIBUS Testers, Analyzers, and Signal Quality Measurement


### Scope and Terminology

This reference covers the instruments and methods used to verify, monitor, and troubleshoot the physical layer and data link layer of PROFIBUS networks.

- **Physical layer (PHY):** For PROFIBUS DP, the RS-485 (TIA/EIA-485) electrical layer. For PROFIBUS PA, the Manchester Bus Powered (MBP) layer of IEC 61158-2 at 31.25 kbit/s.
- **Tester (physical layer tester):** A handheld or portable instrument that measures electrical parameters such as signal amplitude, signal shape, noise, and termination, and usually rates the results against pass/fail limits.
- **Analyzer (protocol analyzer):** A device or software tool that captures telegrams and decodes them, showing services, addresses, diagnostics, and timing.
- **Oscilloscope:** A general-purpose instrument for inspecting the bus waveform directly, ideally with differential or isolated probes.
- **Cable tester:** An unpowered tool for continuity, shorts, shield integrity, and cable length (often with TDR, time-domain reflectometry).
- **Live list:** The list of stations detected on the bus.
- **Permanent monitoring (online diagnostics):** Continuous measurement and logging of bus quality during operation, with alarms or trend data.

Values below are commonly published figures and typical practice. Pass/fail bands and measurement methods differ between vendors and instruments, so always use the thresholds in the instrument documentation and the project specification. Behavior may vary between devices and firmware versions.

---

### Why Measure: Failure Mechanisms

Most PROFIBUS communication faults originate in the physical layer. Typical mechanisms:

| Mechanism | Physical effect | Measurable symptom |
| --- | --- | --- |
| Missing or extra termination | Reflections, wrong idle voltage | Ringing, low or high idle differential voltage |
| Spurs or stubs above the permitted length | Impedance discontinuity | Distorted edges, reduced amplitude at some stations |
| A/B swapped | Inverted polarity | Station missing from live list |
| Poor shield contact or grounding faults | Coupled noise | Noise bursts, retries |
| Excessive cable length or wrong cable | Attenuation, distortion | Low amplitude at far stations |
| Defective transceiver or connector | Reduced drive capability | Low amplitude from one station |
| EMC coupling from drives and contactors | Noise bursts | Errors correlated with switching events |

Measurement turns these from intermittent mysteries into documented findings. Before measuring, confirm the network is built per the installation rules (cable type A, two powered terminators per segment, 360° shield contact, EMC separation).

---

### Instrument Classes

| Instrument | Layer examined | Typical use | Key limitation |
| --- | --- | --- | --- |
| Cable tester (with TDR) | Passive cabling | Installation acceptance, locating opens and shorts | Does not test live signals |
| Physical layer tester (DP) | Electrical signals | Commissioning, fault finding, acceptance report | Rates signal, not application logic |
| Oscilloscope with differential probe | Waveforms | Detailed investigation of edges, ringing, noise | Needs skill, and bus traffic must be triggered correctly |
| Protocol analyzer | Data link and application | Telegram decoding, timing, diagnostics | Cannot always reveal marginal analog signal quality |
| Combined tester/analyzer | Both | Field service | Higher cost |
| Permanent diagnostic module | Both, continuous | Condition monitoring | Needs integration and baselining |
| PA tester | MBP physical layer, supply | PA commissioning | Device-specific limits |

Instruments that combine a physical layer test with a protocol view are most practical in the field, because a bad signal and its effect on telegrams can be seen together.

---

### Cable and Passive Tests

Perform these first, with devices unpowered or disconnected. A cable tester with TDR can add length measurement and fault location.

**Typical checks**

- Conductor continuity for A and B through every connector.
- No short between A and B, and no short from either to the shield.
- Shield continuity end to end.
- Correct polarity (red wire to pin 3 / B, green wire to pin 8 / A).
- Cable length matches the design, within the tester's accuracy.
- Termination resistance. With two terminators ON and devices disconnected, A-to-B resistance is roughly $220 \parallel 220 = 110\ \Omega$. A single terminator reads about 220 Ω, and three or more reads well below 110 Ω. [Inference: the exact value depends on the terminator design and tester.]

**TDR basics**

A TDR sends a fast pulse down the cable and measures reflections. The distance to a discontinuity is:

$$d = \frac{v_p \cdot c \cdot t}{2}$$

Here $d$ is the distance to the event, $v_p$ is the cable's relative propagation velocity (a fraction of the speed of light $c$, from the cable data sheet), and $t$ is the measured round-trip delay.

**Example**

A TDR shows a reflection after $t = 1.2\ \mu s$ on a cable with $v_p = 0.66$ and $c = 3 \times 10^8$ m/s.

$$d = \frac{0.66 \times 3\times10^{8} \times 1.2\times10^{-6}}{2} \approx 119\ \text{m}$$

**Output**

The discontinuity (for example an unexpected stub, damaged section, or open connector) is about 119 m from the tester. The accuracy depends on the correct $v_p$ value, so use the manufacturer's figure.

---

### Live Signal Quality Measurement (DP, RS-485)

#### Idle Level Check

With both terminators powered and no traffic, the A-to-B differential should sit near the divider value of the active terminator network:

$$V_{AB,idle} = V_P \cdot \frac{R_{term}}{R_{up} + R_{term} + R_{down}} = 5\ \text{V} \cdot \frac{220}{390 + 220 + 390} = 1.1\ \text{V}$$

Device loading lowers this slightly. A much lower value suggests a missing terminator or VP supply, extra termination, or a short. A value near 0 V suggests a short or no terminator supply.

#### Signal Amplitude

Measure the differential amplitude of telegrams as seen at several stations, not only at the master.

- The RS-485 receiver threshold is about ±200 mV, but practical designs need much larger margin.
- Amplitude should be comparable at all stations and not fall off sharply at the far end.
- Differences between stations indicate attenuation, discontinuities, or a weak transmitter.

Many testers report levels for A, B, and the differential signal (often as $U_A$, $U_B$, and $U_{AB}$) per station, with limits for each. Their reference ranges differ by product, so use the tester's own classification. [Inference]

#### Signal Shape and Reflections

Capture the differential waveform with an oscilloscope or the tester's scope function.

- **Clean:** Fast, monotonic edges with limited overshoot.
- **Ringing or overshoot:** Reflections from spurs, wrong termination, or impedance changes.
- **Rounded or slow edges:** Excess capacitance (too many devices, long spurs, wrong cable).
- **Plateau steps on edges:** A discontinuity partway down the segment.
- **Asymmetric A/B waveforms:** Transceiver fault or grounding issue.

Compare waveforms from near and far stations. Reflection patterns that change with station position help locate the fault.

#### Edge Timing and Bit Distortion

The bit width at the baud rate is:

$$T_{bit} = \frac{1}{f_{baud}}$$

At 1.5 Mbit/s, $T_{bit} \approx 667\ \text{ns}$. Rise time, bit-width jitter, and eye closure all shrink the safe sampling window. Because receivers typically sample near the middle of each bit, distortion that moves transitions by a large fraction of $T_{bit}$ causes errors. [Inference: practical acceptance limits are tester-defined.]

#### Noise Measurement

- Measure the idle line for noise amplitude and bursts.
- Correlate bursts with plant events: drive start/stop, contactor switching, welding, radio use.
- Check differential noise separately from common-mode noise. High common-mode voltage indicates ground potential difference or poor shielding, and fiber isolation may be needed.

#### Common-Mode Voltage and Ground Potential Differences

Measure the voltage between the signal reference and local ground at several locations. A large AC or DC difference suggests ground offsets or shield currents. RS-485 transceivers tolerate a limited common-mode range (commonly -7 V to +12 V). [Inference: check the transceiver data sheet.]

#### Oscilloscope Setup Practice

- Use a differential probe or a battery-powered isolated scope. A grounded single-ended scope probe on a differential bus can create ground loops or damage inputs.
- Trigger on the start of a telegram or on a falling edge. For a repeating pattern, trigger from a known master request.
- Set the time base so several bits are visible (for example about 1 µs/div at 1.5 Mbit/s).
- Use bandwidth and probe attenuation appropriate for the baud rate. For 12 Mbit/s a bandwidth of at least 100 MHz is a reasonable minimum. [Inference]
- Measure at several points: at the master, at the farthest station, and at a mid-segment station.

---

### Protocol Analysis (Data Link and Application Layer)

An analyzer attaches in parallel to the bus, usually through a connector with a programming port (or through a spare connector), and listens passively. Some tools also support active functions such as live list scan or diagnosis reads, which should be used with care on a running plant.

#### What an Analyzer Shows

- Decoded telegrams: SD1, SD2, SD3, SD4 and SC (short acknowledge), with source and destination addresses and service access points (SAPs).
- DP services: `Data_Exchange`, `Slave_Diag`, `Set_Prm`, `Chk_Cfg`, `Global_Control`, `Set_Slave_Add`.
- DPV1 acyclic services (read and write records through the MSAC channel).
- Token passing between masters, and the **token rotation time**.
- Retries, repeated telegrams, and timeouts.
- The live list and station state changes.
- Diagnostic content from each slave.

#### Key Telegram Types

| Start delimiter | Typical use |
| --- | --- |
| SD1 (0x10) | Fixed-length, no data (e.g., Slave_Diag request, FDL status request) |
| SD2 (0x68) | Variable-length data telegram (e.g., Data_Exchange) |
| SD3 (0xA2) | Fixed-length, 8 bytes of data |
| SD4 (0xDC) | Token telegram |
| SC (0xE5) | Short acknowledge |

#### Key Metrics

| Metric | Meaning | Interpretation |
| --- | --- | --- |
| Retries (repeated telegrams) | Master repeated a request without valid reply | Should be essentially none in steady state |
| Token rotation time | Time for a token to circulate | Compare against configured $T_{TR}$ |
| Cycle time | Time for one full data exchange pass | Compare against application requirement |
| Syntax errors, frame errors | Corrupted characters or telegrams | Physical layer or timing fault |
| Lost token | Token handoff failed | Marginal signal or station failure |
| Station dropouts | Slave leaves `Data_Exchange` | Investigate physical layer first |
| Response time $T_{SDR}$ | Slave reply delay | Must be within the bus parameters |
| Diagnostic alarms | Slave-reported faults | Process or device problem |

Acceptance thresholds, such as the maximum number of retries over a soak period, are project-defined.

#### Telegram Timing Check

A UART character is 11 bits (1 start, 8 data, 1 even parity, 1 stop). The wire time of a telegram of $N$ bytes is:

$$T_{telegram} = \frac{11 \cdot N}{f_{baud}}$$

**Example**

A `Data_Exchange` request SD2 telegram with 8 data bytes has 9 bytes of overhead, so $N = 17$. At 1.5 Mbit/s:

$$T_{telegram} = \frac{11 \times 17}{1.5\times10^{6}} \approx 125\ \mu s$$

**Output**

An analyzer's trace should show this telegram occupying roughly 125 µs on the wire. Large deviations in the timestamps suggest decoding or timing configuration issues in the analyzer, or unexpected gaps due to slow slaves. [Inference]

---

### Analyzer Connection and Safe Use

```mermaid
flowchart LR
    M["DP Master"] --- C1["Bus connector with programming port"]
    C1 --- S1["Slave 1"]
    S1 --- S2["Slave 2"]
    S2 --- SN["Slave N"]
    C1 -. "test cable (short)" .-> A["Analyzer or tester"]
```

**Key Points**

- Connect to a programming port of a connector, or use a dedicated passive tap. Short test cables are acceptable for diagnostics but should not be left installed permanently on high-speed segments.
- Avoid opening the bus by unplugging a connector on a running line, because it interrupts the segment and can drop stations.
- The analyzer should not drive the bus unless active functions are intentionally used.
- Terminate correctly. If the analyzer or tester has an internal terminator, disable it unless it is at a segment end.
- A passive tap adds capacitance and potential reflections, so measure from the same tap position consistently and do not leave testers connected during normal operation.
- Follow plant safety and permit-to-work rules, especially in hazardous (Ex) areas, where only certified instruments are allowed.

---

### Measurement Workflow

```mermaid
flowchart TD
    A["1. Passive cable tests (unpowered)"] --> B["2. Power-up and live list"]
    B --> C["3. Idle voltage and terminator supply check"]
    C --> D["4. Signal amplitude and shape at several stations"]
    D --> E{"Signal within limits?"}
    E -- No --> F["Locate fault: termination, spurs, shielding, grounding"]
    F --> D
    E -- Yes --> G["5. Protocol capture: retries, token time, cycle time"]
    G --> H{"Error statistics acceptable?"}
    H -- No --> I["Correlate errors with plant events, re-test physical layer"]
    I --> G
    H -- Yes --> J["6. Soak test under worst-case EMC"]
    J --> K["7. Record baseline and archive reports"]
```

#### Step-by-Step

1. **Passive tests:** Continuity, shorts, polarity, shield, length, and termination resistance, per the section above.
2. **Power-up and live list:** All expected addresses appear and there are no duplicates or unexpected stations.
3. **Idle level:** Confirm the roughly 1.1 V idle differential and the +5 V terminator supply at both ends.
4. **Signal measurement:** Test every station, or at least the first, the last, and representative stations in between. Record amplitude and waveform.
5. **Protocol capture:** Capture long enough to include typical and worst-case traffic. Review retries, token rotation, error counters, and diagnostics.
6. **Soak test:** Run during maximum plant EMC activity (drives running, welders active) for a defined period.
7. **Baseline:** Archive all results for later comparison.

---

### Interpreting Results and Fault Localization

| Observation | Probable cause | Next action |
| --- | --- | --- |
| Idle voltage far below ~1.1 V | Missing terminator, no VP supply, short | Check terminator switches and power at segment ends |
| Idle voltage very high | Extra terminators removed, open circuit, or only one end terminated | Verify two terminators |
| Amplitude drops with distance from master | Attenuation, segment too long, wrong cable | Check cable type and length, consider repeater |
| One station has low amplitude | Defective transceiver, bad connector | Replace connector or device |
| Ringing on all edges | Wrong or missing termination, spurs | Fix termination, remove spurs |
| Ringing only on some stations | Local stub or reflection point | Inspect segment near affected stations |
| Station absent from live list | A/B swapped, wrong address, no power | Check polarity, address switches |
| Retries only when a drive runs | EMC coupling | Improve cable separation, shielding, and bonding |
| Errors at 12 Mbit/s but not at 1.5 Mbit/s | Marginal signal quality | Re-check cable, termination, spurs, or lower the baud rate |
| High common-mode voltage | Ground potential difference | Add equipotential conductor or use fiber |
| Token rotation time much above configured $T_{TR}$ | Retries or slow slaves | Review analyzer capture for timeouts |

Interpret the signal measurements together with the protocol statistics. A marginal signal with zero retries may still be acceptable today, but it has little reserve, so document it and re-test periodically.

---

### Diagnostics Beyond Signal Quality

PROFIBUS devices report faults in the diagnostic telegram, and an analyzer or master tool can decode them.

- **Standard diagnostic bytes:** Station status flags such as `Prm_Fault`, `Cfg_Fault`, `Ext_Diag`, `Not_Ready`, and `Sync_Mode` or `Freeze_Mode` indications.
- **Extended diagnostics:** Device-related, identifier-related, and channel-related diagnostics defined by the device profile or GSD.
- **Alarms in DPV1:** Diagnostic, process, and status alarms.
- **PA devices:** Status bytes accompany each process value (good, uncertain, bad) per the PA profile.

When a slave drops from `Data_Exchange`, read its diagnostic information before changing hardware, since a configuration or parameterization fault is not a cabling fault.

---

### PROFIBUS PA Measurement

PA uses a different physical layer, so DP instruments cannot be used unchanged. PA testers measure MBP signal and supply parameters.

| Parameter | Typical reference |
| --- | --- |
| Bit rate | 31.25 kbit/s |
| Transmit amplitude (device) | About 0.75–1.0 V peak-to-peak |
| Device supply voltage | Typically 9–32 V at the device (lower limits in Ex) |
| Terminator | 100 Ω in series with 1 µF at each trunk end |
| Max trunk length (non-Ex) | 1900 m, including spurs |

[Inference: exact limits vary by device and segment type. Use the tester and device documentation.]

**Typical PA measurements**

- DC supply voltage at each device or at the farthest device.
- Segment current compared with the coupler capacity.
- Signal amplitude and shape at the coupler and at field devices.
- Supply noise and ripple.
- Termination (two terminators on the trunk) and shield integrity.
- Receive signal level against the receiver window.

**Power budget check**

$$V_{drop} = I_{total} \cdot R'_{loop} \cdot L$$

**Example**

Ten devices draw 15 mA each (150 mA total) on an 800 m worst-case run with cable at 44 Ω/km loop resistance.

$$V_{drop} = 0.150 \times 44 \times 0.8 \approx 5.3\ \text{V}$$

**Output**

On a 24 V coupler supply, the farthest device sees about 18.7 V, comfortably above the typical 9 V device minimum. In Ex segments the coupler voltage is much lower, so repeat the calculation and verify FISCO or entity compliance. In hazardous areas, use only instruments with the required certification.

---

### Permanent Monitoring and Diagnostic Repeaters

Handheld measurements show the state at one moment. Intermittent faults and gradual degradation need continuous observation.

- **Diagnostic repeaters / diagnostic modules:** Installed in the segment, they measure signal levels, termination status, and noise per station, and flag problems such as a lost terminator or a degrading connector.
- **Passive monitoring probes:** Attach in parallel and record statistics without influencing the bus.
- **Trend logging:** Stores amplitude, retries, and error counters over weeks and months to spot drift.
- **Alarm integration:** Pushes alerts to the control system, a SCADA system, or an asset management tool.
- **Event correlation:** Records timestamps, so bus events can be matched against plant events.

Typical benefits are earlier detection of cable and connector aging, quicker location of intermittent faults, and objective evidence for acceptance and maintenance. A permanent monitoring device adds a point of failure and cost, and it must itself be installed correctly. [Inference: the cost-benefit depends on plant criticality.]

---

### Reporting and Baselines

A baseline recorded at commissioning makes later troubleshooting far faster, because measurements can be compared with the original healthy state.

**Record at minimum**

- Live list and address plan.
- Idle voltage and terminator supply voltage per segment.
- Signal amplitudes per station (and waveform screenshots from representative stations).
- Retry, error, and token rotation statistics over a defined capture period.
- Cycle time.
- Cable tester results per segment (length, continuity, termination).
- Tester firmware, instrument serial numbers, and calibration dates.
- Operating conditions during the test (plant running state, drives on or off).

Many testers produce automatic test reports. Archive them alongside the as-built documentation and GSD versions. Repeat the measurement set at scheduled intervals, such as annually, and after any modification to the network, and compare against the baseline.

---

### Common Measurement Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Using a single-ended scope probe | Ground loops, inaccurate readings, possible damage | Use differential or isolated probes |
| Measuring only at the master | Missing attenuation and reflection problems | Measure at far and mid-segment stations |
| Leaving the tester's terminator on mid-segment | Extra termination, false results | Disable unless at a segment end |
| Testing with devices off but terminators powered from them | Misleading idle values | Verify the terminator supply source |
| Short capture periods | Intermittent faults missed | Capture through worst-case plant conditions |
| Ignoring diagnostic telegrams | Misdiagnosing device faults as cabling faults | Decode slave diagnostics |
| No baseline | No reference for future faults | Archive measurements at handover |
| Trusting a pass result without context | Marginal installations accepted | Review amplitude trends and error statistics |
| Using DP tester on PA | Invalid results | Use a PA-capable instrument |
| Hot-plugging test cables without a programming port | Segment disruption | Use programming port connectors or planned downtime |

---

### Best-Practice Checklist

**Key Points**

- Test passively first (continuity, shorts, polarity, shield, termination), then live, then at protocol level.
- Measure at multiple stations, with the master, a mid-segment station, and the farthest station as a minimum.
- Combine analog signal measurement with protocol statistics, since either alone can mislead.
- Use differential or isolated probes with oscilloscopes.
- Correlate errors with plant events (drives, contactors, welding).
- Check slave diagnostics before assuming a cabling fault.
- Use PA-specific instruments and Ex-certified equipment in PA and hazardous-area installations.
- Record a baseline and re-test periodically.
- Consider permanent monitoring for critical or intermittent-prone segments.

**Conclusion**

PROFIBUS testers, analyzers, and oscilloscopes serve different but complementary purposes. Cable testers prove the passive installation, physical layer testers quantify signal quality, and protocol analyzers reveal how that signal quality affects telegram exchange. Used in a structured sequence, with results archived as a baseline, they turn commissioning and maintenance from guesswork into evidence-based practice.

**Related Topics**

- PROFIBUS installation guidelines and commissioning
- PROFIBUS DP telegram structure and services (DPV0, DPV1, DPV2)
- PROFIBUS diagnostics: standard, extended, channel, and alarm structures
- PROFIBUS PA, FISCO, and intrinsically safe segment verification
- RS-485 physical layer fundamentals and transmission line theory
- EMC and grounding design for industrial networks (IEC 61918)
- Fiber-optic PROFIBUS and redundancy
- Asset management and condition monitoring for fieldbus networks