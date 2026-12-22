## Scripting and Python Integration


### Overview

Scripting and Python integration extends a PLC project beyond the cyclic, deterministic scan of IEC 61131-3 languages (Ladder Diagram, Structured Text, Function Block Diagram). It lets engineers automate engineering tasks, exchange data with the controller, log and analyze process data, and connect plant-floor systems to IT systems.

Python is used with PLCs in four ways:

1. **Engineering automation:** scripting the vendor's IDE (e.g., generating tags, building projects, bulk-editing blocks).
2. **External client:** a Python program reads and writes PLC data over an industrial protocol (Modbus TCP, OPC UA, S7comm, EtherNet/IP, ADS, MQTT).
3. **Gateway/edge application:** Python bridges OT data to databases, dashboards, cloud services, or ML models.
4. **Test and simulation tooling:** Python acts as a virtual device, test harness, or commissioning aid.

**Key Points**

- A PLC executes a deterministic scan cycle. Python on a general-purpose OS does not. Keep control, interlocks, and safety logic in the PLC, and use Python for supervisory, analytical, and engineering tasks.
- Python code does not normally run inside the PLC's real-time runtime. It runs on a PC, server, edge gateway, or Linux-based controller and talks to the PLC over a network.
- Protocol libraries differ in addressing, byte order, and data-type handling. Always verify with known test values before trusting production data.
- Behavior varies by PLC vendor, firmware, library version, and network configuration. Verify against your specific platform documentation.

---

### Architecture Patterns

#### Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="100%" role="img" aria-label="Python and PLC Integration Architecture (svg_diagram)">
<title>Python and PLC Integration Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Python and PLC Integration Architecture (svg_diagram)</text>
<rect x="20" y="120" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#1a3d7c" />
<text x="85" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Field Devices</text>
<text x="85" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors / Actuators</text>
<rect x="190" y="120" width="140" height="70" rx="6" fill="#fff4e0" stroke="#a15c00" />
<text x="260" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">PLC</text>
<text x="260" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Deterministic scan,</text>
<text x="260" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">interlocks, safety</text>
<rect x="400" y="120" width="150" height="70" rx="6" fill="#e6f7e9" stroke="#1e6b2e" />
<text x="475" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Python Gateway</text>
<text x="475" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Poll, validate,</text>
<text x="475" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">buffer, publish</text>
<rect x="610" y="50" width="130" height="60" rx="6" fill="#f3e8fd" stroke="#5b2a86" />
<text x="675" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Historian / DB</text>
<rect x="610" y="125" width="130" height="60" rx="6" fill="#f3e8fd" stroke="#5b2a86" />
<text x="675" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">MQTT / Dashboard</text>
<text x="675" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cloud / SCADA</text>
<rect x="610" y="200" width="130" height="60" rx="6" fill="#f3e8fd" stroke="#5b2a86" />
<text x="675" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Analytics / ML</text>
<line x1="150" y1="155" x2="188" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="190" y1="160" x2="152" y2="160" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="330" y1="140" x2="398" y2="140" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="400" y1="170" x2="332" y2="170" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="365" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">read</text>
<text x="365" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">write</text>
<line x1="550" y1="140" x2="608" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="550" y1="155" x2="608" y2="155" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="550" y1="170" x2="608" y2="225" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="365" y="215" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Modbus TCP · OPC UA · S7 · EtherNet/IP · ADS</text>
<text x="380" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">The PLC retains control authority; Python handles non-real-time tasks.</text>
</svg>

#### Integration Modes

| Mode | Where Python Runs | Typical Use | Real-Time Suitability |
| --- | --- | --- | --- |
| IDE scripting | Engineering workstation | Project generation, bulk edits, automated builds | N/A (offline tool) |
| External client | PC / server / VM | Logging, reporting, supervisory commands | Soft real-time only |
| Edge gateway | Industrial PC, Raspberry Pi-class, container | Protocol translation, buffering, MQTT publishing | Soft real-time |
| Linux-based controller | On the controller (where supported) | Light logic, I/O access (e.g., Revolution Pi with `revpimodio2`) | Platform-dependent |
| Test harness / simulator | Developer workstation or CI | Virtual devices, automated tests | N/A |

#### Gateway Polling Loop with Reconnect

```mermaid
flowchart TD
    A[Start] --> B{Connected to PLC?}
    B -- No --> C[Attempt connect]
    C --> D{Success?}
    D -- No --> E[Wait with exponential backoff]
    E --> B
    D -- Yes --> F[Reset backoff]
    B -- Yes --> F
    F --> G[Read tag group]
    G --> H{Read OK and values valid?}
    H -- No --> I[Log error, close connection]
    I --> B
    H -- Yes --> J[Scale, timestamp, buffer]
    J --> K[Write to DB or publish MQTT]
    K --> L[Sleep until next period]
    L --> B
```

---

### Python Environment Setup

Use an isolated virtual environment per project and pin dependency versions for reproducible deployments.

```bash
python -m venv .venv
# Linux/macOS
source .venv/bin/activate
# Windows
.venv\Scripts\activate

pip install pymodbus asyncua python-snap7 pycomm3 pyads paho-mqtt pandas pytest
pip freeze > requirements.txt
```

**Key Points**

- Library APIs change between major versions (for example, `pymodbus` renamed some keyword arguments across releases, and `paho-mqtt` 2.x requires a callback API version). Check the installed version's documentation.
- Keep PLC connection parameters (IP, rack/slot, unit ID, credentials) in a configuration file or environment variables, not in source code.

---

### Common Protocols and Python Libraries

| Platform / Protocol | Python Library | Transport | Notes |
| --- | --- | --- | --- |
| Generic Modbus TCP/RTU | `pymodbus` | TCP 502 / serial | Register-based, no native data types |
| OPC UA (vendor-neutral) | `asyncua` | TCP 4840 (typical) | Typed, browsable, supports subscriptions and security |
| Siemens S7-300/400/1200/1500 | `python-snap7` | ISO-on-TCP 102 | S7-1200/1500 require PUT/GET enabled and non-optimized DB access |
| Rockwell Logix (ControlLogix/CompactLogix) | `pycomm3` | EtherNet/IP (44818) | Symbolic tag access by name |
| Beckhoff TwinCAT | `pyads` | ADS (48898) | Requires AMS route configuration |
| MQTT / Sparkplug B | `paho-mqtt` | TCP 1883 / 8883 (TLS) | Brokered publish/subscribe |
| Mitsubishi MELSEC (MC protocol) | `pymcprotocol` | TCP/UDP | Third-party library |
| Omron FINS | `fins` (third-party) | UDP/TCP | Library maturity varies |

---

### Reading and Writing Data

#### Modbus TCP with `pymodbus`

Modbus holding registers are 16-bit. A 32-bit `REAL` occupies two consecutive registers, and word order varies by vendor.

```python
import struct
from pymodbus.client import ModbusTcpClient

def regs_to_float(regs, word_swap=False):
    """Convert two 16-bit registers to an IEEE 754 float32."""
    hi, lo = regs
    if word_swap:
        hi, lo = lo, hi
    return struct.unpack(">f", struct.pack(">HH", hi, lo))[0]

def float_to_regs(value, word_swap=False):
    hi, lo = struct.unpack(">HH", struct.pack(">f", value))
    return [lo, hi] if word_swap else [hi, lo]

client = ModbusTcpClient("192.168.0.50", port=502, timeout=2)
if client.connect():
    # NOTE: keyword may be `slave` or `device_id` depending on pymodbus version
    rr = client.read_holding_registers(100, count=2, slave=1)
    if not rr.isError():
        print("Temperature:", regs_to_float(rr.registers))

    wr = client.write_registers(102, float_to_regs(55.0), slave=1)
    if wr.isError():
        print("Write failed:", wr)
    client.close()
```

**Output**

```text
Temperature: 23.75
```

#### OPC UA with `asyncua`

OPC UA provides typed, named nodes and supports subscriptions, which are more efficient than polling.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://192.168.0.10:4840"

class ChangeHandler:
    def datachange_notification(self, node, val, data):
        print(f"Changed {node}: {val}")

async def main():
    async with Client(url=URL) as client:
        temp = client.get_node('ns=3;s="DB_Process"."Temperature"')
        sp   = client.get_node('ns=3;s="DB_Process"."Setpoint"')

        print("Temperature:", await temp.read_value())

        # Write with an explicit variant type to match the PLC's REAL (Float)
        await sp.write_value(ua.DataValue(ua.Variant(60.0, ua.VariantType.Float)))

        # Subscribe at 500 ms publishing interval
        sub = await client.create_subscription(500, ChangeHandler())
        await sub.subscribe_data_change(temp)
        await asyncio.sleep(10)

asyncio.run(main())
```

Secure connection (certificate paths are illustrative):

```python
await client.set_security_string(
    "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem"
)
client.set_user("opcua_reader")
client.set_password("********")   # load from a secrets store in practice
```

#### Siemens S7 with `python-snap7`

```python
import snap7
from snap7.util import get_real, set_real, get_bool, set_bool

client = snap7.client.Client()
client.connect("192.168.0.1", 0, 1)     # rack 0, slot 1 (S7-1200/1500); slot 2 is typical for S7-300

data = client.db_read(1, 0, 6)          # DB1, start byte 0, 6 bytes
temperature = get_real(data, 0)         # REAL at byte offset 0
running     = get_bool(data, 4, 0)      # BOOL at byte 4, bit 0
print(temperature, running)

buf = bytearray(4)
set_real(buf, 0, 60.0)
client.db_write(1, 8, buf)              # write REAL to DB1.DBD8
client.disconnect()
```

**Key Points**

- On S7-1200/1500, enable "Permit access with PUT/GET communication from remote partner" and disable "Optimized block access" for the DBs accessed. This weakens the controller's security posture, so apply compensating network controls.
- S7 data is big-endian.

#### Rockwell Logix with `pycomm3`

```python
from pycomm3 import LogixDriver

with LogixDriver("192.168.1.10") as plc:
    result = plc.read("Tank1_Level")
    if result.error is None:
        print(result.tag, result.value, result.type)

    plc.write(("Tank1_Setpoint", 55.0))

    # Multiple tags in one request
    for r in plc.read("Pump1.Run", "Tank1_Level", "Tank1_Temp"):
        print(r.tag, r.value)
```

#### Beckhoff TwinCAT with `pyads`

```python
import pyads

plc = pyads.Connection("192.168.0.20.1.1", pyads.PORT_TC3PLC1)
plc.open()
temp = plc.read_by_name("MAIN.fTemperature", pyads.PLCTYPE_REAL)
plc.write_by_name("MAIN.bStart", True, pyads.PLCTYPE_BOOL)
plc.close()
```

#### Publishing to MQTT with `paho-mqtt`

```python
import json, time
import paho.mqtt.client as mqtt

# paho-mqtt 2.x requires a callback API version; 1.x does not accept this argument
client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id="plc-gateway-01")
client.tls_set()                                   # use TLS in production
client.username_pw_set("gateway", "********")
client.connect("broker.example.local", 8883, keepalive=60)
client.loop_start()

payload = {"ts": time.time(), "tag": "Tank1.Level", "value": 72.4, "unit": "%"}
client.publish("plant/line1/tank1/level", json.dumps(payload), qos=1)
```

---

### Data Types and Byte Order

PLC data types map to bytes differently across vendors and protocols. Python's `struct` module decodes them explicitly.

| IEC Type | Size | `struct` Format (big-endian) | `struct` Format (little-endian) |
| --- | --- | --- | --- |
| BOOL | 1 bit | (bit mask) | (bit mask) |
| SINT / USINT | 8 bit | `b` / `B` | `b` / `B` |
| INT / UINT | 16 bit | `>h` / `>H` | `<h` / `<H` |
| DINT / UDINT | 32 bit | `>i` / `>I` | `<i` / `<I` |
| REAL | 32 bit | `>f` | `<f` |
| LREAL | 64 bit | `>d` | `<d` |

An IEEE 754 single-precision value decodes as:

$$v = (-1)^{s} \times 2^{\,e-127} \times \left(1 + \frac{m}{2^{23}}\right)$$

where $s$ is the sign bit, $e$ the 8-bit exponent, and $m$ the 23-bit mantissa.

Raw analog counts convert to engineering units by linear scaling:

$$EU = EU_{min} + (raw - raw_{min}) \cdot \frac{EU_{max} - EU_{min}}{raw_{max} - raw_{min}}$$

```python
def scale(raw, raw_min=0, raw_max=27648, eu_min=0.0, eu_max=100.0):
    """Linear scaling. 0..27648 is the nominal range of many Siemens analog inputs."""
    if raw_max == raw_min:
        raise ValueError("raw_max must differ from raw_min")
    return eu_min + (raw - raw_min) * (eu_max - eu_min) / (raw_max - raw_min)

print(scale(13824))   # 50.0
```

**Example: Decoding a Register Pair Both Ways**

```python
import struct
regs = [0x41BE, 0x0000]            # a float32 stored high-word first
print(struct.unpack(">f", struct.pack(">HH", *regs))[0])          # 23.75
print(struct.unpack(">f", struct.pack(">HH", *reversed(regs)))[0]) # wrong order -> tiny value
```

**Output**

```text
23.75
2.0e-40 (approximately; denormalized value signals a word-order mismatch)
```

---

### Timing, Scan Cycle, and Sampling

A PLC executes the cycle: read inputs, execute program, write outputs, communications. Python reads sample the PLC's memory asynchronously relative to that cycle, so:

- A Python read returns the value as of some scan, not necessarily the latest physical state.
- Python's polling period $T_{poll}$ is not synchronized with the PLC scan time $T_{scan}$.
- Rapid transients shorter than $T_{poll}$ can be missed.

To reconstruct a signal with maximum frequency content $f_{max}$, the sampling frequency should satisfy:

$$f_s = \frac{1}{T_{poll}} \ge 2 f_{max}$$

In practice, choose $f_s$ well above this bound (commonly 5 to 10 times $f_{max}$) for trend quality.

**Key Points**

- For events, use PLC-side timestamping and buffering (e.g., a ring buffer or sequence-of-events log in the PLC) rather than relying on Python's poll timing.
- Python on a general-purpose OS can exhibit scheduling jitter, often tens of milliseconds under load [Inference]. Do not use it for hard real-time control.
- Use `time.monotonic()` for interval scheduling and `time.time()` only for wall-clock timestamps.

#### Drift-Free Fixed-Period Polling and Logging

```python
import logging, sqlite3, time
from pymodbus.client import ModbusTcpClient

log = logging.getLogger("gateway")
logging.basicConfig(level=logging.INFO)

def run(host="192.168.0.50", period=1.0):
    db = sqlite3.connect("plant.db")
    db.execute("CREATE TABLE IF NOT EXISTS samples (ts REAL, tag TEXT, value REAL)")

    client = ModbusTcpClient(host, port=502, timeout=2)
    backoff = 1.0
    next_t = time.monotonic()

    while True:
        if not client.connected and not client.connect():
            log.warning("Connect failed, retry in %.0fs", backoff)
            time.sleep(backoff)
            backoff = min(backoff * 2, 30.0)
            continue
        backoff = 1.0

        rr = client.read_holding_registers(100, count=2, slave=1)
        if rr.isError():
            log.error("Read error: %s", rr)
            client.close()
            continue

        value = regs_to_float(rr.registers)       # defined in the Modbus example above
        db.execute("INSERT INTO samples VALUES (?, ?, ?)",
                   (time.time(), "Tank1.Temp", value))
        db.commit()

        next_t += period                          # fixed schedule avoids cumulative drift
        time.sleep(max(0.0, next_t - time.monotonic()))

if __name__ == "__main__":
    run()
```

---

### Reliable Command Exchange

#### Heartbeat (Watchdog) Pattern

The gateway increments a counter that the PLC monitors. If the counter stops changing, the PLC treats the gateway as lost and falls back to local setpoints.

PLC side (Structured Text):

```iecst
(* Heartbeat_In is written periodically by the Python gateway *)
IF Heartbeat_In <> Heartbeat_Last THEN
    Heartbeat_Last := Heartbeat_In;
    HB_Reset := TRUE;
ELSE
    HB_Reset := FALSE;
END_IF;

tonHB(IN := NOT HB_Reset, PT := T#5S);   (* TON resets while IN is FALSE *)
Gateway_OK := NOT tonHB.Q;

IF NOT Gateway_OK THEN
    Setpoint_Active := Setpoint_Local;   (* safe fallback *)
ELSE
    Setpoint_Active := Setpoint_Remote;
END_IF;
```

Python side (using `pycomm3`):

```python
import time
from pycomm3 import LogixDriver

def heartbeat_loop(ip, period=1.0):
    counter = 0
    with LogixDriver(ip) as plc:
        while True:
            counter = (counter + 1) % 32767
            plc.write(("Heartbeat_In", counter))
            time.sleep(period)
```

#### Request/Acknowledge Handshake

PLC side validates every remote command (range, mode, gateway health) before accepting it.

```iecst
IF Cmd_Request AND NOT Cmd_Ack AND NOT Cmd_Reject THEN
    IF Gateway_OK AND (Cmd_Value >= SP_MIN) AND (Cmd_Value <= SP_MAX) THEN
        Setpoint_Remote := Cmd_Value;
        Cmd_Ack := TRUE;
    ELSE
        Cmd_Reject := TRUE;
    END_IF;
END_IF;

IF NOT Cmd_Request THEN
    Cmd_Ack := FALSE;
    Cmd_Reject := FALSE;
END_IF;
```

Python side:

```python
import time

def send_setpoint(plc, value, timeout=2.0):
    plc.write(("Cmd.Value", float(value)))
    plc.write(("Cmd.Request", True))

    t0 = time.monotonic()
    accepted = None
    while time.monotonic() - t0 < timeout:
        ack, rej = plc.read("Cmd.Ack", "Cmd.Reject")
        if ack.value:
            accepted = True
            break
        if rej.value:
            accepted = False
            break
        time.sleep(0.05)

    plc.write(("Cmd.Request", False))          # release the handshake
    if accepted is None:
        raise TimeoutError("PLC did not respond to command")
    return accepted
```

```mermaid
sequenceDiagram
    participant PY as Python Gateway
    participant PLC as PLC
    PY->>PLC: Write Cmd.Value
    PY->>PLC: Set Cmd.Request = TRUE
    PLC->>PLC: Validate (gateway OK, range check)
    alt Valid
        PLC-->>PY: Cmd.Ack = TRUE
    else Invalid
        PLC-->>PY: Cmd.Reject = TRUE
    end
    PY->>PLC: Clear Cmd.Request
    PLC->>PLC: Clear Ack / Reject
```

**Key Points**

- Never let Python write directly to outputs or safety-related variables. Write to a validated command interface, and let the PLC program decide.
- Always implement range limits, rate limits, and a fallback state in the PLC.

---

### Scripting the Engineering Environment

Many PLC IDEs expose an automation API so that repetitive engineering work can be scripted. Capabilities and syntax are vendor- and version-specific.

#### CODESYS ScriptEngine

CODESYS includes a scripting engine based on IronPython (Python 2.7-style syntax in classic versions; verify for your CODESYS version). Scripts can be run from the IDE's Scripting menu or from the command line (e.g., `CODESYS.exe --runscript=...`).

```python
# IronPython script executed inside CODESYS
from __future__ import print_function

proj = projects.primary
app = proj.active_application
print("Active application:", app)

# Go online, set a value, and read it back
online_app = online.create_online_application(app)
online_app.login(OnlineChangeOption.Try, True)

online_app.set_prepared_value("PLC_PRG.bStart", "TRUE")
online_app.write_prepared_values()

print("Counter =", online_app.read_value("PLC_PRG.iCounter"))
online_app.logout()
```

[Unverified] Exact method names and signatures may differ between CODESYS releases, so consult the ScriptEngine reference for your installed version.

#### Siemens TIA Portal Openness

TIA Portal Openness is a .NET API (`Siemens.Engineering.dll`). From Python, it can be accessed through `pythonnet`. Requirements typically include a licensed TIA Portal with Openness support, and the Windows user being a member of the "Siemens TIA Openness" group.

```python
import pythonnet
pythonnet.load("netfx")          # Openness targets .NET Framework

import clr
clr.AddReference(r"C:\Program Files\Siemens\Automation\Portal V18\PublicAPI\V18\Siemens.Engineering.dll")

import Siemens.Engineering as tia
from System.IO import FileInfo

portal = tia.TiaPortal(tia.TiaPortalMode.WithoutUserInterface)
project = portal.Projects.Open(FileInfo(r"C:\Projects\Line1\Line1.ap18"))

for device in project.Devices:
    print(device.Name)

project.Save()
project.Close()
portal.Dispose()
```

[Unverified] Paths, DLL versions, and runtime-loading details depend on the installed TIA Portal version and `pythonnet` release.

#### Rockwell Project Files (L5X)

Studio 5000 Logix Designer projects can be exported to L5X (XML). Python can parse or generate L5X for audits, documentation, or bulk modifications, then the file is re-imported by the engineer.

```python
import xml.etree.ElementTree as ET

tree = ET.parse("Line1.L5X")
controller = tree.getroot().find("Controller")

for tag in controller.findall("./Tags/Tag"):
    print(tag.get("Name"), tag.get("DataType"), tag.get("TagType"))

for prog in controller.findall("./Programs/Program"):
    n = len(prog.findall("./Tags/Tag"))
    print(f"Program {prog.get('Name')}: {n} program-scoped tags")
```

Vendor SDKs (for example, Rockwell's Logix Designer SDK) also provide automation interfaces, but supported languages and availability vary by release [Unverified].

---

### Code Generation

Generating PLC code from structured data (spreadsheets, CSV, databases) reduces repetitive work and copy-paste errors.

**Example: Generate Motor Instances from CSV**

Input `motors.csv`:

```text
name,start_di,stop_di,fault_di,run_do
Conv01,%IX0.0,%IX0.1,%IX0.2,%QX0.0
Conv02,%IX0.3,%IX0.4,%IX0.5,%QX0.1
```

Generator:

```python
import csv

DECL = "    {name} : FB_Motor;\n"
CALL = "{name}(Start := {start}, Stop := {stop}, Fault := {fault}, Run => {run});\n"

decl, calls = [], []
with open("motors.csv", newline="") as f:
    for row in csv.DictReader(f):
        decl.append(DECL.format(**row))
        calls.append(CALL.format(
            name=row["name"], start=row["start_di"], stop=row["stop_di"],
            fault=row["fault_di"], run=row["run_do"]))

with open("Motors_generated.st", "w") as out:
    out.write("(* AUTO-GENERATED. DO NOT EDIT. *)\nVAR\n")
    out.writelines(decl)
    out.write("END_VAR\n\n")
    out.writelines(calls)
```

**Output** (`Motors_generated.st`)

```iecst
(* AUTO-GENERATED. DO NOT EDIT. *)
VAR
    Conv01 : FB_Motor;
    Conv02 : FB_Motor;
END_VAR

Conv01(Start := %IX0.0, Stop := %IX0.1, Fault := %IX0.2, Run => %QX0.0);
Conv02(Start := %IX0.3, Stop := %IX0.4, Fault := %IX0.5, Run => %QX0.1);
```

**Key Points**

- Treat the data file as the single source of truth and regenerate rather than hand-edit generated output.
- Keep generated files under version control and review diffs before importing into the PLC project.
- Standards such as PLCopen XML provide a vendor-neutral exchange format, though tool support varies.

---

### Data Analysis and Machine Learning Integration

#### Rolling Anomaly Detection

A rolling z-score flags values that deviate from the recent window's behavior:

$$z_i = \frac{x_i - \mu_w}{\sigma_w}$$

where $\mu_w$ and $\sigma_w$ are the mean and standard deviation over the last $w$ samples.

```python
from collections import deque
from statistics import mean, pstdev

class RollingZ:
    def __init__(self, window=60, threshold=3.0):
        self.buf = deque(maxlen=window)
        self.threshold = threshold

    def update(self, x):
        flagged = False
        if len(self.buf) >= 10:                     # minimum history
            mu, sd = mean(self.buf), pstdev(self.buf)
            if sd > 0 and abs(x - mu) / sd > self.threshold:
                flagged = True
        self.buf.append(x)
        return flagged

det = RollingZ()
for v in [50.0, 50.2, 49.9, 50.1, 50.0, 50.3, 49.8, 50.1, 50.0, 50.2, 63.0]:
    if det.update(v):
        print("Anomaly:", v)
```

**Output**

```text
Anomaly: 63.0
```

#### Analysis with pandas

```python
import pandas as pd, sqlite3

df = pd.read_sql("SELECT ts, value FROM samples WHERE tag='Tank1.Temp'",
                 sqlite3.connect("plant.db"))
df["ts"] = pd.to_datetime(df["ts"], unit="s")
df = df.set_index("ts")

print(df["value"].resample("1min").agg(["mean", "min", "max"]).tail())
```

**Key Points**

- Model outputs (e.g., an optimized setpoint) should be treated as recommendations. Pass them through the PLC's validation handshake with range and rate limits.
- Handle bad data explicitly: connection loss, stale timestamps, and out-of-range values should not silently feed models.

---

### Testing and Simulation

Unit-test the pure functions (decoding, scaling, validation) with `pytest`, and test communication logic against a simulated device (for example, a `pymodbus` server or an open-source runtime such as OpenPLC) before touching a live controller.

```python
# test_gateway_utils.py
import pytest
from gateway_utils import regs_to_float, float_to_regs, scale

def test_float_roundtrip():
    regs = float_to_regs(23.75)
    assert regs_to_float(regs) == pytest.approx(23.75)

def test_word_swap_roundtrip():
    regs = float_to_regs(-4.5, word_swap=True)
    assert regs_to_float(regs, word_swap=True) == pytest.approx(-4.5)

@pytest.mark.parametrize("raw,expected", [(0, 0.0), (13824, 50.0), (27648, 100.0)])
def test_scale(raw, expected):
    assert scale(raw) == pytest.approx(expected)

def test_scale_invalid_range():
    with pytest.raises(ValueError):
        scale(10, raw_min=5, raw_max=5)
```

Run:

```bash
pytest -v
```

**Key Points**

- Never run untested write logic against a production PLC. Use a simulator, a test rig, or a PLC in a controlled test mode first.
- Test failure paths: connection drops, timeouts, malformed responses, and rejected commands.

---

### Security and Safety

| Concern | Recommended Practice |
| --- | --- |
| Network exposure | Keep PLCs on segmented OT networks; place the gateway in a DMZ or controlled zone; never expose PLC ports to the internet |
| Authentication | Use OPC UA user authentication and certificates; avoid anonymous access where possible |
| Encryption | Prefer OPC UA `SignAndEncrypt` and MQTT over TLS; many legacy protocols (Modbus TCP, S7comm via PUT/GET) provide no encryption |
| Least privilege | Use read-only accounts or read-only tag sets for monitoring gateways |
| Secrets | Store credentials in environment variables or a secrets manager, not in source control |
| Write protection | Restrict writable tags to a defined command interface with PLC-side validation |
| Safety functions | Keep safety logic in certified safety controllers/programs; Python must not implement or bypass safety functions |
| Standards | IEC 62443 provides a framework for industrial cybersecurity |

**Key Points**

- Enabling remote access features (such as PUT/GET on Siemens controllers) increases attack surface. Apply firewall rules, allow-lists, and monitoring.
- Log every write operation (who, what, when, old value, new value) for auditability.

---

### Deployment

#### Running as a Service (Linux `systemd`)

```ini
# /etc/systemd/system/plc-gateway.service
[Unit]
Description=PLC Python Gateway
After=network-online.target

[Service]
User=plcgw
WorkingDirectory=/opt/plc-gateway
EnvironmentFile=/etc/plc-gateway.env
ExecStart=/opt/plc-gateway/.venv/bin/python gateway.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now plc-gateway
journalctl -u plc-gateway -f
```

On Windows, run the script as a service using a service wrapper or the Task Scheduler, and configure automatic restart on failure.

**Key Points**

- Use structured logging with rotation and include PLC address, tag name, and error codes.
- Buffer data locally (SQLite or a file queue) during network or broker outages and forward when the link recovers (store-and-forward).
- Containerize (e.g., Docker) for reproducibility where the plant IT policy allows.

---

### Best Practices

1. **Separate responsibilities:** the PLC controls, Python supervises, analyzes, and integrates.
2. **Prefer subscriptions over polling** (OPC UA, MQTT) when supported, to reduce load and latency.
3. **Group reads:** batch tags into one request to reduce network and PLC communication load.
4. **Validate everything:** check data quality, range, and timestamps before use.
5. **Design for failure:** timeouts, retries with exponential backoff, heartbeat, and safe fallbacks.
6. **Document the tag map:** address, type, unit, scaling, byte order, and access rights for each exposed tag.
7. **Version control** scripts, configuration, and generated code; pin dependency versions.
8. **Limit write access** and implement PLC-side validation of every remote command.
9. **Test off-line first** with simulators before connecting to production equipment.
10. **Monitor the gateway itself:** health metrics, last-successful-read age, and error counters.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Connection refused / timeout | Wrong IP/port, firewall, PLC comms disabled | Verify with `ping` and a port test; check firewall and PLC settings |
| Snap7 error reading DB | Optimized block access enabled, PUT/GET disabled | Disable optimized access for the DB, enable PUT/GET (assess security impact) |
| Garbage or tiny float values | Wrong word/byte order | Try swapped word order; verify with a known test value |
| Values off by one address | 0-based vs 1-based Modbus addressing | Check the vendor's address convention |
| OPC UA type mismatch on write | Variant type does not match node data type | Write with an explicit `ua.VariantType` |
| Intermittent read failures | Network congestion, excessive poll rate, PLC comms load | Reduce rate, batch reads, check switch/network health |
| pycomm3 tag not found | Tag name typo or scope issue | Use full path, e.g., `Program:MainProgram.Tag` for program-scoped tags |
| Script works once then stalls | Unclosed connection or blocking call | Use context managers, timeouts, and reconnect logic |
| PLC ignores remote setpoint | Heartbeat lost or validation rejects value | Check `Gateway_OK`, range limits, handshake state |

---

### Practice Exercises

1. Write a Python script that reads a `REAL` from a simulated Modbus device every second and logs it to SQLite. Handle disconnects with exponential backoff.
2. Implement the heartbeat and request/acknowledge handshake in your PLC platform's Structured Text and a matching Python client. Test what happens when the gateway is stopped.
3. Create a CSV describing 20 analog inputs (name, address, raw range, engineering range) and generate scaling code plus a Python tag map from it.
4. Parse an L5X export and produce a report of all tags with their data types and scopes.
5. Add a rolling z-score detector to your logger and publish anomalies to an MQTT topic.

**Conclusion**

Python complements the PLC rather than replacing it. The PLC keeps deterministic control, interlocks, and safety, while Python provides flexible data access, automation of engineering workflows, analytics, and connectivity to enterprise systems. Reliable integration depends on correct data-type handling, protocol-appropriate access, defensive design (heartbeat, handshake, validation, fallback), and strong cybersecurity. Verify all behavior against your specific controller, firmware, and library versions.

**Related Topics**

- OPC UA information modeling, security policies, and PubSub
- MQTT Sparkplug B payloads and topic namespace design
- IEC 61131-3 Structured Text advanced techniques
- PLCopen XML import/export and automated code generation pipelines
- Industrial edge computing and containerized gateways
- Time-series databases (InfluxDB, TimescaleDB) and historian design
- Machine learning for predictive maintenance on PLC data
- Digital twins and virtual commissioning
- IEC 62443 industrial cybersecurity
- CI/CD for PLC projects (version control, automated testing, static analysis)