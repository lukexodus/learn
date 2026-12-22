## 6G Vision for Industrial Applications


### Introduction

**6G** is the informal name for the sixth generation of mobile systems. The ITU designates it **IMT-2030**, in the same way that 5G is IMT-2020. For industrial Cyber-Physical Systems (CPS) and Industry 4.0, the 6G vision is a network that does more than move bits. It is intended to sense the physical environment, host distributed AI, and meet tighter reliability and latency demands. It would also integrate with terrestrial, local, and satellite connectivity.

The material below separates three kinds of statements:

- **Documented status**: schedules and scope taken from published ITU-R and 3GPP material. These are cited and may change as the work progresses.
- **Technical reasoning**: engineering analysis of what the documented direction implies, labeled [Inference] where it goes beyond the sources.
- **Research-level concepts**: ideas under academic and industrial investigation that are not committed in any standard, labeled [Speculation].

6G is still in its study phase, so industrial requirements and technology choices are not final. Treat numeric targets as indicative.

**Key Points**

- 6G standardization runs through a study release (Release 20) and a first normative release (Release 21), with commercial systems expected around 2030.
- Industry-relevant themes are hyper-reliable low-latency communication, integrated sensing and communication (ISAC), AI-native networks, local/private deployment, and ubiquitous coverage.
- Industrial adopters should treat 5G and 5G-Advanced as the deployment path for the next several years and design them to be upgradable.

### Standardization Status and Timeline

Two bodies shape 6G. The ITU-R defines the IMT-2030 framework, requirements, and evaluation process. 3GPP develops the technical specifications that are submitted as candidate technology.

**ITU-R.** Recommendation ITU-R M.2160 defines the framework and six usage scenarios. The six scenarios are immersive communication, hyper reliable and low latency communication, massive communication, ubiquitous connectivity, AI and communication, and integrated sensing and communication, and ITU-R completed the IMT-2030 technical performance requirements in February 2026. M.2160 identifies fifteen capabilities, nine of them enhanced from IMT-2020 and six of them new. Submission of candidate radio interface technologies may begin at the 54th meeting of ITU-R Working Party 5D, planned for February 2027. [Connecting the world and beyond +2](https://www.itu.int/en/ITU-R/study-groups/rsg5/rwp5d/imt-2030/pages/default.aspx)

**3GPP.** 3GPP concluded that two releases are needed for 6G, with Release 20 devoted to studies and Release 21 to the normative work. The Release 20 6G study items cover scenarios and requirements, system architecture, radio, application enablement, security, management and orchestration, and lawful interception. The SA1 study on 6G use cases and service requirements is complete, and its report TR 22.870 was approved at TSG#111 in March 2026. That report is intended to be the stage-1 anchor for the Release 21 normative work. [Generations of Mobile Standards +3](https://www.3gpp.org/news-events/3gpp-news/sa1-6g-road)

The approved Release 21 timeline places the end of stage-2 work (including the 6G core architecture) in June 2028, the stage-3 final freeze in December 2028, and the ASN.1 and OpenAPI freeze in March 2029. 3GPP is expected to submit its 6G self-evaluation to ITU by the end of 2028 or early 2029, which supports commercial deployments from about 2030. [comsoc](https://techblog.comsoc.org/?p=1076563)[ericsson](https://www.ericsson.com/en/blog/2024/3/6g-standardization-timeline-and-technology-principles)

| Milestone | Status or Date |
| --- | --- |
| ITU-R M.2160 framework and six usage scenarios | Approved in late 2023 |
| IMT-2030 technical performance requirements | Completed February 2026 |
| 3GPP SA1 use-case study (TR 22.870) | Approved March 2026 |
| 3GPP Release 20 6G studies | Ongoing. The radio study is planned to run to June 2027 |
| ITU-R candidate submissions | May open February 2027 |
| 3GPP Release 21 stage-3 freeze | December 2028 |
| 3GPP submission to ITU-R | Late 2028 to early 2029 |
| First commercial 6G | Around 2030 |

```mermaid
flowchart LR
    A[Late 2023: ITU-R M.2160 framework] --> B[Feb 2026: IMT-2030 requirements complete]
    B --> C[Mar 2026: 3GPP TR 22.870 approved]
    C --> D[Rel-20 6G studies continue into 2027]
    D --> E[Feb 2027: ITU-R submissions may open]
    E --> F[Jun 2028: Rel-21 stage-2 complete]
    F --> G[Dec 2028: Rel-21 stage-3 freeze]
    G --> H[Late 2028 to early 2029: 3GPP submission to ITU-R]
    H --> I[About 2030: first commercial systems]
```

Dates reflect published plans as of October 2026 and may shift. Check the current 3GPP work plan and ITU-R WP 5D documents before relying on them.

### Why Industry Looks Beyond 5G

5G and 5G-Advanced already deliver private networks, URLLC features, time-sensitive networking integration, and positioning. The 6G discussion centers on gaps that remain painful in industrial deployments.

| Industrial Need | 5G and 5G-Advanced Situation | 6G Aspiration [Inference] |
| --- | --- | --- |
| Reliability and latency at acceptable cost | Reliability comes from robust modulation, duplication, and redundancy, which consume spectrum | HRLLC designed in from the start, aiming for better efficiency at the same reliability |
| Deterministic timing | TSN integration is an architectural add-on with time synchronization targets on the order of 1 µs | Time-sensitive operation as a native design goal, with tighter budgets [Speculation on exact values] |
| Positioning | Positioning features exist, with accuracy dependent on deployment and bandwidth | Native positioning and sensing with wider carriers |
| Environment sensing | Not part of the baseline system | ISAC as an integrated capability |
| AI | Added as optimizations and analytics | AI-native design across radio, core, and management |
| Private spectrum | Local licenses and shared bands, which vary by country | More mid-band capacity, but allocations are uncertain |
| Device energy | RedCap and ambient-IoT work in 5G-Advanced | Further reduction in device energy and cost |
| Operations | Slice orchestration and TSN integration are complex | Intent-driven automation |

A recurring theme in the standardization material is simplicity. A stated guiding principle is to keep 6G standards lean, streamlined, and efficient so as to avoid the complexity and fragmentation of earlier generations. The 6G radio study aims at a single, non-backward-compatible radio access technology. The lack of backward compatibility has direct consequences for migration planning, covered later. [linkedin](https://pl.linkedin.com/in/rafal-stein-87a83129)[whatthespec](https://whatthespec.net/3gpp/wi/1080072-fs-6g-radio)

### IMT-2030 Usage Scenarios and Industrial Interpretation

| Usage Scenario | Industrial Interpretation [Inference] |
| --- | --- |
| Immersive communication (IC) | AR and VR remote assistance, telepresence, interaction with a live digital twin |
| Hyper reliable and low-latency communication (HRLLC) | Wireless closed-loop motion control, robot coordination, safety-related signaling |
| Massive communication (MC) | Dense sensor fields, asset tags, battery-less and ultra-low-power devices |
| Ubiquitous connectivity (UC) | Coverage for remote sites such as mines, ports, and offshore assets, including satellite (NTN) links |
| AI and communication (AIAC) | Distributed inference and learning across devices, edge, and cloud, such as split computing and federated learning |
| Integrated sensing and communication (ISAC) | Detecting people and vehicles in safety zones, localizing AGVs, vibration and condition monitoring |

### Industrial Use Cases Under Study

TR 22.870 includes a section of further use cases on industry and verticals. Industrial examples include cooperating mobile robots, real-time digital twins, AR-guided tasks based on a 3D factory model, an independent 6G local network for a factory, industrial IoT, dynamic material management through spatial computing, and smart manufacturing enabled by autonomous robots. Several of these assume a locally operated 6G network, which echoes the private-network model of 5G. [itecspec](https://itecspec.com/3gpp/22.870/s/11)

ISAC receives particular attention. The ETSI ISG on ISAC published a report of advanced ISAC use cases that includes industrial robotics. A joint 6G-IA and 5G-ACIA activity described industrial ISAC use cases such as gesture recognition, vibration monitoring, optimization of flexible production flows, and hazard prevention. [arxiv](https://arxiv.org/pdf/2508.13736)[europa](https://smart-networks.europa.eu/wp-content/uploads/2025/10/2025_10_10_joint-webinar-6g-ia_5g-acia-_wg1-_sac.pdf)

### Indicative Capability Targets

Recommendation ITU-R M.2160 gives indicative capability values. The binding minimum requirements are in the separate technical performance requirements report. The table lists commonly cited M.2160 indicative values next to the IMT-2020 values. [Unverified] These figures were not re-checked against the final requirements report, so confirm them in the current ITU-R documents before using them in a specification.

| Capability | IMT-2020 (5G) | IMT-2030 Indicative |
| --- | --- | --- |
| Peak data rate | 20 Gbps | 50, 100, or 200 Gbps |
| User-experienced data rate | 100 Mbps | 300 or 500 Mbps |
| Latency (over the air) | 1 ms | 0.1 to 1 ms |
| Reliability (packet loss) | $10^{-5}$ | $10^{-5}$ to $10^{-7}$ |
| Connection density | $10^{6}$ per km² | $10^{6}$ to $10^{8}$ per km² |
| Mobility | 500 km/h | 500 to 1000 km/h |
| Positioning accuracy | Not a headline capability | 1 to 10 cm |

New capabilities for IMT-2030 also cover sensing, AI, coverage, security and resilience, and sustainability, each with its own metrics. Industrial planners should translate application requirements into these metrics rather than quoting headline numbers.

### Enabling Technologies

#### Spectrum and Radio Design

**Frequency ranges.** The 3GPP 6G radio study addresses frequencies up to 52.6 GHz, including all of FR1, the range around 7 GHz between FR1 and FR2-1, and FR2-1, and it excludes frequencies above 52.6 GHz. Sub-THz is therefore a research topic and is not part of the 3GPP Release 20 radio study. [whatthespec](https://whatthespec.net/3gpp/wi/1080072-fs-6g-radio)

**Design goals.** The requirements study calls for carriers of at least 200 MHz above 2 GHz and around 7 GHz, reuse of the existing 3.5 GHz site grid at about 7 GHz with comparable coverage, a common design that also meets vertical needs, and a harmonized design for terrestrial and non-terrestrial networks. The study also lists LDPC and Polar codes as the channel coding baseline, and covers waveform, numerology, MIMO operation, and duplexing improvements. [itecspec](https://itecspec.com/3gpp/38.914/s/1)[3gpp](https://www.3gpp.org/ftp/Meetings_3GPP_Sync/RAN4/Inbox/Chair_Notes/Main_Session_Notes/1.Mon/1.%20draft%20summary%20R4-2514508%20Topic%20summary%20for%20%5B116bis%5D%5B101%5D%206G%20system%20parameter.docx)

**Spectrum decisions.** WRC-27 agenda item 1.7 considers IMT identification of 4400 to 4800 MHz, 7125 to 8400 MHz, and 14.8 to 15.35 GHz, or parts of them. Parts of the 7 GHz range host governmental, military, and satellite services, and sharing studies with satellite services are contentious. Within ITU-R, there is reported difficulty over radio altimeter assumptions in the 4400 to 4800 MHz band, while field trials in Japan and Saudi Arabia have suggested that the 7 GHz band is suitable for 6G. Some administrations, such as the UK, propose opposing IMT identification in three of the four bands. The industrial implication is that mid-band 6G capacity is likely but not assured, and the available portions will differ by region. [WRC 27 AGENDA ITEM 1.7 +2](https://gsoasatellite.com/wp-content/uploads/WRC-27-AGENDA-ITEM-1.7.pdf)

**Link budget implications.** Moving from 3.5 GHz to about 7 GHz raises free-space path loss, and doubling the carrier bandwidth raises the noise floor. The following script quantifies both and also computes sensing resolution and a ranging accuracy bound.

**Example**

```python
import math

C = 299_792_458.0
EIRP_DBM = 30.0
NF_DB = 7.0

def fspl_db(d_m, f_hz):
    return 20 * math.log10(d_m) + 20 * math.log10(f_hz) - 147.55

def noise_dbm(bw_hz, nf_db):
    return -174 + 10 * math.log10(bw_hz) + nf_db

cases = [("3.5GHz/100MHz", 3.5e9, 100e6), ("7.125GHz/200MHz", 7.125e9, 200e6)]
print(f"{'case':<17}{'d_m':>5}{'FSPL_dB':>9}{'Prx_dBm':>9}{'N_dBm':>8}{'SNR_dB':>8}")
res = {}
for name, f, bw in cases:
    for d in (20, 50, 100):
        pl = fspl_db(d, f)
        prx = EIRP_DBM - pl
        n = noise_dbm(bw, NF_DB)
        res[(name, d)] = prx - n
        print(f"{name:<17}{d:>5}{pl:>9.2f}{prx:>9.2f}{n:>8.2f}{prx - n:>8.2f}")
delta = res[(cases[0][0], 50)] - res[(cases[1][0], 50)]
print(f"SNR penalty at same EIRP: {delta:.2f} dB (path loss {20*math.log10(7.125/3.5):.2f} dB + noise BW {10*math.log10(2):.2f} dB)")
print(f"aperture-preserving array gain offset (illustrative, one link end): {20*math.log10(7.125/3.5):.2f} dB")

print()
print(f"{'BW_MHz':>7}{'range_res_m':>13}{'TOA_std_cm@20dB':>17}")
for bw in (100e6, 200e6, 400e6):
    rres = C / (2 * bw)
    beta = bw / math.sqrt(12)
    snr = 10 ** (20 / 10)
    std_m = C / (2 * math.pi * beta * math.sqrt(2 * snr))
    print(f"{bw/1e6:>7.0f}{rres:>13.3f}{std_m*100:>17.2f}")

lam = C / 7.125e9
print()
for t in (0.01, 0.1):
    print(f"T_CPI={t*1000:>5.0f} ms -> velocity resolution {lam/(2*t):.3f} m/s at 7.125 GHz")
```

**Output**



```
case               d_m  FSPL_dB  Prx_dBm   N_dBm  SNR_dB
3.5GHz/100MHz       20    69.35   -39.35  -87.00   47.65
3.5GHz/100MHz       50    77.31   -47.31  -87.00   39.69
3.5GHz/100MHz      100    83.33   -53.33  -87.00   33.67
7.125GHz/200MHz     20    75.53   -45.53  -83.99   38.46
7.125GHz/200MHz     50    83.49   -53.49  -83.99   30.50
7.125GHz/200MHz    100    89.51   -59.51  -83.99   24.48
SNR penalty at same EIRP: 9.18 dB (path loss 6.17 dB + noise BW 3.01 dB)
aperture-preserving array gain offset (illustrative, one link end): 6.17 dB

 BW_MHz  range_res_m  TOA_std_cm@20dB
   100        1.499            11.69
   200        0.749             5.84
   400        0.375             2.92

T_CPI=   10 ms -> velocity resolution 2.104 m/s at 7.125 GHz
T_CPI=  100 ms -> velocity resolution 0.210 m/s at 7.125 GHz
```

The formulas used are:

$$FSPL_{dB} = 20\log_{10}(d) + 20\log_{10}(f) - 147.55 \quad (d \text{ in m},\ f \text{ in Hz})$$



$$N_{dBm} = -174 + 10\log_{10}(B) + NF$$



$$\Delta R = \frac{c}{2B} \qquad \Delta v = \frac{\lambda}{2T_{CPI}}$$



$$\sigma_\tau \ge \frac{1}{2\pi\beta\sqrt{2\,\mathrm{SNR}}}, \qquad \beta = \frac{B}{\sqrt{12}} \text{ for a flat spectrum}$$

At a fixed EIRP, the 7.125 GHz and 200 MHz case loses 9.18 dB of SNR, of which 6.17 dB is path loss and 3.01 dB is noise bandwidth. The path-loss part can in principle be recovered by keeping the physical antenna aperture constant, so that the higher frequency fits more elements and provides more array gain. [Inference] This is consistent with the stated goal of reusing the 3.5 GHz site grid with comparable coverage, but it depends on beamforming implementations and user-equipment antenna limits. The noise-bandwidth penalty is a real trade-off that wider carriers buy with throughput.

The ranging bound assumes an idealized flat spectrum, a given integrated SNR, and no multipath. Real industrial environments have metal clutter and non-line-of-sight propagation, so achievable accuracy is worse than the bound. [Inference]

#### Integrated Sensing and Communication

ISAC uses the radio signals and infrastructure of the communication system to sense the environment (detect, localize, track, and characterize objects) in addition to carrying data. Sensing can be monostatic (transmit and receive at the same node), bistatic (different nodes), or multistatic (a network of nodes).

| Industrial Application | What Sensing Provides |
| --- | --- |
| Safety-zone monitoring | Detect people or vehicles entering a hazardous area without wearable tags |
| AGV and robot localization | Position and tracking in addition to communication |
| Vibration and condition monitoring | Detect machine vibration signatures remotely |
| Flexible production flows | Track material and vehicle movement for optimization |
| Gesture interfaces | Touch-free interaction where gloves, noise, or contamination rule out other interfaces |

Design considerations:

- **Resolution scales with bandwidth.** Range resolution is $c/(2B)$, so a 200 MHz carrier gives about 0.75 m and 400 MHz about 0.375 m, as computed above. Fine localization of small objects needs wide bandwidth or the fusion of several nodes.
- **Velocity resolution scales with observation time.** A longer coherent processing interval gives finer velocity resolution but delays results.
- **Safety integration.** Sensing results used for safety functions need a certified safety architecture. Treat ISAC as an additional detection layer, not as a drop-in replacement for certified safety sensors. [Inference]
- **Privacy and authorization.** Sensing people raises data protection questions. Sensing services need explicit authorization, data minimization, and exposure control.

#### AI-Native Network and Split Intelligence

The AIAC usage scenario treats AI as both a consumer of network services (distributed learning and inference) and a design element of the network itself. In 5G, AI features were added to an existing architecture. 6G aims to design AI into the radio, core, and management from the beginning. The service requirements work in Release 21 includes concepts such as a network AI agent that handles service intent and provisioning. [3gpp](https://www.3gpp.org/ftp/Information/presentations/presentations_2026/3GPP%20SA1%20update%20on%20use%20cases%20and%20service%20requirements.pdf)

Industrial examples:

- AI-assisted radio functions such as beam management, channel-state feedback compression, and positioning.
- Network automation that turns an intent ("keep this control loop below 2 ms") into configuration.
- Distributed AI services such as inference for vision, predictive maintenance, and collaborative robotics.

**Split inference.** A neural network can be split at a layer boundary $k$. The first $k$ layers run on the device and the remaining layers run at the edge. The end-to-end latency for a split at layer $k < n$ is:

$$T(k) = \frac{\sum_{i\le k}F_i}{P_{dev}} + \frac{S_k}{R} + T_{RTT} + \frac{\sum_{i>k}F_i}{P_{edge}}$$

where $F_i$ is the compute of layer $i$, $P$ is processing speed, $S_k$ is the data crossing the boundary, $R$ is the link rate, and $T_{RTT}$ is a fixed network delay. The best split depends on the link, which is why network quality shapes where AI runs.

**Example**

```python
flops_g = [0.2, 0.3, 0.3, 0.4, 0.4, 0.2]          # GFLOP per layer
size_kb = [600, 150, 40, 20, 8, 2, 0.5]           # KB crossing boundary k (k=0 raw input, k=6 result)
DEVICE_GFLOPS = 100.0
EDGE_GFLOPS = 2000.0

def latency_ms(k, rate_mbps, rtt_ms):
    t_dev = sum(flops_g[:k]) / DEVICE_GFLOPS * 1000
    t_edge = sum(flops_g[k:]) / EDGE_GFLOPS * 1000
    if k == len(flops_g):
        return t_dev, 0.0, 0.0, t_dev
    t_tx = size_kb[k] * 8 / 1000 / rate_mbps * 1000 + rtt_ms
    return t_dev, t_tx, t_edge, t_dev + t_tx + t_edge

for label, rate, rtt in (("Link A: 50 Mbps, RTT 4 ms", 50.0, 4.0), ("Link B: 500 Mbps, RTT 0.5 ms", 500.0, 0.5)):
    print(label)
    print(f"{'k':>2}{'dev_ms':>9}{'tx_ms':>8}{'edge_ms':>9}{'total_ms':>10}")
    rows = []
    for k in range(len(flops_g) + 1):
        d, tx, e, tot = latency_ms(k, rate, rtt)
        rows.append((tot, k))
        print(f"{k:>2}{d:>9.2f}{tx:>8.2f}{e:>9.2f}{tot:>10.2f}")
    tot, k = min(rows)
    print(f"best split k={k}, total {tot:.2f} ms\n")
```

**Output**



```
Link A: 50 Mbps, RTT 4 ms
 k   dev_ms   tx_ms  edge_ms  total_ms
 0     0.00  100.00     0.90    100.90
 1     2.00   28.00     0.80     30.80
 2     5.00   10.40     0.65     16.05
 3     8.00    7.20     0.50     15.70
 4    12.00    5.28     0.30     17.58
 5    16.00    4.32     0.10     20.42
 6    18.00    0.00     0.00     18.00
best split k=3, total 15.70 ms

Link B: 500 Mbps, RTT 0.5 ms
 k   dev_ms   tx_ms  edge_ms  total_ms
 0     0.00   10.10     0.90     11.00
 1     2.00    2.90     0.80      5.70
 2     5.00    1.14     0.65      6.79
 3     8.00    0.82     0.50      9.32
 4    12.00    0.63     0.30     12.93
 5    16.00    0.53     0.10     16.63
 6    18.00    0.00     0.00     18.00
best split k=1, total 5.70 ms
```

On the slower link, the best split is at layer 3 (15.70 ms), which beats both sending raw data (100.90 ms) and running everything on the device (18.00 ms). On the faster, lower-latency link, the best split moves to layer 1 (5.70 ms). A better network lets the device offload more computation and also reduces device energy use. This is a toy model. Real systems must add queuing, scheduling, model accuracy trade-offs, and privacy constraints, such as keeping raw images on the device.

#### Deterministic Communication and Reliability

Industrial control tolerates occasional message loss up to its **survival time**, the time an application can continue without receiving an expected message. If packet losses are independent with probability $p$ per cycle and the application survives up to $m$ consecutive losses, the per-cycle probability of a failure event is approximately:

$$P_{fail} \approx p^{m+1}$$

**Example**: with $p = 10^{-3}$ and $m = 3$, $P_{fail} \approx 10^{-12}$ per cycle. At a 1 ms cycle (1000 cycles per second) the failure rate is about $10^{-9}$ per second, a mean time between failures of roughly $10^{9}$ s, or about 32 years.

The independence assumption is the weak point. Blockage by a moving machine or an interference burst produces correlated losses that can last many cycles, and this risk dominates in real factories. HRLLC design therefore combines three things: spatial diversity (multiple transmission points or paths), fast and predictable recovery, and application-level tolerance for temporary outages.

**Key Points**

- Specify reliability together with survival time, because the same packet loss rate can be harmless or fatal depending on it.
- Evaluate correlated-loss scenarios (blockage, handover, interference) explicitly, not just average loss rates.
- Time synchronization and deterministic scheduling remain necessary, and the TSN integration concepts of 5G are likely to inform 6G. [Inference]

#### Network Architecture and Local Networks

- **Standalone from the start.** 6G is expected to operate as a standalone system, with interworking and migration functions toward 5G. The Release 20 architecture study (FS_6G_ARC) is one of the 6G study items. [3gpp](https://3gpp.org/specifications-technologies/releases/release-20)
- **Local and private networks.** TR 22.870 includes use cases for an independent 6G local network for a factory and for localized networks for verticals. [Inference] Enterprises should expect a private or locally operated deployment model to remain possible, with stricter requirements on local autonomy and survivability. [itecspec](https://itecspec.com/3gpp/22.870/s/11)
- **Application enablement and management.** Separate Release 20 studies address application enablement, management and orchestration, and security. Industrial integration (OT protocols, digital twins, exposure of network capabilities to applications) will depend on their outcomes. [3gpp](https://3gpp.org/specifications-technologies/releases/release-20)
- **Digital-twin-friendly exposure.** [Speculation] A network that exposes sensing, positioning, and timing as services could keep a factory digital twin synchronized with less custom integration.

#### Distributed Antenna Architectures and Reflecting Surfaces

Two research directions often appear in 6G vision papers. Neither is committed in the 3GPP Release 20 radio study, so both are labeled as research-level.

- **Distributed or cell-free MIMO.** [Speculation] Many coordinated access points serve devices jointly. This promises uniform coverage and diversity against blockage, which is attractive for industrial halls, but it needs high-capacity fronthaul and precise synchronization.
- **Reconfigurable intelligent surfaces (RIS).** [Speculation] Controllable reflective surfaces could reshape propagation in obstructed environments. Practical benefits, control overhead, and cost-effectiveness against simply adding access points remain open questions.

#### Security and Trust

- **Post-quantum migration.** Long-lived industrial assets raise the "harvest now, decrypt later" risk for sensitive data. [Inference] Plan for cryptographic agility and a migration path to post-quantum algorithms for credentials and key establishment.
- **Zero trust.** Authenticate every device, slice, and function, and segment the IT/OT boundary (IEC 62443 zones and conduits) regardless of the access technology.
- **AI model security.** AI-native operation adds new attack surfaces: poisoned training data, adversarial inputs, and model theft. Protect model integrity and provenance.
- **Sensing data protection.** ISAC outputs can reveal the presence and behavior of people and processes, so they need access control and minimization.
- 3GPP has a dedicated Release 20 study on security for the 6G system. [3gpp](https://3gpp.org/specifications-technologies/releases/release-20)

#### Sustainability and Energy

6G design is stated to aim at reducing capital cost, operating cost, and environmental impact. For industry, energy efficiency matters at two ends. Battery-powered sensors benefit from ultra-low-power signaling and wake-up mechanisms, while dense networks must manage radio-site energy use. [Inference] Energy per bit and idle consumption belong in a 6G business case alongside throughput. [linkedin](https://pl.linkedin.com/in/rafal-stein-87a83129)

### Reference Architecture

The diagram shows a layered industrial 6G vision, from devices up to applications, with cross-cutting concerns. Dashed boxes are research-level.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="100%" role="img" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Industrial 6G Layered Vision Architecture (svg_diagram)</title>
<rect width="960" height="470" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Industrial 6G Layered Vision Architecture (svg_diagram)</text>
<text x="30" y="50" font-weight="bold" fill="#111111">Industrial applications</text>
<rect x="30" y="58" width="170" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="115" y="80" text-anchor="middle" fill="#111111">Wireless closed-loop</text>
<text x="115" y="96" text-anchor="middle" fill="#111111">motion control</text>
<rect x="215" y="58" width="170" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="300" y="80" text-anchor="middle" fill="#111111">AR remote operation</text>
<text x="300" y="96" text-anchor="middle" fill="#111111">and assistance</text>
<rect x="400" y="58" width="170" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="485" y="80" text-anchor="middle" fill="#111111">Digital twin</text>
<text x="485" y="96" text-anchor="middle" fill="#111111">synchronization</text>
<rect x="585" y="58" width="170" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="670" y="80" text-anchor="middle" fill="#111111">AI predictive</text>
<text x="670" y="96" text-anchor="middle" fill="#111111">maintenance</text>
<rect x="770" y="58" width="170" height="50" rx="6" fill="#dbeafe" stroke="#2563eb" />
<text x="855" y="80" text-anchor="middle" fill="#111111">Sensing-based safety</text>
<text x="855" y="96" text-anchor="middle" fill="#111111">and localization</text>
<line x1="115" y1="108" x2="115" y2="138" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="300" y1="108" x2="300" y2="138" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="485" y1="108" x2="485" y2="138" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="670" y1="108" x2="670" y2="138" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="855" y1="108" x2="855" y2="138" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="30" y="150" font-weight="bold" fill="#111111">6G system services</text>
<rect x="30" y="158" width="170" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="115" y="180" text-anchor="middle" fill="#111111">AI-native core and</text>
<text x="115" y="196" text-anchor="middle" fill="#111111">network AI agents</text>
<rect x="215" y="158" width="170" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="300" y="180" text-anchor="middle" fill="#111111">Sensing service</text>
<text x="300" y="196" text-anchor="middle" fill="#111111">exposure</text>
<rect x="400" y="158" width="170" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="485" y="180" text-anchor="middle" fill="#111111">AI and compute</text>
<text x="485" y="196" text-anchor="middle" fill="#111111">orchestration</text>
<rect x="585" y="158" width="170" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="670" y="180" text-anchor="middle" fill="#111111">Time and positioning</text>
<text x="670" y="196" text-anchor="middle" fill="#111111">services</text>
<rect x="770" y="158" width="170" height="50" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="855" y="180" text-anchor="middle" fill="#111111">Local network</text>
<text x="855" y="196" text-anchor="middle" fill="#111111">management</text>
<line x1="115" y1="208" x2="115" y2="238" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="300" y1="208" x2="300" y2="238" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="485" y1="208" x2="485" y2="238" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="670" y1="208" x2="670" y2="238" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="855" y1="208" x2="855" y2="238" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="30" y="250" font-weight="bold" fill="#111111">6G access and edge</text>
<rect x="30" y="258" width="170" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="115" y="280" text-anchor="middle" fill="#111111">6G RAN</text>
<text x="115" y="296" text-anchor="middle" font-size="11" fill="#444444">7 GHz and FR1 carriers</text>
<rect x="215" y="258" width="170" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="300" y="280" text-anchor="middle" fill="#111111">ISAC-capable</text>
<text x="300" y="296" text-anchor="middle" fill="#111111">base stations</text>
<rect x="400" y="258" width="170" height="50" rx="6" fill="#f0fdf4" stroke="#16a34a" stroke-dasharray="5 3" />
<text x="485" y="280" text-anchor="middle" fill="#111111">Distributed antennas</text>
<text x="485" y="296" text-anchor="middle" font-size="11" fill="#444444">research-level</text>
<rect x="585" y="258" width="170" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="670" y="280" text-anchor="middle" fill="#111111">Edge compute</text>
<text x="670" y="296" text-anchor="middle" font-size="11" fill="#444444">MEC evolution</text>
<rect x="770" y="258" width="170" height="50" rx="6" fill="#dcfce7" stroke="#16a34a" />
<text x="855" y="280" text-anchor="middle" fill="#111111">Satellite (NTN)</text>
<text x="855" y="296" text-anchor="middle" font-size="11" fill="#444444">for remote sites</text>
<line x1="115" y1="308" x2="115" y2="338" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="300" y1="308" x2="300" y2="338" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="485" y1="308" x2="485" y2="338" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="670" y1="308" x2="670" y2="338" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<line x1="855" y1="308" x2="855" y2="338" stroke="#444444" marker-start="url(#arr3)" marker-end="url(#arr3)" />
<text x="30" y="350" font-weight="bold" fill="#111111">Devices and assets</text>
<rect x="30" y="358" width="170" height="50" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="115" y="380" text-anchor="middle" fill="#111111">Robots, AGVs,</text>
<text x="115" y="396" text-anchor="middle" fill="#111111">drones</text>
<rect x="215" y="358" width="170" height="50" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="300" y="380" text-anchor="middle" fill="#111111">Sensors and</text>
<text x="300" y="396" text-anchor="middle" fill="#111111">ambient IoT tags</text>
<rect x="400" y="358" width="170" height="50" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="485" y="380" text-anchor="middle" fill="#111111">AR headsets,</text>
<text x="485" y="396" text-anchor="middle" fill="#111111">wearables</text>
<rect x="585" y="358" width="170" height="50" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="670" y="380" text-anchor="middle" fill="#111111">Machines, PLCs,</text>
<text x="670" y="396" text-anchor="middle" fill="#111111">controllers</text>
<rect x="770" y="358" width="170" height="50" rx="6" fill="#e2e8f0" stroke="#475569" />
<text x="855" y="380" text-anchor="middle" fill="#111111">Legacy 5G, TSN,</text>
<text x="855" y="396" text-anchor="middle" fill="#111111">wired networks</text>
<rect x="30" y="424" width="910" height="30" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="485" y="444" text-anchor="middle" fill="#111111">Cross-cutting: zero-trust security, post-quantum migration, AI model integrity, energy efficiency, lifecycle management</text>
</svg>

### Industrial Application Scenarios

#### Wireless Closed-Loop Control

A robot cell that replaces cables with a wireless link for cyclic control is the central HRLLC scenario.

- **Needs**: cycle times of milliseconds, jitter control, survival time, and time synchronization across controller and drives.
- **What 6G could add** [Inference]: better efficiency at the same reliability, native time-sensitive operation, and diversity against blockage.
- **What stays the same**: the application protocol, the safety architecture, and the need for validation by measurement. Wireless adoption in motion control will likely proceed from non-critical loops toward critical ones as evidence accumulates.

#### Sensing for Safety and Localization

An ISAC-capable network covers a factory floor and tracks people and vehicles passively, complementing tag-based positioning and certified safety sensors.

- Range resolution of about 0.75 m with a 200 MHz carrier (see the computed table) suits zone-level detection, while finer localization needs wider bandwidth, fusion across nodes, or complementary sensors.
- Performance depends heavily on multipath and clutter, so site measurements are required. [Inference]
- Safety functions need a certified architecture, so ISAC outputs would feed an additional detection layer.

#### Digital Twin and Immersive Operation

A twin that mirrors a production line in real time can need high data rates. **Example** (illustrative arithmetic): a point-cloud stream with $10^{6}$ points per frame, 10 bytes per point, and 30 frames per second is $10^{6}\times 10\times 30 = 3\times 10^{8}$ bytes per second, or 2.4 Gbps uncompressed. With 10:1 compression this falls to about 240 Mbps. Immersive remote operation also needs bounded latency, and the combination of throughput, latency, and synchronization is what the immersive-communication and AI scenarios target.

#### Massive Sensing and Ambient IoT

Dense sensor fields and low-cost tags benefit from ultra-low-power operation. [Inference] The key industrial questions are device cost, battery or energy-harvesting lifetime, and update rate, not peak data rate. Work on ambient IoT in 5G-Advanced is likely to be the practical stepping stone.

### Migration Path from 5G

Because the 6G radio study aims at a non-backward-compatible radio access technology, a 5G network does not simply upgrade in place.

| Question | Guidance [Inference] |
| --- | --- |
| Wait for 6G or deploy 5G now? | Deploy 5G or 5G-Advanced when a business case exists today. 6G commercial availability is around 2030 at the earliest, and industrial device ecosystems typically follow later |
| What should be designed for upgrade? | Dense site grid, fiber-based backhaul, cloud-native and containerized core, open interfaces, precise time distribution infrastructure, and cabling and power that allow radio replacement |
| How to avoid lock-in? | Prefer standards-based interfaces, multi-vendor integration (for example O-RAN based RAN where mature), and exportable configuration and subscriber data |
| How will devices migrate? | Expect dual-mode (5G and 6G) modules during a transition. Choose industrial gateways with replaceable modem modules |
| What about spectrum? | Local spectrum for 6G is uncertain. Track regional decisions after WRC-27 and keep 5G licenses and plans compatible with refarming |
| How to prepare for sensing? | Collect baseline site data, define candidate sensing use cases and safety boundaries, and use research testbeds before relying on commercial products |

### Requirements Profile Template

A structured requirements profile helps translate an application need into the metrics that 6G work uses. The values below are illustrative.

```yaml
industrial_requirement_profile:
  application: wireless-closed-loop-cell-control
  traffic:
    cycle_time_ms: 2
    payload_bytes: 64
    direction: bidirectional
  communication_service:
    end_to_end_latency_ms_max: 1.0
    jitter_us_max: 100
    survival_time_cycles: 3
    availability_target: 0.99999
    reliability_per_cycle: 0.999
  time_and_position:
    time_sync_accuracy_us_max: 1
    positioning_accuracy_cm_max: 10
  sensing:
    service_area: robot-cell-3
    range_resolution_m_max: 0.75
    update_rate_hz: 20
  ai_services:
    inference_deadline_ms: 10
    model_update_interval_h: 24
  security:
    zone_model: IEC-62443
    pqc_migration_required: true
  deployment:
    spectrum: local-or-shared
    coexistence_with: [private-5g, tsn-wired]
```

### Design Decisions

| Question | Recommendation |
| --- | --- |
| Should a new industrial project wait for 6G? | No. Specify requirements in the profile above, deploy the best available 5G option that meets them, and design for later migration. |
| Which 6G-related capabilities should be piloted first? | Pilot ISAC-style sensing and AI-assisted operations in research testbeds or vendor trials as complements to existing systems, not as safety-critical replacements. |
| How should reliability be specified? | Always pair a loss or availability target with a survival time and an explicit correlated-loss test plan. |
| How much should be assumed about spectrum? | Assume mid-band spectrum for industry is plausible but unconfirmed. Keep designs tolerant of channel bandwidth and band changes. |
| Where should AI run? | Make split computing a design parameter. Place layers according to measured latency and bandwidth, and keep raw sensitive data local where policy requires. |
| How should security evolve? | Adopt cryptographic agility now, require zero-trust segmentation, and track 3GPP security study outcomes. |

### Risks and Open Questions

| Topic | Uncertainty |
| --- | --- |
| Timeline | Standardization dates have shifted before. Product availability for industrial devices will lag specifications [Speculation on delay length] |
| Spectrum | WRC-27 outcomes in the 7 GHz and adjacent ranges are not yet decided, and positions differ among administrations |
| Industrial demand | It is unclear which 6G capabilities will drive industrial purchasing decisions rather than being nice to have [Speculation] |
| ISAC accuracy | Real-world accuracy in cluttered, metal-rich factories is unproven at scale |
| Backward compatibility | A non-backward-compatible radio increases migration cost for long-lived installations |
| AI trust | Safety, explainability, and verification of AI-controlled network and application functions are open problems |
| Cost | The cost of dense, high-bandwidth, sensing-capable infrastructure for factories is unknown |
| Standards fragmentation | Industrial OT protocols and 6G service exposure must be aligned, and the work is not yet defined |

### Standards and Initiatives Reference

| Reference | Subject |
| --- | --- |
| ITU-R M.2160 | IMT-2030 framework, six usage scenarios, fifteen capabilities |
| ITU-R IMT-2030 technical performance requirements | Minimum requirements for candidate radio technologies (completed February 2026) |
| 3GPP TR 22.870 | 6G use cases and service requirements (Release 20 study, approved March 2026) |
| 3GPP TS 22.270 | Release 21 6G stage-1 service requirements (draft in progress) |
| 3GPP TR 38.914 | Study on 6G scenarios and requirements (RAN) |
| 3GPP TR 38.760 series | Study on 6G radio (RAN1 and other working group aspects) |
| 3GPP Release 20 6G study items | Architecture, application enablement, security, management and orchestration, lawful interception |
| 3GPP Release 21 | First normative 6G specifications |
| ITU-R WRC-27 agenda item 1.7 | IMT identification in 4400 to 4800 MHz, 7125 to 8400 MHz, 14.8 to 15.35 GHz |
| ETSI ISG ISAC | ISAC use cases and requirements reports |
| 5G-ACIA white papers | Industrial requirements, including ISAC use cases for connected industries |
| 6G-IA and EU Smart Networks and Services programs | European research and industry coordination |
| IEC 62443 | Industrial automation and control system security |

**Conclusion**

The 6G vision for industrial applications combines familiar goals (reliable, low-latency, time-synchronized wireless control) with new ones: sensing integrated into the network, AI as a native function, and flexible local deployment. As of October 2026, the work is in the Release 20 study phase, with normative specifications planned for Release 21 and commercial systems around 2030. The most important practical steps for industrial adopters are to specify requirements precisely (including survival time and correlated-loss behavior), deploy 5G where it already meets needs, design for later radio replacement, and treat ISAC and AI-native features as capabilities to be validated rather than assumed. Many details, including spectrum, final performance requirements, and device availability, remain open, so track the 3GPP and ITU-R outputs as they mature.

**Related Topics**

- Integrated sensing and communication signal design and sensing KPIs
- IMT-2030 technical performance requirements and evaluation methodology
- 3GPP Release 21 6G radio and core specifications
- Upper mid-band (7 to 15 GHz) propagation and deployment for factories
- AI-native RAN and core architectures, network AI agents, and intent-based management
- Split computing, federated learning, and edge AI for industrial systems
- Distributed (cell-free) MIMO and reconfigurable intelligent surfaces
- Non-terrestrial networks for remote industrial sites
- Ambient IoT and energy-harvesting devices
- Post-quantum cryptography migration for industrial networks
- Digital twin networks and industrial metaverse data pipelines
- Regulatory spectrum strategies for private industrial networks after WRC-27