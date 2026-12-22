## Reverse Engineering of Undocumented Protocols


### Introduction and Scope

Many industrial devices speak protocols that were never publicly documented: vendor-proprietary serial links, custom TCP/UDP services, and undocumented extensions to otherwise standard protocols. When the vendor is gone, the manual is lost, or interoperability is needed with a legacy installation, **protocol reverse engineering** is the disciplined process of recovering a protocol's structure, semantics, and state machine from observable behavior.

This reference covers:

- Legal, ethical, and safety framing specific to operational technology (OT)
- Capture methods for serial, Ethernet, and fieldbus media
- Statistical and structural analysis of unknown frames
- Recovering framing, length fields, checksums, and CRCs
- Field inference, state-machine inference, and semantic mapping
- Firmware and binary analysis as a complementary route
- Active probing and fuzzing with safety constraints
- Documentation, Wireshark dissector authoring, and validation
- Defensive considerations

Reverse engineering results are inferences until confirmed against the device. Conclusions in this reference that depend on the target or on tool versions are marked **[Inference]** or **[Unverified]**. Tool command-line options and APIs vary by version, so check each tool's documentation.

### Legal, Ethical, and Safety Framing

| Concern | Guidance |
| --- | --- |
| Authorization | Work only on equipment you own or have written permission to analyze. Unauthorized interaction with industrial systems can be illegal in many jurisdictions. |
| Interoperability exceptions | Some jurisdictions provide limited legal exceptions for reverse engineering to achieve interoperability, and licensing terms may restrict it. This varies by country and contract, so consult counsel **[Unverified: jurisdiction-specific]**. |
| Safety | Never probe a live process. A malformed write, a spurious "stop" command, or a changed setpoint can damage equipment or endanger people. |
| Test environment | Use a spare unit, a bench setup, or a simulator. Isolate it from production networks. |
| Passive first | Begin with passive capture. Move to active probing only after the read-only behavior is understood. |
| Data handling | Captures can contain process values, credentials, or proprietary data. Store and share them under the site's data policy. |

**Key Points**

- Passive observation carries far less risk than active probing and should come first.
- A bench replica of the device is the safest place for any state-changing experiment.

### Methodology Overview

```mermaid
flowchart TD
    A["Define goal and scope, obtain authorization"] --> B["Collect existing artifacts: manuals, configuration software, firmware, similar products"]
    B --> C["Passive capture on bench or isolated segment"]
    C --> D["Segment into frames and messages"]
    D --> E["Infer framing, length, checksum, addressing"]
    E --> F["Infer fields, types, and semantics via controlled stimulus"]
    F --> G["Infer state machine and timing"]
    G --> H["Build prototype client or dissector"]
    H --> I["Validate against the device, including error cases"]
    I --> J["Document: spec, test vectors, known unknowns"]
    I -->|"mismatch"| F
```

The loop between validation and field inference is normal. Each hypothesis about a field should be tested by a change you control, such as moving a setpoint or toggling an input, and observing which bytes change.

### Step 1: Gather Existing Artifacts

Before any packet capture, look for material that shortens the work:

- **Vendor configuration or engineering software.** The binary often contains message templates, constant tables, and error strings.
- **Firmware images and update files.** These can reveal command tables, CRC routines, and protocol handlers (see the firmware section below).
- **Related standard protocols.** Many "proprietary" protocols are wrappers around Modbus, a CAN-based layer, or an old fieldbus. Checking for known signatures first avoids unnecessary work.
- **Public reports and community projects.** Open-source drivers (for example in SCADA or home-automation projects) sometimes document protocols already.
- **Device labels and chipset datasheets.** Identifying the transceiver (such as RS-485 or CAN) or the microcontroller family narrows the physical and link options.

### Step 2: Capture Traffic

#### Medium-Specific Capture

| Medium | Passive Capture Method | Notes |
| --- | --- | --- |
| Ethernet (TCP/UDP) | SPAN/mirror port or a network tap, captured with `tcpdump` or Wireshark | A tap is preferred in OT because it does not change timing or add a failure point. |
| RS-232 | Y-cable or breakout box with two receive lines (one per direction) | Needs separate capture of each direction to tell who sent what. |
| RS-485 half-duplex | A high-impedance receiver connected in parallel, with its own USB adapter | Direction is not separable on the wire, so infer direction from timing and content. |
| CAN | A CAN interface in listen-only mode | Listen-only mode prevents the interface from acknowledging frames or affecting arbitration. |
| Logic-level or unknown lines | Logic analyzer (for example, a Saleae-style analyzer or sigrok-compatible hardware) | Use protocol decoders for UART, SPI, and I2C, and record raw edges when the format is unknown. |
| Radio (sub-GHz, 2.4 GHz) | Software-defined radio with a demodulator | Beyond the scope of this item beyond identifying that it exists. |

#### Serial Parameters Discovery

For an unknown serial link, the character format must be found first. Typical search space:

- Baud rate: 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200, and others
- Data bits: 7 or 8
- Parity: none, even, odd
- Stop bits: 1 or 2

An oscilloscope or logic analyzer gives the bit time directly from the shortest observed pulse, which suggests the baud rate:

$$B \approx \frac{1}{t_{bit}}$$

where $t_{bit}$ is the shortest pulse width. For example, $t_{bit} = 104\ \mu s$ gives $B \approx 9615$, which indicates 9600 bit/s. A character that decodes as readable ASCII or a regular, repeating header is a good sign that the format is correct. Decoded output that is noisy or contains framing errors suggests a wrong baud rate or parity.

**Example**

A short Python script tries combinations against a raw capture of bytes sampled at an assumed rate. A more practical approach on a live link is to try the candidate settings in a serial terminal and look for regular structure:

```python
import serial  # pip install pyserial

CANDIDATES = [
    (baud, parity)
    for baud in (9600, 19200, 38400, 57600, 115200)
    for parity in (serial.PARITY_NONE, serial.PARITY_EVEN, serial.PARITY_ODD)
]

def score(data: bytes) -> float:
    """Heuristic: fraction of bytes that are printable ASCII or common control characters."""
    if not data:
        return 0.0
    good = sum(1 for b in data if 32 <= b < 127 or b in (0x0A, 0x0D, 0x02, 0x03))
    return good / len(data)

def probe(port: str, listen_s: float = 3.0):
    results = []
    for baud, parity in CANDIDATES:
        with serial.Serial(port, baud, bytesize=8, parity=parity,
                           stopbits=1, timeout=0.1) as ser:
            ser.reset_input_buffer()
            buf = bytearray()
            end = listen_s
            import time
            t0 = time.monotonic()
            while time.monotonic() - t0 < end:
                buf += ser.read(256)
        results.append((score(bytes(buf)), baud, parity, len(buf)))
    for s, baud, parity, n in sorted(results, reverse=True):
        print(f"score={s:.2f} baud={baud:6d} parity={parity} bytes={n}")
```

This heuristic only works for protocols with textual content. Binary protocols can score poorly even with correct settings, so also look for frame regularity (repeated headers, constant lengths) rather than printability alone.

### Step 3: Segment the Capture into Messages

Raw bytes must be split into frames before field analysis. Common delimiting strategies, and how to detect each:

| Strategy | Signature in Captured Data | Detection Approach |
| --- | --- | --- |
| Inter-frame idle gap | Bursts of bytes separated by silence | Plot timestamps of inter-byte gaps and look for a bimodal distribution. |
| Start/end delimiters | Repeated byte values at the start and end of bursts (for example STX/ETX or `0x7E`) | Count first and last bytes of bursts; high frequencies indicate delimiters. |
| Length-prefixed | A byte or word near the start that equals the remaining length | Test correlation between each early byte and burst length. |
| Fixed-length records | All messages have equal length per message type | Histogram of burst lengths. |
| Line-oriented text | Terminators such as CR/LF | Search for `0x0D`/`0x0A` at regular intervals. |
| Escape/byte stuffing | A reserved byte is replaced by a two-byte sequence in the payload | Look for an escape byte always followed by one of a small set of values. |

**Gap-based segmentation example**

```python
from collections import Counter

def split_by_gap(records, gap_s):
    """records: list of (timestamp_seconds, byte_value). Returns list of byte strings."""
    frames, cur, last_t = [], bytearray(), None
    for t, b in records:
        if last_t is not None and (t - last_t) > gap_s and cur:
            frames.append(bytes(cur))
            cur = bytearray()
        cur.append(b)
        last_t = t
    if cur:
        frames.append(bytes(cur))
    return frames

def length_histogram(frames):
    return sorted(Counter(len(f) for f in frames).items())

def first_last_byte_stats(frames, top=5):
    first = Counter(f[0] for f in frames if f).most_common(top)
    last = Counter(f[-1] for f in frames if f).most_common(top)
    return first, last
```

If the first-byte distribution is dominated by one value across many frames, that value is probably a start marker, a device address, or a message-type identifier. If the last byte varies unpredictably while the rest of the frame is stable, it is likely a checksum.

A reasonable gap threshold is a few character times. The character time for an 11-bit character is:

$$T_c = \frac{11}{B}$$

At $B = 9600$, $T_c \approx 1.15\ \text{ms}$, so a gap threshold of 3.5 to 5 character times (about 4 to 6 ms) is a typical starting point **[Inference: tune per target]**. USB-serial adapters add latency jitter, so timestamps from them are approximate, and a hardware-timestamped capture is better for timing-critical work.

### Step 4: Structural Analysis of Frames

#### Visual and Statistical Tools

Useful first views of a set of frames:

- **Hex dump aligned by offset.** Place frames in rows and read down each column. Columns that never change are constants (headers, protocol IDs). Columns that change slowly are counters or process values. Columns that change randomly are checksums or encrypted data.
- **Per-offset entropy.** Low entropy means a constant or small enumeration. High entropy means a checksum, a counter, or encrypted content.
- **Message clustering.** Group frames by length and by the first few bytes to find message types.

Shannon entropy at byte offset $i$ across $N$ frames:

$$H_i = -\sum_{v=0}^{255} p_i(v)\,\log_2 p_i(v)$$

where $p_i(v)$ is the fraction of frames with value $v$ at offset $i$. A value of $H_i \approx 0$ indicates a constant byte, and values approaching 8 bits indicate near-uniform randomness.

```python
import math
from collections import Counter

def column_entropy(frames, max_offset=None):
    """frames: list of equal-length (or truncated) bytes objects, one cluster."""
    if not frames:
        return []
    length = min(len(f) for f in frames)
    if max_offset:
        length = min(length, max_offset)
    result = []
    for i in range(length):
        c = Counter(f[i] for f in frames)
        n = sum(c.values())
        h = -sum((v / n) * math.log2(v / n) for v in c.values())
        result.append((i, round(h, 2), len(c)))
    return result

def print_column_report(frames):
    print("offset  entropy  distinct")
    for i, h, d in column_entropy(frames):
        kind = "const" if d == 1 else ("enum" if d <= 8 else "variable")
        print(f"{i:6d}  {h:7.2f}  {d:8d}  {kind}")
```

**Example**

Suppose 200 frames of the same message type are analyzed and the report shows the following **(illustrative values)**:

**Output**



```
offset  entropy  distinct
     0     0.00         1  const      <- start marker
     1     0.00         1  const      <- device address (single slave)
     2     0.00         1  const      <- function / message type
     3     0.00         1  const      <- length byte (fixed-length reply)
     4     5.81        57  variable   <- measured value, high byte
     5     7.20       198  variable   <- measured value, low byte
     6     1.50         3  enum       <- status flags
     7     7.97       200  variable   <- sequence counter or checksum
```

The last column has near-maximum entropy and distinct values equal to the frame count. That fits either a rolling counter or a checksum, and a test of both hypotheses (below) separates them.

### Step 5: Recovering Length Fields and Checksums

#### Length Fields

For each early offset $i$ and each frame, compare the byte (or 16-bit word, in both endiannesses) to the frame length, with a few candidate offsets for what the length counts (whole frame, payload only, payload plus checksum). A field that satisfies $f_i = L - k$ for a constant $k$ across all frames is a length field.

```python
def find_length_field(frames, max_offset=8):
    hits = []
    for i in range(max_offset):
        for width, order in ((1, None), (2, "big"), (2, "little")):
            deltas = set()
            ok = True
            for f in frames:
                if len(f) < i + width:
                    ok = False
                    break
                val = f[i] if width == 1 else int.from_bytes(f[i:i+width], order)
                deltas.add(len(f) - val)
                if len(deltas) > 1:
                    ok = False
                    break
            if ok and deltas and len({len(f) for f in frames}) > 1:
                hits.append((i, width, order, deltas.pop()))
    return hits
```

The check requires that frame lengths vary. If every frame has the same length, a constant byte can look like a length field by coincidence, so vary the request (for example, read different numbers of registers) to produce frames of different sizes.

#### Checksums and CRCs

Common integrity checks in industrial protocols:

| Check | Description | Size |
| --- | --- | --- |
| Sum modulo 256 | Sum of covered bytes, truncated to 8 bits | 1 byte |
| Two's-complement sum (LRC) | Negated sum modulo 256, as in Modbus ASCII | 1 byte |
| XOR (BCC) | XOR of covered bytes | 1 byte |
| CRC-8 | Polynomial division, often with a custom polynomial | 1 byte |
| CRC-16 | Several variants, such as CRC-16/MODBUS and CRC-16/CCITT-FALSE | 2 bytes |
| CRC-32 | Used in some Ethernet-based and firmware-update formats | 4 bytes |

A CRC is defined by its width, polynomial, initial value, input and output reflection, and final XOR. Over a message $M(x)$ with generator $G(x)$ of degree $r$:

$$\text{CRC}(M) = \left(M(x)\cdot x^{r}\right) \bmod G(x)$$

Because every variant shares the same structure, a search over known parameter sets, plus a search over which byte range the check covers, is usually enough.

```python
from itertools import product

def crc_generic(data, width, poly, init, refin, refout, xorout):
    """Bitwise CRC supporting the standard Rocksoft-model parameters."""
    top = 1 << (width - 1)
    mask = (1 << width) - 1
    crc = init & mask
    for byte in data:
        if refin:
            byte = int(f"{byte:08b}"[::-1], 2)
        crc ^= byte << (width - 8)
        for _ in range(8):
            crc = ((crc << 1) ^ poly) if (crc & top) else (crc << 1)
            crc &= mask
    if refout:
        crc = int(f"{crc:0{width}b}"[::-1], 2)
    return (crc ^ xorout) & mask

KNOWN_CRC16 = {
    "CRC-16/MODBUS":     (0x8005, 0xFFFF, True,  True,  0x0000),
    "CRC-16/CCITT-FALSE":(0x1021, 0xFFFF, False, False, 0x0000),
    "CRC-16/XMODEM":     (0x1021, 0x0000, False, False, 0x0000),
    "CRC-16/ARC":        (0x8005, 0x0000, True,  True,  0x0000),
}

def identify_checksum(frames, tail=2):
    """Test candidate algorithms over several covered ranges for a trailing check."""
    for start in range(0, 4):
        for name, (poly, init, rin, rout, xo) in KNOWN_CRC16.items():
            for order in ("big", "little"):
                if all(
                    crc_generic(f[start:-tail], 16, poly, init, rin, rout, xo)
                    == int.from_bytes(f[-tail:], order)
                    for f in frames
                ):
                    return f"{name}, start={start}, byte order={order}"
    for start in range(0, 4):
        if all((sum(f[start:-1]) & 0xFF) == f[-1] for f in frames):
            return f"sum mod 256, start={start}"
        if all(((-sum(f[start:-1])) & 0xFF) == f[-1] for f in frames):
            return f"two's-complement sum (LRC), start={start}"
        xor_ok = True
        for f in frames:
            x = 0
            for b in f[start:-1]:
                x ^= b
            if x != f[-1]:
                xor_ok = False
                break
        if xor_ok:
            return f"XOR, start={start}"
    return "no match among tested algorithms"
```

If no known variant matches, tools that search the CRC parameter space (for example, CRC RevEng, a command-line utility) can derive a polynomial, init, and final XOR from a handful of message and checksum pairs **[Unverified: tool options vary by version]**. The method needs several frames of the same length, and more frames reduce ambiguity.

An important detail: a counter in the frame and a checksum in the frame differ in a testable way. Resend an identical request. If the suspect byte changes while the rest stays identical, it is a counter or timestamp. If it stays constant while the rest is constant, it behaves like a checksum.

### Step 6: Field Inference and Semantics

#### Stimulus-Response Method

The most reliable way to learn what a field means is to change one physical or configuration input and see which bytes move.

| Stimulus (controlled) | Expected Observation |
| --- | --- |
| Change a setpoint by a known amount | A field changes by a proportional amount (possibly scaled or offset). |
| Toggle a digital input | One bit in a status byte flips. |
| Apply a known analog value (for example, 4 mA, 12 mA, 20 mA) | Three points give slope and offset of the scaling function. |
| Change the device address | The address field changes, and only a device with that address responds. |
| Request different numbers of items | Length and count fields change. |
| Trigger an alarm condition on the bench | Alarm and status bits appear, possibly in an unsolicited message. |

#### Data Type Heuristics

| Observation | Likely Type |
| --- | --- |
| Values change smoothly with a physical process | Integer or floating-point measurement |
| Two or four consecutive bytes whose combination changes plausibly as a float | IEEE 754 single-precision (test all four byte orders) |
| Slowly increasing field that wraps | Counter or uptime |
| Bytes in the printable ASCII range | Identifier, name, or text |
| Single byte with few distinct values | Enumeration, state, or function code |
| Bits toggling independently | Bit-mapped flags |

Floating-point ambiguity is common, since the byte order and the word order inside a 32-bit value both vary. Try the four orderings:

```python
import struct

def float_candidates(b4: bytes):
    """Interpret four bytes in the four common orderings."""
    a, b, c, d = b4
    orders = {
        "ABCD (big-endian)":          bytes([a, b, c, d]),
        "DCBA (little-endian)":       bytes([d, c, b, a]),
        "BADC (byte-swapped)":        bytes([b, a, d, c]),
        "CDAB (word-swapped)":        bytes([c, d, a, b]),
    }
    return {name: struct.unpack(">f", raw)[0] for name, raw in orders.items()}

print(float_candidates(bytes.fromhex("42 F6 E9 79")))
```

**Output**



```
{'ABCD (big-endian)': 123.4560012817383, 'DCBA (little-endian)': -2.2866e+34 (approx), 'BADC (byte-swapped)': ..., 'CDAB (word-swapped)': ...}
```

Only one ordering yields a value that matches the known applied input (here, 123.456). That is the correct ordering **(illustrative values)**. Other orderings produce implausible magnitudes.

#### Scaling Functions

Raw integer values are usually scaled to engineering units. With two or more known pairs of raw value $r$ and engineering value $e$, a linear scaling is:

$$e = m\,r + b,\qquad m = \frac{e_2 - e_1}{r_2 - r_1}$$

Collect at least three points (for example 4, 12, and 20 mA) to verify linearity. If the third point does not fall on the line, the relationship is nonlinear or the earlier assumptions were wrong.

### Step 7: Inferring the State Machine and Timing

Many industrial protocols are stateful. Examples include a login or session handshake, a polling schedule, a token or lock acquisition, and multi-step program downloads.

Approach:

1. **Label messages** by type from the clustering step.
2. **Record sequences** of message types per session, with timestamps.
3. **Build a transition graph.** Nodes are message types or device states, and edges are observed transitions with counts.
4. **Identify timing rules.** Measure response latency, retry timeouts, and keepalive periods. Report the distribution rather than a single number.
5. **Test negative cases** on the bench: omit a handshake step, send the wrong sequence number, or wait past a timeout. Observe the device's error response or silence.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Handshake: connect
    Handshake --> Authenticated: ack received
    Handshake --> Idle: timeout or NACK
    Authenticated --> Polling: start cyclic read
    Polling --> Polling: request / response
    Polling --> Authenticated: stop request
    Authenticated --> Idle: logout or inactivity timeout
```

The diagram is an example structure. The real state machine for a target must be derived from its captures, and a transition that is never seen in captures is not proof that it does not exist.

For a transition graph from labelled sessions:

```python
from collections import defaultdict

def build_transitions(sessions):
    """sessions: list of lists of message-type labels, in order."""
    edges = defaultdict(int)
    for s in sessions:
        for a, b in zip(s, s[1:]):
            edges[(a, b)] += 1
    return edges

def to_dot(edges):
    lines = ["digraph protocol {"]
    for (a, b), n in sorted(edges.items()):
        lines.append(f'  "{a}" -> "{b}" [label="{n}"];')
    lines.append("}")
    return "\n".join(lines)
```

### Step 8: Firmware and Binary Analysis

When a firmware image or the vendor's configuration software is available, static analysis can confirm or replace guesswork from traffic.

| Technique | Purpose |
| --- | --- |
| String extraction | Find command names, error messages, and format strings that hint at message types. |
| Constant search | Look for CRC polynomials or lookup tables (for example, the 256-entry table for CRC-16 or CRC-32). |
| Disassembly or decompilation | Locate the receive handler, then follow the dispatch on a command byte (a switch or jump table is a good sign). |
| Entropy scanning | Detect compressed or encrypted regions in a firmware image. |
| Emulation | Run firmware in an emulator to exercise the protocol handler without hardware **[Unverified: success depends on peripherals]**. |
| Debug interfaces | If JTAG/SWD or a bootloader is exposed on a bench unit, memory inspection can confirm hypotheses. |

Tools commonly used include `strings`, `binwalk` for identifying embedded file systems and compressed segments, and disassemblers and decompilers such as Ghidra or radare2. Capabilities and usage differ between versions.

The receive handler usually looks like a loop that reads a byte, accumulates it into a buffer, and checks a delimiter or length. The code after that check typically has a switch on the command byte, and each case corresponds to a message type that you can then match to observed traffic.

Firmware may be signed, encrypted, or obfuscated. Whether circumventing those protections is permitted depends on law and licensing, so address that before proceeding **[Unverified: jurisdiction-specific]**.

### Step 9: Active Probing and Fuzzing

Only after passive analysis, and only on a bench device:

1. **Replay.** Resend captured read-only requests and check that the device responds identically. This confirms that the framing and checksum are correct.
2. **Mutate one field at a time.** Change a single field in a captured read request and observe the response (valid reply, error code, or silence).
3. **Enumerate command codes.** Iterate through the function-code byte on a read-only context and record which values produce a response. Treat unknown codes as potentially destructive, because a code can be a write, a reset, or a firmware-update command. Only do this on a replica you can restore.
4. **Watch for side effects.** Monitor the device's outputs, status LEDs, and logs for unintended changes.
5. **Rate-limit and back off.** Embedded devices may have small buffers, and a fast stream of probes can crash the device.

A safe enumeration loop for a bench device on a serial link:

```python
import time
import serial

def enumerate_function_codes(port, baud, build_request, is_valid_reply,
                             codes=range(0x00, 0x100),
                             delay_s=0.2, reply_timeout_s=0.5,
                             skip=frozenset()):
    """
    build_request(code) -> bytes   (includes framing and checksum)
    is_valid_reply(bytes) -> bool
    skip: set of codes known or suspected to be destructive; never sent.
    Run ONLY on an isolated bench replica.
    """
    findings = {}
    with serial.Serial(port, baud, timeout=reply_timeout_s) as ser:
        for code in codes:
            if code in skip:
                continue
            ser.reset_input_buffer()
            ser.write(build_request(code))
            reply = ser.read(256)
            findings[code] = (bool(reply), is_valid_reply(reply) if reply else False, reply.hex())
            time.sleep(delay_s)
    return findings
```

Protocol fuzzers and frameworks exist for network protocols and can be adapted to a custom format once a model of the message structure is available **[Unverified: suitability for a given device]**.

### Step 10: Encrypted or Obfuscated Protocols

If every payload byte has near-maximum entropy and the same plaintext produces different ciphertext, the traffic is probably encrypted, or contains a session nonce. Options:

- Check whether the **key or algorithm is in the firmware or client application**, since embedded systems commonly store a static key.
- Check for **simple obfuscation** such as XOR with a repeating key, byte rotation, or a fixed substitution. These show up as structure that persists under a transformation, such as identical plaintext blocks producing identical ciphertext.
- Treat strong, correctly implemented encryption as out of scope. Without a key, analysis is limited to metadata (timing, length, direction).

A quick test for a repeating-key XOR is to compare the index of coincidence at different shift lengths. A key length that shows markedly higher coincidence than others is a candidate **[Inference]**.

### Step 11: Building a Wireshark Dissector

A dissector turns the findings into a reusable, shareable decoder. Wireshark supports dissectors written in Lua, which is the quickest route for prototypes.

```lua
-- Prototype dissector for an example undocumented protocol on TCP port 5000
-- Field layout is illustrative and must be replaced with the recovered spec.
local proto = Proto("exproto", "Example Legacy Protocol")

local f_start = ProtoField.uint8 ("exproto.start",  "Start",    base.HEX)
local f_addr  = ProtoField.uint8 ("exproto.addr",   "Address",  base.DEC)
local f_cmd   = ProtoField.uint8 ("exproto.cmd",    "Command",  base.HEX)
local f_len   = ProtoField.uint8 ("exproto.len",    "Length",   base.DEC)
local f_data  = ProtoField.bytes ("exproto.data",   "Data")
local f_crc   = ProtoField.uint16("exproto.crc",    "CRC-16",   base.HEX)

proto.fields = { f_start, f_addr, f_cmd, f_len, f_data, f_crc }

local cmd_names = { [0x01] = "Read", [0x02] = "Write", [0x10] = "Identify" }

function proto.dissector(buf, pinfo, tree)
    if buf:len() < 6 then return end
    pinfo.cols.protocol = "EXPROTO"
    local t = tree:add(proto, buf(), "Example Legacy Protocol")
    t:add(f_start, buf(0, 1))
    t:add(f_addr,  buf(1, 1))
    local cmd = buf(2, 1):uint()
    t:add(f_cmd, buf(2, 1)):append_text(" (" .. (cmd_names[cmd] or "Unknown") .. ")")
    local len = buf(3, 1):uint()
    t:add(f_len, buf(3, 1))
    if buf:len() >= 4 + len + 2 then
        t:add(f_data, buf(4, len))
        t:add_le(f_crc, buf(4 + len, 2))
    end
end

DissectorTable.get("tcp.port"):add(5000, proto)
```

For serial captures, a capture format that preserves the link context, such as a USB-serial capture or a pcap with a user-defined link type, lets the dissector be applied. Loading Lua scripts and registering user DLTs vary between Wireshark versions **[Unverified: version-specific]**.

### Documenting the Result

A good reverse-engineered specification keeps facts and guesses separate.

| Section | Content |
| --- | --- |
| Physical and link parameters | Baud, framing, direction, timing, termination |
| Frame format | Field table with offsets, widths, byte order, and meaning |
| Integrity check | Algorithm, parameters, covered byte range |
| Message catalog | Each message type, request and response layout, examples |
| State machine | Sessions, handshakes, timeouts, retry behavior |
| Data semantics | Types, scaling, units, enumerations |
| Test vectors | Real captured frames with decoded fields |
| Confidence and open questions | Fields confirmed by experiment versus inferred, plus unknown bytes |

Mark each field with its evidence level, for example **Confirmed** (changed on purpose and observed), **Probable** (consistent with captures), or **Unknown**. This prevents later users from treating a guess as a fact.

### Validation

- **Replay test.** A client built from the spec should reproduce captured exchanges byte for byte.
- **Cross-check with the vendor tool.** Run a vendor application and your client side by side and compare results for the same readings.
- **Negative testing.** Confirm that your implementation handles error responses, timeouts, and malformed replies without crashing.
- **Regression corpus.** Keep the captured frames as automated test cases.

```python
def replay_test(frames_in, frames_expected, parser):
    """frames_in: raw captured responses; frames_expected: dict of expected decoded values."""
    failures = []
    for raw, expected in zip(frames_in, frames_expected):
        got = parser(raw)
        if got != expected:
            failures.append((raw.hex(" "), expected, got))
    return failures
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Wrong serial settings | Garbage data looks like encryption | Verify bit timing with a scope or logic analyzer. |
| Direction confusion on half-duplex | Requests and replies are mixed up | Use timing and content, or capture each direction separately. |
| Checksum covers a different range than assumed | No algorithm appears to match | Try different start and end offsets, and with or without the delimiter. |
| Assuming constant fields are constants | Field varies with configuration | Capture across multiple device configurations. |
| Too small a capture | Rare messages and states are missed | Capture long runs, including startup, alarms, and configuration changes. |
| Probing a live system | Process upset or damage | Use isolated bench replicas only. |
| Misreading counters as checksums | Wrong integrity model | Replay an identical request and compare. |
| Ignoring time dependence | Replay fails because of nonces or timestamps | Look for fields that change on identical requests. |

### Defensive Perspective

The same techniques show how easily undocumented protocols can be analyzed by an adversary, so security through obscurity is a weak control.

- Assume protocol details will be discovered, and use authentication and integrity protection where the device supports them.
- Segment legacy networks, restrict who can reach them, and monitor for unexpected function codes or writes.
- Use passive network monitoring tools that understand OT protocols to baseline normal traffic and flag deviations.
- When procuring new equipment, prefer documented protocols and request a protocol specification as part of the contract.

### Tooling Summary

| Task | Typical Tools |
| --- | --- |
| Network capture and analysis | Wireshark, tcpdump, tshark |
| Serial capture | Logic analyzers with protocol decoders, serial monitors, sigrok-compatible software |
| CAN capture | SocketCAN utilities (candump, cansniffer), listen-only interfaces |
| CRC discovery | CRC RevEng, custom scripts |
| Binary and firmware analysis | binwalk, strings, Ghidra, radare2 |
| Scripting and prototyping | Python with pyserial and scapy, Lua for Wireshark |
| Fuzzing | Frameworks for protocol fuzzing, custom mutation scripts |

Availability, licensing, and features differ by tool and version.

**Key Points**

- Begin with authorization, a bench replica, and passive capture, and escalate to active probing only when the read-only behavior is understood.
- Recover structure in order: physical settings, frame boundaries, length and checksum, fields, semantics, then the state machine.
- Per-offset entropy, length-histogram analysis, and replay of identical requests separate constants, counters, checksums, and data.
- Stimulus-response experiments with known physical inputs are the most reliable way to assign meaning and scaling to fields.
- Firmware and vendor software analysis can confirm hypotheses faster than traffic alone, subject to legal limits.
- Document every field with an evidence level, and keep captured frames as regression tests.

**Conclusion**

Reverse engineering an undocumented industrial protocol is a structured, evidence-driven process rather than guesswork. By combining careful passive capture, statistical frame analysis, checksum and length recovery, controlled stimulus-response experiments, and firmware inspection, an engineer can reconstruct a usable specification for a legacy protocol. Keeping the work on isolated bench equipment, separating confirmed facts from inferences, and capturing the results as a dissector and test suite makes the outcome safe, reusable, and verifiable.

**Related Topics**

- Wireshark custom dissector development (Lua and C)
- CRC theory and parameter search (Rocksoft model)
- Passive OT network monitoring and anomaly detection
- Industrial protocol fuzzing and robustness testing
- Firmware extraction and analysis for embedded controllers
- Protocol gateways and legacy-to-modern protocol conversion
- RS-485 and CAN physical-layer capture techniques
- IEC 62443 security requirements for legacy components
- Legacy PLC and DCS migration planning