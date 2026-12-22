## AS-Interface Profiles, Addressing, and Data Exchange


### Overview

AS-Interface (AS-i, standardized in IEC 62026-2) is a single-master, cyclic-polling network that carries data and power for binary sensors and actuators on one unshielded two-wire cable. Three mechanisms make this work:

- **Profiles** describe what each slave is, how its four data pins are used, and how the master should treat it.
- **Addressing** gives every slave a unique identity (1–31, or 1A–31A and 1B–31B) so the master can poll it individually.
- **Data exchange** is the master/slave telegram protocol that moves 4-bit process data and parameter bits each cycle, plus the management calls that configure the network.

**Key Points**

- Every slave stores an **address**, **parameter bits P0–P3**, and **identification codes** (IO, ID, ID1, ID2) in its ASIC. The identification codes together form the slave **profile** (notation `S-IO.ID.ID1.ID2`).
- Fresh slaves ship with **address 0**, the reserved "unaddressed" value. The master finds and addresses them through a dedicated management mechanism.
- A **master call** is 14 bits and a **slave response** is 7 bits. Process data per slave is 4 bits (4 in / 4 out, or 4 in / 3 out for A/B slaves).
- In **protected mode**, the master compares each detected slave's codes against the projected configuration before activating it.
- Analog and larger values are moved by spreading them over several consecutive cycles (multiplexed transactions).
- ASi-5, the newest generation, extends per-slave data from 16 bits to as much as 32 bytes and coexists with earlier devices.

### Slave Internal Registers

A standard AS-i slave contains a small register set that the master reads and writes through telegrams.

| Register | Size | Written by | Purpose |
| --- | --- | --- | --- |
| Address | 5 bits (+ A/B flag in master calls) | Master or handheld | Identity on the bus, kept in non-volatile memory |
| Data outputs | 4 bits (3 for A/B slaves) | Master (cyclic) | Drive actuators or output pins |
| Data inputs | 4 bits | Slave | Report sensor or input states |
| Parameter bits | 4 bits (P0–P3) | Master | Slave-specific configuration (sensitivity, modes, filters) |
| IO code | 4 bits | Factory | Direction configuration of the four data pins |
| ID code | 4 bits | Factory | Functional class of the slave |
| ID1 code | 4 bits | Factory, and in some slaves the user | Extended identification, including the A/B capability indicator |
| ID2 code | 4 bits | Factory | Further extended identification |
| Status register | 4 bits | Slave | Flags such as peripheral fault and non-volatile/volatile storage state [bit positions vary by specification version; verify] |

### Slave Profiles

#### Profile Notation

A profile is written as a dotted sequence of hexadecimal nibbles:

$$S\text{-}\underbrace{X}_{IO}.\underbrace{Y}_{ID}.\underbrace{Z}_{ID1}.\underbrace{W}_{ID2}$$

The first two fields (IO, ID) exist in all slaves. ID1 and ID2 were added with the extended specification. A profile may be abbreviated when later fields are not relevant.

**Decoding example**: For the string `S-7.A.7.E`, IO code = 7h, ID code = Ah, ID1 code = 7h and ID2 code = Eh. By convention, an ID1 of 7h indicates an A/B-capable slave and Fh indicates a standard (single-address) slave [typical convention; verify against the current profile list].

#### Role of Each Code

| Code | Meaning | Used by the master to |
| --- | --- | --- |
| IO code | Direction of the 4 data pins (input, output, or bidirectional use) | Know which bits are valid process inputs and outputs |
| ID code | Device class (digital I/O, analog, safety, and so on) | Identify the slave function |
| ID1 code | Extended identification, A/B flag | Decide whether the slave occupies a standard or A/B address |
| ID2 code | Further extended identification | Distinguish variants within a class |

**Illustrative profile families** (verify specific codes in the profile list maintained by AS-International):

| Profile family | Typical function | Remark |
| --- | --- | --- |
| `S-0.B.F.F` | Safe input slave (ASIsafe) | Standard addressing [Unverified: confirm in the current profile list] |
| `S-7.3.x` | Analog input slave (16-bit channels) | Values multiplexed across cycles |
| `S-7.4.x` | Analog output slave (16-bit channels) | Values multiplexed across cycles |
| `S-7.A.7.x` | A/B-addressable digital I/O slave | ID1 = 7 marks A/B capability [Unverified] |

#### Where Profiles Are Used

1. **Configuration check**: In protected mode, the master compares each detected slave's IO/ID/ID1/ID2 codes to the stored **Configuration Data Image (CDI)**, which is the expected profile and parameter set for each address. A mismatch raises a configuration error and the slave is not activated.
2. **Automatic replacement**: A replacement slave with the same profile can be accepted and addressed automatically.
3. **Tool support**: Engineering software uses profiles to display device types and offer parameter dialogs.
4. **Gateway mapping**: Fieldbus gateways use profiles to decide how many analog or multiplexed channels exist behind an address.

### Addressing

#### Address Space

| Scheme | Addresses | Slaves | Output bits per slave |
| --- | --- | --- | --- |
| Standard | 1–31 | 31 | 4 |
| Extended (A/B) | 1A–31A and 1B–31B | 62 | 3 |
| Unaddressed | 0 | not polled cyclically | n/a |

In A/B operation, the master call carries a selection bit that picks the A or B slave. The A/B bit takes the place of one output bit, which is why A/B slaves have 3 data outputs. A/B slaves and standard slaves can share one network. A standard slave occupies a whole address number, so its A and B variants cannot both be used.

#### Address Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Unaddressed: Factory default (address 0)
    Unaddressed --> Addressed: Address_Assignment (stored in non-volatile memory)
    Addressed --> Addressed: Data_Exchange / Write_Parameter (normal operation)
    Addressed --> Unaddressed: Delete_Address
    Addressed --> Addressed: Reset_Slave (outputs off, default parameters)
    Unaddressed --> Unaddressed: Reset_Slave
```

#### Assignment Methods

| Method | How it works | Typical use |
| --- | --- | --- |
| Handheld addressing device | Connects to the slave's addressing socket or cable, then reads and writes the address | Commissioning individual slaves before installation |
| Master or gateway function | The master addresses a slave at address 0 on the live bus | Commissioning and replacement via PLC or engineering software |
| Automatic address assignment | In protected mode, if exactly one projected slave is missing and one slave at address 0 with a matching profile is present, the master assigns the missing address | Hot-swap replacement of a failed slave |
| Address change on the bus | The master sends Delete_Address to the old address, then Address_Assignment to address 0 | Re-addressing already-installed slaves |

**Rules and constraints**

1. Each address must be **unique** within the network. Two slaves with the same address answer the same call simultaneously, which corrupts the response and causes telegram errors.
2. Only **one slave at address 0** should be on the bus at a time. The assignment call is sent to address 0, so two unaddressed slaves would both react.
3. The address is stored in **non-volatile memory** (EEPROM-class). Such memory has a finite number of write cycles (often quoted around the order of 10^5 [typical; verify per slave datasheet]), so avoid cyclic address rewriting.
4. A/B addresses require an **A/B-capable master** and A/B-capable slaves (ID1 = 7 by convention).
5. After assignment, the master should **verify** by reading the slave's identification codes under the new address.

**Example**: Replacing a failed slave at address 12 in protected mode:

1. The old slave fails, so the master removes address 12 from the List of Active Slaves (LAS) and signals a configuration error.
2. The technician connects a new slave with address 0 and the same profile.
3. The master detects exactly one unaddressed slave and exactly one missing projected slave.
4. It sends Address_Assignment to address 0 with new address 12 and then reads the identification codes at address 12.
5. The codes match the CDI, so the slave is parameterized and activated, and the configuration error clears.

### Telegram Structure and Call Set

#### Frame Format

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 270" width="800" height="270" font-family="Arial, Helvetica, sans-serif">
<title>AS-Interface Master Call and Slave Response Frames (svg_diagram)</title>
<rect width="800" height="270" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">AS-Interface Master Call and Slave Response Frames (svg_diagram)</text>
<text x="30" y="52" font-size="12" font-weight="bold" fill="#111111">Master call (14 bits)</text>
<rect x="30" y="62" width="48" height="36" fill="#d6eaf8" stroke="#34495e" /><text x="54" y="85" text-anchor="middle" font-size="12" fill="#111111">ST</text>
<rect x="78" y="62" width="48" height="36" fill="#fdebd0" stroke="#34495e" /><text x="102" y="85" text-anchor="middle" font-size="12" fill="#111111">CB</text>
<rect x="126" y="62" width="48" height="36" fill="#e9f7ef" stroke="#34495e" /><text x="150" y="85" text-anchor="middle" font-size="12" fill="#111111">A4</text>
<rect x="174" y="62" width="48" height="36" fill="#e9f7ef" stroke="#34495e" /><text x="198" y="85" text-anchor="middle" font-size="12" fill="#111111">A3</text>
<rect x="222" y="62" width="48" height="36" fill="#e9f7ef" stroke="#34495e" /><text x="246" y="85" text-anchor="middle" font-size="12" fill="#111111">A2</text>
<rect x="270" y="62" width="48" height="36" fill="#e9f7ef" stroke="#34495e" /><text x="294" y="85" text-anchor="middle" font-size="12" fill="#111111">A1</text>
<rect x="318" y="62" width="48" height="36" fill="#e9f7ef" stroke="#34495e" /><text x="342" y="85" text-anchor="middle" font-size="12" fill="#111111">A0</text>
<rect x="366" y="62" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="390" y="85" text-anchor="middle" font-size="12" fill="#111111">I4</text>
<rect x="414" y="62" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="438" y="85" text-anchor="middle" font-size="12" fill="#111111">I3</text>
<rect x="462" y="62" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="486" y="85" text-anchor="middle" font-size="12" fill="#111111">I2</text>
<rect x="510" y="62" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="534" y="85" text-anchor="middle" font-size="12" fill="#111111">I1</text>
<rect x="558" y="62" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="582" y="85" text-anchor="middle" font-size="12" fill="#111111">I0</text>
<rect x="606" y="62" width="48" height="36" fill="#fadbd8" stroke="#34495e" /><text x="630" y="85" text-anchor="middle" font-size="12" fill="#111111">PB</text>
<rect x="654" y="62" width="48" height="36" fill="#d6eaf8" stroke="#34495e" /><text x="678" y="85" text-anchor="middle" font-size="12" fill="#111111">EB</text>
<text x="102" y="118" text-anchor="middle" font-size="11" fill="#111111">control bit</text>
<text x="246" y="118" text-anchor="middle" font-size="11" fill="#111111">slave address (5 bits)</text>
<text x="486" y="118" text-anchor="middle" font-size="11" fill="#111111">information field (5 bits)</text>
<text x="654" y="118" text-anchor="middle" font-size="11" fill="#111111">parity / end</text>
<text x="30" y="160" font-size="12" font-weight="bold" fill="#111111">Slave response (7 bits), after a short slave reply pause</text>
<rect x="30" y="170" width="48" height="36" fill="#d6eaf8" stroke="#34495e" /><text x="54" y="193" text-anchor="middle" font-size="12" fill="#111111">ST</text>
<rect x="78" y="170" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="102" y="193" text-anchor="middle" font-size="12" fill="#111111">I3</text>
<rect x="126" y="170" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="150" y="193" text-anchor="middle" font-size="12" fill="#111111">I2</text>
<rect x="174" y="170" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="198" y="193" text-anchor="middle" font-size="12" fill="#111111">I1</text>
<rect x="222" y="170" width="48" height="36" fill="#e8daef" stroke="#34495e" /><text x="246" y="193" text-anchor="middle" font-size="12" fill="#111111">I0</text>
<rect x="270" y="170" width="48" height="36" fill="#fadbd8" stroke="#34495e" /><text x="294" y="193" text-anchor="middle" font-size="12" fill="#111111">PB</text>
<rect x="318" y="170" width="48" height="36" fill="#d6eaf8" stroke="#34495e" /><text x="342" y="193" text-anchor="middle" font-size="12" fill="#111111">EB</text>
<text x="198" y="226" text-anchor="middle" font-size="11" fill="#111111">4 data/status bits returned by the addressed slave</text>
<text x="30" y="256" font-size="11" fill="#111111">ST = start bit, PB = parity bit, EB = end bit. Bit assignments vary per call type; verify against IEC 62026-2.</text>
</svg>

The control bit separates **data/parameter-type calls** from **command-type calls**. For command calls, a request code in the information field selects the specific operation. Exact bit encodings should be checked in the specification.

#### Master Call Set

Names vary slightly between documents.

| Call | Target | Information carried | Slave response |
| --- | --- | --- | --- |
| Data_Exchange | Addressed slave | Output data (4 bits, or 3 plus the A/B select bit) | Input data (4 bits) |
| Write_Parameter | Addressed slave | Parameter bits P0–P3 | Echo of the parameter bits |
| Address_Assignment | Address 0 | New slave address | Acknowledge |
| Delete_Address | Current address | n/a | Slave then reverts to address 0 |
| Reset_Slave | Addressed slave | n/a | Slave resets outputs and parameters to defaults |
| Read_IO_Configuration | Addressed slave | n/a | IO code |
| Read_ID_Code | Addressed slave | n/a | ID code |
| Read_Extended_ID_Code_1 / _2 | Addressed slave | n/a | ID1 / ID2 code |
| Write_Extended_ID_Code_1 | Addressed slave | New ID1 value | Acknowledge (supported by some slaves) |
| Read_Status | Addressed slave | n/a | Status flags such as peripheral fault |

### Data Exchange

#### Cyclic Process Data

The master addresses each active slave in turn, sends its output nibble, and receives its input nibble in the response. One management call is inserted per cycle. It handles tasks such as parameter writes, new-slave detection at address 0, and identification reads.

```mermaid
sequenceDiagram
    participant M as Master
    participant A as Slave 5
    participant B as Slave 6
    participant N as Unaddressed slave (addr 0)
    M->>A: Data_Exchange (output nibble)
    A-->>M: Input nibble
    M->>B: Data_Exchange (output nibble)
    B-->>M: Input nibble
    Note over M: Management slot in the cycle
    M->>N: Probe address 0 / Read_IO_Configuration
    N-->>M: Response indicates a new slave is present
    M->>A: Write_Parameter (when parameters change)
    A-->>M: Echo of P0-P3
```

#### Timing

Using the 166.7 kbit/s bit rate, one bit lasts:

$$t_b = \frac{1}{166.7\ \text{kbit/s}} \approx 6\ \mu s$$

A master call (14 bits) plus the slave response (7 bits) plus the inter-frame pauses is nominally about 26 bit times, so:

$$T_{ex} \approx 26\, t_b \approx 156\ \mu s$$

For N polled addresses plus one management slot:

$$T_{cycle} \approx (N+1)\, T_{ex}$$

With $N = 31$, $T_{cycle} \approx 32 \times 156\ \mu s \approx 5\ \text{ms}$. In A/B mode, the A slaves and B slaves that share an address number are polled in alternating cycles, so each slave is refreshed once per double cycle (about 10 ms). The 26-bit exchange length is an inference from the nominal cycle times, and exact pause values vary by implementation.

#### Master Lists and Operating Modes

The master keeps lists that govern which slaves take part in data exchange:

- **LDS** (List of Detected Slaves): slaves currently answering polls.
- **LPS** (List of Projected Slaves): slaves expected according to the stored configuration.
- **LAS** (List of Active Slaves): slaves currently in data exchange.
- **LPF** (List of Peripheral Faults): slaves reporting a peripheral fault.

In **configuration mode**, all detected slaves are activated, which suits commissioning. In **protected mode**, only projected slaves whose codes match the CDI are activated.

```mermaid
flowchart TD
    A["Power-up / offline phase"] --> B["Detection: poll addresses, build LDS"]
    B --> C{"Slave in LPS?"}
    C -- "No (protected mode)" --> X["Not activated, config error flag"]
    C -- "Yes or configuration mode" --> D["Read IO / ID / ID1 / ID2 codes"]
    D --> E{"Codes match CDI?"}
    E -- "No" --> X
    E -- "Yes" --> F["Write_Parameter (from CDI)"]
    F --> G["Add slave to LAS"]
    G --> H["Normal operation: cyclic Data_Exchange"]
    H --> I{"Slave stops answering?"}
    I -- "Yes" --> J["Remove from LAS, flag error"]
    I -- "No" --> H
```

This is the general sequence, and specific masters may vary in detail.

#### Parameter Bits

Parameter bits P0–P3 are sent with Write_Parameter and returned in the slave's response, so the master can verify that the slave received them. Their meaning is **profile-specific**. Examples include a sensor's switching mode, an input filter time, or an output's fail-safe behavior. Parameter bits on a slave at power-up may take a default value unless the slave stores them [varies by device].

#### Mapping to the Controller Process Image

A gateway presents the cyclic data to the fieldbus controller as a block of nibbles, one per address. A typical (vendor-specific) layout gives each address one 4-bit field in the input and output images, with two addresses packed into each byte.

| Address | Byte offset (n / 2, rounded down) | Nibble |
| --- | --- | --- |
| 0 (flags, not a slave) | 0 | High or low, per vendor |
| 5 | 2 | Odd address: low nibble (in this example layout) |
| 6 | 3 | Even address: high nibble (in this example layout) |

The nibble order within a byte, the handling of address 0, and the placement of B slaves differ between gateways [vendor-specific; verify in the gateway manual].

**Example** (assumes even addresses in the high nibble):

```python
def split_nibbles(image: bytes) -> dict[int, int]:
    """Map each AS-i address to its 4-bit input value."""
    values = {}
    for byte_index, b in enumerate(image):
        values[2 * byte_index]     = (b >> 4) & 0xF   # even address, high nibble
        values[2 * byte_index + 1] = b & 0xF          # odd address, low nibble
    return values

def set_output(image: bytearray, address: int, nibble: int) -> None:
    """Write a 4-bit output value for one address."""
    idx = address // 2
    if address % 2 == 0:
        image[idx] = (image[idx] & 0x0F) | ((nibble & 0xF) << 4)
    else:
        image[idx] = (image[idx] & 0xF0) | (nibble & 0xF)

inputs = bytes([0x00, 0x13, 0x5A])   # example process image bytes
print(split_nibbles(inputs))
```

**Output**



```
{0: 0, 1: 0, 2: 1, 3: 3, 4: 5, 5: 10}
```

#### Analog and Multi-Cycle Data

A 4-bit nibble cannot carry a 16-bit analog value, so analog profiles use **combined (multiplexed) transactions**. A value is split into nibbles that are sent over several consecutive cycles, with a sequencing mechanism so the master can reassemble it. As an inference, a 16-bit value split into four nibbles needs at least four cycles to refresh, which is about 20 ms in a 5 ms cycle (and longer with A/B). Treat analog update times as slower than digital I/O, and check the gateway's published figure.

#### Fault Handling and Watchdog

- **Parity and frame checks**: The master and slave check the parity bit and the pulse pattern of each frame. The master repeats a corrupted exchange and counts the error in its diagnostics.
- **Slave watchdog**: A slave that receives no valid call for a time on the order of tens of milliseconds [typical; verify per ASIC] resets its outputs to a safe state.
- **Peripheral fault**: A slave can signal a fault (for example a wire break or sensor error) in its status register. The master lists it in the LPF and passes it up to the controller.
- **Duplicate address**: Symptoms include intermittent errors and a slave dropping out of the LAS. Re-address one of the slaves.

### Safety Slaves (ASIsafe)

ASIsafe uses the same cable and the same cyclic telegrams. A safe slave transmits a coded sequence of 4-bit words over multiple cycles, and a safety monitor evaluates the sequence and switches safety outputs. From the master's point of view, a safe input slave looks like a standard input slave with a specific profile. Its data appears in the standard process image, but it must not be used for safety decisions in the standard controller, because the safety function lives in the safety monitor. The code sequence length and the achievable SIL/PL depend on the product and certificate [verify].

### ASi-5 Profiles and Data Exchange

ASi-5 extends the same cable and coexists with earlier generations. According to published product information, ASi-5 provides process data from 16 bits up to 32 bytes per slave and can transmit up to 384 digital inputs and 384 digital outputs in 1.27 ms. Chip-vendor material states that ASi-5 offers up to 96 slaves per segment and a cable length of up to 200 m. The ASi-5 specification is also described as compatible with all earlier ASi generations, so ASi-5 modules can be added next to existing modules. [asi 5 +2](https://bihl-wiedemann.de/us/asi-5)

| Aspect | AS-i (V2.x / classic profiles) | ASi-5 |
| --- | --- | --- |
| Data per slave | 4 bits | 16 bits to 32 bytes |
| Slaves per segment | 31 (62 with A/B) | Up to 96 |
| Typical cycle | 5 ms (10 ms with A/B) | As low as about 1.27 ms |
| Smart devices | Multi-cycle analog transactions | Profiles for larger cyclic data (for example IO-Link devices via modules with an IO-Link master) |

The detailed ASi-5 telegram format, profile numbering, and mixed-mode scheduling are not covered here. Consult the ASi-5 specification and the master vendor's documentation [Unverified].

### Worked Example

**Example**: A master runs in protected mode with the following projected slaves.

| Address | Profile | Function |
| --- | --- | --- |
| 1 | Standard 4I/4O | Proximity sensors and a pilot lamp |
| 2 | Standard 4I/4O | Valve terminal |
| 3A, 3B | A/B 4I/3O | Pair of push-button/indicator modules |
| 4 | `S-0.B.F.F` (assumed) | Safe input slave |

1. **Slave count**: 1 + 1 + 2 + 1 = 5 slaves, using addresses 1, 2, 3 (A and B) and 4.
2. **Cycle time**: The A/B pair requires A/B operation, so each A/B slave is refreshed once per double cycle (about 10 ms).
3. **Inputs**: $4 + 4 + 4 + 4 + 4 = 20$ input bits.
4. **Outputs**: $4 + 4 + 3 + 3 = 14$ output bits, and the safe input slave has none.
5. **Replacement**: If the slave at 3B fails, the master flags the error and keeps the others active. A new A/B slave with the matching profile and address 0 is addressed automatically as 3B.
6. **Process image**: Address 2 occupies byte 1 and address 4 occupies byte 2 in the layout from the previous section.

**Output**

| Quantity | Value |
| --- | --- |
| Slaves | 5 |
| Input bits | 20 |
| Output bits | 14 |
| Cycle | About 10 ms (A/B mode) |
| Addressing | A/B-capable master required |

### Design and Commissioning Guidelines

- Check the master profile and firmware for A/B, analog and safety support before ordering.
- Address slaves one at a time, or keep exactly one unaddressed slave on the bus during live addressing.
- Store the projected configuration and use protected mode in production, so unexpected slaves are not activated.
- Use the same profile when replacing a slave, so automatic address assignment can succeed.
- Document the nibble layout of the gateway process image. It is vendor-specific and easy to misread.
- Do not use parameter bits or analog multiplexing for time-critical signals. Use the digital process data path instead.
- Behavior near limits (timing, watchdog, memory write counts) varies by device. Verify against datasheets.

**Conclusion**

Profiles, addressing, and data exchange together make AS-i interchangeable and predictable. The identification codes define what each device is, the address defines where it sits on the bus, and the master's cyclic calls move 4-bit process data and parameters in a deterministic cycle. Understanding the master lists, the protected-mode check, and the telegram call set is what makes commissioning, replacement, and troubleshooting fast and repeatable. ASi-5 keeps the same cable and installation concepts while expanding the per-slave data capacity.

**Related Topics**

- Slave profile tables and ID/IO code reference lists
- Master profiles and gateway process image layouts (PROFINET, EtherNet/IP, Modbus TCP)
- Alternating Pulse Modulation and AS-i signal quality diagnostics
- Combined transactions for analog values
- ASIsafe code sequences and safety monitor configuration
- ASi-5 telegram format and IO-Link integration
- AS-i commissioning, diagnostics, and troubleshooting (duplicate addresses, LPF, ground fault)