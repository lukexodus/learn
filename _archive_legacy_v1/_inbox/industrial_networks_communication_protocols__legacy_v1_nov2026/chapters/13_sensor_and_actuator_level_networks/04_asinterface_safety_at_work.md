## AS-Interface Safety at Work

### Overview

AS-Interface Safety at Work (also called ASIsafe or AS-i Safety) lets safety-related signals share the same two-wire yellow cable as standard AS-Interface data. Standard AS-i is a single-master, cyclic-polling network for binary sensors and actuators. ASIsafe adds three things on top of it:

- **Safe slaves** transmit a coded safety signal in place of plain input data.
- A **safety monitor** passively listens to the bus and evaluates those codes.
- **Safe outputs** (relays or electronic outputs in the monitor, or safe output slaves) remove power from hazardous actuators when a safety function is requested or a fault is detected.

Emergency stops, guard-door switches and light curtains can therefore be wired to compact modules on the existing cable. Separate safety wiring and a safety fieldbus are not required for these signals.

**Key Points**

- **Coded transmission**: Each safe slave has its own code sequence of eight 4-bit words (a 32-bit pattern), sent one word per polling cycle.
- **Passive monitor**: The safety monitor listens to the master/slave dialogue and compares the received words with a stored code table. It does not poll slaves.
- **Safe state on any doubt**: A missing, repeated, corrupted or out-of-order word makes the monitor switch its safe outputs off.
- **Safety targets**: Systems are certified up to SIL 3 (IEC 61508 / IEC 62061) and PL e, Category 4 (EN ISO 13849-1). The achievable level depends on the certified components and on correct wiring and configuration.
- **Standard data coexists**: Safe and standard slaves share one cable, one master and one address space.
- **Master is not part of the safety function**: The safety monitor independently evaluates the safe slaves. If the master stops polling, the code stops and the monitor switches off.

### Standards and Safety Targets

| Standard / concept | Relevance to AS-i Safety |
| --- | --- |
| ISO 12100 | Risk assessment that defines the required safety performance of each safety function |
| IEC 61508 | Functional safety of electronic systems. Defines SIL 1–4 and the PFH limits |
| IEC 62061 | Machinery functional safety, SIL claim limit (SIL CL) |
| EN ISO 13849-1 | Performance Level (PL a–e) and Categories (B, 1–4) |
| IEC 60204-1 | Stop categories 0 and 1 for emergency stop and protective stop functions |
| ISO 13855 | Positioning of safeguards relative to approach speed and stopping time |

For continuous or high-demand operation, a SIL 3 function must have a probability of dangerous failure per hour in the range:

$$10^{-8} \le PFH < 10^{-7}\ \text{h}^{-1}$$

For a safety function built from subsystems in series (sensor, safe slave, monitor, output, actuator), the PFH values add:

$$PFH_{total} \approx \sum_i PFH_i$$

The individual values come from the manufacturers' certificates and safety manuals. They are not properties of AS-i itself.

Product literature describes the system as certified by TÜV, and one manufacturer states that its AS-i safety monitors reach SIL 3, SIL CL 3 and PL e Category 4. Always confirm against the certificate of the exact device.

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 390" width="800" height="390" font-family="Arial, Helvetica, sans-serif">
<title>AS-i Safety Architecture (svg_diagram)</title>
<rect width="800" height="390" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">AS-i Safety Architecture (svg_diagram)</text>
<rect x="40" y="44" width="220" height="46" rx="6" fill="#d6eaf8" stroke="#34495e" />
<text x="150" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">AS-i Master / Gateway</text>
<text x="150" y="80" text-anchor="middle" font-size="11" fill="#111111">polls all slaves, standard data</text>
<line x1="150" y1="90" x2="150" y2="150" stroke="#34495e" stroke-width="2" />
<line x1="40" y1="150" x2="780" y2="150" stroke="#e5b800" stroke-width="7" />
<text x="560" y="140" text-anchor="middle" font-size="11" fill="#111111">AS-i yellow cable (data + power)</text>
<line x1="100" y1="150" x2="100" y2="210" stroke="#e5b800" stroke-width="3" />
<line x1="250" y1="150" x2="250" y2="210" stroke="#e5b800" stroke-width="3" />
<line x1="400" y1="150" x2="400" y2="210" stroke="#e5b800" stroke-width="3" />
<line x1="550" y1="150" x2="550" y2="210" stroke="#e5b800" stroke-width="3" />
<line x1="710" y1="150" x2="710" y2="210" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="722" y="185" font-size="11" fill="#c0392b">listens only</text>
<rect x="45" y="210" width="110" height="60" rx="6" fill="#fadbd8" stroke="#34495e" />
<text x="100" y="232" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Safe input slave</text>
<text x="100" y="248" text-anchor="middle" font-size="11" fill="#111111">E-stop (2 channels)</text>
<text x="100" y="262" text-anchor="middle" font-size="10" fill="#111111">sends code words</text>
<rect x="195" y="210" width="110" height="60" rx="6" fill="#fadbd8" stroke="#34495e" />
<text x="250" y="232" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Safe input slave</text>
<text x="250" y="248" text-anchor="middle" font-size="11" fill="#111111">Light curtain OSSD</text>
<text x="250" y="262" text-anchor="middle" font-size="10" fill="#111111">sends code words</text>
<rect x="345" y="210" width="110" height="60" rx="6" fill="#e9f7ef" stroke="#34495e" />
<text x="400" y="232" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Standard slave</text>
<text x="400" y="248" text-anchor="middle" font-size="11" fill="#111111">sensors / valves</text>
<rect x="495" y="210" width="110" height="60" rx="6" fill="#fadbd8" stroke="#34495e" />
<text x="550" y="232" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Safe output slave</text>
<text x="550" y="248" text-anchor="middle" font-size="11" fill="#111111">checks release code</text>
<rect x="640" y="210" width="140" height="60" rx="6" fill="#fdebd0" stroke="#c0392b" stroke-width="2" />
<text x="710" y="232" text-anchor="middle" font-size="11" font-weight="bold" fill="#111111">Safety monitor</text>
<text x="710" y="248" text-anchor="middle" font-size="11" fill="#111111">code table + logic</text>
<text x="710" y="262" text-anchor="middle" font-size="10" fill="#111111">safe outputs</text>
<line x1="550" y1="270" x2="550" y2="314" stroke="#34495e" stroke-width="2" />
<rect x="490" y="314" width="120" height="34" rx="5" fill="#eaeded" stroke="#34495e" />
<text x="550" y="336" text-anchor="middle" font-size="11" fill="#111111">Contactor K1</text>
<line x1="710" y1="270" x2="710" y2="314" stroke="#34495e" stroke-width="2" />
<rect x="650" y="314" width="120" height="34" rx="5" fill="#eaeded" stroke="#34495e" />
<text x="710" y="336" text-anchor="middle" font-size="11" fill="#111111">Contactor K2</text>
<text x="40" y="372" font-size="11" fill="#111111">Safety function: safe slave code -&gt; monitor evaluation -&gt; safe output removes actuator power.</text>
</svg>

**Components**

| Component | Function |
| --- | --- |
| Safe input slave | Reads safety contacts or OSSD outputs (E-stop, door switches, light curtains) and replies with code words instead of plain input data |
| Safety monitor | Learns each safe slave's code table, evaluates incoming words, runs the safety logic and switches safe outputs. Can be a standalone unit or integrated in a master or gateway |
| Safe output slave | Receives a coded release signal from the monitor and switches a safe output or contactor |
| AS-i master | Polls all slaves, standard and safe, in the usual cycle |
| Engineering software | Configuration tool (for example the vendor's monitor configurator) for logic, code teach-in, validation and diagnostics |
| AS-i power supply | Provides the data-decoupled supply for the segment, the same as in standard AS-i |

### Safe Code Sequence Principle

A safe slave's ASIC has a safety mode. In this mode, the reply to each cyclic data call from the master is a 4-bit word taken from a code table instead of the real input states. Product documentation describes each safe slave as having a unique code sequence of 8 × 4 bits, which is a 32-bit pattern. The pattern is transmitted four bits at a time while the contacts are closed and repeats after eight scans, and the stored pattern is called a code table. One datasheet for a slave ASIC states that in safety mode the chip answers a data exchange call with a word from the code table, not with the regular input data. [ifm](https://www.ifm.com/us/en/us/learn-more/as-interface/as-i-safety-at-work)[alldatasheet](https://www.alldatasheet.net/html-pdf/2284754/RENESAS/SAP5SD-B-G1-R/5673/16/SAP5SD-B-G1-R.html)

The monitor knows each configured slave's code table because it learned it during set-up, and it expects the next word on every cycle. The monitor only listens to the exchange between master and safe slave, and it switches its output off safely if the code sequence arrives incompletely or not at all. [ifm](https://www.ifm.com/us/en/us/learn-more/as-interface/as-i-safety-at-work)

#### Slave Response States

| Channel state | Slave response | Monitor interpretation |
| --- | --- | --- |
| Both channels active | The next word of the full code sequence | Safe input enabled (release possible) |
| One channel inactive | A half sequence in the form `00xx` or `xx00` | Channel discrepancy. Evaluated by the monitor logic (for example with a synchronization time) |
| Both channels inactive | `0000` (zero sequence) | Safety function requested, output switched off |
| Unexpected, repeated, missing or out-of-order word | n/a | Treated as a fault, safe state |

This behavior matches vendor descriptions: a safe slave sends the consecutive part of its code if both channels are active, a half sequence if one channel is inactive, and all zeros if both channels are inactive. The meaning of the `x` bits (the code bits belonging to the remaining active channel) is an inference from the notation, so check the vendor documentation for the exact word layout [Inference]. [ifm](https://www.ifm.com/us/en/shared/productnews/2017/hmi/as-i-safety-at-work-module-with-two-safe-inputs-at-one-address)

```mermaid
sequenceDiagram
    participant M as AS-i Master
    participant S as Safe input slave
    participant SM as Safety monitor (listening)
    M->>S: Data_Exchange call (cycle n)
    S-->>M: Code word n (both channels active)
    SM->>SM: Compare with stored code table
    M->>S: Data_Exchange call (cycle n+1)
    S-->>M: Code word n+1
    SM->>SM: Matches expected next word
    Note over S: E-stop pressed, one channel opens first
    M->>S: Data_Exchange call (cycle n+2)
    S-->>M: Half sequence (00xx or xx00)
    SM->>SM: Discrepancy handled by input monitor logic
    M->>S: Data_Exchange call (cycle n+3)
    S-->>M: 0000 (both channels inactive)
    SM->>SM: Safe outputs switch off
```

#### Toy Model of Code Monitoring

The following illustrative simulation shows how a monitor can detect lost, repeated or reordered words. The code table below is invented for the example and is **not** a real ASIsafe code table. The real tables are defined by the ASIsafe specification and the slave's code generator.

```python
TOY_TABLE = [0x3, 0xA, 0x6, 0xC, 0x1, 0x9, 0x5, 0xE]   # illustrative only

class CodeMonitor:
    def __init__(self, table):
        self.table = table
        self.idx = None        # position in the sequence once synchronised
        self.latched = False   # fault latch (safe state until reset)

    def feed(self, word):
        if self.latched:
            return "FAULT"
        if word == 0x0:
            self.idx = None    # zero sequence: safety function requested
            return "ZERO"
        if self.idx is None:   # first word: synchronise to the table
            if word in self.table:
                self.idx = self.table.index(word)
                return "OK"
            self.latched = True
            return "FAULT"
        expected = self.table[(self.idx + 1) % len(self.table)]
        if word == expected:
            self.idx = (self.idx + 1) % len(self.table)
            return "OK"
        self.latched = True    # repeated, missing or wrong word
        return "FAULT"

m = CodeMonitor(TOY_TABLE)
stream = [0x3, 0xA, 0x6, 0xC, 0xC, 0x1]   # 0xC repeated: slave output "stuck"
print([m.feed(w) for w in stream])
```

**Output**



```
['OK', 'OK', 'OK', 'OK', 'FAULT', 'FAULT']
```

A real monitor also tracks timing, evaluates half sequences, and runs additional checks that are not modeled here.

#### Why the Standard Channel Does Not Compromise Safety

The safety function does not rely on the master, the gateway or the PLC to carry the safety decision.

- The slave encodes its state in a dynamic, slave-specific sequence, which is hard to reproduce through a random fault in the standard communication path.
- The monitor evaluates the code itself, independent of the master.
- Anything that stops the code (a cable break, a master failure, a slave failure, an ASIC fault) results in the safe state.

Standard failure categories for safety communication include corruption, repetition, loss, insertion, wrong sequence, delay and masquerade. The code sequence and the monitor's expectations address these, but the exact coverage is defined in the certification documents [verify against the certificate and safety manual]. The PLC may read the safe slave's input bits for diagnostics, but those bits are code words. They must not be used as process data or in a safety decision.

### Safe Input Slaves

Safe input modules have two channels per safety input and typically allow one of the following connection types, depending on the product:

- Two floating (potential-free) contacts, such as E-stop or door switch contacts.
- Antivalent contacts (one normally open, one normally closed).
- OSSD outputs from electro-sensitive protective equipment such as light curtains.

Key design points:

- **Category**: Product documentation states that category 3 is reached by assigning the module's inputs separately, while category 4 requires the dual-channel input on the module. Safety category 4 requires the dual-channel input on the module, whereas category 3 is achieved by assigning the inputs individually. [pepperl-fuchs](https://files.pepperl-fuchs.com/online-catalogs/245613/files/assets/basic-html/page857.html)
- **One address for several inputs**: Some modules offer multiple safe inputs at one AS-i address. Check the module's documentation for the allocation of code half-sequences to terminals.
- **Individual code generator**: A compact safe input module contains its own 8 × 4 bit code generator, and the resulting code is transmitted cyclically and evaluated by the safety monitor. [schmersal](https://products.schmersal.com/upload/orig/10/00/20/05/DOC_MAN_MEC_mrl-asim-c-m12_SEN_AIN_V2.pdf)
- **Addressing**: A safe slave is addressed in the same way as a standard slave. Many safe modules use an addressing socket, rotary selectors or the master.

### Safe Output Modules

Safe outputs switch off hazardous actuators, typically through contactors or safe electronic outputs.

- The monitor sends a coded release signal, and a safe output slave checks it before enabling its output. Product literature states that a group of safe output slaves can be controlled using a single AS-i address. [pepperl-fuchs](https://files.pepperl-fuchs.com/online-catalogs/245613/files/assets/basic-html/page857.html)
- Output slaves typically provide standard inputs for a **feedback circuit**, also called external device monitoring (EDM). The feedback loop confirms that the contactor dropped out. One of these standard inputs is used as the feedback circuit, and the remaining ones can serve diagnostics. [pepperl-fuchs](https://files.pepperl-fuchs.com/online-catalogs/245613/files/assets/basic-html/page857.html)
- Safe outputs may be **relay** or **electronic** (OSSD-type), and both are commonly offered in standalone and compact modules.
- Output release usually depends on the monitor's release state and a standard output bit from the PLC. Check that product's parameter table, for example whether the safe output switches on only after both conditions are met.

### Safety Monitor

#### Functions

1. **Learn and store** the code tables of all configured safe slaves (teach-in).
2. **Evaluate** each safe slave's code every cycle, including half sequence and zero sequence detection.
3. **Run safety logic**, such as AND/OR combinations of safe inputs, dual-channel dependency monitoring, restart conditions, and stop category 0 or 1 behavior.
4. **Switch safe outputs** (positive-action relays or electronic OSSDs) and optionally send release codes to safe output slaves.
5. **Report diagnostics** to the PLC and engineering software (slave state, fault cause, restart waiting).
6. **Exchange safe states** with other monitors or safe fieldbus gateways (vendor-specific mechanisms, for example monitor cross-communication or a safe fieldbus protocol).

One vendor's description states that the monitor restores the safe slaves to a safe state through a positive-action relay if a fault occurs, and masters or gateways with an integrated monitor are also available. [pepperl-fuchs](https://files.pepperl-fuchs.com/online-catalogs/245613/files/assets/basic-html/page857.html)

#### Operating Modes

| Mode | Behavior |
| --- | --- |
| Configuration mode | Logic and slaves are defined, code sequences are taught in, and the configuration is tested. Safe outputs do not operate as in production |
| Protected mode | The released configuration is active and the monitor enforces the safety function |

The configuration must be reviewed and released before switching to protected mode. Reconfiguration, code teach-in, release, stop command and password changes are password protected. [pepperl-fuchs](https://files.pepperl-fuchs.com/online-catalogs/245613/files/assets/basic-html/page857.html)

#### Typical Logic Building Blocks (names vary by vendor)

| Block | Purpose |
| --- | --- |
| Safe input monitor, two-channel dependent | Requires both channels to change within a synchronization time, otherwise treats it as a fault or requires a reset |
| Safe input monitor with start-up test | Requires the safety device to be actuated once after power-up |
| Restart monitor | Manual start button (with debounce checks) or automatic restart after release |
| Stop category 0 output | Immediate removal of power |
| Stop category 1 output | Delayed shutdown so the machine can stop in a controlled way before power removal |
| EDM / feedback check | Verifies the contactor's feedback contact |
| Cross-communication | Passes a safe state between monitors or machine sections |

### Commissioning Workflow

```mermaid
flowchart TD
    A["Risk assessment: define safety functions, required PL / SIL"] --> B["Select safe slaves, monitor, outputs, devices"]
    B --> C["Install: yellow cable, safe slaves, AS-i power supply"]
    C --> D["Assign unique AS-i addresses to safe slaves"]
    D --> E["Create monitor configuration (logic, stop categories, restart)"]
    E --> F["Teach in code sequences (monitor in configuration mode)"]
    F --> G["Check the configuration, print and sign the report, set password"]
    G --> H["Release configuration, switch monitor to protected mode"]
    H --> I["Functional test of every safety function (including fault tests)"]
    I --> J["Document, validate against requirements, hand over"]
```

**Replacing a safe slave**: After replacement, the monitor must learn the new slave's code sequence, because each safe slave generates its own table. The replacement slave normally also needs the old address, which an AS-i master can assign automatically in protected mode when the profile matches. The code teach-in itself must be completed and documented according to the vendor's service procedure [vendor-specific], followed by a functional test.

### Response Time

The total response time of a safety function is the sum of the contributions along the chain:

$$T_R = T_{in} + T_{bus} + T_{mon} + T_{out}$$

where $T_{in}$ is the sensor or input module reaction time, $T_{bus}$ is the AS-i code transfer and detection time, $T_{mon}$ is the monitor's evaluation time, and $T_{out}$ is the output or contactor switch-off time. The code detection time depends on the number of cycles the monitor needs to see a changed or missing word. It is commonly stated in the product documentation as a maximum value for a given configuration, and it grows with the AS-i cycle time [Inference: treat as a small multiple of the cycle time, and use the manufacturer's figure].

To size a protective distance for a light curtain or similar approach-sensing device, ISO 13855 uses:

$$S = K \cdot T + C$$

where $S$ is the minimum distance in mm, $K$ is the approach speed (1600 mm/s for a walking approach when $S > 500$ mm, otherwise 2000 mm/s), $T$ is the total stopping time in seconds (response time plus machine stopping time), and $C$ is an intrusion allowance (for a light curtain with resolution $d \le 40$ mm, $C = 8(d - 14)$ mm).

**Example** (all numbers are illustrative assumptions, not product data):

- Input module $T_{in} = 10$ ms
- Code detection $T_{bus} = 40$ ms (assumed: eight 5 ms cycles)
- Monitor and output $T_{mon} + T_{out} = 20$ ms
- Machine stopping time = 250 ms
- Light curtain resolution $d = 30$ mm

$$T_R = 10 + 40 + 20 = 70\ \text{ms}, \qquad T = 0.07 + 0.25 = 0.32\ \text{s}$$



$$C = 8(30 - 14) = 128\ \text{mm}$$



$$S = 1600 \times 0.32 + 128 = 640\ \text{mm}$$

**Output**

| Quantity | Value |
| --- | --- |
| Safety response time $T_R$ | 70 ms (assumed) |
| Total stopping time $T$ | 0.32 s |
| Minimum safety distance $S$ | 640 mm (above 500 mm, so $K = 1600$ mm/s is consistent) |

For real designs, use the certified response times of the monitor, the slaves and the machine's measured stopping time.

### Design Guidelines and Common Pitfalls

- **Use certified components only** and follow each device's safety manual, including mounting, ambient limits and mission time (proof-test interval).
- **Unique addresses**: Duplicate addresses cause telegram collisions that look like code faults, which results in a safe shutdown. Address all slaves, safe and standard, before teaching in codes.
- **Do not use safe slave bits for process logic**: The input bits seen by the PLC are code words, not sensor states.
- **Dual-channel wiring**: For category 4 and PL e, use the module's dual-channel input and follow the wiring and test-pulse rules in the manual.
- **EDM and feedback**: Connect the contactor feedback so that welded contacts are detected.
- **Power and cable**: Voltage drop, cable length and supply must comply with the AS-i segment rules, otherwise communication errors can trip the safety function.
- **Protect the configuration**: Use a password, keep the configuration report and checksum, and control changes.
- **Validate fault behavior**: Test every safety function, including cable break, channel discrepancy and restart behavior.
- **Periodic checks**: Perform the operator's recurring function tests and manufacturer-specified proof tests.
- **Spare parts**: Keep documented teach-in and commissioning procedures for replacement.

### Worked Example

**Example**: A packaging cell has two E-stops (dual-channel safe input slaves, addresses 7 and 8), one light curtain with OSSD outputs (safe input slave, address 9), and one safe output module (address 10) that releases two contactors. A stand-alone monitor handles all safety logic.

1. **Slaves**: Addresses 7, 8, 9 (safe inputs) and 10 (safe output) are assigned. The standard I/O slaves use other addresses on the same cable.
2. **Teach-in**: With the monitor in configuration mode, the code sequences of slaves 7, 8 and 9 are learned.
3. **Logic**:
   - Two-channel dependent input monitors for E-stops 7 and 8.
   - One monitor for the light curtain (OSSD) with a restart condition by manual button.
   - AND of all three feeds one output with stop category 0 for the E-stops and a delayed stop category 1 for the light curtain [design choice].
4. **Output**: The safe output on the monitor and the output slave 10 drop out K1 and K2, with their feedback contacts wired back as EDM.
5. **Release**: The configuration is checked, signed and released, and the monitor is switched to protected mode.
6. **Test**: Each E-stop and the light curtain are actuated, a channel is opened alone, an AS-i cable is disconnected and the master is stopped. The expected result in all cases is a safe shutdown.

**Output**

| Item | Result |
| --- | --- |
| Safe slaves | 3 safe inputs, 1 safe output |
| Teach-in | 3 code tables stored in the monitor |
| Fault behavior | Cable break, master stop or channel discrepancy leads to the safe state |
| Restart | Manual restart required after any safety function |

### ASi-5 and Safety

ASi-5, the newer AS-i generation, extends data per slave and cycle speed, and it coexists with earlier devices on the same cable. Vendor material lists safety as part of ASi-5 systems with integrated safety monitors and safe fieldbus protocols for gateways. The detailed ASi-5 safety mechanism, certification levels and compatibility with classic ASIsafe slaves are not covered here and should be taken from the current specification and manufacturer documents [Unverified].

**Conclusion**

AS-Interface Safety at Work turns the yellow cable into a transport medium for safety signals without changing how the network works for standard data. Safe slaves report their state by transmitting a unique 8 × 4-bit code, and a passive safety monitor checks every word, so any loss, repetition or corruption leads to the safe state. Correct results depend on unique addressing, a validated monitor configuration, certified components, dual-channel wiring for the required category, and documented response-time and validation work. These are system-level responsibilities that remain with the designer, not with the bus.

**Related Topics**

- Safety monitor configuration software, logic blocks and diagnostics
- Safe output modules, EDM and contactor selection
- Light curtain and guard-door integration with OSSD inputs
- Safety distance calculation and stopping-time measurement (ISO 13855)
- Safe fieldbus gateways (PROFIsafe, CIP Safety) and monitor cross-communication
- AS-i profiles and addressing of safe slaves
- ASi-5 safety concepts and mixed-mode networks
- Functional safety validation per EN ISO 13849-2 and IEC 61508