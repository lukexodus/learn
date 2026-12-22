## Address Assignment and Slave State Machine

### Overview

PROFIBUS DP (IEC 61158 / IEC 61784 Communication Profile Family 3) is a fieldbus with a **master/slave** structure. DP Master Class 1 (DPM1, typically a PLC) exchanges cyclic data with its slaves. DP Master Class 2 (DPM2, an engineering or diagnostic tool) handles commissioning and diagnostics. Slaves (remote I/O, drives, transmitters) never initiate communication and answer only when addressed by a master.

Two mechanisms determine whether a slave can take part in cyclic communication:

1. **Address assignment.** Every station needs a unique address. The Layer 2 (Fieldbus Data Link, FDL) uses it to select the destination and identify the source of each telegram.
2. **The slave state machine.** A DP slave follows a fixed startup sequence of parameterization, configuration check and data exchange. It enters cyclic operation only after both checks succeed, and it falls back to a safe state when communication is lost.

**Key Points**

- Valid station addresses are 0 to 125. Address 126 is the default address of an unconfigured slave, and address 127 is the broadcast address.
- A slave's address is set by hardware switches or by the `Set_Slave_Add` service, which a Class 2 master sends to a slave in the *Wait_Prm* state.
- The standard DP slave state machine has four main states: *Power_On/Baud_Search*, *Wait_Prm*, *Wait_Cfg* and *Data_Exchange*.
- Transitions are driven by the master's `Set_Prm` and `Chk_Cfg` telegrams and by the slave's watchdog. Faults are reported through the diagnostic bits returned by `Slave_Diag`.
- A slave is **locked** to the master that parameterized it. Only that master can write its outputs, while other masters may read its inputs, outputs and diagnostics.

### PROFIBUS Address Space

The FDL addresses (DA = destination, SA = source) use 7 bits. In frames that carry Service Access Points (SAPs), bit 7 of DA and SA is set to indicate that the DSAP/SSAP fields follow. A telegram sent to slave 10 with SAP fields therefore carries `0x8A` in its DA field.

| Address | Meaning |
| --- | --- |
| 0 – 125 | Usable station addresses for masters and slaves |
| 126 | Default address of slaves with a software-settable address (reached by `Set_Slave_Add`) |
| 127 | Broadcast address, used for example by `Global_Control` (SDN, no response) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260" width="760" height="260" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>PROFIBUS address space and conventional usage (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">PROFIBUS Address Space and Conventional Usage (svg_diagram)</text>
<line x1="40" y1="58" x2="560" y2="58" stroke="#2b5cab" stroke-width="2.5" />
<line x1="40" y1="52" x2="40" y2="64" stroke="#2b5cab" stroke-width="2.5" />
<line x1="560" y1="52" x2="560" y2="64" stroke="#2b5cab" stroke-width="2.5" />
<text x="300" y="48" text-anchor="middle" font-size="12" fill="currentColor">usable station addresses 0 – 125 (unique within the network)</text>
<rect x="40" y="70" width="130" height="60" fill="#cfe3ff" stroke="#2b5cab" stroke-width="2" />
<text x="105" y="94" text-anchor="middle" fill="#111" font-weight="bold">0 – 2</text>
<text x="105" y="114" text-anchor="middle" fill="#111" font-size="12">masters, tools</text>
<rect x="170" y="70" width="390" height="60" fill="#e6f4d9" stroke="#4b8a2b" stroke-width="2" />
<text x="365" y="94" text-anchor="middle" fill="#111" font-weight="bold">3 – 125</text>
<text x="365" y="114" text-anchor="middle" fill="#111" font-size="12">slaves (further masters if required)</text>
<rect x="560" y="70" width="80" height="60" fill="#ffd9b3" stroke="#b5651d" stroke-width="2" />
<text x="600" y="94" text-anchor="middle" fill="#111" font-weight="bold">126</text>
<text x="600" y="114" text-anchor="middle" fill="#111" font-size="12">default</text>
<rect x="640" y="70" width="80" height="60" fill="#e0e0e0" stroke="#777" stroke-width="2" />
<text x="680" y="94" text-anchor="middle" fill="#111" font-weight="bold">127</text>
<text x="680" y="114" text-anchor="middle" fill="#111" font-size="12">broadcast</text>
<line x1="170" y1="130" x2="170" y2="166" stroke="#c0392b" stroke-width="2" stroke-dasharray="4,3" />
<text x="170" y="182" text-anchor="middle" font-size="12" fill="currentColor">HSA: set to the highest master address</text>
<text x="380" y="208" text-anchor="middle" font-size="12" fill="currentColor">Slaves may use addresses above the HSA. The HSA only limits the scan for new masters.</text>
<text x="380" y="228" text-anchor="middle" font-size="12" fill="currentColor">Address 126 is used to commission a new slave. Address 127 is never assigned to a station.</text>
<text x="380" y="248" text-anchor="middle" font-size="11" fill="currentColor">Segment widths are illustrative and not proportional to the number of addresses.</text>
</svg>

**Network size limits (RS-485):** a segment holds up to 32 stations, and repeaters extend the network to a total of 126 addresses. Repeaters count as stations in the load of the segments they connect, but they do not consume a PROFIBUS address.

### Address Planning

#### Conventions

The following layout is a widespread convention, not a requirement of the standard. Tools and vendors differ.

| Address | Typical Use |
| --- | --- |
| 0 | Programming device or engineering tool (Class 2 master) |
| 1 | Operator panel or HMI that acts as a master |
| 2 | First PLC or DP Master Class 1 |
| 3 – 125 | DP slaves |
| 126 | Kept free for commissioning new slaves |
| 127 | Reserved for broadcast |

#### Rules

1. **Unique addresses.** Two stations with the same address cause collisions. If both are slaves, their replies overlap and the master sees corrupted frames or timeouts. If both are masters, the ring is disturbed (see Troubleshooting).
2. **Masters low and contiguous.** Masters scan the "gap" between their own address and the next active station during ring maintenance. Placing masters at the lowest addresses without holes keeps this overhead small.
3. **Set the HSA** (Highest Station Address) to the highest master address, identically in all masters.
4. **Leave room.** Reserve address ranges for expansion, for example one block per production line or cabinet, so that new devices do not force renumbering.
5. **Keep address 126 free** so that a newly installed slave can be commissioned without a conflict.
6. **Document the plan** and label devices physically with their addresses.

### Methods of Setting the Station Address

| Method | Description | Remarks |
| --- | --- | --- |
| Hardware switches | DIP switches (7-bit binary) or two decimal rotary/thumbwheel switches (tens and ones) | Simple and visible. Many devices read the switches only at power-up, so a change requires a restart [Inference: vendor-specific]. |
| `Set_Slave_Add` | A Class 2 master or engineering tool writes the address over the bus | Requires slave support, signalled by `Set_Slave_Add_supp` in the GSD file. |
| Local display or keypad | Common on field instruments, including many PA transmitters | Vendor-specific menu. |
| Device-description tools | A configuration tool using the device's description (for example an FDT/DTM or EDD) calls the address service | Often wraps `Set_Slave_Add`. |

Some devices ship with address 126 and no switches, while others have a fixed factory address (for example 125 or 126) that must be changed during commissioning. With PA field devices connected through a *segment coupler*, the PA devices share the DP address space, so each needs a unique address in the same plan.

### The `Set_Slave_Add` Service

`Set_Slave_Add` assigns a new address to a slave over the bus. Its main properties are:

- **Service access point:** the slave's DSAP 55.
- **Requested by:** normally a Class 2 master (engineering tool). A Class 1 master may also send it.
- **Telegram type:** an SRD request. A successful request is answered with a short acknowledgement (`0xE5`) from the slave, sent from its *old* address.
- **Accepted only in the Wait_Prm state.** A slave that is locked to a Class 1 master or running cyclic data exchange rejects the request.
- **Persistence:** the slave stores the new address in non-volatile memory, so it survives power cycles.

**Data unit (DU) of the request:**

| Octet | Field | Description |
| --- | --- | --- |
| 1 | New_Slave_Address | New station address (normally 1 to 125) |
| 2 – 3 | Ident_Number | 16-bit ident number of the slave type (high byte first). The slave compares it with its own and rejects a mismatch. |
| 4 | No_Add_Chg | `0x00` = address may be changed again. Non-zero = **address locked** against further `Set_Slave_Add` requests. |
| 5 … | Rsv_Usr_Data | Optional user data for vendor-specific purposes |

The slave also rejects the request if it does not implement `Set_Slave_Add` or if a previous request set `No_Add_Chg`. A locked address can then usually be changed only by hardware switches or a vendor-specific reset procedure [Inference: details differ between devices].

```mermaid
flowchart TD
    A["New slave powers up at address 126 or factory default"] --> B{"Hardware address switches set?"}
    B -- "yes" --> C["Slave uses the switch address, software change not accepted - vendor-specific"]
    B -- "no" --> D["Connect device with Class 2 master or engineering tool, one device at a time at 126"]
    D --> E["Read Slave_Diag at the current address"]
    E --> F{"Set_Slave_Add supported and address not locked?"}
    F -- "no" --> G["Set address locally, reset or replace the device"]
    F -- "yes" --> H["Send Set_Slave_Add with new address and Ident_Number"]
    H --> I{"Ident_Number matches and slave in Wait_Prm?"}
    I -- "no" --> J["Request rejected, address unchanged"]
    I -- "yes" --> K["Slave stores address in non-volatile memory"]
    K --> L["Verify with Slave_Diag at the new address"]
    L --> M["Label device and update the address plan"]
```

**Example: building a `Set_Slave_Add` telegram**

The script builds an SD2 telegram that moves a slave from address 126 to address 10. The requesting master is at address 0 and the ident number is 0x1234. The frame check sequence (FCS) is the arithmetic sum, modulo 256, of DA, SA, FC, DSAP, SSAP and the data unit. The FC value `0x7D` encodes a request with FCB=1, FCV=1 and function SRD high. The SSAP value `62` is illustrative [Inference: the source SAP depends on the master implementation].

```python
SD2, ED = 0x68, 0x16

def fcs(data):
    return sum(data) & 0xFF

def sd2_with_sap(da, sa, fc, dsap, ssap, du):
    body = [da | 0x80, sa | 0x80, fc, dsap, ssap] + list(du)
    le = len(body)
    return bytes([SD2, le, le, SD2] + body + [fcs(body), ED])

def set_slave_add(current, master, new_addr, ident, lock=False, user=b""):
    du = bytes([new_addr, ident >> 8, ident & 0xFF, 0xFF if lock else 0x00]) + user
    return sd2_with_sap(current, master, 0x7D, 55, 62, du)

def hexs(b):
    return " ".join(f"{x:02X}" for x in b)

print("Set_Slave_Add:", hexs(set_slave_add(126, 0, 10, 0x1234)))
```

**Output**

```text
Set_Slave_Add: 68 09 09 68 FE 80 7D 37 3E 0A 12 34 00 C0 16
```

Decoded: `FE` is DA = 126 with the SAP bit set, `80` is SA = 0 with the SAP bit set, `37` is DSAP 55, `3E` is SSAP 62, and `0A 12 34 00` is the new address 10, ident number 0x1234 and `No_Add_Chg` = 0. The slave answers with the single character `E5`.

### DP Slave Services

A DP slave exposes its functions through dedicated SAPs.

| Service | DSAP | Purpose | Response |
| --- | --- | --- | --- |
| Data_Exchange | default (no SAP) | Cyclic outputs from master, inputs from slave | Input data (DL) or DH if diagnostics pending |
| Set_Slave_Add | 55 | Assign a new station address | Short acknowledgement |
| Rd_Inp | 56 | Read the slave's input data | Input data |
| Rd_Outp | 57 | Read the slave's output data | Output data |
| Global_Control | 58 | Broadcast or multicast control (SDN, no reply) | none |
| Get_Cfg | 59 | Read the slave's actual I/O configuration | Configuration bytes |
| Slave_Diag | 60 | Read the diagnostic data | Diagnostic telegram |
| Set_Prm | 61 | Transfer parameters | Short acknowledgement |
| Chk_Cfg | 62 | Transfer the expected I/O configuration | Short acknowledgement |

### The Slave State Machine

#### States

| State | Meaning |
| --- | --- |
| Power_On / Baud_Search | The slave initializes. Many slaves then detect the bus baud rate automatically and wait for a valid telegram. |
| **Wait_Prm** | The slave waits for parameters. It answers `Slave_Diag`, accepts `Set_Prm` and `Set_Slave_Add`, and reports that it needs parameterization. |
| **Wait_Cfg** | Parameters were accepted. The slave waits for `Chk_Cfg` and compares the expected configuration with its own. |
| **Data_Exchange** | Parameters and configuration were accepted. The slave exchanges cyclic I/O data with its owner master. |

```mermaid
stateDiagram-v2
    [*] --> Power_On
    Power_On --> Baud_Search : reset complete
    Baud_Search --> Wait_Prm : valid frame at detected baud rate
    Wait_Prm --> Wait_Prm : Set_Slave_Add accepted and new address stored
    Wait_Prm --> Wait_Prm : Set_Prm rejected and Prm_Fault set
    Wait_Prm --> Wait_Cfg : Set_Prm accepted
    Wait_Cfg --> Wait_Cfg : new Set_Prm accepted
    Wait_Cfg --> Wait_Cfg : Chk_Cfg rejected and Cfg_Fault set
    Wait_Cfg --> Data_Exchange : Chk_Cfg accepted
    Data_Exchange --> Data_Exchange : cyclic Data_Exchange and Global_Control
    Data_Exchange --> Wait_Prm : watchdog expired
    Data_Exchange --> Wait_Prm : re-parameterization by owner master
    Data_Exchange --> Baud_Search : no bus activity for baud control time
```

Exact transitions, especially the reaction to a new `Set_Prm` or `Chk_Cfg` during data exchange and the baud-rate supervision, are implementation-specific and depend on the slave's protocol controller and firmware.

#### Services Accepted per State

| Service | Wait_Prm | Wait_Cfg | Data_Exchange |
| --- | --- | --- | --- |
| Slave_Diag | yes | yes | yes |
| Set_Prm | yes | yes | owner master only, may force re-parameterization |
| Chk_Cfg | rejected | yes | owner master only, a different configuration causes a configuration fault |
| Set_Slave_Add | yes | no | no |
| Get_Cfg | typically yes | yes | yes |
| Rd_Inp / Rd_Outp | typically no | typically no | yes, from any master |
| Data_Exchange | not served | not served | yes, owner master only |
| Global_Control | not evaluated | not evaluated | yes |

The table shows typical behavior. Confirm details in the datasheet of the slave's protocol controller and in the device documentation.

#### Startup Sequence Seen on the Bus

```mermaid
sequenceDiagram
    participant M as DP Master Class 1
    participant S as DP Slave
    M->>S: Slave_Diag request, DSAP 60
    S-->>M: Diagnostics with Station_Not_Ready and Prm_Req set
    M->>S: Set_Prm, DSAP 61, with Lock_Req, watchdog, Ident_Number and options
    S-->>M: Short acknowledgement 0xE5
    M->>S: Chk_Cfg, DSAP 62, with expected I/O configuration
    S-->>M: Short acknowledgement 0xE5
    M->>S: Slave_Diag request, DSAP 60
    S-->>M: Diagnostics with Prm_Req, Prm_Fault, Cfg_Fault and Station_Not_Ready clear
    loop every token visit
        M->>S: Data_Exchange with output data
        S-->>M: input data (DL) or diagnostics pending (DH)
    end
```

#### Typical Diagnostic Bits per State

The slave reports its state through the `Slave_Diag` telegram. The following values are typical [Inference: exact bit behavior depends on the slave controller].

| State | Station_Not_Ready | Prm_Req | Prm_Fault | Cfg_Fault |
| --- | --- | --- | --- | --- |
| Wait_Prm | 1 | 1 | 0 (1 after a rejected `Set_Prm`) | 0 |
| Wait_Cfg | 1 | 0 | 0 | 0 (1 after a rejected `Chk_Cfg`) |
| Data_Exchange | 0 | 0 | 0 | 0 |

### Parameterization (`Set_Prm`)

`Set_Prm` carries at least seven octets and may be followed by user parameter data.

| Octet | Field | Content |
| --- | --- | --- |
| 1 | Station_Status | Bit 7 Lock_Req, bit 6 Unlock_Req, bit 5 Sync_Req, bit 4 Freeze_Req, bit 3 WD_On, bits 2–0 reserved |
| 2 | WD_Fact_1 | Watchdog factor 1 (1–255) |
| 3 | WD_Fact_2 | Watchdog factor 2 (1–255) |
| 4 | Min_Tsdr | Minimum station delay in $t_{BIT}$ (0 = unchanged) |
| 5 – 6 | Ident_Number | 16-bit ident number of the device type |
| 7 | Group_Ident | Group membership for Global_Control (one bit per group) |
| 8 … | User_Prm_Data | Device-specific parameters. In DP-V1, octets 8 to 10 hold the DPV1 status bytes. |

The slave rejects the telegram, and reports a parameter fault, if the Ident_Number differs from its own, the telegram length is wrong, or a requested function (such as Sync or Freeze) is not supported.

**Locking.** With `Lock_Req` = 1 and `Unlock_Req` = 0, the slave binds itself to the sending master and stores that master's address. It then rejects `Set_Prm`, `Chk_Cfg` and `Data_Exchange` from any other master until it is released. With `Lock_Req` = 0 and `Unlock_Req` = 1, the slave is released. Other combinations are not normally used.

**Watchdog.** The response-monitoring watchdog time is:

$$T_{WD} = t_{base} \cdot F_1 \cdot F_2$$

with $t_{base} = 10\ \text{ms}$, and $F_1$, $F_2$ the two factors, each from 1 to 255. The maximum is therefore about 650 s. DP-V1 allows a 1 ms time base through a bit in the DPV1 status octet [Unverified: confirm the bit position in the DPV1 specification].

**Example: decoding a `Set_Prm` data unit and configuration bytes**

```python
def hexs(b):
    return " ".join(f"{x:02X}" for x in b)

def decode_set_prm(du):
    st, wd1, wd2, tsdr, id_hi, id_lo, grp = du[:7]
    print(f"Station_Status : 0x{st:02X}")
    for name, mask in [("Lock_Req", 0x80), ("Unlock_Req", 0x40), ("Sync_Req", 0x20),
                       ("Freeze_Req", 0x10), ("WD_On", 0x08)]:
        print(f"  {name:<11}: {1 if st & mask else 0}")
    if st & 0x08:
        print(f"Watchdog       : {wd1} x {wd2} x 10 ms = {10 * wd1 * wd2} ms")
    else:
        print("Watchdog       : disabled")
    print(f"Min_Tsdr       : {tsdr}" + (" (unchanged)" if tsdr == 0 else " tBIT"))
    print(f"Ident_Number   : 0x{(id_hi \<\< 8) | id_lo:04X}")
    print(f"Group_Ident    : 0x{grp:02X}")
    print(f"User_Prm_Data  : {hexs(du[7:])}")

decode_set_prm(bytes([0xB8, 10, 10, 0x00, 0x12, 0x34, 0x00, 0x00, 0x01]))
```

**Output**

```text
Station_Status : 0xB8
  Lock_Req   : 1
  Unlock_Req : 0
  Sync_Req   : 1
  Freeze_Req : 1
  WD_On      : 1
Watchdog       : 10 x 10 x 10 ms = 1000 ms
Min_Tsdr       : 0 (unchanged)
Ident_Number   : 0x1234
Group_Ident    : 0x00
User_Prm_Data  : 00 01
```

### Configuration Check (`Chk_Cfg`)

`Chk_Cfg` sends the expected I/O layout as a list of **configuration identifier bytes** (usually derived from the GSD file modules). The slave compares them with its actual configuration. A match moves it to *Data_Exchange*, and a mismatch sets a configuration fault and keeps it in *Wait_Cfg*.

**General identifier byte format:**

| Bits | Meaning |
| --- | --- |
| 7 | Consistency: 0 = per byte or word, 1 = over the whole length |
| 6 | Length unit: 0 = bytes, 1 = words |
| 5 – 4 | Direction: 00 = special format, 01 = input, 10 = output, 11 = input and output |
| 3 – 0 | Length minus 1 (1 to 16 units) |

**Example: decoding configuration bytes**

```python
def decode_cfg(b):
    kind = {0: "special format", 1: "input", 2: "output", 3: "input/output"}[(b \>\> 4) & 3]
    if (b >> 4) & 3 == 0:
        return f"0x{b:02X}: {kind}"
    unit = "word" if b & 0x40 else "byte"
    n = (b & 0x0F) + 1
    cons = "whole length" if b & 0x80 else "per unit"
    return f"0x{b:02X}: {kind}, {n} {unit}(s), consistency {cons}"

for c in (0x13, 0x23, 0xB1, 0x70):
    print(decode_cfg(c))
```

**Output**

```text
0x13: input, 4 byte(s), consistency per unit
0x23: output, 4 byte(s), consistency per unit
0xB1: input/output, 2 byte(s), consistency whole length
0x70: input/output, 1 word(s), consistency per unit
```

The special format (direction bits 00) carries manufacturer-specific data and variable lengths, and is not decoded here.

### Diagnostics (`Slave_Diag`)

The slave answers `Slave_Diag` with six standard octets, optionally followed by extended diagnostics.

**Station_Status_1 (octet 1)**

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | Diag.Station_Non_Existent | Set by the master when the slave does not answer |
| 1 | Diag.Station_Not_Ready | Slave not ready for data transfer |
| 2 | Diag.Cfg_Fault | The last configuration data did not match |
| 3 | Diag.Ext_Diag | Extended diagnostic data follows |
| 4 | Diag.Not_Supported | Requested function not supported |
| 5 | Diag.Invalid_Slave_Response | Set by the master on an invalid answer |
| 6 | Diag.Prm_Fault | The last parameter telegram was faulty |
| 7 | Diag.Master_Lock | Set by the master when the slave is locked to a different master |

**Station_Status_2 (octet 2)**

| Bit | Name | Meaning |
| --- | --- | --- |
| 0 | Diag.Prm_Req | Slave must be re-parameterized and re-configured |
| 1 | Diag.Stat_Diag | Static diagnostics: the master keeps requesting diagnostics |
| 2 | (fixed) | Always 1 |
| 3 | Diag.WD_On | Watchdog active |
| 4 | Diag.Freeze_Mode | Freeze command active |
| 5 | Diag.Sync_Mode | Sync command active |
| 6 | reserved |  |
| 7 | Diag.Deactivated | Set by the master when the slave is removed from the configuration |

**Octets 3 to 6:** Station_Status_3 (bit 7 = extended diagnostic overflow), Diag.Master_Add (address of the master that parameterized the slave, `0xFF` if none), and the Ident_Number (high byte, low byte).

When a slave has new diagnostic data pending during cyclic operation, it replies to `Data_Exchange` with the response code **DH** (data high) instead of DL. The master then reads the diagnostics with `Slave_Diag`.

### Master Access, Locking and Modes

- Each slave is parameterized and owned by **one** DPM1. Only that master can send it output data.
- All masters can read the slave's inputs (`Rd_Inp`), outputs (`Rd_Outp`), configuration (`Get_Cfg`) and diagnostics (`Slave_Diag`). A master that reads the diagnostics of a slave owned by another master sees that master's address in `Diag.Master_Add` and flags `Diag.Master_Lock`.
- **Master modes** (typical for a DPM1): *Offline* (no bus activity), *Stop* (no data exchange), *Clear* (inputs are read, outputs are zero or fail-safe) and *Operate* (normal exchange). In *Stop*, the slave's watchdog eventually expires.

**Global_Control** (broadcast SDN to address 127 or to groups) can change slave behavior during data exchange:

| Command | Bit Value | Effect |
| --- | --- | --- |
| Clear_Data | `0x02` | Slaves clear outputs or move to fail-safe values |
| Unfreeze | `0x04` | Cancel freeze |
| Freeze | `0x08` | Slaves latch their inputs until the next Freeze |
| Unsync | `0x10` | Cancel sync |
| Sync | `0x20` | Slaves apply the previously received outputs simultaneously |

Freeze and Sync work only if the slave was told in `Set_Prm` (Freeze_Req, Sync_Req) and the slave supports them according to its GSD file.

### Watchdog and Fail-Safe Behavior

If `WD_On` was set in `Set_Prm`, the slave restarts its watchdog on every valid telegram from its owner master. If the time $T_{WD}$ passes without one, the slave:

1. Drives its outputs to the **safe state** (zero or configured fail-safe values).
2. Falls back to *Wait_Prm*, so the master must parameterize and configure it again before cyclic exchange resumes.

The watchdog must be longer than the real token rotation time, including retries. Otherwise the slave drops out during normal operation. In DP-V1, a `Fail_Safe` option in the DPV1 status octet lets the slave react specifically when the master enters *Clear* mode and sends empty output data [Unverified: confirm the bit positions in the DPV1 specification].

### Master-Side View of a Slave

A DPM1 manages each configured slave with its own sequence:

| Master-Side Step | Action | Success Criterion |
| --- | --- | --- |
| Presence check | `Slave_Diag` request | Slave answers |
| Parameterization | `Set_Prm` | No `Prm_Fault`, ident number accepted |
| Configuration | `Chk_Cfg` | No `Cfg_Fault` |
| Verification | `Slave_Diag` | Not-Ready, Prm_Req and fault bits clear |
| Operation | `Data_Exchange` each token visit | Valid responses |
| Failure handling | Retries up to Max_Retry_Limit, then mark the slave as failed | Slave reconnected after a successful restart sequence |

After a failure, the master tries to restart the sequence, usually at a reduced rate, so a recovered slave returns to *Data_Exchange* automatically.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Garbled or missing responses from one address | Two slaves share an address | Disconnect devices one at a time and use a bus scan. Compare switch settings. |
| New slave not found by the tool | Wrong baud rate, or the device is at an address other than expected (often 126) | Scan 0 to 126 and check the device's address and rate. |
| `Set_Slave_Add` rejected | Slave not in *Wait_Prm*, locked to a master, `No_Add_Chg` set, or wrong ident number | Stop the owner master, check `Set_Slave_Add_supp` in the GSD, compare the ident number. |
| Slave stays in *Wait_Prm* | `Set_Prm` rejected (`Prm_Fault`): ident number mismatch, wrong GSD, invalid user parameters | Read `Slave_Diag`, compare the GSD and project settings. |
| Slave stays in *Wait_Cfg* | `Chk_Cfg` rejected (`Cfg_Fault`): module list differs from the hardware | Compare the configured modules with the actual device layout (use `Get_Cfg`). |
| Slave reports `Master_Lock` | Slave is owned by another master, or a previous owner never released it | Check `Diag.Master_Add`, power-cycle the slave or release it. |
| Slave leaves data exchange periodically | Watchdog too short, bus noise or token problems | Compare $T_{WD}$ with the real rotation time and check retry counters. |
| Outputs freeze or reset unexpectedly | Master in *Clear* or *Stop*, or watchdog expiry | Check master mode and the slave's fail-safe settings. |
| Two masters cannot form a ring | Duplicate master address or inconsistent bus parameters | Check addresses, HSA and bus parameters in all masters. |

### Best Practices

1. Create the address plan before installation: low contiguous masters, slaves above them, 126 free.
2. Use hardware switches where available, because the address is then visible on the device.
3. Commission new slaves with `Set_Slave_Add` one at a time, and lock the address only when the plan is final.
4. Use the GSD file that matches the device's ident number and firmware.
5. Set watchdog times with margin above the worst-case rotation time, and choose fail-safe values that suit the process.
6. Read `Slave_Diag` first whenever a slave does not enter *Data_Exchange*, since the diagnostic bits identify the failing step.
7. Verify the result with a bus analyzer that shows addresses, SAPs, diagnostic bits and retry counts.

**Conclusion**

PROFIBUS DP depends on clean addressing and a predictable slave startup. Each station needs a unique address in the range 0 to 125, with 126 reserved as the commissioning default and 127 for broadcast. The `Set_Slave_Add` service changes a slave's address over the bus, but only for a slave that supports it, is not locked and is not in data exchange. The slave itself follows a short state machine, in which `Set_Prm` moves it from *Wait_Prm* to *Wait_Cfg* and `Chk_Cfg` moves it to *Data_Exchange*. Ownership by a single Class 1 master, the watchdog and the diagnostic bits determine how reliably it stays there. Most field problems can be traced by reading the slave's diagnostics and comparing its state with the master's configuration.

**Related Topics**

- Token passing and master/slave bus access
- Bus parameters: slot time, target rotation time, station delay
- GSD files and device parameterization
- FDL frame formats, SAPs and function codes
- DP-V1 acyclic services (MSAC_C1, MSAC_C2) and alarms
- DP-V2 isochronous mode and slave-to-slave communication
- Sync and freeze groups with Global_Control
- PROFIBUS PA addressing and segment couplers
- Extended diagnostics: device, identifier and channel diagnostics
- Commissioning and bus-scan procedures with a bus analyzer