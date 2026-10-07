## HMI hardware types: panel-mount, industrial PC, and mobile


### Overview

A Human-Machine Interface (HMI) is the hardware and software layer through which operators monitor and command a Programmable Logic Controller (PLC) and the process it controls. The software (screens, tags, alarms, trends, recipes) is only half of an HMI. The hardware decides where the operator stands, what environment the device survives, how much computing power is available, and how the system is maintained over a 10-15 year plant lifecycle.

HMI hardware falls into three families:

| Family | Typical form | Runs | Typical role |
| --- | --- | --- | --- |
| Panel-mount (embedded) HMI | Fixed touch or keypad terminal cut into an enclosure door | Vendor-locked RTOS or embedded OS (often Windows Embedded or Linux-based) | Machine-level control, one machine or cell |
| Industrial PC (IPC) HMI | Panel PC, box PC + monitor, rackmount PC | General-purpose OS (Windows, Linux) with SCADA/HMI runtime | Line/plant supervision, data-heavy screens, soft PLC hosting |
| Mobile HMI | Handheld panel, rugged tablet, smartphone, wearable | Vendor OS or Android/iOS/Windows with web or native client | Roaming operators, maintenance, commissioning |

**Key Points**

- The three families overlap. Modern embedded panels run browsers, and panel PCs are often mounted like embedded panels.
- Selection is driven by environment, screen size and resolution, software features, safety requirements, lifecycle, and total cost of ownership, not by screen size alone.
- Hardware choice constrains the HMI software platform, the communication protocols available, and the cybersecurity posture.

### Architecture Context

The diagram below shows where each hardware family sits relative to the PLC and the network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>HMI hardware placement (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">HMI Hardware Placement (svg_diagram)</text>
<rect x="270" y="270" width="180" height="50" rx="6" fill="#e8eef7" stroke="#333" />
<text x="360" y="300" text-anchor="middle">PLC + I/O (Machine)</text>
<rect x="30" y="140" width="190" height="70" rx="6" fill="#fdf1d8" stroke="#333" />
<text x="125" y="168" text-anchor="middle" font-weight="bold">Panel-Mount HMI</text>
<text x="125" y="188" text-anchor="middle">Door-mounted, fixed</text>
<rect x="265" y="140" width="190" height="70" rx="6" fill="#dff3e3" stroke="#333" />
<text x="360" y="168" text-anchor="middle" font-weight="bold">Industrial PC HMI</text>
<text x="360" y="188" text-anchor="middle">Panel PC / Box PC / Rack</text>
<rect x="500" y="140" width="190" height="70" rx="6" fill="#f3dfe9" stroke="#333" />
<text x="595" y="168" text-anchor="middle" font-weight="bold">Mobile HMI</text>
<text x="595" y="188" text-anchor="middle">Handheld / Tablet / Wearable</text>
<rect x="265" y="50" width="190" height="50" rx="6" fill="#ececec" stroke="#333" />
<text x="360" y="80" text-anchor="middle">Plant Network / SCADA / MES</text>
<line x1="125" y1="210" x2="300" y2="270" stroke="#333" stroke-width="2" />
<line x1="360" y1="210" x2="360" y2="270" stroke="#333" stroke-width="2" />
<line x1="595" y1="210" x2="420" y2="270" stroke="#333" stroke-width="2" stroke-dasharray="6 4" />
<line x1="360" y1="140" x2="360" y2="100" stroke="#333" stroke-width="2" />
<line x1="125" y1="140" x2="125" y2="75" stroke="#333" stroke-width="1" />
<line x1="125" y1="75" x2="265" y2="75" stroke="#333" stroke-width="1" />
<line x1="595" y1="140" x2="595" y2="75" stroke="#333" stroke-width="1" stroke-dasharray="6 4" />
<line x1="595" y1="75" x2="455" y2="75" stroke="#333" stroke-width="1" stroke-dasharray="6 4" />
<text x="600" y="255" text-anchor="middle" font-size="11">dashed = wireless link</text>
</svg>

### Panel-Mount HMI

#### Definition and Construction

A panel-mount HMI (also called an operator panel or embedded HMI) is a self-contained terminal with a display, touch layer or keys, processor, memory, and communication ports in one sealed housing. It is inserted into a cutout in an enclosure door or machine console and secured with clamps or brackets from behind. A gasket between the bezel and the panel gives the front its ingress rating.

Typical internal architecture:

- **CPU**: low-power ARM or comparable SoC, usually fanless.
- **Storage**: flash memory holding the runtime, project, and logs.
- **Display**: 4" to 22" TFT LCD, resistive or projected-capacitive (PCAP) touch.
- **Ports**: Ethernet (often dual, with a switch), serial (RS-232/422/485), USB, sometimes CAN or PROFIBUS/PROFINET interfaces depending on the model.
- **Runtime**: a vendor runtime that executes a project designed on a PC-based engineering tool and downloaded to the device.

#### Sub-Categories

| Sub-type | Description | Typical use |
| --- | --- | --- |
| Text/alphanumeric display | Small monochrome or character display with function keys | Simple status, parameter entry, low-cost machines |
| Key-operated panel | Touch plus physical function keys and often a numeric pad | Gloved or rapid operation, tactile feedback |
| Basic touch panel | Entry-level, limited tags, alarms, and screens | Single small machines |
| Advanced/performance touch panel | Larger screens, scripting, recipes, historian, web server, multi-protocol drivers | Complex machines, cells |
| Widescreen/HD panels | 16:9 or 16:10 resolutions, 10"-22" | Modern machine designs with dense information |

#### Environmental and Mechanical Ratings

Two rating systems apply to enclosures and fronts:

- **IP (Ingress Protection, IEC 60529)**: the first digit rates solids and the second rates liquids.
- **NEMA (North America)**: Type 4/4X for washdown and corrosion, Type 12 for dust and dripping.

| Rating | Meaning (summary) | Typical panel use |
| --- | --- | --- |
| IP20 | Finger protection only, no water protection | Rear of the panel, inside a cabinet |
| IP65 | Dust-tight, protected against water jets | Standard front of a panel-mount HMI |
| IP66 | Dust-tight, protected against powerful jets | Washdown-adjacent areas |
| IP67 | Dust-tight, temporary immersion | Rugged handhelds |
| IP69K | High-pressure, high-temperature washdown | Food and beverage stainless panels |
| NEMA 4X | Watertight, corrosion-resistant | Outdoor, chemical, washdown |

The front rating applies only when the panel is mounted correctly with the supplied gasket and a flat, adequately rigid cutout surface. The rear of the panel is usually rated lower (often IP20), so the enclosure itself must protect it.

Other specifications to check:

- Operating temperature range (commonly 0 to 50 °C for standard models, wider for extended-temperature variants).
- Vibration and shock ratings (IEC 60068-2 series).
- Supply voltage (typically 24 V DC with tolerance limits and a rated current draw).
- Approvals: CE, UL/cULus, and, for hazardous locations, ATEX/IECEx or Class I Div 2 variants.

#### Mounting Considerations

**Example** (checklist for a door-mounted panel):

1. Confirm the cutout dimensions and tolerance from the datasheet. Cutouts vary by model and vendor.
2. Verify panel thickness is within the clamp's range (commonly a few millimeters of sheet steel or aluminum).
3. Deburr and flatten the cutout edge so the gasket seals evenly.
4. Leave rear clearance for connectors and bend radius of cables.
5. Provide ventilation clearance above and below where the datasheet requires it.
6. Ground the housing per the manufacturer's instructions and route the shield of communication cables to the recommended point.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Sealed, fanless, robust in harsh environments | Limited CPU, memory, and storage |
| Predictable boot time and stability | Vendor-locked software and driver set |
| Simple deployment (download the project) | Restricted third-party software installation |
| Lower per-unit cost at small sizes | Screen size and resolution ceiling |
| Long availability from the vendor | Firmware and runtime versions must match the engineering tool |

### Industrial PC HMI

#### Definition and Form Factors

An industrial PC (IPC) is a ruggedized computer built to run continuously in plant conditions. Compared with commercial PCs, IPCs use conditioned components, wide temperature ranges, fanless or filtered cooling, shock-resistant storage, and long product lifecycles.

| Form factor | Description | Common application |
| --- | --- | --- |
| Panel PC | Display and computer in one enclosure, panel-mounted or VESA/arm-mounted | Operator stations, line HMIs |
| Box PC | Computer without a display, connected to a separate monitor or thin client | Cabinets, edge gateways, remote display |
| Rackmount IPC | 19-inch rack chassis, often with redundancy | Control rooms, servers, SCADA |
| Fanless embedded PC | Compact, heat-sink chassis | Edge computing, data collection |

#### Hardware Characteristics

- **CPU**: x86-64 (Intel Core, Atom, Celeron, AMD Ryzen Embedded) or ARM.
- **Memory**: 4 GB to 64 GB or more, often with ECC options on higher-end models.
- **Storage**: industrial SATA/NVMe SSD or CFast, sometimes in RAID for reliability.
- **Display**: 12" to 24" or larger, PCAP multi-touch, high brightness options.
- **I/O**: multiple Ethernet ports (often with TSN or redundancy features on some models), USB, serial, DisplayPort/HDMI, PCIe or mPCIe expansion.
- **Reliability features**: watchdog timers, hardware monitoring, and options such as an uninterruptible power supply (UPS) with battery-backed shutdown.

#### Software Ecosystem

An IPC can host:

- SCADA/HMI runtimes (for example, Ignition, WinCC, FactoryTalk View, Wonderware/AVEVA, and similar platforms).
- A soft PLC (a PLC runtime executing on the PC operating system or on a real-time extension or hypervisor).
- Historians, database clients, reporting tools, and OPC UA servers or clients.
- Remote-access and monitoring agents.

**Key Points**

- Because an IPC runs a general-purpose OS, it needs patching, antivirus/application allow-listing, account management, and backup strategies that a sealed panel does not.
- Deterministic real-time behavior is not inherent to a general-purpose OS. Soft PLC deployments typically depend on a real-time kernel extension or a hypervisor partition. Behavior varies by vendor and configuration.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| High compute, memory, and storage headroom | Higher cost per unit |
| Runs any compatible HMI/SCADA package | OS maintenance, patching, and licensing overhead |
| Large, high-resolution screens | Larger footprint, more heat |
| Multi-function (HMI + data logging + edge analytics) | More points of failure if not hardened |
| Flexible connectivity and third-party integration | Consumer-grade component lifecycles may be short in low-end models |

### Mobile HMI

#### Definition and Categories

A mobile HMI lets an operator or technician interact with the process while moving. Categories include:

- **Dedicated wired or wireless handheld panels**: purpose-built, rugged terminals, sometimes with integrated enabling switches and emergency stop buttons.
- **Rugged tablets**: industrial Android or Windows tablets, often with IP65/IP67 sealing and drop ratings.
- **Commercial tablets and smartphones**: standard devices, often in protective cases, accessing web-based HMIs.
- **Wearables and augmented reality (AR) devices**: smart glasses, watches, or head-mounted displays used for hands-free guidance and alerts.

#### Connectivity Models

| Model | Description | Considerations |
| --- | --- | --- |
| Wired handheld | Cable to a connection box on the machine | Highest reliability, limited range |
| Wireless dedicated panel | Proprietary or standards-based radio link to a machine-side receiver | Latency and safety function handling are vendor-specific |
| Web/HTML5 client | Device browser loads screens served by an HMI/SCADA server | Device-independent, depends on network quality |
| Native app client | Vendor app connecting to a server or runtime | Richer features, requires app lifecycle management |
| Remote desktop/VNC | Mirrors a PC-based HMI screen | Simple to deploy, poor touch optimization, security risk if exposed |

#### Safety Functions on Mobile Devices

Handheld terminals used with machinery may include an emergency stop and an enabling device (a three-position switch). Safety-related wireless links have to meet the relevant functional safety standards, and the required performance level or safety integrity level is determined by a risk assessment of the specific machine. A general-purpose tablet with a touch button is not a substitute for a certified emergency stop. Implementations vary by vendor and jurisdiction, so consult the machine's safety standards and the device documentation.

#### Network and Security Design

- **Wireless coverage**: perform a site survey covering signal strength, channel planning, and roaming behavior. Metal structures cause reflection and dead zones.
- **Segmentation**: place mobile clients on a dedicated VLAN or SSID with firewall rules limiting access to the HMI server only.
- **Encryption and authentication**: use WPA2-Enterprise or WPA3-Enterprise, TLS for HMI web traffic, and individual user accounts with role-based access.
- **Device management**: a Mobile Device Management (MDM) platform provides remote wipe, app control, and patch enforcement.
- **Write-access policy**: many sites restrict mobile clients to read-only or limited-write permissions, or require an additional confirmation step for control actions.

**Example** (reverse proxy fronting a web HMI with TLS; illustrative configuration, adjust to the platform):

```nginx
server {
    listen 443 ssl;
    server_name hmi.plant.example;

    ssl_certificate     /etc/ssl/certs/hmi.crt;
    ssl_certificate_key /etc/ssl/private/hmi.key;
    ssl_protocols       TLSv1.2 TLSv1.3;

    location / {
        proxy_pass http://127.0.0.1:8088;   # HMI web server
        proxy_set_header Host $host;
        proxy_set_header Upgrade $http_upgrade;     # WebSocket for live tags
        proxy_set_header Connection "upgrade";
    }
}
```

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Operator mobility and faster fault-finding | Wireless reliability and latency vary |
| Useful for commissioning and maintenance | Battery life and charging logistics |
| Low-cost reuse of commodity devices | Consumer devices have shorter lifecycles and weaker ruggedization |
| Hands-free options with wearables | Safety certification requirements for control functions |

### Comparison Summary

| Criterion | Panel-Mount | Industrial PC | Mobile |
| --- | --- | --- | --- |
| Typical screen size | 4"-22" | 10"-27"+ | 5"-13" |
| Compute headroom | Low to moderate | High | Low to moderate |
| Ruggedness | High (sealed, fanless) | High (industrial models) | Varies widely |
| Software flexibility | Vendor-limited | Very high | Depends on client model |
| OS maintenance burden | Low | High | Moderate (MDM) |
| Cost per unit | Low to moderate | Moderate to high | Low to high |
| Mobility | None | None (unless arm/cart-mounted) | High |
| Best for | Single machines | Supervisory stations, edge computing | Roaming access, service work |

### Selection Workflow

```mermaid
flowchart TD
    A[Start: define HMI requirement] --> B{Operator must roam?}
    B -- Yes --> C{Control or safety functions needed remotely?}
    C -- Yes --> D[Dedicated handheld with certified E-stop and enabling device]
    C -- No --> E[Rugged tablet or smartphone with web HMI client]
    B -- No --> F{Need SCADA, historian, soft PLC, or heavy graphics?}
    F -- Yes --> G[Industrial PC: panel PC or box PC]
    F -- No --> H{Harsh or washdown environment?}
    H -- Yes --> I[Sealed panel-mount HMI, IP65/IP66 or NEMA 4X front]
    H -- No --> J[Standard panel-mount HMI]
    D --> K[Verify network, security, lifecycle, and approvals]
    E --> K
    G --> K
    I --> K
    J --> K
```

### Sizing and Engineering Calculations

#### Pixel Density

Pixel density in pixels per inch (PPI) for a display of $W \times H$ pixels and diagonal $D$ inches:

$$PPI = \frac{\sqrt{W^2 + H^2}}{D}$$

For a 10.1" panel at 1280 × 800: $PPI = \sqrt{1280^2 + 800^2} / 10.1 \approx 149.4$.

#### Readability at Viewing Distance

The angular size $\theta$ of a character of height $h$ viewed from distance $d$:

$$\theta = 2\arctan\left(\frac{h}{2d}\right)$$

For a 5 mm character at 700 mm, $\theta \approx 0.41^\circ$. Ergonomic guidance for minimum character size varies by standard and application, so confirm against the ergonomic standards applicable to the site (for example, the ISO 9241 series). [Inference: values around 0.3° to 0.5° are often cited as comfortable for critical text, but thresholds differ between sources.]

#### Enclosure Heat Dissipation

For a sealed sheet-steel enclosure, the surface area needed to dissipate a power loss $P$ (in watts) with an allowed temperature rise $\Delta T$ (in kelvin) is approximately:

$$A = \frac{P}{k \, \Delta T}$$

where $k$ is a heat transfer coefficient. A commonly used value for painted steel in free air is about $5.5\ \text{W/m}^2\text{K}$. This is an approximation, and actual behavior depends on mounting, airflow, and enclosure material, so verify with the enclosure manufacturer's thermal data.

**Example** (a calculator combining these formulas):

```python
import math

def ppi(w_px, h_px, diag_in):
    return math.hypot(w_px, h_px) / diag_in

def angular_size_deg(char_mm, distance_mm):
    return math.degrees(2 * math.atan(char_mm / (2 * distance_mm)))

def enclosure_area_m2(power_w, delta_t_k, k=5.5):
    return power_w / (k * delta_t_k)

print(f"PPI: {ppi(1280, 800, 10.1):.1f}")
print(f"Angular size: {angular_size_deg(5, 700):.2f} deg")
print(f"Enclosure area: {enclosure_area_m2(60, 15):.2f} m^2")
```

**Output**

```text
PPI: 149.4
Angular size: 0.41 deg
Enclosure area: 0.73 m^2
```

### Practical Selection Scenarios

| Scenario | Suggested hardware | Reasoning |
| --- | --- | --- |
| Packaging machine with one operator station | Panel-mount touch panel, 7"-10" | Sealed, low cost, project downloads directly |
| Food processing line with daily washdown | Stainless panel-mount or IP66/IP69K panel PC | Ingress protection and cleanability |
| Water treatment plant control room | Industrial PCs or rack servers with multiple displays | SCADA, historian, and alarm management |
| Large plant maintenance rounds | Rugged tablet with web HMI | Roaming access to diagnostics |
| Machine commissioning and jogging | Wireless handheld with E-stop and enabling switch | Local control near moving equipment |
| Edge data collection with dashboards | Fanless box PC plus remote display | Compute for protocol conversion and analytics |

### Lifecycle, Maintenance, and Integration

- **Lifecycle and spares**: check the vendor's announced availability period and replacement policy. Embedded panels usually have long-published lifecycles, while consumer tablets may be obsolete within a few years.
- **Project migration**: moving a project between panel generations may require conversion tools and screen re-layout. Test before committing to a replacement.
- **Backup and restore**: keep offline copies of the HMI project, firmware images, licenses, and configuration exports for every device.
- **Time synchronization**: use NTP or PTP so alarm and event timestamps align across PLCs, HMIs, and servers.
- **Protocol support**: confirm the HMI has a native driver for the PLC (for example, EtherNet/IP, PROFINET, Modbus TCP, or OPC UA). Behavior and tag-count limits vary by model and runtime license.
- **Licensing**: runtime licenses can be tied to tag count, client count, or features, and they affect total cost.
- **Cybersecurity**: apply hardening guidance from the vendor and from industrial security frameworks such as IEC 62443. Disable unused services and ports, change default credentials, and restrict remote access.

**Conclusion**

Panel-mount HMIs offer robust, cost-effective operation for individual machines. Industrial PCs provide the compute and software flexibility for supervisory and data-intensive tasks. Mobile HMIs add operator mobility but require careful attention to wireless design, cybersecurity, and safety functions. Most plants combine all three, so the choice should follow the operating environment, required software capability, safety requirements, and support lifecycle.

**Related Topics**

- HMI screen design and ISA-101 principles
- Alarm management and rationalization (ISA-18.2)
- Industrial communication protocols for HMI-to-PLC connections (OPC UA, Modbus TCP, EtherNet/IP, PROFINET)
- Web-based and HTML5 HMI platforms
- Industrial cybersecurity for HMI devices (IEC 62443)
- Wireless network design for industrial sites
- Functional safety for handheld and wireless control devices
- Soft PLC and edge computing on industrial PCs