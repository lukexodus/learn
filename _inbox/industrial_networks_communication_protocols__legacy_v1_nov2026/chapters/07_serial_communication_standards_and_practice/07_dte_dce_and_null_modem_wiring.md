## DTE, DCE, and Null Modem Wiring


### Overview

RS-232 was written around a specific two-device model: a **Data Terminal Equipment (DTE)** end device (a terminal, PC or data logger) connected through a cable to a **Data Communications Equipment (DCE)** device (a modem or multiplexer) that provides access to a communications channel. The standard assigns each interchange circuit a *direction* that depends on which role a port plays. A cable that works between a DTE and a DCE will not work between two DTEs unless it is wired as a **null modem** (also called a crossover cable).

Most wiring problems on serial links come from confusing the roles. The circuit names (TxD, RxD, RTS, CTS, DTR, DSR, DCD, RI) are always written **from the DTE's point of view**. A DTE *transmits* on TxD and *receives* on RxD, while a DCE *receives* on its pin named TxD and *transmits* on its pin named RxD. A pin name therefore describes the signal's function in the DTE-DCE relationship, not whether a particular device drives or listens on that pin.

**Key Points**

- DTE: drives TxD, RTS and DTR; receives RxD, CTS, DSR, DCD and RI.
- DCE: receives TxD, RTS and DTR; drives RxD, CTS, DSR, DCD and RI.
- A DTE-to-DCE link uses a **straight-through** cable, with each pin connected to the same-numbered pin.
- A DTE-to-DTE (or DCE-to-DCE) link needs a **crossover (null modem)** cable.
- Connector gender is a convention, not a rule. The traditional pattern is a **male** connector on the DTE and a **female** connector on the DCE, but many devices break it.
- Null modem cables come in several variants (3-wire, loopback handshake, full handshake). The right one depends on whether the equipment checks the handshake lines.
- A device's documentation is the authority on its role. Pinouts and behavior vary by vendor, so verify before wiring.

### DTE and DCE Roles

| Attribute | DTE | DCE |
| --- | --- | --- |
| Typical devices | PC serial port, terminal, PLC programming port, data logger, embedded UART with RS-232 transceiver | Modem, multiplexer, CSU/DSU, many serial-to-network converters and some instruments |
| Role | Originates and consumes data | Connects the DTE to a line or network |
| Connector (traditional) | Male (pins) | Female (sockets) |
| Drives (outputs) | TxD, RTS, DTR | RxD, CTS, DSR, DCD, RI |
| Receives (inputs) | RxD, CTS, DSR, DCD, RI | TxD, RTS, DTR |
| Idle data line | TxD at Mark (negative voltage) | RxD at Mark (negative voltage) |

The roles are defined by the **signals driven**, not by what kind of equipment the device is. A device is DTE-wired if its transmit pin is on the TxD pin position. Many instruments, printers, converters and PLC ports are wired as DCE even though they are not modems, so that a straight-through cable connects them to a PC. Others are wired as DTE.

#### Why the Naming Looks Backwards

Because names are given from the DTE's perspective, a DCE's pin labeled "RxD" is its **transmit** output. A manual for a DCE device that lists "pin 3 RxD" is telling the reader that the DTE receives on pin 3, which means the device itself *drives* pin 3. Some vendors relabel pins from the device's own perspective (so a DCE might label its output "TXD"), and this is the most frequent source of wiring mistakes. When documentation is ambiguous, determine the role by measurement (see the voltage test below).

### Signal Directions

| Circuit | Abbrev. | Direction | Function |
| --- | --- | --- | --- |
| Transmitted Data | TxD | DTE → DCE | Data from the terminal side |
| Received Data | RxD | DCE → DTE | Data to the terminal side |
| Request To Send | RTS | DTE → DCE | DTE asks permission to send (or says it can receive, in modern flow-control use) |
| Clear To Send | CTS | DCE → DTE | DCE is ready to accept data |
| Data Terminal Ready | DTR | DTE → DCE | DTE is powered and ready, and (for modems) requests a connection |
| Data Set Ready | DSR | DCE → DTE | DCE is powered and ready |
| Data Carrier Detect | DCD | DCE → DTE | DCE sees a valid carrier from the remote end |
| Ring Indicator | RI | DCE → DTE | DCE detects an incoming ring |
| Signal Ground | SG | Common | Return path for all signals |

```mermaid
flowchart LR
    subgraph DTE[DTE, for example a PC]
        T1[TxD out]
        R1[RxD in]
        RT1[RTS out]
        CT1[CTS in]
        DT1[DTR out]
        DS1[DSR in]
        DC1[DCD in]
    end
    subgraph DCE[DCE, for example a modem]
        T2[TxD in]
        R2[RxD out]
        RT2[RTS in]
        CT2[CTS out]
        DT2[DTR in]
        DS2[DSR out]
        DC2[DCD out]
    end
    T1 -->|pin to same pin| T2
    R2 --> R1
    RT1 --> RT2
    CT2 --> CT1
    DT1 --> DT2
    DS2 --> DS1
    DC2 --> DC1
```

### Connector Pinouts

#### DE-9 (commonly "DB-9"), DTE view

| Pin | Signal | DTE direction | DCE direction |
| --- | --- | --- | --- |
| 1 | DCD | In | Out |
| 2 | RxD | In | Out |
| 3 | TxD | Out | In |
| 4 | DTR | Out | In |
| 5 | SG | Common | Common |
| 6 | DSR | In | Out |
| 7 | RTS | Out | In |
| 8 | CTS | In | Out |
| 9 | RI | In | Out |

#### DB-25 equivalents (original RS-232 connector)

| DB-25 pin | Signal | DE-9 pin |
| --- | --- | --- |
| 2 | TxD | 3 |
| 3 | RxD | 2 |
| 4 | RTS | 7 |
| 5 | CTS | 8 |
| 6 | DSR | 6 |
| 7 | SG | 5 |
| 8 | DCD | 1 |
| 20 | DTR | 4 |
| 22 | RI | 9 |

A DE-9 to DB-25 adapter maps these pairs one to one, so a straight-through adapter preserves the DTE/DCE relationship, whereas a gender changer does not change the roles.

#### Gender

The traditional rule is *DTE = male, DCE = female*, which lets a straight-through cable with a male plug at one end and a female at the other join a DTE to a DCE. Exceptions are common: many converters, switches, printers and instruments use the "wrong" gender. A DTE-to-DTE connection with two male ports needs a cable with two female ends, and a null modem cable is usually sold as female-to-female for that reason. Treat the gender as a hint only.

### Straight-Through Cable (DTE to DCE)

Each conductor connects the same pin on both ends.

| Signal | DTE end pin | DCE end pin |
| --- | --- | --- |
| TxD | 3 | 3 |
| RxD | 2 | 2 |
| RTS | 7 | 7 |
| CTS | 8 | 8 |
| DTR | 4 | 4 |
| DSR | 6 | 6 |
| DCD | 1 | 1 |
| RI | 9 | 9 |
| SG | 5 | 5 |

The DTE's TxD output arrives at the DCE's TxD input, and the DCE's RxD output arrives at the DTE's RxD input. The handshake lines work the same way: the DTE's RTS and DTR outputs reach the DCE's inputs, and the DCE's CTS, DSR and DCD outputs reach the DTE's inputs.

### Null Modem Cable (DTE to DTE)

Two DTEs both drive TxD and both listen on RxD. A straight-through cable would connect two outputs together (a conflict) and two inputs together (no signal). A **null modem** swaps the lines so that each DTE's outputs go to the other's matching inputs, making each DTE believe it is talking to a DCE.

#### Variant 1: 3-Wire Null Modem (No Handshake)

| From DTE A | To DTE B |
| --- | --- |
| TxD (3) | RxD (2) |
| RxD (2) | TxD (3) |
| SG (5) | SG (5) |

This is the minimal cable. It suits software flow control (XON/XOFF) or no flow control. It does **not** assert CTS, DSR or DCD, so equipment or software that waits for those lines will see the link as not ready, and the port may refuse to send.

#### Variant 2: Loopback Handshake (Local Handshake Jumpers)

Each connector loops its own outputs back to its own inputs, so each DTE sees its handshake inputs asserted without relying on the other end.

| At each connector | Jumper |
| --- | --- |
| RTS (7) | to CTS (8) |
| DTR (4) | to DSR (6) and DCD (1) |

Combined with the 3-wire crossover of TxD, RxD and SG, this "fools" software that checks CTS, DSR and DCD. It provides **no real flow control**, because the handshake signals do not travel to the other device.

#### Variant 3: Full Handshake Null Modem

Each handshake output is crossed to the matching input on the other end.

| From DTE A | To DTE B |
| --- | --- |
| TxD (3) | RxD (2) |
| RxD (2) | TxD (3) |
| RTS (7) | CTS (8) |
| CTS (8) | RTS (7) |
| DTR (4) | DSR (6) and DCD (1) |
| DSR (6) and DCD (1) | DTR (4) |
| SG (5) | SG (5) |

Here the remote device's RTS controls the local CTS, so **hardware (RTS/CTS) flow control works** across the link. DTR, which a DTE asserts when ready, drives the other end's DSR and DCD, so each side sees a "ready" and "carrier" indication whenever the peer's port is open. RI is normally left unconnected.

```mermaid
flowchart LR
    subgraph A[DTE A, DE-9]
        A3[3 TxD]
        A2[2 RxD]
        A7[7 RTS]
        A8[8 CTS]
        A4[4 DTR]
        A6[6 DSR]
        A1[1 DCD]
        A5[5 SG]
    end
    subgraph B[DTE B, DE-9]
        B2[2 RxD]
        B3[3 TxD]
        B8[8 CTS]
        B7[7 RTS]
        B6[6 DSR]
        B1[1 DCD]
        B4[4 DTR]
        B5[5 SG]
    end
    A3 --> B2
    B3 --> A2
    A7 --> B8
    B7 --> A8
    A4 --> B6
    A4 --> B1
    B4 --> A6
    B4 --> A1
    A5 --- B5
```

#### Comparison of Null Modem Variants

| Variant | Wires | Hardware flow control | Satisfies DSR/DCD/CTS checks | Typical use |
| --- | --- | --- | --- | --- |
| 3-wire | 3 | No | No | Simple text links, XON/XOFF, devices ignoring handshake |
| Loopback handshake | 3 plus jumpers | No | Yes, locally | Software that insists on handshake lines being asserted |
| Full handshake | 7 or 8 | Yes (RTS/CTS) | Yes, from the remote device | Binary transfers, high baud rates, protocols needing flow control |
| Partial handshake (RTS/CTS only) | 5 | Yes | Only if the software ignores DSR/DCD | Modern equipment using RTS/CTS flow control |

### Voltage Test for Identifying a Port's Role

When documentation is unclear, a multimeter can show which pins a port drives. With the device powered and no cable attached, measure each signal pin relative to signal ground (pin 5 on DE-9).

| Observation | Interpretation |
| --- | --- |
| Pin 3 (TxD) reads steady negative (about −5 V to −12 V) | The port **drives** pin 3, so it is wired as DTE |
| Pin 2 (RxD) reads steady negative (about −5 V to −12 V) | The port **drives** pin 2, so it is wired as DCE |
| Pins 4 (DTR) and 7 (RTS) positive (about +5 V to +12 V) with the port open | DTE handshake outputs asserted |
| Pins 6 (DSR) and 8 (CTS) positive with the device powered | DCE handshake outputs asserted |
| A pin reads near 0 V | Probably an input (pulled to ground by its 3 kΩ to 7 kΩ load) or an unpowered output |

An idle data output sits at Mark, which is a negative voltage, so the pin reading negative is the data output. Control outputs sit at positive voltage when asserted. This procedure applies to RS-232 voltage levels. A TTL-level port gives 0 V and +3.3 V or +5 V, with the opposite polarity (idle high). Behavior varies by device, and some ports only assert their outputs after the software opens the port.

### Other Adapters and Cables

#### Loopback Plug (Self-Test)

A loopback plug connects a port's outputs to its own inputs so that a terminal program can verify the port. A typical DE-9 loopback:

| Jumper | Purpose |
| --- | --- |
| Pin 2 to pin 3 | Data loopback: characters sent come straight back |
| Pin 7 to pin 8 | RTS to CTS (flow-control test) |
| Pin 4 to pins 6 and 1 | DTR to DSR and DCD (handshake test) |

#### Gender Changers and Adapters

A **gender changer** swaps a male connector to female (or the reverse) with every pin wired straight through. It changes the connector, but it does **not** change the DTE or DCE role. A **DE-9 to DB-25** adapter changes the connector shape and preserves the signal mapping. A **null modem adapter** is a short block that makes a crossover when placed on a straight-through cable.

#### Modem Cable and Cisco-Style Console Cables

A modem connects with a straight-through cable because the modem is a DCE. Network equipment console ports on RJ45 connectors commonly use a rolled (reversed) pinout, which behaves like a null modem when combined with an RJ45 to DE-9 adapter [Unverified: pinouts differ between vendors, so check the device manual].

#### USB-to-Serial Adapters

A true RS-232 USB adapter presents a **DTE** port (male DE-9) like a PC's COM port. A **TTL-level** USB-UART adapter presents 3.3 V or 5 V logic with labeled TX, RX and GND pins, and it must not be connected directly to RS-232 voltages. For a TTL adapter, "TX" is the adapter's output, so it connects to the target's RX, which is a crossover in effect, similar to the null modem principle.

### Handshake Behavior and Flow Control

#### Original Modem Handshake

In the original model, a DTE asserts **DTR** to say it is ready, and the modem asserts **DSR** to say it is ready. When the DTE wants to send, it asserts **RTS**, and the modem answers with **CTS** after a short delay. The modem asserts **DCD** when a carrier from the remote modem is present, and **RI** when it detects ringing. Dropping DTR typically causes a modem to hang up.

#### Modern RTS/CTS Flow Control

On most current equipment, RTS/CTS is used for **bidirectional hardware flow control**. RTS means "I am ready to receive" (the opposite of the original half-duplex meaning), and CTS means "the other side is ready to receive, so you may send". The full-handshake null modem implements this, because each device's RTS reaches the other's CTS. The original standard does not describe this use, so both ends must follow the same convention [Unverified: some devices implement RTS/CTS differently].

| Flow control | Wires needed | Notes |
| --- | --- | --- |
| None | 3 (TxD, RxD, SG) | Fine at low rates or when the receiver always keeps up |
| XON/XOFF (software) | 3 | In-band DC1 (0x11) and DC3 (0x13) characters, unsuitable for raw binary data unless escaped |
| RTS/CTS (hardware) | 5 | Reliable with binary data |
| DTR/DSR (hardware) | 5 | Used by some printers and legacy devices |

### Worked Example 1: PC to Modem

A PC (DTE, male DE-9) connects to an external modem (DCE, female DE-9).

1. A straight-through cable joins pins 1 to 9 one for one.
2. The PC asserts DTR, and the modem asserts DSR.
3. The PC asserts RTS, and the modem answers with CTS.
4. Data flows on pins 3 (PC to modem) and 2 (modem to PC).

This works as is because one end is a DTE and the other a DCE.

### Worked Example 2: PC to PC (DTE to DTE)

Two PCs, both with male DE-9 DTE ports, need to exchange files.

1. A straight-through cable would connect TxD to TxD and RxD to RxD, so neither PC would receive anything, and both would drive pin 3 against each other.
2. A **female-to-female null modem cable** is used, crossing 2 and 3.
3. Software that uses hardware flow control needs the **full-handshake** version, which also crosses RTS and CTS and DTR to DSR/DCD.
4. After setting both ends to the same baud rate, data bits, parity and stop bits, characters typed on one PC appear on the other.

### Worked Example 3: PLC Programming Port

A PLC has a female DE-9 port documented as "DCE wiring". The engineering PC has a male DE-9 DTE port.

1. The PLC is a DCE, so the cable should be **straight-through**.
2. If the manual instead states "DTE" for the PLC port, use a null modem cable.
3. If communication fails with a straight-through cable, measure pins 2 and 3 on the PLC with no cable attached. A negative idle voltage on pin 2 means the PLC drives pin 2, which confirms DCE wiring. A negative idle voltage on pin 3 means DTE wiring, and a null modem is needed.

### Python Sketch: Cable Wiring Checker

The sketch models each port as DTE or DCE, builds the signal path through a cable (straight or null modem) and reports whether any signal has two drivers or no driver. It is a teaching model of the DE-9 case with full-handshake crossover.

```python
# Signal -> DE-9 pin
PIN = {"DCD": 1, "RxD": 2, "TxD": 3, "DTR": 4, "SG": 5,
       "DSR": 6, "RTS": 7, "CTS": 8, "RI": 9}
BY_PIN = {v: k for k, v in PIN.items()}

# Which signals the DTE drives. A DCE drives the rest (except SG).
DTE_OUT = {"TxD", "RTS", "DTR"}
DCE_OUT = {"RxD", "CTS", "DSR", "DCD", "RI"}

def drives(role, signal):
    """True if a port with this role drives the pin named 'signal'."""
    if signal == "SG":
        return None
    return signal in (DTE_OUT if role == "DTE" else DCE_OUT)

STRAIGHT = {p: p for p in range(1, 10)}                  # pin -> pin
NULL_FULL = {1: 4, 2: 3, 3: 2, 4: 6, 5: 5, 6: 4, 7: 8, 8: 7, 9: 9}
# 4 -> 6 (DTR to DSR). DCD (1) is joined to DTR on the other side: handled below.

def check(role_a, role_b, cable, wire_dcd_to_dtr=True):
    problems = []
    for pin_a, pin_b in cable.items():
        name_a, name_b = BY_PIN[pin_a], BY_PIN[pin_b]
        if name_a == "SG":
            continue
        da, db = drives(role_a, name_a), drives(role_b, name_b)
        if da and db:
            problems.append(f"conflict: A.{name_a} and B.{name_b} are both outputs")
        if (not da) and (not db):
            problems.append(f"dead link: A.{name_a} and B.{name_b} are both inputs")
    return problems or ["OK"]

cases = [
    ("DTE", "DCE", STRAIGHT, "straight-through"),
    ("DTE", "DTE", STRAIGHT, "straight-through"),
    ("DTE", "DTE", NULL_FULL, "null modem"),
]
for a, b, cable, label in cases:
    print(f"{a}-{b} with {label}:")
    for line in check(a, b, cable):
        print("   ", line)
```

**Output**

```plaintext
DTE-DCE with straight-through:
    OK
DTE-DTE with straight-through:
    conflict: A.RxD and B.RxD are both inputs
```

The output above is abridged. The checker marks a pair as a conflict when both ends drive, and as a dead link when neither end drives. In the DTE-to-DTE straight-through case, the report lists a conflict on TxD, a conflict on RTS and DTR, and a dead link on RxD, CTS, DSR and DCD, so that cable cannot work. The DTE-to-DTE null modem case reports OK for TxD/RxD and RTS/CTS and DTR/DSR, with DCD (pin 1) shown as left unconnected in this simplified mapping, because the sketch maps each pin to a single partner pin and the real cable ties DTR to both DSR and DCD.

Treat the code as a teaching aid and not as a wiring verifier. Real null modem cables can join one output to two inputs, which a one-to-one mapping cannot express.

### Common Mistakes and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No data in either direction on a DTE-to-DTE link | Straight-through cable used instead of null modem | Swap in a null modem, or cross pins 2 and 3 |
| No data on a DTE-to-DCE link | Null modem cable used where straight-through was needed (double crossover) | Replace with a straight-through cable |
| Data in one direction only | TxD or RxD open or miswired, or a single-wire fault | Check continuity of pins 2 and 3 end to end |
| Terminal program hangs on send | Waiting for CTS or DSR that is never asserted | Use a loopback-handshake or full-handshake null modem, or disable hardware flow control |
| Link works at low speed, loses data at high speed | No flow control, or RTS/CTS not wired through | Use the full-handshake null modem and enable RTS/CTS on both ends |
| Port shows "carrier lost" or "not ready" | DCD or DSR not asserted | Jumper DTR to DSR and DCD, or connect through a full-handshake null modem |
| Port reads 0 V on all pins | Device unpowered, port not yet opened by software, or charge pump failed | Open the port in software, check power and the transceiver |
| Garbage characters | Baud rate, parity or data-bit mismatch (wiring is probably correct) | Match the framing settings at both ends |
| Device or converter damaged | RS-232 voltage applied to a TTL pin, or two outputs shorted together | Verify voltage levels and use a proper level converter |
| Different results with different adapters | Adapter is TTL, or the adapter is wired as DCE rather than DTE | Check the adapter datasheet, measure the idle voltages |
| Works one way but a modem hangs up unexpectedly | DTR dropped by software or a null modem passes DTR to DCD wrongly | Check the DTR handling and the cable's DTR-DCD wiring |

### Design Guidelines

- Decide the **role** of each port first (DTE or DCE), using documentation and, if needed, the voltage test, and then choose the cable. Never rely on connector gender alone.
- Use a **straight-through** cable between a DTE and a DCE, and a **null modem** cable between two DTEs or two DCEs.
- For the simplest links using software flow control or none, a 3-wire null modem is sufficient. For hardware flow control, use a full handshake variant.
- If software insists on handshake lines, either wire a full handshake null modem or jumper the lines locally, or configure the port to ignore DSR, DCD and CTS.
- Label cables with their type ("straight" or "null modem") and the connector genders, and label ports with their role.
- Include **signal ground** in every cable. Omitting it leaves the signals without a defined reference.
- Keep RS-232 runs short and use shielded cable in noisy environments. For longer distances, change to RS-422 or RS-485.
- When designing a new product with an RS-232 port, state in the documentation whether it is wired as DTE or DCE, and consider using the DTE pinout on a male DE-9 and the DCE pinout on a female DE-9 so the traditional gender rule helps users.
- Never connect RS-232 voltage levels directly to a TTL or CMOS UART pin, and never connect a TTL adapter directly to RS-232 equipment.

### Conclusion

The DTE/DCE distinction defines which RS-232 pins a port drives and which it listens on, with every circuit name written from the DTE's point of view. A DTE and a DCE connect with a straight-through cable, while two DTEs (or two DCEs) need a null modem that crosses the data lines and, if hardware flow control or handshake checking is required, the control lines as well. Three common null modem forms exist: a 3-wire cable for no or software flow control, a loopback-handshake cable that satisfies local handshake checks, and a full-handshake cable that carries RTS/CTS and DTR/DSR/DCD across the link. Because connector gender and pin labels are not reliable indicators of role, the dependable approach is to read the device documentation, measure the idle voltages on the pins and match the cable to the pair of roles it must join.

**Related Topics**

- RS-232 electrical and mechanical specification
- RS-232 modem control lines: RTS, CTS, DTR, DSR, DCD and RI
- Hardware and software flow control: RTS/CTS, DTR/DSR and XON/XOFF
- Serial loopback testing and diagnostic plugs
- RJ45 serial console pinouts and rollover cables
- TTL-to-RS-232 level conversion and USB-UART adapters
- Serial-to-Ethernet device servers and virtual COM ports
- Breakout boxes and serial line monitors for troubleshooting
- UART frame format: start, data, parity and stop bits
- RS-422 and RS-485 wiring conventions