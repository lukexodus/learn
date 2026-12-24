## Counter and Encoder Modules


### Overview

A **counter module** is a PLC I/O module that counts electrical pulses at a rate faster than the controller's scan time can capture. An **encoder module** is a counter module with additional hardware to decode the signals of a position or speed encoder, typically quadrature (A/B/Z) or absolute (SSI, BiSS, EnDat) signals.

Standard digital input modules are sampled once per scan, so any pulse shorter than the scan time can be missed. High-speed counter (HSC) hardware counts edges independently of the scan, then presents the result to the program as a count, position, frequency, or velocity value. It can also trigger outputs directly in hardware with very low latency.

**Key Points**

- Counter modules capture pulses asynchronously to the PLC scan, so no edges are lost between scans.
- Encoder interfaces decode quadrature signals into position and direction, with 1x, 2x, or 4x resolution multiplication.
- Hardware comparison outputs, capture inputs, and gate inputs provide deterministic response independent of scan time.
- Signal type (single-ended, differential, push-pull, open collector), voltage level, and maximum input frequency must match the sensor.
- Cable length, shielding, and termination dominate real-world reliability.
- Behavior, limits, register layouts, and terminology vary by vendor, firmware, and engineering-software version. Always verify against the device manual.

### Why Standard Inputs Are Insufficient

A standard digital input has an input filter (commonly 0.1 to 10 ms) and is read once per scan. The maximum countable frequency is bounded by both.

$$f_{max,std} \lesssim \frac{1}{2 \cdot T_{scan}}$$

This is the Nyquist-style limit, and in practice the real limit is lower because of filtering and scan jitter.

**Example**

With a 10 ms scan time, the theoretical ceiling is about 50 Hz. A 1000-pulse-per-revolution encoder on a shaft turning at 600 rpm produces:

$$f = \frac{600}{60} \cdot 1000 = 10{,}000\ \text{Hz}$$

This is 200 times beyond what scan-based reading can capture, so a dedicated counter is required.

### Counter Module Architecture

#### Hardware Blocks

| Block | Function |
| --- | --- |
| Input conditioning | Level shifting, filtering, differential receivers (RS-422), optical isolation |
| Quadrature decoder | Converts A/B phase signals into up/down count pulses and direction |
| Counter register | 16, 24, or 32 bit up/down counter, sometimes 64 bit |
| Comparator | Compares the count to preset values and sets hardware outputs or flags |
| Capture register | Latches the count on an external event (for example the Z index or a probe) |
| Timebase | Gate-time or period-measurement clock for frequency and speed |
| Output stage | Fast digital outputs (often 24 V DC) driven from comparator results |
| Backplane interface | Exchanges process data and parameters with the controller |
| Sensor supply | Provides 5 V, 12 V, or 24 V to the sensor, with short-circuit protection |

(svg_diagram) Signal path through a typical encoder counter module:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 280" width="860" height="280" role="img">
<title>Encoder Counter Module Signal Path (svg_diagram)</title>
<rect x="0" y="0" width="860" height="280" fill="#ffffff" />
<text x="430" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Encoder Counter Module Signal Path (svg_diagram)</text>
<rect x="20" y="100" width="100" height="70" rx="6" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="70" y="130" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Encoder</text>
<text x="70" y="150" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">A, B, Z</text>
<line x1="120" y1="135" x2="170" y2="135" stroke="#92400e" stroke-width="3" />
<rect x="170" y="100" width="120" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="230" y="127" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Input stage</text>
<text x="230" y="146" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">filter, isolate,</text>
<text x="230" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">RS-422 receiver</text>
<line x1="290" y1="135" x2="340" y2="135" stroke="#1e3a8a" stroke-width="3" />
<rect x="340" y="100" width="120" height="70" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="400" y="127" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Quadrature</text>
<text x="400" y="146" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">decoder</text>
<line x1="460" y1="135" x2="510" y2="135" stroke="#1e3a8a" stroke-width="3" />
<rect x="510" y="100" width="120" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="570" y="127" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Counter and</text>
<text x="570" y="146" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">capture</text>
<line x1="630" y1="135" x2="680" y2="135" stroke="#166534" stroke-width="3" />
<rect x="680" y="100" width="150" height="70" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="755" y="127" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Backplane</text>
<text x="755" y="146" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">to PLC process image</text>
<line x1="570" y1="170" x2="570" y2="215" stroke="#166534" stroke-width="3" />
<rect x="500" y="215" width="140" height="45" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="2" />
<text x="570" y="235" font-family="Arial, sans-serif" font-size="13" text-anchor="middle" fill="#111111">Comparator</text>
<text x="570" y="251" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#111111">fast hardware outputs</text>
</svg>

### Counter Operating Modes

| Mode | Description | Typical use |
| --- | --- | --- |
| Single-direction counting | Counts rising (or falling) edges of one input, upward or downward | Parts counting, flow meters |
| Up/down counting (two inputs) | One input counts up, another counts down | Bidirectional conveyors |
| Pulse and direction | One input carries pulses, another carries the direction level | Stepper-style command signals |
| Quadrature (A/B) | Two signals 90 degrees apart encode both position and direction | Encoders |
| Frequency measurement | Counts pulses during a fixed gate time | Speed, flow |
| Period measurement | Measures time between edges | Low-frequency speed, where the gate-time method has poor resolution |
| Ring (modulo) counting | Count wraps at a set maximum | Rotary axes, turntables |
| Gated counting | Counting enabled only while a gate input is active | Batching, timed totals |
| Capture / latch | Stores the count when an external event occurs | Registration marks, probe measurement |
| Preset / reset | Loads a stored value on an event | Homing, reference setting |

### Quadrature Encoders

An **incremental encoder** produces two square waves, A and B, offset by 90 electrical degrees. The phase relationship gives direction, and the number of edges gives displacement. Many also provide an index pulse **Z** (also called marker or reference) once per revolution.

**Decoding Resolution**

| Multiplier | Edges counted per cycle | Counts per revolution (for $N$ lines per revolution) |
| --- | --- | --- |
| 1x | One edge of one channel | $N$ |
| 2x | Both edges of one channel | $2N$ |
| 4x | Both edges of both channels | $4N$ |

$$CPR = M \cdot N$$

where $M$ is the multiplier (1, 2, or 4) and $N$ is the encoder's lines (pulses) per revolution.

```mermaid
stateDiagram-v2
    [*] --> S00
    S00 --> S10 : "A rises (forward)"
    S10 --> S11 : "B rises (forward)"
    S11 --> S01 : "A falls (forward)"
    S01 --> S00 : "B falls (forward)"
    S00 --> S01 : "B rises (reverse)"
    S01 --> S11 : "A rises (reverse)"
    S11 --> S10 : "B falls (reverse)"
    S10 --> S00 : "A falls (reverse)"
```

The state labels show the logic levels as AB. Each valid transition moves one step in the sequence 00, 10, 11, 01 (forward) or the reverse. An invalid jump, such as 00 to 11, indicates a missed edge or a noise error, and some modules flag it as a quadrature error.

**Example: Resolution**

A 1024-line encoder is read at 4x.

- Counts per revolution: $CPR = 4 \cdot 1024 = 4096$
- Angular resolution: $\frac{360^\circ}{4096} \approx 0.0879^\circ$
- On a 5 mm lead screw, one count equals $\frac{5\ \text{mm}}{4096} \approx 1.22\ \mu\text{m}$ of linear travel.

**Example: Maximum Input Frequency**

The counter's input frequency limit applies to the signal frequency at the module pins. A 1024-line encoder at 3000 rpm gives:

$$f_A = \frac{3000}{60} \cdot 1024 = 51{,}200\ \text{Hz}$$

Channel A and B each run at 51.2 kHz. At 4x decoding, the count rate is $4 \cdot 51{,}200 = 204{,}800$ counts per second. Check whether the module datasheet specifies its limit in terms of the signal frequency or the count rate, because vendors differ.

### Encoder Signal Types and Electrical Interfaces

| Interface | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Open collector / NPN or PNP | Single-ended transistor output | Simple, low cost | Limited speed, sensitive to noise on long cables |
| Push-pull (HTL) | Single-ended, 10 to 30 V, active drive both ways | Good noise immunity at 24 V | Cable capacitance limits speed |
| TTL / RS-422 (differential) | Complementary pairs such as A and /A, 5 V | Best noise immunity, long cables | Needs a differential receiver and 5 V supply |
| Sin/cos 1 Vpp | Analog sine and cosine, interpolated in the module | Very high resolution | Needs an interpolation-capable module |
| Open-loop sensor (proximity) | Pulses from inductive or photoelectric sensors | Simple | Slow, low resolution |

Mixing logic levels is a common error. Connecting a 24 V HTL encoder to a 5 V TTL input can damage the module, and connecting a 5 V TTL signal to a 24 V input may not reach the switching threshold. Check the voltage range of both devices.

**Wiring and EMC**

- Use shielded twisted-pair cable, with each signal paired with its complement for differential signals.
- Ground the shield at the module end, or at both ends where the installation guidance allows [follow the vendor's grounding scheme].
- Keep encoder cables away from motor power cables and drive outputs.
- Match termination (typically about 120 ohm at the receiver) to the differential line when the module does not provide it.
- Supply voltage drop on long cables can starve the encoder. Use the sense lines or a higher supply voltage where supported.

### Absolute Encoder Interfaces

Absolute encoders report position directly and do not lose it at power-down.

| Interface | Type | Notes |
| --- | --- | --- |
| SSI (Synchronous Serial Interface) | Clocked serial, RS-422 | Module supplies the clock and reads data bits, Gray or binary code |
| BiSS-C | Clocked serial, bidirectional | Supports high speeds and cable delay compensation |
| EnDat | Bidirectional serial (Heidenhain) | Includes diagnostics and parameter access |
| Fieldbus-based (PROFINET, CANopen, EtherCAT) | Encoder is a network device | Position is read over the network, not by a counter module |

**Example: SSI Resolution**

An SSI encoder has 13 bits of single-turn resolution and 12 bits of multi-turn range.

- Counts per revolution: $2^{13} = 8192$
- Revolutions of range: $2^{12} = 4096$
- Total positions: $2^{25} = 33{,}554{,}432$
- Frame length: 25 data bits (plus any status or error bits), and the module's clock frequency and cable length determine the update rate. Check the module manual for the clock frequencies and cable-length limits.

Gray code is converted to binary in the module or in the program, as the module's configuration determines. A conversion applied twice produces wrong values.

### Speed and Frequency Measurement

#### Gate-Time Method

Counts pulses $\Delta n$ over a fixed gate time $T_g$:

$$f = \frac{\Delta n}{T_g}, \qquad \omega = \frac{2\pi \cdot \Delta n}{CPR \cdot T_g}$$

The resolution of one count corresponds to a frequency step of $\frac{1}{T_g}$. This method suits high pulse rates.

#### Period Method

Measures the time $T_p$ between consecutive pulses using a fast clock of frequency $f_{clk}$:

$$f = \frac{f_{clk}}{N_{clk}}$$

where $N_{clk}$ is the number of clock ticks counted per period. This method suits low pulse rates and gives fast updates.

**Example: Gate-Time Resolution**

A 1024-line encoder at 4x is read with a 10 ms gate time.

- Speed resolution: one count in the gate window equals $\frac{1}{0.01} = 100\ \text{counts/s}$
- In rpm: $\frac{100}{4096} \cdot 60 \approx 1.46\ \text{rpm}$ per count

At 1500 rpm, the module counts about $\frac{1500}{60} \cdot 4096 \cdot 0.01 = 1024$ counts per gate, so the quantization error is roughly 0.1%. At 10 rpm, there are only about 6.8 counts per gate, so the error is around 15%, and the period method is the better choice.

Many modules offer a **speed filter** or **averaging** setting, which reduces noise at the cost of slower response.

### Position Functions

#### Preset and Homing

Incremental encoders lose absolute position at power-down, so the machine must establish a **reference** after power-up. Common methods:

- **Reference switch plus Z pulse:** move until the switch is detected, then latch the count at the next Z pulse for repeatable homing.
- **Hard stop:** drive against a mechanical stop and set the position.
- **Fixed reference sensor:** a proximity switch at a known location triggers a capture or preset.

The Z pulse is used with the reference switch because switches vary with temperature and approach speed, while the Z pulse is a precise, repeatable mechanical reference.

#### Capture (Latch) Function

A capture input latches the present count into a register at the instant an event occurs, such as a registration mark, a product edge, or a probe.

$$x_{event} = x_{latched} + v \cdot t_{delay}$$

The correction term compensates for signal delay when the module's input delay and sensor response time are known. The delay values come from the datasheets.

**Example**

A capture input has a total delay of 50 microseconds, and the shaft runs at 2000 mm/s.

$$\Delta x = 2000 \cdot 50 \times 10^{-6} = 0.1\ \text{mm}$$

This is the position error if the delay is not compensated.

#### Ring and Modulo Counters

A ring counter wraps at a configured maximum so that position repeats each cycle. It is suited to rotary tables and endless belts.

$$x_{ring} = x \bmod L$$

where $L$ is the ring length in counts.

#### Overflow and Wrap-Around

A 32-bit signed counter reaches $2^{31} - 1 = 2{,}147{,}483{,}647$ and then rolls over to a negative value (or sets an overflow flag, depending on the module setting).

**Example**

At 204,800 counts per second, a 32-bit signed counter in one direction overflows after:

$$t = \frac{2^{31}}{204{,}800} \approx 10{,}486\ \text{s} \approx 2.9\ \text{h}$$

Design the program to handle wrap-around by using signed difference arithmetic on the count values, as shown in the code later in this section, and not by comparing raw counts.

### Hardware Comparison and Output Control

Counter modules can compare the count to one or more preset values and change an output without involving the PLC scan. This gives a repeatable response time in microseconds.

| Feature | Description |
| --- | --- |
| Compare value(s) | One or more programmed counts that trigger an event |
| Window (range) comparison | Output on while the count is inside a range |
| Output action | Set, reset, toggle, or pulse the output at the compare match |
| Direction qualification | Event only when moving in a selected direction |
| Interrupt generation | Module sends a hardware interrupt to the CPU on the match |
| Output hysteresis | Prevents chatter at the switching point |

**Example: Cut-to-Length Application**

A cutter must trigger when a material feed reaches 1500.0 mm. The encoder gives 0.1 mm per count.

- Target count: $\frac{1500.0}{0.1} = 15{,}000$
- Fast output delay (assumed from datasheet): 20 microseconds
- Material speed: 2000 mm/s
- Position error from output delay alone: $2000 \cdot 20 \times 10^{-6} = 0.04\ \text{mm}$

The mechanical cutter delay is typically much larger, so it is handled by firing early:

$$n_{trigger} = n_{target} - \frac{v \cdot t_{mech}}{res}$$

With $t_{mech} = 15\ \text{ms}$: $n_{trigger} = 15{,}000 - \frac{2000 \cdot 0.015}{0.1} = 15{,}000 - 300 = 14{,}700$.

This lead compensation is valid for constant speed. At varying speed, update the trigger value dynamically from the measured velocity.

### Interfacing with the PLC

#### Process Data

The module typically exposes a block of input and output words in the process image.

| Direction | Typical content |
| --- | --- |
| Inputs to PLC | Current count or position, captured value, measured speed or frequency, status flags (direction, overflow, index seen, compare state), error or diagnostic bits |
| Outputs from PLC | Control bits (enable, reset, preset load, capture arm, output enable), compare values, preset values, speed-gate settings |

Process data update timing depends on the bus cycle and the module's internal update rate. This is separate from the hardware counting, which is continuous. The count in the process image is a snapshot, so a value read by the PLC can already be out of date by the time the program uses it.

#### Command Handshakes

Many modules use a **toggle-bit** or **request/acknowledge** scheme for commands such as "load preset", so that a command is processed once. The program must set the request, wait for the acknowledgment, then clear the request. Skipping the handshake can cause missed or repeated commands. The exact bit assignments are vendor-specific.

#### Parameters

Typical parameters configured at startup:

- Counting mode and decoding multiplier
- Input signal type, voltage level, and filter time
- Direction inversion
- Counter range, ring length, and overflow behavior
- Compare values and output behavior
- Speed measurement method and gate time
- Behavior on error or communication loss, such as outputs off or hold

#### Fail-Safe Behavior

On loss of communication or CPU stop, a module may continue counting, stop counting, or reset the count. Hardware outputs may remain driven by the compare function, turn off, or hold their last state. This must be reviewed against the process hazard analysis and set deliberately.

### Programming Examples

**Example: Position and Velocity from Counts (Structured Text)**

The function block below converts a 32-bit raw count into engineering units, computes velocity from the difference of counts over a fixed task period, and handles 32-bit wrap-around with signed subtraction. Variable names are illustrative, and the source of `RawCount` depends on the platform.

```pascal
FUNCTION_BLOCK FB_EncoderScale
VAR_INPUT
    RawCount    : DINT;          // 32-bit count from the module
    CountsPerMM : REAL := 10.0;  // e.g. 0.1 mm per count
    SamplePeriod: REAL := 0.010; // seconds, must match the task period
    Reset       : BOOL;          // zero the software position reference
END_VAR
VAR_OUTPUT
    Position_mm : REAL;
    Velocity_mms: REAL;
END_VAR
VAR
    PrevCount   : DINT;
    Offset      : DINT;
    Delta       : DINT;
    Initialized : BOOL;
    VelFiltered : REAL;
    Alpha       : REAL := 0.2;   // first-order filter coefficient
END_VAR

IF NOT Initialized THEN
    PrevCount   := RawCount;
    Offset      := RawCount;
    Initialized := TRUE;
END_IF;

IF Reset THEN
    Offset := RawCount;
END_IF;

// Signed subtraction wraps correctly across the 32-bit rollover
// (DINT arithmetic wrap behavior is platform-dependent; many runtimes
// wrap silently, others raise an overflow fault. Verify on your CPU.)
Delta     := RawCount - PrevCount;
PrevCount := RawCount;

IF CountsPerMM > 0.0 AND SamplePeriod > 0.0 THEN
    Position_mm  := DINT_TO_REAL(RawCount - Offset) / CountsPerMM;
    VelFiltered  := VelFiltered + Alpha *
                    ((DINT_TO_REAL(Delta) / CountsPerMM / SamplePeriod) - VelFiltered);
    Velocity_mms := VelFiltered;
END_IF;
END_FUNCTION_BLOCK
```

The first-order filter is:

$$v_{k} = v_{k-1} + \alpha \,(v_{raw} - v_{k-1})$$

A smaller $\alpha$ smooths more but responds more slowly. The task period must be deterministic (a periodic task or an interrupt) for the velocity estimate to be valid, because a variable scan time distorts $\Delta t$.

**Example: Preset Handshake (Structured Text)**

```pascal
FUNCTION_BLOCK FB_PresetHandshake
VAR_INPUT
    Execute     : BOOL;     // rising edge starts the preset
    PresetValue : DINT;
    Ack         : BOOL;     // module acknowledge bit
END_VAR
VAR_OUTPUT
    Req         : BOOL;     // request bit to the module
    PresetOut   : DINT;     // value written to the module
    Busy        : BOOL;
    Done        : BOOL;
    Timeout     : BOOL;
END_VAR
VAR
    rtExec      : R_TRIG;
    tWatch      : TON;
END_VAR

rtExec(CLK := Execute);

IF rtExec.Q AND NOT Busy THEN
    PresetOut := PresetValue;
    Req       := TRUE;
    Busy      := TRUE;
    Done      := FALSE;
    Timeout   := FALSE;
END_IF;

tWatch(IN := Busy, PT := T#1S);

IF Busy THEN
    IF Ack THEN
        Req  := FALSE;
        Busy := FALSE;
        Done := TRUE;
    ELSIF tWatch.Q THEN
        Req     := FALSE;
        Busy    := FALSE;
        Timeout := TRUE;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The request and acknowledge bit semantics, the timing of the acknowledge, and whether the preset value must be written before or together with the request depend on the module. Check the module's command interface description.

### Integration Options

| Approach | Description | When to use |
| --- | --- | --- |
| Dedicated counter or encoder I/O module | Plug-in module in the PLC rack or remote I/O station | Most PLC applications |
| Integrated HSC inputs on a compact PLC | Built-in high-speed inputs on the CPU | Small machines with few axes |
| Technology module with motion functions | Counter plus position control and output logic | Simple positioning without a motion controller |
| Network-attached encoder | Encoder has its own fieldbus interface | Distributed axes, absolute multi-turn |
| Drive-based feedback | Encoder wired to the drive, position shared over the network | Servo axes controlled by a drive |

Counter modules in **remote I/O stations** add network latency and jitter to the process data path, but the counting and compare functions still run locally in the module. Use hardware compare, capture, and interrupt functions for time-critical tasks, and use the network only for supervision, setpoints, and status.

### Accuracy and Error Sources

| Source | Effect | Mitigation |
| --- | --- | --- |
| Input filter too slow | Pulses attenuated or lost at high frequency | Set the filter to match the maximum signal frequency |
| Missing or wrong termination | Reflections cause false edges | Terminate differential lines, and use correct cable |
| Electrical noise | Spurious counts | Shielded twisted pair, differential signaling, proper grounding |
| Encoder edge jitter or non-ideal phase | Quadrature errors | Use quality encoders, check A/B phase and duty cycle |
| Exceeding the maximum input frequency | Missed counts | Check the datasheet and select the correct module or the correct decoding multiplier |
| Mechanical backlash or coupling slip | Position error not seen by the encoder | Direct coupling, and encoder on the load side where needed |
| Scan-time dependence in velocity | Distorted speed | Use a periodic task, or the module's own speed output |
| Z-pulse missed | Homing error | Verify Z-pulse presence and level, and the reference switch timing |
| Power loss with incremental encoder | Lost position | Re-home at startup, or use an absolute encoder |
| Software overflow | Sudden jump in position | Signed delta arithmetic or a wider data type |

### Diagnostics

Typical diagnostic conditions reported by modules:

- **Wire break** or open circuit on encoder channels (differential encoders only, in many modules)
- **Short circuit** on the sensor supply
- **Quadrature error**, where an illegal state transition is detected
- **Overflow** or **underflow** of the counter range
- **Missing Z pulse** or index error
- **Supply under-voltage**
- **Parameter error** or configuration mismatch
- **Module or communication error**

Reporting paths include status bits in the process image, diagnostic alarms in the PLC, module LEDs, and web or tool diagnostics.

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Count drifts with the shaft stationary | Noise on A/B inputs, loose connector | Check shielding, grounding, and filtering, and inspect the wiring |
| Count is lower than expected | Pulses missed at high frequency, filter set too long, wrong decoding multiplier | Verify the maximum frequency, filter time, and 1x/2x/4x setting |
| Count is higher than expected | Noise, or 4x decoding with encoder lines calculated for 1x | Recalculate CPR, and check the multiplier |
| Direction is inverted | A and B swapped | Swap A and B, or use the direction-invert parameter |
| Position jumps occasionally | Quadrature errors, overflow handling, electrical interference | Check the error flags, cable routing, and wrap-around logic |
| Homing result varies | Reference switch timing, missing Z pulse, or switch bounce | Use the Z pulse for the final reference, and slow the approach speed |
| Speed reading is noisy | Short gate time, low pulse count per gate | Use a longer gate time, a speed filter, or the period method |
| Compare output fires late | Mechanical delay, or output uses the scan instead of hardware | Use hardware compare outputs and lead compensation |
| Module not recognized | Wrong configuration, firmware mismatch, wrong device description file | Check the configured module against the hardware |
| No counts at all | Supply missing, wrong signal type or voltage, gate input inactive | Verify the sensor supply, signal levels, and the gate or enable bit |

### Selection Checklist

- Maximum input frequency, and whether it is stated per channel or as a count rate.
- Counter width (16, 24, 32 bit) and overflow behavior.
- Input signal types supported (HTL, TTL, RS-422, sin/cos, SSI, and others).
- Number of channels and the functions available on each (compare, capture, gate).
- Hardware compare outputs, their response time, and output current rating.
- Sensor supply voltage and current.
- Electrical isolation and EMC performance.
- Environmental ratings, such as temperature and vibration.
- Update time of process data and the interface type (backplane or fieldbus).
- Diagnostic features such as wire-break detection and quadrature error flags.
- Safety certification, if the encoder signal is used in a safety function [requires a certified module and encoder].
- Tool support and function blocks provided by the vendor.

### Best Practices

- Calculate the maximum signal frequency and count rate at the highest machine speed, and select the module with margin (for example 20 to 30% [common practice]).
- Use differential (RS-422/TTL) encoders over long cable runs or in noisy environments.
- Match voltage levels and signal types between the encoder and the module before powering up.
- Use the Z pulse for homing, and combine it with a reference switch.
- Use hardware compare, capture, and interrupt functions for time-critical events, and keep high-speed logic out of the cyclic scan.
- Use periodic tasks for velocity calculation, and use signed difference arithmetic to survive overflow.
- Document the encoder lines per revolution, decoding multiplier, mechanical ratio, and the resulting engineering unit scaling.
- Verify the behavior on CPU stop, communication loss, and power cycling, and set outputs and counting behavior deliberately.
- Test the system at the real machine speed, since problems that are invisible at low speed (lost counts, noise) often appear at full speed.
- Keep a backup of module parameters and the encoder's datasheet with the project files.

**Conclusion**

Counter and encoder modules extend a PLC to signals too fast for scan-based input reading. They count pulses in hardware, decode quadrature and serial encoder signals into position and speed, and act on that data with deterministic compare and capture functions. Reliable results depend on matching signal types and voltage levels, selecting a module whose frequency limit covers the application, wiring and shielding the encoder correctly, establishing a repeatable reference, and writing programs that handle overflow, command handshakes, and fail-safe behavior.

**Related Topics**

- Quadrature decoding theory and interpolation of sin/cos encoders
- SSI, BiSS, and EnDat absolute encoder configuration
- Homing sequences and reference-mark strategies
- Hardware interrupts and time-critical organization blocks
- Cut-to-length, flying shear, and registration control applications
- Motion control, electronic gearing, and camming with encoder feedback
- PWM and pulse-train output modules for stepper and servo command
- Velocity filtering and observers for speed estimation
- EMC and shielding practice for encoder cabling
- Functional safety encoders and safe position monitoring