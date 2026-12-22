## Web Server, OPC UA, and Data Logs


### Overview

Siemens S7-1200 and S7-1500 CPUs include three built-in services that expose or record process data without extra hardware or gateway software:

| Service | Purpose | Access Method | Typical Consumer |
| --- | --- | --- | --- |
| **Web Server** | Browser-based diagnostics, tag monitoring, file access and custom user pages | HTTPS (and optionally HTTP) on port 443 or 80 | Technicians, maintenance staff, mobile devices |
| **OPC UA Server** | Platform-independent, secure, semantically rich data exchange | Binary protocol `opc.tcp://` (default port 4840) | SCADA, MES, historians, cloud gateways, third-party PLCs |
| **Data Logs** | Persistent time-series and record storage in CSV files on the CPU load memory or memory card | Program instructions, then file download through the Web Server or an external transfer | Quality records, traceability, commissioning, troubleshooting |

**Key Points**

- Availability and limits (number of sessions, number of nodes, logging file size, supported OPC UA profiles, user page features) depend on the CPU family, firmware version and TIA Portal version. [Unverified] Always confirm the exact values in the manual and data sheet of the target CPU.
- All three services consume CPU resources (communication load, memory, cycle time impact). They should be sized and tested, not simply enabled everywhere.
- All three services open the CPU to the network. Security configuration (certificates, users, access levels, firewalls) is part of the configuration, not an afterthought.

(svg_diagram) Overview of the three services on a CPU:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-label="CPU Services Overview (svg_diagram)">
<title>CPU Services Overview (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="270" y="100" width="240" height="130" rx="6" />
<rect x="285" y="125" width="210" height="30" rx="3" />
<rect x="285" y="165" width="210" height="30" rx="3" />
<rect x="285" y="200" width="210" height="22" rx="3" />
<rect x="30" y="50" width="140" height="44" rx="4" />
<rect x="30" y="145" width="140" height="44" rx="4" />
<rect x="30" y="240" width="140" height="44" rx="4" />
<rect x="610" y="50" width="140" height="44" rx="4" />
<rect x="610" y="145" width="140" height="44" rx="4" />
<rect x="610" y="240" width="140" height="44" rx="4" />
<line x1="170" y1="72" x2="270" y2="140" marker-end="url(#arrowSvc)" />
<line x1="170" y1="167" x2="270" y2="180" marker-end="url(#arrowSvc)" />
<line x1="270" y1="211" x2="170" y2="262" marker-end="url(#arrowSvc)" />
<line x1="510" y1="140" x2="610" y2="72" marker-end="url(#arrowSvc)" />
<line x1="510" y1="180" x2="610" y2="167" marker-end="url(#arrowSvc)" />
<line x1="510" y1="211" x2="610" y2="262" marker-end="url(#arrowSvc)" />
</g>
<g fill="currentColor" font-family="monospace" font-size="13" text-anchor="middle">
<text x="390" y="24" font-size="15" font-weight="bold">CPU services (svg_diagram)</text>
<text x="390" y="118" font-size="12">S7-1500 CPU</text>
<text x="390" y="145">Web Server</text>
<text x="390" y="185">OPC UA Server</text>
<text x="390" y="216" font-size="12">Data logs, files</text>
<text x="100" y="76">Browser</text>
<text x="100" y="171">OPC UA client</text>
<text x="100" y="266">Download tool</text>
<text x="680" y="76" font-size="12">Diagnostics, tags</text>
<text x="680" y="171" font-size="12">Nodes, methods</text>
<text x="680" y="266" font-size="12">CSV, archives</text>
</g>
</svg>

---

### Web Server

#### Concept

The Web Server is an HTTP/HTTPS server embedded in the CPU firmware. It serves a set of **standard pages** built into the firmware and optionally **user-defined pages** that the engineer creates. It needs no PC software beyond a browser.

#### Standard Pages

| Page | Content |
| --- | --- |
| Start page | CPU type, order number, firmware version, operating mode, and status LEDs |
| Identification | Hardware and firmware identification data of the CPU and modules |
| Diagnostic buffer | Time-stamped diagnostic events of the CPU |
| Module information | Status of modules and distributed I/O stations |
| Alarms | Active alarms and program alarms |
| Communication | Interface status and connection resources |
| Variable status | Online view of tags, with optional write access (with the right user rights) |
| Watch tables | Monitoring and modifying tag lists defined in the project |
| Data logs | Listing, download and deletion of data log files |
| User files | Browsing and downloading files stored on the CPU |
| Online backup | Creation of a CPU backup from the browser. [Unverified] Available on selected CPUs and versions |
| Filebrowser | Access to the file system area exposed by the CPU |

The exact set and names of pages depend on the CPU and firmware.

#### Enabling and Configuring the Web Server

1. Open the CPU properties and select **Web server**.
2. Enable **Activate web server on all modules of this device**.
3. Choose the access method: **HTTPS only** is the recommended mode. HTTP (unencrypted) can be enabled for legacy use on a trusted network only.
4. Select a **certificate** for HTTPS (the CPU's automatically generated certificate or a certificate managed in the Global Security settings). A browser shows a warning when the certificate is not issued by a trusted authority.
5. Define **web server users** and their rights.
6. Optionally select the **Standard pages**, add **user-defined pages**, and configure **entry page** and **language**.
7. Compile and download the hardware configuration.

[Unverified] On some CPUs a CPU stop is needed after changing web server settings, depending on version.

#### Users and Access Levels

Web server users are defined in the project with a name, a password and a set of access rights. Typical rights:

| Right | Effect |
| --- | --- |
| Read tag values | View values in the Variable status and user pages |
| Write tag values | Change values from the browser |
| Query diagnostic data | Open the diagnostic buffer and module pages |
| Change operating mode | Switch the CPU between RUN and STOP |
| Download files | Retrieve data logs and user files |
| Delete files | Delete data logs and user files |
| Flash LEDs | Locate the device |
| Backup and restore | Perform CPU backups. [Unverified] Depends on the CPU |

An unauthenticated **Everybody** (anonymous) user can be granted limited rights, such as reading the start page. Avoid giving this user any write or file rights.

**Key Points**

- Grant the minimum rights needed. A user who can write tags and change the operating mode can stop the machine.
- Use long, unique passwords and a separate user per person or role, so that actions can be traced.
- Do not publish the CPU's web server to the internet. Place it behind a firewall or VPN.

#### User-Defined Web Pages

A user-defined page is a set of static files (HTML, CSS, JavaScript, images) prepared by the engineer. TIA Portal packages these into **DB data blocks** that the CPU serves. Dynamic content is inserted using **AWP commands**, special comment-like tags inside the HTML that the CPU replaces with live values at request time.

**Setup steps:**

1. Create the page content in a folder, with an entry file such as `index.html`.
2. In the Web server settings, add the folder under **User-defined pages** and select the default HTML page.
3. Click **Generate blocks**. TIA Portal creates the control and fragment data blocks and sets the DB numbers.
4. Compile and download. Optionally call the `WWW` instruction in the program to initialize the pages and the control block.

**Common AWP commands:**

| Command | Purpose |
| --- | --- |
| `:=<tag name>:` | Reads a tag value and inserts it in the page |
| `<!-- AWP_In_Variable Name='"tag name"' -->` | Declares an input field bound to a tag |
| `<!-- AWP_Out_Variable Name='"tag name"' -->` | Declares an output value (read) bound to a tag |
| `<!-- AWP_Enum_Def Name="..." Values='...' -->` | Defines an enumeration for text lookup |
| `<!-- AWP_Start_Loop ... -->` and `<!-- AWP_End_Loop -->` | Repeats a section for array elements (version-dependent) |

[Unverified] Exact syntax and loop support differ by CPU family and firmware version, so refer to the Web server function manual.

**Example: A Simple Status Page**

```html
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <title>Tank Status</title>
</head>
<body>
  <h1>Tank 1</h1>
  <p>Level: :="Tank1".Level: %</p>
  <p>Temperature: :="Tank1".Temp: &deg;C</p>
  <p>Pump running: :="Tank1".PumpOn:</p>
  <form method="post">
    <!-- AWP_In_Variable Name='"Tank1".Setpoint' -->
    <input type="text" name='"Tank1".Setpoint' value=':="Tank1".Setpoint:'>
    <input type="submit" value="Apply">
  </form>
</body>
</html>
```

Dynamic values refresh only when the page is reloaded. For live updates, use JavaScript that periodically reloads a fragment, or the web API described next. Test the page in more than one browser.

#### Web API (Web Server Interface)

On S7-1500 CPUs of recent firmware versions, the Web Server also offers a **Web API**, a JSON-RPC style interface over HTTPS. It allows external applications to log in, read and write PLC tags, browse the project, and call other functions.

```text
POST https://<cpu-ip>/api/jsonrpc
Content-Type: application/json

{"jsonrpc":"2.0","id":1,"method":"Api.Login",
 "params":{"user":"apiuser","password":"********"}}
```

The reply contains a session token that is sent with later requests in the `X-Auth-Token` header. A typical read call uses `PlcProgram.Read` with the tag name as a parameter.

[Unverified] Method names, the available operations and the supported CPUs vary by firmware version, so refer to the Web API documentation for the CPU in use.

**Key Points**

- The Web API makes it possible to build dashboards or scripts without OPC UA, but it uses a request/response model that does not push data. Polling rate should be limited.
- Each logged-in session uses a communication resource. Log out when finished.

#### Web Server Limits and Load

- The Web Server runs as a low-priority communication task. Heavy browsing slows page loads, and it can contribute to the communication load that is set as a percentage of the cycle in the CPU properties.
- A small number of simultaneous sessions is supported. [Unverified] The number depends on the CPU, so check the data sheet.
- Large file downloads, such as big data logs, take time and use bandwidth.

---

### OPC UA

#### Concept

**OPC UA (Unified Architecture)**, standardized as IEC 62541, is a platform-independent communication standard. Unlike classic OPC, it does not depend on Windows DCOM. It combines transport, security and an information model so that clients can browse what a server offers and interpret the data semantically.

| Element | Description |
| --- | --- |
| Server | Offers data and functions as an **address space**. The CPU can act as a server |
| Client | Connects to a server to read, write, subscribe and call methods. A CPU can also act as a client on supported versions |
| Address space | A graph of **nodes** (objects, variables, methods, types) |
| Node | A unit in the address space with a **NodeId**, attributes and references |
| Namespace | A scope that qualifies NodeIds. Namespace 0 holds the OPC UA base. Others hold vendor or companion specification content |
| Session | An authenticated client connection to a server |
| Subscription and monitored item | The client asks the server to report value changes at a sampling and publishing interval |
| Method | A callable function on the server |
| Endpoint | The URL, security policy and message security mode that a server accepts |

#### Services Commonly Used

| Service | Use |
| --- | --- |
| Browse | Walk the address space |
| Read / Write | Single access to attributes such as the value |
| Subscribe (CreateSubscription, CreateMonitoredItems) | Receive changes without polling |
| Call | Invoke a method |
| HistoryRead | Read historical values, if the server supports history. [Unverified] Not a typical feature of a PLC server |

#### Security Model

OPC UA security has several layers:

| Layer | Meaning |
| --- | --- |
| Security policy | The algorithm suite used for signing and encryption, for example `Basic256Sha256` and newer variants. Older policies such as `None` and `Basic128Rsa15` are deprecated or not recommended |
| Message security mode | `None`, `Sign` or `SignAndEncrypt` |
| Application authentication | Each application has an **application instance certificate**. Server and client must trust each other's certificates |
| User authentication | Anonymous, user name and password, or user certificate |
| Access rights | Per-node read/write rights |

Recommended practice is `SignAndEncrypt` with a modern policy, trusted certificates on both sides, and named users. Allow the `None` policy and anonymous access only for isolated tests.

#### Enabling the OPC UA Server on a CPU

1. In the CPU properties, open **OPC UA**, then **Server**.
2. Enable **Activate OPC UA server**.
3. Review the **Server address** (`opc.tcp://<cpu-ip>:4840`), the port, and the application name.
4. Under **Security**, select the allowed **security policies** and enable only the required ones.
5. Under **User authentication**, choose whether to permit **guest authentication** and configure the users. Users can be taken from the web server users or from the user management of the project. [Unverified] The user model varies by version and CPU.
6. Open **Global security settings** and make sure the server certificate is generated and, if required, signed by a certificate authority of the plant.
7. Compile and download.
8. Add the client's certificate to the CPU trust list, or have the CPU accept it after the first connection, depending on the configured policy. A client that is not trusted is rejected.

[Unverified] Some versions require a license for OPC UA server use on S7-1500 or limit it by the number of runtime client connections. For S7-1200 and ET 200SP CPUs, availability depends on version and may need a license. Check the licensing documentation.

#### Exposing Data

Data is made visible in one of two ways.

**Method A: Data blocks and tags (server interface).** Mark each element of a PLC data block, or a whole data block or global tag, as visible in the OPC UA server. Each element then appears as a node under the PLC's node tree. Access is set per node (read, write, or both) through the **Accessible from OPC UA** and **Writable from OPC UA** attributes in the tag properties.

**Method B: Server interface (companion specification).** A **server interface** is an XML structure (a **SIMATIC NodeSet** or a companion specification such as **OPC UA for Machinery** or **PackML**) that defines the information model. The engineer maps the model's variables to PLC tags. A client that knows the companion specification can then rely on a standard data layout instead of PLC-specific node names. [Unverified] Which companion specifications can be imported depends on the TIA Portal version and the CPU.

**Example: Node Addressing**

| Item | Example |
| --- | --- |
| Endpoint URL | `opc.tcp://192.168.0.1:4840` |
| NodeId of a DB tag, string identifier | `ns=3;s="Tank1"."Level"` |
| NodeId type | Numeric (`i=`), string (`s=`), GUID (`g=`), opaque (`b=`) |

Namespace index `ns=3` is typical for the PLC's program data in many projects, but the index is assigned by the server. A client should look the index up by the namespace URI at session start rather than hard-coding it.

**Example: Python Client with the `asyncua` Library**

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.0.1:4840"

async def main():
    client = Client(url=URL)
    client.set_user("opcuser")
    client.set_password("********")
    # Security setup (certificate and key files are assumed to exist)
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem"
    )
    async with client:
        ns = await client.get_namespace_index("http://www.siemens.com/simatic-s7-opcua")
        node = client.get_node(f'ns={ns};s="Tank1"."Level"')
        value = await node.read_value()
        print("Level:", value)

        # Subscription example
        class Handler:
            def datachange_notification(self, node, val, data):
                print("Changed:", val)

        sub = await client.create_subscription(500, Handler())
        await sub.subscribe_data_change(node)
        await asyncio.sleep(10)

asyncio.run(main())
```

The namespace URI and the string syntax of the NodeId are typical. Verify them by browsing the real server, because they can differ. The library is third-party and must be installed on the client side.

**Subscription timing.** A client asks for a **sampling interval** (how often the server checks the value) and a **publishing interval** (how often the server sends accumulated changes). The CPU enforces a minimum sampling interval. [Unverified] The value depends on the CPU and version. For slow process values, a sampling interval of 500 ms to 1 s is usually enough and reduces the load.

```mermaid
sequenceDiagram
    participant Cl as OPC UA Client
    participant Sv as CPU OPC UA Server
    Cl->>Sv: GetEndpoints
    Sv-->>Cl: Endpoints with security policies
    Cl->>Sv: OpenSecureChannel (certificate exchange)
    Sv-->>Cl: Secure channel established
    Cl->>Sv: CreateSession and ActivateSession (user identity)
    Sv-->>Cl: Session active
    Cl->>Sv: Browse or Read
    Sv-->>Cl: Nodes and values
    Cl->>Sv: CreateSubscription and CreateMonitoredItems
    Sv-->>Cl: Publish responses on value change
    Cl->>Sv: CloseSession
```

#### OPC UA Methods

The CPU server can offer **methods** that a client calls, such as a function to start a batch with parameters. In TIA Portal, a method is generated from a function block or function in the server interface. The client passes input arguments and receives output arguments. [Unverified] Support and the supported parameter data types depend on the CPU and version.

#### OPC UA Client on the CPU

On S7-1500 CPUs of suitable versions, the program can act as an OPC UA **client** with instructions such as `OPC_UA_Connect`, `OPC_UA_NodeGetHandleList`, `OPC_UA_ReadList`, `OPC_UA_WriteList`, `OPC_UA_MethodCall` and `OPC_UA_Disconnect`. This lets a PLC read data from another OPC UA server, for example a different CPU, a robot or an instrument. [Unverified] Names, parameters and availability change between instruction versions.

**Example: Sequence of Client Instructions**

1. Call `OPC_UA_Connect` with the server URL, security settings and the session identity. Wait for `done`, and store the connection ID.
2. Call `OPC_UA_NodeGetHandleList` to resolve the NodeIds to handles once.
3. Call `OPC_UA_ReadList` or `OPC_UA_WriteList` with the handles at the required rate.
4. Call `OPC_UA_Disconnect` when the connection is no longer needed, or on error, before reconnecting.

Use a **state machine** in the program to handle connection loss, retries and a back-off time between attempts.

#### Sizing and Performance

| Factor | Guidance |
| --- | --- |
| Number of nodes | Expose only the data a client needs. Do not publish entire data blocks without a reason |
| Subscriptions | Prefer subscriptions to cyclic reads. Group monitored items in a few subscriptions |
| Sampling interval | Use the slowest interval the process allows |
| Number of sessions | Each session reserves resources. [Unverified] The limit depends on the CPU, so check the data sheet |
| Data type size | Arrays and structures create many nodes or large messages. Keep them compact |

**Key Points**

- OPC UA is the preferred interface for SCADA, MES and cloud connectors, because of its security and the standardized information model.
- Make certificate handling a planned task. Expired or untrusted certificates are the most common cause of OPC UA connection failures.
- Do not allow write access from OPC UA to safety-relevant or machine-critical tags unless it is intended and secured.

---

### Data Logs

#### Concept

A **data log** is a file in CSV (comma-separated values) format that the CPU creates and fills from the user program. Each log has a name and a header that defines its columns. The program appends records, and the CPU stores them in the **load memory**, usually on a SIMATIC Memory Card. Data logs survive a power cycle and a CPU restart, within the limits of the memory card.

| Property | Description |
| --- | --- |
| Format | Text CSV with a header line and one line per record |
| Storage | Load memory, normally on the SIMATIC Memory Card. [Unverified] Behavior without a card differs by CPU |
| Structure | A **record structure** (a template with the fields) defines the columns. Allowed field types include Bool, Byte, Int, DInt, Real, String, Time, DTL (date and time) and others, depending on version |
| Capacity | A **maximum number of records** and a log **name** are given when the log is created |
| Access | By the program with instructions, and by users through the Web Server or the file system on the card |
| Behavior when full | Either **overwrite the oldest record** (ring buffer) or **stop logging**, depending on how the log is created |

#### Instructions

| Instruction | Function |
| --- | --- |
| `DataLogCreate` | Creates a new log file with a name, a record structure, a maximum number of records, and a mode |
| `DataLogOpen` | Opens an existing log, so records can be written. A log ID is returned and used by the other instructions |
| `DataLogWrite` | Writes one record. The record contents are taken from a structure tag |
| `DataLogClear` | Deletes all records but keeps the log. [Unverified] Behavior on a large log can take several cycles |
| `DataLogClose` | Closes the log |
| `DataLogDelete` | Deletes the log file |
| `DataLogNewFile` | Creates a new file when the current one is closed or full. Used to roll over files |

These are asynchronous instructions. They execute over several program cycles and report with `BUSY`, `DONE` and `ERROR` bits, and a `STATUS` code. Call each instruction until `BUSY` is false, and use one instruction call at a time per log. [Unverified] The exact parameter names and the supported field types vary by version, so confirm them in the online help.

#### Record Layout

The column layout is defined by the structure of the record tag. For example, a UDT named `LogRecord`:

| Element | Type |
| --- | --- |
| Timestamp | DTL |
| BatchID | String[16] |
| Temperature | Real |
| Pressure | Real |
| Alarm | Bool |

The resulting CSV file looks like this:

```text
Timestamp,BatchID,Temperature,Pressure,Alarm
2026-11-10 13:42:00.000,B-1001,72.4,2.31,FALSE
2026-11-10 13:42:05.000,B-1001,72.6,2.30,FALSE
```

The exact header, the separator character and the timestamp format depend on the CPU and the regional settings. [Unverified] Confirm by downloading a sample file.

#### Example: Logging Cycle (SCL State Machine)

```pascal
// Static: state : Int, logId : DWord, rec : "LogRecord" (UDT)
// Static instances: createLog : DataLogCreate, openLog : DataLogOpen, writeLog : DataLogWrite
// Static: timer : TON_TIME, trigger : Bool, edge : R_TRIG

#timer(IN := TRUE, PT := T#5s);
#trigger := #timer.Q;
IF #trigger THEN
    #timer(IN := FALSE, PT := T#5s);   // restart the timer on the next call
END_IF;

CASE #state OF
    0:  // Create the log (an error here can mean that the file already exists, which is acceptable)
        #createLog(REQ := TRUE,
                   RECORDS := 10000,
                   FORMAT := 16#0001,      // data log format code, see the instruction help
                   NAME := 'TankLog',
                   HEADER := #rec);
        IF NOT #createLog.BUSY THEN
            #createLog(REQ := FALSE);
            #state := 10;
        END_IF;

    10: // Open the log and get its ID
        #openLog(REQ := TRUE, NAME := 'TankLog');
        IF #openLog.DONE THEN
            #logId := #openLog.ID;
            #openLog(REQ := FALSE);
            #state := 20;
        ELSIF #openLog.ERROR THEN
            #openLog(REQ := FALSE);
            #state := 90;
        END_IF;

    20: // Wait for the trigger, then write a record
        IF #trigger THEN
            #rec.Timestamp   := "SystemTime";
            #rec.BatchID     := "Batch".ID;
            #rec.Temperature := "Tank1".Temp;
            #rec.Pressure    := "Tank1".Pressure;
            #rec.Alarm       := "Tank1".Alarm;
            #state := 30;
        END_IF;

    30: // Write the record
        #writeLog(REQ := TRUE, ID := #logId, DATA := #rec);
        IF NOT #writeLog.BUSY THEN
            #writeLog(REQ := FALSE);
            #state := 20;
        END_IF;

    90: // Error handling: report and retry later
        "Diag".LogError := TRUE;
        #state := 0;
END_CASE;
```

This is an outline to show the control flow. The instruction parameters differ by version, so adapt the names and the `FORMAT` values to the instruction help. Each asynchronous instruction needs the pattern *raise `REQ`, wait until it is no longer busy, then clear `REQ`*.

**Key Points**

- Write at a rate and a record size that fit the card. A record every 100 ms with 100 bytes consumes about 860 MB per day, which is far more than a typical logging area.
- A memory card has a limited number of write cycles. [Unverified] Frequent writes shorten its life, so use industrial-grade cards and log only what is needed.

#### Capacity Estimate

For $N_f$ fields with an average of $b$ bytes of text each and a log rate of $r$ records per second, the storage per day is approximately

$$S_{day} = N_f \times b \times r \times 86400$$

**Worked example.** A record with 5 fields at an average of 12 characters, written once per 5 seconds ($r = 0.2$):

$$S_{day} = 5 \times 12 \times 0.2 \times 86400 \approx 1.04\ \text{MB per day}$$

Over 365 days, that is about 380 MB. The `RECORDS` limit defines the number of records, so a log set to 10,000 records fills in about 14 hours at this rate (10,000 records at 0.2 records per second is 50,000 seconds). Use file rollover, or set a larger limit, when longer retention is required.

#### File Management Strategies

| Strategy | Description | When to Use |
| --- | --- | --- |
| Ring buffer | The log overwrites the oldest records when full | Troubleshooting data, "last N records" |
| Stop when full | Logging stops until the log is cleared | Records that must never be overwritten, with an operator action to export |
| Daily or batch files | A new file per day or batch, named by the program | Traceability, easy export and archiving |
| Export and delete | An external system downloads the file, then deletes it | Long-term archives outside the PLC |

#### Retrieving Data Logs

| Method | Description |
| --- | --- |
| Web Server Data logs page | A user with the right rights lists, downloads and deletes the files in the browser |
| Web API or HTTP download | A script downloads the CSV file from the CPU. [Unverified] Available on selected versions |
| FTP or SFTP | Available through the file services of some CPUs and modules. [Unverified] Support varies |
| Memory card reader | The card is removed and read on a PC. The CPU should be in STOP, and the data on the card follows the CPU's file structure |
| Program-based transfer | The PLC pushes the data to a server, for example through an OPC UA client, a database connection, or an MQTT/HTTP client. [Unverified] Support depends on CPU and version |

**Key Points**

- Download and delete files in a controlled sequence, so that no records are lost when the log is cleared.
- Do not remove the memory card while the CPU is running.

---

### Choosing Between the Services

| Requirement | Best Fit | Reason |
| --- | --- | --- |
| A technician needs diagnostics from a phone | Web Server | No software, standard browser |
| A simple dashboard on a tablet | Web Server user page | Static page and AWP tags |
| A scripted external application reading tags | Web API or OPC UA | Structured access with authentication |
| A SCADA or MES system reading hundreds of values | OPC UA | Subscriptions, security, standard interface |
| Vendor-independent machine data exchange | OPC UA with a companion specification | Common information model |
| Recording values over time on the PLC | Data logs | Built-in, survives restarts |
| Long-term archives and trends | External historian (via OPC UA) | PLC storage is limited |
| Production traceability on a batch basis | Data logs with daily or batch files | CSV export for downstream systems |

```mermaid
flowchart TD
    A["Data or access need"] --> B{"Human with a browser?"}
    B -- "Yes" --> C["Web Server standard pages or user pages"]
    B -- "No" --> D{"System-to-system exchange?"}
    D -- "Yes" --> E{"Need security and semantic model?"}
    E -- "Yes" --> F["OPC UA server or client"]
    E -- "Simple scripted access" --> G["Web API"]
    D -- "No" --> H{"Need local record keeping?"}
    H -- "Yes" --> I["Data logs on the memory card"]
    H -- "No" --> J["Re-evaluate the requirement"]
```

---

### Security Hardening

| Area | Recommendation |
| --- | --- |
| Network | Place the CPU in a protected zone. Allow ports 443 (HTTPS) and 4840 (OPC UA) only from the required clients. Block them from the internet |
| Encryption | Use HTTPS and OPC UA `SignAndEncrypt`. Disable HTTP and the `None` policy unless needed |
| Certificates | Use certificates from a plant CA where possible. Plan expiry dates and renewal |
| Users | Disable anonymous access. Use named users with minimum rights. Remove default or demo users |
| CPU protection | Set an access level and a password for the CPU, so that a web or OPC UA user cannot reach engineering functions |
| Unused services | Disable any service that is not used |
| Updates | Keep CPU firmware current, test the updates before deployment, and review security advisories of the vendor |
| Monitoring | Review the diagnostic buffer and network logs for failed logins and unusual sessions |

[Unverified] Available security features and recommended settings change with firmware generations. Always check the current security guideline of the manufacturer.

---

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Browser cannot open the web server | Web server disabled, wrong protocol or port, firewall, IP in a different subnet | Check the CPU settings, use `https://`, verify the IP and routing |
| Browser shows a certificate warning | The CPU certificate is not trusted by the browser | Install the plant CA certificate, or add the CPU certificate as trusted |
| Login fails | Wrong user, missing rights, locked account | Check the user table in the project, and download the configuration again |
| User page shows no values | Wrong AWP syntax, wrong tag name or missing access right, DBs not downloaded | Check the tag names and quoting, regenerate the blocks, download again |
| Web server slow | High communication load, many sessions, large pages | Reduce sessions and page size, adjust the communication load setting |
| OPC UA client cannot connect | Server disabled, firewall, security policy mismatch, untrusted certificate | Check the endpoint URL, trust the certificate on both sides, enable a common policy |
| Connection works, but node not found | Tag is not marked as accessible, namespace index differs, tag renamed | Browse the address space, use the namespace URI, check the OPC UA attributes |
| Write to a node fails | The node is read-only, the user has no write right, optimized access issue | Enable write access on the tag and grant user rights |
| Subscription data delayed | Large publishing interval, communication load, too many items | Reduce items, adjust intervals |
| Data log not created | Memory card missing or full, write-protected, invalid name or structure | Check the card, the free space, the name, the structure |
| `DataLogWrite` returns an error | Log not open, log ID wrong, structure mismatch, memory card issue | Reopen the log, check the record structure and the status code |
| Log file stops growing | Log full in the stop-when-full mode | Clear or roll over the file, or use the ring buffer mode |

---

### Best Practices

- Define the purpose of each interface first: diagnostics (Web Server), integration (OPC UA) or records (Data Logs).
- Expose the minimum data and the minimum rights. Document the exposed nodes and pages.
- Use HTTPS and secure OPC UA policies everywhere, with a certificate plan that covers renewal.
- Keep the user program tolerant of interface failures: a lost OPC UA connection or a full memory card should raise an alarm, not stop the machine.
- Use structures (UDTs) for logged records, so that the layout stays consistent over program versions.
- Test the load: enable all intended services, run the clients and watch the cycle time and the communication load before commissioning.
- Add timestamps and batch or machine identifiers to every log record, so the data can be correlated later.
- Export logs to an external system on a schedule. Do not use the PLC as a long-term archive.
- Include certificates, user lists and the web page sources in the project archive and in the backup procedure.

**Conclusion**

The Web Server, OPC UA and Data Logs add diagnostics, integration and record keeping directly to the CPU. The Web Server gives people a simple browser view and a controlled set of pages. OPC UA gives systems a secure, standardized way to browse, read, write and subscribe to data. Data logs keep time-stamped records on the memory card for quality and troubleshooting. A robust implementation limits what is exposed, uses encryption and named users, sizes the load and the storage, and exports data to external systems. Because support and limits depend on the CPU, firmware and TIA Portal version, verify each function against the documentation of the specific hardware.

**Hands-On Exercises**

1. Enable the Web Server with HTTPS on a CPU, create two users with different rights, and verify what each user can see and change.
2. Build a user-defined page that displays three tags and lets a user change one setpoint. Check the page in two browsers.
3. Enable the OPC UA server, expose one data block, and connect with a client such as UaExpert. Browse the nodes, read a value, and create a subscription with a 1 s sampling interval.
4. Establish a secure OPC UA connection using `SignAndEncrypt`, and observe what happens when the client certificate is not trusted, and when it is trusted.
5. Write a data log state machine that records a temperature value every 10 seconds. Download the file through the Web Server and open it in a spreadsheet.
6. Calculate the daily storage use of your log, and design a rollover strategy for 30 days of retention.

**Related Topics**

- OPC UA companion specifications (Machinery, PackML) and information modeling
- OPC UA PubSub and TSN for controller-to-controller communication
- OPC UA client instructions and connection state machines
- Certificate management, global security settings and user management in TIA Portal
- MQTT and cloud connectivity from the PLC
- SIMATIC Memory Card handling, load memory and file system access
- Recipes and archive files on the memory card
- Industrial network security (zones and conduits, IEC 62443)
- SCADA and historian integration (WinCC, third-party historians)
- Communication load and cycle time analysis