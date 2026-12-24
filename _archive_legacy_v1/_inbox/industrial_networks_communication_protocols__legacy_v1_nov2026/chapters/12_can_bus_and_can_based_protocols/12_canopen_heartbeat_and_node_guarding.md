## CANopen Heartbeat and Node Guarding

### Overview

CANopen (CiA 301) is a higher-layer protocol on top of CAN. A CAN bus has no built-in way to tell whether a given node is still alive, because a silent node looks the same as a node with nothing to send. CANopen therefore defines an **error control** service within the Network Management (NMT) protocol family. It lets devices detect that a peer has stopped communicating, been reset, or changed NMT state. Two mechanisms exist:

| Mechanism | Pattern | Frame type | Typical status |
| --- | --- | --- | --- |
| **Heartbeat** | Producer sends periodically, one or more consumers watch | Normal data frame | Recommended for new designs |
| **Node Guarding** (with Life Guarding) | Master polls each slave, slave answers | Remote frame (RTR) plus data frame | Legacy, still widely supported |

Per CiA 301, a device must implement at least one of the two. Both use the same COB-ID range and the same state encoding.

**Key Points**

- Both mechanisms use COB-ID $0x700 + \text{Node-ID}$ (range `0x701`–`0x77F`).
- Heartbeat and node guarding are mutually exclusive on a given node. If the producer heartbeat time is non-zero, heartbeat is used.
- The payload is always one byte carrying the NMT state of the sender.
- Neither mechanism is a functional-safety mechanism. Safety-related CANopen profiles define their own supervision. Behavior of specific devices may vary, so consult each device's manual and EDS file.

### Background Refresher: CANopen COB-IDs and NMT States

A **COB-ID** (Communication Object Identifier) is the CAN identifier used by a CANopen communication object. The predefined connection set assigns these ranges:

| Object | COB-ID |
| --- | --- |
| NMT command | `0x000` |
| SYNC | `0x080` |
| EMCY (Emergency) | `0x080 + Node-ID` |
| TPDO1 / RPDO1 | `0x180 + Node-ID` / `0x200 + Node-ID` |
| SDO response / request | `0x580 + Node-ID` / `0x600 + Node-ID` |
| **NMT error control (boot-up, heartbeat, node guarding)** | **`0x700 + Node-ID`** |

The **NMT state machine** has these operational states, reported in the heartbeat or guarding payload:

| State | Code (bits 6..0) | Meaning |
| --- | --- | --- |
| Initialising | n/a (not reported) | Internal start-up and reset states |
| Boot-up event | `0x00` | Sent once when entering Pre-operational |
| Stopped | `0x04` | Only NMT and error control active |
| Operational | `0x05` | All communication objects active, including PDOs |
| Pre-operational | `0x7F` | SDO and NMT active, PDOs disabled |

The NMT master controls state transitions with a 2-byte frame on COB-ID `0x000`:

| Command specifier | Meaning |
| --- | --- |
| `0x01` | Start (go to Operational) |
| `0x02` | Stop |
| `0x80` | Enter Pre-operational |
| `0x81` | Reset node |
| `0x82` | Reset communication |

The second byte is the target Node-ID, or `0x00` for all nodes.

### Boot-up Message

When a node finishes initialisation and enters Pre-operational, it sends exactly one **boot-up message**:

- COB-ID: `0x700 + Node-ID`
- DLC: 1
- Data: `0x00`

The boot-up message tells the network that the node has just started or been reset. When a node's heartbeat producer time is non-zero at start-up, the boot-up message counts as the first heartbeat. A consumer that sees a boot-up message from a node it believed to be running should treat this as an unexpected reset or power cycle.

**Example**

```text
can0  705   [1]  00      <- Node 5 booted (state 0x00)
```

### Heartbeat Protocol

#### Roles

- **Heartbeat producer**: sends its NMT state periodically with period $T_{prod}$.
- **Heartbeat consumer**: monitors one or more producers. Each monitored node has its own consumer time $T_{cons}$.
- A node can be a producer and a consumer at the same time. Many nodes can consume the same heartbeat, since it is an ordinary broadcast frame. This makes heartbeat well suited to multi-master systems, unlike node guarding.

#### Frame Format

| Field | Value |
| --- | --- |
| Identifier | `0x700 + Node-ID` (11-bit) |
| RTR | 0 (data frame) |
| DLC | 1 |
| Byte 0, bit 7 | Always 0 for heartbeat |
| Byte 0, bits 6..0 | NMT state (`0x04`, `0x05`, `0x7F`) |

Example heartbeat payloads: `0x05` for Operational, `0x7F` for Pre-operational, `0x04` for Stopped.

#### Producer Behavior

- Controlled by object `0x1017` (Producer Heartbeat Time), in milliseconds. `0` disables the producer.
- The node produces heartbeats in Pre-operational, Operational and Stopped states.
- The state in the payload always reflects the node's current NMT state, so heartbeat also acts as a state-change notification at the next period.

#### Consumer Behavior

- Controlled by object `0x1016` (Consumer Heartbeat Time), an array with one entry per monitored node.
- Monitoring of a node starts when the first heartbeat (or boot-up message) from that node is received.
- If no heartbeat arrives within $T_{cons}$, a **heartbeat event** is generated.
- Entries with Node-ID `0` or time `0` are disabled.
- The consumer time should be larger than the producer time of the monitored node, with margin for bus jitter and tolerated lost frames.

#### Object `0x1016` Entry Layout (UNSIGNED32)

| Bits | Field |
| --- | --- |
| 31–24 | Reserved (0) |
| 23–16 | Node-ID of the monitored producer |
| 15–0 | Heartbeat consumer time in ms |

Example: monitor Node 5 with a 1500 ms timeout:

$$value = (5 \ll 16) + 1500 = \texttt{0x0505DC}$$

### Node Guarding Protocol

Node guarding is a **master/slave polling** protocol. The NMT master asks each slave periodically whether it is alive, and the slave answers with its state.

#### Frame Sequence

1. The NMT master sends a **remote transmission request (RTR)** frame with identifier `0x700 + Node-ID`. The RTR frame carries no data. Some masters set DLC to 1, and slaves should accept either.
2. The slave answers with a data frame on the same identifier. DLC is 1, and the byte contains:
   - **Bit 7 (toggle bit, t)**: alternates between 0 and 1 on every response.
   - **Bits 6..0**: NMT state (`0x04`, `0x05`, `0x7F`).

The toggle bit lets the master detect a lost or duplicated response. Per CiA 301, the toggle bit is 0 on the first guarding response after the node starts guarding, and it is reset by NMT Reset Communication and Reset Node.

| State | Toggle = 0 | Toggle = 1 |
| --- | --- | --- |
| Stopped | `0x04` | `0x84` |
| Operational | `0x05` | `0x85` |
| Pre-operational | `0x7F` | `0xFF` |

#### Master Side (Node Guarding)

- The master polls each guarded slave with a period equal to the configured **guard time**.
- If a slave does not respond within the guard time, or the toggle bit does not alternate, or the reported state is unexpected, a **node guarding event** is generated at the master.
- The master configuration for each node (guard time, retry policy) is typically held in the master application or its configuration tool.

#### Slave Side (Life Guarding)

The slave also supervises the master. It computes:

$$T_{life} = T_{guard} \times N_{life}$$

where $T_{guard}$ is object `0x100C` (Guard Time, ms) and $N_{life}$ is object `0x100D` (Life Time Factor). If $T_{guard}=0$ or $N_{life}=0$, life guarding is disabled. Life guarding starts when the slave receives its first guarding RTR. If no RTR arrives within $T_{life}$, the slave generates a **life guarding event**.

**Key Points**

- Node guarding gives bidirectional supervision: the master detects slave failure, and each slave detects master failure. Heartbeat can do both as well, if each side is configured as producer and consumer.
- A life time factor of at least 2 tolerates a single lost RTR or response.
- Because RTR frames do not exist in CAN FD, node guarding cannot be carried over CAN FD frames. Heartbeat is therefore the mechanism carried forward in CANopen FD (CiA 1301).

### Object Dictionary Reference

| Index | Sub | Name | Type | Access | Description |
| --- | --- | --- | --- | --- | --- |
| `0x100C` | 0 | Guard Time | UNSIGNED16 | RW | Node guarding period in ms (`0` = disabled) |
| `0x100D` | 0 | Life Time Factor | UNSIGNED8 | RW | Multiplier for life time (`0` = disabled) |
| `0x1016` | 0 | Number of entries | UNSIGNED8 | RO | Number of consumer entries |
| `0x1016` | 1..n | Consumer Heartbeat Time | UNSIGNED32 | RW | Node-ID and timeout (see layout above) |
| `0x1017` | 0 | Producer Heartbeat Time | UNSIGNED16 | RW | Heartbeat period in ms (`0` = disabled) |
| `0x1001` | 0 | Error Register | UNSIGNED8 | RO | Bit 4 = communication error |
| `0x1003` | 0..n | Pre-defined Error Field | UNSIGNED32 | RW/RO | History of recent errors |
| `0x1029` | 1.. | Error Behaviour | UNSIGNED8 | RW | NMT reaction to communication errors |

The `0x1029` values are:

| Value | Reaction |
| --- | --- |
| `0` | Change to Pre-operational (only if currently Operational) |
| `1` | No state change |
| `2` | Change to Stopped |

Sub-index assignment of `0x1029` and its optional presence depend on the CiA 301 version and the device.

### Failure Handling

When a heartbeat event, node guarding event or life guarding event occurs:

1. **Emergency (EMCY) message**: the detecting node typically sends an EMCY on `0x080 + Node-ID`, with emergency error code `0x8130` ("life guard error or heartbeat error").
2. **Error register**: bit 4 (communication error) of `0x1001` is set, and the event is added to `0x1003`.
3. **NMT reaction** according to `0x1029` (default behavior varies by device).
4. **Application reaction**: for example outputs go to a safe state, the master tries to restart the node using NMT Reset Communication (`0x82`) or Reset Node (`0x81`), or a system-level fault is raised.

**Example**: EMCY frame for a heartbeat or life guard error on Node 2 (typical layout, 8 bytes):

```text
can0  082   [8]  30 81 11 00 00 00 00 00
```

Here `0x8130` is the emergency error code (little-endian `30 81`), `0x11` is the error register (generic error plus communication error), and the remaining bytes are manufacturer-specific. Some stacks use them to encode the Node-ID of the lost producer.

### Timing and Bus Load Analysis

#### Frame Durations

A standard-ID CAN data frame carries $47 + 8n$ bits, including 3 intermission bits, before bit stuffing, where $n$ is the number of data bytes. The worst-case number of stuff bits in the stuffed region (SOF through CRC, $34+8n$ bits) is:

$$N_{stuff,max} = \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor$$

| Frame | Nominal bits | Worst case bits |
| --- | --- | --- |
| Heartbeat / guarding response ($n=1$) | 55 | 65 |
| Guarding RTR ($n=0$) | 47 | 55 |

The transmission time is $C = L_{bits} / f_{bit}$. At 500 kbit/s, a nominal heartbeat takes $55 / 500000 = 110\ \mu s$.

#### Bus Load

For $N$ nodes producing heartbeats with period $T_{prod}$ on a bus with bit rate $f_{bit}$:

$$U_{HB} = \frac{N \cdot L_{frame}}{T_{prod} \cdot f_{bit}}$$

For node guarding, each node costs one RTR plus one response per guard cycle:

$$U_{NG} = \frac{N \cdot (L_{RTR} + L_{resp})}{T_{guard} \cdot f_{bit}}$$

**Example**: 50 nodes, 100 ms period, 250 kbit/s, worst-case frame lengths.

$$U_{HB} = \frac{50 \cdot 65}{0.1 \cdot 250000} = 13\%$$



$$U_{NG} = \frac{50 \cdot (55+65)}{0.1 \cdot 250000} = 24\%$$

The same supervision period costs roughly twice the bus load with node guarding, since every node needs two frames per cycle.

#### Choosing Timeout Values

To tolerate $k$ consecutive lost or delayed heartbeats, choose:

$$T_{cons} \ge (k+1) \cdot T_{prod} + J_{max}$$

where $J_{max}$ is the worst-case transmission jitter of the heartbeat. Error control frames have low priority (`0x7xx`) and lose arbitration to PDOs, EMCY, SYNC and SDO traffic, so $J_{max}$ grows with bus load. Typical choices are $T_{cons} = 2$ to $3 \times T_{prod}$ in a well-engineered system.

**Detection time**

- Heartbeat: detection occurs at most $T_{cons}$ after the last received heartbeat, plus the consumer's timer granularity.
- Node guarding at the master: up to roughly $2\,T_{guard}$ if the failure occurs just after a successful response, because the next poll can be up to $T_{guard}$ away and its timeout adds another $T_{guard}$ [Inference, depends on master scheduling].
- Life guarding at the slave: at most $T_{life} = T_{guard} \times N_{life}$ after the last received RTR.

### Configuration with SDO

All examples use SocketCAN `cansend` with expedited SDO downloads. The SDO request COB-ID is `0x600 + Node-ID`, and the response COB-ID is `0x580 + Node-ID`. Index and data are little-endian.

**Example**: set the producer heartbeat of Node 5 to 1000 ms (`0x03E8`) in `0x1017:00` (UNSIGNED16, command byte `0x2B`):

```bash
cansend can0 605#2B.17.10.00.E8.03.00.00
```

**Output** (expected SDO download confirmation):

```text
can0  585   [8]  60 17 10 00 00 00 00 00
```

**Example**: configure Node 2 to consume Node 5's heartbeat with a 1500 ms timeout in `0x1016:01` (UNSIGNED32, command byte `0x23`, value `0x0505DC`):

```bash
cansend can0 602#23.16.10.01.DC.05.05.00
```

**Example**: configure node guarding on Node 5 with a 500 ms guard time (`0x100C`, UNSIGNED16, `0x01F4`) and a life time factor of 3 (`0x100D`, UNSIGNED8, command byte `0x2F`), giving $T_{life}=1500$ ms:

```bash
cansend can0 605#2B.0C.10.00.F4.01.00.00
cansend can0 605#2F.0D.10.00.03.00.00.00
```

Then the master polls with RTR frames:

```bash
cansend can0 705#R
```

Monitor all error control traffic with a filter for `0x700`–`0x77F`:

```bash
candump can0,700:780
```

**Output** (heartbeat, then node guarding):

```text
can0  705   [1]  00              <- boot-up
can0  705   [1]  7F              <- heartbeat, Pre-operational
can0  705   [1]  05              <- heartbeat, Operational
can0  705   [0]  remote request  <- guarding poll from master
can0  705   [1]  05              <- response, toggle = 0
can0  705   [0]  remote request
can0  705   [1]  85              <- response, toggle = 1
```

**Example** using the `python-canopen` library (API details may vary between library versions):

```python
import canopen

network = canopen.Network()
# Older python-can versions use bustype="socketcan" instead of interface="socketcan"
network.connect(interface="socketcan", channel="can0")

node = network.add_node(5, "device.eds")

# Configure Node 5 as heartbeat producer, 1000 ms
node.sdo[0x1017].raw = 1000

# Wait for the next heartbeat and read the cached NMT state
node.nmt.wait_for_heartbeat(timeout=5)
print(node.nmt.state)   # e.g. "PRE-OPERATIONAL" or "OPERATIONAL"

network.disconnect()
```

### Implementation Examples

#### Python Heartbeat Monitor (consumer)

```python
#!/usr/bin/env python3
"""CANopen heartbeat consumer using python-can over SocketCAN."""
import time
import can

HB_BASE = 0x700
STATES = {0x00: "BOOT-UP", 0x04: "STOPPED", 0x05: "OPERATIONAL", 0x7F: "PRE-OPERATIONAL"}

# node_id -> consumer timeout in seconds
MONITORED = {5: 1.5, 6: 0.6}

last_rx = {}        # node_id -> monotonic time of last heartbeat
last_state = {}     # node_id -> last reported state byte
timed_out = set()   # nodes currently in heartbeat-event condition


def on_heartbeat(node_id, code):
    name = STATES.get(code, f"UNKNOWN(0x{code:02X})")
    if code == 0x00:
        print(f"Node {node_id}: BOOT-UP (reset or power-up detected)")
    elif last_state.get(node_id) != code:
        print(f"Node {node_id}: state -> {name}")
    if node_id in timed_out:
        timed_out.discard(node_id)
        print(f"Node {node_id}: heartbeat RECOVERED")
    last_state[node_id] = code


def main():
    # Older python-can versions use bustype= instead of interface=
    with can.Bus(interface="socketcan", channel="can0") as bus:
        while True:
            msg = bus.recv(timeout=0.05)
            now = time.monotonic()

            if (msg is not None
                    and not msg.is_remote_frame
                    and not msg.is_extended_id
                    and 0x701 <= msg.arbitration_id <= 0x77F
                    and msg.dlc == 1):
                node_id = msg.arbitration_id - HB_BASE
                if node_id in MONITORED:
                    last_rx[node_id] = now
                    on_heartbeat(node_id, msg.data[0])

            for node_id, limit in MONITORED.items():
                if (node_id in last_rx
                        and node_id not in timed_out
                        and now - last_rx[node_id] > limit):
                    timed_out.add(node_id)
                    print(f"Node {node_id}: HEARTBEAT EVENT "
                          f"(no heartbeat for > {limit * 1000:.0f} ms)")


if __name__ == "__main__":
    main()
```

#### Python Node Guarding Master

```python
#!/usr/bin/env python3
"""Minimal node guarding master for one slave using python-can."""
import time
import can


def guard_cycle(bus, node_id, guard_time_s, expected_toggle):
    cob_id = 0x700 + node_id
    bus.send(can.Message(arbitration_id=cob_id, is_extended_id=False,
                         is_remote_frame=True, dlc=1))
    deadline = time.monotonic() + guard_time_s
    while True:
        remaining = deadline - time.monotonic()
        if remaining <= 0:
            return None, "TIMEOUT"
        msg = bus.recv(timeout=remaining)
        if msg is None:
            return None, "TIMEOUT"
        if (msg.arbitration_id == cob_id
                and not msg.is_remote_frame and msg.dlc >= 1):
            toggle = msg.data[0] >> 7
            state = msg.data[0] & 0x7F
            if toggle != expected_toggle:
                return state, "TOGGLE_ERROR"
            return state, "OK"


def main(node_id=5, guard_time_s=0.5):
    with can.Bus(interface="socketcan", channel="can0") as bus:
        toggle = 0   # first response after reset carries toggle = 0
        while True:
            t0 = time.monotonic()
            state, status = guard_cycle(bus, node_id, guard_time_s, toggle)
            if status == "OK":
                print(f"Node {node_id}: OK, state 0x{state:02X}")
                toggle ^= 1
            else:
                print(f"Node {node_id}: NODE GUARDING EVENT ({status})")
                toggle = 0   # re-synchronise after reset or recovery
            time.sleep(max(0.0, guard_time_s - (time.monotonic() - t0)))


if __name__ == "__main__":
    main()
```

#### C Heartbeat Producer and Consumer (embedded style)

```c
#include <stdint.h>
#include <stdbool.h>

#define HB_COB_BASE 0x700u

typedef enum {
    NMT_BOOTUP      = 0x00,
    NMT_STOPPED     = 0x04,
    NMT_OPERATIONAL = 0x05,
    NMT_PREOP       = 0x7F
} nmt_state_t;

extern bool     can_send(uint16_t cob_id, const uint8_t *data, uint8_t len);
extern uint32_t millis(void);

/* ---------- Producer ---------- */
typedef struct {
    uint8_t     node_id;
    uint16_t    producer_time_ms;   /* object 0x1017, 0 = disabled */
    uint32_t    next_tx_ms;
    nmt_state_t state;
} hb_producer_t;

void hb_send_bootup(hb_producer_t *hb)
{
    uint8_t d = NMT_BOOTUP;
    can_send(HB_COB_BASE + hb->node_id, &d, 1);
    hb->next_tx_ms = millis() + hb->producer_time_ms;
}

void hb_producer_process(hb_producer_t *hb)
{
    if (hb->producer_time_ms == 0) return;
    uint32_t now = millis();
    if ((int32_t)(now - hb->next_tx_ms) >= 0) {
        uint8_t d = (uint8_t)hb->state;          /* bit 7 = 0 for heartbeat */
        can_send(HB_COB_BASE + hb->node_id, &d, 1);
        hb->next_tx_ms += hb->producer_time_ms;
        if ((int32_t)(now - hb->next_tx_ms) >= 0)  /* resync after long stall */
            hb->next_tx_ms = now + hb->producer_time_ms;
    }
}

/* ---------- Consumer ---------- */
typedef struct {
    uint8_t  node_id;      /* 0 = unused */
    uint16_t timeout_ms;   /* 0 = unused */
    uint32_t last_rx_ms;
    bool     started;
    bool     timed_out;
} hb_consumer_t;

/* Decode a 0x1016 sub-index value */
void hb_consumer_config(hb_consumer_t *c, uint32_t v)
{
    c->node_id    = (uint8_t)((v >> 16) & 0xFFu);
    c->timeout_ms = (uint16_t)(v & 0xFFFFu);
    c->started    = false;
    c->timed_out  = false;
}

void hb_consumer_on_frame(hb_consumer_t *c, uint8_t state_byte)
{
    c->last_rx_ms = millis();
    c->started    = true;
    c->timed_out  = false;
    (void)state_byte;      /* application may evaluate state or boot-up here */
}

/* Returns true once when a heartbeat event occurs */
bool hb_consumer_process(hb_consumer_t *c)
{
    if (c->node_id == 0 || c->timeout_ms == 0 || !c->started || c->timed_out)
        return false;
    if ((millis() - c->last_rx_ms) > c->timeout_ms) {
        c->timed_out = true;
        return true;       /* raise EMCY 0x8130, set 0x1001 bit 4, apply 0x1029 */
    }
    return false;
}
```

Production stacks implement these services with more detail, such as callbacks on state change and boot-up detection. Open-source stacks such as CANopenNode and CANopen for Linux provide heartbeat consumer and producer modules whose API differs between versions. Some stacks omit node guarding entirely [Unverified, check the documentation of the stack in use].

### Diagrams

**Heartbeat Timing Diagram**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="sans-serif" font-size="13">
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Heartbeat Producer and Consumer Timing (svg_diagram)</text>
<text x="10" y="86" fill="currentColor">Producer</text>
<text x="10" y="102" fill="currentColor">(Node 5)</text>
<line x1="90" y1="90" x2="790" y2="90" stroke="currentColor" stroke-width="2" />
<text x="10" y="186" fill="currentColor">Consumer</text>
<text x="10" y="202" fill="currentColor">(monitor)</text>
<line x1="90" y1="190" x2="790" y2="190" stroke="currentColor" stroke-width="2" />
<line x1="200" y1="90" x2="200" y2="188" stroke="#1c7ed6" stroke-width="2" marker-end="url(#hbArrB)" />
<line x1="350" y1="90" x2="350" y2="188" stroke="#1c7ed6" stroke-width="2" marker-end="url(#hbArrB)" />
<line x1="500" y1="90" x2="500" y2="188" stroke="#1c7ed6" stroke-width="2" marker-end="url(#hbArrB)" />
<text x="200" y="68" text-anchor="middle" fill="#1c7ed6">0x705 : 05</text>
<text x="350" y="68" text-anchor="middle" fill="#1c7ed6">0x705 : 05</text>
<text x="500" y="68" text-anchor="middle" fill="#1c7ed6">0x705 : 05</text>
<text x="560" y="112" fill="#d9480f" font-weight="bold">✕ node fails</text>
<line x1="650" y1="90" x2="650" y2="188" stroke="#d9480f" stroke-width="2" stroke-dasharray="6,4" />
<text x="650" y="68" text-anchor="middle" fill="#d9480f">missing heartbeat</text>
<line x1="200" y1="222" x2="350" y2="222" stroke="currentColor" stroke-width="1.5" marker-start="url(#hbArrC)" marker-end="url(#hbArrC)" />
<text x="275" y="240" text-anchor="middle" fill="currentColor">T_producer</text>
<line x1="500" y1="222" x2="725" y2="222" stroke="#d9480f" stroke-width="1.5" marker-end="url(#hbArrR)" />
<text x="612" y="240" text-anchor="middle" fill="#d9480f">T_consumer (timer restarted at each heartbeat)</text>
<line x1="725" y1="190" x2="725" y2="260" stroke="#d9480f" stroke-width="2" />
<text x="725" y="278" text-anchor="middle" fill="#d9480f" font-weight="bold">Heartbeat Event</text>
</svg>

**Node Guarding Timing Diagram**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="sans-serif" font-size="13">
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Node Guarding with Toggle Bit (svg_diagram)</text>
<text x="10" y="86" fill="currentColor">NMT Master</text>
<line x1="95" y1="90" x2="790" y2="90" stroke="currentColor" stroke-width="2" />
<text x="10" y="196" fill="currentColor">Slave</text>
<text x="10" y="212" fill="currentColor">(Node 5)</text>
<line x1="95" y1="200" x2="790" y2="200" stroke="currentColor" stroke-width="2" />
<line x1="130" y1="90" x2="170" y2="198" stroke="#1c7ed6" stroke-width="2" marker-end="url(#ngArrB)" />
<text x="130" y="68" text-anchor="middle" fill="#1c7ed6">RTR 0x705</text>
<line x1="195" y1="200" x2="235" y2="92" stroke="#0b7285" stroke-width="2" marker-end="url(#ngArrT)" />
<text x="250" y="68" text-anchor="middle" fill="#0b7285">0x05 (t=0)</text>
<line x1="330" y1="90" x2="370" y2="198" stroke="#1c7ed6" stroke-width="2" marker-end="url(#ngArrB)" />
<text x="330" y="68" text-anchor="middle" fill="#1c7ed6">RTR 0x705</text>
<line x1="395" y1="200" x2="435" y2="92" stroke="#0b7285" stroke-width="2" marker-end="url(#ngArrT)" />
<text x="450" y="68" text-anchor="middle" fill="#0b7285">0x85 (t=1)</text>
<line x1="530" y1="90" x2="570" y2="198" stroke="#1c7ed6" stroke-width="2" marker-end="url(#ngArrB)" />
<text x="530" y="68" text-anchor="middle" fill="#1c7ed6">RTR 0x705</text>
<line x1="595" y1="200" x2="635" y2="92" stroke="#d9480f" stroke-width="2" stroke-dasharray="6,4" />
<text x="610" y="232" fill="#d9480f" font-weight="bold">✕ no response</text>
<line x1="530" y1="130" x2="730" y2="130" stroke="#d9480f" stroke-width="1.5" marker-end="url(#ngArrR)" />
<text x="630" y="124" text-anchor="middle" fill="#d9480f">guard time</text>
<line x1="730" y1="90" x2="730" y2="150" stroke="#d9480f" stroke-width="2" />
<text x="730" y="168" text-anchor="middle" fill="#d9480f" font-weight="bold">Node Guarding</text>
<text x="730" y="184" text-anchor="middle" fill="#d9480f" font-weight="bold">Event</text>
<text x="400" y="280" text-anchor="middle" fill="currentColor">Slave life guarding: no RTR within guard time x life time factor gives a Life Guarding Event</text>
</svg>

**NMT State Reporting (Mermaid)**

```mermaid
stateDiagram-v2
    [*] --> Initialising
    Initialising --> PreOperational : Boot-up message, 0x700+ID, data 0x00
    PreOperational --> Operational : NMT Start 0x01, heartbeat 0x05
    Operational --> PreOperational : NMT Enter Pre-operational 0x80, heartbeat 0x7F
    Operational --> Stopped : NMT Stop 0x02, heartbeat 0x04
    PreOperational --> Stopped : NMT Stop 0x02, heartbeat 0x04
    Stopped --> PreOperational : NMT Enter Pre-operational 0x80
    Stopped --> Operational : NMT Start 0x01
    PreOperational --> Initialising : Reset node or Reset communication
    Operational --> Initialising : Reset node or Reset communication
    Stopped --> Initialising : Reset node or Reset communication
```

**Heartbeat Failure Sequence (Mermaid)**

```mermaid
sequenceDiagram
    participant P as Producer Node 5
    participant C as Consumer / NMT Master
    P->>C: 0x705 [00] Boot-up
    P->>C: 0x705 [7F] Heartbeat Pre-operational
    C->>P: 0x000 [01 05] NMT Start
    P->>C: 0x705 [05] Heartbeat Operational
    P->>C: 0x705 [05] Heartbeat Operational
    Note over P: Node fails or bus link lost
    Note over C: T_consumer expires, Heartbeat Event
    C->>C: Raise 0x8130 and set 0x1001 bit 4
    C->>P: 0x000 [82 05] NMT Reset communication
    P->>C: 0x705 [00] Boot-up after recovery
```

**Node Guarding Master Logic (Mermaid)**

```mermaid
flowchart TD
    A[Send RTR on 0x700+ID] --> B{Response within guard time?}
    B -- No --> F[Node Guarding Event]
    B -- Yes --> C{Toggle bit alternated?}
    C -- No --> F
    C -- Yes --> D{State as expected?}
    D -- No --> G[State change handling or event]
    D -- Yes --> E[Wait for next guard period]
    E --> A
    F --> H[EMCY 0x8130, error register, NMT reaction]
```

### Heartbeat vs Node Guarding

| Aspect | Heartbeat | Node Guarding |
| --- | --- | --- |
| Initiator | Producer sends autonomously | Master polls with RTR |
| Frames per node per cycle | 1 | 2 (RTR plus response) |
| Bus load | Lower | Roughly double for the same period |
| Consumers | Any number of nodes | One master per slave |
| Master supervision by slave | Via the slave's heartbeat consumer | Via life guarding (`0x100C` and `0x100D`) |
| Toggle bit | Not used (bit 7 = 0) | Used (alternates) |
| Boot-up message | Starts supervision | Sent once, then polling starts |
| Remote frames | Not needed | Required |
| CAN FD compatible | Yes | No (RTR is not available in CAN FD) |
| Multi-master suitability | Good | Poor |
| Configuration objects | `0x1016`, `0x1017` | `0x100C`, `0x100D` |

### Design Guidelines

- Prefer **heartbeat** for new designs. Use node guarding only for legacy devices that implement no heartbeat producer.
- Do not enable both mechanisms on the same node. If both are configured, a device with a non-zero producer heartbeat time uses heartbeat, but behavior may vary by device.
- Spread heartbeat phases across nodes (for example by staggering start-up) to avoid synchronized bursts.
- Set $T_{cons}$ using the tolerance formula above and verify it under worst-case bus load.
- Avoid very short periods. Heartbeats of 10–20 ms on a 125 kbit/s bus with many nodes can consume substantial bandwidth.
- Handle boot-up messages from consumers to detect unexpected resets.
- Define a clear reaction in `0x1029` and in the application, such as safe outputs on communication loss.
- Remember that heartbeat only proves that the node's CANopen communication stack is alive. It does not prove that the application logic or I/O is healthy. Supplement with application-level watchdogs and PDO timeout monitoring such as event timers and RPDO timeouts.
- Document timeout values per node in the system configuration (EDS or DCF files).

### Troubleshooting

| Symptom | Possible Cause |
| --- | --- |
| No heartbeat seen from a node | Producer time is 0 in `0x1017`; node is in a bus-off condition; wrong bit rate; the device uses node guarding instead |
| Spurious heartbeat events | $T_{cons}$ too close to $T_{prod}$; high bus load delaying low-priority `0x7xx` frames; timer granularity on the consumer |
| Toggle bit errors in node guarding | Master did not reset the expected toggle after the slave rebooted; lost response; two masters polling the same slave |
| Life guarding event on slave right after configuration | Guard time or life time factor set but the master does not poll that node |
| Node never starts monitoring | Consumer entry has Node-ID `0` or time `0`; no first heartbeat or boot-up received since the entry was configured |
| Unexpected `0x00` frames | The node resets repeatedly (power glitch, watchdog) |
| Frame on `0x7xx` with a different DLC | Non-CANopen traffic or a node-ID conflict |
| EMCY `0x8130` after bus-off recovery | Heartbeat or guarding supervision lost during the outage |

Useful checks:

```bash
candump -td can0,700:780      # delta timestamps to measure real heartbeat jitter
cansend can0 605#40.17.10.00.00.00.00.00   # SDO upload: read 0x1017:00 of Node 5
```

**Common Pitfalls**

- Treating node guarding RTR frames as ordinary data frames in filters, which breaks the polling.
- Using the wrong endianness for SDO index and data bytes.
- Configuring $T_{guard} \times N_{life}$ to a value shorter than the master's actual polling period.
- Forgetting that `0x1016` entries are 32-bit (Node-ID in bits 23–16), not simply the timeout.
- Duplicate Node-IDs on the network, which cause colliding `0x700 + Node-ID` frames and confusing supervision results.

**Conclusion**

Heartbeat and node guarding give CANopen networks a standardized way to detect failed, restarted or state-changed nodes. Heartbeat is a lightweight, one-frame, broadcast mechanism that supports multiple consumers and is compatible with CAN FD. Node guarding is a master-driven polling mechanism with toggle-bit validation and slave-side life guarding, at the cost of RTR frames and double the bus load. A correct design selects one mechanism per node, chooses timeouts based on period, jitter and tolerated losses, and defines deterministic reactions via EMCY, `0x1029` and the NMT master's restart policy.

**Related Topics**

- CANopen NMT State Machine and Network Management commands
- CANopen Emergency (EMCY) Objects and Error Register
- CANopen Object Dictionary and EDS/DCF Files
- CANopen SDO Expedited and Segmented Transfers
- CANopen PDO Mapping, Inhibit Time and Event Timers
- CAN Bus Arbitration, Bit Stuffing and Worst-Case Response Time Analysis
- CAN Error Handling: Error Counters, Error Passive and Bus-Off Recovery
- CANopen FD (CiA 1301) and Differences from Classical CANopen
- CANopen Safety (SRDO) and Functional Safety Supervision
- SocketCAN, `can-utils` and CANopen Stack Integration (CANopenNode, python-canopen)