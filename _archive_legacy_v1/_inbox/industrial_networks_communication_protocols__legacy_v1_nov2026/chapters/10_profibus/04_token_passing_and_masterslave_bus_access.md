## Token Passing and Master/Slave Bus Access

### Overview

PROFIBUS (IEC 61158 / IEC 61784 Communication Profile Family 3) is a fieldbus that uses **RS-485** (DP and FMS) or **MBP** (PA) as its physical medium. Its Layer 2 is the **Fieldbus Data Link (FDL)**, which implements the **Medium Access Control (MAC)**. This is the mechanism that decides which station may transmit on the shared, half-duplex bus at any moment.

PROFIBUS uses a **hybrid access method** that combines two techniques:

1. **Token passing** among *active stations* (masters). A token frame circulates in a logical ring, and only the token holder may initiate communication.
2. **Master/slave (polling)** between a token-holding master and its *passive stations* (slaves). Slaves never hold the token and transmit only in reply to a master's request.

This gives deterministic, bounded cycle times, supports several masters on one cable, and keeps slave implementations cheap, since a slave needs no token logic.

**Key Points**

- Only one station transmits at a time, so there are no collisions during normal operation.
- Token passing arbitrates between masters, and polling arbitrates between a master and its slaves.
- The token is passed in ascending address order and wraps from the highest master address to the lowest.
- The token holding time of each master is bounded by the **Target Rotation Time** $T_{TR}$.
- The logical ring is self-maintaining: masters can join and leave at runtime without a central coordinator.

### Comparison of Bus Access Methods

| Method | Arbitration | Determinism | Typical Use | Limitation |
| --- | --- | --- | --- | --- |
| CSMA/CD | Random back-off after collision | Poor | Office Ethernet (legacy half-duplex) | Unbounded latency under load |
| Pure master/slave polling | Single fixed master | High | Modbus RTU | No multi-master capability |
| Pure token passing | Token ring among all stations | High | Token Bus (IEEE 802.4) | Every station needs token logic |
| **PROFIBUS hybrid** | Token among masters, polling for slaves | High, bounded by $T_{TR}$ | PROFIBUS DP/FMS | Needs bus parameter engineering |

### Station Roles and Addressing

**Active stations (masters)** can initiate telegrams when they hold the token.

**Passive stations (slaves)** answer only when addressed and never initiate.

| Station Type | Role | Holds Token | Typical Device |
| --- | --- | --- | --- |
| DP Master Class 1 (DPM1) | Cyclic data exchange with its assigned slaves | Yes | PLC, DCS controller |
| DP Master Class 2 (DPM2) | Engineering, diagnostics, commissioning, occasional parameter access | Yes | Programming device, asset-management tool |
| DP Slave | Field I/O, drives, transmitters | No | Remote I/O, drive, valve terminal |

**Address space:**

| Address | Meaning |
| --- | --- |
| 0 – 125 | Usable station addresses |
| 126 | Commonly the default address of unconfigured slaves, used with `Set_Slave_Add` |
| 127 | Broadcast address (all stations) |

The **Highest Station Address (HSA)** is a bus parameter that must be identical in all masters. It limits the range of addresses that masters scan for new active stations. Set it to the highest *master* address. Slaves may have addresses above the HSA because they are polled directly and never join the ring.

**Physical constraints (RS-485, cable type A):**

| Baud Rate | Max Segment Length |
| --- | --- |
| 9.6 – 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 – 12 Mbit/s | 100 m |

A segment holds up to 32 stations, and repeaters extend this to 126 addresses.

### Hybrid Access Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="760" height="410" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Hybrid bus access: logical token ring among masters with master/slave polling (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Hybrid Bus Access: Token Ring Among Masters, Polling of Slaves (svg_diagram)</text>
<path d="M 620 120 C 620 52, 140 52, 140 120" fill="none" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrTok)" />
<text x="380" y="92" text-anchor="middle" font-size="12" fill="currentColor">token wraps from highest to lowest master address</text>
<rect x="80" y="120" width="120" height="56" rx="6" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="140" y="144" text-anchor="middle" fill="#111" font-weight="bold">Master A</text>
<text x="140" y="162" text-anchor="middle" fill="#111">Addr 2</text>
<rect x="320" y="120" width="120" height="56" rx="6" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="380" y="144" text-anchor="middle" fill="#111" font-weight="bold">Master B</text>
<text x="380" y="162" text-anchor="middle" fill="#111">Addr 5</text>
<rect x="560" y="120" width="120" height="56" rx="6" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="620" y="144" text-anchor="middle" fill="#111" font-weight="bold">Master C</text>
<text x="620" y="162" text-anchor="middle" fill="#111">Addr 8</text>
<line x1="200" y1="148" x2="318" y2="148" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrTok)" />
<text x="259" y="140" text-anchor="middle" font-size="12" fill="currentColor">token</text>
<line x1="440" y1="148" x2="558" y2="148" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrTok)" />
<text x="499" y="140" text-anchor="middle" font-size="12" fill="currentColor">token</text>
<line x1="140" y1="176" x2="140" y2="250" stroke="#666" stroke-width="2" />
<line x1="380" y1="176" x2="380" y2="250" stroke="#666" stroke-width="2" />
<line x1="620" y1="176" x2="620" y2="250" stroke="#666" stroke-width="2" />
<line x1="30" y1="250" x2="730" y2="250" stroke="#666" stroke-width="5" />
<text x="260" y="240" text-anchor="middle" font-size="12" fill="currentColor">Shared RS-485 bus (half-duplex)</text>
<text x="470" y="215" font-size="12" fill="currentColor">Active stations (masters) form the logical token ring</text>
<line x1="105" y1="300" x2="105" y2="250" stroke="#666" stroke-width="2" />
<line x1="245" y1="300" x2="245" y2="250" stroke="#666" stroke-width="2" />
<line x1="385" y1="300" x2="385" y2="250" stroke="#666" stroke-width="2" />
<line x1="525" y1="300" x2="525" y2="250" stroke="#666" stroke-width="2" />
<line x1="665" y1="300" x2="665" y2="250" stroke="#666" stroke-width="2" />
<rect x="50" y="300" width="110" height="44" rx="6" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="105" y="318" text-anchor="middle" fill="#111" font-weight="bold">Slave</text>
<text x="105" y="335" text-anchor="middle" fill="#111">Addr 10</text>
<rect x="190" y="300" width="110" height="44" rx="6" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="245" y="318" text-anchor="middle" fill="#111" font-weight="bold">Slave</text>
<text x="245" y="335" text-anchor="middle" fill="#111">Addr 11</text>
<rect x="330" y="300" width="110" height="44" rx="6" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="385" y="318" text-anchor="middle" fill="#111" font-weight="bold">Slave</text>
<text x="385" y="335" text-anchor="middle" fill="#111">Addr 12</text>
<rect x="470" y="300" width="110" height="44" rx="6" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="525" y="318" text-anchor="middle" fill="#111" font-weight="bold">Slave</text>
<text x="525" y="335" text-anchor="middle" fill="#111">Addr 13</text>
<rect x="610" y="300" width="110" height="44" rx="6" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="665" y="318" text-anchor="middle" fill="#111" font-weight="bold">Slave</text>
<text x="665" y="335" text-anchor="middle" fill="#111">Addr 14</text>
<text x="380" y="366" text-anchor="middle" font-size="12" fill="currentColor">Passive stations (slaves) transmit only in reply to a master request</text>
<line x1="60" y1="392" x2="90" y2="392" stroke="#c0392b" stroke-width="2.5" />
<text x="98" y="396" font-size="12" fill="currentColor">Token frame (masters only)</text>
<line x1="330" y1="392" x2="360" y2="392" stroke="#666" stroke-width="2.5" />
<text x="368" y="396" font-size="12" fill="currentColor">Physical connection / request-response traffic</text>
</svg>

### FDL Frame Formats and Access Signalling

Each PROFIBUS character is a UART character of **11 bits**: 1 start bit, 8 data bits, 1 even-parity bit and 1 stop bit. The bit time is $t_{BIT} = 1/f_{baud}$. All bus-access timing is expressed in multiples of $t_{BIT}$.

**Start delimiters and frame types:**

| Frame | Start Delimiter | Structure | Use |
| --- | --- | --- | --- |
| SD1 | `0x10` | SD1, DA, SA, FC, FCS, ED (6 characters) | Fixed length, no data (status requests, requests without data) |
| SD2 | `0x68` | SD2, LE, LEr, SD2, DA, SA, FC, [DSAP, SSAP], DU, FCS, ED | Variable length data (cyclic data, parameters) |
| SD3 | `0xA2` | SD3, DA, SA, FC, 8 data bytes, FCS, ED | Fixed length with 8 data bytes |
| SD4 | `0xDC` | SD4, DA, SA (3 characters) | **Token frame** |
| SC | `0xE5` | Single character | Short acknowledgement |

Field definitions:

- **DA / SA**: destination and source address. In frames that carry SAPs, bit 7 of DA and SA is set to indicate that DSAP/SSAP fields follow.
- **LE / LEr**: length of the net telegram (DA through DU) and its repetition for integrity.
- **FC**: function code (described below).
- **DU**: data unit.
- **FCS**: frame check sequence, the arithmetic sum modulo 256 of DA, SA, FC and DU (plus DSAP/SSAP if present).
- **ED**: end delimiter, `0x16`.

**Function code (FC) in a request frame:**

| Bit | Meaning |
| --- | --- |
| 7 | Reserved (0) |
| 6 | 1 = request |
| 5 | FCB (Frame Count Bit), toggled by the initiator for each new request |
| 4 | FCV (Frame Count Valid), 1 = FCB is evaluated |
| 3–0 | Function number |

The FCB/FCV mechanism lets a responder detect a **repeated** request (same FCB as the previous one). It then returns its stored response instead of processing the request twice.

**Common request function numbers:**

| Number | Service | Description |
| --- | --- | --- |
| 3 / 5 | SDA low / high | Send Data with Acknowledge (FMS) |
| 4 / 6 | SDN low / high | Send Data with No acknowledge (broadcast/multicast, DP `Global_Control`) |
| 9 | FDL Status Request | Used for gap maintenance and station discovery |
| 12 / 13 | SRD low / high | Send and Request Data with reply (DP master/slave cycle) |

**Response FC (bit 6 = 0):** bits 5–4 report the **station type**, and bits 3–0 carry the response code.

| Bits 5–4 | Station State |
| --- | --- |
| 00 | Slave |
| 01 | Master, not ready to enter the logical ring |
| 10 | Master, ready to enter the logical ring |
| 11 | Master, already in the logical ring |

| Code | Meaning |
| --- | --- |
| 0 | OK |
| 1 | UE, user error |
| 2 | RR, no resources |
| 3 | RS, service/SAP not activated |
| 8 | DL, data low (normal response with data) |
| 9 | NR, no response data available |
| 10 | DH, data high (response with data and diagnostic pending) |

Values are taken from the IEC 61158 Type 3 data link definition. Confirm them against the standard or the vendor's FDL documentation before implementing a protocol stack.

**Example: telegrams on the wire**

```text
Token frame, master 2 passes the token to master 5
DC 05 02

FDL Status Request, master 2 asks address 6
10 06 02 49 51 16
    DA SA FC FCS ED       FC = 0x49 (request, FCV=0, function 9)
                          FCS = 0x06 + 0x02 + 0x49 = 0x51

Data_Exchange request, master 2 -> slave 10, outputs 0x12 0x34
68 05 05 68 0A 02 7D 12 34 CF 16
   LE LEr   DA SA FC DU    FCS ED
   FC = 0x7D (request, FCB=1, FCV=1, SRD high)
   FCS = (0x0A+0x02+0x7D+0x12+0x34) mod 256 = 0xCF

Data_Exchange response, slave 10 -> master 2, inputs 0xAB 0xCD
68 05 05 68 02 0A 08 AB CD 8C 16
   FC = 0x08 (slave, response code DL)
   FCS = (0x02+0x0A+0x08+0xAB+0xCD) mod 256 = 0x8C
```

### Token Passing Mechanism

#### Logical Token Ring

The token is a short frame (SD4) addressed from the current holder to the next active station. The masters form a **logical ring** that is independent of physical topology. The token always travels in **ascending address order**, and the highest-address master passes it to the lowest.

Each master tracks three addresses:

| Abbreviation | Meaning |
| --- | --- |
| TS | This Station, the master's own address |
| NS | Next Station, the next active station in ascending order |
| PS | Previous Station, the active station that passes the token to TS |

Each master keeps two lists:

- **LAS (List of Active Stations)**: all masters known to be in the ring, built by observing token frames.
- **GAPL (GAP List)**: the status of every address between TS and NS (the *gap*), checked during gap maintenance.

#### Token Timing: $T_{TR}$, $T_{RR}$, $T_{TH}$

All masters share one configured **Target Rotation Time** $T_{TR}$ (in $t_{BIT}$). Each master measures the **Real Rotation Time** $T_{RR}$, the interval between two successive token arrivals. On token receipt it computes the **Token Holding Time**:

$$T_{TH} = T_{TR} - T_{RR}$$

The master then acts as follows:

1. **High-priority message cycles** (cyclic DP data exchange, urgent services) are always permitted. At least **one** high-priority cycle is executed per token visit, even if $T_{TH} \le 0$.
2. If $T_{TH} > 0$ remains after the high-priority cycles, the master executes **low-priority cycles** (acyclic services such as DPV1 read/write and diagnostics).
3. If time still remains, it performs **gap maintenance**.
4. When $T_{TH}$ expires, or no more work exists, it passes the token to NS.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 230" width="760" height="230" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Token rotation time budget per master (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Token Rotation Time Budget per Master (svg_diagram)</text>
<line x1="40" y1="62" x2="490" y2="62" stroke="#888" stroke-width="2" />
<line x1="40" y1="54" x2="40" y2="70" stroke="#888" stroke-width="2" />
<line x1="490" y1="54" x2="490" y2="70" stroke="#888" stroke-width="2" />
<text x="265" y="50" text-anchor="middle" font-size="12" fill="currentColor">T_TH = T_TR − T_RR (time this master may use)</text>
<rect x="40" y="75" width="230" height="56" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="155" y="98" text-anchor="middle" fill="#111" font-weight="bold">High-priority cycles</text>
<text x="155" y="116" text-anchor="middle" fill="#111" font-size="12">cyclic DP data exchange</text>
<rect x="270" y="75" width="110" height="56" fill="#d9f0c8" stroke="#4b8a2b" stroke-width="2" />
<text x="325" y="98" text-anchor="middle" fill="#111" font-weight="bold">Low-priority</text>
<text x="325" y="116" text-anchor="middle" fill="#111" font-size="12">acyclic services</text>
<rect x="380" y="75" width="70" height="56" fill="#fff0b3" stroke="#a68a00" stroke-width="2" />
<text x="415" y="98" text-anchor="middle" fill="#111" font-weight="bold">GAP</text>
<text x="415" y="116" text-anchor="middle" fill="#111" font-size="12">update</text>
<rect x="450" y="75" width="40" height="56" fill="#ffd9b3" stroke="#b5651d" stroke-width="2" />
<text x="470" y="98" text-anchor="middle" fill="#111" font-size="11">Token</text>
<text x="470" y="116" text-anchor="middle" fill="#111" font-size="11">pass</text>
<rect x="490" y="75" width="230" height="56" fill="#e0e0e0" stroke="#777" stroke-width="2" />
<text x="605" y="98" text-anchor="middle" fill="#111" font-weight="bold">Other masters</text>
<text x="605" y="116" text-anchor="middle" fill="#111" font-size="12">hold the token</text>
<line x1="40" y1="160" x2="720" y2="160" stroke="#888" stroke-width="2" />
<line x1="40" y1="152" x2="40" y2="168" stroke="#888" stroke-width="2" />
<line x1="720" y1="152" x2="720" y2="168" stroke="#888" stroke-width="2" />
<text x="380" y="184" text-anchor="middle" font-size="12" fill="currentColor">T_TR (target rotation time) — one full token rotation</text>
<text x="380" y="212" text-anchor="middle" font-size="11" fill="currentColor">Segments are illustrative and not to scale; unused T_TH shortens the real rotation T_RR</text>
</svg>

#### Idle and Reaction Times Used in Access Control

| Parameter | Meaning |
| --- | --- |
| $T_{SL}$ (slot time) | Maximum time an initiator waits for the *start* of a response or for bus activity after a token pass |
| $T_{SDR}$ (station delay of responder) | Time a responder takes to begin its reply, bounded by minimum $T_{SDR}$ and maximum $T_{SDR}$ |
| $T_{ID1}$ | Idle time after an acknowledgement/response before the initiator sends the next frame (at least 33 $t_{BIT}$) |
| $T_{ID2}$ | Idle time after an unacknowledged frame (e.g. SDN) before the next frame, at least maximum $T_{SDR}$ |
| $T_{QUI}$, $T_{SET}$ | Modulator quiet time and setup time, set by the configuration tool according to baud rate and repeaters |
| $T_{TO}$ | Token time-out for detecting a lost token |

A commonly cited design relationship for slot time is $T_{SL} \ge 2\,T_{TD} + 2\,T_{SM} + T_{ID1} + \max T_{SDR}$, where $T_{TD}$ is the transmission delay and $T_{SM}$ the safety margin. [Inference] This is a simplified form. Configuration tools calculate $T_{SL}$ from the cable, repeater and baud rate settings, and their results should be preferred.

### Ring Initialization and Maintenance

#### Master FDL State Machine

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Listen_Token : go online
    Listen_Token --> Active_Idle : same LAS seen in two token rotations
    Listen_Token --> Claim_Token : TTO expires with no bus activity
    Claim_Token --> Use_Token : LAS built, token claimed
    Active_Idle --> Use_Token : token frame addressed to TS received
    Active_Idle --> Claim_Token : TTO expires
    Active_Idle --> Listen_Token : duplicate address or token detected
    Use_Token --> Await_Data_Response : send SRD request
    Await_Data_Response --> Use_Token : response received or retries exhausted
    Use_Token --> Await_Status_Response : GAP update, FDL Status Request
    Await_Status_Response --> Use_Token : response or slot time expired
    Use_Token --> Pass_Token : T_TH used up or no more work
    Pass_Token --> Check_Token_Pass : token frame sent to NS
    Check_Token_Pass --> Active_Idle : bus activity seen within T_SL
    Check_Token_Pass --> Pass_Token : no activity, retry or next station
```

#### Startup and Token Claiming

1. **Listen_Token.** After power-up, a master listens to the bus and learns the LAS by observing token frames over two complete token rotations. If the two observed LAS are identical, it assumes the ring is stable and enters `Active_Idle`, waiting to be admitted.
2. **Token time-out.** If no bus activity is seen for $T_{TO}$, the master concludes that no token is circulating. The timeout depends on the master's own address $n$:

$$T_{TO} = 6 \cdot T_{SL} + 2 \cdot n \cdot T_{SL}$$

Because $T_{TO}$ grows with the address, the master with the **lowest address** times out first and claims the token. This avoids several masters starting the ring simultaneously.

3. **Claim_Token.** The claiming master sends token frames to itself. It then sends FDL Status Requests to every address from TS+1 up to the HSA and records the responding masters in its LAS. It then starts normal operation and passes the token to its NS.

#### Gap Maintenance (Dynamic Ring Extension)

When time remains in $T_{TH}$, a master checks whether a new master wants to join. It sends one **FDL Status Request** to an address in its gap (between TS and NS).

- The **GAP update factor** $G$ (1 to 100) sets the frequency: one gap address is checked every $G$-th token rotation.
- A response with station type "master ready to enter ring" (bits 5–4 = 10) makes the master insert that station into its LAS as the new NS and pass the token to it.
- Responses of "slave" or "not ready" cause the address to be recorded as passive and skipped.

An approximate upper bound for a joining time is:

$$T_{join} \approx G \cdot N_{gap} \cdot T_{RR}$$

where $N_{gap}$ is the number of addresses in the predecessor's gap. [Inference] This is a derived estimate and is not a figure from the standard.

#### Token Passing and Failure Handling

| Event | Detected By | Behavior |
| --- | --- | --- |
| NS accepts token | Bus activity within $T_{SL}$ after the token frame | Token considered passed; master enters `Active_Idle` |
| NS does not react | No activity within $T_{SL}$ | Token frame is repeated; if it still fails, NS is removed from the LAS and the next station is tried |
| Token lost | $T_{TO}$ expires | Lowest-address master claims the token and rebuilds the ring |
| Duplicate token | A frame from another station is received while holding the token | Master drops the token and returns to `Listen_Token` |
| Duplicate address | Frame received with SA equal to TS from another station | Master returns to `Listen_Token` and stays out of the ring |
| Master leaves | Predecessor's token pass fails | Predecessor removes it from the LAS; ring closes automatically |
| Master joins | Predecessor's gap update finds it | Predecessor inserts it into the LAS and passes the token to it |

### Master/Slave Access

#### The Message Cycle

When a master holds the token it conducts **message cycles** with slaves. A cycle consists of an **action frame** (request) from the master and a **reaction frame** (response) from the slave, separated by $T_{SDR}$.

DP primarily uses two services:

| Service | Reply | Used For |
| --- | --- | --- |
| **SRD** (Send and Request Data with reply) | Yes, response with data or a short acknowledgement | Cyclic Data_Exchange, parameterization, diagnostics, configuration check |
| **SDN** (Send Data with No acknowledge) | No | Broadcast and multicast control (`Global_Control`) |

In a **Data_Exchange** cycle, the SRD request carries the master's output data. The slave's response carries its input data, so one cycle transfers both directions.

#### Slave Reply Behavior

- The slave starts its response after at least minimum $T_{SDR}$ (11 $t_{BIT}$) and no later than maximum $T_{SDR}$.
- If the slave has pending diagnostics, it answers with the **DH** (data high) code instead of **DL**. The master then follows with a `Slave_Diag` request.
- If the master does not see a response within $T_{SL}$, it repeats the request up to **Max_Retry_Limit** times. If all retries fail, it flags the slave as failed (diagnostic "no response") and periodically tries to reconnect.
- The slave runs a **response monitoring watchdog**, parameterized in `Set_Prm`. If it receives no valid telegram from its master within the watchdog time, it moves its outputs to a safe state. Watchdog time is the product of two factors and a 10 ms base.

#### DP Slave Startup Sequence

A DPM1 brings each slave into cyclic operation through the following SRD-based services, each addressed to a dedicated slave SAP:

| Step | Service | Slave DSAP | Purpose |
| --- | --- | --- | --- |
| 1 | `Slave_Diag` | 60 | Read slave status, check that it is present and needs parameters |
| 2 | `Set_Prm` | 61 | Send parameters (watchdog, ident number, lock/unlock, sync/freeze support) |
| 3 | `Chk_Cfg` | 62 | Send expected I/O configuration for verification |
| 4 | `Slave_Diag` | 60 | Confirm the slave accepted parameters and configuration |
| 5 | `Data_Exchange` | default SAP | Cyclic I/O exchange |

Other slave SAPs include `Global_Control` (58), `Get_Cfg` (59), `Rd_Inp` (56), `Rd_Outp` (57) and `Set_Slave_Add` (55). Slave-side states progress through *Wait_Prm*, *Wait_Cfg* and *Data_Exchange*. The exact implementation depends on the slave ASIC (e.g. SPC3, VPC3+) and its firmware.

#### Broadcast Control with SDN

`Global_Control` is sent as an unacknowledged SDN telegram to address 127 (or a group). Its command byte uses these bit values:

| Command | Bit Value | Effect |
| --- | --- | --- |
| `Clear_Data` | `0x02` | Slaves clear output data (fail-safe values) |
| `Unfreeze` | `0x04` | Cancels freeze |
| `Freeze` | `0x08` | Slaves latch current inputs until the next Freeze command |
| `Unsync` | `0x10` | Cancels sync |
| `Sync` | `0x20` | Slaves apply previously received outputs simultaneously |

A second byte, `Group_Select`, selects which groups of slaves react.

#### Master Class 1 and Class 2 Access Rights

- Each slave is **parameterized and owned by exactly one DPM1**. Only that master can write its outputs.
- Other masters can still **read** inputs and outputs of that slave (`Rd_Inp`, `Rd_Outp`) and read diagnostics.
- A DPM2 (engineering tool) acquires the token like any other master. It uses low-priority cycles for diagnostics and commissioning. It increases the token rotation time while connected, so $T_{TR}$ must have headroom for it.

#### Sequence of One Token Visit

```mermaid
sequenceDiagram
    participant M1 as Master 1 (addr 2)
    participant S10 as Slave 10
    participant S11 as Slave 11
    participant M2 as Master 2 (addr 5)
    participant S20 as Slave 20
    Note over M1: Token received, T_TH = T_TR - T_RR
    M1->>S10: SRD request (outputs)
    S10-->>M1: Response (inputs, DL)
    M1->>S11: SRD request (outputs)
    S11-->>M1: Response (inputs, DL)
    Note over M1: Time remaining, GAP update
    M1->>M2: FDL Status Request to address 3 (gap), no reply
    M1->>M2: Token frame (DC 05 02)
    Note over M2: Token received
    M2->>S20: SRD request (outputs)
    S20-->>M2: Response (inputs, DL)
    M2->>M1: Token frame (DC 02 05)
```

### Bus Parameters and Timing

#### Typical Bus Parameter Defaults

Values are in $t_{BIT}$ and are typical DP defaults. The authoritative maximum $T_{SDR}$ comes from the slave's GSD file, and the configuration tool derives bus parameters from all devices on the network.

| Baud Rate | Min $T_{SDR}$ | Max $T_{SDR}$ | $T_{SL}$ |
| --- | --- | --- | --- |
| 9.6 kbit/s | 11 | 60 | 100 |
| 19.2 kbit/s | 11 | 60 | 100 |
| 45.45 kbit/s | 11 | 400 | 640 |
| 93.75 kbit/s | 11 | 60 | 100 |
| 187.5 kbit/s | 11 | 60 | 100 |
| 500 kbit/s | 11 | 100 | 200 |
| 1.5 Mbit/s | 11 | 150 | 300 |
| 3 Mbit/s | 11 | 250 | 400 |
| 6 Mbit/s | 11 | 450 | 600 |
| 12 Mbit/s | 11 | 800 | 1000 |

#### Other Key Parameters

| Parameter | Description |
| --- | --- |
| Baud rate | One rate for the entire segment network |
| HSA | Highest station address scanned during gap maintenance, identical in all masters |
| $T_{TR}$ | Target rotation time in $t_{BIT}$ |
| $G$ | GAP update factor |
| Max_Retry_Limit | Number of request repetitions before a station is declared failed |
| Min_Slave_Interval | Minimum time between two cycles to the same slave; GSD value in units of 100 µs |

#### Cycle Time Calculation

The time of one SRD message cycle with a slave, in $t_{BIT}$, is:

$$T_{cycle,slave} = T_{ID1} + 11 \cdot N_{req} + T_{SDR} + 11 \cdot N_{resp}$$

Here $N_{req}$ and $N_{resp}$ are the character counts of the request and the response. For an SD2 frame carrying $d$ data bytes, $N = 9 + d$. A token frame takes $T_{ID1} + 3 \cdot 11$ $t_{BIT}$.

**Example:** at 1.5 Mbit/s, $t_{BIT} = 0.667\ \mu s$. A Data_Exchange with 2 output bytes and 2 input bytes uses SD2 frames of 11 characters, or 121 bits. With $T_{ID1} = 37$ and $T_{SDR} = 11$ (best case):

$$T_{cycle,slave} = 37 + 121 + 11 + 121 = 290\ t_{BIT} \approx 193\ \mu s$$

At 12 Mbit/s the same cycle takes about 24 µs in an ideal case, though real slaves often need a larger $T_{SDR}$.

For a system with $M$ masters, the minimum token rotation time is approximately:

$$T_{RR,min} \approx \sum_{k=1}^{M} \left( \sum_{j} T_{cycle,slave,k,j} + T_{token} \right)$$

$T_{TR}$ must exceed this sum with a reserve for acyclic traffic, gap maintenance and retries. If $T_{TR}$ is too small, low-priority traffic and gap updates are starved, although high-priority cycles are still serviced.

**Example: rotation time estimate script**

```python
import math

BITS_PER_CHAR = 11
TOKEN_CHARS = 3

def chars(du_len):
    """Characters in an SD1 (no data) or SD2 telegram with du_len data bytes."""
    return 6 if du_len == 0 else 9 + du_len

def slave_cycle_bits(out_len, in_len, tid1=37, tsdr=11):
    request = chars(out_len) * BITS_PER_CHAR
    response = (1 if in_len == 0 else chars(in_len)) * BITS_PER_CHAR
    return tid1 + request + tsdr + response

def token_bits(tid1=37):
    return tid1 + TOKEN_CHARS * BITS_PER_CHAR

def rotation_report(masters, baud, reserve=0.25):
    tbit_ms = 1000.0 / baud
    total = 0
    for name, slaves in masters.items():
        bits = sum(slave_cycle_bits(o, i) for o, i in slaves)
        total += bits
        print(f"Master {name}: {bits:5d} tBIT = {bits * tbit_ms:6.3f} ms")
    tok = token_bits() * len(masters)
    total += tok
    print(f"Token frames: {tok:5d} tBIT = {tok * tbit_ms:6.3f} ms")
    print(f"Minimum rotation: {total:5d} tBIT = {total * tbit_ms:6.3f} ms")
    ttr = math.ceil(total * (1 + reserve))
    print(f"Suggested T_TR (+{reserve:.0%}): {ttr} tBIT = {ttr * tbit_ms:.3f} ms")

masters = {
    "A": [(4, 4)] * 20,   # PLC 1: 20 slaves, 4 bytes in / 4 bytes out
    "B": [(2, 2)] * 8,    # PLC 2: 8 slaves, 2 bytes in / 2 bytes out
}
rotation_report(masters, baud=1_500_000)
```

**Output**

```text
Master A:  6680 tBIT =  4.453 ms
Master B:  2320 tBIT =  1.547 ms
Token frames:   140 tBIT =  0.093 ms
Minimum rotation:  9140 tBIT =  6.093 ms
Suggested T_TR (+25%): 11425 tBIT = 7.617 ms
```

The model is idealized. It assumes minimum $T_{SDR}$, no retries and no acyclic traffic. Real figures vary with slave response times, repeater delays and the master's own processing.

### Practical Configuration Guidance

1. **Choose the baud rate** from cable length, device support and required update time. Every device on the network must support it.
2. **Assign unique addresses.** Give masters the lowest addresses, with no gaps if possible, because gaps increase gap maintenance work.
3. **Set the HSA** to the highest master address.
4. **Let the engineering tool compute $T_{TR}$** from the GSD files, then add headroom for acyclic traffic such as DPV1 services, diagnostics and DPM2 tools.
5. **Check Min_Slave_Interval** values from the GSD files. A slave that is polled faster than its minimum interval may miss cycles or report errors.
6. **Use identical bus parameters in all masters.** Mismatched $T_{TR}$, HSA or $T_{SL}$ values can cause erratic ring behavior.
7. **Terminate both ends** of every segment and power the terminators.

In Siemens engineering tools these parameters appear under the DP network properties, with bus profile "DP" and fields for transmission rate, HSA and $T_{TR}$. Names and defaults vary by vendor and tool version.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Masters cannot form a ring | Duplicate addresses, different baud rates or mismatched bus parameters | Compare HSA, $T_{TR}$, baud rate and addresses across masters |
| Late-added master is never admitted | Master address above HSA, or $T_{TR}$ too small to allow gap updates | Raise HSA to cover the master; increase $T_{TR}$; check $G$ |
| Intermittent token losses | Missing or double termination, reflections, EMC problems | Measure signal quality and termination with a bus analyzer |
| Slaves drop out sporadically | Retry limit reached due to noise; $T_{SL}$ too small | Review diagnostics counters and retry statistics |
| Acyclic services very slow | $T_{TR}$ too tight, leaving little $T_{TH}$ | Increase $T_{TR}$ and review slave count and data volume |
| Long update times after adding a DPM2 | Engineering tool uses low-priority token time | Increase $T_{TR}$ or disconnect the tool during production |

**Conclusion**

PROFIBUS bus access combines two layers of arbitration. The token ring decides which master may transmit, and the master/slave polling cycle decides which slave replies. The ring is maintained dynamically through the LAS, the GAP list and gap updates, and it recovers from token loss through address-dependent time-outs. Bus performance depends on correctly engineered parameters ($T_{TR}$, $T_{SL}$, HSA, $G$, retry limit). Cycle-time estimates should be built from frame lengths and $T_{SDR}$ values, and then verified with a bus analyzer on the real installation.

**Related Topics**

- PROFIBUS FDL services and Service Access Points (SAPs)
- PROFIBUS DP-V0, DP-V1 (acyclic services) and DP-V2 (isochronous mode, slave-to-slave communication)
- PROFIBUS FMS multi-master communication (SDA, SRD, CSRD)
- PROFIBUS PA, MBP physical layer and segment coupler/DP-PA link behavior
- RS-485 physical layer, termination, grounding and repeaters
- GSD files and device parameterization
- Bus analyzers and protocol diagnostics for PROFIBUS
- Troubleshooting retries, token loss and station failure
- Comparison with other bus access methods (Modbus polling, CAN arbitration, Ethernet-based fieldbuses)