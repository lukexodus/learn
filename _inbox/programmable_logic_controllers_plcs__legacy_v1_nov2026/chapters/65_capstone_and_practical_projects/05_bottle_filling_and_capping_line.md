## Bottle Filling and Capping Line


### Project Overview and Objectives

This capstone project designs, programs, simulates and documents a PLC-controlled **linear bottle filling and capping line** for still water in PET bottles. A four-head filler, a four-head capper, three pneumatic stop gates and an inspection and reject station work in a synchronized batch cycle. The project combines sequencing, high-speed pulse counting, self-adjusting fill control, torque-verified capping, bottle tracking, a PackML-style state model, alarm handling, HMI design and commissioning.

**Learning outcomes:**

- Build a line state model (Aborted, Stopped, Idle, Execute, Suspended and so on) that separates machine states from the production sequence.
- Write a step sequencer that moves batches of bottles through gated stations and verifies each move with sensors.
- Fill by counting flowmeter pulses, with valve-closing anticipation (preact) that learns from the measured result.
- Verify cap application with torque and spin-time windows.
- Track every bottle through the machine with flags (filled OK, capped OK) and reject exactly the bad ones.
- Size the line from a cycle-time budget, flow, conveyor speeds and gate timings.
- Test the complete program against a simulated flow process before connecting real equipment.

**Scope and assumptions:**

- Still, non-foaming liquid at ambient temperature, 500 mL PET bottles, 28 mm screw caps, design rate 48 bottles per minute.
- Linear intermittent (batch-indexed) motion with four bottles per batch. Rotary monoblock, carbonated, hot-fill and aseptic lines are outside the scope.
- Timer behavior, edge detection, retentive memory, high-speed counters and scan order differ between PLC platforms. Verify each on the target platform.

### Process Description

Bottles arrive on an accumulation conveyor. A batching gate (G1) releases four bottles into the filler zone, where they are held against stop gate G2. Four fill heads, each with a flowmeter and a pneumatic valve, fill the bottles. G2 then opens and the filled batch travels to the capper zone and stops against G3. Four capping heads place and tighten caps with torque verification. G3 releases the capped batch onto a faster outfeed conveyor that spaces the bottles apart. An inspection sensor checks each bottle, and a pusher diverts rejected bottles into a bin.

A single **cycle** performs, in parallel, filling of batch $k$ and capping of batch $k-1$. The transfer phases that follow move every batch one station forward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 470" width="100%" role="img" aria-labelledby="blt">
<title id="blt">Bottle Filling and Capping Line Layout (svg_diagram)</title>
<rect x="0" y="0" width="920" height="470" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111">Bottle Filling and Capping Line Layout (svg_diagram)</text>
<rect x="60" y="62" width="110" height="52" rx="6" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<text x="115" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">Supply tank</text>
<text x="115" y="101" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">LS-201 low level</text>
<polyline points="115,114 115,135 330,135" fill="none" stroke="#444" stroke-width="3" />
<text x="215" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">product manifold</text>
<rect x="20" y="230" width="190" height="36" fill="#ececec" stroke="#666" stroke-width="1.5" />
<rect x="210" y="230" width="450" height="36" fill="#e4e4e4" stroke="#666" stroke-width="1.5" />
<rect x="660" y="230" width="240" height="36" fill="#d8d8d8" stroke="#666" stroke-width="1.5" />
<text x="115" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Infeed accumulation (v_a = 0.5 m/s)</text>
<text x="435" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Process conveyor (v_c = 0.7 m/s)</text>
<text x="780" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Outfeed (v_o = 1.4 m/s)</text>
<circle cx="45" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="73" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="101" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="129" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="157" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="185" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<rect x="212" y="205" width="6" height="80" fill="#b33a3a" />
<text x="215" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">G1</text>
<rect x="347" y="205" width="6" height="80" fill="#b33a3a" />
<text x="350" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">G2</text>
<rect x="652" y="205" width="6" height="80" fill="#b33a3a" />
<text x="655" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111">G3</text>
<circle cx="240" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="268" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="296" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="324" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<line x1="240" y1="135" x2="240" y2="150" stroke="#444" stroke-width="3" />
<line x1="268" y1="135" x2="268" y2="150" stroke="#444" stroke-width="3" />
<line x1="296" y1="135" x2="296" y2="150" stroke="#444" stroke-width="3" />
<line x1="324" y1="135" x2="324" y2="150" stroke="#444" stroke-width="3" />
<rect x="231" y="150" width="18" height="40" fill="#dff3e3" stroke="#2f8a4a" stroke-width="1.5" />
<rect x="259" y="150" width="18" height="40" fill="#dff3e3" stroke="#2f8a4a" stroke-width="1.5" />
<rect x="287" y="150" width="18" height="40" fill="#dff3e3" stroke="#2f8a4a" stroke-width="1.5" />
<rect x="315" y="150" width="18" height="40" fill="#dff3e3" stroke="#2f8a4a" stroke-width="1.5" />
<line x1="240" y1="190" x2="240" y2="232" stroke="#2f8a4a" stroke-width="2" />
<line x1="268" y1="190" x2="268" y2="232" stroke="#2f8a4a" stroke-width="2" />
<line x1="296" y1="190" x2="296" y2="232" stroke="#2f8a4a" stroke-width="2" />
<line x1="324" y1="190" x2="324" y2="232" stroke="#2f8a4a" stroke-width="2" />
<text x="282" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">XV-121..124</text>
<text x="282" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Filler: 4 heads, flowmeters FT-121..124</text>
<text x="282" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">bottle sensors PE-102..105</text>
<line x1="365" y1="215" x2="505" y2="215" stroke="#444" stroke-width="1.5" marker-end="url(#ar)" />
<text x="435" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">batch transfer</text>
<circle cx="545" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="573" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="601" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="629" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<rect x="520" y="62" width="140" height="40" rx="6" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<text x="590" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111">Cap feeder</text>
<text x="590" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">hopper, chute, PE-210</text>
<polyline points="590,102 590,128" fill="none" stroke="#444" stroke-width="2" />
<polyline points="545,128 629,128" fill="none" stroke="#444" stroke-width="2" />
<line x1="545" y1="128" x2="545" y2="150" stroke="#444" stroke-width="2" />
<line x1="573" y1="128" x2="573" y2="150" stroke="#444" stroke-width="2" />
<line x1="601" y1="128" x2="601" y2="150" stroke="#444" stroke-width="2" />
<line x1="629" y1="128" x2="629" y2="150" stroke="#444" stroke-width="2" />
<rect x="536" y="150" width="18" height="40" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<rect x="564" y="150" width="18" height="40" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<rect x="592" y="150" width="18" height="40" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<rect x="620" y="150" width="18" height="40" fill="#fdebd3" stroke="#c27a1a" stroke-width="1.5" />
<line x1="545" y1="190" x2="545" y2="232" stroke="#c27a1a" stroke-width="2" />
<line x1="573" y1="190" x2="573" y2="232" stroke="#c27a1a" stroke-width="2" />
<line x1="601" y1="190" x2="601" y2="232" stroke="#c27a1a" stroke-width="2" />
<line x1="629" y1="190" x2="629" y2="232" stroke="#c27a1a" stroke-width="2" />
<text x="587" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">Capper: 4 torque spindles</text>
<text x="587" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">bottle sensors PE-201..204</text>
<circle cx="690" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="750" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<circle cx="810" cy="248" r="13" fill="#fbdcdc" stroke="#b33a3a" stroke-width="1.5" />
<circle cx="870" cy="248" r="13" fill="#cfe5f7" stroke="#3b6fb6" stroke-width="1.5" />
<rect x="737" y="188" width="26" height="30" fill="#e3eefc" stroke="#3b6fb6" stroke-width="1.5" />
<text x="750" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">PE-301 / IS-301</text>
<rect x="798" y="160" width="24" height="40" fill="#fbdcdc" stroke="#b33a3a" stroke-width="1.5" />
<text x="810" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111">Y-301 pusher</text>
<line x1="810" y1="202" x2="810" y2="290" stroke="#b33a3a" stroke-width="2" marker-end="url(#ar)" />
<rect x="775" y="292" width="70" height="30" rx="4" fill="#fbdcdc" stroke="#b33a3a" stroke-width="1.5" />
<text x="810" y="311" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111">Reject bin</text>
<text x="780" y="348" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222">PE-401 outfeed backup, LS-302 bin full</text>
<rect x="20" y="380" width="880" height="64" rx="8" fill="#f3f3f3" stroke="#666" stroke-width="1.5" />
<text x="460" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111">PLC: line state model, cycle sequencer, 4 fill heads, 4 cap heads, bottle tracking, reject queue</text>
<text x="460" y="426" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222">Safety relay (E-stop, guards) removes valve, gate and spindle power independently of the PLC</text>
</svg>

### Machine Specification and Cycle Budget

| Parameter | Value | Note |
| --- | --- | --- |
| Product | Still water | Non-foaming |
| Bottle | 500 mL PET, diameter $D = 65\ \text{mm}$ | Bottles accumulate side by side at pitch $p = D$ |
| Closure | 28 mm screw cap | Application torque from the closure supplier |
| Heads per station | $N = 4$ | Filler and capper share the batch pitch |
| Design cycle time | $T_c = 5.0\ \text{s}$ | 48 bottles/min |
| Fill volume and tolerance | 500 mL, ±1% (±5 mL) | Tolerance is recipe data [Inference: legal net-content rules vary by region and product] |
| Flowmeter K-factor | 2.0 pulses/mL | Resolution 0.5 mL per pulse |
| Process conveyor speed | $v_c = 0.7\ \text{m/s}$ | Gate-to-gate transfers |
| Outfeed speed | $v_o = 1.4\ \text{m/s}$ | Twice $v_c$, so bottles separate |
| Station spacing | 0.40 m | Filler G2 to capper zone |
| PLC task | 5 ms cyclic | Valve-closing accuracy and fast bottle detection |

**Cycle budget**

| Phase | Time (s) | What happens |
| --- | --- | --- |
| OUT | 0.55 | G3 open, capped batch leaves for the outfeed |
| MID | 0.60 | G2 open 0.40 s, filler batch moves to the capper zone |
| IN | 0.60 | G1 open 0.52 s, new batch meters into the filler zone |
| SETTLE | 0.30 | Bottles come to rest |
| PROCESS | 2.90 | Fill 2.5 s plus drip 0.4 s; capping runs in parallel |
| **Total** | **4.95** | Margin 0.05 s against the 5.0 s design cycle |

### Functional Requirements

| ID | Requirement |
| --- | --- |
| FR-01 | The line produces 48 bottles/min at the design cycle ($N = 4$ bottles per 5.0 s). |
| FR-02 | Each bottle receives the recipe fill volume (500 mL ±1% by default). |
| FR-03 | Each head fills by counting flowmeter pulses, closes early by a learned preact, and never opens without a bottle in position. |
| FR-04 | Each capping head applies a cap with a torque window and spin-time window check. |
| FR-05 | Every bottle is tracked from the filler to the reject station with flags for fill OK and cap OK. |
| FR-06 | Any bottle that is under- or overfilled, badly capped, or fails the inspection sensor is rejected. |
| FR-07 | The line uses PackML-style states with Start, Stop, Reset and Abort commands. |
| FR-08 | Starved (no bottles) or blocked (outfeed jam, bin full, caps or product low) conditions suspend the line, which resumes automatically. |
| FR-09 | A Stop command finishes the current cycle. An E-stop or guard opening removes power to valves, gates and spindles through hardwired safety. |
| FR-10 | Fill no-flow, fill timeout, bottle lost, repeated bad caps, cap head stuck, transfer jam, tracking mismatch and process timeout stop the line. |
| FR-11 | Three consecutive bad caps on one head raise a head fault. |
| FR-12 | A reject rate above 5% in any window of 100 bottles raises a warning. |
| FR-13 | The PLC maintains counters for total, good and rejected bottles, batches and last cycle time. |
| FR-14 | Recipe changes are accepted only in Idle or Stopped. |
| FR-15 | Individual heads can be disabled for maintenance, and bottles under a disabled head are rejected. |
| FR-16 | After an abort or a mid-cycle fault, the operator must clear the conveyor zones before the PLC accepts a reset. Tracking data and the reject queue are then cleared. |
| FR-17 | The line powers up in Aborted and never restarts automatically after power loss. |

### Instrumentation and Actuator Selection

| Function | Option | Strengths | Limitations |
| --- | --- | --- | --- |
| Fill metering | Magnetic flowmeter + valve (this project) | No moving parts, conductive liquids, pulse output | Needs conductivity; cost per head |
|  | Coriolis meter | Mass flow, high accuracy | Higher cost |
|  | Servo piston filler | Positive displacement, accurate | Mechanical complexity, cleaning effort |
|  | Weigh-cell (gravimetric) | Direct net content | Slower; vibration sensitivity |
|  | Time-pressure | Cheap | Drifts with supply pressure |
| Fill valve | Pneumatic pinch or diaphragm valve | Fast, hygienic options | Closing delay must be learned |
| Cap tightening | Torque-controlled spindle with clutch or servo | Torque feedback | Needs recipe-specific torque |
| Bottle presence | Diffuse or retroreflective photoeyes | Simple | Clear PET needs suitable sensor type |
| Cap present | Inductive or optical sensor at head | Prevents capping with no cap | Cap material dependent |
| Inspection | Fiber optic level or cap-height sensor, or vision | Detects missing cap and fill level | Needs a stable bottle position |
| Gates | Pneumatic stop pins with reed switches (optional) | Fast, robust | Need defined response time |

### I/O List and Tag Naming

Tags use ISA-5.1-style identifiers. Array rows use indexes 1 to 4 and must be mapped to real hardware addresses. Head and position 1 is always the one nearest the downstream gate.

| Tag | Type | Description | Notes |
| --- | --- | --- | --- |
| SR-001 | DI | Safety relay status (E-stop and guards) | TRUE = healthy, normally closed chain |
| PS-101 | DI | Compressed air pressure OK | TRUE = OK |
| LS-201 | DI | Product tank above low level | TRUE = OK |
| LSL-241 | DI | Cap hopper above low level | TRUE = OK |
| PE-210 | DI | Cap chute full | TRUE = full |
| PE-100 | DI | Bottles waiting at G1 | Optional status |
| PE-102..105 | DI ×4 | Bottle at filler position 1..4 | Position 1 nearest G2 |
| PE-201..204 | DI ×4 | Bottle at capper position 1..4 | Position 1 nearest G3 |
| PE-211..214 | DI ×4 | Cap held by head 1..4 |  |
| MS-221..224 | DI ×4 | Cap head 1..4 at home (up) | Reed switch |
| TQ-231..234 | DI ×4 | Spindle torque window reached | From the spindle drive or clutch |
| PE-301 | DI | Bottle at inspection point | Fast detection, input filter ≤ 2 ms |
| IS-301 | DI | Inspection pass | TRUE = OK while the bottle is in the field |
| PE-401 | DI | Outfeed backed up | Debounced in the PLC |
| LS-302 | DI | Reject bin full |  |
| PB-START, PB-STOP, PB-RESET | DI ×3 | Operator pushbuttons | HMI buttons are equivalent |
| FT-121..124 | HSC ×4 | Flowmeter pulses | $K = 2\ \text{pulses/mL}$ |
| PT-101 | AI (optional) | Manifold pressure, 4–20 mA | Diagnostics |
| XV-121..124 | DO ×4 | Fill valve 1..4 |  |
| Y-110, Y-111, Y-112 | DO ×3 | Gates G1, G2, G3 | TRUE = open, spring return closed |
| Y-221..224 | DO ×4 | Cap head down valve |  |
| M-231..234 | DO ×4 | Spindle enable |  |
| M-240 | DO | Cap feeder |  |
| M-100, M-101, M-102 | DO ×3 | Conveyor drive run: infeed, process, outfeed | Preset speeds through the drives |
| XV-100 | DO | Product supply valve |  |
| Y-301 | DO | Reject pusher |  |
| H-001..H-004 | DO ×4 | Green, amber, red lamps and horn |  |

Total I/O in this design: 33 DI, 4 HSC, 25 DO and 1 optional AI.

**Fail-safe wiring principle:** wire protective devices (safety relay chain, air pressure, low-level switches) as normally closed so a broken wire or lost supply reads as an abnormal condition.

### Engineering Calculations

#### Throughput and Cycle Time

$$R = \frac{N}{T_c}\times 60\ \text{bottles/min}$$



$$T_c = t_{OUT} + t_{MID} + t_{IN} + t_{settle} + t_{fill} + t_{drip}$$

**Example**

With $N = 4$ and $T_c = 5.0\ \text{s}$:

$$R = \frac{4}{5.0}\times 60 = 48\ \text{bottles/min} = 2880\ \text{bottles/h}$$

The simulated cycle in the Simulation section measures 4.91 s, giving 48.9 bottles/min.

#### Fill Flow and Pipe Velocity

The fill time available is $t_{fill} = 2.5\ \text{s}$ (the remaining 0.4 s is drip time).

$$Q_h = \frac{V}{t_{fill}} = \frac{500\ \text{mL}}{2.5\ \text{s}} = 200\ \text{mL/s} = 12\ \text{L/min per head}$$

The total supply flow at peak is $Q_{tot} = 4 \times 200 = 800\ \text{mL/s} = 8.0\times10^{-4}\ \text{m}^3/\text{s}$. For a manifold with inner diameter $d = 25\ \text{mm}$:

$$v = \frac{4\,Q_{tot}}{\pi d^2} = \frac{4 \times 8.0\times10^{-4}}{\pi \times 0.025^2} = 1.63\ \text{m/s}$$

This is within common water-line velocity guidance of roughly 1 to 2 m/s [Inference: confirm against the piping specification]. The supply must deliver the peak 48 L/min during the fill window. The average consumption is only $0.4\ \text{L/s} = 24\ \text{L/min}$ unless a buffer or accumulator is used.

#### Pulse Counting and Preact

With K-factor $K$ in pulses/mL, the target pulse count is:

$$N_t = K\,V = 2.0 \times 500 = 1000\ \text{pulses}$$

The pulse frequency at full flow is $f = K\,Q_h = 2.0 \times 200 = 400\ \text{Hz}$. After the valve is commanded closed, product keeps flowing during the valve closing time $t_c$. The in-flight volume corresponds to the **preact**:

$$P_a \approx K\,Q_h\,t_c$$

The PLC closes the valve at $N_{close} = N_t - P_a$ pulses.

**Example**

For $t_c = 40\ \text{ms}$:

$$P_a = 2.0 \times 200 \times 0.040 = 16\ \text{pulses} = 8\ \text{mL}$$

The valve closes at $1000 - 16 = 984$ pulses.

#### Self-Learning Preact

After each valid fill, the PLC measures the final count $N_{actual}$ (including the in-flight volume) and adjusts the preact with gain $\alpha$ and a dead band against noise:

$$P_{a,k+1} = \operatorname{clamp}\!\left(P_{a,k} + \alpha\,(N_{actual}-N_t)\right)$$

The update is applied only when $|N_{actual}-N_t| > 2$ pulses.

**Output**

Simulated convergence for $\alpha = 0.5$, a true in-flight volume of 16 pulses and an initial preact of 10 pulses:

| Fill k | $P_a$ | Valve closes at | Final count | Error (pulses) | Next $P_a$ |
| --- | --- | --- | --- | --- | --- |
| 1 | 10.0 | 990.0 | 1006.0 | +6.0 | 13.0 |
| 2 | 13.0 | 987.0 | 1003.0 | +3.0 | 14.5 |
| 3 | 14.5 | 985.5 | 1001.5 | +1.5 | 14.5 (inside dead band) |
| 4 | 14.5 | 985.5 | 1001.5 | +1.5 | 14.5 |

The final error of 1.5 pulses is 0.75 mL (0.15%). Because the in-flight volume depends on flow rate, a changing supply pressure moves the true preact. The learned value therefore tracks slow drifts only. A dynamic preact based on the measured flow rate is covered in the Extensions section.

#### Scan-Time Quantization

The PLC can only close the valve at a scan boundary, so the volume uncertainty from scan timing is:

$$\Delta V_{scan} = Q_h\,t_{scan}$$

At a 5 ms scan, $\Delta V_{scan} = 200 \times 0.005 = 1.0\ \text{mL}$ (2 pulses). At a 20 ms scan it would be 4 mL, which uses most of the ±5 mL tolerance. This is why the program runs in a 5 ms task. Many high-speed counter modules also offer a hardware comparator output that closes the valve independent of the scan [verify module capability].

#### Fill Error Budget

Treating independent contributions with root-sum-square:

$$e_{tot} = \sqrt{e_{quant}^2 + e_{scan}^2 + e_{valve}^2 + e_{meter}^2}$$

**Example**

Illustrative values: quantization ±0.25 mL, scan ±1.0 mL, valve repeatability ±1.5 mL, flowmeter accuracy ±0.3% of 500 mL = ±1.5 mL.

$$e_{tot} = \sqrt{0.25^2 + 1.0^2 + 1.5^2 + 1.5^2} = \sqrt{5.56} = 2.36\ \text{mL}\ (0.47\%)$$

This is inside the ±5 mL tolerance. The valve and meter figures are assumed and must be confirmed by measurement.

#### Flowmeter Calibration

The effective K-factor is verified by weighing. For a counted pulse total $N_{counted}$, net liquid mass $m$ and density $\rho$:

$$V = \frac{m}{\rho}, \qquad K = \frac{N_{counted}}{V}$$

**Example**

A test fill counts 1000 pulses and weighs 496.8 g net. For water at 20 °C, $\rho \approx 0.9982\ \text{g/mL}$:

$$V = \frac{496.8}{0.9982} = 497.7\ \text{mL}, \qquad K = \frac{1000}{497.7} = 2.009\ \text{pulses/mL}$$

Entering $K = 2.009$ makes the PLC target 1004.5 pulses for 500 mL. Average several fills for the calibration.

#### Conveyor Speed and Drive Frequency

For a drive roller of diameter $d_r$ moving the belt at speed $v$:

$$n_r = \frac{60\,v}{\pi d_r}$$

**Example**

With $v_c = 0.7\ \text{m/s}$ and $d_r = 0.08\ \text{m}$:

$$n_r = \frac{60 \times 0.7}{\pi \times 0.08} = 167\ \text{rpm}$$

A gearbox ratio of 9:1 requires a motor speed near 1503 rpm. For a 4-pole 50 Hz motor with about 3% slip, the synchronous speed is about 1551 rpm, so the drive frequency is roughly 52 Hz. Commission the preset by measuring belt speed.

#### Gate Timing and Bottle Separation

The metering gate G1 releases $N$ bottles of pitch $p$ from the accumulation belt of speed $v_a$:

$$t_{rel} = \frac{N\,p}{v_a} = \frac{4 \times 0.065}{0.5} = 0.52\ \text{s}$$

The outfeed belt runs faster than the process belt, which opens a gap between consecutive bottles:

$$g = D\left(\frac{v_o}{v_c}-1\right) = 65 \times \left(\frac{1.4}{0.7}-1\right) = 65\ \text{mm}$$

At 1.4 m/s, a bottle occupies the inspection sensor for $0.065/1.4 = 46\ \text{ms}$, with an equal gap before the next. With a 5 ms scan this gives about nine samples per phase, and the sensor input filter must be 2 ms or less. The sensor-to-pusher delay for a pusher 0.14 m downstream is $0.14/1.4 = 0.10\ \text{s}$.

#### Cap Spin-Time Window

A closure needs a minimum number of turns to engage its threads. If the spindle turns at $\omega$ revolutions per second, a torque reading before $t_{min}$ indicates a cross-threaded or jammed cap:

$$t_{min} = \frac{n_{turns,min}}{\omega}$$

**Example**

At 300 rpm ($\omega = 5\ \text{rev/s}$) and a minimum of 1.5 turns, $t_{min} = 0.30\ \text{s}$. A maximum spin time of 1.2 s (6 turns) catches caps that never reach torque. [Inference: the minimum turn count and the target application torque, commonly in the range of a few N·m for 28 mm closures, come from the closure supplier's specification.]

#### OEE

$$A = \frac{T_{run}}{T_{planned}}, \qquad P = \frac{N_{total}}{R_{ideal}\,T_{run}}, \qquad Q = \frac{N_{good}}{N_{total}}, \qquad \text{OEE} = A\,P\,Q$$

**Example**

A shift has 480 min planned and 60 min downtime, so $T_{run} = 420\ \text{min}$ and $A = 0.875$. The ideal output at 48 bottles/min is 20,160. The machine produced 17,640 bottles in total, so $P = 0.875$. Of those, 17,300 were good, so $Q = 0.981$.

$$\text{OEE} = 0.875 \times 0.875 \times 0.981 = 0.751$$

#### Fill Capability

For fill volumes with mean $\mu$, standard deviation $\sigma$ and limits LSL and USL:

$$C_{pk} = \min\!\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

**Example**

With limits 495 and 505 mL, $\mu = 500.4$ mL and $\sigma = 1.2$ mL:

$$C_{pk} = \min\!\left(\frac{4.6}{3.6},\ \frac{5.4}{3.6}\right) = \min(1.28,\ 1.50) = 1.28$$

### Control Architecture

| Layer | Responsibility | Implementation |
| --- | --- | --- |
| Line state model | Machine states, commands, conveyors, permissives | `FB_LineState` |
| Cycle sequencer | Gate steps, batch transfer, tracking, process start and completion | `FB_LineCycle` |
| Station blocks | Four fill heads and four cap heads, each a small state machine | `FB_FillHead`, `FB_CapHead` |
| Tracking and reject | Per-bottle flags and reject queue | `FB_RejectStation` |
| Hardwired safety | E-stop and guards, independent of the PLC | Safety relay |

Design principles:

- The line state decides *whether* cycles run. The sequencer decides *what* each cycle does. Heads decide *how* a single bottle is processed.
- Every wait state has a timeout, and every timeout produces a defined fault code.
- Gate outputs are derived from the current step and timers (not set and reset), so a fault or abort always leaves them closed.
- The sequencer confirms every transfer with sensors and compares the sensor bottle count against its tracking data.
- The whole program runs in one 5 ms cyclic task. Its logic is light, so execution time is expected to stay well under one millisecond on typical controllers [Inference: confirm on the target CPU].

### Line State Model

The state model follows the PackML idea (ISA-TR88.00.02) in a reduced form. The state numbering in this project is its own, so map it to the standard's numbering if an upper-level system expects PackML tags.

```mermaid
stateDiagram-v2
    [*] --> ABORTED
    ABORTED --> CLEARING: reset
    CLEARING --> STOPPED: cleared
    STOPPED --> RESETTING: reset
    RESETTING --> IDLE: no active faults
    RESETTING --> STOPPED: faults persist
    IDLE --> STARTING: start and ready
    STARTING --> EXECUTE: conveyors at speed
    EXECUTE --> SUSPENDED: starved or blocked
    SUSPENDED --> EXECUTE: condition cleared
    EXECUTE --> STOPPING: stop command or fault
    SUSPENDED --> STOPPING: stop command or fault
    STARTING --> STOPPING: fault
    STOPPING --> STOPPED: cycle finished
```

Any state goes to ABORTED when the safety relay drops out or the Abort command is active.

| State | Conveyors | New cycles | Meaning |
| --- | --- | --- | --- |
| ABORTED | Off | No | Emergency condition. Everything de-energized. |
| CLEARING | Off | No | Faults and sequencer are being reset after an abort. |
| STOPPED | Off | No | Controlled stop complete. Waiting for reset. |
| RESETTING | Off | No | Sub-blocks reset. Checks that fault causes are gone. |
| IDLE | Off | No | Ready. Waiting for Start. |
| STARTING | On | No | Conveyors and supply ramp up for 3 s. |
| EXECUTE | On | Yes | Production. |
| SUSPENDED | On | No | Starved or blocked. The current cycle finishes and the line waits. |
| STOPPING | On | No | Current cycle finishes, then STOPPED. |

### Cycle Sequence

```mermaid
flowchart TD
    I["IDLE"] -->|"run permitted"| O["OUT: open G3, load capper batch into reject queue"]
    O -->|"G3 time done and capper zone empty"| M["MID: open G2, move filler batch to capper zone, pack tracking data"]
    O -.->|"bottles still in zone"| F["FAULT"]
    M -->|"mid time done"| N["IN: open G1 for batch release time"]
    N --> S["SETTLE"]
    S -->|"capper sensors match tracking"| D{"Both zones empty?"}
    S -.->|"mismatch"| F
    D -->|"no"| P["PROCESS: start fill and cap heads"]
    D -->|"yes and not stopping"| N
    D -->|"yes and stopping"| X["DONE: update counters"]
    P -->|"all heads done"| X
    P -.->|"timeout"| F
    X --> I
```

**Step behavior**

| Step | Gate action | Exit condition | Fault if |
| --- | --- | --- | --- |
| IDLE | All closed | `xRun` |  |
| OUT | G3 open | G3 timer (0.55 s) elapsed, capper sensors empty | Sensors still show bottles (jam) |
| MID | G2 open for 0.40 s | Step timer (0.60 s) elapsed, tracking data packed to the capper positions |  |
| IN | G1 open for 0.52 s | Step timer (0.60 s) elapsed |  |
| SETTLE | All closed | 0.30 s elapsed, then tracking compared with sensors | Capper sensor count differs from tracked count |
| PROCESS | All closed | All fill and cap heads report done | 8 s timeout |
| DONE |  | Immediate |  |

Bottles accumulate against the closed gate, so positions fill from position 1 upward. A missing bottle therefore appears at the highest position, and tracking data are packed (compressed) to match when a batch moves.

**Time-saving optimization** [Inference]: the IN step can start as soon as G2 has closed, and MID can start before G3 has closed if the lead bottle cannot arrive until G3 is closed. This overlap could save roughly 0.5 to 0.8 s per cycle but needs careful validation.

### Fill Station Design

```mermaid
sequenceDiagram
    participant SEQ as Cycle sequencer
    participant FH as Fill head block
    participant V as Fill valve
    participant FM as Flowmeter counter
    SEQ->>FH: start pulse at PROCESS entry
    FH->>FM: snapshot counter value
    FH->>V: open valve
    FM-->>FH: pulses accumulate
    FH->>V: close at target minus preact
    FM-->>FH: in-flight pulses during closing and drip
    FH->>FH: evaluate error, update preact
    FH-->>SEQ: done with fill OK flag
```

Fill head rules:

- **No bottle, no fill:** the valve opens only when the head is enabled, a bottle is present and the permissives are healthy.
- **Counter snapshot:** the head subtracts the counter value at start from the current free-running counter value, so the PLC never resets the hardware counter during operation. The subtraction works across 32-bit wrap-around on platforms with modular unsigned arithmetic [verify on the target].
- **Supervision:** no flow (fewer than 5 pulses in 0.8 s) and total timeout (5 s) close the valve and fault the head. A bottle that disappears mid-fill or a lost permissive also closes the valve immediately.
- **Quality flag:** after a 0.4 s drip period the head compares the final volume with the target and sets the fill-OK flag when the error is within tolerance.
- **Learning:** only completed, valid fills adjust the preact.

### Capper Station Design

The capper runs the same sequence on all four heads in parallel:

1. Check that the head is at home and a cap is present at the head.
2. Lower the head onto the bottle (0.35 s).
3. Start the spindle and wait for the torque window signal.
4. Stop the spindle and raise the head.
5. Wait for the head-up reed switch.
6. Evaluate: torque reached after at least the minimum spin time means OK.

| Condition | Result |
| --- | --- |
| Torque reached before the minimum spin time | Bad cap (possible cross-thread or wrong cap) |
| Torque not reached by the maximum spin time | Bad cap |
| No cap at the head | Bad bottle (not capped) |
| Head not home at start | Head fault |
| Head not up after the raise time | Head fault (stuck down) |
| Three consecutive bad caps | Head fault, to avoid producing a run of defective bottles |

The torque check is only as good as its source. A smart spindle drive or torque-limiting clutch that provides a window signal is assumed here. Verify the actual torque with a calibrated torque tester during commissioning, not only through the PLC signal.

### Bottle Tracking and Reject Handling

Each bottle position carries a structure of flags:

| Flag | Set when |
| --- | --- |
| `xPresent` | A bottle occupies the position (sensor sampled at the end of SETTLE) |
| `xFilled` | The fill cycle completed for this position |
| `xFillOk` | The fill volume was within tolerance |
| `xCapped` | The cap cycle completed |
| `xCapOk` | Torque and spin-time criteria were met |

At every OUT step, the capper batch is handed to the reject station, which pushes one entry per present bottle, in downstream-first order, into a 16-entry FIFO queue. An entry is TRUE (reject) when the bottle is not both fill-OK and cap-OK.

At the inspection point, each bottle detected by PE-301 pops one queue entry. The inspection sensor adds its own verdict while the bottle is in the field. At the falling edge, the bottle is rejected when either the queue flag or the inspection result says so, and the pusher fires after the position delay.

Rules for robustness:

- A bottle that arrives with an empty queue is treated as untracked. It is rejected conservatively and an untracked-bottle warning is raised.
- Any abort or sequencer fault marks tracking as lost. The operator must clear the zones, after which the arrays and the queue are cleared automatically.
- The pusher holds for 350 ms and is retriggerable, so consecutive rejects are handled.
- Place PE-301 within one pitch of the pusher so that a single delay timer is enough. For a longer distance, use an encoder-based shift register or a queue of timestamps.

### Alarm Philosophy

| ID | Alarm | Source | Class | Response |
| --- | --- | --- | --- | --- |
| A01 | Emergency stop or guard open | SR-001 | Abort | Line goes to ABORTED. Release, clear the zones, reset. |
| A02 | Low air pressure | PS-101 | Stop | Check the air supply. |
| A03 | Product supply low | LS-201 | Suspend | Refill or restore supply. |
| A04 | Cap hopper low | LSL-241 | Suspend | Refill the hopper. |
| A05 | Fill head no flow | Head code 1 | Stop | Check the valve, supply, flowmeter. |
| A06 | Fill head timeout | Head code 2 | Stop | Check flow rate and K-factor. |
| A07 | Bottle lost during fill | Head code 3 | Stop | Clear the zone, check the bottle path. |
| A08 | Fill permit lost during fill | Head code 4 | Stop | Check air, supply, safety. |
| A09 | Cap head repeated bad caps | Cap code 1 | Stop | Check the torque unit, caps, bottle necks. |
| A10 | Cap head not home at start | Cap code 2 | Stop | Check the cylinder and reed switch. |
| A11 | Cap head stuck down | Cap code 3 | Stop | Check the cylinder and air. |
| A12 | Capper batch not leaving (outfeed jam) | Cycle code 1 | Stop | Clear the jam, clear the zones. |
| A13 | Tracking mismatch | Cycle code 3 | Stop | Clear the line, check the zone sensors. |
| A14 | Process timeout | Cycle code 4 | Stop | Check the heads' states. |
| A15 | Reject bin full | LS-302 | Suspend | Empty the bin. |
| A16 | Outfeed backed up | PE-401 | Suspend | Clear the downstream blockage. |
| A17 | Reject rate above 5% | Window counter | Warning | Check fill and cap statistics. |
| A18 | Untracked bottle at inspection | Reject block | Warning | Check for manual interference. |

Presentation rules: stop-class alarms flash the red lamp and sound the horn for 3 s. Suspend conditions flash the green lamp. Warnings are shown on the HMI and the amber lamp. [Inference: the delay times, thresholds and classes are starting values, to be tuned with the process owner.]

### Implementation in Structured Text

The code follows CODESYS-style IEC 61131-3 syntax. Siemens SCL, Rockwell Structured Text and other dialects differ in enumeration references, array-of-function-block declarations, timer handling, struct copy and `TRUNC` return types. Adapt accordingly and validate behavior on the target runtime.

#### Data Types

```pascal
TYPE E_LineState :
(
    LS_ABORTED   := 0,
    LS_CLEARING  := 1,
    LS_STOPPED   := 2,
    LS_RESETTING := 3,
    LS_IDLE      := 4,
    LS_STARTING  := 5,
    LS_EXECUTE   := 6,
    LS_SUSPENDED := 7,
    LS_STOPPING  := 8
);
END_TYPE

TYPE E_CycleStep :
(
    CS_IDLE    := 0,
    CS_OUT     := 10,
    CS_MID     := 20,
    CS_IN      := 30,
    CS_SETTLE  := 40,
    CS_PROCESS := 50,
    CS_DONE    := 60
);
END_TYPE

TYPE ST_Bottle :
STRUCT
    xPresent : BOOL;
    xFilled  : BOOL;
    xFillOk  : BOOL;
    xCapped  : BOOL;
    xCapOk   : BOOL;
END_STRUCT
END_TYPE
```

#### Fill Head

```pascal
FUNCTION_BLOCK FB_FillHead
VAR_INPUT
    xHeadEnable   : BOOL := TRUE;
    xStart        : BOOL;          // rising edge starts a fill
    xBottle       : BOOL;          // bottle present under this head
    xPermit       : BOOL;          // air, product and safety permissives
    xReset        : BOOL;
    diPulses      : UDINT;         // free-running high-speed counter value
    rFillMl       : REAL := 500.0;
    rKPulsesPerMl : REAL := 2.0;
    rTolPct       : REAL := 1.0;
    rAlpha        : REAL := 0.5;   // preact learning gain, 0 disables learning
    rPreactMin    : REAL := 0.0;
    rPreactMax    : REAL := 60.0;
    tNoFlow       : TIME := T#800MS;
    tTimeout      : TIME := T#5S;
    tDrip         : TIME := T#400MS;
END_VAR
VAR_OUTPUT
    xValve     : BOOL;
    xBusy      : BOOL;
    xDone      : BOOL;
    xFillOk    : BOOL;
    xFault     : BOOL;
    nFaultCode : INT;              // 1 no flow, 2 timeout, 3 bottle lost, 4 permit lost
    rActualMl  : REAL;
    rPreact    : REAL := 10.0;     // anticipation in pulses (make retentive on the target)
END_VAR
VAR
    nState     : INT;              // 0 idle, 10 filling, 20 drip, 90 fault
    rtStart    : R_TRIG;
    udiStart   : UDINT;
    rPulsed    : REAL;
    rTarget    : REAL;
    rErr       : REAL;
    tonNoFlow  : TON;
    tonTimeout : TON;
    tonDrip    : TON;
END_VAR

rtStart(CLK := xStart);
rPulsed := UDINT_TO_REAL(diPulses - udiStart);    // valid while a fill is active

tonNoFlow(IN := (nState = 10) AND (rPulsed < 5.0), PT := tNoFlow);
tonTimeout(IN := (nState = 10), PT := tTimeout);
tonDrip(IN := (nState = 20), PT := tDrip);

CASE nState OF
    0:  // IDLE
        xValve := FALSE;
        xBusy  := FALSE;
        IF rtStart.Q THEN
            xDone   := FALSE;
            xFillOk := FALSE;
            IF xHeadEnable AND xBottle AND xPermit THEN
                udiStart := diPulses;
                rTarget  := rFillMl * rKPulsesPerMl;
                xBusy    := TRUE;
                xValve   := TRUE;
                nState   := 10;
            ELSE
                xDone := TRUE;       // nothing filled; a bottle here stays flagged not OK
            END_IF
        END_IF

    10: // FILLING
        IF NOT xPermit THEN
            xValve := FALSE;  nFaultCode := 4;  nState := 90;
        ELSIF NOT xBottle THEN
            xValve := FALSE;  nFaultCode := 3;  nState := 90;
        ELSIF tonNoFlow.Q THEN
            xValve := FALSE;  nFaultCode := 1;  nState := 90;
        ELSIF tonTimeout.Q THEN
            xValve := FALSE;  nFaultCode := 2;  nState := 90;
        ELSIF rPulsed >= (rTarget - rPreact) THEN
            xValve := FALSE;                    nState := 20;
        END_IF

    20: // DRIP: valve closed, in-flight volume is still being counted
        IF tonDrip.Q THEN
            rActualMl := rPulsed / rKPulsesPerMl;
            rErr      := rPulsed - rTarget;                     // pulses
            xFillOk   := ABS(rActualMl - rFillMl) <= rFillMl * rTolPct / 100.0;
            IF (ABS(rErr) > 2.0) AND (rAlpha > 0.0) THEN        // dead band against noise
                rPreact := LIMIT(rPreactMin, rPreact + rAlpha * rErr, rPreactMax);
            END_IF
            xBusy  := FALSE;
            xDone  := TRUE;
            nState := 0;
        END_IF

    90: // FAULT (latched until reset)
        xValve  := FALSE;
        xBusy   := FALSE;
        xDone   := TRUE;
        xFillOk := FALSE;
        IF xReset THEN
            nFaultCode := 0;
            nState     := 0;
        END_IF
END_CASE

xFault := (nState = 90);
```

#### Cap Head

```pascal
FUNCTION_BLOCK FB_CapHead
VAR_INPUT
    xHeadEnable : BOOL := TRUE;
    xStart      : BOOL;           // rising edge starts a cap cycle
    xBottle     : BOOL;           // filled bottle at this head
    xCapPresent : BOOL;           // cap held by the head
    xHeadUp     : BOOL;           // reed switch, head at home
    xTorqueOk   : BOOL;           // torque window reached (from drive or clutch)
    xPermit     : BOOL;
    xReset      : BOOL;
    tLower      : TIME := T#350MS;
    tSpinMin    : TIME := T#300MS;
    tSpinMax    : TIME := T#1200MS;
    tRaise      : TIME := T#1S;   // maximum time to confirm head up
    nBadLimit   : INT  := 3;      // consecutive bad caps before a fault
END_VAR
VAR_OUTPUT
    xDown      : BOOL;
    xSpindle   : BOOL;
    xBusy      : BOOL;
    xDone      : BOOL;
    xCapOk     : BOOL;
    xFault     : BOOL;
    nFaultCode : INT;             // 1 repeated bad caps, 2 not home at start, 3 stuck down, 4 permit lost
    tSpinUsed  : TIME;
END_VAR
VAR
    nState     : INT;             // 0 idle, 20 lower, 30 spin, 40 raise, 90 fault
    rtStart    : R_TRIG;
    tonLower   : TON;
    tonSpin    : TON;
    tonRaise   : TON;
    tonTq      : TON;
    nConsecBad : INT;
END_VAR

rtStart(CLK := xStart);
tonLower(IN := (nState = 20), PT := tLower);
tonSpin(IN := (nState = 30), PT := tSpinMax);
tonRaise(IN := (nState = 40), PT := tRaise);
tonTq(IN := (nState = 30) AND xTorqueOk, PT := T#50MS);     // debounce the torque signal

CASE nState OF
    0:  // IDLE
        xDown := FALSE;  xSpindle := FALSE;  xBusy := FALSE;
        IF rtStart.Q THEN
            xDone  := FALSE;
            xCapOk := FALSE;
            IF xHeadEnable AND xBottle THEN
                IF NOT xHeadUp THEN
                    nFaultCode := 2;  nState := 90;
                ELSIF NOT xCapPresent THEN                  // no cap: skip and count as bad
                    nConsecBad := nConsecBad + 1;
                    IF nConsecBad >= nBadLimit THEN
                        nFaultCode := 1;  nState := 90;
                    ELSE
                        xDone := TRUE;
                    END_IF
                ELSE
                    xBusy := TRUE;  xDown := TRUE;  nState := 20;
                END_IF
            ELSE
                xDone := TRUE;                              // nothing to do
            END_IF
        END_IF

    20: // LOWER
        IF NOT xPermit THEN
            xDown := FALSE;  nFaultCode := 4;  nState := 90;
        ELSIF tonLower.Q THEN
            xSpindle := TRUE;  nState := 30;
        END_IF

    30: // SPIN until torque or timeout
        IF NOT xPermit THEN
            xSpindle := FALSE;  xDown := FALSE;  nFaultCode := 4;  nState := 90;
        ELSIF tonTq.Q THEN
            tSpinUsed := tonSpin.ET;
            xCapOk    := (tSpinUsed >= tSpinMin);           // too short = cross-thread or jam
            xSpindle  := FALSE;  xDown := FALSE;  nState := 40;
        ELSIF tonSpin.Q THEN
            tSpinUsed := tSpinMax;
            xCapOk    := FALSE;
            xSpindle  := FALSE;  xDown := FALSE;  nState := 40;
        END_IF

    40: // RAISE and confirm home
        IF xHeadUp THEN
            IF xCapOk THEN
                nConsecBad := 0;
            ELSE
                nConsecBad := nConsecBad + 1;
            END_IF
            xBusy  := FALSE;
            xDone  := TRUE;
            nState := 0;
            IF nConsecBad >= nBadLimit THEN
                nFaultCode := 1;  nState := 90;
            END_IF
        ELSIF tonRaise.Q THEN
            nFaultCode := 3;  nState := 90;
        END_IF

    90: // FAULT (latched until reset)
        xDown := FALSE;  xSpindle := FALSE;  xBusy := FALSE;
        xDone := TRUE;   xCapOk := FALSE;
        IF xReset THEN
            nFaultCode := 0;  nConsecBad := 0;  nState := 0;
        END_IF
END_CASE

xFault := (nState = 90);
```

#### Cycle Sequencer

```pascal
FUNCTION_BLOCK FB_LineCycle
VAR_INPUT
    xRun       : BOOL;                  // a new cycle may start (line state EXECUTE)
    xStop      : BOOL;                  // controlled stop requested
    xReset     : BOOL;                  // clear fault and return to idle
    axFillPe   : ARRAY[1..4] OF BOOL;   // bottle sensors, filler positions
    axCapPe    : ARRAY[1..4] OF BOOL;   // bottle sensors, capper positions
    axFillOk   : ARRAY[1..4] OF BOOL;   // fill results from the heads
    axCapOk    : ARRAY[1..4] OF BOOL;   // cap results from the heads
    xFillDone  : BOOL;                  // all fill heads finished
    xCapDone   : BOOL;                  // all cap heads finished
    tG3Open    : TIME := T#550MS;
    tG2Open    : TIME := T#400MS;
    tMidTotal  : TIME := T#600MS;
    tG1Open    : TIME := T#520MS;
    tInTotal   : TIME := T#600MS;
    tSettle    : TIME := T#300MS;
    tProcMax   : TIME := T#8S;
END_VAR
VAR_IN_OUT
    aFiller : ARRAY[1..4] OF ST_Bottle;
    aCapper : ARRAY[1..4] OF ST_Bottle;
END_VAR
VAR_OUTPUT
    xG1, xG2, xG3 : BOOL;               // TRUE = gate open
    xStartFill    : BOOL;               // one-scan pulses
    xStartCap     : BOOL;
    xLoadReject   : BOOL;               // one-scan pulse: hand capper batch to the reject queue
    eStep         : E_CycleStep;
    xStarved      : BOOL;
    xFault        : BOOL;
    nFaultCode    : INT;                // 1 outfeed jam, 2 transfer timeout, 3 tracking mismatch, 4 process timeout
    tCycle        : TIME;               // last complete cycle time
    udiBatches    : UDINT;
END_VAR
VAR
    ePrev    : E_CycleStep;
    xEntry   : BOOL;
    tonG3, tonG2, tonMid, tonG1, tonIn, tonSettle, tonProc, tonCyc : TON;
    nFill, nCap, nTrkFill, nTrkCap : INT;
    i, j     : INT;
    stEmpty  : ST_Bottle;               // never written: used to clear structures
END_VAR

xStartFill  := FALSE;
xStartCap   := FALSE;
xLoadReject := FALSE;

IF xReset THEN
    xFault := FALSE;  nFaultCode := 0;  xStarved := FALSE;
    eStep := E_CycleStep.CS_IDLE;
END_IF

xEntry := (eStep <> ePrev);
ePrev  := eStep;

// Presence and tracking counts
nFill := 0;  nCap := 0;  nTrkFill := 0;  nTrkCap := 0;
FOR i := 1 TO 4 DO
    IF axFillPe[i]         THEN nFill    := nFill + 1;    END_IF
    IF axCapPe[i]          THEN nCap     := nCap + 1;     END_IF
    IF aFiller[i].xPresent THEN nTrkFill := nTrkFill + 1; END_IF
    IF aCapper[i].xPresent THEN nTrkCap  := nTrkCap + 1;  END_IF
END_FOR

// Step timers (each restarts whenever its step is left and re-entered)
tonG3(IN := (eStep = E_CycleStep.CS_OUT), PT := tG3Open);
tonG2(IN := (eStep = E_CycleStep.CS_MID), PT := tG2Open);
tonMid(IN := (eStep = E_CycleStep.CS_MID), PT := tMidTotal);
tonG1(IN := (eStep = E_CycleStep.CS_IN), PT := tG1Open);
tonIn(IN := (eStep = E_CycleStep.CS_IN), PT := tInTotal);
tonSettle(IN := (eStep = E_CycleStep.CS_SETTLE), PT := tSettle);
tonProc(IN := (eStep = E_CycleStep.CS_PROCESS), PT := tProcMax);
tonCyc(IN := (eStep <> E_CycleStep.CS_IDLE), PT := T#10M);

IF (NOT xFault) AND (NOT xReset) THEN
    CASE eStep OF
        E_CycleStep.CS_IDLE:
            IF xRun THEN
                eStep := E_CycleStep.CS_OUT;
            END_IF

        E_CycleStep.CS_OUT:
            IF xEntry THEN
                xLoadReject := TRUE;             // capper batch is handed to the reject queue
            END_IF
            IF tonG3.Q THEN
                IF nCap > 0 THEN
                    xFault := TRUE;  nFaultCode := 1;        // batch did not leave: jam
                ELSE
                    FOR i := 1 TO 4 DO aCapper[i] := stEmpty; END_FOR
                    eStep := E_CycleStep.CS_MID;
                END_IF
            END_IF

        E_CycleStep.CS_MID:
            IF tonMid.Q THEN
                j := 0;
                FOR i := 1 TO 4 DO                           // pack filler data to capper positions
                    IF aFiller[i].xPresent THEN
                        j := j + 1;
                        aCapper[j] := aFiller[i];
                    END_IF
                    aFiller[i] := stEmpty;
                END_FOR
                eStep := E_CycleStep.CS_IN;
            END_IF

        E_CycleStep.CS_IN:
            IF tonIn.Q THEN
                eStep := E_CycleStep.CS_SETTLE;
            END_IF

        E_CycleStep.CS_SETTLE:
            IF tonSettle.Q THEN
                IF nCap <> nTrkCap THEN
                    xFault := TRUE;  nFaultCode := 3;        // tracking does not match sensors
                ELSE
                    FOR i := 1 TO 4 DO
                        aFiller[i] := stEmpty;
                        aFiller[i].xPresent := axFillPe[i];
                    END_FOR
                    IF (nFill = 0) AND (nTrkCap = 0) THEN
                        xStarved := TRUE;                    // nothing to process
                        IF xStop THEN
                            eStep := E_CycleStep.CS_DONE;
                        ELSE
                            eStep := E_CycleStep.CS_IN;      // meter again
                        END_IF
                    ELSE
                        xStarved := FALSE;
                        eStep := E_CycleStep.CS_PROCESS;
                    END_IF
                END_IF
            END_IF

        E_CycleStep.CS_PROCESS:
            IF xEntry THEN
                xStartFill := TRUE;                          // completion is not evaluated on this scan
                xStartCap  := TRUE;
            ELSIF xFillDone AND xCapDone THEN
                FOR i := 1 TO 4 DO
                    IF aFiller[i].xPresent THEN
                        aFiller[i].xFilled := TRUE;
                        aFiller[i].xFillOk := axFillOk[i];
                    END_IF
                    IF aCapper[i].xPresent THEN
                        aCapper[i].xCapped := TRUE;
                        aCapper[i].xCapOk  := axCapOk[i];
                    END_IF
                END_FOR
                eStep := E_CycleStep.CS_DONE;
            ELSIF tonProc.Q THEN
                xFault := TRUE;  nFaultCode := 4;
            END_IF

        E_CycleStep.CS_DONE:
            tCycle     := tonCyc.ET;
            udiBatches := udiBatches + 1;
            eStep      := E_CycleStep.CS_IDLE;
    END_CASE
END_IF

// Gates are derived from the step, so a fault or reset always leaves them closed
xG3 := (eStep = E_CycleStep.CS_OUT) AND NOT xFault;
xG2 := (eStep = E_CycleStep.CS_MID) AND (NOT tonG2.Q) AND NOT xFault;
xG1 := (eStep = E_CycleStep.CS_IN)  AND (NOT tonG1.Q) AND NOT xFault;
```

#### Inspection and Reject Station

```pascal
FUNCTION_BLOCK FB_RejectStation
VAR_INPUT
    xBottle    : BOOL;           // PE-301: bottle at the inspection point
    xInspPass  : BOOL;           // IS-301: TRUE = OK while a bottle is in the field
    xLoad      : BOOL;           // rising edge: load the tracked capper batch
    xClear     : BOOL;           // empty the queue after the line is cleared
    tPushDelay : TIME := T#100MS;
    tPushHold  : TIME := T#350MS;
END_VAR
VAR_IN_OUT
    aBatch : ARRAY[1..4] OF ST_Bottle;
END_VAR
VAR_OUTPUT
    xPusher     : BOOL;
    nQueued     : INT;
    xUnknown    : BOOL;          // a bottle arrived with no queue entry
    udiGood     : UDINT;
    udiRejected : UDINT;
END_VAR
VAR
    axFifo   : ARRAY[0..15] OF BOOL;   // TRUE = reject
    nHead, nTail, i : INT;
    rtLoad, rtBottle, rtFire : R_TRIG;
    ftBottle : F_TRIG;
    xFlag, xInspBad, xPend : BOOL;
    tonDly   : TON;
    tofHold  : TOF;
END_VAR

IF xClear THEN
    nHead := 0;  nTail := 0;  nQueued := 0;
    xUnknown := FALSE;  xPend := FALSE;
END_IF

rtLoad(CLK := xLoad);
IF rtLoad.Q THEN
    FOR i := 1 TO 4 DO
        IF aBatch[i].xPresent AND (nQueued < 16) THEN
            axFifo[nTail] := NOT (aBatch[i].xFillOk AND aBatch[i].xCapOk);
            nTail   := (nTail + 1) MOD 16;
            nQueued := nQueued + 1;
        END_IF
    END_FOR
END_IF

rtBottle(CLK := xBottle);
ftBottle(CLK := xBottle);

IF rtBottle.Q THEN
    xInspBad := FALSE;
    IF nQueued > 0 THEN
        xFlag   := axFifo[nHead];
        nHead   := (nHead + 1) MOD 16;
        nQueued := nQueued - 1;
    ELSE
        xFlag    := TRUE;                  // untracked bottle: reject conservatively
        xUnknown := TRUE;
    END_IF
END_IF

IF xBottle AND (NOT xInspPass) THEN
    xInspBad := TRUE;
END_IF

IF ftBottle.Q THEN
    IF xFlag OR xInspBad THEN
        xPend := TRUE;
        udiRejected := udiRejected + 1;
    ELSE
        udiGood := udiGood + 1;
    END_IF
END_IF

tonDly(IN := xPend, PT := tPushDelay);
rtFire(CLK := tonDly.Q);
IF tonDly.Q THEN
    xPend := FALSE;
END_IF
tofHold(IN := rtFire.Q, PT := tPushHold);
xPusher := tofHold.Q;
```

The single delay timer assumes the delay is shorter than the time between two consecutive bottles at the inspection point. With the example numbers the delay is 0.10 s and the bottle interval is 0.093 s at the sensor, so reject decisions for two bottles in immediate succession can overlap by a few milliseconds. Move PE-301 closer to the pusher, or use a timestamp queue, if consecutive rejects must be handled exactly.

#### Line State Machine

```pascal
FUNCTION_BLOCK FB_LineState
VAR_INPUT
    xCmdStart    : BOOL;
    xCmdStop     : BOOL;
    xCmdReset    : BOOL;
    xCmdAbort    : BOOL;
    xSafetyOk    : BOOL;
    xFaultActive : BOOL;     // stop-class fault or lost tracking
    xStarved     : BOOL;
    xBlocked     : BOOL;     // outfeed, bin, caps or product
    xCycleIdle   : BOOL;     // sequencer between cycles (safe point to stop)
    xReady       : BOOL;     // start permissives
    tStarting    : TIME := T#3S;
    tResetting   : TIME := T#1S;
    tStopMax     : TIME := T#10S;
END_VAR
VAR_OUTPUT
    eState       : E_LineState := E_LineState.LS_ABORTED;
    xRunCycles   : BOOL;
    xConveyorsOn : BOOL;
    xResetFbs    : BOOL;     // reset latched faults in sub-blocks
END_VAR
VAR
    rtStart, rtStop, rtReset : R_TRIG;
    tonStarting, tonRst, tonStopMax : TON;
END_VAR

rtStart(CLK := xCmdStart);
rtStop(CLK := xCmdStop);
rtReset(CLK := xCmdReset);
tonStarting(IN := (eState = E_LineState.LS_STARTING), PT := tStarting);
tonRst(IN := (eState = E_LineState.LS_RESETTING) OR (eState = E_LineState.LS_CLEARING), PT := tResetting);
tonStopMax(IN := (eState = E_LineState.LS_STOPPING), PT := tStopMax);

IF (NOT xSafetyOk) OR xCmdAbort THEN
    eState := E_LineState.LS_ABORTED;                // overrides every other state
ELSE
    CASE eState OF
        E_LineState.LS_ABORTED:
            IF rtReset.Q THEN eState := E_LineState.LS_CLEARING; END_IF

        E_LineState.LS_CLEARING:
            IF tonRst.Q THEN eState := E_LineState.LS_STOPPED; END_IF

        E_LineState.LS_STOPPED:
            IF rtReset.Q THEN eState := E_LineState.LS_RESETTING; END_IF

        E_LineState.LS_RESETTING:
            IF tonRst.Q THEN
                IF xFaultActive THEN
                    eState := E_LineState.LS_STOPPED;    // cause still present
                ELSE
                    eState := E_LineState.LS_IDLE;
                END_IF
            END_IF

        E_LineState.LS_IDLE:
            IF rtStart.Q AND xReady THEN eState := E_LineState.LS_STARTING; END_IF

        E_LineState.LS_STARTING:
            IF xFaultActive THEN
                eState := E_LineState.LS_STOPPING;
            ELSIF tonStarting.Q THEN
                eState := E_LineState.LS_EXECUTE;
            END_IF

        E_LineState.LS_EXECUTE:
            IF xFaultActive OR rtStop.Q THEN
                eState := E_LineState.LS_STOPPING;
            ELSIF xStarved OR xBlocked THEN
                eState := E_LineState.LS_SUSPENDED;
            END_IF

        E_LineState.LS_SUSPENDED:
            IF xFaultActive OR rtStop.Q THEN
                eState := E_LineState.LS_STOPPING;
            ELSIF (NOT xStarved) AND (NOT xBlocked) THEN
                eState := E_LineState.LS_EXECUTE;
            END_IF

        E_LineState.LS_STOPPING:
            IF xCycleIdle OR tonStopMax.Q THEN eState := E_LineState.LS_STOPPED; END_IF
    END_CASE
END_IF

xRunCycles   := (eState = E_LineState.LS_EXECUTE);
xConveyorsOn := (eState = E_LineState.LS_STARTING) OR (eState = E_LineState.LS_EXECUTE)
                OR (eState = E_LineState.LS_SUSPENDED) OR (eState = E_LineState.LS_STOPPING);
xResetFbs    := (eState = E_LineState.LS_RESETTING) OR (eState = E_LineState.LS_CLEARING);
```

#### Main Program

```pascal
PROGRAM PRG_FillCapLine
VAR
    // ---- Physical inputs (mapped to the I/O list) ----
    xSafetyOk, xAirOk, xProductOk, xCapHopperOk, xChuteFull : BOOL;
    axFillPe, axCapPe, axCapInHead, axHeadUp, axTorqueOk : ARRAY[1..4] OF BOOL;
    audiFlow     : ARRAY[1..4] OF UDINT;         // FT-121..124 high-speed counters
    xInspBottle, xInspPass, xBinFull, xOutfeedJam : BOOL;
    xCmdStart, xCmdStop, xCmdReset, xCmdAbort : BOOL;

    // ---- Physical outputs ----
    axFillValve, axHeadDown, axSpindle : ARRAY[1..4] OF BOOL;
    xG1, xG2, xG3 : BOOL;
    xConvInfeed, xConvProcess, xConvOutfeed, xCapFeeder, xSupplyValve, xPusher : BOOL;
    xLampG, xLampA, xLampR, xHorn : BOOL;

    // ---- HMI and recipe data ----
    rFillMl : REAL := 500.0;
    rKPerMl : REAL := 2.0;
    rTolPct : REAL := 1.0;
    axFillEn, axCapEn : ARRAY[1..4] OF BOOL := [4(TRUE)];

    // ---- Tracking and function blocks ----
    aFiller, aCapper : ARRAY[1..4] OF ST_Bottle;
    stEmpty   : ST_Bottle;
    fbState   : FB_LineState;
    fbCycle   : FB_LineCycle;
    fbReject  : FB_RejectStation;
    afbFill   : ARRAY[1..4] OF FB_FillHead;
    afbCap    : ARRAY[1..4] OF FB_CapHead;

    // ---- Internal ----
    i : INT;
    axFillOkR, axCapOkR : ARRAY[1..4] OF BOOL;
    xPermitFill, xPermitCap, xAllUp, xFillFault, xCapFault : BOOL;
    xFillAllDone, xCapAllDone, xZonesEmpty, xTrackLost, xClearQueue : BOOL;
    xFaultActive, xBlocked, xReady, xCycleIdle, xAborted : BOOL;
    rtAborted : R_TRIG;
    udiWinStart, udiRejWinStart : UDINT;
    xRejRateHigh : BOOL;
    tonOn, tonOff : TON;
    xBlink : BOOL;
    rtFault : R_TRIG;
    tofHorn : TOF;
END_VAR

// 1. Permissives and station aggregation
xAborted    := (fbState.eState = E_LineState.LS_ABORTED);
xPermitFill := xSafetyOk AND xAirOk AND xProductOk AND (NOT xAborted);
xPermitCap  := xSafetyOk AND xAirOk AND (NOT xAborted);

xAllUp := TRUE;  xFillFault := FALSE;  xCapFault := FALSE;
xFillAllDone := TRUE;  xCapAllDone := TRUE;
xZonesEmpty := NOT xInspBottle;
FOR i := 1 TO 4 DO
    xAllUp       := xAllUp AND axHeadUp[i];
    xZonesEmpty  := xZonesEmpty AND (NOT axFillPe[i]) AND (NOT axCapPe[i]);
    xFillFault   := xFillFault OR afbFill[i].xFault;
    xCapFault    := xCapFault OR afbCap[i].xFault;
    xFillAllDone := xFillAllDone AND afbFill[i].xDone;
    xCapAllDone  := xCapAllDone AND afbCap[i].xDone;
    axFillOkR[i] := afbFill[i].xFillOk;
    axCapOkR[i]  := afbCap[i].xCapOk;
END_FOR

// 2. Tracking validity: after an abort or a sequencer fault the line must be cleared by hand
rtAborted(CLK := xAborted);
IF rtAborted.Q OR fbCycle.xFault THEN
    xTrackLost := TRUE;
END_IF
xClearQueue := FALSE;
IF xTrackLost AND xZonesEmpty
   AND ((fbState.eState = E_LineState.LS_CLEARING) OR (fbState.eState = E_LineState.LS_STOPPED)) THEN
    FOR i := 1 TO 4 DO
        aFiller[i] := stEmpty;
        aCapper[i] := stEmpty;
    END_FOR
    xClearQueue := TRUE;
    xTrackLost  := FALSE;
END_IF

// 3. Line state
xFaultActive := xFillFault OR xCapFault OR fbCycle.xFault OR (NOT xAirOk) OR xTrackLost;
xBlocked     := xOutfeedJam OR xBinFull OR (NOT xCapHopperOk) OR (NOT xProductOk);
xReady       := xSafetyOk AND xAirOk AND xProductOk AND xCapHopperOk AND xAllUp AND (NOT xTrackLost);
xCycleIdle   := (fbCycle.eStep = E_CycleStep.CS_IDLE) OR fbCycle.xFault;

fbState(
    xCmdStart := xCmdStart,  xCmdStop := xCmdStop,
    xCmdReset := xCmdReset,  xCmdAbort := xCmdAbort,
    xSafetyOk := xSafetyOk,  xFaultActive := xFaultActive,
    xStarved := fbCycle.xStarved,  xBlocked := xBlocked,
    xCycleIdle := xCycleIdle,  xReady := xReady);

// 4. Cycle sequencer
fbCycle(
    xRun := fbState.xRunCycles,
    xStop := (fbState.eState = E_LineState.LS_STOPPING),
    xReset := fbState.xResetFbs OR xAborted,
    axFillPe := axFillPe,  axCapPe := axCapPe,
    axFillOk := axFillOkR, axCapOk := axCapOkR,
    xFillDone := xFillAllDone,  xCapDone := xCapAllDone,
    aFiller := aFiller,  aCapper := aCapper);

// 5. Fill heads and cap heads
FOR i := 1 TO 4 DO
    afbFill[i](
        xHeadEnable := axFillEn[i],  xStart := fbCycle.xStartFill,
        xBottle := axFillPe[i],  xPermit := xPermitFill,
        xReset := fbState.xResetFbs,  diPulses := audiFlow[i],
        rFillMl := rFillMl,  rKPulsesPerMl := rKPerMl,  rTolPct := rTolPct);
    axFillValve[i] := afbFill[i].xValve;

    afbCap[i](
        xHeadEnable := axCapEn[i],  xStart := fbCycle.xStartCap,
        xBottle := aCapper[i].xPresent AND aCapper[i].xFilled,
        xCapPresent := axCapInHead[i],  xHeadUp := axHeadUp[i],
        xTorqueOk := axTorqueOk[i],  xPermit := xPermitCap,
        xReset := fbState.xResetFbs);
    axHeadDown[i] := afbCap[i].xDown;
    axSpindle[i]  := afbCap[i].xSpindle;
END_FOR

// 6. Reject station
fbReject(
    xBottle := xInspBottle,  xInspPass := xInspPass,
    xLoad := fbCycle.xLoadReject,  xClear := xClearQueue,
    aBatch := aCapper);
xPusher := fbReject.xPusher;

// 7. Reject-rate warning: more than 5 rejects in any window of 100 bottles
IF (fbReject.udiGood + fbReject.udiRejected) - udiWinStart >= 100 THEN
    xRejRateHigh   := (fbReject.udiRejected - udiRejWinStart) > 5;
    udiWinStart    := fbReject.udiGood + fbReject.udiRejected;
    udiRejWinStart := fbReject.udiRejected;
END_IF

// 8. Outputs
xG1 := fbCycle.xG1;  xG2 := fbCycle.xG2;  xG3 := fbCycle.xG3;
xConvInfeed  := fbState.xConveyorsOn;
xConvProcess := fbState.xConveyorsOn;
xConvOutfeed := fbState.xConveyorsOn;
xSupplyValve := fbState.xConveyorsOn;
xCapFeeder   := fbState.xConveyorsOn AND (NOT xChuteFull);

// 9. Stack light and horn
tonOn(IN := NOT tonOff.Q, PT := T#500MS);
tonOff(IN := tonOn.Q, PT := T#500MS);
xBlink := tonOn.Q;
rtFault(CLK := xFaultActive);
tofHorn(IN := rtFault.Q, PT := T#3S);

xLampG := (fbState.eState = E_LineState.LS_EXECUTE)
          OR (xBlink AND ((fbState.eState = E_LineState.LS_STARTING) OR (fbState.eState = E_LineState.LS_SUSPENDED)));
xLampA := (((fbState.eState = E_LineState.LS_IDLE) OR (fbState.eState = E_LineState.LS_STOPPED)
           OR (fbState.eState = E_LineState.LS_RESETTING)) AND (NOT xFaultActive))
          OR (xBlink AND (xRejRateHigh OR fbReject.xUnknown));
xLampR := xAborted OR (fbState.eState = E_LineState.LS_CLEARING) OR (xBlink AND xFaultActive);
xHorn  := tofHorn.Q;
```

Behavior notes:

- Blocks read the outputs of other blocks from the previous scan in several places (for example the aggregated head-done flags). At a 5 ms scan this adds only one scan of delay.
- The sequencer skips its completion check on the scan where it issues the start pulses, because the heads' done flags from the previous cycle are still TRUE on that scan.
- Store learned preact values (`rPreact`) and recipe data in retentive memory so they survive a power cycle. Retentive storage syntax is platform-specific.

### Simulation and Virtual Commissioning

A flow model is enough to test the fill logic, learning and fault handling before any wiring is done. The following block emulates a flowmeter pulse counter with a valve closing delay.

```pascal
FUNCTION_BLOCK FB_FlowSim
VAR_INPUT
    xValve   : BOOL;
    rQMlPerS : REAL := 200.0;      // flow with the valve fully open
    rKPerMl  : REAL := 2.0;
    tClose   : TIME := T#40MS;     // valve closing time: flow continues for this long
    rCycleS  : REAL := 0.005;      // task interval
END_VAR
VAR_OUTPUT
    udiPulses : UDINT;             // free-running counter value
END_VAR
VAR
    tofFlow : TOF;
    rAcc    : REAL;
    dAdd    : DINT;
END_VAR

tofFlow(IN := xValve, PT := tClose);
IF tofFlow.Q THEN
    rAcc := rAcc + rQMlPerS * rKPerMl * rCycleS;
END_IF
dAdd := TRUNC(rAcc);
IF dAdd > 0 THEN
    udiPulses := udiPulses + DINT_TO_UDINT(dAdd);
    rAcc := rAcc - DINT_TO_REAL(dAdd);
END_IF
```

Hookup for a complete virtual line:

- Feed `audiFlow[i]` from one `FB_FlowSim` per head, driven by `axFillValve[i]`.
- Model the bottle zones with simple delay timers: sensors PE-201..204 appear a transport time after G2 opens, and PE-102..105 appear after G1 opens.
- Emulate head-up reed switches and torque signals with timers on the head-down and spindle outputs, and a short on-delay on the pressure switch and safety relay inputs.
- Force faults deliberately: stop the flow simulation, hold a reed switch low, hold PE-401 high, or drop the safety relay input.

**Output**

An illustrative trace of one normal cycle (ideal flow, no scan quantization, preact converged to 16 pulses so the valve closes at 984 pulses, cap spin about 0.5 s):

| Time (s) | Step | Event |
| --- | --- | --- |
| 0.00 | OUT | G3 opens, capper batch flags are loaded into the reject queue |
| 0.55 | MID | G3 closes, G2 opens |
| 0.95 | MID | G2 closes (open time 0.40 s) |
| 1.15 | IN | Tracking data packed to the capper positions, G1 opens |
| 1.67 | IN | G1 closes (open time 0.52 s) |
| 1.75 | SETTLE | Bottles come to rest |
| 2.05 | PROCESS | Fill valves open, cap heads start lowering |
| 2.40 | PROCESS | Cap spindles start |
| 2.90 | PROCESS | Torque reached, heads raise |
| 3.30 | PROCESS | Head-up confirmed, cap heads done |
| 4.51 | PROCESS | Fill valves close at 984 pulses ($984/400 = 2.46\ \text{s}$ after opening) |
| 4.91 | DONE | Drip complete, flags updated, cycle time 4.91 s |

The measured throughput is $4/4.91 \times 60 = 48.9$ bottles/min.

**Fault scenarios**

| # | Scenario | Expected behavior |
| --- | --- | --- |
| 1 | Infeed runs dry | The line runs out the remaining bottles, reports starved, goes to SUSPENDED, and resumes by itself when bottles return. |
| 2 | Head 2 never reaches torque | Bottles from head 2 are rejected. The third consecutive bad cap raises fault code 1. The line performs a controlled stop. |
| 3 | Head 3 flowmeter stops counting | The no-flow timer closes the valve after 0.8 s. The line stops after the cycle. |
| 4 | Outfeed backs up (PE-401) | The line goes to SUSPENDED. If the jam persists into the next OUT step, cycle fault code 1 stops the line. |
| 5 | E-stop during PROCESS | The line goes to ABORTED. After release and reset, tracking is marked lost. The PLC refuses to resume until all zone sensors are clear, then clears tracking and the reject queue. |
| 6 | Product tank low during a cycle | The current cycle completes. The permit is lost, so the line moves to SUSPENDED and new cycles are held. |

### HMI Design

**Overview screen:**

- Line layout with the four states of each zone: bottle present, filling, capping, rejected. Shape or text indicates state in addition to color.
- Current line state, cycle time, bottles per minute, batch count.
- Counters: total, good, rejected (by cause: fill, cap, inspection), reject percentage, OEE estimate.
- Stack-light mirror and active alarm banner.

**Station screens:**

- Filler: per head the target pulses, last fill volume in mL, learned preact, enable switch, fault code and valve state.
- Capper: per head the last spin time, bad-cap counter, cap-present and head-up indicators.
- Trend of last-fill volume per head against the tolerance band, with mean and standard deviation.

**Recipe screen** (editable in Idle and Stopped only, engineer access):

| Parameter | Typical dependence |
| --- | --- |
| Fill volume, tolerance, K-factor | Product and bottle size |
| Initial preact, fill timeout | Flow rate |
| Spin time window, torque setting | Closure type |
| Gate open times, batch release time | Bottle diameter and belt speeds |
| Conveyor speed presets | Bottle stability |

Changing bottle diameter also needs mechanical format parts (guide rails, nozzle and spindle pitch), which the PLC cannot change.

**Alarm list:** time, tag, description, class (Abort, Stop, Suspend, Warning), acknowledgement state, plus a fault-history view. **Maintenance screen:** manual jog of gates, heads and valves with interlocks active and only in a maintenance mode with the line stopped.

### Testing and Commissioning

| # | Test | Method | Expected result |
| --- | --- | --- | --- |
| 1 | I/O checkout | Operate every sensor and output individually | Correct state in the PLC and the field |
| 2 | Safety function | Open guards, press the E-stop | Valve, gate and spindle power is removed by the safety relay, independent of the PLC |
| 3 | Gate timing | Run the transfer steps empty, then with water-filled bottles | Gates open for the right time, no bottle is trapped or double-released |
| 4 | Flowmeter calibration | Weigh test fills, compute $K$ | Calibrated K-factor entered |
| 5 | Preact learning | Run 20 fills per head with learning on | Preact converges, fill errors inside tolerance |
| 6 | Fill capability | Run 50 or more bottles per head, compute mean, $\sigma$ and $C_{pk}$ | Capability meets the plant target |
| 7 | Torque verification | Check sample bottles with a torque tester | Application torque inside the closure specification |
| 8 | Reject verification | Seed bad bottles (no cap, underfilled, low cap) | Exactly those bottles are diverted |
| 9 | Tracking | Remove a bottle by hand in each zone | Tracking mismatch fault or untracked-bottle warning, clearing logic works |
| 10 | Starved and blocked | Stop infeed, block outfeed | SUSPENDED, automatic resume |
| 11 | Head faults | Hold a reed switch, disconnect a flowmeter | Correct fault codes and a controlled stop |
| 12 | Controlled stop and restart | Press Stop during PROCESS, then reset and start | Cycle completes, restart continues with valid tracking |
| 13 | Power loss | Cycle control power during production | Line comes up in ABORTED and never restarts by itself |
| 14 | Rate test | Run at 48 bottles/min for at least 30 minutes | No false faults, measured cycle time inside the budget |

Keep a signed test record with dates, as-found and as-left values, and the software version.

### Safety, Reliability and Hygiene Considerations

- **Hardwired safety:** a standard PLC is not a safety device. Guard interlocks and the E-stop use a safety relay or safety controller designed to the applicable standard (for example ISO 13849-1 with a risk-assessed performance level, ISO 14120 for guards, IEC 60204-1 for electrical equipment). The cap heads, gates and conveyors are pinch and crush hazards.
- **Stored energy:** provide a pneumatic isolation and exhaust valve so that opening the guards releases cylinder pressure safely. Use lockout/tagout for maintenance.
- **Liquid and electricity:** keep the electrical enclosures and sensor wiring protected from wash-down and spills.
- **Hygiene:** product-contact parts must be suitable for the product, and cleaning-in-place or manual cleaning procedures must be defined. [Inference: hygienic design guidance such as EHEDG or 3-A applies depending on the market and product.]
- **Spills and cross-contamination:** the program never fills without a bottle present, and a fault in any head closes its valve immediately.
- **Cybersecurity:** protect recipe and setpoint changes with authentication, and segment the machine network from corporate networks.
- **Traceability:** where regulation or customers require it, log lot, recipe, counters and alarm history. [Inference: requirements depend on the product and region.]

### Vendor Platform Notes

| Function | CODESYS | Siemens TIA Portal | Rockwell Studio 5000 |
| --- | --- | --- | --- |
| High-speed counting | HSC function blocks from the I/O device library | HSC technology object or counter module | Embedded HSC or a high-speed counter module |
| Edge detection | `R_TRIG`, `F_TRIG` | `R_TRIG`, `F_TRIG` or edge contacts | `ONS`, `OSR`, `OSF` |
| Timers | `TON`, `TOF`, `ET` | IEC timers | `TON` with `.DN` and `.ACC` |
| State model | Custom block as shown | Custom block or a PackML library | PackML Add-On Instructions |
| Retentive data | `VAR RETAIN` or `PERSISTENT` | Retain option in data blocks | Tag retention (verify default behavior) |
| Array of function blocks | Supported | Multi-instance arrays | Arrays of AOI tags |

[Unverified: instruction names, library availability and defaults can change between software versions. Consult the documentation of the exact release.]

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Fills consistently high or low | Wrong K-factor or product density | Recalibrate K by weighing |
| Fill scatter larger than expected | Pressure variation, valve wear, scan time too long | Stabilize supply, service valves, keep the 5 ms task or use a hardware comparator |
| Preact oscillates | Learning gain too high or dead band too small | Lower $\alpha$, widen the dead band |
| Fill timeout on one head | Partially closed valve, clogged nozzle, low pressure | Inspect the valve and nozzle, check PT-101 |
| Foaming or splashing | Flow too high for the nozzle | Use a slower start profile (two-stage fill) |
| Many bad caps on one head | Worn spindle, wrong torque setting, cap feed problem | Check torque, spindle clutch, chute alignment |
| Cap torque looks fine in the PLC but fails on the tester | Torque signal window set wrongly | Calibrate against the torque tester |
| Tracking mismatch faults | A bottle falls or is removed, sensor misaligned, release time too long | Check gate timing and the sensor alignment |
| Wrong bottle rejected | Queue misaligned after a jam, pusher delay wrong | Clear the line, retune `tPushDelay` |
| Pusher misses the bottle | Delay or hold time not matched to belt speed | Retune using the distance and $v_o$ |
| Batch not complete after IN | Release time too short or accumulation belt running slowly | Retune $t_{rel}=Np/v_a$ |
| Frequent SUSPENDED (starved) | Infeed belt not feeding steadily | Check upstream supply and accumulation |
| Line will not leave ABORTED | Safety chain open or zones not clear | Reset the safety circuit, clear the conveyor zones |

### Extensions

- **Two-stage fill:** a fast bulk valve followed by a trimming valve with a lower flow rate for a more accurate end point and less foaming.
- **Dynamic preact:** compute the preact from the measured flow rate, $P_a = K\,Q\,t_c$, so it adapts to supply pressure changes.
- **Check-weigher feedback:** use a downstream weigh cell to correct K-factor and the target, with PLC-side limits on the correction.
- **Vision inspection:** add level, cap-skew and label checks, with the result entering the same reject queue.
- **Counter-pressure (carbonated) filling:** add pressurization, vent and snift phases to the fill-head state machine.
- **Encoder-based tracking:** replace delay timers with position tracking for long reject distances.
- **Cycle overlap:** overlap OUT, MID and IN to shorten the cycle.
- **Servo transfer and screw metering:** replace time-based gates with servo-driven timing screws.
- **Held state and PackML tags:** add Held, Holding and Completing, and expose standard PackML tags through OPC UA.
- **Recipes and batch records:** store recipes on a server, and log counters, alarms and fill statistics per lot.

### Capstone Deliverables and Assessment Checklist

| Deliverable | Contents |
| --- | --- |
| Functional design specification | Process description, states, modes, setpoints, alarm list |
| Cycle-time and capacity calculations | Budget, flow, pipe velocity, belt speeds, gate times |
| P&ID, layout and I/O list | Instruments, tags, signal types, fail-safe states |
| Electrical and pneumatic schematics | Safety circuit, valve and spindle power, gate cylinders |
| PLC program | Structured, commented code with the blocks above (or equivalent) |
| HMI project | Screens, alarm list, trends, access levels |
| Simulation and test report | Scenarios, fault injection results, capability data |
| Operations notes | Start-up, stop, reset after a fault, line clearing, format changeover |

Self-check before submitting:

- The cycle budget closes (the sum of phases does not exceed the design cycle).
- Every wait state has a timeout and a defined fault code.
- Gate outputs are closed in every fault and abort condition.
- The fill valve never opens without a bottle and valid permissives.
- Tracking data are validated against sensors and cleared after an abort.
- The E-stop removes power to valves, gates and spindles through hardwired safety.
- Fill capability, cap torque and reject function have each been demonstrated by test.

**Key Points**

- Separate the line state model, the cycle sequencer and the station blocks. Each has one clear responsibility.
- Derive gate outputs from the active step and timers so every fault and abort leaves them closed.
- Size the line from a cycle-time budget, then check flow, pipe velocity, belt speeds and gate timing against it.
- Fill by pulse counting, close early by a learned preact, and keep the scan time short enough that its volume error stays small against the tolerance.
- Judge cap quality by torque and a spin-time window, and fault a head after repeated bad caps.
- Track each bottle with flags, compare the tracking data with sensors after every transfer, and rebuild it only after the line is cleared by hand.
- Use a conveyor speed step to separate bottles before the inspection point.
- Keep safety hardwired and independent of the PLC.
- Verify timer, counter and instruction behavior on the target platform.

**Conclusion**

The bottle filling and capping line brings the core PLC skills together in one machine. Sequencing, high-speed counting, closed-loop correction of valve timing, torque verification, bottle tracking and a defined state model all contribute to a line that fills accurately, rejects only the right bottles and fails safely. Designing from a cycle budget, testing against a simulated process, injecting faults deliberately and keeping protection hardwired are practices that carry over directly to larger packaging lines.

**Related Topics**

- PackML (ISA-TR88.00.02) states, modes and tag structures
- High-speed counters, hardware comparators and interrupt-driven control
- Flowmeter types, calibration and uncertainty
- Servo motion for timing screws, star wheels and rotary fillers
- Torque monitoring and closure quality
- Vision inspection and reject tracking with encoders
- Machine safety design (ISO 13849-1, ISO 14120, IEC 60204-1)
- Statistical process control for fill volumes
- OEE measurement and downtime analysis
- OPC UA and MQTT interfaces for production data and batch records
- Hygienic design and cleaning procedures for filling machines