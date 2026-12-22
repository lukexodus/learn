## Message Instructions and Open Communication Blocks


### Overview

**Message instructions** and **open communication blocks** are the programming constructs a PLC application uses to start communication on its own initiative, at a time and with a partner of its choosing. They differ from cyclic I/O configuration, where the controller's engineering tool sets up a connection and the data simply appears in tags.

- A **message instruction** is a controller instruction that performs one transaction (a read, write, or service call) against a named remote device or controller. The best-known example is the Rockwell Automation Logix `MSG` instruction, which carries CIP explicit messages.
- An **open communication block** is a function block or instruction set that gives the program direct control over a transport connection, typically TCP or UDP sockets or a serial port. The program creates the connection, sends and receives raw bytes, and defines the message format itself. Examples are the Siemens `TCON`, `TSEND`, `TRCV`, and `TDISCON` family and the Beckhoff `Tc2_TcpIp` socket blocks.

Both are **asynchronous**: the instruction starts a job and returns immediately. Completion, failure, and received data are reported later through status bits and outputs. Most communication bugs come from misunderstanding this behavior, from mishandling TCP byte streams, or from missing error handling.

Instruction names, parameters, limits, and status codes differ by vendor, product family, and firmware. Treat specific names and numbers below as representative, and confirm them in the manual for the exact CPU and communication module.

### Terminology Refresher

| Term | Meaning |
| --- | --- |
| **Explicit messaging (CIP)** | On-demand request/response messaging in the Common Industrial Protocol, in which each message names a service (for example, Get Attribute Single) and an object path (class, instance, attribute). Used for parameters, diagnostics, and tag access. |
| **Implicit (I/O) messaging** | Cyclic, connection-based data exchange whose format is agreed when the connection opens. Configured rather than programmed. |
| **Open user communication (OUC)** | Siemens term for program-controlled TCP, UDP, and ISO-on-TCP communication using blocks such as `TCON` and `TSEND`. |
| **Socket** | An endpoint of a network connection, identified by an IP address and port, used for TCP or UDP data exchange. |
| **Client / server (active / passive)** | The client (active partner) initiates a TCP connection. The server (passive partner) listens on a port and accepts it. |
| **TCP** | A reliable, ordered **byte-stream** transport. It does not preserve message boundaries. |
| **UDP** | A connectionless **datagram** transport. Message boundaries are preserved, but delivery, order, and duplicates are not guaranteed. |
| **Framing** | The application-level rule that marks where one message ends and the next begins within a byte stream. |
| **Handshake** | The REQ/BUSY/DONE/ERROR signalling convention between a program and an asynchronous instruction. |
| **Communication path** | In a Logix `MSG`, the route (ports, slots, IP addresses) from the controller to the target device. |

### Where These Mechanisms Sit

| Layer | Examples | Role |
| --- | --- | --- |
| Application protocol (defined by the program or a standard) | CIP services, Modbus TCP, MC protocol / SLMP, FINS, custom ASCII or binary protocol | Defines the meaning of the bytes |
| **Message instruction / open communication block** | `MSG`, `TSEND`/`TRCV`, `MB_CLIENT`, socket blocks, `CMND` | Moves messages for the program and reports status |
| Transport | TCP, UDP, serial (RS-232/485) | Delivers bytes between endpoints |
| Network and data link | IP, Ethernet | Addressing and framing on the wire |

Some instructions fix the application protocol (an Omron `CMND` always carries a FINS command). Others, like the socket blocks, leave the protocol entirely to the programmer.

### Execution Model of Communication Instructions

#### Asynchronous Operation

A PLC scan executes in microseconds to milliseconds. A network transaction takes milliseconds to seconds and depends on the network, the partner, and retries. The instruction therefore cannot finish within the scan that starts it. The communication module or controller communication task runs the job in the background, and the program observes progress over subsequent scans.

#### Handshake and Edge Triggering

Most function-block style communication instructions follow the same convention:

| Signal | Direction | Meaning |
| --- | --- | --- |
| `REQ` / `Execute` | Input | **Rising edge** starts one job. The input must return to FALSE and rise again for a new job. |
| `BUSY` | Output | TRUE while the job is in progress. |
| `DONE` / `NDR` | Output | TRUE for (at least) one call when the job completes successfully. `NDR` ("new data ready") is used for receive blocks. |
| `ERROR` | Output | TRUE when the job failed. |
| `STATUS` / `ErrorID` | Output | Numeric result or error code. |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" font-family="Arial, Helvetica, sans-serif">
<title>Communication Block Handshake Timing (svg_diagram)</title>
<rect x="0" y="0" width="800" height="320" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Communication Block Handshake Timing (svg_diagram)</text>
<text x="150" y="92" text-anchor="end" font-size="13" font-weight="bold" fill="#111111">REQ</text>
<text x="150" y="162" text-anchor="end" font-size="13" font-weight="bold" fill="#111111">BUSY</text>
<text x="150" y="232" text-anchor="end" font-size="13" font-weight="bold" fill="#111111">DONE</text>
<polyline points="160,100 220,100 220,70 280,70 280,100 760,100" fill="none" stroke="#3b6ea5" stroke-width="2.5" />
<polyline points="160,170 240,170 240,140 520,140 520,170 760,170" fill="none" stroke="#b8860b" stroke-width="2.5" />
<polyline points="160,240 520,240 520,210 580,210 580,240 760,240" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<line x1="220" y1="50" x2="220" y2="260" stroke="#999999" stroke-dasharray="4,4" />
<line x1="240" y1="50" x2="240" y2="260" stroke="#999999" stroke-dasharray="4,4" />
<line x1="520" y1="50" x2="520" y2="260" stroke="#999999" stroke-dasharray="4,4" />
<line x1="580" y1="50" x2="580" y2="260" stroke="#999999" stroke-dasharray="4,4" />
<text x="218" y="46" text-anchor="end" font-size="11" fill="#111111">1. Rising edge on REQ</text>
<text x="244" y="46" text-anchor="start" font-size="11" fill="#111111">2. Next call: BUSY set</text>
<text x="518" y="46" text-anchor="end" font-size="11" fill="#111111">3. Partner replied</text>
<text x="584" y="46" text-anchor="start" font-size="11" fill="#111111">4. DONE ends</text>
<text x="380" y="130" text-anchor="middle" font-size="11" fill="#333333">Job runs asynchronously over many scans</text>
<line x1="160" y1="276" x2="760" y2="276" stroke="#333333" stroke-width="1.5" />
<text x="460" y="298" text-anchor="middle" font-size="12" fill="#111111">Time (PLC scans)</text>
</svg>

**Rules that apply to most block-style instructions:**

- Call the block **every scan**, unconditionally, from the same place in the program. Conditional calls can stall a job, because the block only advances when it is executed. Control the block through its inputs.
- Do not start a new job while `BUSY` is TRUE.
- Read `DONE`, `ERROR`, and `STATUS` on the scan where they appear. Many blocks hold `DONE` for only one call.
- Reset `REQ` after the job ends so a new rising edge is possible.
- Each block instance has its own internal state. Using one instance for two unrelated jobs, or from two tasks that can preempt each other, corrupts that state.

#### Generic Job State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Requested: REQ rising edge
    Requested --> Busy: Block accepts job
    Busy --> Done: Partner response OK
    Busy --> Failed: Error status or timeout
    Done --> Idle: REQ reset and result read
    Failed --> Idle: Error handled and REQ reset
    Failed --> Requested: Retry, within the retry limit
```

#### Message Instruction Versus Function Block Style

| Aspect | Instruction style (Logix `MSG`) | Function block style (IEC 61131-3 blocks such as `TSEND`) |
| --- | --- | --- |
| Trigger | Enabled by the rung or call condition, with a control structure holding state | Rising edge on `REQ` or `Execute` |
| State storage | A control tag (for example, type `MESSAGE`) | An instance data block or instance variable |
| Result reporting | Bits in the control tag (`.DN`, `.ER`, `.EN`, `.EW`) | Output pins (`DONE`, `ERROR`, `STATUS`) |
| Conditional calling | Normal | Usually must be called every scan |

### Vendor Mechanisms at a Glance

| Platform | Controller-to-controller or device messaging | Open TCP/UDP communication | Serial |
| --- | --- | --- | --- |
| **Rockwell Logix 5000** | `MSG` (CIP Generic, CIP Data Table Read/Write, legacy PLC-5/SLC typed messages) | Socket Object accessed through `MSG` on supporting EtherNet/IP modules, or vendor add-on instructions | ASCII instructions (`ARD`, `ARL`, `AWT`, `AWA`, `ACB`, `ABL`, `ACL`, `AHL`) |
| **Siemens S7-1200/1500** | `PUT`/`GET` (S7 communication), `MB_CLIENT`/`MB_SERVER` (Modbus TCP) | `TCON`, `TDISCON`, `TSEND`, `TRCV`, `TUSEND`, `TURCV`, `TSEND_C`, `TRCV_C` | Point-to-point instructions (`Port_Config`, `Send_P2P`, `Receive_P2P`, and others) on PtP modules |
| **Mitsubishi MELSEC** | MC protocol / SLMP requests, dedicated link instructions | Socket communication instructions (`SP.SOCOPEN`, `SP.SOCSND`, `SP.SOCRCV`, `SP.SOCCLOSE`) on supporting Ethernet interfaces | Serial communication functions on supporting modules |
| **Omron CS/CJ/NJ/NX** | `CMND` (FINS), `SEND`/`RECV` | Socket service instructions (for example `SktUDPCreate`, `SktTCPConnect`) on NJ/NX, FINS-based socket services on CS/CJ | Serial communication instructions on supporting units |
| **Beckhoff TwinCAT 3** | ADS read/write function blocks | `Tc2_TcpIp` library (`FB_SocketConnect`, `FB_SocketSend`, `FB_SocketReceive`, `FB_SocketClose`, `FB_SocketListen`, `FB_SocketAccept`) | Serial communication library blocks |
| **Schneider Modicon** | `READ_VAR`, `WRITE_VAR`, `DATA_EXCH`, `MBP_MSTR` | Platform-dependent socket or open-Ethernet function blocks | Serial function blocks |
| **CODESYS-based runtimes** | Network variables, vendor libraries | Socket libraries (for example, network base services and low-level socket libraries; names vary) | Serial libraries |

Names above are representative and can differ by version, hardware generation, and licensed library. Verify availability for the target device.

### Message Instructions: The Logix MSG Instruction

#### Message Types

| Message type | Typical use | Notes |
| --- | --- | --- |
| **CIP Generic** | Any CIP service on any object path: parameters, identity, diagnostics, vendor-specific services | You specify service code (or a service type), class, instance, attribute, and the send/receive data. |
| **CIP Data Table Read / Write** | Reading or writing tags in another Logix controller | Source and destination tag data types must match. The remote tag must be controller-scoped. |
| **PLC-5 / SLC Typed Read/Write**, and related legacy types | Exchanging data with PLC-5, SLC 500, or MicroLogix devices | Uses file addresses such as `N7:0`. Behavior depends on the target. |
| **Module Reconfigure** | Sends a new configuration to an I/O module | Rarely needed in new designs. |
| **Block-Transfer** | Legacy I/O modules | Only for remote I/O adapters that support it. |

#### Configuration Elements

| Element | Description |
| --- | --- |
| **Message type and service** | Selects the kind of transaction. For CIP Generic, you pick a service (such as Get Attribute Single or Set Attribute Single) or *Custom* with a service code. |
| **Class / Instance / Attribute** | The CIP object address, entered in hexadecimal. |
| **Source and destination** | Local tags for data to send and data returned. For reads, the destination is local. For writes, the source is local. |
| **Number of elements or length** | How many elements (or bytes) to transfer. Limits apply per message (roughly on the order of 500 bytes for a standard message), so larger transfers are split across messages. |
| **Communication path** | Routing from this controller to the target, for example `1, 0, 2, 192.168.10.20, 1, 0`: backplane port 1, slot 0 (the EtherNet/IP module), port 2 (Ethernet), the target's IP address, then backplane port 1 and slot 0 of the target chassis. You can also browse to the module in the tool. |
| **Connected option / Cache connections** | A connected message opens a CIP connection first. Caching keeps the connection open between executions, which shortens repeated messages to the same target but uses connection resources continuously. |

#### Control Structure Status Bits

| Member | Meaning |
| --- | --- |
| `.EN` | The instruction is enabled (message in progress or queued) |
| `.EW` | Enabled and waiting (queued, not yet started) |
| `.DN` | Done: the transaction completed successfully |
| `.ER` | Error: the transaction failed |
| `.ERR` | Error code (CIP general status or controller-specific code) |
| `.EXERR` | Extended error code |
| `.ST` | Started: the message has begun transmission |
| `.TO` | Timeout / abort request |

Member names and the way `.DN` and `.ER` are cleared are documented in the Logix 5000 messages programming manual for your software version. Confirm the behavior there.

#### Common CIP General Status Values

| Code | Meaning |
| --- | --- |
| 0x00 | Success |
| 0x04 | Path segment error |
| 0x05 | Path destination unknown (the class, instance, or attribute does not exist) |
| 0x08 | Service not supported |
| 0x0E | Attribute not settable |
| 0x13 | Not enough data |
| 0x15 | Too much data |

Controllers also report their own transport-level errors, for example a connection failure (`.ERR` = 16#0001) with an extended code such as 16#0204, commonly associated with a connection request that timed out because the target did not respond. Extended codes are product- and version-specific, so use the module fault description and device manual.

#### Message Flow Through a Chassis

```mermaid
flowchart LR
    CPU["Controller CPU<br/>MSG instruction"] -->|"Backplane"| ENET["EtherNet/IP module"]
    ENET -->|"Ethernet<br/>TCP 44818"| NET["Network"]
    NET --> TGT["Target device<br/>CIP object"]
    TGT -->|"Response"| NET
    NET -->|"Response"| ENET
    ENET -->|"Result"| CPU
```

#### Triggering Pattern in Ladder Logic

The typical pattern is to run the instruction only while a request is active, and to clear the request when the transaction finishes. In text notation:

```text
Rung 0:  XIC(Read_Request) XIO(Msg_Read.EN) MSG(Msg_Read)
Rung 1:  XIC(Msg_Read.DN)  OTU(Read_Request)
Rung 2:  XIC(Msg_Read.ER)  [handle error: store Msg_Read.ERR and Msg_Read.EXERR, increment retry count] OTU(Read_Request)
```

The `XIO(Msg_Read.EN)` condition prevents re-triggering while a message is in progress. [Inference: exact re-arm behavior depends on the controller firmware, so test that `.DN` and `.ER` clear on the next enable as expected.]

#### Structured Text Pattern

In Structured Text the instruction is called as `MSG(tag)`. Its behavior follows the same enable semantics as the ladder instruction, so the call must be conditioned by logic that is held until the transaction ends. Check the instruction reference for your software version before relying on the following pattern.

```pascal
// Msg_Read : MESSAGE, configured as CIP Data Table Read
// nStep, nRetry, nLastErr, nLastExErr, bReadOk, bReadFail are illustrative controller tags

CASE nStep OF
    0:  // idle: wait for a request
        IF Read_Request AND NOT Msg_Read.EN AND NOT Msg_Read.EW THEN
            nRetry := 0;
            nStep  := 10;
        END_IF;

    10: // run the message while the step is active
        MSG(Msg_Read);
        IF Msg_Read.DN THEN
            bReadOk      := TRUE;
            Read_Request := FALSE;
            nStep        := 0;
        ELSIF Msg_Read.ER THEN
            nLastErr   := Msg_Read.ERR;
            nLastExErr := Msg_Read.EXERR;
            nRetry     := nRetry + 1;
            IF nRetry > 3 THEN
                bReadFail    := TRUE;
                Read_Request := FALSE;
                nStep        := 0;
            ELSE
                nStep := 15;      // pause one scan so the next call is a fresh enable
            END_IF;
        END_IF;

    15: nStep := 10;
END_CASE;
```

#### Sequencing Many Messages

- Controllers can process only a limited number of messages at once, and the communication module has its own buffers. Messages beyond the limit queue (`.EW` set) or fail.
- Run messages to the same target **one after another** with a sequencer, and stagger messages to different targets.
- Do not trigger messages continuously every scan for data that cyclic (implicit) I/O could deliver. Explicit messages have unbounded timing and consume device processing.
- Unconnected messages use shared **unconnected message buffers** in the controller or module (the count is configurable on some platforms), while cached connected messages use **connection resources**. Plan both budgets. [Inference: exact limits depend on controller and module models.]

#### Reading Controller Tags From Another Controller

For a CIP Data Table Read, the source is the remote tag name (for example, `Line1_Status`), the destination is a local tag of the identical type, and the element count is the number of array elements. Mismatched types give errors or misread data. Where continuous data is needed, produced/consumed tags (a cyclic mechanism) are usually preferable to repeated reads.

### Open Communication Blocks: Siemens Open User Communication

#### Instruction Set

| Instruction | Purpose |
| --- | --- |
| `TCON` | Establishes a connection using a connection description |
| `TDISCON` | Terminates a connection |
| `TSEND` / `TRCV` | Send and receive on an established TCP or ISO-on-TCP connection |
| `TUSEND` / `TURCV` | Send and receive UDP datagrams |
| `TSEND_C` / `TRCV_C` | Combined blocks that establish the connection, transfer data, and optionally terminate it |
| `T_CONFIG` | Configures the CPU's interface parameters (IP settings) from the program |
| `TMAIL_C` | Sends email through an SMTP server |

#### Connection Description

The connection parameters are stored in a structure (typically `TCON_IP_v4` on S7-1200/1500) located in a data block:

| Field | Meaning |
| --- | --- |
| `InterfaceId` | Hardware identifier of the CPU's Ethernet interface |
| `ID` | Connection ID used by `TSEND`, `TRCV`, and `TDISCON` to refer to this connection |
| `ConnectionType` | Protocol type: 11 (16#0B) for TCP, 19 (16#13) for UDP |
| `ActiveEstablished` | TRUE for the **active** (client) partner that opens the connection. FALSE for the **passive** (server) partner that listens |
| `RemoteAddress` | IPv4 address of the partner (four bytes). A passive server can use 0.0.0.0 with port 0 to accept any partner, where supported. |
| `RemotePort` | Partner TCP/UDP port |
| `LocalPort` | This device's port. A server must use a fixed, agreed port. |

Older families use other structures (for example, `TCON_Param`), so confirm the data type for the CPU in use.

#### Two Usage Styles

| Style | Blocks | Characteristics |
| --- | --- | --- |
| **All-in-one** | `TSEND_C`, `TRCV_C` | Less code. Connection setup happens inside the block. `CONT` = TRUE keeps the connection open after the transfer. Suited to simple, single-purpose links. |
| **Separate connection management** | `TCON`, `TSEND`, `TRCV`, `TDISCON` | More code, but gives explicit control of connection lifecycle, reconnect logic, and diagnostics. Recommended for bidirectional links and servers. [Inference: this is a common best practice, not a requirement.] |

#### Socket Lifecycle

```mermaid
sequenceDiagram
    participant C as PLC (active client)
    participant S as Partner (passive server)
    S->>S: TCON with ActiveEstablished FALSE, listen on LocalPort
    C->>S: TCON with ActiveEstablished TRUE, connect to RemoteAddress and RemotePort
    S-->>C: Connection accepted
    C->>S: TSEND request bytes
    S-->>C: TSEND response bytes (received by TRCV)
    Note over C,S: TRCV runs continuously with EN_R TRUE
    C->>S: TDISCON
    S-->>C: Connection closed
```

#### Key Block Parameters

| Block | Parameter | Notes |
| --- | --- | --- |
| `TSEND` | `REQ` (rising edge starts the job), `ID`, `LEN` (bytes), `DATA` (pointer to the send area) | `DONE` is TRUE when all data has been transferred to the TCP stack, not necessarily when the partner has processed it. |
| `TRCV` | `EN_R` (enable receive), `ID`, `LEN`, `ADHOC`, `DATA` | With `ADHOC` = FALSE, `LEN` bytes must arrive before `NDR` is set. With `ADHOC` = TRUE, the block returns whatever has arrived (up to the buffer size) and reports the byte count in `RCVD_LEN`. |
| `TCON` | `REQ`, `ID`, `CONNECT` | `CONNECT` points to the connection description. |
| `TDISCON` | `REQ`, `ID` | Closes the connection. |
| `TSEND_C` / `TRCV_C` | `CONT`, `CONNECT`, and the transfer parameters | `CONT` = FALSE terminates the connection after the job. |

Maximum transfer length per job and the number of simultaneous connections depend on the CPU family and firmware.

#### Common Status Values

These are representative values. Meanings are abbreviated, and the exact list is in the instruction help for the CPU and firmware.

| STATUS | Typical meaning |
| --- | --- |
| 16#7000 | No job in progress |
| 16#7001 | First call: job started |
| 16#7002 | Subsequent call: job running |
| 16#80A1 | Connection or port conflict, or connection not established |
| 16#80C3 | All connection resources in use |
| 16#80C4 | Temporary communication error |
| 16#8085 | Invalid length parameter |
| 16#8089 | `CONNECT` does not point to a valid connection description |

#### Example: SCL TCP Client

This function block opens a TCP connection as the client, sends a frame on request, receives data in ad-hoc mode, and recovers from errors with a retry delay. It is illustrative. Parameter names, the type of the data parameters, and memory-location rules for the `DATA` and `CONNECT` variables vary between CPU families and firmware versions.

```scl
FUNCTION_BLOCK "FB_TcpClient"
VAR_INPUT
    enable      : Bool;
    send        : Bool;                       // rising edge sends sendLen bytes
    sendLen     : UInt;
    interfaceId : HW_ANY;
    connId      : Word;
    remoteIp    : Array[1..4] of Byte;
    remotePort  : UInt;
END_VAR
VAR_OUTPUT
    connected   : Bool;
    sendDone    : Bool;                       // one-call pulse
    rxValid     : Bool;                       // one-call pulse
    rxLen       : UInt;
    error       : Bool;
    status      : Word;
END_VAR
VAR_IN_OUT
    txData : Array[0..255] of Byte;
    rxData : Array[0..255] of Byte;
END_VAR
VAR
    connParam : TCON_IP_v4;
    tcon      : TCON;
    tdiscon   : TDISCON;
    tsend     : TSEND;
    trcv      : TRCV;
    tonRetry  : TON_TIME;
    state     : Int;
    sendPrev  : Bool;
    reqConn   : Bool;
    reqDisc   : Bool;
    reqSend   : Bool;
END_VAR
VAR_TEMP
    i : Int;
END_VAR

#sendDone := FALSE;

CASE #state OF
    0:  // idle
        #connected := FALSE;
        IF #enable THEN
            #connParam.InterfaceId := #interfaceId;
            #connParam.ID := #connId;
            #connParam.ConnectionType := 11;            // TCP
            #connParam.ActiveEstablished := TRUE;       // client
            FOR #i := 1 TO 4 DO
                #connParam.RemoteAddress.ADDR[#i] := #remoteIp[#i];
            END_FOR;
            #connParam.RemotePort := #remotePort;
            #connParam.LocalPort := 0;                  // 0: CPU chooses, where supported
            #error := FALSE;
            #reqConn := TRUE;
            #state := 10;
        END_IF;

    10: // wait for connection
        IF #tcon.DONE THEN
            #reqConn := FALSE;
            #connected := TRUE;
            #state := 20;
        ELSIF #tcon.ERROR THEN
            #status := #tcon.STATUS;
            #error := TRUE;
            #reqConn := FALSE;
            #state := 80;
        END_IF;

    20: // connected: wait for send request or shutdown
        IF NOT #enable THEN
            #reqDisc := TRUE;
            #state := 70;
        ELSIF #send AND NOT #sendPrev THEN
            #reqSend := TRUE;
            #state := 30;
        END_IF;

    30: // wait for send completion
        IF #tsend.DONE THEN
            #reqSend := FALSE;
            #sendDone := TRUE;
            #state := 20;
        ELSIF #tsend.ERROR THEN
            #status := #tsend.STATUS;
            #error := TRUE;
            #reqSend := FALSE;
            #state := 80;
        END_IF;

    70: // orderly disconnect
        IF #tdiscon.DONE OR #tdiscon.ERROR THEN
            #reqDisc := FALSE;
            #connected := FALSE;
            #state := 0;
        END_IF;

    80: // error recovery: close connection, then wait before retrying
        #connected := FALSE;
        #reqSend := FALSE;
        #reqDisc := TRUE;
        IF #tdiscon.DONE OR #tdiscon.ERROR THEN
            #reqDisc := FALSE;
            #state := 85;
        END_IF;

    85: // retry delay
        IF #tonRetry.Q THEN
            #state := 0;
        END_IF;
END_CASE;

#sendPrev := #send;
#tonRetry(IN := (#state = 85), PT := T#5s);

// Blocks are called every scan, unconditionally
#tcon(REQ := #reqConn, ID := #connId, CONNECT := #connParam);
#tdiscon(REQ := #reqDisc, ID := #connId);
#tsend(REQ := #reqSend, ID := #connId, LEN := #sendLen, DATA := #txData);
#trcv(EN_R := #connected, ID := #connId, LEN := 0, ADHOC := TRUE, DATA := #rxData);

#rxValid := #trcv.NDR;
IF #trcv.NDR THEN
    #rxLen := #trcv.RCVD_LEN;
END_IF;
IF #trcv.ERROR AND #connected THEN
    #status := #trcv.STATUS;
    #error := TRUE;
    #state := 80;
END_IF;
```

**Output:** With a reachable server, `connected` becomes TRUE shortly after `enable`. A rising edge on `send` transfers `sendLen` bytes, `sendDone` pulses for one call, and each arriving chunk sets `rxValid` for one call with `rxLen` set to the number of received bytes. If the cable is pulled, the next failing job (or the receive block) reports an error, `error` becomes TRUE with the last `STATUS`, the connection is closed, and a reconnect is attempted after 5 s.

#### UDP Considerations

`TUSEND` and `TURCV` exchange datagrams. Each send is one datagram, and the receiver gets it whole or not at all. There is no connection, no delivery guarantee, and no ordering, so applications add sequence numbers and acknowledgements where they need reliability. UDP is common for broadcast, discovery, and status broadcasts.

#### S7 Communication: PUT and GET

`PUT` and `GET` write to and read from another Siemens CPU's memory without any program in the remote CPU. They need:

- A configured connection (an S7 connection in the network view, or the connection ID used by the instruction).
- On the **remote** CPU: the protection setting that permits access with PUT/GET from a remote partner. [Inference: this setting is a security-relevant opt-in and is off by default on current S7-1200/1500 firmware.]
- Standard (non-optimized) block access for any remote data block that is addressed by absolute address.
- Address pointers in the form `P#DB10.DBX0.0 BYTE 20` for `ADDR_1`, and local areas for `RD_1` (GET) or `SD_1` (PUT).

Both blocks are edge-triggered with `REQ` and report `NDR` (GET) or `DONE` (PUT), `ERROR`, and `STATUS`.

#### Modbus TCP Blocks

`MB_CLIENT` and `MB_SERVER` implement Modbus TCP over the open connection mechanism. `MB_CLIENT` takes `REQ`, `DISCONNECT`, `MB_MODE` (read or write), `MB_DATA_ADDR` (start address), `MB_DATA_LEN`, `MB_DATA_PTR`, and a `CONNECT` structure. Together, `MB_MODE` and `MB_DATA_ADDR` select the Modbus function code. Consult the instruction help for the mapping. Send requests one at a time per client connection instance.

### Other Platforms in Brief

| Platform | Notes |
| --- | --- |
| **Mitsubishi socket instructions** | The program opens a connection with `SP.SOCOPEN`, sends with `SP.SOCSND`, receives with `SP.SOCRCV`, and closes with `SP.SOCCLOSE`. Connection parameters are set in the module configuration, and completion bits report the result. |
| **Mitsubishi MC protocol / SLMP** | A request/response protocol for reading and writing device memory, in which the external system (or another PLC) is the client. Several frame formats exist (for example 1E, 3E, 4E), so match the format and the access code. |
| **Omron FINS and `CMND`** | `CMND` sends a FINS command to a node on a network and receives the response. FINS over UDP commonly uses port 9600 by default. `SEND` and `RECV` move data blocks between nodes. |
| **Beckhoff `Tc2_TcpIp`** | Socket blocks use an execute-edge pattern. `FB_SocketConnect` returns a socket handle used by `FB_SocketSend`, `FB_SocketReceive`, and `FB_SocketClose`. `FB_SocketListen` and `FB_SocketAccept` build servers. Blocks are called every cycle with `bExecute` controlling the job. |
| **Schneider `READ_VAR` / `WRITE_VAR` / `DATA_EXCH`** | Communication function blocks with an activation input, a management parameter array (including the target address and a timeout), and done/error status. `MBP_MSTR` provides Modbus services on supporting modules. |
| **Serial ASCII (Logix)** | The ASCII instructions work on the controller's serial port buffer: `ACB` returns the number of buffered characters, `ABL` finds a terminator, `ARD` and `ARL` read, `AWT` and `AWA` write, and `ACL` clears buffers. The port is configured for user (ASCII) mode with baud rate, parity, and termination characters. |
| **Serial point-to-point (Siemens)** | Blocks such as `Port_Config`, `Send_P2P`, and `Receive_P2P` operate on a communication module. Receive behavior (for example, end-of-message detection by delimiter, length, or timeout) is set with receive configuration. |

### Working With TCP Byte Streams

#### The Framing Problem

TCP delivers a **stream of bytes**. A single send of 100 bytes can arrive as one chunk of 100, two chunks of 40 and 60, or merge with the next message in a chunk of 180. A receive block that reports "data received" has **not** told you "one message received." Programs that assume one send equals one receive work on a bench and fail under load, on slow links, or after a network change.

| Framing method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Fixed length** | Every message has the same size, and the receiver waits for exactly that many bytes. | Simple, and works with non-ad-hoc `TRCV`. | Inflexible. A lost byte desynchronizes the stream permanently. |
| **Length prefix** | A header gives the payload length. | Efficient for binary protocols. | A corrupted length derails parsing, so add a start marker and checksum. |
| **Delimiter** | Messages end with a terminator (for example CR/LF or ETX). | Natural for ASCII protocols. | The payload must not contain the delimiter (or must escape it). |
| **Start marker, length, checksum** | A robust combination that allows resynchronization. | Recovers from garbage and partial frames. | Slightly more logic. |
| **Datagram (UDP)** | Each datagram is one message. | Boundaries are preserved. | No delivery guarantee. |

#### Accumulator Sizing

A receive accumulator must be able to hold one maximum-size frame plus one maximum-size received chunk, so that a frame split across chunks can always be completed:

$$N_{acc} \ge L_{frame,max} + L_{chunk,max} - 1$$

For a protocol with frames up to 258 bytes and a receive buffer of 256 bytes, $N_{acc} \ge 258 + 256 - 1 = 513$ bytes, so a 1024-byte accumulator is sufficient.

#### Example: Frame Parser in Structured Text

The frame format is: start byte `16#02`, one length byte $N$ (payload size, 0–255), $N$ payload bytes, and one checksum byte (XOR of the payload bytes). The parser accumulates received bytes, resynchronizes on the start byte, verifies the checksum, and delivers one frame per call. It makes no assumption that a logical operation `AND` short-circuits, so the accumulator has one spare element.

```pascal
FUNCTION_BLOCK FB_FrameParser
VAR_INPUT
    bNewData : BOOL;                         // pulse: aRx holds nRxLen new bytes
    aRx      : ARRAY[0..255] OF BYTE;
    nRxLen   : INT;
END_VAR
VAR_OUTPUT
    bFrameReady : BOOL;                      // one-call pulse per extracted frame
    aPayload    : ARRAY[0..254] OF BYTE;
    nPayloadLen : INT;
    nBadFrames  : UDINT;
    bOverflow   : BOOL;
END_VAR
VAR
    aAcc    : ARRAY[0..1024] OF BYTE;        // 1024 usable bytes plus one spare element
    nAcc    : INT;
    nStart  : INT;
    nRemove : INT;
    nLen    : INT;
    nFrame  : INT;
    i       : INT;
    bX      : BYTE;
END_VAR

bFrameReady := FALSE;

// 1. Append newly received bytes
IF bNewData AND nRxLen > 0 THEN
    IF nAcc + nRxLen <= 1024 THEN
        FOR i := 0 TO nRxLen - 1 DO
            aAcc[nAcc + i] := aRx[i];
        END_FOR
        nAcc := nAcc + nRxLen;
    ELSE
        nAcc := 0;                           // overflow: drop everything and resynchronize
        bOverflow := TRUE;
    END_IF
END_IF

// 2. Locate the start marker. Bytes before it are garbage.
nStart := 0;
WHILE nStart < nAcc AND aAcc[nStart] <> 16#02 DO
    nStart := nStart + 1;
END_WHILE
nRemove := nStart;

// 3. Try to extract one frame
IF nAcc - nStart >= 2 THEN
    nLen   := BYTE_TO_INT(aAcc[nStart + 1]);
    nFrame := nLen + 3;                      // start + length + payload + checksum
    IF nAcc - nStart >= nFrame THEN
        bX := 16#00;
        FOR i := 0 TO nLen - 1 DO
            bX := bX XOR aAcc[nStart + 2 + i];
        END_FOR
        IF bX = aAcc[nStart + 2 + nLen] THEN
            FOR i := 0 TO nLen - 1 DO
                aPayload[i] := aAcc[nStart + 2 + i];
            END_FOR
            nPayloadLen := nLen;
            bFrameReady := TRUE;
            nRemove := nStart + nFrame;      // consume the whole frame
        ELSE
            nBadFrames := nBadFrames + 1;
            nRemove := nStart + 1;           // skip this start byte and resynchronize
        END_IF
    END_IF
END_IF

// 4. Remove consumed bytes from the front of the accumulator
IF nRemove > 0 THEN
    FOR i := 0 TO nAcc - nRemove - 1 DO
        aAcc[i] := aAcc[i + nRemove];
    END_FOR
    nAcc := nAcc - nRemove;
END_IF
```

**Output:** If a sender transmits the frame `02 03 41 42 43 40` (start, length 3, payload "ABC", checksum 16#40) split as `02 03 41` followed by `42 43 40`, the first call leaves the bytes in the accumulator and produces nothing. After the second chunk arrives, `bFrameReady` pulses for one call with `nPayloadLen` = 3 and `aPayload` = `41 42 43`. If two frames arrive in one chunk, one frame is delivered per call, so call the parser every scan (with `bNewData` FALSE when there is no new data) until the accumulator is empty.

### Data Representation and Conversion

Communication problems that look like protocol faults are often representation mismatches between devices.

| Topic | Details |
| --- | --- |
| **Byte order** | Siemens CPUs store multi-byte values most-significant byte first (big-endian). Logix controllers store them least-significant byte first (little-endian). Network protocols define their own order (Modbus registers and TCP/IP header fields are big-endian). Convert explicitly when assembling or parsing raw frames. |
| **32-bit and floating-point values** | A 32-bit value spanning two 16-bit registers can have either word order, so confirm it against the partner's documentation. |
| **Strings** | A Siemens `STRING` holds a maximum-length byte and a current-length byte followed by characters. A Logix `STRING` holds a `DINT` length plus an 82-character array by default. A CODESYS-style string is null-terminated. Convert to a plain character array before sending. |
| **Booleans** | A `BOOL` may occupy a bit or a byte depending on platform and structure packing. Pack bits explicitly into words or bytes for transmission. |
| **Structures** | Padding and alignment differ by platform. Do not transmit a user-defined structure as raw memory between different platforms unless the layout is verified, and prefer explicit field-by-field serialization. [Inference: padding rules depend on the vendor and optimization settings.] |
| **Character encoding** | Assume ASCII unless the partner states otherwise. Terminators (`CR`, `LF`, `CR LF`) must match. |
| **Numeric text** | ASCII protocols carry numbers as text. Specify decimal separator, field width, and sign conventions. |

### Timing, Throughput, and Capacity

#### Polling Cycle With Sequential Messages

When $N$ messages run one at a time, each taking $T_{msg,i}$ and followed by a gap $T_{gap,i}$ (the sequencer's own delay), the time to refresh all data is:

$$T_{poll} = \sum_{i=1}^{N}\left(T_{msg,i}+T_{gap,i}\right)$$

If the controller and module run $K$ messages in parallel and the messages are similar, the refresh time is approximately:

$$T_{poll} \approx \left\lceil \frac{N}{K} \right\rceil T_{msg}$$

**Example:** 20 reads at an average of 35 ms each, executed one at a time with 5 ms between them:

$$T_{poll} = 20 \times (35 + 5) = 800\ \text{ms}$$

Running four messages in parallel changes the estimate to $\lceil 20/4 \rceil \times 35 = 175$ ms, provided the controller, module, and targets can sustain four concurrent transactions. [Inference: real concurrency limits and per-target serialization vary, so measure.]

#### Effective Data Rate

For a message carrying $L$ payload bytes with total transaction time $T_{msg}$:

$$R_{eff} = \frac{8L}{T_{msg}}$$

A 200-byte read taking 40 ms gives $R_{eff} = 8 \times 200 / 0.040 = 40$ kbit/s. This is tiny compared with the link speed because the time is dominated by processing and scheduling, not transmission. The practical way to raise throughput is to transfer **more data per message** (within the size limit) and to use **fewer, larger messages**.

#### Age of Received Data

The worst-case age of a value, from the moment it changes in the source to the moment the consuming logic uses it, is approximately:

$$T_{age} \approx T_{poll} + T_{net} + T_{scan}$$

where $T_{net}$ is the network and partner processing delay, and $T_{scan}$ is the period of the task that consumes the data. [Inference: this is a first-order bound that ignores retries and queueing.] If the process requires reaction in tens of milliseconds, message-based communication is the wrong tool, and cyclic (implicit) I/O or hardwired signals should be used.

#### Resource Budgets

| Resource | What to check |
| --- | --- |
| **Connections** | Maximum simultaneous connections per CPU and per communication module. Each open TCP link or cached message uses one. |
| **Concurrent jobs** | Maximum messages or blocks active at once, and message queue depth. |
| **Message size** | Maximum payload per message, per `TSEND`/`TRCV` job, and per UDP datagram (avoid IP fragmentation by staying below the path MTU, commonly 1500 bytes minus headers). |
| **Packets per second** | The module's processing limit, shared with I/O traffic. |
| **CPU load** | Communication runs in a service time slice. Heavy communication can lengthen scan time or starve other tasks, depending on the controller's configuration. |

### Reliability and Error Handling

#### Timeouts

Every transaction needs a **program-level watchdog** in addition to the transport timeouts. A job that never sets `DONE` or `ERROR` must not freeze the sequence. A rule of thumb is a watchdog of several times the typical transaction time plus allowance for jitter:

$$T_{wd} = k \cdot T_{typ} + T_{jitter}, \quad k \approx 3\ \text{to}\ 5$$

#### Retry With Backoff

After a failure, wait before retrying so a struggling partner is not flooded, and cap the delay:

$$T_n = \min\left(T_{max},\ T_0 \cdot 2^{n}\right)$$

With $T_0 = 1$ s and $T_{max} = 30$ s, successive retries wait 1, 2, 4, 8, 16, 30, 30 seconds. Count consecutive failures and raise an alarm when a threshold is crossed. Reset the counter on success.

#### Data Validity

- Keep a **status flag** and a **timestamp or age counter** with every value received by message.
- Do not use the last received value as if it were current after a communication failure. Flag it as stale, and apply the fail-safe action (hold, zero, or a configured safe value).
- For write operations, if a transaction times out, the partner may or may not have applied the write. Read back the value before retrying a non-idempotent action. [Inference: whether a repeat is safe depends on the service and the device.]
- Distinguish **no response** (connection or timeout error) from **negative response** (the partner replied with an error code). The first suggests a network or availability problem, the second a wrong address, service, or privilege.

#### Example: Vendor-Neutral Request Sequencer

This block runs a table of requests one at a time. It is decoupled from any vendor instruction. The application loads the parameters for the entry in `nIndex` into the communication block, and wires the block's `BUSY`, `DONE`, and `ERROR` outputs back to the sequencer.

```pascal
FUNCTION_BLOCK FB_CommSequencer
VAR_INPUT
    bEnable     : BOOL;
    nCount      : INT := 3;               // number of table entries (1..8)
    bBusy       : BOOL;                   // from the communication block
    bDone       : BOOL;
    bError      : BOOL;
    tTimeout    : TIME := T#2S;           // per-request watchdog
    nMaxRetries : INT := 2;
END_VAR
VAR_OUTPUT
    bReq        : BOOL;                   // to the communication block (one-scan pulse)
    nIndex      : INT := 1;               // entry the application should load
    bFault      : BOOL;                   // an entry exhausted its retries
    nFailed     : ARRAY[1..8] OF UDINT;   // failure counters per entry
END_VAR
VAR
    nState : INT := 0;
    nTry   : INT;
    tonWd  : TON;
END_VAR

bReq := FALSE;
tonWd(IN := (nState = 20), PT := tTimeout);

IF NOT bEnable THEN
    nState := 0;
    bFault := FALSE;
ELSE
    CASE nState OF
        0:  // idle: start when the communication block is free
            IF NOT bBusy THEN
                nTry := 0;
                nState := 10;
            END_IF;

        10: // issue the request as a one-scan pulse
            bReq := TRUE;
            nState := 20;

        20: // wait for the result
            IF bDone THEN
                nState := 40;
            ELSIF bError OR tonWd.Q THEN
                nState := 30;
            END_IF;

        30: // failure handling
            nFailed[nIndex] := nFailed[nIndex] + 1;
            nTry := nTry + 1;
            IF nTry <= nMaxRetries THEN
                nState := 35;
            ELSE
                bFault := TRUE;
                nState := 40;             // give up on this entry and move on
            END_IF;

        35: // wait until the block is free before retrying
            IF NOT bBusy THEN
                nState := 10;
            END_IF;

        40: // advance to the next table entry
            nIndex := nIndex + 1;
            IF nIndex > nCount THEN
                nIndex := 1;
            END_IF;
            nState := 0;
    END_CASE;
END_IF;
```

**Output:** With three table entries and a healthy partner, `nIndex` cycles 1, 2, 3, 1 and so on, with one request in flight at a time. If entry 2 fails three times in a row (the first attempt plus two retries), `nFailed[2]` increases by three, `bFault` becomes TRUE, and the sequencer continues with entry 3. A request that times out while the communication block is still busy waits in state 35 until the block is free. In a real design, also reset or abort the stuck block, using its reset input where one exists, so it cannot stay busy forever.

### Security

Message instructions and open communication blocks open network paths into the controller.

| Risk | Mitigation |
| --- | --- |
| Unauthenticated services (CIP explicit messaging, S7 `PUT`/`GET`, FINS, MC protocol, Modbus) | Place controllers in a segmented zone, and use firewalls that allow only required ports and source addresses. Enable protocol-level security (for example CIP Security) where the devices support it. |
| Open listening ports on a PLC acting as a TCP/UDP server | Use only the ports you need, and restrict the accepted remote address instead of accepting any partner. |
| Remote write access | Restrict write services, use controller-level protections where they exist, and keep `PUT`/`GET` access permissions disabled unless required. |
| Malformed or oversized input | Validate every length field against the buffer size before copying. Reject frames with unexpected lengths or bad checksums. Limit message rate. |
| Credentials or sensitive data in clear text | Standard TCP/UDP blocks do not encrypt. Use secure protocol options (TLS where supported) or an industrial VPN or gateway. |
| Unintended internet exposure | Never forward PLC ports directly through a perimeter firewall. Use a secure remote-access solution. |

### Testing and Troubleshooting

#### Test Tools

- A scripted test peer on a laptop: a TCP server or client that sends and echoes framed messages.
- Packet capture on a mirror port or an in-line tap, using Wireshark.
- A socket utility (such as `nc` or a terminal emulator that supports raw TCP) for quick manual checks.
- The PLC's online diagnostics: connection status, block `STATUS` values, module logs, and message error codes.

**Example: Python test server that sends framed messages**

```python
import socket
import time

HOST, PORT = "0.0.0.0", 2000

def make_frame(payload: bytes) -> bytes:
    xor = 0
    for b in payload:
        xor ^= b
    return bytes([0x02, len(payload)]) + payload + bytes([xor])

with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as srv:
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind((HOST, PORT))
    srv.listen(1)
    print("Waiting for the PLC to connect...")
    conn, addr = srv.accept()
    print("Connected:", addr)
    with conn:
        conn.settimeout(0.1)
        counter = 0
        while True:
            conn.sendall(make_frame(f"CNT={counter}".encode("ascii")))
            counter += 1
            try:
                data = conn.recv(1024)
                if not data:
                    print("PLC closed the connection")
                    break
                print("Received:", data.hex(" "))
            except socket.timeout:
                pass
            time.sleep(1.0)
```

**Output:** After the PLC connects, the console prints the PLC's address and then one line per second showing any bytes the PLC sent (as hexadecimal). The PLC receives a new frame every second with an increasing counter in the payload.

**Example: Wireshark display filters (illustrative)**

```text
tcp.port == 2000                      # custom TCP link
tcp.analysis.retransmission           # retransmitted segments (network quality)
tcp.flags.reset == 1                  # connections reset by a peer
tcp.analysis.zero_window              # a receiver that cannot accept data
enip || cip                           # EtherNet/IP encapsulation and CIP messages
s7comm                                # S7 communication traffic
modbus                                # Modbus TCP
```

Dissector field names depend on the Wireshark version, so confirm them in the version in use.

#### Symptom Table

| Symptom | Likely causes | What to check |
| --- | --- | --- |
| Block never leaves `BUSY` | Partner not reachable, block not called every scan, shared instance, missing reset after a fault | Cabling, ping, call structure, one instance per link, block reset input |
| Connection error immediately | Wrong IP address, port, or interface ID, local port in use, resource limit reached | Connection description, firewall, other connections using the same port or ID |
| `DONE` seen once, then nothing | `REQ` not reset, so no new rising edge | Reset `REQ` after completion |
| Received data is partial or concatenated | TCP stream treated as messages | Add framing and an accumulator |
| Works at first, fails after reconnect | Old connection not closed, resources not released, ID reuse | `TDISCON` handling, retry timing, partner connection limits |
| Values wrong by byte or word order | Endianness or register order mismatch | Convert explicitly, compare against the partner's documentation |
| `MSG` error 0x05 | Wrong class, instance, or attribute | Device manual, hexadecimal entry |
| `MSG` stuck in waiting | Path wrong, device offline, buffer limit exceeded | Path syntax, other messages in progress, buffer settings |
| PLC acting as server accepts only one client | One connection resource per partner | Allocate a connection ID per client, or redesign with a gateway |
| Communication stops after a firewall change | Required port blocked, idle timeouts on a middlebox | Firewall rules, keep-alive messages at the application level |
| Intermittent timeouts under load | Network congestion, controller communication time slice too small | Switch statistics, PLC communication load, increase timeouts and reduce rate |

### Choosing a Mechanism

| Need | Preferred mechanism |
| --- | --- |
| Regular, time-critical data exchange | Cyclic (implicit) I/O or produced/consumed data. Not messages. |
| Occasional parameter or diagnostic access | Message instruction (explicit messaging) |
| Read or write another controller's memory occasionally | `MSG` data table, `GET`/`PUT`, MC protocol, FINS |
| Exchange data with a computer, scanner, printer, or third-party device that speaks a custom TCP or UDP protocol | Open communication blocks with framing |
| Standard fieldbus protocol over TCP or serial (such as Modbus) | The vendor's protocol blocks, so the protocol is not reimplemented |
| Data to IT systems, cloud, or a historian | OPC UA, MQTT, or a gateway, where the controller or an edge device supports them |
| Serial device with an ASCII protocol | Serial ASCII or point-to-point instructions |

### Design Guidelines

- Choose the **highest-level mechanism that fits**. Use a standard protocol block before writing a custom socket protocol, and cyclic I/O before messages.
- Make every communication path **observable**: expose status, error codes, the number of failures, and a last-success time in tags that the HMI can display.
- Wrap each communication partner in a **reusable function block or add-on instruction** with a clean interface (enable, request, status, data) so connection handling, retries, and alarms are consistent.
- Define explicit behavior for **connection loss**: what outputs and setpoints do, which alarms are raised, and how reconnection works.
- Use **framing, length checks, and checksums** on every raw byte stream. Never assume one send equals one receive.
- **Size buffers** from the protocol's maximum message, not the typical one.
- Keep messages **small in number and large in content**, and group fields that change together.
- **Rate-limit** automatic retries and polling, and stagger sequences so many messages do not fire in the same scan.
- Isolate **non-time-critical** communication into a lower-priority task, and keep it from blocking control logic.
- **Document** each link: partner, IP address and port, protocol and framing, message formats, data types and byte order, rates, timeouts, and fail-safe behavior.
- Test with **fault injection**: pull cables, restart the partner, stop the partner's application, send garbage, and flood with data.

### Common Mistakes

| Mistake | Consequence | Prevention |
| --- | --- | --- |
| Calling a communication block only when needed | The job stalls or never completes | Call every scan and control it through inputs |
| Holding `REQ` TRUE permanently | The job runs once and never again | Reset `REQ` after completion to create a new edge |
| Ignoring `ERROR` and `STATUS` | Silent failures and stale data | Handle every outcome and log the codes |
| Treating TCP as a message protocol | Corrupted or lost messages | Add framing and an accumulator |
| No program watchdog | A hung job blocks the whole sequence | Add a timeout and a recovery action to every transaction |
| Reusing one block instance for several jobs | Corrupted internal state | One instance per link or job |
| Immediate, unlimited retries | Network and partner overload | Backoff and a retry limit |
| Triggering `MSG` continuously for live process data | Overloaded devices, jitter, unbounded latency | Use cyclic data for continuous values |
| Mismatched data types or byte order | Wrong values with no error | Explicit conversion and test with known values |
| Overlooking connection limits | Failure when a link is added later | Keep a connection and message budget |
| Leaving PUT/GET, open ports, or write services unrestricted | Unauthorized access | Segment, filter, and disable unused access |

**Key Points**

- Message instructions (such as the Logix `MSG`) perform one explicit transaction against a remote object. Open communication blocks (such as the Siemens `TCON`/`TSEND`/`TRCV` family and Beckhoff socket blocks) give the program control of TCP, UDP, or serial transport.
- All of them are **asynchronous**. The program observes progress through `BUSY`, `DONE`, `ERROR`, and `STATUS` (or the equivalent control tag bits) over many scans.
- Function-block style instructions start on a rising edge, must be called every scan, and need `REQ` reset between jobs.
- TCP is a byte stream, so any custom protocol needs framing, length validation, and resynchronization.
- Message timing is unbounded and relatively slow. Use cyclic I/O for time-critical data, and use fewer, larger messages for bulk exchange.
- Every link needs a program-level watchdog, retry with backoff, stale-data handling, and defined fail-safe behavior.
- Respect connection, message, buffer, and packet-rate budgets of the controller and communication module.
- Byte order, string formats, and structure layouts differ between platforms and cause many apparent protocol failures.
- Open ports and unauthenticated message services widen the attack surface, so segment the network, restrict sources, and disable unused access.

**Conclusion**

Message instructions and open communication blocks give a PLC program the flexibility to exchange data on demand with other controllers, devices, and computers, and to speak protocols that no I/O configuration covers. Their asynchronous, error-prone nature calls for disciplined patterns: edge-triggered handshakes, one block instance per link, strict framing on byte streams, explicit timeouts and retries, visible diagnostics, and a clear policy for stale data and connection loss. Combined with capacity planning and sound network security, these patterns turn ad hoc communication code into a dependable part of the control system.

**Next Steps**

- Explicit and implicit messaging in CIP, and when to choose each
- Producer/consumer messaging for cyclic controller-to-controller data
- Modbus TCP and Modbus RTU client/server programming
- Protocol gateways and converters for legacy devices
- Building reusable communication add-on instructions and function block libraries
- OPC UA client/server and MQTT publishing from PLCs and edge devices
- Serial communication programming (RS-232/RS-485 ASCII protocols and handshake lines)
- Industrial network security with IEC 62443 zones, conduits, and CIP Security
- Network diagnostics with Wireshark and controller diagnostic buffers