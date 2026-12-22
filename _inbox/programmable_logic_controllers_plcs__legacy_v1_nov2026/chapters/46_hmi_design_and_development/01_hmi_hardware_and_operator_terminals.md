## HMI Hardware and Operator Terminals


### Overview

A **Human-Machine Interface (HMI)** is the means by which an operator observes and interacts with a machine or process. **HMI hardware** is the physical platform that hosts the operator interface: the display, the input devices, the processing unit, the communication ports, the enclosure, and the power and mounting provisions. An **operator terminal** is the packaged device that combines these elements and is installed at the machine, on a control panel door, on a pedestal, or on a mobile support arm.

For PLC engineers, hardware selection decides whether an HMI project succeeds in the field. A well-designed screen is of little value if the terminal is unreadable in sunlight, unusable with gloves, too slow to render trends, not rated for washdown, or lacks the protocol drivers to reach the controller.

**Refresher: PLC.** A Programmable Logic Controller (PLC) is a ruggedized industrial computer that executes control logic cyclically (read inputs, execute program, write outputs). The HMI is typically a separate device that reads and writes PLC data over a network, so HMI performance and behavior depend on the communication link as well as the terminal itself.

**Key Points**

- HMI hardware selection is a multi-criteria decision covering display, processing, connectivity, environment, safety interaction, lifecycle, and cost.
- Terminals range from small text panels to industrial panel PCs running full SCADA clients.
- The HMI is a supervisory and operating device. Safety functions such as emergency stop must remain hardwired or implemented in certified safety systems, not in touchscreen software.
- Specifications, ratings, and features vary by vendor, model, and firmware, so confirm all values against current manufacturer datasheets.

### Categories of Operator Terminals

| Category | Description | Typical use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| **Text / alphanumeric panels** | Small monochrome or segment displays with keys | Simple machines, parameter entry | Low cost, robust, simple | Minimal graphics, limited information |
| **Basic graphic panels** | Small to mid-size color displays, fixed-function runtime | Standalone machines, OEM equipment | Cost-effective, easy engineering | Limited scripting, trending, and storage |
| **Advanced / smart HMI panels** | Embedded OS with rich runtime (alarms, recipes, trends, scripting, web server) | Production machines, small cells | Strong feature set, vendor-integrated engineering | Vendor lock-in, fixed hardware |
| **Industrial panel PCs (IPC)** | Full PC architecture with Windows or Linux and SCADA/HMI software | Line supervision, data-heavy applications | High performance, open software, multi-application | Higher cost, OS maintenance, lifecycle management |
| **Box PCs with separate display** | Compute unit plus a remote monitor | Distributed or compact layouts | Flexible placement, easy replacement | More cabling and components |
| **Thin clients / web terminals** | Display device that renders a server-hosted or browser-based HMI | Centralized, multi-station deployments | Centralized management, easy replacement | Depends on network and server availability |
| **Mobile and handheld terminals** | Tablets and wireless panels, sometimes with enabling switch and e-stop | Commissioning, maintenance, roaming operators | Mobility, flexible access | Wireless risk, battery, safety and ruggedness concerns |
| **Operator stations with physical controls** | Panel combined with pushbuttons, selector switches, keypads | Machines requiring tactile operation | Tactile feedback, reliable in harsh use | More wiring and space |
| **Integrated PLC-HMI devices** | Controller and display in a single housing | Compact machines | Lower cost and footprint | Coupled lifecycle, reduced modularity |

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="100%" role="img" aria-label="HMI Terminal Hardware Architecture (svg_diagram)">
<title>HMI Terminal Hardware Architecture (svg_diagram)</title>
<rect width="900" height="460" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">HMI Terminal Hardware Architecture (svg_diagram)</text>
<rect x="20" y="55" width="650" height="360" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="345" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0d47a1">Operator Terminal</text>
<rect x="40" y="95" width="190" height="130" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="135" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">Display Module</text>
<text x="135" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">LCD panel + backlight</text>
<text x="135" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Touch sensor + controller</text>
<text x="135" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Cover glass / overlay</text>
<text x="135" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Front-face gasket</text>
<rect x="255" y="95" width="190" height="130" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="350" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">Processing Unit</text>
<text x="350" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">CPU / SoC + GPU</text>
<text x="350" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">RAM + flash / SSD</text>
<text x="350" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">OS + HMI runtime</text>
<text x="350" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">RTC + backup battery</text>
<rect x="470" y="95" width="180" height="130" rx="6" fill="#ffffff" stroke="#1565c0" />
<text x="560" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0d47a1">Power Section</text>
<text x="560" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">24 V DC input</text>
<text x="560" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Reverse-polarity protection</text>
<text x="560" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Isolation + filtering</text>
<text x="560" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Optional UPS / battery</text>
<rect x="40" y="245" width="405" height="150" rx="6" fill="#ffffff" stroke="#2e7d32" />
<text x="242" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1b5e20">Interfaces</text>
<text x="242" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ethernet (1 to 2 ports, switch or dual NIC)</text>
<text x="242" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Serial RS-232 / RS-422 / RS-485</text>
<text x="242" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fieldbus option (PROFIBUS, CAN, etc.)</text>
<text x="242" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">USB host / device, SD or CFast slot</text>
<text x="242" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Audio, camera, Wi-Fi, Bluetooth (model dependent)</text>
<rect x="470" y="245" width="180" height="150" rx="6" fill="#ffffff" stroke="#e65100" />
<text x="560" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#bf360c">Enclosure</text>
<text x="560" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Front IP65 / IP66 / IP69K</text>
<text x="560" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Type 4 / 4X (NEMA)</text>
<text x="560" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Clamps or bracket mounting</text>
<text x="560" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Thermal design (fanless)</text>
<text x="560" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Vibration / shock rating</text>
<line x1="670" y1="235" x2="718" y2="235" stroke="#37474f" stroke-width="2" marker-end="url(#a1)" />
<text x="694" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">network</text>
<rect x="720" y="55" width="160" height="360" rx="10" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="800" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#bf360c">Connected Systems</text>
<text x="800" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">PLC / controller</text>
<text x="800" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Drives, I/O</text>
<text x="800" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">SCADA server</text>
<text x="800" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Historian / MES</text>
<text x="800" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Printers, scanners</text>
<text x="800" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Remote access</text>
</svg>

### Display Technology

#### Panel Types

| Technology | Description | Advantages | Considerations |
| --- | --- | --- | --- |
| **TFT LCD** | Active-matrix liquid crystal with LED backlight | Mature, cost-effective, wide size range | Viewing angle and contrast vary by sub-technology |
| **IPS-type LCD** | In-plane switching variant | Wide viewing angles, stable color | Typically higher cost |
| **Monochrome / STN LCD** | Passive-matrix, low resolution | Very low power, low cost | Limited visual information |
| **E-paper** | Reflective, bistable | Sunlight readability, very low power | Slow refresh, limited color, niche use |
| **OLED** | Self-emissive | High contrast, thin | Burn-in concerns, uncommon in industrial panels [Unverified] for lifetime in 24/7 use |

#### Key Display Parameters

| Parameter | Meaning | Selection guidance |
| --- | --- | --- |
| **Diagonal size** | Typical sizes from about 4" to 24" and above | Choose by information density and viewing distance |
| **Resolution** | Pixels, for example 800×480, 1280×800, 1920×1080 | Match to the screen design resolution to avoid scaling blur |
| **Aspect ratio** | 4:3, 16:9, 16:10 | Widescreen is common for modern panels |
| **Brightness** | Luminance in cd/m² (nits) | Higher for bright or sunlit locations. 300 to 500 cd/m² is common indoors, and high-brightness options exist for outdoor use |
| **Contrast ratio** | Ratio of white to black luminance | Higher improves legibility |
| **Viewing angle** | Angle range with acceptable contrast | Wide angles for operators who view the panel off-axis |
| **Backlight lifetime** | Hours to half brightness | Often specified in the tens of thousands of hours. Verify the datasheet |
| **Color depth** | Bits per pixel or number of colors | Affects gradients and imagery |
| **Operating temperature** | Rated ambient range | Cold environments reduce LCD response and may require heaters |

**Pixel density** relates resolution and size:

$$\text{PPI} = \frac{\sqrt{w_p^2 + h_p^2}}{d}$$

where $w_p$ and $h_p$ are the horizontal and vertical pixel counts and $d$ is the diagonal in inches. For example, a 1280×800 panel with a 10.1" diagonal has $\text{PPI} = \sqrt{1280^2 + 800^2}/10.1 \approx 149$.

#### Readability and Viewing Distance

Legibility depends on the visual angle that text subtends at the operator's eye. A common ergonomic rule is that critical text should subtend roughly 16 to 22 arc-minutes or more. For a character height $h$ viewed at distance $D$:

$$\theta = 2\arctan\left(\frac{h}{2D}\right)$$

For small angles, $h \approx \theta \cdot D$ with $\theta$ in radians. For example, at $D = 700\,\text{mm}$ and $\theta = 20' = 0.0058\,\text{rad}$, the minimum character height is about $h \approx 4.1\,\text{mm}$. Standards and guidelines (for example ISO 9241 and EN 894 series) give detailed recommendations, and the exact thresholds depend on the application. [Unverified] for the exact figures required by a given regulation or customer standard.

### Touch Technology

| Technology | Principle | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Resistive (analog, 4/5-wire)** | Pressure bends a flexible layer onto a conductive layer | Works with gloves, stylus, any object. Tolerant of liquids | Lower optical clarity, no true multi-touch, wears over time |
| **Projected capacitive (PCAP)** | Electrodes sense capacitance change from conductive touch | Excellent clarity, multi-touch, gestures, durable glass | Standard setups do not respond to thick non-conductive gloves. Water droplets can cause false touches without tuning |
| **Surface acoustic wave (SAW)** | Ultrasonic waves across the glass surface | Very clear, durable | Sensitive to contaminants on the surface, less common now |
| **Infrared** | IR beam matrix across the screen | Works with any object, scalable to large sizes | Bezel height, dust and sunlight sensitivity |
| **Keypad / function keys** | Physical keys | Tactile, glove-friendly, no touch errors | Fixed legends, less flexible |

**Selection notes**

- **Gloves**: PCAP controllers often offer a "glove mode" with increased sensitivity, with performance depending on glove material and thickness. Test with the actual gloves used.
- **Wet environments**: choose controllers with water rejection and verify behavior with water on the surface.
- **Multi-touch gestures**: PCAP supports pinch and swipe. Avoid designs that rely on gestures for critical functions, since operators in gloves or under vibration may not execute them reliably.
- **Cleaning**: a flat, sealed glass front simplifies cleaning in food, pharmaceutical, and hygienic applications.
- **Accidental activation**: provide a screen-clean or touch-lock mode so wiping the screen does not trigger commands.

### Processing Platform

#### Embedded Panel Platform

| Element | Typical content | Notes |
| --- | --- | --- |
| **CPU / SoC** | Arm-based or x86 low-power processor | Determines graphics smoothness, trend rendering, and web content performance |
| **RAM** | From tens of MB (small panels) to several GB (panel PCs) | Large screens, many tags, and recipes need more memory |
| **Storage** | Internal flash, SD, CFast, SSD, eMMC | Industrial-grade flash with wear leveling and endurance suited to frequent logging |
| **Operating system** | Proprietary RTOS, embedded Windows, Linux, Android (less common) | Affects security patching, software ecosystem, and lifecycle |
| **HMI runtime** | Vendor runtime or SCADA client | Defines alarm, recipe, trend, script, and driver capabilities |
| **Real-time clock** | Backed by battery or supercapacitor | Needed for timestamping alarms and logs |

#### Embedded Panel vs Industrial Panel PC

| Criterion | Embedded HMI panel | Industrial panel PC |
| --- | --- | --- |
| **Software** | Vendor runtime, fixed feature set | Any compatible SCADA/HMI or custom application |
| **Performance** | Sufficient for typical machine screens | Higher, suited to heavy graphics, video, and analytics |
| **Startup time** | Often fast (seconds to a minute) | Longer boot, OS dependent |
| **Maintenance** | Firmware updates | OS patches, antivirus, backups |
| **Reliability** | Fewer moving parts and a simpler software stack | Depends on OS hardening and storage |
| **Lifecycle** | Tied to vendor product lifecycle | Component lifecycle varies. Check long-term availability programs |
| **Cost** | Lower | Higher |
| **Typical protocols** | Vendor-supported drivers | Wide driver and OPC UA client support |

Choose the simplest platform that meets the requirements, because added capability brings maintenance burden.

### Connectivity and Protocols

| Interface | Typical use | Notes |
| --- | --- | --- |
| **Ethernet (10/100/1000 Mbit/s)** | Primary link to PLCs and servers | Often with a built-in switch for daisy chaining. Dual ports may separate OT and IT networks |
| **Serial RS-232 / RS-422 / RS-485** | Legacy PLC and device links | Common for Modbus RTU and vendor serial protocols |
| **Fieldbus options** | PROFIBUS DP, CAN/CANopen | Via integrated port or add-on module |
| **USB host / device** | Barcode scanners, keyboards, USB drives, project transfer | Disable unused ports for security |
| **SD / CFast / SSD slots** | Data logging, recipe backup, firmware update | Use industrial-grade media |
| **Wi-Fi / Bluetooth** | Mobile terminals, tablet integration | Model dependent. Evaluate security and reliability |
| **Audio / camera inputs** | Voice alerts, video surveillance | Rare on basic panels |
| **Digital I/O or function keys** | Local hardware keys, lamps | Some models integrate them |

**Communication drivers** vary by terminal. Typical protocol support includes vendor-native PLC protocols, Modbus TCP and RTU, EtherNet/IP, PROFINET, and OPC UA client or server functions. Availability depends on the model and runtime version, so verify the driver list against the intended PLC. [Unverified] for any specific model.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent communication standard that exposes a typed address space of Objects, Variables, and Methods over secure sessions. Many modern terminals can act as an OPC UA client to read PLC data, and some can act as a server to expose their own data.

### Communication Load Estimation

HMI polling creates network and PLC load. For $N$ tags read in a screen, grouped into blocks, with a polling period $T$ (seconds), the average data rate is approximately:

$$R_{data} = \frac{N \cdot S}{T}$$

where $S$ is the average bytes per tag, ignoring protocol overhead. For example, 500 tags of 4 bytes polled every 1 s gives about 2000 bytes/s of payload. The effective protocol overhead and the PLC's service capacity often dominate, so measure on the real system. Techniques to reduce load include:

- Group contiguous addresses into **block reads**.
- Read only the **tags on the active screen** (many runtimes do this automatically for visible objects).
- Use **different update rates** for fast and slow data.
- Use **change-driven or subscription-based** mechanisms (for example OPC UA subscriptions) where supported.

### Environmental and Mechanical Specifications

| Specification | Meaning | Typical considerations |
| --- | --- | --- |
| **IP rating (IEC 60529)** | Ingress protection against solids and liquids | Front IP65 is common for panels. IP66 and IP69K for washdown. The rating usually applies to the **front face when correctly mounted**, not the rear |
| **NEMA / UL Type** | North American enclosure types (for example Type 4, 4X, 12) | Type 4X adds corrosion resistance |
| **Operating temperature** | Ambient range | Include internal cabinet heat rise, not only room temperature |
| **Humidity** | Non-condensing or condensing rating | Check condensation tolerance |
| **Vibration and shock (IEC 60068-2)** | Mechanical robustness | Machines with strong vibration need verified ratings |
| **EMC (IEC 61000-6-2 / -6-4, IEC 61000-4-x)** | Immunity and emissions | Needed for CE marking in industrial environments |
| **Hazardous locations** | ATEX / IECEx, UL Class I Div 2 or Zone 2 | Specialized or purged enclosures for explosive atmospheres |
| **Marine and rail approvals** | DNV, ABS, EN 50155 and similar | Required in specific sectors |
| **Chemical and UV resistance** | Front foil or glass resistance to cleaning agents, sunlight | Check against actual cleaning chemicals |
| **Hygienic design** | Smooth surfaces, no crevices | Food and pharma. Stainless-steel and glass enclosures |

**IP rating digit meaning (IEC 60529)**

| Digit position | Meaning | Examples |
| --- | --- | --- |
| First digit | Solids protection (0 to 6) | 5 = dust protected, 6 = dust tight |
| Second digit | Liquids protection (0 to 9) | 5 = water jets, 6 = powerful water jets, 7 = temporary immersion |
| IP69K | Defined in ISO 20653 (road vehicles) | High-pressure, high-temperature washdown |

**Mounting**

- **Panel cut-out mounting**: standard for door and console installs. Use the manufacturer's cut-out dimensions, tolerance, and clamp torque to keep the gasket seal.
- **VESA / arm / pedestal mounting**: for stand-alone and operator stations.
- **Flush glass front**: improves cleanability and appearance.
- **Rear access**: leave room for connectors, bend radii, and ventilation.

### Thermal Design

Most industrial terminals are **fanless** and rely on conduction and convection. Heat from the terminal and the cabinet affects reliability.

A simple steady-state estimate of the temperature rise inside a sealed enclosure is:

$$\Delta T = \frac{P}{k \cdot A}$$

where $P$ is the dissipated power (W), $k$ is the effective heat transfer coefficient of the enclosure surface (about 5 to 6 W/(m²·K) for painted sheet steel in still air is a commonly used estimate), and $A$ is the effective surface area (m²). For example, 120 W dissipated in an enclosure of effective area 2.0 m² with $k = 5.5$ gives $\Delta T \approx 10.9\,\text{K}$.

[Inference] This is a rough planning estimate. Use the enclosure manufacturer's thermal calculation tools and the terminal's derating curves for design decisions.

Practices:

- Mount the terminal where the **rear ambient** stays within its rating, not only the room ambient.
- Observe **orientation limits**. Some terminals derate or restrict operating temperature when mounted in certain orientations.
- Avoid placing the terminal directly above heat sources such as drives and power supplies.
- Use panel fans, heat exchangers, or air conditioners for high-dissipation cabinets.
- Check **cold-start behavior**, since LCDs can be slow or unresponsive near the lower limit.

### Power Supply and Electrical Considerations

| Topic | Guidance |
| --- | --- |
| **Supply voltage** | Most terminals use 24 V DC, with a tolerance range given in the datasheet (for example 19.2 to 28.8 V). Some panel PCs accept wider ranges or AC input |
| **Power consumption** | From a few watts (small panels) to over 50 W (large panel PCs). Size the supply with margin, and account for inrush current |
| **Protection** | Fuse or circuit breaker as recommended, reverse-polarity protection, and surge protection where cabling is long |
| **Grounding / PE** | Connect functional earth per the manual with short, low-impedance connections. Poor grounding degrades touch behavior and EMC immunity |
| **Isolation** | Verify whether the supply input is isolated. Ground loops can occur with shared 0 V and communication shields |
| **UPS and graceful shutdown** | Panel PCs with Windows or Linux should shut down cleanly to avoid file system corruption. Use a UPS or a supercapacitor module with a shutdown signal |
| **Brown-out behavior** | Verify that the terminal restarts correctly and the application resumes without operator intervention |

Use **segregated power** for the HMI and the control I/O where possible so that a short on an output load does not brown out the terminal.

### Human Factors and Ergonomic Placement

| Factor | Guidance |
| --- | --- |
| **Mounting height** | Place the screen so that the center is roughly at the operator's eye level or slightly below, depending on the posture. Follow ergonomic standards for the region (for example EN 894 and ISO 9241 series) |
| **Viewing angle** | Tilt or angle the display to reduce reflections and parallax |
| **Reflections and glare** | Avoid mounting facing windows or strong lights. Use anti-glare or anti-reflective coatings |
| **Reach** | Keep frequently used controls within comfortable reach. Reserve the screen edges for secondary functions |
| **Touch target size** | Make touch targets large enough for the expected input method. A commonly used guideline is a minimum of about 9 to 10 mm for fingers, and larger for gloved operation. [Unverified] for the required size in any specific standard |
| **Lighting and night operation** | Provide dimming and a dark theme where operators work in low light |
| **Noise and audio** | Alarm tones must be audible over background noise but not distracting |
| **Accessibility** | Consider color-vision deficiency by not relying on color alone, and consider multiple languages and character sets |

For deeper guidance on screen design, alarm presentation, and navigation, consult the applicable HMI design standards and guidelines (for example ISA-101 for HMI design in process automation and ISA-18.2 / IEC 62682 for alarm management).

### Physical Controls and Safety Interaction

Not every function belongs on a touchscreen.

| Control | Recommended implementation |
| --- | --- |
| **Emergency stop** | Hardwired, certified e-stop device wired into the safety circuit. **Never a software button** |
| **Enabling device (three-position)** | Hardwired enabling switch in safety circuit, for example on mobile terminals used in robot teach or maintenance |
| **Mode selector (auto/manual/teach)** | Key switch or hardwired selector for safety-relevant modes |
| **Start/stop, jog** | Physical pushbuttons where tactile or glove-friendly operation or latency matters |
| **Safety status display** | The HMI may *display* safety state, but must not be the means of achieving a safety function |

Safety-related control functions fall under standards such as **ISO 13849-1** and **IEC 62061** (machinery safety), and device standards such as **IEC 60204-1** (electrical equipment of machines). The touchscreen, its operating system, and its network path are generally not designed to meet the integrity requirements of safety functions, unless the device is explicitly certified for them.

**Mobile terminal considerations**

- Wireless e-stop on handhelds requires a certified safety communication path. Verify the safety concept and the product's certifications.
- Provide **pairing and zone logic** so a handheld can only control the machine it is physically near.
- Define behavior on **loss of connection**. Typically, outputs go to a safe state and motion stops.

### Cybersecurity of HMI Hardware

HMI terminals sit between operators and controllers, and are common attack targets.

| Risk | Control |
| --- | --- |
| **Unauthorized physical access** | Lockable cabinet or door, disable unused USB and SD slots, BIOS or boot password on panel PCs |
| **Weak authentication** | Individual user accounts, role-based access, strong passwords, no shared default credentials |
| **Unpatched OS or runtime** | Patch management policy. Embedded panels via firmware updates, panel PCs via OS and application updates |
| **Open services** | Disable unneeded services such as web server, VNC, FTP, and remote desktop. Where required, use encrypted and authenticated variants |
| **Unencrypted traffic** | Prefer secure protocols (for example OPC UA with security policies, HTTPS) where the terminal and controller support them |
| **Malware via removable media** | Media control policy, scanning stations, application whitelisting on panel PCs |
| **Network exposure** | Segment OT networks, use firewalls, avoid direct internet exposure |
| **Remote access** | VPN or secure gateway with multi-factor authentication, session logging, and approval workflows |
| **Credential storage** | Do not store passwords in project files or scripts |

IEC 62443 is the family of standards used for industrial automation and control system security and includes requirements for components and system integrators. Where a customer requires it, select terminals and platforms with documented conformity and a vulnerability-handling process.

### Selection Workflow

```mermaid
flowchart TD
    A["1. Define operator tasks and information needs"] --> B["2. Define environment (indoor, washdown, hazardous, temperature, vibration)"]
    B --> C["3. Define scope (tags, screens, alarms, recipes, trends, scripts, video)"]
    C --> D["4. Choose platform class (text, graphic panel, smart panel, panel PC, thin client, mobile)"]
    D --> E["5. Choose display size, resolution, brightness, touch type"]
    E --> F["6. Verify protocols and interfaces against the PLC and network"]
    F --> G["7. Check safety interaction (hardwired controls, enabling devices)"]
    G --> H["8. Check security, user management, and update model"]
    H --> I["9. Check mounting, thermal, power, and approvals"]
    I --> J["10. Check lifecycle, spares, support, and total cost"]
    J --> K{"Requirements satisfied?"}
    K -->|"No"| D
    K -->|"Yes"| L["11. Prototype, test with real operators, finalize"]
```

#### Selection Checklist

| Category | Questions |
| --- | --- |
| **Function** | How many screens, tags, alarms, recipes, and trends? Is video, a web browser, or a PDF viewer needed? |
| **Display** | What diagonal and resolution? Which viewing distance? Is high brightness required? |
| **Input** | Gloves? Wet hands? Need for physical keys, barcode scanners, RFID? |
| **Connectivity** | Which PLC protocols, how many Ethernet ports, any serial devices or fieldbus options? |
| **Performance** | Boot time, screen change time, trend rendering, memory needs? |
| **Environment** | IP and NEMA type, temperature, vibration, chemical exposure, hazardous area? |
| **Safety** | Are e-stop or enabling switches needed? Are they separate from the touchscreen? |
| **Security** | User management, audit trail, encrypted communication, patch process? |
| **Engineering** | Which software toolchain, licensing, and runtime? Is it compatible with the PLC platform and team skills? |
| **Lifecycle** | Product availability horizon, spare parts, firmware support, and migration path? |
| **Compliance** | CE, UL, ATEX, marine, FDA/hygienic, or customer standards? |
| **Cost** | Hardware, software licenses, engineering effort, maintenance, and downtime risk |

### Sizing the Screen

A rough sizing approach based on content:

1. List the **simultaneous information** needed on the main screen (process graphic, key values, alarm banner, navigation).
2. Choose the **minimum readable text height** from the viewing distance (see the readability formula).
3. Estimate how many text lines or objects fit, then select a resolution and size that provide them without crowding.
4. Reserve a navigation bar and an alarm banner region, commonly along the top or bottom.

**Example**

For an operator standing 0.8 m from the panel, with a required text angle of 20 arc-minutes:

$$h = 2D\tan\left(\frac{\theta}{2}\right) \approx 2 \cdot 800\,\text{mm} \cdot \tan(0.00291\,\text{rad}) \approx 4.65\,\text{mm}$$

**Output**

On a 10.1" 1280×800 panel (about 149 PPI, so about 5.9 pixels per mm), a 4.65 mm character height corresponds to roughly 27 pixels. A font of about 27 px cap height (about 36 px font size, depending on the typeface) meets the requirement for primary text. Smaller text may be acceptable for secondary information.

### Example: Specification Sheet for a Machine HMI

**Example**

```yaml
hmi_requirements:
  application: "Packaging line station 3, indoor, wet cleaning"
  operator_distance_mm: 800
  gloves: nitrile, thin
  display:
    size_in: 10.1
    resolution: 1280x800
    brightness_cd_m2_min: 400
    viewing_angle: wide
  touch:
    type: projected_capacitive
    glove_mode: required
    water_rejection: required
  platform:
    class: smart_panel
    storage: industrial_flash
    rtc_backup: required
  interfaces:
    ethernet_ports: 2          # one to PLC network, one to plant network
    usb: 1                     # service only, to be disabled in production
    serial: none
  protocols: [vendor_plc_native, opcua_client]
  environment:
    front_ip: IP66
    ambient_c: [0, 45]
    vibration: standard_machine
  safety:
    estop: hardwired_external
    enabling_switch: not_required
  security:
    user_roles: [operator, maintenance, engineer]
    remote_access: vpn_only
  lifecycle:
    availability_years_min: 10
```

Values are illustrative. Real requirements derive from the application, customer specifications, and manufacturer datasheets.

### Installation and Commissioning

#### Mounting and Wiring Practices

1. Verify the **cut-out** dimensions and panel thickness against the datasheet, then deburr the edges.
2. Check the **gasket** for correct seating and apply clamp torque evenly to preserve the IP rating.
3. Route **communication cables** separately from power and drive cables, and use shielded cable where specified, with shield grounding per the manual.
4. Observe **bend radius** and strain relief at connectors, and use locking or industrial connectors where vibration is present.
5. Provide a **service loop** and keep the **rear ventilation clearance**.
6. Label ports and cables for maintenance.
7. Install **cable glands** or sealed passages for cables entering the enclosure.

#### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Power-up with supply measured at the terminal under load |
| 2 | Display, backlight, touch calibration, and touch accuracy at edges |
| 3 | Network configuration: IP address, subnet, gateway, no address conflicts |
| 4 | Communication status to every controller and server, including reconnect after cable removal |
| 5 | Screen update time and screen navigation time with the full tag load |
| 6 | Alarm display, acknowledgement, and audible output |
| 7 | User login, roles, timeouts, and logging |
| 8 | Recipe load, save, and backup to external media |
| 9 | Behavior on **power loss and restart** (data retention, startup screen, communication re-establishment) |
| 10 | Clock synchronization (NTP or controller time) |
| 11 | Backup of the HMI project and settings stored off-device |
| 12 | Disabled unused services and ports, changed default credentials |
| 13 | Operator test with real gloves and in real lighting |

### Maintenance, Spares, and Lifecycle

| Topic | Practices |
| --- | --- |
| **Backups** | Keep project source, runtime image, and configuration backups under version control. Test restoration |
| **Spare parts strategy** | Stock a spare terminal of the same model or an approved replacement. For panel PCs, keep a disk image |
| **Backlight and display aging** | Backlight brightness decreases over time. Use dimming and screen savers to extend life |
| **Battery replacement** | RTC and memory backup batteries need periodic replacement per the manual. Plan a schedule |
| **Cleaning** | Use cleaners approved by the manufacturer, and use the screen-clean lock function |
| **Firmware and software updates** | Use a controlled update procedure with rollback. Test on a spare unit |
| **Obsolescence management** | Monitor manufacturer lifecycle notices, plan migration before end-of-sale, and keep the project convertible to the successor platform |
| **Documentation** | Keep datasheets, installation guides, passwords (in a secure vault), and network diagrams current |

**Migration note**: moving a project between terminal generations often requires adjusting resolution, fonts, driver parameters, and scripts. [Inference] Budget time for re-testing even when the engineering tool offers an automatic conversion.

### Terminal Form Factors and Typical Applications

| Application | Typical terminal | Rationale |
| --- | --- | --- |
| Small OEM machine | Compact graphic panel (4" to 7") | Low cost, simple parameter and alarm handling |
| Packaging or assembly machine | 7" to 15" smart panel with PCAP touch | Rich graphics, recipes, alarms |
| Process area / control room | Panel PC or multiple monitors with SCADA client | Many tags, trends, historian access |
| Food and beverage washdown | IP66/IP69K stainless-steel panel | Cleanability and hygiene |
| Outdoor or sunlit installations | High-brightness, wide-temperature panel, shaded mounting | Readability and thermal tolerance |
| Hazardous area | Certified (ATEX / IECEx / Class I Div 2) terminal or purged enclosure | Explosion protection |
| Maintenance and commissioning | Rugged tablet or handheld with Wi-Fi | Mobility, diagnostics |
| Remote or distributed sites | Web client on a thin client or tablet | Centralized management |
| Operator console with joysticks | Panel with physical controls and display | Tactile precision |

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Screen blank but unit powered | Backlight failure, brightness set to zero, display cable fault | Check backlight settings, test with external monitor if available, replace unit if the backlight has failed |
| Touch inaccurate or drifting | Calibration lost, electrical noise, grounding fault, moisture | Recalibrate, check PE connection and cable routing, dry and clean the screen |
| Phantom touches | Water droplets, contamination, EMI, damaged sensor | Use water-rejection mode, clean the screen, verify grounding, replace the touch sensor |
| Touch does not respond with gloves | PCAP sensitivity too low for glove thickness | Enable glove mode, use thinner gloves, or choose resistive touch or physical keys |
| Terminal reboots randomly | Supply droop or noise, overheating, firmware fault | Measure supply under load, verify ambient and ventilation, update firmware |
| No communication with PLC | Wrong IP or subnet, protocol mismatch, cable or switch fault, firewall | Verify addressing and driver settings, ping the PLC, check link LEDs, review access rules |
| Slow screen changes | Too many tags per screen, heavy graphics, slow storage, network latency | Reduce tags and animations, use block reads, increase polling interval, upgrade storage or hardware |
| Alarm timestamps wrong | RTC drift, dead battery, no time synchronization | Replace backup battery, configure time sync |
| File system corruption on panel PC | Power loss without shutdown, worn flash | Add UPS and shutdown logic, use industrial flash, enable write protection features |
| Display condensation | Rapid temperature change, high humidity | Allow warm-up, use cabinet heaters or climate control, check rating |
| Image burn-in or faded areas | Static content over long periods on susceptible panels | Use screen saver or dimming, vary content |
| Water ingress behind panel | Damaged or improperly compressed gasket, wrong cut-out | Replace the gasket, correct the cut-out, torque the clamps evenly |
| Unit overheats | Insufficient ventilation, high cabinet temperature, wrong orientation | Improve cooling, relocate, check derating curves and mounting orientation |

### Best Practices

- Select the terminal around **operator tasks and the environment**, then fit the feature set, rather than starting from the largest available screen.
- Specify **display resolution and size** against a defined viewing distance and test legibility with real operators.
- Match **touch technology** to gloves, moisture, and cleaning routines, and validate on site.
- Keep **safety functions hardwired** and treat the HMI as a non-safety device.
- Verify **protocol drivers and PLC compatibility** before purchase, since a missing driver can force costly redesign.
- Design for **fail-safe behavior**: loss of HMI communication must not create hazardous machine states.
- Allow **thermal and power margin**, and ensure a clean shutdown path for PC-based terminals.
- Harden the terminal: **disable unused ports and services**, enforce roles and credentials, and keep an update policy.
- Maintain **backups and a spare** to restore a failed terminal quickly.
- Plan for **lifecycle**: check the manufacturer's availability commitments and keep the project portable.
- Standardize on a **small number of terminal models** across a plant to lower spares and training burden.
- Document the hardware selection decisions and the verified datasheet values.

**Key Points**

- HMI terminals range from small text panels to industrial panel PCs and mobile devices. Choose the simplest class that meets functional, environmental, and lifecycle needs.
- Display (size, resolution, brightness) and touch technology (resistive, projected capacitive, keys) must be matched to viewing distance, lighting, gloves, moisture, and cleaning.
- Verify communication drivers, interfaces, and performance against the PLC platform and network design.
- Environmental ratings (IP, NEMA type, temperature, vibration, EMC, hazardous-area approvals) apply under specific mounting conditions, so follow the manufacturer's installation requirements.
- Safety functions such as emergency stop and enabling devices stay hardwired and outside the touchscreen.
- Secure the terminal physically and logically, and manage patches, accounts, ports, and remote access.
- Plan thermal, power, backup, spares, and migration from the start.
- Ratings, performance values, and features differ per manufacturer, model, and firmware, so confirm against current datasheets.

**Conclusion**

HMI hardware and operator terminals form the physical interface between people and automated machinery. Effective selection and installation depend on understanding the operator's tasks and environment, matching display and touch technology to real working conditions, validating connectivity with the PLC and plant network, and keeping safety functions independent of the touchscreen. Sound engineering practice also includes thermal and power design, cybersecurity hardening, systematic commissioning, and lifecycle planning with backups and spares. By treating the terminal as a long-lived, maintained industrial asset rather than a simple screen, engineers deliver HMI systems that remain legible, reliable, secure, and serviceable throughout the machine's life.

**Related Topics**

- HMI screen design principles and ISA-101 guidelines
- Alarm management (ISA-18.2 / IEC 62682) and alarm presentation
- High-performance HMI and situational awareness
- HMI software platforms and runtime configuration
- Recipe management and data logging on HMI terminals
- User management, access control, and audit trails
- Web-based HMI and responsive design
- Mobile HMI, tablets, and wireless safety terminals
- Industrial cybersecurity (IEC 62443) for HMI and SCADA clients
- OPC UA client configuration on HMI terminals
- Machinery safety (ISO 13849-1, IEC 62061) and enabling devices
- Hazardous-area equipment (ATEX, IECEx, Class I Div 2)
- Industrial panel PC selection and OS hardening
- HMI project backup, version control, and migration