## Sustainability and Energy Efficient Automation


### Prerequisites

This topic builds on the concepts below. We need them first because every energy-saving technique is some combination of *measuring power*, *changing when equipment runs*, and *changing how hard it works*.

| Prerequisite | Refresher | Why it comes first |
| --- | --- | --- |
| Power vs. energy | Power $P$ (kW) is the rate of energy use. Energy $E$ (kWh) is power accumulated over time. | Savings, billing and carbon accounting are all energy quantities. Peak-demand limits are power quantities. |
| Efficiency and losses | Efficiency $\eta = P_{out}/P_{in}$. The difference is lost as heat, friction or leakage. | Efficient hardware reduces losses, while efficient control reduces unnecessary work. |
| PLC scan cycle and I/O | A PLC repeatedly reads inputs, executes the program and writes outputs. The scan time sets how fast logic reacts. | All control strategies here run as ordinary PLC logic. |
| Variable frequency drive (VFD) | A power converter that varies motor speed by varying output frequency and voltage. | The largest controllable electrical loads in plants are often motors. |
| Machine state model | A defined set of operating states (for example stopped, idle, executing, faulted) with allowed transitions. | Idle detection triggers most standby savings. |
| Industrial communication | PROFINET (an Industrial Ethernet protocol) and OPC UA (a platform-independent, secure data-exchange standard) carry control and information data. | Energy data and commands travel over these networks. |
| Time-series data | Values recorded with timestamps, for example one power reading per second. | Energy analysis is trend analysis. |

**Checkpoint 1** (answer before continuing):

1. A 20 kW motor runs for 5 hours. How much energy does it use?
2. Why does a machine that is "idle" still cost money?

*Answers:* (1) $20 \times 5 = 100$ kWh. (2) Idle equipment still draws power for drives, heaters, hydraulic pumps, compressed-air leaks and controllers. Energy accumulates with time even when no product is made.

### A Concrete Scenario First

A packaging cell runs two shifts, five days a week.

- During breaks and between shifts, the cell sits idle with servo drives energized, a hydraulic pump running, a heater holding temperature and a compressed-air system leaking.
- A pump on the cell's cooling circuit runs at full speed all day, and a throttling valve trims the flow.
- Nobody knows what the cell costs per 1000 products, because energy is billed only at the plant's main meter.

Three questions follow, and they define the structure of this topic:

1. **How much** energy goes where? (measurement)
2. **What** can the control program switch off, slow down or schedule? (control strategies)
3. **How do we prove** and report the improvement? (management and reporting)

### Core Concepts: Four Levers of Efficient Automation

"Sustainability" in automation covers energy, greenhouse-gas emissions, materials, water, compressed air and equipment lifetime. For a PLC engineer the practical work falls into four levers:

1. **Efficient equipment**: choose high-efficiency motors and drives, and size them correctly.
2. **Efficient control**: use PLC logic to avoid waste (standby management, speed control, load scheduling).
3. **Measurement and visibility**: meter energy at the right level and expose the data.
4. **Management and reporting**: turn data into indicators, baselines, targets and carbon figures.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="400" fill="#FFFFFF" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Four Levers of Energy Efficient Automation (svg_diagram)</text>
<rect x="60" y="50" width="500" height="62" rx="8" fill="#E8F0FE" stroke="#3B6BC4" stroke-width="2" />
<text x="310" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">1. Efficient equipment</text>
<text x="310" y="96" text-anchor="middle" font-size="12" fill="#1a1a1a">IE / IES motors and drives, right-sizing, low-loss supplies</text>
<rect x="60" y="125" width="500" height="62" rx="8" fill="#E6F4EA" stroke="#2E7D4F" stroke-width="2" />
<text x="310" y="151" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">2. Efficient control</text>
<text x="310" y="171" text-anchor="middle" font-size="12" fill="#1a1a1a">Standby / pause, speed control, demand limiting, leak tests</text>
<rect x="60" y="200" width="500" height="62" rx="8" fill="#FFF4E0" stroke="#C77700" stroke-width="2" />
<text x="310" y="226" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">3. Measurement and visibility</text>
<text x="310" y="246" text-anchor="middle" font-size="12" fill="#1a1a1a">Energy meters, utility meters, PROFIenergy, OPC UA data</text>
<rect x="60" y="275" width="500" height="62" rx="8" fill="#F3E8FD" stroke="#7B3FB0" stroke-width="2" />
<text x="310" y="301" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">4. Management and reporting</text>
<text x="310" y="321" text-anchor="middle" font-size="12" fill="#1a1a1a">EnPI, baseline, targets, carbon footprint, product passport</text>
<polyline points="560,306 640,306 640,81 562,81" fill="none" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowEE)" />
<text x="652" y="180" font-size="12" fill="#1a1a1a">Continual</text>
<text x="652" y="196" font-size="12" fill="#1a1a1a">improvement</text>
<text x="652" y="212" font-size="12" fill="#1a1a1a">loop</text>

<text x="60" y="370" font-size="11" fill="`#1a1a1a`">Measure first: savings that cannot be measured cannot be verified or reported.</text>

</svg>

**Key Points**

- Measure before you optimize, because a saving you cannot measure cannot be verified.
- The biggest wins usually come from avoiding unnecessary operation (idle time, leaks, over-speed) rather than from tuning the process itself.
- Energy management must never compromise process quality, availability or functional safety.

### Energy Fundamentals

#### Energy, Power and Specific Consumption

$$E = \int_{t_0}^{t_1} P(t)\,dt \approx \sum_{k} P_k \,\Delta t$$

The sum form is what a PLC or edge device computes from sampled power readings. A key indicator is **specific energy consumption** (SEC), energy per unit of output:

$$SEC = \frac{E}{Q}$$

where $Q$ is the output (parts, kilograms, batches or cubic metres).

#### Emissions from Electricity

$$m_{CO_2} = E \times EF$$

$EF$ is the emission factor in kg CO2e per kWh. It depends on the grid and the time period, so always record which factor you used.

#### Pump and Fan Affinity Laws

For centrifugal pumps and fans, flow $Q$, head (or pressure) $H$ and shaft power $P$ vary with speed $n$ as:

$$\frac{Q_2}{Q_1}=\frac{n_2}{n_1},\qquad \frac{H_2}{H_1}=\left(\frac{n_2}{n_1}\right)^2,\qquad \frac{P_2}{P_1}=\left(\frac{n_2}{n_1}\right)^3$$

**Worked example** (idealized, friction-dominated system, no static head): a pump needs 30 kW at full speed, and the process needs only 80% of full flow.

$$P_2 = 30 \times 0.8^3 = 30 \times 0.512 = 15.36\ \text{kW}$$

Saving: $30 - 15.36 = 14.64$ kW. Over 6000 operating hours, that is $14.64 \times 6000 = 87{,}840$ kWh per year. Real savings are lower because drive and motor losses and static head reduce the ideal figure, and a throttling valve at the same flow typically saves far less than speed control does.

### Measurement: Seeing Where Energy Goes

We need measurement before control because every strategy below must be verified against data.

| Level | Typical device | Quantities | Typical interface |
| --- | --- | --- | --- |
| Plant or feeder | Energy meter or power-quality analyzer | kWh, kW, power factor, harmonics | Modbus, PROFINET, OPC UA, pulse output |
| Significant consumer (machine, line, large motor) | Compact energy meter or meter I/O module | kWh, kW, current | Fieldbus or meter terminal |
| Drive | Drive-internal energy estimate | kW, kWh (estimate) | Fieldbus telegram |
| Device with standard energy profile | PROFIenergy-capable device | Power and energy values | PROFINET or OPC UA |
| Utilities | Flow or heat meters | Compressed air, steam, gas, water, heating and cooling | Analog, pulse, fieldbus |
| Context | Production counters, temperatures, machine state | Output, ambient conditions | PLC tags |

Steam, compressed air, heating, cooling and industrial gas usage all offer savings potential, and accurate measurements are essential for informed decisions. [automation](https://www.automation.com/article/utility-consumption-monitoring-sustainability)

**Practical rules**

- For accumulated energy, prefer the meter's own energy counter over integrating sampled power in the PLC. Integration error grows with the sampling interval.
- Keep a status or quality flag with every value. PROFIenergy measurement responses carry a status per measured value alongside the value itself. [siemens](https://support.industry.siemens.com/cs/attachments/66829209/FAQ_66829209_PROFIenergy_fct_Motorstarter_eng.pdf)
- Synchronize time stamps across meters and controllers.
- Record the production context (output, state, ambient conditions), because it is needed to normalize energy figures.
- Meter accuracy classes (for example class 1 or 0.5S under the IEC 62053 series) should match the decision being made.

### Efficient Equipment: Motors and Drives

Electric motors and the drives that control them are often the largest electrical consumers in automated plants, so their efficiency classes matter at purchase time.

#### Efficiency Classes

| Standard | Applies to | Classes |
| --- | --- | --- |
| IEC 60034-30-1 | Line-fed, fixed-speed motors | IE1 to IE4 |
| IEC TS 60034-30-2 | Converter-fed, variable-speed motors | IE1 to IE5 |
| IEC 61800-9-2 | Drive electronics (complete drive module, CDM) | IE0 to IE2 |
| IEC 61800-9-2 | Drive plus motor (power drive system, PDS) | IES0 to IES2 |

The motor standards cover line-fed motors with IE1 to IE4 and speed-controlled motors with IE1 to IE5, while IEC 61800-9-2 defines IE0 to IE2 for drives. IEC 61800-9-2 also defines IES0 to IES2 for the whole power drive system and defines operating points in full-load and partial-load operation at which losses must be determined. [danfoss](https://files.danfoss.com/test/Drives/DKDDPB417A502_Ecodesign_A5_LR.pdf)[siemens](https://mall.industry.siemens.com/mall/en/hu/Catalog/Products/10569819)

**Key facts**

- IEC 61800-9 was published in March 2017, and it is heavily based on the earlier European standard EN 50598. Edition 2.0 of Part 9-2 appeared in October 2023. [danfoss](https://www.danfoss.com/en/service-and-support/articles/dds/a-new-international-standard-for-energy-efficiency-iec61800-9/)[ansi](https://webstore.ansi.org/preview-pages/IEC/preview_iec61800-9-2%7Bed2.0%7Db.pdf)
- The IES class of a drive-motor combination cannot be found by simply adding the IE class of the motor and the IE class of the drive. [danfoss](https://www.danfoss.com/en/service-and-support/articles/dds/a-new-international-standard-for-energy-efficiency-iec61800-9/)
- IEC 61800-9 does not classify the driven equipment itself, but it provides input for assessing it under the extended product approach. [bsigroup](https://knowledge.bsigroup.com/products/adjustable-speed-electrical-power-drive-systems-ecodesign-for-power-drive-systems-motor-starters-power-electronics-and-their-driven-applications-energy-efficiency-indicators-for-power-drive-systems-and-motor-starters)
- Commission Regulation (EU) 2019/1781 tightens requirements for motors and sets efficiency limits for frequency converters. New minimum efficiency requirements applied from July 2021. Regulatory details change, so confirm against the current legal text for your market. [siemens](https://mall.industry.siemens.com/mall/en/hu/Catalog/Products/10569819)[danfoss](https://www.danfoss.com/en-in/about-danfoss/our-businesses/drives/drives-expert-hub/energy-efficiency-directive-new/)

#### Engineering Guidance

- **Right-size.** An oversized motor runs at low load, where efficiency and power factor are usually worse.
- **Use variable speed** for pumps, fans and compressors with varying demand.
- **Check part-load data.** Standardized part-load loss points allow comparison at realistic operating points, not just at nominal load.
- **Consider regeneration or a shared DC bus** where machines frequently brake, so braking energy is reused instead of dissipated in a brake resistor.
- **Reduce holding energy**, for example by using mechanical brakes instead of holding torque during long stops (only where the safety concept allows).

### Efficient Control Strategies in the PLC

We need measurement and efficient hardware in place first, because control strategies decide *when* and *how hard* that hardware works.

| Strategy | Principle | Typical PLC implementation |
| --- | --- | --- |
| Standby / pause management | Put idle consumers into low-energy states and wake them in time | Idle detection, debounce timer, standby command, wake logic |
| Demand-based speed control | Match speed to required flow or pressure | PID loop on pressure or flow, VFD speed setpoint |
| Peak-demand limiting | Keep the average demand in the billing interval below a target | Projection of interval demand, prioritized load shedding |
| Compressed-air management | Cut leakage and avoid over-pressure | Idle-time valve shutoff, leak test routine, pressure setpoint reduction |
| Thermal management | Avoid simultaneous heating and cooling, lower holding setpoints when idle | Deadbands, interlocks, schedule or idle-based setpoint reset |
| Motion optimization | Smooth profiles and coordinated moves reduce peak power and mechanical stress | Jerk-limited profiles, cycle-time balancing |
| Scheduling | Run flexible loads when energy is cheaper or cleaner | Time-of-use schedule, signals from an energy management system |

#### Idle Detection

Idle detection uses a machine state model, which is a defined set of states such as stopped, idle, executing and faulted. Standby is allowed only when the machine is in a state with no pending work and no fault. The decision should also use the *expected* duration of the pause, because a pause that is shorter than the device's transition times saves nothing and may cost energy.

#### Compressed Air: Worked Leak Example

Assumptions (illustrative values, not measurements): leakage of 0.5 m³/min of free air, specific compressor energy of 0.11 kWh/m³, and 8000 operating hours per year.

$$0.5\ \text{m}^3/\text{min} \times 60 = 30\ \text{m}^3/\text{h}$$



$$30 \times 0.11 = 3.3\ \text{kWh/h}$$



$$3.3 \times 8000 = 26{,}400\ \text{kWh/year}$$

At an assumed 0.12 USD/kWh this is about 3,168 USD per year for one leak population. A PLC can help by measuring air flow during non-production periods and raising an alarm when the idle baseline rises.

### Standardized Standby Management: PROFIenergy

PROFIenergy is a standardized way for a controller to command energy-saving states in consuming devices. We need the machine state model (idle detection) first, because PROFIenergy only executes what the controller decides.

#### Architecture

PROFIenergy is a profile that manages energy usage during planned and unplanned production breaks over PROFINET, with no additional hard-wired systems. It relies on three elements: a controlling device (usually a PLC, but possibly a supervisory system or dedicated energy controller), the PROFINET network, and the consuming unit, which may be a single device, a cell or a larger subsystem. The switching mechanisms live inside the consumers, where the vendor's firmware agent decides how to react to each command. [PROFIenergy +2](https://en.wikipedia.org/wiki/PROFIenergy)

Each device receives the pause time and then decides, in a predefined manner, which energy-saving mode to enter. Energy-management data uses acyclic communication and does not interfere with normal PROFINET operation. [uspto](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/10108214)[controleng](https://www.controleng.com/energy-management-for-industrial-networks/)

A design benefit is a clear separation between the energy-management program sections and the control logic, so each can be tested and commissioned independently. [automationworld](https://www.automationworld.com/home/article/13299026/get-energy-costs-under-control)

#### Services and Commands

The profile offers two service groups: standby management, which switches unused consumers into energy-saving modes during breaks, and measurement, which retrieves energy data identified by measurement IDs. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30141/annex-c)

| Group | Examples (from vendor documentation) |
| --- | --- |
| Control commands | `START_Pause`, `START_Pause` with time response, `END_Pause` |
| Interrogation commands | `List_Energy_Saving_Modes`, `Get_Mode`, `PEM_Status`, `PE_Identify`, `Query_Version`, `Get_Measurement_List`, `Get_Measurement_Values` |

Source for the command names: a drive manufacturer's function diagram lists these control and interrogation commands. A PLC vendor's library provides function blocks such as one to start and end a pause for an IO device and another to send arbitrary PROFIenergy commands. [manualslib](https://www.manualslib.com/manual/1313634/Siemens-G130.html?page=1120)[siemens](https://support.industry.siemens.com/cs/attachments/66829209/FAQ_66829209_PROFIenergy_fct_Motorstarter_eng.pdf)

#### Device States

The standardized state values include 0xF0 (productive operation with standby management disabled), 0xFF (ready to operate, standby management enabled), 0x01 to 0x1F (manufacturer-defined energy-saving modes) and 0xFE (Wake-on-LAN sleep mode, where the device cannot communicate). [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30141/annex-c)

```mermaid
stateDiagram-v2
    state "Ready to operate 0xFF" as READY
    state "Moving to saving mode" as MOVING
    state "Energy saving mode 0x01 to 0x1F" as SAVING
    state "Sleep with Wake-on-LAN 0xFE" as SLEEP
    [*] --> READY
    READY --> MOVING : START_Pause
    MOVING --> SAVING : mode reached
    SAVING --> READY : END_Pause
    SAVING --> SLEEP : device dependent
    SLEEP --> READY : wake
```

This diagram is a simplified view of the state values above. Transition details depend on the device implementation.

#### Measurement and Standard Data Models

PROFIenergy metering data follows IEC 61557-12, and the same functions are available as an OPC UA information model (part 30141), implementable on a device, on an edge proxy or at the IT level. The first version focused on electrical energy and anticipated other media such as gas, steam, compressed air and water in the future. [profinet](https://www.profinet.com/profinet-explained/profienergy)[profibus](https://sk.profibus.com/technology/energy-efficiency/use-cases)

#### Savings Claims

One industry article states that PROFIenergy mechanisms can reduce consumption by up to 80% during production pauses. [Unverified] Treat this as an upper bound from a vendor-neutral association article, not an expected result. The saving for your equipment depends on the idle hours, the device's saved fraction and its wake-up time. [controleng](https://www.controleng.com/energy-management-for-industrial-networks/)

**Worked example** (assumptions illustrative): a cell idles 3000 h per year at 6 kW, and pause mode saves 60%.

$$6 \times 0.6 \times 3000 = 10{,}800\ \text{kWh/year}$$

With an assumed emission factor of 0.4 kg CO2e/kWh:

$$10{,}800 \times 0.4 = 4{,}320\ \text{kg CO}_2\text{e} = 4.32\ \text{t}$$

#### Example: Pause Manager Logic

[Inference] The following function block is an illustrative design for the *decision* side of standby management. It issues one-scan command pulses that you would connect to your platform's PROFIenergy command blocks. It is not vendor library code. Behavior may vary across runtimes and Structured Text dialects. Whether a device returns to ready automatically after the advertised pause time depends on its implementation, so check the device documentation.

```iecst
TYPE E_PauseState :
(
    RUNNING  := 0,
    DEBOUNCE := 1,
    PAUSED   := 2,
    WAKING   := 3
);
END_TYPE

FUNCTION_BLOCK FB_PauseManager
VAR_INPUT
    xLineIdle         : BOOL;            // machine state model: idle or stopped, no pending work
    xProductionDemand : BOOL;            // new work or operator start request
    xFault            : BOOL;            // fault that must wake or keep equipment awake
    xDevicesReady     : BOOL;            // all consumers report ready (from a status query)
    tExpectedPause    : TIME;            // planned or predicted pause; T#0S if unknown
    tMinWorthwhile    : TIME := T#120S;  // device time to pause + time to operate + margin
    tDebounce         : TIME := T#30S;
    tWakeTimeout      : TIME := T#120S;
END_VAR
VAR_OUTPUT
    xCmdStartPause    : BOOL;            // one-scan pulse
    xCmdEndPause      : BOOL;            // one-scan pulse
    tPauseTime        : TIME;            // pause duration sent with the start command
    xWakeTimeout      : BOOL;            // alarm: devices not ready in time
    eState            : E_PauseState := E_PauseState.RUNNING;
END_VAR
VAR
    fbDebounce : TON;
    fbWake     : TON;
END_VAR

xCmdStartPause := FALSE;
xCmdEndPause   := FALSE;

fbDebounce(IN := (eState = E_PauseState.DEBOUNCE), PT := tDebounce);
fbWake(IN := (eState = E_PauseState.WAKING), PT := tWakeTimeout);

CASE eState OF
    E_PauseState.RUNNING:
        xWakeTimeout := FALSE;
        IF xLineIdle AND NOT xFault AND NOT xProductionDemand
           AND (tExpectedPause >= tMinWorthwhile) THEN
            eState := E_PauseState.DEBOUNCE;
        END_IF

    E_PauseState.DEBOUNCE:
        IF NOT xLineIdle OR xProductionDemand OR xFault
           OR (tExpectedPause < tMinWorthwhile) THEN
            eState := E_PauseState.RUNNING;
        ELSIF fbDebounce.Q THEN
            tPauseTime     := tExpectedPause;
            xCmdStartPause := TRUE;
            eState         := E_PauseState.PAUSED;
        END_IF

    E_PauseState.PAUSED:
        IF xProductionDemand OR xFault THEN
            xCmdEndPause := TRUE;
            eState       := E_PauseState.WAKING;
        END_IF

    E_PauseState.WAKING:
        IF xDevicesReady THEN
            eState := E_PauseState.RUNNING;
        ELSIF fbWake.Q THEN
            xWakeTimeout := TRUE;
        END_IF
END_CASE
```

**Design notes**

- The wake request should be issued early enough to cover the device's "time to operate". Drive the `xProductionDemand` input from a *planned* start time minus that wake-up time where schedules are known.
- For unplanned stops the expected pause is unknown. The profile's use cases describe reducing demand first as if for a short pause, then moving to a deeper saving state if the repair takes longer. [automationworld](https://www.automationworld.com/home/article/13299026/get-energy-costs-under-control)
- Do not put safety-related devices or interlocks into energy-saving modes unless the safety concept explicitly allows it.

### Peak-Demand Limiting

Many electricity tariffs charge for the highest average power over a fixed interval (for example 15 minutes). The PLC can project the interval average and shed non-critical loads before the limit is exceeded.

With interval length $T$, elapsed time $t$, accumulated energy $E_{acc}$ and present power $P_{now}$, the projected interval average is:

$$P_{proj} = \frac{E_{acc} + P_{now}\,(T - t)}{T}$$

[Inference] The block below is an illustrative design, not a standard algorithm. `TIME_TO_REAL` is assumed to return milliseconds, which is runtime dependent. Only shed loads that tolerate interruption, such as buffered heaters, charging, batch ventilation or storage tanks. Never shed safety or process-critical loads.

```iecst
FUNCTION_BLOCK FB_DemandLimiter
VAR_INPUT
    rPowerKW       : REAL;                 // instantaneous total plant power in kW
    rLimitKW       : REAL;                 // target average demand for the interval in kW
    rHystKW        : REAL := 20.0;
    xIntervalStart : BOOL;                 // pulse at each demand-interval boundary
    tCycle         : TIME;                 // task cycle time
    rIntervalS     : REAL := 900.0;        // interval length in seconds
    rMinElapsedS   : REAL := 60.0;         // ignore noisy early projections
    tActionDelay   : TIME := T#10S;        // minimum time between actions
END_VAR
VAR_OUTPUT
    rProjectedKW   : REAL;
    iShedCount     : INT;
    aShed          : ARRAY[1..4] OF BOOL;  // index 1 is shed first and restored last
END_VAR
VAR
    fbTrig     : R_TRIG;
    fbDelay    : TON;
    rEnergyKWs : REAL;
    rElapsedS  : REAL;
    rCycleS    : REAL;
    xAction    : BOOL;
END_VAR

rCycleS := TIME_TO_REAL(tCycle) / 1000.0;

fbTrig(CLK := xIntervalStart);
IF fbTrig.Q THEN
    rEnergyKWs := 0.0;
    rElapsedS  := 0.0;
END_IF

rEnergyKWs := rEnergyKWs + rPowerKW * rCycleS;
rElapsedS  := MIN(rElapsedS + rCycleS, rIntervalS);

rProjectedKW := (rEnergyKWs + rPowerKW * (rIntervalS - rElapsedS)) / rIntervalS;

fbDelay(IN := NOT xAction, PT := tActionDelay);
xAction := FALSE;

IF fbDelay.Q AND (rElapsedS >= rMinElapsedS) THEN
    IF (rProjectedKW > rLimitKW) AND (iShedCount < 4) THEN
        iShedCount        := iShedCount + 1;
        aShed[iShedCount] := TRUE;
        xAction           := TRUE;
    ELSIF (rProjectedKW < (rLimitKW - rHystKW)) AND (iShedCount > 0) THEN
        aShed[iShedCount] := FALSE;
        iShedCount        := iShedCount - 1;
        xAction           := TRUE;
    END_IF
END_IF
```

**Output** (worked case): interval 900 s, elapsed 300 s, accumulated energy 144,000 kW·s (an average of 480 kW), present power 520 kW, limit 500 kW, hysteresis 20 kW.

| Step | Calculation | Result |
| --- | --- | --- |
| Projection | $(144{,}000 + 520 \times 600)/900$ | $506.7$ kW, above the 500 kW limit, so shed load 1 |
| After shedding a 30 kW load | $(144{,}000 + 490 \times 600)/900$ | $486.7$ kW, below the limit |
| Restore check | $486.7 < 500 - 20 = 480$? | No, so hold the load shed |

### Energy Data Architecture

```mermaid
flowchart LR
    M[Energy and utility meters] --> PLC[PLC or edge controller]
    D[Drives and PROFIenergy devices] --> PLC
    PLC -->|OPC UA| HIST[Time-series historian]
    HIST --> EMS[Energy management system]
    EMS --> KPI[EnPI and baseline reports]
    EMS --> PCF[Carbon footprint calculation]
    PCF --> AAS[Asset Administration Shell or product passport]
    EMS -->|schedules and limits| PLC
```

**Design guidance**

- Let the PLC handle real-time decisions (pause, shed, speed). Let the energy management system handle slow decisions (reports, scheduling, benchmarking).
- Use standard information models (for example the OPC UA energy model) so analytics need less custom mapping.
- Treat energy data and write-back paths (schedules, limits) as security-relevant. A remote ability to shed loads or pause equipment is a control path and needs access control.
- Keep a fallback: if communication to the energy system fails, the PLC should continue safely with local limits.

### Energy Management KPIs

We need metering and baselines before targets, because an improvement is a comparison.

An energy performance indicator (EnPI) is a quantitative measure of energy performance, definable at the level of an organization, facility, piece of equipment, system or process, and improvement is determined by comparing current EnPIs with the initial values from the energy baseline. ISO 50006:2023 gives guidance on establishing, using and maintaining EnPIs and energy baselines (EnBs), including measuring and monitoring performance and demonstrating improvement. [energy](https://www1.eere.energy.gov/manufacturing/eguide/iso_step_2_7.html)[iso](https://www.iso.org/standard/79367.html)

A common form is simple energy intensity: energy consumption divided by productive output. When factors such as production volume significantly affect energy performance, the EnPI and the baseline must be normalized. Under ISO 50001, each significant energy use should have at least one EnPI. [iso step 2 7 +2](https://www1.eere.energy.gov/manufacturing/eguide/iso_step_2_7.html)

**Worked example** (regression baseline): a baseline model derived from a reference period is $E_{exp} = a + b\,Q$, with $a = 12{,}000$ kWh per month (fixed load) and $b = 0.9$ kWh per unit. This month produced $Q = 40{,}000$ units and used 45,600 kWh.

$$E_{exp} = 12{,}000 + 0.9 \times 40{,}000 = 48{,}000\ \text{kWh}$$



$$\text{Saving} = 48{,}000 - 45{,}600 = 2{,}400\ \text{kWh} \approx 5\%$$

Normalization prevents a low-production month from looking like an efficiency gain.

**Example: per-batch energy in the PLC**

```iecst
FUNCTION_BLOCK FB_BatchEnergy
VAR_INPUT
    xBatchActive  : BOOL;
    udiMeterWh    : UDINT;    // cumulative energy counter in Wh
    udiGoodParts  : UDINT;    // cumulative good-part counter
END_VAR
VAR_OUTPUT
    rBatchKWh     : REAL;
    rKWhPerPart   : REAL;
    xResultValid  : BOOL;     // one-scan pulse at batch end
END_VAR
VAR
    fbStart       : R_TRIG;
    fbEnd         : F_TRIG;
    udiMeterStart : UDINT;
    udiPartsStart : UDINT;
END_VAR

fbStart(CLK := xBatchActive);
fbEnd(CLK := xBatchActive);
xResultValid := FALSE;

IF fbStart.Q THEN
    udiMeterStart := udiMeterWh;
    udiPartsStart := udiGoodParts;
END_IF

IF fbEnd.Q THEN
    // unsigned subtraction tolerates a single counter wrap in most runtimes
    rBatchKWh := UDINT_TO_REAL(udiMeterWh - udiMeterStart) / 1000.0;
    IF udiGoodParts <> udiPartsStart THEN
        rKWhPerPart := rBatchKWh / UDINT_TO_REAL(udiGoodParts - udiPartsStart);
    ELSE
        rKWhPerPart := 0.0;
    END_IF
    xResultValid := TRUE;
END_IF
```

**Output** (example values): a batch with a meter delta of 360,000 Wh and 4500 good parts gives `rBatchKWh` = 360.0 kWh and `rKWhPerPart` = 0.08 kWh per part. Wrap-around handling and conversion behavior vary by runtime, so test with values near the counter limit.

### Carbon Accounting and Digital Product Passport

Energy figures become carbon figures through emission factors, and per-product carbon figures are increasingly requested along supply chains.

**Scopes (greenhouse-gas accounting refresher):** Scope 1 covers direct emissions (for example on-site fuel combustion), Scope 2 covers purchased electricity, steam and heat, and Scope 3 covers value-chain emissions. Machine-level electricity data supports Scope 2 and product-level footprints.

**From machine data to product footprint.** Research proposes capturing machine-level time-series data, linking it to digital asset models, and aggregating energy and material data at process level to calculate product carbon footprints dynamically and traceably. A simple allocation for electricity at one process step is: [tuwien](https://repositum.tuwien.at/handle/20.500.12708/224994?mode=full)

$$PCF_{part} = \frac{E_{process} \times EF}{N_{parts}}$$

Using the batch example above, $0.08\ \text{kWh/part} \times 0.4\ \text{kg/kWh} = 0.032$ kg CO2e per part for process electricity alone. A full product footprint also includes materials, transport and other steps, and it must follow a recognized method. ISO 14067:2018 defines requirements and guidelines for quantifying the carbon footprint of products. [zenodo](https://zenodo.org/records/13886349)

**Data models.** The Industrial Digital Twin Association's Carbon Footprint submodel template for the Asset Administration Shell (AAS) provides a way to exchange an asset's carbon footprint between partners in a value chain, and it does not replace the relevant certificates. The EU's digital product passport concept is expected to become mandatory for certain product groups such as batteries, and the AAS is considered a promising basis. The passport comes under the EU's ecodesign regulation for sustainable products. A demonstration at SPS 2023 showed a passport prototype with a product carbon footprint profile based on OPC UA together with AAS file and REST interfaces. [IDTA 2023 0 9 Submodel CarbonFootprint +3](https://industrialdigitaltwin.org/wp-content/uploads/2024/01/IDTA-2023-0-9-_Submodel_CarbonFootprint.pdf)

[Inference] For a PLC engineer, the practical implication is to design tag structures and data collection so that energy per product, per batch or per process step can be extracted with consistent identifiers and time stamps. Exact reporting obligations vary by product group, region and date, so confirm them with your compliance team.

### Emerging Directions

[Speculation] The following are plausible directions, not established practice. Adoption speed varies by industry.

- **Grid-interactive plants.** Controllers may shift flexible loads in response to price or carbon-intensity signals.
- **Model-based and learning-based optimization.** Predictive control of thermal and compressed-air systems may supplement fixed rules, with the PLC retaining local safety limits.
- **DC distribution and shared energy storage** inside machines and lines to reuse braking energy.
- **Standardized sustainability data** (carbon footprint, nameplate, energy profile) delivered as machine-readable digital twins.

### Implementation Roadmap

1. **Energy review.** List energy sources and major consumers, and identify significant energy uses.
2. **Metering plan.** Meter significant uses and the production context needed for normalization.
3. **Baseline.** Collect representative data, define EnPIs and build a normalized baseline.
4. **Quick wins.** Fix leaks, remove simultaneous heating and cooling, and set idle-time shutoffs.
5. **Control upgrades.** Add pause management, speed control and demand limiting with local limits.
6. **Equipment upgrades.** Replace or right-size motors, drives and supplies using life-cycle cost, not purchase price alone.
7. **Verify.** Compare normalized results with the baseline and keep the evidence.
8. **Report and iterate.** Feed results into targets, carbon reporting and the next review cycle.

### Risks and Pitfalls

- **Wake-up penalties.** Entering a deep mode for a short pause can cost more than it saves or delay restart. Use a minimum worthwhile pause time.
- **Frequent cycling.** Repeated start-stop cycles can stress motors, contactors, heaters and mechanical parts.
- **Safety and quality conflicts.** Energy modes must not defeat safety functions, interlocks, hygiene requirements or temperature-critical process states.
- **Unnormalized comparisons.** A drop in energy caused by lower production is not an efficiency gain.
- **Double counting.** Overlapping measures (for example speed control plus a pressure reduction) rarely add up linearly.
- **Poor metering.** Wrong ratios, low accuracy classes or missing time sync produce misleading KPIs.
- **Rebound effects.** Savings may be offset if freed capacity is used for more output without efficiency checks.
- **Security.** Energy write-back channels (limits, schedules, pause commands) can disrupt production if abused.

**Checkpoint 2** (verify understanding):

1. A pump runs at 70% speed in a friction-dominated system. What fraction of full-speed power does the idealized affinity law predict?
2. Why must a pause command consider a device's time to operate?
3. Why is a regression-based baseline better than comparing raw monthly kWh?
4. A projection is 506.7 kW against a 500 kW limit with a 20 kW hysteresis. At what projected value may a shed load be restored?

*Answers:* (1) $0.7^3 = 0.343$, about 34%. (2) The device needs time to become productive again, so waking too late delays production and waking late nullifies the saving. (3) It adjusts for production volume and other drivers, so a low-output month does not look like an efficiency gain. (4) Only when the projection falls below $500 - 20 = 480$ kW.

**Conclusion**

Energy efficient automation combines four levers: efficient equipment, efficient control, reliable measurement, and management that turns data into verified, reportable results. For PLC engineers, the main contributions are idle detection and standby management (standardized by PROFIenergy where devices support it), speed and load control, demand limiting, and clean energy data with consistent identifiers. Each strategy should be validated against a normalized baseline, designed around safety and process quality, and documented so that energy and carbon reporting can rely on it.

**Related Topics**

- PROFIenergy and OPC UA energy information models
- IEC 61557-12 and energy meter selection
- Variable frequency drives and regenerative drive systems
- Compressed-air system optimization
- ISO 50001, ISO 50006 and energy baselines
- Greenhouse-gas accounting and ISO 14067 product carbon footprints
- Asset Administration Shell and digital product passports
- Demand response and grid-interactive manufacturing
- Machine state models and standby logic
- Industrial cybersecurity for energy data