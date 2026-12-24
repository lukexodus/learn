## CSV and File Based Logging


### Overview

File-based logging records PLC data as files on a storage medium instead of in a database or historian. The most common format is Comma-Separated Values (CSV), a plain-text table in which each line is a record and fields are separated by a delimiter. Other formats include tab-delimited text, JSON, XML, and binary files.

Typical uses include:

- **Machine-level logs:** production counts, cycle times, quality results, fault history, and parameter change records written directly by the controller.
- **Data transfer:** exporting data for engineering analysis in spreadsheets, MATLAB, Python, or statistical tools.
- **Offline or isolated machines:** equipment with no network connection that stores data locally for later retrieval.
- **Fallback buffering:** a local file that holds records while a database or network link is unavailable.
- **Recipe and configuration exchange:** CSV recipe files loaded into the controller.
- **Compliance and audit trails:** time-stamped records that must be retained, sometimes with integrity protection.

File logging has low infrastructure cost and is simple to inspect, but it lacks transactions, indexing, and relational integrity, so reliability and housekeeping must be designed deliberately.

**Key Points**

- A file log is a sequential, append-oriented structure. Design for appending, rotating, and retaining files, not editing them in place.
- Storage media have finite capacity and finite write endurance. Every logging design needs a retention policy.
- Writing files from a controller is typically a lower-priority, asynchronous task. Platform behavior varies, so confirm how the vendor's file functions interact with the scan cycle.

### File Logging Compared with Other Approaches

| Characteristic | CSV / File Logging | Relational Database | Historian |
| --- | --- | --- | --- |
| Setup effort | Very low | Moderate | Moderate to high |
| Human readability | Direct (text editor, spreadsheet) | Needs a query tool | Needs a client |
| Query capability | None built in | Full SQL | Time-range and tag queries |
| Concurrent access | Poor | Good | Good |
| Data integrity | Manual (checksums, naming) | Transactions, constraints | Built-in buffering and quality |
| Scalability | Limited, depends on file count and size | High | Very high |
| Network dependency | Optional | Required | Required |
| Typical location | Controller memory card, USB, HMI, gateway PC | Server | Server |

### Architecture Options

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 330" role="img" aria-label="File logging architecture options (svg_diagram)" font-family="Arial, Helvetica, sans-serif">
<title>File Logging Architecture Options (svg_diagram)</title>
<rect width="1000" height="330" fill="#ffffff" />
<text x="500" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#12233f">File Logging Architecture Options (svg_diagram)</text>
<rect x="30" y="90" width="150" height="100" rx="8" fill="#eef3fb" stroke="#2b4a7a" stroke-width="2" />
<text x="105" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">PLC</text>
<text x="105" y="147" text-anchor="middle" font-size="12" fill="#12233f">Log buffer,</text>
<text x="105" y="163" text-anchor="middle" font-size="12" fill="#12233f">file function blocks</text>
<rect x="300" y="50" width="170" height="70" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="385" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">A. Local media</text>
<text x="385" y="100" text-anchor="middle" font-size="12" fill="#12233f">SD card / USB / internal</text>
<rect x="300" y="140" width="170" height="70" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="385" y="170" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">B. Network share</text>
<text x="385" y="190" text-anchor="middle" font-size="12" fill="#12233f">SMB / FTP / SFTP</text>
<rect x="300" y="230" width="170" height="70" rx="8" fill="#e8f5e9" stroke="#2e6b3a" stroke-width="2" />
<text x="385" y="260" text-anchor="middle" font-size="13" font-weight="bold" fill="#12233f">C. Gateway / HMI</text>
<text x="385" y="280" text-anchor="middle" font-size="12" fill="#12233f">Writes files on behalf of PLC</text>
<rect x="640" y="90" width="150" height="100" rx="8" fill="#fff4e0" stroke="#a66a00" stroke-width="2" />
<text x="715" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">File Server</text>
<text x="715" y="147" text-anchor="middle" font-size="12" fill="#12233f">Archive, rotation,</text>
<text x="715" y="163" text-anchor="middle" font-size="12" fill="#12233f">backup</text>
<rect x="850" y="90" width="130" height="100" rx="8" fill="#fff4e0" stroke="#a66a00" stroke-width="2" />
<text x="915" y="125" text-anchor="middle" font-size="14" font-weight="bold" fill="#12233f">Analysis</text>
<text x="915" y="147" text-anchor="middle" font-size="12" fill="#12233f">Spreadsheet, Python,</text>
<text x="915" y="163" text-anchor="middle" font-size="12" fill="#12233f">BI import</text>
<line x1="182" y1="120" x2="298" y2="85" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<line x1="182" y1="140" x2="298" y2="175" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<line x1="182" y1="160" x2="298" y2="255" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<line x1="472" y1="175" x2="638" y2="150" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<line x1="472" y1="255" x2="638" y2="165" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<line x1="472" y1="85" x2="638" y2="135" stroke="#2b4a7a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrf)" />
<text x="560" y="86" text-anchor="middle" font-size="11" fill="#12233f">manual / scheduled copy</text>
<line x1="792" y1="140" x2="848" y2="140" stroke="#2b4a7a" stroke-width="2" marker-end="url(#arrf)" />
<text x="500" y="318" text-anchor="middle" font-size="13" font-style="italic" fill="#12233f">Choose the architecture by network availability, security policy, and retention needs.</text>
</svg>

| Option | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| A. Local media | The PLC writes to an SD card, USB drive, or internal flash | No network needed, simple | Limited capacity, flash wear, physical retrieval |
| B. Network share or FTP/SFTP | The PLC or its gateway pushes files to a server | Centralized storage | Needs network, credentials, and error handling |
| C. Gateway or HMI logging | A PC, edge device, or HMI reads tags and writes files | Rich formatting, rotation, and compression | Extra device to manage |

Capabilities differ widely by platform. Examples (verify against current vendor documentation):

| Platform | Typical Approach |
| --- | --- |
| Rockwell Logix | Logging through FactoryTalk software or third-party gateways. Some controllers with SD cards support limited file features, but direct CSV writing from ladder logic is generally not a standard function. |
| Siemens S7-1200/1500 | Data logs (CSV files) through the `DataLogCreate`, `DataLogOpen`, `DataLogWrite`, `DataLogClose` instructions, stored in the CPU load memory or on a memory card. Files are retrievable through the web server or a memory card reader. |
| Beckhoff TwinCAT 3 | Standard Tc2_System and file access function blocks (such as `FB_FileOpen`, `FB_FileWrite`, `FB_FileClose`) in the PLC runtime on an industrial PC. |
| CODESYS-based runtimes | The `CAA File` library or runtime-specific file functions, with availability dependent on the runtime and target. |
| Omron NJ/NX | SD card file operations through Sysmac Studio instructions. |
| Mitsubishi MELSEC | Data logging functions on certain CPU and module families, writing CSV to an SD card. |
| Ignition, other SCADA | Scripting (for example Python/Jython) or report tools can write files on the gateway. |

### CSV Format Fundamentals

#### Structure

A CSV file is a text file with:

1. An optional header row with column names.
2. One record per line.
3. Fields separated by a delimiter (comma by default).
4. Lines terminated by a line break (CRLF or LF).

```csv
timestamp_utc,machine_id,product_code,quantity,cycle_time_ms,result,temperature_c
2026-11-17T08:02:11.250Z,M07,PN-4410,1,4210,PASS,72.4
2026-11-17T08:02:15.480Z,M07,PN-4410,1,4230,PASS,72.6
2026-11-17T08:02:19.610Z,M07,PN-4411,1,4130,FAIL,73.1
```

#### Common CSV Rules (RFC 4180)

RFC 4180 describes common CSV conventions, but real-world files vary, so a reader should be tolerant.

- A field containing the delimiter, a double quote, or a line break must be enclosed in double quotes.
- A double quote inside a quoted field is escaped by doubling it (`""`).
- All records should have the same number of fields.

```csv
timestamp_utc,machine_id,message
2026-11-17T08:05:00Z,M07,"Door open, cycle held"
2026-11-17T08:06:12Z,M07,"Operator note: ""jam"" cleared"
```

#### Delimiter and Locale Issues

| Issue | Description | Recommendation |
| --- | --- | --- |
| Decimal comma | Some locales use `,` as the decimal separator, which conflicts with comma delimiters | Use a period for decimals in machine-written files, or use `;` as the delimiter and document it |
| Spreadsheet import | A spreadsheet may interpret the file using the operating system's regional settings | Use ISO 8601 timestamps and explicit import settings |
| Character encoding | Non-ASCII text can appear garbled | Use UTF-8 and state it, noting that some older tools expect a BOM or a specific code page |
| Line endings | CRLF versus LF mismatches | Choose one convention and document it |
| Leading zeros | A spreadsheet can drop them from fields like `00123` | Treat identifiers as text on import, or quote and prefix them as the consuming tool requires |

### Designing a Log Record

#### Recommended Fields

| Field | Purpose | Example |
| --- | --- | --- |
| `timestamp_utc` | When the event occurred, in UTC | `2026-11-17T08:02:11.250Z` |
| `record_id` | Monotonic sequence number for gap and duplicate detection | `5021` |
| `machine_id` | Source equipment | `M07` |
| Event or measurement fields | The payload | `quantity`, `result`, `temperature_c` |
| `recipe_id` / `batch_id` | Context for traceability | `R-118` |
| `operator_id` | Who was logged in, where required | `OP-42` |
| `fw_version` | Software version, useful for audits | `3.2.1` |
| `quality` or `valid` | Whether the value was trustworthy | `GOOD` |

#### Design Rules

- Use a fixed column order for the life of a file format. If columns change, change the file name pattern or add a format version.
- Include a header row in every file, including each file produced by rotation.
- Use ISO 8601 UTC timestamps, which sort correctly as text.
- Record state codes as short stable strings or integers with a documented table.
- Keep each record on one line. Strip or replace line breaks inside text fields.
- Store engineering units in the header (for example `temperature_c`) instead of per record.

### Timestamps and Clock Management

- Log in UTC to avoid duplicated or missing hours at daylight-saving transitions.
- Synchronize the controller clock with NTP or PTP where supported. Without synchronization, a controller's real-time clock can drift. The drift rate depends on the hardware.
- Where the controller exposes only local time, record the UTC offset or convert explicitly.
- For events whose exact moment matters, capture the timestamp at the event, not when the record is written to the file.

A useful log also records time discontinuities. If a clock is corrected during operation, write a marker record so that analysis tools can interpret the discontinuity:

```csv
2026-11-17T08:30:00.000Z,M07,CLOCK_SYNC,offset_ms=-340
```

### Logging Strategies

#### Trigger Types

| Trigger | When It Logs | Best For |
| --- | --- | --- |
| Periodic (time-based) | Every fixed interval | Trends, regular sampling |
| On event | When a signal changes or completes | Part completion, alarms, state changes |
| On change with deadband | When a value moves by more than a threshold | Slowly varying analog values |
| Batch or cycle-based | At start, end, or defined phases of a cycle | Batch reports, test results |
| On demand | When requested by an operator or external system | Diagnostics, snapshots |

#### Deadband Logic

For analog on-change logging, a sample is written when the value differs from the last logged value by more than a threshold $\Delta$:

$$|x_n - x_{last}| > \Delta$$

#### Estimating File Size

$$S = R \cdot L \cdot t$$

where $R$ is the record rate in records per second, $L$ is the average line length in bytes, and $t$ is the logging duration in seconds.

**Example**

A machine writes one record every 2 seconds ($R = 0.5$ records/s) with an average line of 90 bytes. For a day ($t = 86400$ s):

$$S = 0.5 \cdot 90 \cdot 86400 = 3{,}888{,}000 \text{ bytes} \approx 3.9 \text{ MB/day}$$

That is about 1.4 GB per year for one machine, so even small logs need a retention plan when many machines are involved.

### File Naming and Rotation

#### Naming Conventions

Use names that sort chronologically and identify the source:



```
M07_production_20261117.csv
M07_production_20261117_0600.csv      (shift-based)
M07_alarms_202611.csv                 (monthly)
```

Guidelines:

- Put the date in `YYYYMMDD` order so lexicographic sorting equals chronological sorting.
- Include the machine or line identifier.
- Avoid characters that are illegal on the target file system (for example `:` on Windows, so avoid `HH:MM` in file names).
- Respect the file system's name-length limits, which are tight on some embedded file systems (for example 8.3 names on older FAT implementations). Test on the actual target.

#### Rotation Policies

| Policy | Trigger | Notes |
| --- | --- | --- |
| Time-based | Hour, shift, day, week, month | Most predictable and easiest to archive |
| Size-based | File reaches a size limit | Protects against oversized files that tools cannot open |
| Record-count-based | N records written | Useful for fixed-size batches |
| Event-based | New batch, lot, or recipe | Aligns files with traceability units |

A common combination is daily rotation with a size ceiling that forces an early rotation and adds a sequence suffix (`_001`, `_002`).

```mermaid
flowchart TD
    A[Log trigger fires] --> B[Build CSV line in buffer]
    B --> C{File open?}
    C -- No --> D[Create file and write header]
    C -- Yes --> E{Rotation condition met?}
    D --> F[Append line]
    E -- Yes --> G[Close file, start new file with header]
    E -- No --> F
    G --> F
    F --> H{Write OK?}
    H -- Yes --> I[Flush and update status]
    H -- No --> J[Set fault, retry or buffer in memory]
    J --> K{Retry limit reached?}
    K -- Yes --> L[Raise alarm, stop logging safely]
    K -- No --> F
```

### Implementation in IEC 61131-3 Structured Text

The sample below shows a vendor-neutral pattern: a ring buffer accepts records at scan-cycle speed, and a write state machine moves them to the file system when file operations are free. File function names are placeholders. Replace them with the platform's actual file blocks, such as the CODESYS `CAA File` functions, TwinCAT `FB_File*` blocks, or Siemens `DataLog*` instructions.

#### Data Structures

```iecst
TYPE LogRecord :
STRUCT
    RecordId       : UDINT;
    TimestampUtcMs : LINT;           // UTC milliseconds since 1970-01-01
    MachineId      : STRING[7];
    ProductCode    : STRING[15];
    Quantity       : DINT;
    CycleTimeMs    : DINT;
    ResultCode     : INT;            // 0 = PASS, 1 = FAIL, 2 = REWORK
    TemperatureC   : REAL;
END_STRUCT
END_TYPE
```

#### Formatting a CSV Line

Number-to-string conversion functions differ by platform. The example shows the structure using generic conversion calls.

```iecst
FUNCTION_BLOCK FB_FormatCsv
VAR_INPUT
    Rec : LogRecord;
END_VAR
VAR_OUTPUT
    Line : STRING(255);
END_VAR
VAR
    ResultText : STRING[7];
END_VAR

CASE Rec.ResultCode OF
    0: ResultText := 'PASS';
    1: ResultText := 'FAIL';
    2: ResultText := 'REWORK';
ELSE
    ResultText := 'UNKNOWN';
END_CASE

// Build "timestamp,machine,product,qty,cycle,result,temp$R$N"
// UtcMsToIso8601, DINT_TO_STRING, and REAL_TO_STRING are platform-specific helpers.
Line := CONCAT(UtcMsToIso8601(Rec.TimestampUtcMs), ',');
Line := CONCAT(Line, CONCAT(Rec.MachineId, ','));
Line := CONCAT(Line, CONCAT(Rec.ProductCode, ','));
Line := CONCAT(Line, CONCAT(DINT_TO_STRING(Rec.Quantity), ','));
Line := CONCAT(Line, CONCAT(DINT_TO_STRING(Rec.CycleTimeMs), ','));
Line := CONCAT(Line, CONCAT(ResultText, ','));
Line := CONCAT(Line, REAL_TO_STRING(Rec.TemperatureC));
Line := CONCAT(Line, '$R$N');     // CRLF; adjust to the platform's escape syntax
END_FUNCTION_BLOCK
```

#### Buffered Writer State Machine

```iecst
VAR
    Buf          : ARRAY[0..199] OF LogRecord;
    Head, Tail   : INT;
    Count        : INT;
    Overflow     : BOOL;
    State        : INT := 0;
    CurrentLine  : STRING(255);
    FileName     : STRING(80);
    FileOpen     : BOOL;
    RetryCount   : INT;
    FileFault    : BOOL;
    NewEvent     : BOOL;       // pulse set by the machine logic
    EventRec     : LogRecord;
    NewEventEdge : R_TRIG;
END_VAR

// 1. Enqueue (runs every scan, never waits on file I/O)
NewEventEdge(CLK := NewEvent);
IF NewEventEdge.Q THEN
    IF Count < 200 THEN
        Buf[Head] := EventRec;
        Head  := (Head + 1) MOD 200;
        Count := Count + 1;
    ELSE
        Overflow := TRUE;      // records lost: alarm
    END_IF
END_IF

// 2. Dequeue and write (non-blocking state machine)
CASE State OF
    0: // Idle
        IF Count > 0 AND NOT FileFault THEN
            FileName := BuildFileName(Buf[Tail].TimestampUtcMs);   // e.g. M07_production_YYYYMMDD.csv
            State := 10;
        END_IF

    10: // Open (append), create header if new
        // FileOpenAppend(...) is a placeholder for the platform's open call.
        // When Done: if the file did not exist, write the header, else go to 30.
        // When Error: RetryCount := RetryCount + 1; State := 90;
        ;

    30: // Format the oldest record into CurrentLine
        // FB_FormatCsv(Rec := Buf[Tail], Line => CurrentLine);
        State := 40;

    40: // Write the line
        // FileWrite(...)  When Done: State := 50;  When Error: State := 90;
        ;

    50: // Pop the record only after a successful write
        Tail  := (Tail + 1) MOD 200;
        Count := Count - 1;
        RetryCount := 0;
        IF Count > 0 THEN
            State := 30;       // write several records per open
        ELSE
            State := 60;
        END_IF

    60: // Close (flushes the data to the medium)
        // FileClose(...)  When Done: State := 0;
        ;

    90: // Error handling
        IF RetryCount >= 3 THEN
            FileFault := TRUE;     // alarm: logging stopped
            State := 0;
        ELSE
            State := 10;           // retry after a delay timer
        END_IF
END_CASE
```

**Key Points**

- A record leaves the buffer only after a confirmed successful write.
- File function blocks on most platforms are asynchronous. Their `Busy`, `Done`, and `Error` outputs must be evaluated across multiple scans, so the logic is a state machine and not a single call.
- Never place file operations in a high-priority or safety task. Use a low-priority or background task where the platform supports it.
- Choose the buffer size so that it covers the longest expected medium or network interruption at the peak event rate.
- Closing the file flushes the data. Behavior of write caching on a given file system varies, so test what happens when power is lost mid-write.

### Writing Files Through a Gateway (Python Example)

When the PLC lacks file functions, a gateway can read tags and produce CSV files. The example uses an OPC UA client library. Node identifiers depend on the PLC's server configuration.

```python
import asyncio
import csv
import os
from datetime import datetime, timezone
from pathlib import Path

from asyncua import Client

OPC_URL = "opc.tcp://plc01.plant.local:4840"
LOG_DIR = Path("/data/plc_logs")
NS = "ns=3;s="
FIELDS = ["timestamp_utc", "machine_id", "quantity", "cycle_time_ms", "temperature_c"]


def log_path(now: datetime) -> Path:
    return LOG_DIR / f"M07_production_{now:%Y%m%d}.csv"


def append_row(row: dict) -> None:
    now = datetime.now(timezone.utc)
    path = log_path(now)
    path.parent.mkdir(parents=True, exist_ok=True)
    new_file = not path.exists()
    # newline="" avoids doubled line breaks on Windows; UTF-8 is explicit
    with open(path, "a", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=FIELDS)
        if new_file:
            writer.writeheader()
        writer.writerow(row)
        f.flush()
        os.fsync(f.fileno())       # push data to the storage device


async def main():
    async with Client(url=OPC_URL) as plc:
        qty = plc.get_node(f"{NS}Line1.Quantity")
        cyc = plc.get_node(f"{NS}Line1.CycleTimeMs")
        tmp = plc.get_node(f"{NS}Line1.TemperatureC")
        while True:
            row = {
                "timestamp_utc": datetime.now(timezone.utc).isoformat(timespec="milliseconds"),
                "machine_id": "M07",
                "quantity": await qty.read_value(),
                "cycle_time_ms": await cyc.read_value(),
                "temperature_c": await tmp.read_value(),
            }
            append_row(row)
            await asyncio.sleep(2)


asyncio.run(main())
```

Notes:

- Python's `csv` module applies quoting rules automatically, which avoids common manual formatting errors.
- `os.fsync` reduces the chance of data loss on power failure at the cost of throughput. [Inference] Whether the cost matters depends on the storage device and record rate.
- This gateway timestamps on arrival. For exact event time, read a PLC-side timestamp instead.

### Reading and Analyzing CSV Logs

#### Python (pandas)

```python
import pandas as pd

df = pd.read_csv(
    "M07_production_20261117.csv",
    parse_dates=["timestamp_utc"],
    dtype={"machine_id": "string", "product_code": "string"},
)

# Hourly summary
hourly = (df.set_index("timestamp_utc")
            .resample("1h")
            .agg(parts=("quantity", "sum"),
                 avg_cycle_ms=("cycle_time_ms", "mean"),
                 avg_temp=("temperature_c", "mean")))

# Quality rate
quality = (df["result"] == "PASS").mean() * 100
print(hourly)
print(f"First-pass quality: {quality:.2f}%")
```

#### Merging a Day of Files

```python
from pathlib import Path
import pandas as pd

files = sorted(Path("/data/plc_logs").glob("M07_production_202611*.csv"))
df = pd.concat((pd.read_csv(f, parse_dates=["timestamp_utc"]) for f in files),
               ignore_index=True)
df = df.drop_duplicates(subset=["timestamp_utc", "machine_id"]).sort_values("timestamp_utc")
```

#### Bulk Load into a Relational Database

Files are often loaded into SQL after the fact:

```sql
-- PostgreSQL
COPY production_event_staging (event_ts, machine_id, product_code, quantity,
                               cycle_time_ms, result, temperature_c)
FROM '/data/plc_logs/M07_production_20261117.csv'
WITH (FORMAT csv, HEADER true);
```

Other engines provide equivalents (`BULK INSERT` in SQL Server, `LOAD DATA INFILE` in MySQL).

### Reliability and Data Integrity

| Risk | Consequence | Mitigation |
| --- | --- | --- |
| Power loss during write | Truncated or corrupt last line | Write complete lines, flush and close regularly, validate on read, use a UPS where appropriate |
| Storage full | Writes fail, logs stop | Monitor free space, rotate and archive, alarm at a threshold |
| Flash wear on SD/USB media | Media failure over time | Batch writes, avoid very frequent small appends, use industrial-grade media, monitor health where supported |
| Media removed during write | File system damage | Provide an eject or "safe remove" request with a status bit, and close files first |
| Concurrent access (PLC writing while a user copies) | Partial copy, locked file | Rotate files on a schedule and copy only closed files, or copy snapshots |
| Duplicate records after retry | Inflated counts | Include `record_id` and de-duplicate on load |
| Missing records | Gaps in analysis | Use sequence numbers and a gap-detection check |
| Clock changes | Out-of-order timestamps | UTC logging, sync markers, sort on load |
| Tampering | Compromised audit trail | Restrict write access, add checksums or signatures, store copies off the machine |

#### Gap and Duplicate Detection

```python
import pandas as pd

df = pd.read_csv("M07_production_20261117.csv")
df = df.sort_values("record_id")
gaps = df[df["record_id"].diff() > 1]
dups = df[df.duplicated("record_id", keep=False)]
print(f"Gaps: {len(gaps)}  Duplicates: {len(dups)}")
```

#### Integrity Protection

Compute a hash of each closed file and store it in a manifest. This helps detect later modification.



```
sha256sum M07_production_20261116.csv >> manifest_202611.sha256
```

For regulated environments, a plain hash is not enough on its own, because someone who can change the file can often change the manifest. Keep the manifest in a separate, access-controlled location or use digital signatures. Applicable requirements (for example FDA 21 CFR Part 11 audit trail and electronic record rules) must be assessed for the specific application.

### Transferring Files

| Method | Notes |
| --- | --- |
| USB or SD card | Manual, no network, but needs a safe-eject procedure |
| FTP | Widely supported on controllers, but sends credentials and data unencrypted, so avoid it on untrusted networks |
| SFTP / FTPS | Encrypted alternatives, supported by fewer controllers |
| SMB / network share | Convenient on Windows environments, with SMB version and security policy as the main concerns |
| HTTP/web server download | Some controllers expose logs through an embedded web server |
| Gateway pull | A gateway fetches files from the PLC and forwards them to a server |

Transfer practices:

- Copy only closed files, never the file currently being written.
- Move or rename after a verified transfer, and keep a transfer log.
- Verify the file size or hash after copy.
- Use a temporary name during upload and rename on completion, so consumers never read a half-copied file.

### Retention, Archiving, and Housekeeping

- Define retention by data class, for example 30 days locally on the machine, 1 year on a file server, and longer in an archive where regulations require it.
- Delete or archive oldest files first when free space falls below a threshold.
- Compress older files (ZIP or gzip). Text CSV usually compresses well, though the ratio depends on the data.
- Keep a directory structure that scales, such as `/logs/<machine>/<year>/<month>/`, to avoid directories with tens of thousands of files, which slows listing on some embedded file systems.
- Document who owns each log, how long it is kept, and how it is destroyed.

```iecst
// Housekeeping trigger concept (Structured Text)
IF FreeSpacePercent < 10.0 THEN
    LogSpaceWarning := TRUE;         // alarm to the HMI
END_IF
IF FreeSpacePercent < 5.0 THEN
    DeleteOldestRequest := TRUE;     // handled by the platform's file-delete logic
END_IF
```

### Other File Formats

| Format | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- |
| CSV / TSV | Simple, universal | No data types, no nesting | Tabular logs |
| JSON / JSON Lines | Nested structure, self-describing | Larger, less friendly to spreadsheets | Edge-to-cloud pipelines |
| XML | Schema validation, mature tooling | Verbose | Batch reports, regulatory exchange |
| Binary | Compact, fast | Needs a custom reader, vendor-specific | High-rate captures |
| Parquet and similar columnar formats | Compact, fast analytics | Not written directly by most PLCs | Gateway-side archival |

JSON Lines stores one JSON object per line, so it retains the append-friendly property of CSV:

```json
{"ts":"2026-11-17T08:02:11.250Z","machine":"M07","qty":1,"cycle_ms":4210,"result":"PASS"}
{"ts":"2026-11-17T08:02:15.480Z","machine":"M07","qty":1,"cycle_ms":4230,"result":"PASS"}
```

### Security Considerations

- Remove or restrict default FTP and web server access on controllers, and require authentication.
- Use encrypted transfer protocols where the platform supports them.
- Grant write access to the log directory only to the logging process, and read access only to the collecting account.
- Do not log secrets (passwords, tokens) into files.
- Treat CSV files opened in spreadsheets with caution. A text field that begins with `=`, `+`, `-`, or `@` can be interpreted as a formula by spreadsheet software (CSV injection). If operator-entered text is logged, sanitize leading characters (for example by prefixing a single quote or space) before export.
- Segment the network so that file servers collecting plant data sit in an operations zone, not directly exposed to enterprise or internet networks.

### Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| File not created | Wrong path, missing directory, write protection, or no media | Check path syntax for the platform, media status, and permissions |
| Header repeated mid-file | Header written on every open instead of only for new files | Check file existence before writing the header |
| Columns shift in a spreadsheet | Unquoted comma in a text field or locale delimiter mismatch | Quote text fields, use period decimals, or set the import delimiter |
| Garbled characters | Encoding mismatch | Write UTF-8 and import with the matching setting |
| Missing last records after power loss | Data was still in a write cache | Close the file or flush periodically and shorten the flush interval |
| Logging stops after some days | Storage full or file count limit reached | Add retention, rotation, and a free-space alarm |
| Scan time increases when logging | File operations placed in the main task | Move to a low-priority task, buffer, and write asynchronously |
| Timestamps appear in the wrong hour | Local time written as UTC or time zone mismatch | Use UTC and verify the clock source |
| Duplicate lines | Retry without sequence checks | Add `record_id` and de-duplicate on load |
| File locked when copying | Copying the active file | Rotate first and copy only closed files |

### Testing and Validation Checklist

1. Run the logger past a rotation boundary (midnight, size limit) and confirm the new file has a header and no records are lost.
2. Fill the storage to the alarm threshold and confirm that alarms and housekeeping work.
3. Remove the media or disconnect the share during logging and confirm that the buffer holds records and that recovery is clean.
4. Cut power during writes and confirm the file is readable afterward, with at most the final partial line affected.
5. Feed text fields containing commas, quotes, line breaks, and leading `=` characters and confirm correct CSV output.
6. Confirm that the controller's scan time and watchdog are unaffected during peak logging.
7. Open the files in the actual downstream tools (spreadsheet, scripts, database loader) with the target locale settings.
8. Verify clock behavior across an NTP correction and a daylight-saving change.

### Best Practices

- Buffer records in memory and write them from a low-priority, non-blocking state machine.
- Use UTC ISO 8601 timestamps, a sequence number, and a stable column order with a header row in every file.
- Rotate files by time or size, and use sortable, source-identifying names.
- Commit a record to the file before removing it from the buffer, and detect overflow with an alarm.
- Monitor free space, file system errors, and write failures, and report them to the HMI or SCADA.
- Keep closed files immutable, transfer only closed files, and protect them with checksums where integrity matters.
- Define and automate retention and archiving from the start.
- Sanitize and quote text fields, and test with realistic regional settings.
- Treat file logging as a complement to historians and databases, and move long-term or high-volume data to those systems.

**Conclusion**

CSV and file-based logging is a simple, portable way to capture PLC data, particularly on isolated machines, as a local buffer, or as an exchange format with analysis tools. Its reliability depends on engineering practices the file format does not provide by itself: buffered non-blocking writes, rotation, UTC timestamps, sequence numbers, retention, integrity checks, and secure transfer. When these are in place, file logs are dependable for moderate data volumes and feed cleanly into databases and historians for long-term use.

**Related Topics**

- SQL and relational database integration for PLC data
- Time-series historians, deadband and compression
- OPC UA and gateway-based data collection
- MQTT and edge pipelines for file and message forwarding
- Audit trails and electronic records (21 CFR Part 11, ALCOA+ principles)
- Embedded file systems, flash wear, and media selection
- Time synchronization with NTP and PTP
- Alarm and event logging design
- Data archiving, backup, and long-term retention strategies
- Industrial cybersecurity for file transfer (IEC 62443)