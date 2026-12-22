## Latency Measurement and Validation


### Scope and Motivation

Deterministic networks are only useful if their latency can be demonstrated, not just configured. A Time Sensitive Networking (TSN) design may promise a bounded delay, but the promise holds only if the schedule, the clocks, the host software, and the traffic mix behave as modeled. **Latency measurement** quantifies what a system does. **Validation** shows that it satisfies a requirement with stated confidence, including under load and failure.

Typical requirements in robotics and automation:

- A servo or motion loop with a 250 µs to 1 ms cycle needs setpoints to arrive within a fraction of the cycle.
- A sensor-to-actuator chain (camera or LiDAR to planner to drive) has an end-to-end deadline measured in milliseconds, and the network share is a slice of that budget.
- A safety function has a response-time limit and tolerates only a bounded number of consecutive lost or late messages.

**Key Points**

- A measured maximum is evidence, not a bound. A bound comes from analysis (or from a constructed schedule), and measurement checks the analysis.
- Measurement accuracy is limited by timestamp location, clock synchronization quality, and test-setup latency. The measurement uncertainty must be small relative to the requirement.
- Tail behavior (high percentiles, maximum, deadline misses, consecutive losses) matters more than the mean for real-time systems.
- Behavior, accuracy figures, and tool options in this reference vary by hardware, driver, kernel version, and tool version. Verify on the target platform.

### Foundational Refreshers

**Time Sensitive Networking (TSN).** A family of IEEE 802.1 standards that adds bounded latency to Ethernet. Relevant mechanisms are time-aware shaping (IEEE 802.1Qbv, gate control lists opening and closing queues on a repeating cycle), frame preemption (IEEE 802.1Qbu with IEEE 802.3br), per-stream filtering and policing (IEEE 802.1Qci), and frame replication and elimination for reliability (IEEE 802.1CB, FRER).

**gPTP (IEEE 802.1AS).** The TSN profile of IEEE 1588 PTP. It distributes a common time base using hardware-timestamped message exchanges, per-link peer delay measurement, and bridge residence-time correction. It is the clock reference for scheduled traffic and for one-way latency measurement.

**Hardware timestamping and the PTP Hardware Clock (PHC).** A NIC latches its free-running PHC counter when the start-of-frame delimiter (SFD) crosses a reference plane at the MAC or PHY, so the timestamp excludes operating-system scheduling noise. On Linux the PHC appears as `/dev/ptpN` and timestamps are delivered through `SO_TIMESTAMPING`.

**Network latency components.** Frame delay on a path is the sum of serialization ($L/R$ for $L$ bits at rate $R$), propagation (about 5 ns per meter in copper or fiber), device processing, and queuing, plus gate-wait time where time-aware shaping is used.

### Latency Taxonomy and Definitions

| Metric | Definition | Typical use |
| --- | --- | --- |
| One-way delay (OWD) | Time from a defined send event to a defined receive event, using one common time base | Network and application budgets |
| Round-trip time (RTT) | Time from a send event to the matching reply, measured on one clock | Quick checks, systems without synchronized clocks |
| Residence time | Time a frame spends inside one bridge (ingress to egress timestamp) | Per-hop analysis, transparent clock correction |
| Jitter (peak-to-peak) | Maximum minus minimum latency over a window | Control-loop sensitivity |
| Inter-packet delay variation (IPDV) | Difference between delays of successive packets, as defined in the IETF IP performance metrics | Streaming and periodic traffic |
| Cycle jitter | Deviation of the interval between periodic events from the nominal period $T$: $J_k=(t_k-t_{k-1})-T$ | Time-triggered control |
| Wander | Slow variation of latency (below roughly 10 Hz) | Long-run drift of clocks and paths |
| Latency bound | Analytical or schedule-derived upper limit | Design guarantee |
| Deadline miss ratio | Fraction of messages with latency above a deadline, counting lost messages as misses | Acceptance criterion |
| Consecutive-loss count | Longest run of lost or late messages | Application survival time, watchdog sizing |

**Reference points matter.** The IETF benchmarking terminology for network devices defines latency differently by forwarding style. For a store-and-forward device it is measured from the last bit in to the first bit out. For a bit-forwarding (cut-through) device it is measured from the first bit in to the first bit out. A latency figure is meaningless without its reference points stated, and results from the two conventions differ by one frame serialization time per hop.

**Key Points**

- State explicitly where the clock starts and stops (application call, driver, MAC SFD, PHY, wire).
- State whether frames are measured first-bit or last-bit, and whether preamble and inter-frame gap are included.
- Report the percentile or statistic, the sample count, and the traffic conditions together with every number.

### Latency Budget and Measurement Points

End-to-end latency decomposes along the path:

$$t_{e2e}=t_{app,tx}+t_{stack,tx}+t_{nic,tx}+\sum_{h=1}^{H}\big(t_{ser,h}+t_{prop,h}+t_{proc,h}+t_{q,h}\big)+t_{nic,rx}+t_{stack,rx}+t_{app,rx}$$

where $H$ is the number of links, $t_{ser,h}=L/R_h$, $t_{prop,h}\approx 5\ \text{ns/m}\cdot d_h$, $t_{proc,h}$ is the device forwarding time, and $t_{q,h}$ is queuing or gate-wait time. For scheduled TSN traffic with an aligned schedule, $t_{q,h}$ is designed to be near zero. For priority-based traffic it is the dominant variable term.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="12">
<title>Latency Measurement Reference Points (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Latency Measurement Reference Points (svg_diagram)</text>
<rect x="20" y="50" width="110" height="60" rx="6" fill="#fde2e2" stroke="#7a2e2e" />
<text x="75" y="76" text-anchor="middle" fill="#222222">Sender host</text>
<text x="75" y="94" text-anchor="middle" font-size="10" fill="#222222">app and stack</text>
<rect x="150" y="50" width="110" height="60" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="205" y="76" text-anchor="middle" fill="#222222">Sender NIC</text>
<text x="205" y="94" text-anchor="middle" font-size="10" fill="#222222">HW timestamp unit</text>
<rect x="280" y="50" width="110" height="60" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="335" y="76" text-anchor="middle" fill="#222222">Bridge 1</text>
<text x="335" y="94" text-anchor="middle" font-size="10" fill="#222222">queues and gates</text>
<rect x="410" y="50" width="110" height="60" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="465" y="76" text-anchor="middle" fill="#222222">Bridge 2</text>
<text x="465" y="94" text-anchor="middle" font-size="10" fill="#222222">queues and gates</text>
<rect x="540" y="50" width="110" height="60" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="595" y="76" text-anchor="middle" fill="#222222">Receiver NIC</text>
<text x="595" y="94" text-anchor="middle" font-size="10" fill="#222222">HW timestamp unit</text>
<rect x="670" y="50" width="110" height="60" rx="6" fill="#fde2e2" stroke="#7a2e2e" />
<text x="725" y="76" text-anchor="middle" fill="#222222">Receiver host</text>
<text x="725" y="94" text-anchor="middle" font-size="10" fill="#222222">stack and app</text>
<line x1="130" y1="80" x2="150" y2="80" stroke="#444444" stroke-width="2" />
<line x1="260" y1="80" x2="280" y2="80" stroke="#444444" stroke-width="2" />
<line x1="390" y1="80" x2="410" y2="80" stroke="#444444" stroke-width="2" />
<line x1="520" y1="80" x2="540" y2="80" stroke="#444444" stroke-width="2" />
<line x1="650" y1="80" x2="670" y2="80" stroke="#444444" stroke-width="2" />
<line x1="280" y1="110" x2="280" y2="140" stroke="#888888" stroke-dasharray="3,3" />
<line x1="390" y1="110" x2="390" y2="140" stroke="#888888" stroke-dasharray="3,3" />
<line x1="410" y1="110" x2="410" y2="140" stroke="#888888" stroke-dasharray="3,3" />
<line x1="520" y1="110" x2="520" y2="140" stroke="#888888" stroke-dasharray="3,3" />
<line x1="280" y1="140" x2="390" y2="140" stroke="#1d5a8a" stroke-width="2" />
<line x1="410" y1="140" x2="520" y2="140" stroke="#1d5a8a" stroke-width="2" />
<text x="335" y="158" text-anchor="middle" font-size="11" fill="#222222">residence 1</text>
<text x="465" y="158" text-anchor="middle" font-size="11" fill="#222222">residence 2</text>
<line x1="260" y1="110" x2="260" y2="195" stroke="#888888" stroke-dasharray="3,3" />
<line x1="540" y1="110" x2="540" y2="195" stroke="#888888" stroke-dasharray="3,3" />
<line x1="260" y1="195" x2="540" y2="195" stroke="#2e6a2e" stroke-width="2" />
<text x="400" y="213" text-anchor="middle" font-size="12" fill="#222222">MAC-to-MAC (hardware timestamps, same time base)</text>
<line x1="20" y1="110" x2="20" y2="250" stroke="#888888" stroke-dasharray="3,3" />
<line x1="780" y1="110" x2="780" y2="250" stroke="#888888" stroke-dasharray="3,3" />
<line x1="20" y1="250" x2="780" y2="250" stroke="#7a2e2e" stroke-width="2" />
<text x="400" y="268" text-anchor="middle" font-size="12" fill="#222222">Application-to-application (includes OS scheduling, stack, and driver noise)</text>

<text x="400" y="310" text-anchor="middle" font-size="11" fill="`#222222`">Narrower brackets exclude more variable host latency but cover less of what the application experiences.</text>

<text x="400" y="330" text-anchor="middle" font-size="11" fill="`#222222`">Validate the network at MAC level, then validate the full chain at application level.</text>

</svg>

**Illustrative sensor-to-actuator budget (magnitudes are hardware-dependent):**

| Stage | Typical magnitude | Dominant variability |
| --- | --- | --- |
| Exposure plus readout (camera) | 1 to 30 ms | Exposure setting, readout mode |
| ISP, driver, DMA | 0.1 to 5 ms | Buffer depth, interrupt coalescing |
| Application and middleware | 0.05 to several ms | Scheduling, serialization, queues |
| Network (scheduled TSN) | tens of µs | Schedule alignment, cross-traffic only in misconfiguration |
| Network (priority-based) | tens of µs to ms | Cross-traffic bursts, blocking |
| Controller compute | 0.1 to 10 ms | Algorithm, scheduling |
| Fieldbus to drive, drive response | 0.1 to 2 ms | Cycle time, drive loop |

### Measurement Methods

| Method | What it measures | Strength | Weakness |
| --- | --- | --- | --- |
| Ping-pong RTT on one host | RTT on one clock | No clock sync needed | Path asymmetry hidden, includes reply processing |
| One-way with synchronized clocks | OWD in a shared time base | Direction-resolved, matches real traffic | Error includes clock synchronization error |
| Two-point capture with a common clock | Delay across a device under test (DUT) | No sync error, as both timestamps share one clock | Needs a dual-port tester, TAP, or capture card |
| Hardware loopback with PHC pin capture | Event-to-output latency including software | Includes real application path, ns-scale | Needs pins and instrumentation |
| In-network telemetry (residence time, counters) | Per-hop delay | Localizes where latency arises | Device-specific, may not reflect queuing precisely |
| Standard OAM or active measurement protocols | Delay via Ethernet or IP OAM | Works in deployed networks | Resolution and accuracy device-dependent |

#### Round-Trip Time and Its Pitfall

RTT measured with one clock avoids synchronization error, but halving it assumes symmetry. If the forward delay is $d_f$ and the reverse delay is $d_r$, then

$$\widehat{d}=\frac{d_f+d_r}{2},\qquad \widehat{d}-d_f=\frac{d_r-d_f}{2}$$

Any path asymmetry (different priorities, different gate windows, a slower reverse path, an echo server's processing time) appears as an uncorrectable error of half the asymmetry. In scheduled TSN, forward and reverse streams usually occupy different windows, so RTT/2 is not a valid estimate of one-way latency.

#### One-Way Delay With Synchronized Clocks

Two hosts disciplined to the same gPTP grandmaster record a send time and a receive time in the PHC domain. Use raw hardware timestamps from the PHC directly, which avoids the additional cross-timestamping error that arises when converting to the system clock. The measured value is

$$\widehat{d}_{ow}=t_{rx}-t_{tx}=d_{ow}+(\theta_{rx}-\theta_{tx})$$

where $\theta$ is the time error of each clock relative to the reference. A negative measured delay is a clear sign of a synchronization problem.

#### Two-Point Capture With a Common Clock

A dual-port measurement device stamps a frame entering the DUT and leaving it, using one internal clock. Synchronization error vanishes, and the result is the DUT latency with the tester's own latency as the floor. Two Linux-based variants:

- Two ports of the same NIC (or a multi-port card with a shared PHC) used as generator and capture, with the DUT in between.
- A passive TAP on each side of the DUT, each feeding a port of a timestamping capture card.

Always run a **baseline measurement without the DUT** (a direct cable, or a known short link) to obtain the measurement floor, and subtract the cable and tester contribution.

#### Hardware Loopback With PHC Pin Capture

For end-to-end physical latency (input event to output edge, including software), route both signals to PHC external timestamp pins so a single clock stamps both:

- Input stimulus (for example a GPIO edge, a button, or a photodiode) goes to external timestamp pin A.
- The system's response (for example a drive-enable output) goes to external timestamp pin B.
- Latency is the difference between the two captured PHC timestamps.

```bash
# Configure PHC pin 0 as an external timestamp input and read events
# (testptp is part of the Linux kernel source tools; options vary by version)
testptp -d /dev/ptp0 -L 0,1 -e 100
```

The resolution is the PHC tick plus pin and input-stage latencies, and it is typically tens of nanoseconds or better with suitable hardware [Unverified: depends on NIC and signal conditioning].

#### Per-Hop Residence Time

Bridges that implement transparent-clock or gPTP residence-time measurement hold per-frame residence times that management interfaces can expose. Per-hop delay can also be estimated by differencing timestamps captured at both ends of a hop. This localizes the hop responsible for a latency excursion, but vendor counters may aggregate or quantize values, so check against an independent measurement.

### Hardware Timestamping Test Programs

The following programs implement open-loop one-way measurement on Linux. The sender emits one UDP packet per period on an absolute schedule and logs its hardware transmit timestamp. The receiver logs hardware receive timestamps. Both log in the PHC time domain, so the two logs are joined offline by sequence number. This requires the two PHCs to be synchronized to a common reference (for example with gPTP).

*Illustrative code. Driver and NIC support for `HWTSTAMP_FILTER_ALL`, option behavior, and error-queue semantics vary. Check `ethtool -T` and the filter returned by the driver.*

**Sender (C): absolute schedule, hardware TX timestamps**

```c
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <linux/errqueue.h>
#include <linux/net_tstamp.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <netinet/in.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <time.h>
#include <unistd.h>

#define NSEC 1000000000LL

static int enable_hwts(int fd, const char *ifname, int rx_filter)
{
    struct hwtstamp_config cfg = {0};
    struct ifreq ifr = {0};
    cfg.tx_type = HWTSTAMP_TX_ON;
    cfg.rx_filter = rx_filter;
    strncpy(ifr.ifr_name, ifname, IFNAMSIZ - 1);
    ifr.ifr_data = (void *)&cfg;
    return ioctl(fd, SIOCSHWTSTAMP, &ifr);   /* cfg holds the granted filter on return */
}

/* Drain the error queue and print "seq,t_tx_ns" (PHC domain). */
static void drain_tx(int fd)
{
    for (;;) {
        char data[64], ctrl[512];
        struct iovec iov = { data, sizeof(data) };
        struct msghdr m = {0};
        m.msg_iov = &iov; m.msg_iovlen = 1;
        m.msg_control = ctrl; m.msg_controllen = sizeof(ctrl);
        if (recvmsg(fd, &m, MSG_ERRQUEUE | MSG_DONTWAIT) < 0)
            return;                              /* EAGAIN: queue empty */

        struct timespec ts = {0};
        uint32_t id = 0;
        int have_ts = 0, have_id = 0;
        for (struct cmsghdr *c = CMSG_FIRSTHDR(&m); c; c = CMSG_NXTHDR(&m, c)) {
            if (c->cmsg_level == SOL_SOCKET && c->cmsg_type == SCM_TIMESTAMPING) {
                struct scm_timestamping *t = (struct scm_timestamping *)CMSG_DATA(c);
                ts = t->ts[2];                   /* raw hardware time */
                have_ts = 1;
            } else if (c->cmsg_level == SOL_IP && c->cmsg_type == IP_RECVERR) {
                struct sock_extended_err *e = (struct sock_extended_err *)CMSG_DATA(c);
                if (e->ee_origin == SO_EE_ORIGIN_TIMESTAMPING) {
                    id = e->ee_data;             /* OPT_ID: datagram counter */
                    have_id = 1;
                }
            }
        }
        if (have_ts && have_id)
            printf("%u,%lld\n", id, (long long)ts.tv_sec * NSEC + ts.tv_nsec);
    }
}

int main(int argc, char **argv)
{
    if (argc != 6) {
        fprintf(stderr, "usage: %s ifname dst_ip port period_us count\n", argv[0]);
        return 1;
    }
    const char *ifname = argv[1];
    long long period_ns = atoll(argv[4]) * 1000LL;
    long count = atol(argv[5]);

    int fd = socket(AF_INET, SOCK_DGRAM, 0);
    if (fd < 0) { perror("socket"); return 1; }
    if (enable_hwts(fd, ifname, HWTSTAMP_FILTER_NONE) < 0) { perror("SIOCSHWTSTAMP"); return 1; }

    int flags = SOF_TIMESTAMPING_TX_HARDWARE | SOF_TIMESTAMPING_RAW_HARDWARE |
                SOF_TIMESTAMPING_OPT_ID | SOF_TIMESTAMPING_OPT_TSONLY;
    if (setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags)) < 0) {
        perror("SO_TIMESTAMPING"); return 1;
    }

    struct sockaddr_in dst = {0};
    dst.sin_family = AF_INET;
    dst.sin_port = htons(atoi(argv[3]));
    inet_pton(AF_INET, argv[2], &dst.sin_addr);

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    next.tv_sec += 1;                            /* start one second from now */

    for (uint32_t seq = 0; seq < (uint32_t)count; seq++) {
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        uint32_t net_seq = htonl(seq);           /* payload carries the sequence number */
        sendto(fd, &net_seq, sizeof(net_seq), 0, (struct sockaddr *)&dst, sizeof(dst));
        drain_tx(fd);

        long long v = next.tv_nsec + period_ns;  /* absolute schedule: no cumulative drift */
        next.tv_sec += v / NSEC;
        next.tv_nsec = v % NSEC;
    }
    for (int i = 0; i < 50; i++) { usleep(20000); drain_tx(fd); }  /* late timestamps */
    return 0;
}
```

**Receiver (C): hardware RX timestamps**

```c
#define _GNU_SOURCE
#include <arpa/inet.h>
#include <linux/net_tstamp.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <netinet/in.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <unistd.h>

#define NSEC 1000000000LL

int main(int argc, char **argv)
{
    if (argc != 3) { fprintf(stderr, "usage: %s ifname port\n", argv[0]); return 1; }
    int fd = socket(AF_INET, SOCK_DGRAM, 0);

    struct hwtstamp_config cfg = {0};
    struct ifreq ifr = {0};
    cfg.rx_filter = HWTSTAMP_FILTER_ALL;         /* UDP test traffic is not PTP: timestamp all */
    strncpy(ifr.ifr_name, argv[1], IFNAMSIZ - 1);
    ifr.ifr_data = (void *)&cfg;
    if (ioctl(fd, SIOCSHWTSTAMP, &ifr) < 0) { perror("SIOCSHWTSTAMP"); return 1; }

    int flags = SOF_TIMESTAMPING_RX_HARDWARE | SOF_TIMESTAMPING_RAW_HARDWARE;
    setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags));

    struct sockaddr_in a = {0};
    a.sin_family = AF_INET;
    a.sin_addr.s_addr = htonl(INADDR_ANY);
    a.sin_port = htons(atoi(argv[2]));
    if (bind(fd, (struct sockaddr *)&a, sizeof(a)) < 0) { perror("bind"); return 1; }

    for (;;) {
        uint32_t net_seq;
        char ctrl[512];
        struct iovec iov = { &net_seq, sizeof(net_seq) };
        struct msghdr m = {0};
        m.msg_iov = &iov; m.msg_iovlen = 1;
        m.msg_control = ctrl; m.msg_controllen = sizeof(ctrl);
        ssize_t n = recvmsg(fd, &m, 0);
        if (n < (ssize_t)sizeof(net_seq)) continue;

        for (struct cmsghdr *c = CMSG_FIRSTHDR(&m); c; c = CMSG_NXTHDR(&m, c)) {
            if (c->cmsg_level == SOL_SOCKET && c->cmsg_type == SCM_TIMESTAMPING) {
                struct scm_timestamping *t = (struct scm_timestamping *)CMSG_DATA(c);
                printf("%u,%lld\n", ntohl(net_seq),
                       (long long)t->ts[2].tv_sec * NSEC + t->ts[2].tv_nsec);
                fflush(stdout);
            }
        }
    }
}
```

Usage: run `./receiver eth0 9000 > rx.csv` on the receiving host and `./sender eth0 192.0.2.20 9000 1000 100000 > tx.csv` on the sending host, which sends 100,000 packets at a 1 ms period. The sender uses an absolute schedule independent of any response, which avoids the measurement bias described under load generation below.

**Key Points**

- Timestamps are taken in the PHC domain at the NIC. The result excludes the sender and receiver software paths, so it measures the network (and NIC) contribution only.
- To include the application path, also record system-clock timestamps at the application send and receive points, using a PHC-disciplined system clock, and report them separately.
- If `SIOCSHWTSTAMP` returns a different filter than requested, record the granted filter in the test report.

### Joining and Analyzing Results

**Analysis script (Python): join logs, compute metrics, flag clock problems**

```python
import csv, math

def load(path):
    with open(path) as f:
        return {int(s): int(t) for s, t in csv.reader(f)}

def pct(sorted_vals, p):
    """Nearest-rank percentile on a sorted list."""
    k = min(len(sorted_vals) - 1, max(0, math.ceil(p / 100.0 * len(sorted_vals)) - 1))
    return sorted_vals[k]

def analyze(tx_csv, rx_csv, deadline_ns):
    tx, rx = load(tx_csv), load(rx_csv)
    seqs = sorted(tx)
    lat, lost = {}, []
    for s in seqs:
        if s in rx:
            lat[s] = rx[s] - tx[s]
        else:
            lost.append(s)

    vals = sorted(lat.values())
    n_sent = len(seqs)
    misses = len(lost) + sum(1 for v in vals if v > deadline_ns)

    # IPDV: delay difference of consecutive packets that both arrived
    ipdv = [lat[s] - lat[s - 1] for s in seqs if s in lat and (s - 1) in lat]

    # Longest run of consecutive lost or late messages
    run = best = 0
    for s in seqs:
        bad = (s not in lat) or lat[s] > deadline_ns
        run = run + 1 if bad else 0
        best = max(best, run)

    report = {
        "sent": n_sent,
        "received": len(vals),
        "lost": len(lost),
        "min_ns": vals[0],
        "p50_ns": pct(vals, 50),
        "p99_ns": pct(vals, 99),
        "p99.99_ns": pct(vals, 99.99),
        "max_ns": vals[-1],
        "peak_to_peak_ns": vals[-1] - vals[0],
        "max_abs_ipdv_ns": max(abs(x) for x in ipdv) if ipdv else None,
        "deadline_misses": misses,
        "max_consecutive_bad": best,
        # Rule of three: with zero observed misses in N independent trials,
        # the 95% upper bound on the miss probability is about 3/N.
        "p_miss_95_upper": (3.0 / n_sent) if misses == 0 else None,
    }
    if vals[0] < 0:
        report["WARNING"] = "negative latency: clocks are not synchronized to each other"
    return report

if __name__ == "__main__":
    for k, v in analyze("tx.csv", "rx.csv", deadline_ns=50_000).items():
        print(f"{k}: {v}")
```

**Expected behavior:** a healthy gPTP-synchronized scheduled path shows a tight distribution (peak-to-peak in the low microseconds or below) with zero misses. A negative minimum latency is a diagnostic of a clock problem, not a result.

**Time-error gating.** If the synchronization daemon logs the offset from the grandmaster per second, discard or flag samples collected while the absolute offset exceeded a threshold or while the servo was not locked. Otherwise a synchronization excursion will appear as a latency excursion.

### Measurement Uncertainty

The uncertainty of an OWD measurement combines independent sources in quadrature:

$$u_{owd}=\sqrt{u_{sync}^2+u_{ts,tx}^2+u_{ts,rx}^2+u_{cal}^2}$$

where $u_{sync}$ is the time-error bound between the two clocks, $u_{ts}$ is timestamp resolution and placement uncertainty, and $u_{cal}$ is the uncertainty of the fixed offsets (cables, PHY, tester) that were calibrated.

**Worked example (illustrative).** gPTP error of $\pm100$ ns, 8 ns timestamp ticks (quantization standard deviation $8/\sqrt{12}\approx2.3$ ns each side), and $\pm20$ ns calibration:

$$u_{owd}\approx\sqrt{100^2+2.3^2+2.3^2+20^2}\approx102\ \text{ns}$$

Synchronization error dominates. Improving timestamp resolution does nothing, and improving synchronization (or switching to a common-clock, two-point method) helps a lot.

**Rule of thumb.** Choose a method whose uncertainty is a small fraction (a common target is 10% or less) of the smallest tolerance being verified. A requirement of 10 µs needs measurement uncertainty on the order of 1 µs or better.

**Calibration steps:**

1. Measure the **floor**: tester-to-tester through the same cables without the DUT.
2. Measure fixed contributions (cable length at about 5 ns/m, PHY and transceiver latency from the datasheet or measurement) and subtract them.
3. Verify clock alignment between measurement points by an independent method: for example, output a PPS (pulse per second) edge from each PHC and compare the edges with an oscilloscope or time interval counter.
4. Repeat the floor measurement at the end of the campaign to check drift.

### Host and Operating System Latency

When the requirement is application-to-application, the host contribution often exceeds the network contribution. It is measured separately.

**Scheduling latency.** `cyclictest` (from the rt-tests package) measures the delay between a timer's programmed expiry and the thread actually running:

```bash
sudo cyclictest --mlockall --smp --priority=95 --interval=200 --distance=0 \
     --duration=1h --histogram=1000 --histfile=hist.txt
```

Options vary by rt-tests version. Run it under the same background load that the application will see (CPU stress, disk I/O, network load), because an idle machine hides tail latency. Typical outcomes on a tuned real-time kernel are maximum latencies of tens of microseconds, while an untuned general-purpose kernel can show milliseconds [Unverified: strongly hardware- and configuration-dependent].

**Kernel tracers.** On recent kernels, the `osnoise` and `timerlat` tracers (driven by the `rtla` tool) break latency into interference sources such as interrupts, non-maskable interrupts, and other threads:

```bash
sudo rtla timerlat top -a 100       # auto-analysis, stop when latency exceeds 100 us
```

Availability and options depend on kernel and rtla versions. `ftrace` function and wakeup tracers can localize a single bad excursion.

**Tracing application paths.** For ROS 2 systems, `ros2_tracing` (built on LTTng) records publish, take, and callback events with low overhead, so you can reconstruct per-stage latency from the DDS layer up. `ros2 topic delay` reports the difference between a message's header stamp and its arrival time, which is only meaningful if header stamps are acquisition times on a synchronized clock.

**Tuning checklist when host latency dominates:**

- Real-time kernel configuration, real-time scheduling policy, memory locking, and CPU isolation for time-critical threads.
- Interrupt affinity and moderation settings (interrupt coalescing adds latency, so disable or reduce it on time-critical NICs).
- Power management: deep CPU C-states and frequency scaling add wake-up latency.
- Avoid page faults, dynamic allocation, and logging I/O in the real-time path.

### Load Generation and Coordinated Omission

A measurement is only as informative as the traffic it runs under. Two principles:

1. **Measure under representative and worst-case load.** An idle-network result says nothing about interference. Include best-effort background traffic at line rate, competing scheduled and priority flows, and bursts.
2. **Generate load open-loop.** In a closed-loop test, the generator waits for each response before sending the next request. If the system stalls for 100 ms, only one sample records the stall, while a real periodic sender would have queued about 100 ms worth of messages that each suffered some of the delay. The test therefore under-reports tail latency. This is known as *coordinated omission*.

**Correct approach:** send on a fixed absolute schedule independent of responses (as in the sender above), and compute each latency from the **intended** send time. If a stall prevents sending on time, record the lateness as part of that message's latency instead of silently skipping it.

**Traffic mix for validation:**

| Traffic | Purpose | Notes |
| --- | --- | --- |
| Scheduled (time-aware) flows at their real cycle and size | The flows being validated | Use real payload sizes and real transmit offsets |
| Competing priority flows, including bursts | Interference at shared egress ports | Model worst-case phasing (see analytical bounds) |
| Best-effort background at or above line rate | Maximum blocking by lower-priority frames | Include maximum-size frames |
| Management and clock-sync traffic | Realistic port load | Include gPTP and discovery traffic |
| Failure events | Behavior during recovery | See the fault-injection section |

Kernel `pktgen`, user-space packet generators (DPDK-based or similar), and dedicated hardware network testers can produce line-rate traffic. Hardware testers also provide timestamps with a common internal clock, which makes two-point measurement straightforward.

### Statistical Analysis

**Report distributions, not averages.** Use a histogram with logarithmic bins or a high-dynamic-range histogram, together with percentiles (p50, p99, p99.9, p99.99), the maximum, and the sample count.

**Sample-count requirements.**

- A percentile $p$ is only meaningful if enough samples exist beyond it. A common practical rule is at least several tens of samples in the tail beyond the reported percentile, so p99.99 needs on the order of $10^6$ samples or more.
- **Rule of three.** If $N$ independent trials show zero violations, the 95% upper confidence bound on the violation probability is about $3/N$.

$$p_{viol}\le\frac{3}{N}\quad(95\%\ \text{confidence, zero observed violations})$$

**Worked example.** A 1 kHz control cycle sends 1000 messages per second.

| Target violation probability | Samples needed | Duration at 1 kHz |
| --- | --- | --- |
| $10^{-3}$ | $3\times10^{3}$ | 3 s |
| $10^{-6}$ | $3\times10^{6}$ | 50 minutes |
| $10^{-9}$ | $3\times10^{9}$ | about 35 days |

Demonstrating very low violation probabilities by test alone is impractical. This is why measurement is combined with analysis (see below), and why the independence assumption behind the rule must be checked: bursts, periodic housekeeping tasks, and schedule phase make samples correlated.

**Look at time structure, not just the histogram.**

- **Time series plot** of latency versus time reveals slow wander and bursts.
- **Phase plot** (latency versus position within the schedule cycle) reveals schedule-dependent behavior and multimodal distributions.
- **Spectrum or autocorrelation** of latency reveals periodic interference, such as housekeeping threads, timer ticks, or cross-traffic with a fixed period.
- **Outlier correlation:** line up excursions with system events (clock servo steps, link events, background job starts).

**Extrapolating the tail.** Extreme-value methods (such as fitting a generalized Pareto distribution to exceedances over a high threshold) can estimate rare-event probabilities from limited data. This requires the data to be stationary and independent enough, and the extrapolation is an estimate with uncertainty, not a guarantee [Inference: validity depends on whether the latency tail is well modeled by the fitted family].

### Analytical Bounds and How Measurement Relates

**Worst-case latency is not observed, it is derived.** Typical test runs rarely produce worst-case phasing of all interfering flows. Analysis supplies the bound, and measurement checks that the model and the implementation agree.

**Scheduled traffic (IEEE 802.1Qbv).** For a stream whose transmit offsets and gate windows are aligned along its path, queuing is designed out and the end-to-end latency is a sum of fixed terms:

$$t_{sched}=\sum_{h=1}^{H}\big(L/R_h+t_{proc,h}+t_{prop,h}\big)$$

**Worked example (illustrative).** A 128-byte frame plus 8 bytes of preamble and SFD (136 bytes, 1088 bits) crosses 4 links at 1 Gb/s with 3 bridges:

- Serialization: $4\times1.088\ \mu s=4.352\ \mu s$
- Bridge processing: $3\times3\ \mu s=9\ \mu s$ (assumed)
- Propagation: $4\times50\ \text{m}\times5\ \text{ns/m}=1\ \mu s$
- Total: about 14.4 µs

If a hop is misaligned, the frame waits for the next gate opening and the latency jumps by up to one cycle. Measurement therefore doubles as a schedule-verification tool.

**Guard bands.** Without frame preemption, a gate must close early enough that a maximum-size frame already in transmission cannot overrun the window. The guard band is the on-wire time of that frame. A 1522-byte tagged frame plus 20 bytes of preamble and inter-frame gap is 1542 bytes, or 12,336 bits:

| Link rate | Guard band for 1542-byte on-wire frame |
| --- | --- |
| 100 Mb/s | 123.4 µs |
| 1 Gb/s | 12.34 µs |
| 10 Gb/s | 1.23 µs |

With frame preemption, the blocking drops to the time of a small non-preemptable fragment plus overhead, on the order of a hundred-plus bytes on the wire [Unverified: exact value depends on configuration and counting convention].

**Priority-based traffic (strict priority, no time-aware shaping).** A simplified network-calculus bound on per-hop delay for a class at priority $p$ is

$$D_{hop}\le\frac{b_{\ge p}+L_{lp}^{max}}{R-r_{>p}}+t_{proc}+t_{prop}$$

where $b_{\ge p}$ is the aggregate burst (in bits) of all flows in classes of priority $p$ or higher, $L_{lp}^{max}$ is the largest lower-priority frame (non-preemptive blocking), $R$ is the link rate, and $r_{>p}$ is the aggregate rate of strictly higher-priority traffic. This is a simplified form [Inference: exact bounds depend on the shaper type, packetization, and arrival-curve assumptions].

**Worked example.** 1 Gb/s link, 10 flows in the same class each with a burst of 1024 bits, no higher-priority traffic, and a lower-priority maximum frame of 12,336 bits:

$$D_{hop}\le\frac{10240+12336}{10^{9}}\approx22.6\ \mu s$$

Over 4 such hops the bound is roughly 90 µs before processing, propagation, and burst growth. Burst growth matters: a flow of rate $r$ that is delayed by up to $D$ leaves a hop with a burst of $b+rD$, which feeds the next hop's bound. Per-stream reshaping (for example with asynchronous traffic shaping or per-stream filtering and policing) bounds this growth.

**Example: per-hop and path bound calculator in Python**

```python
def priority_hop_bound(b_ge_bits, r_gt_bps, R_bps, l_lp_max_bits,
                       t_proc_s=0.0, t_prop_s=0.0):
    """Simplified static-priority per-hop delay bound (seconds)."""
    if r_gt_bps >= R_bps:
        raise ValueError("higher-priority load saturates the link")
    return (b_ge_bits + l_lp_max_bits) / (R_bps - r_gt_bps) + t_proc_s + t_prop_s

def path_bound(hops, b_own_bits, r_own_bps):
    """
    hops: list of dicts with keys
          R (bps), l_lp (bits), b_other (bits of other flows at >= priority),
          r_hi (bps, strictly higher priority), proc (s), prop (s)
    The own flow's burst grows by r_own * D at each hop (conservative model).
    """
    total, b_own = 0.0, b_own_bits
    for h in hops:
        d = priority_hop_bound(b_own + h["b_other"], h["r_hi"], h["R"],
                               h["l_lp"], h["proc"], h["prop"])
        total += d
        b_own += r_own_bps * d
    return total

hops = [dict(R=1e9, l_lp=12336, b_other=9216, r_hi=0.0, proc=3e-6, prop=0.25e-6)] * 4
print("bound (us):", path_bound(hops, b_own_bits=1024, r_own_bps=1e6) * 1e6)
```

**Expected behavior:** the output is the analytical upper bound in microseconds. A validation campaign should find measured maxima at or below it. A measurement that exceeds the bound means that the model, configuration, or implementation is wrong, and it is a high-value finding.

### TSN-Specific Validation

**Prerequisite: time synchronization.** Time-aware shaping assumes all devices agree on time. Before validating latency, verify that the time error across the network, under the same load and failure conditions as the latency tests, is within the budget derived from the schedule (a gate window of a few microseconds tolerates a time error well below that).

**Gate schedule verification.** Confirm that frames depart and arrive inside their intended windows. Capture egress timestamps at the talker and at each bridge port where possible, then analyze the phase within the cycle:

```python
def gate_phase_report(times_ns, cycle_ns, base_ns, win_center_ns, win_half_width_ns):
    """
    times_ns: hardware timestamps in the shared time base
    base_ns: schedule base time
    win_center_ns: window center offset within the cycle
    Returns the signed distance of each event from the window center, wrapped
    to (-cycle/2, cycle/2], plus a pass/fail summary.
    """
    half = cycle_ns // 2
    d = [((t - base_ns - win_center_ns + half) % cycle_ns) - half for t in times_ns]
    worst = max(abs(x) for x in d)
    return {
        "n": len(d),
        "spread_ns": max(d) - min(d),
        "worst_offset_ns": worst,
        "outside_window": sum(1 for x in d if abs(x) > win_half_width_ns),
        "pass": worst <= win_half_width_ns,
    }
```

Egress timestamps at the talker test whether the talker's transmit-time control works. Timestamps downstream are shifted by the fixed path latency up to that point, which must be added to the expected window position.

**Linux scheduled transmission.** The `taprio` and `etf` queuing disciplines, with `SO_TXTIME`, release frames at specified `CLOCK_TAI` times. A frame that cannot be sent at its requested time is dropped and reported on the socket error queue (`SO_EE_ORIGIN_TXTIME` with the missed-deadline code), which provides a direct measure of the host's ability to meet its transmit schedule. An illustrative `taprio` configuration for experiments:

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 3 map 2 2 1 0 2 2 2 2 2 2 2 2 2 2 2 2 \
    queues 1@0 1@1 2@2 \
    base-time 1000000000 \
    sched-entry S 01 300000 \
    sched-entry S 02 300000 \
    sched-entry S 04 400000 \
    clockid CLOCK_TAI
```

This is a sketch. Queue maps, offload flags, and supported options depend on the NIC and driver. Inspect the active configuration and counters with `tc -s qdisc show dev eth0`.

**Other TSN mechanisms to validate:**

| Mechanism | What to verify | How |
| --- | --- | --- |
| Time-aware shaping | Frames exit in windows, no guard-band overrun | Phase analysis, bridge egress capture |
| Frame preemption | Blocking reduced to a fragment time | Measure high-priority latency with and without maximum-size background frames |
| Per-stream filtering and policing | Out-of-profile frames are dropped, in-profile frames pass | Send a controlled over-rate or oversize stream, check drop counters |
| Frame replication and elimination | No loss on single failure, duplicates removed | Break each path in turn under a sequence-numbered stream (see fault injection) |
| Credit-based shaping | Bounded latency for shaped classes under load | Load test with competing classes, compare to the analytical bound |
| gPTP | Time error within budget under load and failures | PPS comparison, offset logging |

### Test Plan Structure

```mermaid
flowchart TD
    REQ["Requirement: latency bound, percentile, deadline, loss tolerance"] --> BUD["Latency budget per stage"]
    BUD --> ANA["Analysis: schedule-derived or network-calculus bound"]
    ANA --> UNC["Choose method with measurement uncertainty at most 10 percent of tolerance"]
    UNC --> CAL["Calibrate: floor measurement, fixed offsets, clock alignment check"]
    CAL --> BASE["Baseline test: idle network"]
    BASE --> LOAD["Loaded tests: worst-case cross-traffic and phasing"]
    LOAD --> FAULT["Fault injection: link, switch, grandmaster, sync loss"]
    FAULT --> SOAK["Soak test: long duration, many cycles"]
    SOAK --> STAT["Statistics: percentiles, maximum, misses, consecutive losses"]
    STAT --> CMP{"Measured maximum within analytical bound and requirement?"}
    CMP -- "yes" --> REP["Report with configuration, uncertainty, and confidence"]
    CMP -- "no" --> DIAG["Localize: per-hop residence times, host tracing, schedule check"]
    DIAG --> FIX["Fix configuration, schedule, or implementation"]
    FIX --> CAL
```

**Test matrix:**

| Test | Conditions | Pass criterion (example form) |
| --- | --- | --- |
| Floor | No DUT, same cables and tester | Floor documented and subtracted |
| Baseline | Idle network, real traffic profile only | Max latency within budget |
| Interference | Line-rate best-effort plus competing flows, worst-case phasing | Max latency within analytical bound |
| Maximum-size blocking | Maximum-size lower-priority frames aligned to arrive just before critical frames | Blocking within guard band or preemption fragment time |
| Schedule alignment | Full schedule active | All frames inside windows |
| Clock disturbance | Grandmaster change, servo step, brief sync loss | Latency and time-quality flags behave as specified |
| Link failure | Pull each link in turn (redundant paths) | Zero loss for protected streams, recovery time within spec |
| Host stress | CPU, memory, and disk load on talker and listener | Application-level latency within budget |
| Soak | Hours to days at real cycle rate | Zero deadline misses, no drift trend |
| Temperature or power cycling | Environmental range as specified | Latency stable across conditions |

**Fault injection tools.** Cable pulls, managed-switch port shutdown, impairment appliances, `tc netem` for emulation on a test node (suitable for software-level experiments, not a substitute for real hardware behavior), CPU load generators such as `stress-ng`, and controlled grandmaster disconnection.

### End-to-End Validation in Robotics and Automation

**Glass-to-glass and stimulus-to-actuation latency.** To include physical effects such as exposure and actuator response:

- **Camera path:** display a time-coded or flashing stimulus (for example an LED driven by a hardware-timestamped output) and detect it in the image stream. Compare the stimulus time with the image acquisition stamp and with the receive stamp at the consumer. A photodiode feeding a PHC external timestamp input provides an independent record of when the stimulus actually occurred.
- **Sensor-to-actuator path:** a GPIO or analog stimulus fed to the sensing interface, with the actuator output observed on a second timestamped input, measures the whole chain. Report the distribution over many trials, not a single run.
- **Closed-loop validation:** inject a known disturbance and verify that the control response meets its requirement. Latency enters as lost phase margin: a pure delay $\tau$ costs $\omega_c\tau$ radians at crossover frequency $\omega_c$, so 1 ms of unexpected delay at a 50 Hz crossover costs about 18 degrees.

**Middleware considerations.** In publish-subscribe middleware such as DDS (used by ROS 2), latency depends on QoS settings (reliability, history depth, deadline, and latency budget), transport, and serialization. Measure with the same QoS and message sizes as production. A message stamped at publication rather than at acquisition hides sensor-side latency, so compare header stamps against acquisition-time evidence.

**Per-stage accounting.** Collect timestamps at each stage boundary (acquisition, driver exit, publish, network egress, network ingress, subscribe callback, controller output, drive input) and plot the stage contributions as a stacked distribution. This identifies which stage owns the tail.

### Reporting and Acceptance

A reproducible report contains:

- **Setup:** topology, link rates, device models and firmware, kernel and driver versions, NIC timestamp mode and granted filter, queue and gate configuration, schedule files.
- **Traffic:** flow definitions, cycle times, payload sizes, background load, burst model, generation method (open-loop, absolute schedule).
- **Time quality:** synchronization offset statistics during the run, servo state, and any excursions with their handling.
- **Method:** reference points, measurement uncertainty budget, floor measurement, calibration.
- **Results:** sample count, histogram, percentiles, minimum, maximum, jitter, deadline misses, loss, longest consecutive bad run.
- **Comparison:** measured maxima versus the analytical bound and the requirement, with the confidence statement (for example the rule-of-three bound).
- **Conclusion:** pass or fail per requirement, plus residual risks and conditions under which the result holds.

**Key Points**

- A passing result is valid only for the tested configuration. Re-validate after changes to the schedule, topology, firmware, kernel, or traffic profile.
- Keep raw timestamp logs so that a later question can be answered by re-analysis.

### Pitfalls

| Pitfall | Effect | Mitigation |
| --- | --- | --- |
| RTT divided by two | Asymmetry error appears as latency | Use one-way methods or a common-clock two-point method |
| Software timestamps in a network test | Host noise masquerades as network jitter | Hardware timestamps at the NIC for network results |
| Converting PHC stamps through a poor system-clock mapping | Added error of several microseconds | Compare raw PHC timestamps directly |
| Closed-loop load generator | Tail latency under-reported (coordinated omission) | Open-loop schedule, measure from intended send time |
| Idle-network testing | Interference effects absent | Test with worst-case cross-traffic and phasing |
| Averages and standard deviation | Tails hidden | Report percentiles, maximum, and misses |
| Too few samples | High percentiles meaningless | Plan sample count from the rule of three |
| Clock error not gated | Sync glitch appears as latency spike | Log offsets, flag or discard affected samples |
| Unreported reference points | Results not comparable | State first-bit or last-bit and plane of timestamping |
| Interrupt coalescing or power saving enabled | Added variable latency | Disable on measurement and time-critical paths |
| Test-setup latency ignored | Constant bias in results | Measure floor and subtract |
| Measured maximum treated as a bound | False assurance | Combine with analysis |
| Lost samples ignored | Misses undercounted | Count lost and late messages as misses |
| Single-run conclusion | Non-repeatability | Repeat runs and compare distributions |

### Design Checklist

1. Write the requirement as a bound, a percentile, a deadline-miss probability, and a consecutive-loss limit, with explicit reference points.
2. Derive the latency budget per stage and the analytical bound for the network portion.
3. Choose a measurement method whose uncertainty is at most about a tenth of the tolerance.
4. Use hardware timestamps and the PHC time domain for network results, and record the granted timestamp filter.
5. Measure the floor and calibrate fixed offsets before measuring the DUT.
6. Verify synchronization quality independently (for example PPS comparison) and log offsets during every run.
7. Generate open-loop traffic with representative and worst-case interference, including maximum-size lower-priority frames.
8. Verify schedule alignment with phase analysis, and verify that each TSN mechanism (shaping, preemption, policing, replication) behaves as configured.
9. Measure host and middleware latency separately, under load, and include it in the end-to-end budget.
10. Run fault-injection and soak tests, and compute the confidence supported by the sample count.
11. Compare measurements against the analytical bound and investigate any exceedance.
12. Publish a reproducible report and re-validate after every relevant change.

**Conclusion**

Latency validation combines analysis, instrumentation, and statistics. Analysis (a constructed schedule or a network-calculus bound) supplies the guarantee. Hardware-timestamped measurement with a known uncertainty checks that the implementation realizes it. Open-loop load generation, worst-case interference, fault injection, and long soak runs probe the tail where real-time systems fail. Reporting percentiles, maximum, deadline misses, and the confidence that the sample count supports keeps claims honest. For robotics and automation, the network is one stage among sensors, host software, middleware, and actuators, so the same disciplined method is applied end to end, with each stage's contribution measured and attributed.

**Related Topics**

- IEEE 802.1Qbv schedule synthesis and gate control list verification
- Network calculus and worst-case delay analysis for TSN (including asynchronous traffic shaping)
- Frame preemption (IEEE 802.1Qbu and 802.3br) and its effect on blocking time
- IEEE 802.1Qci per-stream filtering and policing validation
- FRER (IEEE 802.1CB) and PRP/HSR failure-mode testing
- gPTP time-error measurement, MTIE, and TDEV analysis
- PHC pin capture, PPS comparison, and time interval counter techniques
- Real-time Linux tuning, `rtla` tracing, and `PREEMPT_RT` latency characterization
- ROS 2 tracing, DDS QoS tuning, and middleware latency budgets
- Extreme-value statistics and confidence bounds for rare-event latency
- IETF IP performance metrics (one-way delay, round-trip delay, IPDV) and active measurement protocols such as OWAMP and TWAMP
- Ethernet OAM delay measurement (ITU-T Y.1731) and benchmarking methodology for network devices