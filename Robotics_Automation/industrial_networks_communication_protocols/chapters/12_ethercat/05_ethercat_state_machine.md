## EtherCAT State Machine


The EtherCAT State Machine (ESM) governs the operational lifecycle of every EtherCAT slave (SubDevice). It defines which communication services are available at each stage of startup and operation, and it ensures that outputs are only driven once inputs are valid and the slave is correctly configured. The state machine is implemented in the slave's application layer and controlled by the master (MainDevice) through the ESC's AL registers. The normative definition is in IEC 61158-6-12 and ETG.1000.6; details should be verified against the current specification and the relevant ESC data sheet.

### Purpose and Principles

**Key Points**

- Each slave has its **own** ESM instance; the master drives each one individually (or all at once with a broadcast write).
- The master **requests** a state by writing the AL Control register; the slave **reports** its actual state in the AL Status register.
- Only **defined transitions** are allowed. The master steps through states in sequence during startup (Init, Pre-Op, Safe-Op, Op); it may go back to a lower state at any time.
- A slave that cannot perform a requested transition stays in its current state (or falls back) and raises the **Error Indication** flag with a status code.
- Slaves never change state on their own initiative except to signal an error and drop to a lower state (for example, on a watchdog timeout).

### States

| State | AL Status code | Mailbox | Process data inputs | Process data outputs | Purpose |
| --- | --- | --- | --- | --- | --- |
| **Init** | 0x01 | No | No | No | Basic communication setup; the master configures station address and mailbox SyncManagers |
| **Pre-Operational (Pre-Op)** | 0x02 | Yes | No | No | Mailbox communication is available; the master configures parameters and PDO mapping |
| **Bootstrap** (optional) | 0x03 | Yes (FoE only, typically) | No | No | Firmware update |
| **Safe-Operational (Safe-Op)** | 0x04 | Yes | Yes (valid) | No (outputs held in safe state) | Slave delivers real inputs; outputs remain in their safe state until the master is ready |
| **Operational (Op)** | 0x08 | Yes | Yes | Yes | Normal running state with full cyclic exchange |

**State descriptions**

- **Init**: No application-layer communication. The master accesses only the ESC's registers (station address, SyncManager settings for the mailbox, DC setup). The slave application typically has not yet started its full initialization.
- **Pre-Op**: The mailbox SyncManagers (SM0/SM1) are active, so acyclic protocols such as CoE (SDO), FoE, and EoE work. The master uses this state to write startup parameters and to configure PDO assignment and mapping. Process data SyncManagers are configured at the end of this state, in the transition to Safe-Op.
- **Safe-Op**: The slave has its process data SyncManagers enabled and starts producing valid input data. Output data sent by the master is ignored, and the physical outputs are kept in their safe state (for example, de-energized, or a substitute value defined by the device profile).
- **Op**: The slave uses the output process data received from the master and drives its outputs accordingly. This is the only state in which outputs are actually controlled.
- **Bootstrap**: Optional state entered only from Init, used to download firmware via FoE. The device may implement a reduced mailbox and no process data. It is left back to Init.

### Transitions

Transitions are identified by two-letter codes (from-state, to-state).

| Transition | Code | Triggering request | Typical actions |
| --- | --- | --- | --- |
| Init to Pre-Op | IP | Master writes AL Control = Pre-Op | Check mailbox SyncManager settings (SM0/SM1); initialize mailbox handling; slave may start parts of the application |
| Pre-Op to Safe-Op | PS | Master writes AL Control = Safe-Op | Check process data SyncManager (SM2/SM3) and FMMU settings; validate PDO mapping; start input update; optionally start DC SYNC events |
| Safe-Op to Op | SO | Master writes AL Control = Op | Start using output data; begin driving outputs |
| Op to Safe-Op | OS | Master request or watchdog/error | Stop driving outputs; return to safe output state |
| Safe-Op to Pre-Op | SP | Master request or error | Stop input/output process data handling |
| Pre-Op to Init | PI | Master request | Stop mailbox handling |
| Safe-Op to Init | SI | Master request | Stop process data and mailbox handling |
| Op to Init | OI | Master request | Stop everything |
| Op to Pre-Op | OP | Master request | Stop process data handling, keep mailbox |
| Init to Bootstrap | IB | Master request | Prepare for firmware download |
| Bootstrap to Init | BI | Master request | Restart the device application |

The master normally goes **upward one state at a time**. Skipping states (for example, requesting Op directly from Pre-Op) is not permitted by the specification.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="13">
<title>EtherCAT State Machine (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold">EtherCAT State Machine Overview (svg_diagram)</text>
<rect x="30" y="120" width="110" height="50" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="150" text-anchor="middle">Init (0x01)</text>
<rect x="210" y="120" width="120" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="270" y="150" text-anchor="middle">Pre-Op (0x02)</text>
<rect x="400" y="120" width="120" height="50" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="460" y="150" text-anchor="middle">Safe-Op (0x04)</text>
<rect x="590" y="120" width="120" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="650" y="150" text-anchor="middle">Op (0x08)</text>
<rect x="30" y="230" width="110" height="45" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="85" y="257" text-anchor="middle">Bootstrap (0x03)</text>
<line x1="140" y1="135" x2="210" y2="135" stroke="#111" marker-end="url(#arr)" />
<text x="175" y="128" text-anchor="middle">IP</text>
<line x1="330" y1="135" x2="400" y2="135" stroke="#111" marker-end="url(#arr)" />
<text x="365" y="128" text-anchor="middle">PS</text>
<line x1="520" y1="135" x2="590" y2="135" stroke="#111" marker-end="url(#arr)" />
<text x="555" y="128" text-anchor="middle">SO</text>
<line x1="590" y1="158" x2="520" y2="158" stroke="#111" marker-end="url(#arr)" />
<text x="555" y="175" text-anchor="middle">OS</text>
<line x1="400" y1="158" x2="330" y2="158" stroke="#111" marker-end="url(#arr)" />
<text x="365" y="175" text-anchor="middle">SP</text>
<line x1="210" y1="158" x2="140" y2="158" stroke="#111" marker-end="url(#arr)" />
<text x="175" y="175" text-anchor="middle">PI</text>
<line x1="70" y1="170" x2="70" y2="230" stroke="#111" marker-end="url(#arr)" />
<text x="52" y="205" text-anchor="middle">IB</text>
<line x1="100" y1="230" x2="100" y2="170" stroke="#111" marker-end="url(#arr)" />
<text x="120" y="205" text-anchor="middle">BI</text>
<text x="380" y="80" text-anchor="middle" fill="#444">Additional back-transitions (SI, OI, OP) return to lower states directly</text>
<text x="380" y="100" text-anchor="middle" fill="#444">Upward transitions are stepwise; downward transitions may skip states</text>
</svg>

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> PreOp: IP
    PreOp --> SafeOp: PS
    SafeOp --> Op: SO
    Op --> SafeOp: OS
    SafeOp --> PreOp: SP
    PreOp --> Init: PI
    SafeOp --> Init: SI
    Op --> Init: OI
    Op --> PreOp: OP
    Init --> Bootstrap: IB
    Bootstrap --> Init: BI
```

### AL Registers

The state machine is exposed through the ESC's Application Layer (AL) registers.

| Register | Address | Access (master) | Description |
| --- | --- | --- | --- |
| **AL Control** | 0x0120 (2 bytes) | Write | Requested state (bits 0-3), Error Acknowledge (bit 4), Device Identification request (bit 5) |
| **AL Status** | 0x0130 (2 bytes) | Read | Actual state (bits 0-3), Error Indication (bit 4), Device Identification loaded (bit 5) |
| **AL Status Code** | 0x0134 (2 bytes) | Read | Reason for the error or refusal |
| **AL Event Request** | 0x0220 (4 bytes) | Read | Event flags, such as AL Control changed, DC events, SyncManager activity |
| **AL Event Mask** | 0x0204 (4 bytes) | R/W | Selects which events generate a PDI interrupt |

**AL Control bit layout**

| Bits | Meaning |
| --- | --- |
| 0-3 | Requested state: 0x1 Init, 0x2 Pre-Op, 0x3 Bootstrap, 0x4 Safe-Op, 0x8 Op |
| 4 | Error Acknowledge: the master sets it to acknowledge an error indication |
| 5 | Device Identification (used to trigger an identification indicator, such as an LED, if supported) |

**AL Status bit layout**

| Bits | Meaning |
| --- | --- |
| 0-3 | Current state (same encoding as above) |
| 4 | Error Indication (0x10 OR-ed onto the state value, for example 0x14 means Safe-Op with error) |
| 5 | Device Identification |

**Example**: an AL Status value of `0x0012` means Pre-Op with the error bit set (a transition request failed or an error occurred in Pre-Op).

### Transition Handshake

The interaction for a single state change follows a fixed pattern:

1. The master writes the requested state to **AL Control** (with a configured-address write such as FPWR, or a broadcast write for all slaves).
2. The ESC raises the **AL Control changed** event. The slave application is notified via interrupt (PDI-dependent) or by polling.
3. The slave application evaluates the request and performs the transition checks and actions (for example, verifying SyncManager and FMMU settings).
4. If successful, the slave writes the new state to **AL Status** (Error Indication cleared).
5. If unsuccessful, the slave stays in (or returns to) a valid state, sets the **Error Indication** bit, and writes a reason to **AL Status Code**.
6. The master polls **AL Status** until it matches the requested state or the error bit appears, subject to a timeout.
7. If the error bit is set, the master reads **AL Status Code**, then **acknowledges** the error by writing the current state to AL Control with bit 4 set. The slave then clears the Error Indication and the status code.

**Key Points**

- The master must allow the slave sufficient time for a transition. Some transitions, such as Init to Pre-Op or Pre-Op to Safe-Op, may take hundreds of milliseconds or seconds because the slave may need to initialize hardware, run self-tests, or bring up a servo stage. Timeouts are commonly defined per transition in the ESI file. Values are device-specific.
- When a simple slave has no application controller (pure ESC with digital I/O), the ESC handles the AL Control/Status registers itself, and transitions are typically immediate.

### AL Status Codes (Selected)

| Code | Meaning |
| --- | --- |
| 0x0000 | No error |
| 0x0001 | Unspecified error |
| 0x0002 | No memory |
| 0x0011 | Invalid requested state change |
| 0x0012 | Unknown requested state |
| 0x0013 | Bootstrap not supported |
| 0x0014 | No valid firmware |
| 0x0015 | Invalid mailbox configuration (Bootstrap) |
| 0x0016 | Invalid mailbox configuration |
| 0x0017 | Invalid sync manager configuration |
| 0x0018 | No valid inputs available |
| 0x0019 | No valid outputs |
| 0x001A | Synchronization error |
| 0x001B | Sync manager watchdog |
| 0x001C | Invalid sync manager types |
| 0x001D | Invalid output configuration |
| 0x001E | Invalid input configuration |
| 0x001F | Invalid watchdog configuration |
| 0x0020 | Slave needs cold start |
| 0x0021 | Slave needs Init |
| 0x0022 | Slave needs Pre-Op |
| 0x0023 | Slave needs Safe-Op |
| 0x0024 | Invalid input mapping |
| 0x0025 | Invalid output mapping |
| 0x0026 | Inconsistent settings |
| 0x0027 | Free-run not supported |
| 0x0028 | Synchronous mode not supported |
| 0x0029 | Free-run needs 3-buffer mode |
| 0x002A | Background watchdog |
| 0x002B | No valid inputs and outputs |
| 0x002C | Fatal sync error |
| 0x002D | No sync error |
| 0x0030 | Invalid DC SYNC configuration |
| 0x0031 | Invalid DC latch configuration |
| 0x0032 | PLL error |
| 0x0033 | DC sync IO error |
| 0x0034 | DC sync timeout error |
| 0x0035 | DC invalid sync cycle time |
| 0x0036 | DC invalid Sync0 cycle time |
| 0x0037 | DC invalid Sync1 cycle time |

Vendor-specific and profile-specific codes exist in additional ranges, and the list above is a subset. [Unverified: verify the complete table and exact wording against ETG.1000.6 and the ETG.1020 protocol enhancements.]

### Typical Master Startup Sequence per State

| Step | State request | Master actions |
| --- | --- | --- |
| 1 | Init | Broadcast reset of registers; assign station addresses; read SII/ESI identity; configure mailbox SyncManagers (SM0/SM1) |
| 2 | Pre-Op | Wait for AL Status = Pre-Op; write CoE startup parameters (SDOs); configure PDO mapping (0x1C12/0x1C13 and PDO mapping objects); read slave capabilities |
| 3 | Safe-Op | Configure process data SyncManagers (SM2/SM3), FMMUs, and DC (SYNC0/SYNC1) before or during the request; start cyclic frames so the slave sees valid process data and watchdog kicks |
| 4 | Op | Once inputs are valid and the slave reports Safe-Op stably, request Op; keep sending valid outputs |

A frequent design detail: the master must **send process data cyclically before and during the Safe-Op request**, because the slave's SyncManager watchdog and input validity checks depend on it.

### Slave-Side Implementation

On a complex slave, the ESM is implemented in the slave stack (for example, the EtherCAT Slave Stack Code, SSC). The application layer typically:

- Registers callbacks for each transition (start mailbox handler, start input handler, start output handler, and their stop counterparts).
- Checks configuration consistency (mailbox sizes, SyncManager lengths, PDO mapping validity).
- Handles the local error escalation, for example, a SyncManager watchdog expiry forces the transition from Op to Safe-Op with status code 0x001B.

```c
/* Illustrative slave-side state handling (pseudo-code, not a real API) */
typedef enum {
    STATE_INIT   = 0x01,
    STATE_PREOP  = 0x02,
    STATE_BOOT   = 0x03,
    STATE_SAFEOP = 0x04,
    STATE_OP     = 0x08
} al_state_t;

typedef struct {
    al_state_t state;
    uint16_t   status_code;
    int        error;
} al_ctx_t;

static void set_error(al_ctx_t *c, uint16_t code) {
    c->error = 1;
    c->status_code = code;
    /* write AL Status (state | 0x10) and AL Status Code to the ESC */
}

int al_handle_request(al_ctx_t *c, al_state_t req) {
    switch ((c->state << 4) | req) {
    case (STATE_INIT   << 4) | STATE_PREOP:   /* IP */
        if (!mailbox_config_valid()) { set_error(c, 0x0016); return -1; }
        start_mailbox();
        break;
    case (STATE_PREOP  << 4) | STATE_SAFEOP:  /* PS */
        if (!sm_config_valid())      { set_error(c, 0x0017); return -1; }
        if (!pdo_mapping_valid())    { set_error(c, 0x0024); return -1; }
        start_input_handler();
        break;
    case (STATE_SAFEOP << 4) | STATE_OP:      /* SO */
        if (!inputs_valid())         { set_error(c, 0x0018); return -1; }
        start_output_handler();
        break;
    case (STATE_OP     << 4) | STATE_SAFEOP:  /* OS */
        stop_output_handler();
        break;
    default:
        set_error(c, 0x0011);                 /* invalid state change */
        return -1;
    }
    c->state = req;
    c->error = 0;
    /* write AL Status = new state */
    return 0;
}
```

### Master-Side Implementation

The following SOEM-style sketch shows how a master requests states and checks for errors. API names and behavior vary by SOEM version.

```c
#include "ethercat.h"

void request_state(uint16 slave, uint16 target)
{
    ec_slave[slave].state = target;
    ec_writestate(slave);
    ec_statecheck(slave, target, EC_TIMEOUTSTATE);

    ec_readstate();
    if (ec_slave[slave].state != target) {
        printf("Slave %d: state 0x%02X, AL status code 0x%04X (%s)\n",
               slave,
               ec_slave[slave].state,
               ec_slave[slave].ALstatuscode,
               ec_ALstatuscode2string(ec_slave[slave].ALstatuscode));

        if (ec_slave[slave].state & EC_STATE_ERROR) {
            ec_slave[slave].state = (ec_slave[slave].state & 0x0F) | EC_STATE_ACK;
            ec_writestate(slave);
        }
    }
}
```

**Output** (illustrative)

```text
Slave 2: state 0x14, AL status code 0x001B (SyncManager watchdog)
```

### Error Handling and Recovery

**Common causes of failed transitions**

| Transition | Typical error cause |
| --- | --- |
| Init to Pre-Op | Wrong mailbox SyncManager size or address, incorrect SII/ESI data |
| Pre-Op to Safe-Op | Invalid PDO mapping, inconsistent SM2/SM3 lengths, DC configuration mismatch, missing valid inputs |
| Safe-Op to Op | Inputs not yet valid, no outputs received, DC not locked (PLL error) |
| Op (running) | SyncManager watchdog expiry (master stopped sending frames), synchronization loss, application fault |

**Recovery strategy**

1. Read AL Status and AL Status Code from the affected slave.
2. Acknowledge the error (write current state with the acknowledge bit set).
3. Decide on the recovery level: usually reduce the slave to Init (or Pre-Op), reconfigure, and re-run the startup sequence for that slave.
4. If a **whole segment** loses communication (broken cable, power loss), the master detects a working counter mismatch, re-scans the network, and restarts the affected slaves.

**Key Points**

- A slave that falls from Op to Safe-Op or Init drives its outputs to the safe state; the exact behavior (hold last value, zero, or a configured substitute) is defined by the device profile or vendor.
- Watchdog behavior is controlled by the ESC's Process Data Watchdog (register 0x0420) and its divider (0x0400). If no valid process data write arrives within the watchdog time, the ESC flags an expiry and the slave application drops out of Op.

### Watchdogs and the State Machine

| Watchdog | Register | Effect |
| --- | --- | --- |
| SyncManager (process data) watchdog | 0x0400 (divider), 0x0420 (time) | Expires if no output process data arrives in time; the slave leaves Op |
| PDI watchdog | 0x0410 (divider), 0x0410/0x0440 area, device dependent | Monitors the local application controller; the ESC signals a fault if the PDI stops responding |
| Application background watchdog | Application-defined | Slave-internal supervision |

Watchdog time follows the ESC formula:

$$T_{wd} = \left(Divider + 2\right) \cdot 40\ \text{ns} \cdot WD_{value}$$

where the 40 ns unit corresponds to the default 25 MHz ESC clock (with the standard divider value 2498 this yields 100 µs per count). [Unverified: verify the formula and default divider against the specific ESC data sheet.]

**Example**: with the default divider giving a 100 µs unit and a watchdog value of 1000, the timeout is $1000 \times 100\ \mu s = 100\ ms$. A master with a 1 ms cycle would typically choose a value with margin for jitter, for example 10 to 100 cycles.

### Relationship to Other Mechanisms

- **Distributed Clocks**: DC-synchronous slaves often refuse to enter Safe-Op or Op until the DC PLL is locked and SYNC0 is configured correctly (status codes 0x0030 to 0x0037 and 0x0032).
- **Mailbox protocols**: Available from Pre-Op upward. CoE emergency messages can report the reason for a fault in the slave.
- **Device profiles**: Profiles such as CiA 402 (drives) define their **own** state machines (for example, Switch-On Disabled, Ready to Switch On, Operation Enabled). These are separate from the EtherCAT State Machine: a drive must be in EtherCAT Op **and** in CiA 402 Operation Enabled before it moves.
- **Safety over EtherCAT (FSoE)**: The FSoE protocol has its own connection state machine layered on top of the black channel and does not replace the ESM.
- **Hot Connect**: Groups of slaves may appear or disappear at run time; the master must bring newly connected slaves through the ESM while others keep running.

### Design Considerations

**Key Points**

- Always step upward one state at a time and confirm each state by reading AL Status.
- Use per-transition timeouts taken from the ESI file, not a single global constant.
- Send valid cyclic process data throughout Safe-Op and Op; a stalled master produces watchdog faults.
- Handle the error acknowledge path explicitly; a slave that keeps its error flag set will refuse further transition requests until acknowledged.
- Keep outputs safe by design: define what each output does in Init, Pre-Op, Safe-Op, and after a watchdog expiry.
- Behavior on invalid or repeated requests, exact timing, and error code use can vary between devices; consult the device documentation.

### Common Pitfalls

- **Requesting Op too early**: Inputs are not yet valid, giving status code 0x0018 or similar.
- **Forgetting to acknowledge errors**: The slave remains in the error state with the flag set.
- **Not sending process data in Safe-Op**: The SyncManager watchdog or input validation fails.
- **Ignoring DC state**: A drive requiring DC will not reach Op while the PLL is unlocked.
- **Confusing the CiA 402 state with the EtherCAT state**: Both must be correct for motion.
- **Timeouts too short**: Slaves with slow initialization (for example, some drives) time out during Init to Pre-Op or Pre-Op to Safe-Op.
- **Assuming a state change is instant**: The master must poll AL Status rather than assume success after the write.

### Diagnostics

- Read AL Status (0x0130) and AL Status Code (0x0134) on each slave for a fast overview of the network state.
- Use a network scanner or configuration tool (such as TwinCAT, or SOEM's `slaveinfo` example) to list states and codes.
- Capture traffic in Wireshark (filter `ecat`) and look for FPWR writes to register 0x0120 and FPRD reads of 0x0130 to follow the transition handshake.
- Check the ESC error counters (for example, RX error and lost link counters in the 0x0300 range) if transitions fail intermittently, since physical-layer faults can corrupt frames that carry state requests.

### Conclusion

The EtherCAT State Machine provides a controlled, verifiable progression from an unconfigured slave to full cyclic operation. Init, Pre-Op, Safe-Op, and Op each enable a defined subset of services, and the AL Control, AL Status, and AL Status Code registers implement a simple request, confirm, or error handshake. A robust master steps through states in order, uses device-specific timeouts, keeps process data flowing, and handles errors through acknowledgment and reconfiguration, while slaves guard their outputs by dropping to a safe state whenever conditions are not met.

**Related Topics**

- AL Registers and ESC Register Map
- SyncManager and FMMU Configuration
- Process Data Watchdog Configuration
- Distributed Clocks Synchronization
- CANopen over EtherCAT (CoE) and Startup Parameters
- CiA 402 Drive State Machine over EtherCAT
- ESI and ENI Configuration Files
- Slave Stack Code (SSC) Application Layer
- Firmware Update with FoE and Bootstrap State
- Hot Connect and Network Recovery
- Safety over EtherCAT (FSoE) Connection State Machine