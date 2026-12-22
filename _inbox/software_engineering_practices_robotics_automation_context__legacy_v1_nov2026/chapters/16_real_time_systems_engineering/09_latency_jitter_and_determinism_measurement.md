## Latency, Jitter, and Determinism Measurement


Timing behavior in a real-time system has to be **measured**, not assumed. This reference covers the terminology of latency, jitter, and determinism, and how to derive timing requirements from control and safety needs. It then covers how to instrument software and hardware, how to analyze timing data statistically (including tail behavior), how to design load tests, and how to turn measurements into acceptance criteria and regression gates for robotics and automation software.

> Numerical values in examples are illustrative, not measurements. Command options, kernel tracer names, library APIs, and register names are version- and platform-dependent. Behavior may vary by hardware, firmware, OS version, and configuration. Verify against the documentation for your platform.

---

### 1. Definitions and Taxonomy

#### 1.1 Latency

**Latency** is the elapsed time between a *cause* and its *observable effect*. It is always defined between two named points, so a latency figure without its start and end points is meaningless.

| Latency | Start point | End point |
| --- | --- | --- |
| Interrupt latency | Hardware interrupt request asserted | First instruction of the handler executes |
| Scheduling (dispatch) latency | Task becomes ready | Task starts running |
| Timer (wake-up) latency | Scheduled expiry time of a timer | Waiting thread resumes |
| Response time | Release (scheduled activation) of a job | Job completes |
| Execution time | Job starts running | Job finishes (excludes waiting) |
| Communication latency | Message handed to the sender | Message available at the receiver |
| Sensor-to-actuator (end-to-end) latency | Physical event sampled by a sensor | Corresponding actuator output applied |

For a periodic task with release times $r_k$, start times $s_k$, and finish times $f_k$:

$$L_k = s_k - r_k \qquad C_k = f_k - s_k \qquad R_k = f_k - r_k = L_k + C_k$$

where $L_k$ is scheduling/wake-up latency, $C_k$ is execution time (including any preemption inside the job if measured by wall clock), and $R_k$ is response time. The job meets its deadline when $R_k \le D$, where $D$ is the relative deadline.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img" aria-label="Periodic task timing terms (svg_diagram)">
<title>Periodic Task Timing Terms (svg_diagram)</title>
<rect x="0" y="0" width="900" height="380" fill="#ffffff" stroke="#cccccc" />
<g font-family="Arial, sans-serif" fill="#111111">
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold">Periodic Task Timing Terms (svg_diagram)</text>
<rect x="100" y="172" width="90" height="28" fill="#fecaca" stroke="#991b1b" />
<text x="145" y="191" text-anchor="middle" font-size="11">waiting</text>
<rect x="190" y="172" width="240" height="28" fill="#dcfce7" stroke="#166534" />
<text x="310" y="191" text-anchor="middle" font-size="11">executing</text>
<line x1="40" y1="200" x2="860" y2="200" stroke="#111111" stroke-width="1.5" />
<text x="868" y="204" font-size="11">time</text>
<line x1="100" y1="140" x2="100" y2="212" stroke="#111111" stroke-width="1.5" />
<text x="100" y="112" text-anchor="middle" font-size="13" font-weight="bold">r_k</text>
<text x="100" y="128" text-anchor="middle" font-size="11">release</text>
<line x1="190" y1="140" x2="190" y2="212" stroke="#111111" stroke-width="1.5" />
<text x="190" y="112" text-anchor="middle" font-size="13" font-weight="bold">s_k</text>
<text x="190" y="128" text-anchor="middle" font-size="11">start</text>
<line x1="430" y1="140" x2="430" y2="212" stroke="#111111" stroke-width="1.5" />
<text x="430" y="112" text-anchor="middle" font-size="13" font-weight="bold">f_k</text>
<text x="430" y="128" text-anchor="middle" font-size="11">finish</text>
<line x1="560" y1="140" x2="560" y2="212" stroke="#991b1b" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="560" y="112" text-anchor="middle" font-size="13" font-weight="bold">d_k</text>
<text x="560" y="128" text-anchor="middle" font-size="11">deadline</text>
<line x1="700" y1="140" x2="700" y2="212" stroke="#111111" stroke-width="1.5" />
<text x="700" y="112" text-anchor="middle" font-size="13" font-weight="bold">r_(k+1)</text>
<text x="700" y="128" text-anchor="middle" font-size="11">next release</text>
<line x1="100" y1="230" x2="190" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="100" y1="224" x2="100" y2="236" stroke="#111111" stroke-width="1.5" />
<line x1="190" y1="224" x2="190" y2="236" stroke="#111111" stroke-width="1.5" />
<text x="145" y="252" text-anchor="middle" font-size="12">L_k</text>
<line x1="190" y1="230" x2="430" y2="230" stroke="#111111" stroke-width="1.5" />
<line x1="430" y1="224" x2="430" y2="236" stroke="#111111" stroke-width="1.5" />
<text x="310" y="252" text-anchor="middle" font-size="12">C_k</text>
<line x1="100" y1="268" x2="430" y2="268" stroke="#111111" stroke-width="1.5" />
<line x1="100" y1="262" x2="100" y2="274" stroke="#111111" stroke-width="1.5" />
<line x1="430" y1="262" x2="430" y2="274" stroke="#111111" stroke-width="1.5" />
<text x="265" y="290" text-anchor="middle" font-size="12">R_k</text>
<line x1="100" y1="306" x2="700" y2="306" stroke="#111111" stroke-width="1.5" />
<line x1="100" y1="300" x2="100" y2="312" stroke="#111111" stroke-width="1.5" />
<line x1="700" y1="300" x2="700" y2="312" stroke="#111111" stroke-width="1.5" />
<text x="400" y="328" text-anchor="middle" font-size="12">T (nominal period)</text>
<text x="450" y="352" text-anchor="middle" font-size="12">L_k = s_k - r_k (latency) C_k = f_k - s_k (execution time) R_k = f_k - r_k (response time)</text>
<text x="450" y="368" text-anchor="middle" font-size="12">D = d_k - r_k (relative deadline) deadline met when R_k is less than or equal to D</text>
</g>
</svg>

#### 1.2 Jitter

**Jitter** is the variation of a timing quantity around its nominal or mean value. Several distinct definitions are in use, so state which one you report.

| Jitter type | Definition | Typical use |
| --- | --- | --- |
| Latency jitter | Spread of $L_k$ across activations | Wake-up and interrupt-response quality |
| Period jitter | Deviation of the actual interval from the nominal period: $\delta_k = (t_{k+1} - t_k) - T$ | Sampling and actuation regularity |
| Cycle-to-cycle jitter | Difference of consecutive intervals: $(t_{k+1} - t_k) - (t_k - t_{k-1})$ | Clock and timer quality |
| Time Interval Error (TIE) / absolute jitter | Deviation from the ideal schedule: $\mathrm{TIE}_k = t_k - (t_0 + kT)$ | Synchronization, phase alignment |
| Response-time jitter (output jitter) | $\max R_k - \min R_k$ | Actuation timing regularity |
| Wander (long-term jitter) | Slow drift of the timing error | Clock drift, thermal effects |

Common summary statistics:

$$J_{pp} = \max_k \delta_k - \min_k \delta_k \qquad J_{rms} = \sqrt{\frac{1}{N-1}\sum_{k=1}^{N}(\delta_k - \bar{\delta})^2}$$

The **peak-to-peak** value grows with observation time, because rarer excursions appear as $N$ increases. Always report jitter together with the observation duration and sample count.

If a periodic task is released by an absolute-time timer, the wake-up latency series is itself the TIE series (relative to the schedule), and the period-jitter series follows from it:

$$\delta_k = L_{k+1} - L_k$$

#### 1.3 Determinism

"Determinism" carries two separate meanings, and both matter in robotics:

- **Temporal determinism:** timing behavior is *bounded and predictable*. It means known upper bounds on latency and response time, plus a known and stable distribution. It does not mean that every iteration takes exactly the same time.
- **Logical (functional) determinism:** the same inputs, presented in the same order, always produce the same outputs. Concurrency, floating-point variation, and uninitialized state can violate it even when timing is perfect.

Quantities used to judge temporal determinism:

| Quantity | Definition |
| --- | --- |
| WCET (Worst-Case Execution Time) | Upper bound on the execution time of a code path on given hardware. Measured maxima are lower bounds on it. |
| Worst observed latency / response time | Largest value seen in a test campaign (a lower bound on the true worst case) |
| Tail percentiles | $p_{99}$, $p_{99.9}$, $p_{99.99}$, $p_{99.999}$ of the latency distribution |
| Deadline miss ratio | $\rho = N_{miss} / N$ |
| Timing margin | $M = (D - R_{max}) / D$, where $R_{max}$ is the worst observed (or bounded) response time |
| Tail ratio | $p_{99.99} / p_{50}$, a heuristic indicator of tail heaviness |

A system is **more deterministic** when its tail is close to its median, the tail does not grow with load, and its worst case can be bounded by analysis or by long-duration statistical evidence.

---

### 2. Deriving Timing Requirements

#### 2.1 From Control Theory: Delay Margin

A feedback loop tolerates only a limited additional pure delay. If a loop has gain-crossover frequency $\omega_c$ (rad/s) and phase margin $\phi_m$ (rad), an added delay $\tau$ contributes phase lag $\omega_c \tau$, and the loop loses stability when the lag consumes the margin. This gives the **delay margin**:

$$\tau_{max} = \frac{\phi_m}{\omega_c}$$

**Example**

A joint position loop has crossover at 50 Hz and 45° phase margin.

$$\omega_c = 2\pi \cdot 50 \approx 314\ \text{rad/s} \qquad \phi_m = 45° = 0.785\ \text{rad} \qquad \tau_{max} = \frac{0.785}{314} \approx 2.5\ \text{ms}$$

The total effective delay (sampling delay, transport, computation, actuation, and worst-case latency) must stay well inside 2.5 ms. Engineering practice is to design for a fraction of the margin, such as half of it or less [design guidance, not a universal rule], so the loop remains well damped.

A zero-order-hold sampled loop adds an average delay of about $T/2$. Timing budgets therefore include the sampling period in addition to computation and latency.

#### 2.2 From Estimation: Effect of Jitter on Derived Signals

Velocity estimated from position differences with an assumed nominal interval $T$ has an error when the true interval is $T + \delta$:

$$\frac{\hat{v} - v}{v} \approx -\frac{\delta}{T}$$

At $T = 1$ ms, ±20 µs of period jitter produces about ±2% velocity error. Using **hardware-captured timestamps** for each sample (rather than assuming $T$) removes this error.

For sampling a signal of frequency $f$ with RMS timing jitter $\sigma_t$, the jitter-limited signal-to-noise ratio is approximately:

$$\mathrm{SNR} \approx -20\log_{10}(2\pi f \sigma_t)\ \text{dB}$$

For $f = 100$ Hz and $\sigma_t = 10$ µs: $2\pi \cdot 100 \cdot 10^{-5} = 6.28 \times 10^{-3}$, so $\mathrm{SNR} \approx 44$ dB.

#### 2.3 From Safety and System Constraints

| Constraint | Timing requirement it implies |
| --- | --- |
| Emergency stop reaction distance | Maximum stop-command latency: $d = v \cdot (L_{detect} + L_{react})$ plus braking distance |
| Fieldbus cycle | The master must complete input processing and output preparation within each bus cycle |
| Sensor fusion | Bounded timestamp skew between sensors, and bounded staleness of each input |
| Watchdog | Worst-case time between "healthy" signals must stay below the watchdog timeout with margin |
| Human-robot collaboration | Total detection-to-reaction latency bounded by the safety analysis |

#### 2.4 Latency Budget

Decompose the end-to-end latency into stages and allocate a budget to each:

$$L_{e2e} = \sum_{i=1}^{n} L_i \le B_{total}$$

Track both **typical** and **worst-case** values per stage. The stage list follows the data path: sampling, driver/ISR, transport, wake-up, computation, output queuing, transport out, actuator application.

---

### 3. Measurement Principles

#### 3.1 Choosing the Observation Points

1. Define the requirement in terms of two events (for example "encoder edge" and "PWM update").
2. Instrument as close to those events as practical.
3. Prefer an **independent** time reference (hardware capture, external instrument) for the most critical measurements, because software timestamping shares the system under test's timing behavior.

#### 3.2 Measurement Methods

| Method | Resolution | Intrusiveness | What it captures |
| --- | --- | --- | --- |
| Software timestamps in the application | Tens of ns to µs | Low, but consumes CPU and cache | Wake-up latency, execution time, period jitter |
| Cycle counters (Cortex-M DWT `CYCCNT`, x86 TSC, Arm generic counter) | Single cycles | Very low | Micro-timing, ISR execution, short code paths |
| Hardware timer input capture / output compare | Timer tick (often 10 ns to 1 µs) | Very low | Event timestamps and interrupt latency, independent of software jitter |
| OS tracing (ftrace, LTTng, perf, RTOS tracers) | ns-scale timestamps | Low to moderate | Causal chains: interrupt, wake-up, switch, lock, preemption |
| GPIO toggle plus oscilloscope or logic analyzer | Instrument sample period (ns) | Minimal | Ground-truth latency and execution time, including hardware effects |
| Network hardware timestamping (NIC PTP hardware clock) | Tens of ns | None on the data path | Wire-level send/receive times |
| Black-box end-to-end (stimulus injection plus output observation) | Instrument-limited | None | Sensor-to-actuator latency as the system actually behaves |
| Sampling profilers | Statistical | Moderate | Hot spots, not worst cases |

#### 3.3 Clock Selection

| Clock | Properties | Use |
| --- | --- | --- |
| `CLOCK_MONOTONIC` | Never steps backward. Frequency may be slewed by time synchronization. | Default for intervals and periodic scheduling |
| `CLOCK_MONOTONIC_RAW` | Not slewed by NTP/PTP adjustments | Oscillator cross-checks, rate measurement |
| `CLOCK_REALTIME` | Can jump when time is set or stepped | Wall-clock labels only. Do not use for intervals. |
| `CLOCK_TAI` | Continuous, linear time scale used by scheduled network transmission | Time-aware transmit and PTP-related work |
| `CLOCK_THREAD_CPUTIME_ID` | CPU time consumed by the thread | Execution-time measurement |
| CPU counters (x86 TSC, Arm generic counter, Cortex-M DWT) | Very cheap reads, single-cycle resolution. Require a stable, synchronized counter. | Micro-benchmarks and ISR timing |
| PTP hardware clock (PHC) | NIC clock, disciplined by PTP | Network timestamps across machines |

On x86 Linux, check the active clock source. A fallback from TSC to a slower source makes each timestamp much more expensive and noisier:

```bash
cat /sys/devices/system/clocksource/clocksource0/current_clocksource
```

#### 3.4 Overhead and Uncertainty

- **Calibrate the cost** of a timestamp read by measuring back-to-back reads. The minimum difference estimates the read cost. Report results together with this floor. [Inference: on modern Linux systems a `clock_gettime` call through the vDSO commonly takes tens of nanoseconds, but this varies by platform, so measure it.]
- **Quantization:** a counter with resolution $q$ contributes a standard uncertainty of $q/\sqrt{12}$ (uniform-distribution assumption).
- **Combine independent contributions:**

$$u_{total} = \sqrt{u_{clock}^2 + u_{quant}^2 + u_{probe}^2}$$

- **Counter wrap:** a 32-bit cycle counter at 168 MHz wraps after $2^{32}/(168 \times 10^6) \approx 25.6$ s. Unsigned subtraction handles a single wrap correctly (`t_end - t_start` on `uint32_t`) as long as the measured interval is shorter than the wrap period.
- **Probe effect:** every measurement perturbs the system (cache, bus, scheduling). Validate a software measurement against a hardware one at least once, and keep instrumentation identical between test and production builds when the goal is to validate shipping behavior.

**Key Points**

- Always specify the two endpoints, the clock, the sample count, the observation duration, and the load condition.
- Use a monotonic clock, and use absolute-time scheduling so that the schedule is the reference.
- Report the tail (high percentiles and the maximum), not only the mean.

---

### 4. Software Measurement Techniques

#### 4.1 Periodic Task Probe (Linux)

The probe below measures, for a 1 kHz activation, **wake-up latency**, **execution time**, and **response time** against the scheduled release time. It uses a fixed-priority real-time policy (`SCHED_FIFO`: strict priority preemption without time slicing) and preallocated storage, so nothing allocates memory while measuring. It writes the samples to a CSV file after the run.

**Example**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC  1000000000LL
#define PERIOD_NS     1000000LL            /* 1 kHz */
#define DEADLINE_NS   PERIOD_NS            /* implicit deadline D = T */
#define RT_PRIORITY   80
#define RT_CPU        2                    /* an isolated core in this example */
#define N_SAMPLES     600000               /* 10 minutes at 1 kHz */
#define STACK_BYTES   (512 * 1024)

struct sample { int64_t wake_lat_ns, exec_ns, resp_ns; };

static struct sample samples[N_SAMPLES];   /* preallocated: no allocation while measuring */
static uint64_t deadline_misses;

static inline int64_t now_ns(void)
{
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (int64_t)t.tv_sec * NSEC_PER_SEC + t.tv_nsec;
}

static void prefault_stack(void)
{
    unsigned char buf[STACK_BYTES / 2];
    memset(buf, 0, sizeof(buf));
    __asm__ volatile("" : : "r"(buf) : "memory");   /* keep the compiler from removing memset */
}

static volatile double sink;
static void work(void)                     /* stand-in for the real control computation */
{
    double acc = 0.0;
    for (int i = 0; i < 2000; i++) acc += (double)i * 0.5;
    sink = acc;
}

static void *probe_thread(void *arg)
{
    (void)arg;
    prefault_stack();
    int64_t release = now_ns() + PERIOD_NS;            /* first scheduled release */

    for (int k = 0; k < N_SAMPLES; k++) {
        struct timespec ts = { .tv_sec  = release / NSEC_PER_SEC,
                               .tv_nsec = release % NSEC_PER_SEC };
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, NULL);
        } while (rc == EINTR);

        int64_t start  = now_ns();
        work();
        int64_t finish = now_ns();

        samples[k].wake_lat_ns = start  - release;     /* L_k */
        samples[k].exec_ns     = finish - start;       /* C_k */
        samples[k].resp_ns     = finish - release;     /* R_k */
        if (samples[k].resp_ns > DEADLINE_NS) deadline_misses++;

        release += PERIOD_NS;   /* measure against the schedule, never against the previous wake-up */
    }
    return NULL;
}

/* Cost of back-to-back timestamps: the measurement floor */
static void calibrate_clock(void)
{
    enum { N = 200000 };
    int64_t min_d = INT64_MAX, sum = 0;
    for (int i = 0; i < N; i++) {
        int64_t a = now_ns();
        int64_t b = now_ns();
        int64_t d = b - a;
        if (d < min_d) min_d = d;
        sum += d;
    }
    printf("clock_gettime back-to-back delta: min=%lld ns avg=%.1f ns\n",
           (long long)min_d, (double)sum / N);
}

int main(void)
{
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { perror("mlockall"); return EXIT_FAILURE; }
    calibrate_clock();

    pthread_attr_t attr;
    struct sched_param sp = { .sched_priority = RT_PRIORITY };
    cpu_set_t cpus;
    pthread_t tid;

    pthread_attr_init(&attr);
    pthread_attr_setstacksize(&attr, STACK_BYTES);
    pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED);
    pthread_attr_setschedpolicy(&attr, SCHED_FIFO);
    pthread_attr_setschedparam(&attr, &sp);
    CPU_ZERO(&cpus);
    CPU_SET(RT_CPU, &cpus);
    pthread_attr_setaffinity_np(&attr, sizeof(cpus), &cpus);

    int rc = pthread_create(&tid, &attr, probe_thread, NULL);
    if (rc != 0) { fprintf(stderr, "pthread_create: %s\n", strerror(rc)); return EXIT_FAILURE; }
    pthread_join(tid, NULL);

    FILE *f = fopen("latency.csv", "w");
    if (!f) { perror("fopen"); return EXIT_FAILURE; }
    fprintf(f, "k,wake_lat_ns,exec_ns,resp_ns\n");
    for (int k = 0; k < N_SAMPLES; k++)
        fprintf(f, "%d,%lld,%lld,%lld\n", k,
                (long long)samples[k].wake_lat_ns,
                (long long)samples[k].exec_ns,
                (long long)samples[k].resp_ns);
    fclose(f);

    printf("deadline misses: %llu of %d\n", (unsigned long long)deadline_misses, N_SAMPLES);
    return EXIT_SUCCESS;
}
```

**Build and run**

```bash
gcc -O2 -Wall -Wl,-z,now -o latprobe latprobe.c -lpthread
sudo ./latprobe
```

**Output**

Illustrative:

```text
clock_gettime back-to-back delta: min=19 ns avg=21.4 ns
deadline misses: 0 of 600000
```

**Key Points**

- The release time is advanced by exactly one period each cycle. If the thread is delayed by several periods, the next activations wake immediately and record large latencies. That correctly reflects the backlog, and it avoids under-reporting stalls (see coordinated omission in the statistics section).
- Period jitter is *derived* from the latency series (the difference of consecutive latencies), so it is not stored separately.
- The measurement thread's own timestamp cost is included in $L_k$ and $C_k$. Compare against the calibrated floor.

#### 4.2 Interrupt Latency on a Microcontroller

A timer-compare method measures interrupt latency without an external instrument. A free-running hardware counter keeps counting after a compare match raises an interrupt, so the counter value read in the handler, minus the compare value, is the elapsed time since the event.

```c
/* Cortex-M example. Register and flag names follow STM32-style CMSIS headers and vary by vendor. */
#include <stdint.h>

#define TICK_NS        12u            /* timer tick period in ns (example: about 84 MHz) */
#define BIN_NS         100u           /* histogram bin width */
#define N_BINS         256u
#define PERIOD_TICKS   84000u         /* about 1 ms at 84 MHz */

static uint32_t hist[N_BINS];
static uint32_t max_lat_ticks;

void TIM2_IRQHandler(void)
{
    uint32_t cnt = TIM2->CNT;                    /* read the counter as early as possible */
    if (TIM2->SR & TIM_SR_CC1IF) {
        TIM2->SR = ~TIM_SR_CC1IF;                /* clear the flag (write 0 to clear on STM32) */

        uint32_t lat_ticks = cnt - TIM2->CCR1;   /* wrap-safe unsigned subtraction */
        if (lat_ticks > max_lat_ticks) max_lat_ticks = lat_ticks;

        uint32_t bin = (lat_ticks * TICK_NS) / BIN_NS;
        if (bin >= N_BINS) bin = N_BINS - 1u;    /* overflow bin */
        hist[bin]++;

        TIM2->CCR1 += PERIOD_TICKS;              /* absolute schedule of the next event: no drift */
    }
}
```

The measurement includes hardware synchronization, exception entry, and the handler prologue up to the counter read. Repeat it under conditions that stress the platform: other interrupts active, flash wait states, cache or instruction accelerators cold, DMA running, and critical sections (interrupt masking) exercised by other code.

**Execution-time measurement with a cycle counter** (Cortex-M3 and later; `DWT->CYCCNT` is not present on Cortex-M0/M0+):

```c
typedef struct { uint32_t min, max, count; uint64_t sum; } cyc_stat_t;

static inline void dwt_enable(void)
{
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

#define MEASURE(stat, code)                                   \
    do {                                                      \
        uint32_t t0_ = DWT->CYCCNT;                           \
        code;                                                 \
        uint32_t d_ = DWT->CYCCNT - t0_;                      \
        if ((stat).count == 0u || d_ < (stat).min) (stat).min = d_; \
        if (d_ > (stat).max) (stat).max = d_;                 \
        (stat).sum += d_;                                     \
        (stat).count++;                                       \
    } while (0)
```

#### 4.3 RTOS-Level Measurement

**Zephyr:** the timing subsystem provides portable cycle-based timestamps. The example measures the delay from a timer interrupt to the moment the woken thread runs (dispatch latency).

`prj.conf`:

```ini
CONFIG_TIMING_FUNCTIONS=y
```

`src/main.c`:

```c
#include <zephyr/kernel.h>
#include <zephyr/timing/timing.h>
#include <zephyr/sys/printk.h>

#define N_SAMPLES 2000

K_SEM_DEFINE(tick_sem, 0, 1);
static struct k_timer tick_timer;
static timing_t t_isr;                         /* written in ISR context, read after the semaphore */
static uint64_t lat_ns[N_SAMPLES];

static void expiry(struct k_timer *timer)
{
    ARG_UNUSED(timer);
    t_isr = timing_counter_get();              /* first thing in the ISR */
    k_sem_give(&tick_sem);
}

static void measure_thread(void *a, void *b, void *c)
{
    ARG_UNUSED(a); ARG_UNUSED(b); ARG_UNUSED(c);

    for (int i = 0; i < N_SAMPLES; i++) {
        k_sem_take(&tick_sem, K_FOREVER);
        timing_t t_thr = timing_counter_get(); /* first thing after the wake-up */
        lat_ns[i] = timing_cycles_to_ns(timing_cycles_get(&t_isr, &t_thr));
    }

    uint64_t max = 0, sum = 0;
    for (int i = 0; i < N_SAMPLES; i++) {
        if (lat_ns[i] > max) max = lat_ns[i];
        sum += lat_ns[i];
    }
    printk("ISR-to-thread latency: avg=%llu ns max=%llu ns\n",
           (unsigned long long)(sum / N_SAMPLES), (unsigned long long)max);
    k_timer_stop(&tick_timer);
}

K_THREAD_DEFINE(measure_tid, 1024, measure_thread, NULL, NULL, NULL, 1, 0, 0);

int main(void)
{
    timing_init();
    timing_start();
    k_timer_init(&tick_timer, expiry, NULL);
    k_timer_start(&tick_timer, K_MSEC(1), K_MSEC(1));
    return 0;
}
```

**FreeRTOS:** run-time statistics report per-task CPU time, which is useful for execution-time trends and CPU load. The run-time counter must tick considerably faster than the scheduler tick (commonly 10 to 100 times faster).

```c
/* FreeRTOSConfig.h */
#define configGENERATE_RUN_TIME_STATS         1
#define configUSE_TRACE_FACILITY              1
#define configUSE_STATS_FORMATTING_FUNCTIONS  1
extern void     vConfigureTimerForRunTimeStats(void);   /* start a fast free-running timer */
extern uint32_t ulGetRunTimeCounterValue(void);
#define portCONFIGURE_TIMER_FOR_RUN_TIME_STATS()  vConfigureTimerForRunTimeStats()
#define portGET_RUN_TIME_COUNTER_VALUE()          ulGetRunTimeCounterValue()
```

`vTaskGetRunTimeStats()` (renamed in newer kernel versions [version-dependent]) formats the table. Call it from a low-priority diagnostic task, not from a real-time path. `uxTaskGetStackHighWaterMark()` reports stack margin.

#### 4.4 Linux Tracing and Latency Tools

| Tool | What it does | Example |
| --- | --- | --- |
| `cyclictest` (rt-tests) | Measures timer wake-up latency of real-time threads | `sudo cyclictest -m -a 2 -t 1 -p 95 -i 1000 -D 10m -h 200 -q > hist.txt` |
| `rtla timerlat` | Splits timer latency into interrupt-context and thread-context components, and can dump a trace when a threshold is exceeded | `sudo rtla timerlat top -c 2 -P f:95 -d 10m -a 100` |
| `rtla osnoise` | Measures interference ("noise") that steals time from a busy-looping thread on a CPU | `sudo rtla osnoise top -c 2 -d 10m` |
| `hwlat` tracer | Detects firmware-induced stalls (for example SMIs) | `echo hwlat > /sys/kernel/tracing/current_tracer` |
| ftrace tracers `irqsoff`, `preemptoff`, `preemptirqsoff`, `wakeup_rt` | Longest interrupt-disabled, preemption-disabled, and real-time wake-up paths | `echo wakeup_rt > current_tracer; cat tracing_max_latency` |
| `perf sched` | Scheduler latency statistics and per-task timelines | `sudo perf sched record -- sleep 10; sudo perf sched latency` |
| `trace-cmd` and KernelShark | Record and visualize scheduling and interrupt events | `sudo trace-cmd record -e sched -e irq -e timer sleep 10` |
| eBPF (`bpftrace`, BCC `runqlat`) | Histograms of run-queue delay | See the script below |

Run-queue latency histogram with `bpftrace` (diagnostic use only, because tracing adds overhead):

```text
tracepoint:sched:sched_wakeup   { @qtime[args->pid] = nsecs; }
tracepoint:sched:sched_switch
{
    $ns = @qtime[args->next_pid];
    if ($ns) {
        @usecs = hist((nsecs - $ns) / 1000);
        delete(@qtime[args->next_pid]);
    }
}
```

`getrusage(RUSAGE_THREAD)` provides the `ru_minflt` and `ru_majflt` page-fault counters for a thread. A non-zero increment inside a real-time loop after warm-up indicates a memory-locking or prefaulting problem.

#### 4.5 Execution-Time (WCET-Oriented) Measurement

**Measurement-based timing** observes execution times on the target hardware and reports the **high-water mark**. It gives a lower bound on the true WCET. Improve its credibility by:

- exercising **worst-case inputs and paths** (branch-coverage-driven test inputs, maximum data sizes, all mode transitions);
- forcing **worst-case hardware state** (cold caches, flushed branch predictor state where possible, contended memory bus);
- measuring **under interference** from other cores and DMA, not only in isolation;
- separating **pure execution time** (`CLOCK_THREAD_CPUTIME_ID`, cycle counters) from **response time** (which includes preemption and blocking);
- adding an explicit **safety margin** and documenting the method.

Static timing analysis tools and hybrid approaches (measurement plus static analysis) produce safe bounds for suitable processors. Their applicability depends on the hardware's predictability, and multicore interference complicates them.

---

### 5. Hardware Measurement

#### 5.1 GPIO Toggle with Oscilloscope or Logic Analyzer

The most trustworthy latency measurements use an **external instrument** as the time reference:

1. A signal generator (or a separate timer/MCU) produces a stimulus edge at time $t_0$.
2. The device under test (DUT) responds by toggling an output pin (in the interrupt handler or task) at time $t_1$.
3. The instrument records both edges. Latency is $t_1 - t_0$. Repeating with **infinite persistence** or histogram mode shows the distribution, and the worst-case excursions show up directly as the outermost edges.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="900" height="450" role="img" aria-label="Hardware latency measurement setup (svg_diagram)">
<title>Hardware Latency Measurement Setup (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" stroke="#cccccc" />
<g font-family="Arial, sans-serif" fill="#111111">
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold">Hardware Latency Measurement Setup (svg_diagram)</text>
<rect x="30" y="70" width="180" height="90" fill="#dbeafe" stroke="#1e3a8a" />
<text x="120" y="108" text-anchor="middle" font-size="13">Signal generator</text>
<text x="120" y="126" text-anchor="middle" font-size="11">or independent timer</text>
<rect x="330" y="70" width="240" height="90" fill="#fed7aa" stroke="#9a3412" />
<text x="450" y="98" text-anchor="middle" font-size="13">Device under test</text>
<text x="450" y="118" text-anchor="middle" font-size="11">GPIO input, interrupt handler or RT task,</text>
<text x="450" y="134" text-anchor="middle" font-size="11">GPIO output toggle</text>
<rect x="690" y="70" width="180" height="90" fill="#dcfce7" stroke="#166534" />
<text x="780" y="108" text-anchor="middle" font-size="13">Logic analyzer</text>
<text x="780" y="126" text-anchor="middle" font-size="11">or oscilloscope</text>
<line x1="210" y1="115" x2="328" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="269" y="105" text-anchor="middle" font-size="11">stimulus edge</text>
<line x1="570" y1="115" x2="688" y2="115" stroke="#111111" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="629" y="105" text-anchor="middle" font-size="11">response edge</text>
<text x="629" y="136" text-anchor="middle" font-size="11">(CH2 probe)</text>
<polyline points="120,160 120,200 780,200 780,162" fill="none" stroke="#111111" stroke-width="1.5" stroke-dasharray="6,3" marker-end="url(#arr2)" />
<text x="450" y="220" text-anchor="middle" font-size="11">CH1 probe: stimulus reference tapped at the generator output</text>
<text x="240" y="290" text-anchor="end" font-size="12">CH1 stimulus</text>
<polyline points="250,300 400,300 400,270 700,270" fill="none" stroke="#1e3a8a" stroke-width="2" />
<text x="240" y="360" text-anchor="end" font-size="12">CH2 response</text>
<polyline points="250,370 470,370 470,340 700,340" fill="none" stroke="#166534" stroke-width="2" />
<line x1="400" y1="262" x2="400" y2="392" stroke="#666666" stroke-width="1" stroke-dasharray="4,3" />
<line x1="470" y1="332" x2="470" y2="392" stroke="#666666" stroke-width="1" stroke-dasharray="4,3" />
<line x1="400" y1="394" x2="470" y2="394" stroke="#111111" stroke-width="1.5" />
<line x1="400" y1="388" x2="400" y2="400" stroke="#111111" stroke-width="1.5" />
<line x1="470" y1="388" x2="470" y2="400" stroke="#111111" stroke-width="1.5" />
<text x="435" y="420" text-anchor="middle" font-size="13">latency = t1 - t0</text>
<text x="400" y="256" text-anchor="middle" font-size="11">t0</text>
<text x="470" y="326" text-anchor="middle" font-size="11">t1</text>
</g>
</svg>

**Practical rules**

- **Instrument sample rate:** the timing resolution is one sample period $T_s$ (with $T_s/\sqrt{12}$ quantization uncertainty). Use a sample period at least several times smaller than the smallest latency change you need to resolve.
- **Fast, atomic pin access.** On microcontrollers, use the set/reset register so the toggle is a single bus write:

```c
/* Cortex-M GPIO port: BSRR sets bits in the low half and resets bits in the high half */
#define PROBE_HIGH()  (GPIOA->BSRR = (1u << 5))
#define PROBE_LOW()   (GPIOA->BSRR = (1u << (5 + 16)))

void CONTROL_IRQHandler(void)
{
    PROBE_HIGH();          /* first instruction of the handler: marks the response edge */
    control_step();
    PROBE_LOW();           /* pulse width = handler execution time */
}
```

- **On Linux,** file-based GPIO interfaces and `libgpiod` calls are system calls with their own latency and jitter, so they are unsuitable as a precise probe from a real-time path. Use memory-mapped GPIO registers, a hardware timer output-compare or PWM pin, or a hardware-timestamped input.
- **Both edges from one instrument:** capture stimulus and response on the same instrument so both share a time base.
- **Trigger on anomalies.** Configure the instrument to trigger on a response pulse later than a threshold, or on a missing pulse, and let it run for hours.
- **Probe placement:** keep the probe wiring short. Measure and subtract the probe and cable delay when nanosecond accuracy matters.

#### 5.2 Hardware Timestamp Units

| Unit | Provides |
| --- | --- |
| Timer input capture | Timestamp of an external edge, latched by hardware independent of software latency |
| Timer output compare | Precisely timed output edge for the actuation side |
| PTP hardware clock (PHC) on a NIC | Ingress and egress packet timestamps in a disciplined time base |
| Fieldbus distributed clocks (for example EtherCAT DC) | Synchronized sampling and actuation instants across devices |
| Trace hardware (ETM/ITM on Arm, Intel PT) | Instruction-level timing and event streams with low intrusion [availability is device-specific] |

---

### 6. Communication and End-to-End Measurement

#### 6.1 Network Latency and Hardware Timestamping

**Round-trip time** measured at one host needs only one clock. Half of it estimates one-way delay only if the path is symmetric. **One-way delay** needs clocks synchronized across the two hosts (for example by IEEE 1588 PTP, with `ptp4l` and `phc2sys` on Linux), and its accuracy is limited by synchronization error.

Linux sockets can return per-packet **hardware receive timestamps** from the NIC's clock (the NIC and driver must support it; check with `ethtool -T <interface>`):

```c
#include <linux/net_tstamp.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <time.h>

/* 1. Enable hardware timestamping on the interface, then on the socket */
static int enable_hw_timestamps(int fd, const char *ifname)
{
    struct hwtstamp_config cfg;
    struct ifreq ifr;
    memset(&cfg, 0, sizeof(cfg));
    cfg.tx_type   = HWTSTAMP_TX_ON;
    cfg.rx_filter = HWTSTAMP_FILTER_ALL;
    memset(&ifr, 0, sizeof(ifr));
    strncpy(ifr.ifr_name, ifname, IFNAMSIZ - 1);
    ifr.ifr_data = (void *)&cfg;
    if (ioctl(fd, SIOCSHWTSTAMP, &ifr) < 0) return -1;

    int flags = SOF_TIMESTAMPING_RX_HARDWARE | SOF_TIMESTAMPING_RAW_HARDWARE |
                SOF_TIMESTAMPING_RX_SOFTWARE | SOF_TIMESTAMPING_SOFTWARE;
    return setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags));
}

/* 2. Receive a datagram and extract timestamps from the ancillary data */
static int recv_with_timestamps(int fd, void *buf, size_t len,
                                struct timespec *sw, struct timespec *hw)
{
    char ctrl[256];
    struct iovec iov = { .iov_base = buf, .iov_len = len };
    struct msghdr msg;
    memset(&msg, 0, sizeof(msg));
    msg.msg_iov = &iov;    msg.msg_iovlen = 1;
    msg.msg_control = ctrl; msg.msg_controllen = sizeof(ctrl);

    ssize_t n = recvmsg(fd, &msg, 0);
    if (n < 0) return -1;

    for (struct cmsghdr *c = CMSG_FIRSTHDR(&msg); c; c = CMSG_NXTHDR(&msg, c)) {
        if (c->cmsg_level == SOL_SOCKET && c->cmsg_type == SCM_TIMESTAMPING) {
            struct timespec *ts = (struct timespec *)CMSG_DATA(c);
            *sw = ts[0];    /* software timestamp (kernel clock) */
            *hw = ts[2];    /* raw hardware timestamp (NIC clock) */
        }
    }
    return (int)n;
}
```

The raw hardware timestamp is in the NIC's clock domain. Relate it to system time by disciplining the PHC and system clock (`phc2sys`), or by reading the PHC directly.

#### 6.2 ROS 2 Measurements

| Command | Reports |
| --- | --- |
| `ros2 topic hz /topic` | Message rate, average period, min and max period, standard deviation (a period-jitter indicator) |
| `ros2 topic delay /topic` | Delay between the message header stamp and reception time, for messages with a header (requires synchronized clocks across machines) |
| `ros2 trace` (with the `ros2_tracing` package, LTTng-based) | Callback durations, publish/subscribe events, executor scheduling, for detailed causal analysis |

ROS 2 middleware threads and executor scheduling are not real-time by default, so measure the **whole path** (callback, serialization, transport, executor wake-up) with realistic message sizes and QoS settings, under load.

#### 6.3 Sensor-to-Actuator Latency

Measure the full loop as a black box whenever possible, because it includes effects no single component measurement shows:

1. **Inject a known stimulus** at the sensor (signal generator into an analog input, simulated encoder edges, an LED pulse in front of a camera).
2. **Observe the actuator output** (PWM edge, DAC step, motor driver enable, physical motion via a photodiode or high-speed camera).
3. **Record both signals on one instrument.** The difference is $L_{e2e}$.
4. **Repeat thousands to millions of times** under load and report the distribution.

Break the total down with timestamps carried through the data path (each stage appends its timestamp) on **synchronized** clocks, and compare the stage sums against the end-to-end measurement. A large unexplained remainder indicates unmeasured queuing, quantization, or synchronization delay.

```mermaid
sequenceDiagram
    participant S as Sensor
    participant D as Driver or ISR
    participant C as Control task
    participant B as Fieldbus
    participant A as Actuator
    S->>D: sample latched at t0
    D->>C: data ready at t1 - transport and wake-up latency
    C->>C: compute command until t2
    C->>B: command queued at t3
    B->>A: frame delivered at t4
    A->>A: output applied at t5
    Note over S,A: End-to-end latency = t5 - t0
```

---

### 7. Statistical Analysis of Timing Data

#### 7.1 Why Averages Mislead

Timing distributions are typically **long-tailed**, often multi-modal, and sometimes correlated in time. The mean and standard deviation hide the rare large values that cause deadline misses. Use:

- **Histograms** (log-scaled count axis) to see modes and outliers.
- **Complementary CDF (CCDF)** $P(X \ge x)$ on a logarithmic probability axis to show the tail out to rare events.
- **Percentiles** at the resolution justified by the sample size, plus the **maximum**.
- **Time-series plots and spectra** to find periodic or drifting behavior that a histogram discards.

**Sample size for tail percentiles.** To have at least $m$ samples above the $q$-quantile, you need:

$$N \ge \frac{m}{1 - q}$$

For $q = 0.99999$ and $m = 100$: $N = 10^7$, which is about 2.8 hours at 1 kHz.

#### 7.2 Online Statistics Without Storing Samples

For long runs and in-application monitoring, update summary statistics incrementally. **Welford's algorithm** computes mean and variance stably:

$$M_k = M_{k-1} + \frac{x_k - M_{k-1}}{k} \qquad S_k = S_{k-1} + (x_k - M_{k-1})(x_k - M_k) \qquad \sigma^2 = \frac{S_n}{n-1}$$

```c
#include <stdint.h>

typedef struct {
    uint64_t n;
    double   mean, m2;
    int64_t  min, max;
    uint64_t hist[40];     /* bucket i counts values in [2^i, 2^(i+1)) ns; bucket 0 also holds 0 and 1 */
} lat_stats_t;

static inline void lat_stats_add(lat_stats_t *s, int64_t x)
{
    if (x < 0) x = 0;
    if (s->n == 0 || x < s->min) s->min = x;
    if (s->n == 0 || x > s->max) s->max = x;
    s->n++;
    double d = (double)x - s->mean;
    s->mean += d / (double)s->n;
    s->m2   += d * ((double)x - s->mean);
    int b = (x <= 1) ? 0 : 63 - __builtin_clzll((uint64_t)x);
    if (b > 39) b = 39;
    s->hist[b]++;
}
```

The power-of-two histogram costs a few instructions and bounded memory, and it spans nanoseconds to minutes. On targets without a floating-point unit, use integer accumulators. Libraries such as HdrHistogram implement finer log-linear buckets with controlled relative error.

#### 7.3 Coordinated Omission

A common measurement error occurs when the measuring loop itself is delayed by the event it is measuring. If the loop timestamps "now minus the previous iteration's time", a stall of ten periods yields **one** long sample instead of ten late activations, so the tail is under-counted.

Avoid it by:

- measuring each activation against its **scheduled release time** (as in the periodic probe), not against the previous actual time;
- for request/response tests, computing latency from the **intended send time**;
- counting **missed activations** explicitly.

#### 7.4 Bounding Rare Events with Zero Observed Failures

If $N$ independent activations show no deadline miss, an upper confidence bound on the per-activation miss probability at confidence $1 - \alpha$ is:

$$p_{upper} = 1 - \alpha^{1/N} \approx \frac{-\ln \alpha}{N}$$

For 95% confidence ($\alpha = 0.05$) this is the "rule of three": $p_{upper} \approx 3/N$. A 72-hour run at 1 kHz has $N = 2.592 \times 10^8$, so $p_{upper} \approx 1.2 \times 10^{-8}$ per activation.

The bound assumes independent samples. Real latency spikes are often correlated with periodic or load-dependent events, so treat the number as an optimistic estimate unless the test covers the relevant conditions.

#### 7.5 Extreme Value Theory (Probabilistic WCET)

Extreme Value Theory (EVT) fits a model to the tail of the observations to estimate exceedance probabilities beyond the observed range. The **peaks-over-threshold** method models exceedances over a threshold $u$ with a Generalized Pareto Distribution (GPD):

$$P(X - u > y \mid X > u) = \left(1 + \xi \frac{y}{\sigma}\right)^{-1/\xi}$$

The exceedance probability of a level $x > u$ is then:

$$P(X > x) = \zeta_u \left(1 + \xi \frac{x - u}{\sigma}\right)^{-1/\xi}$$

where $\zeta_u$ is the fraction of samples above $u$, $\xi$ is the shape parameter, and $\sigma$ is the scale parameter. Inverting gives the level exceeded with a target probability $p$ (a *probabilistic WCET*).

EVT is only as valid as its assumptions: samples close to independent and identically distributed, stationary behavior, a threshold high enough for the GPD to apply but low enough to leave sufficient data, and worst-case conditions actually present in the data. [Inference: extrapolated levels are model-dependent estimates, so they must not be the sole basis for a hard real-time guarantee.]

#### 7.6 Analysis Script

The script analyzes the CSV produced by the periodic probe: percentiles, jitter statistics, spectral peaks (periodic interferers), autocorrelation, a block-bootstrap confidence interval for a tail percentile, and plots.

```python
#!/usr/bin/env python3
"""Usage: python3 analyze.py latency.csv [period_ns]"""
import sys
import numpy as np
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

csv_path = sys.argv[1]
period_ns = float(sys.argv[2]) if len(sys.argv) > 2 else 1e6

df = pd.read_csv(csv_path)
lat = df["wake_lat_ns"].to_numpy() / 1e3      # microseconds
exe = df["exec_ns"].to_numpy() / 1e3
resp = df["resp_ns"].to_numpy() / 1e3
n = len(lat)

def percentiles(a, qs=(50, 90, 99, 99.9, 99.99, 99.999)):
    return {f"p{q}": round(float(np.percentile(a, q)), 2) for q in qs}

# actual_k = release_k + lat_k, so period deviation follows from the latency series
period_dev = np.diff(lat)          # actual period minus nominal period (us)
cc_jitter = np.diff(period_dev)    # cycle-to-cycle jitter (us)

print(f"samples: {n}")
print("wake-up latency (us):", percentiles(lat), "min", round(lat.min(), 2), "max", round(lat.max(), 2))
print("time interval error, peak-to-peak (us):", round(lat.max() - lat.min(), 2))
print("period jitter RMS (us):", round(period_dev.std(ddof=1), 3),
      " peak abs deviation (us):", round(np.abs(period_dev).max(), 2))
print("cycle-to-cycle jitter, peak abs (us):", round(np.abs(cc_jitter).max(), 2))
print("execution time (us): min/mean/max =",
      round(exe.min(), 2), round(exe.mean(), 2), round(exe.max(), 2))
print("response time (us):", percentiles(resp), "max", round(resp.max(), 2))
print("deadline misses:", int((resp > period_ns / 1e3).sum()))

# Periodic interferers: spectral peaks of the latency series
x = lat - lat.mean()
spec = np.abs(np.fft.rfft(x)) ** 2
freqs = np.fft.rfftfreq(n, d=period_ns / 1e9)
for i in np.argsort(spec[1:])[-5:][::-1] + 1:
    print(f"spectral peak at {freqs[i]:.3f} Hz, power {spec[i]:.3e}")

# Serial correlation (FFT-based autocorrelation)
f = np.fft.rfft(x, n=2 * n)
ac = np.fft.irfft(f * np.conj(f))[:n]
ac /= ac[0]
print("autocorrelation lags 1..5:", np.round(ac[1:6], 3))

# Moving-block bootstrap keeps short-range correlation in the resamples
def block_bootstrap_ci(a, q, block=2000, n_boot=200, seed=1):
    rng = np.random.default_rng(seed)
    nb = len(a) // block
    starts = np.arange(nb) * block
    vals = []
    for _ in range(n_boot):
        pick = rng.choice(starts, size=nb, replace=True)
        s = np.concatenate([a[p:p + block] for p in pick])
        vals.append(np.percentile(s, q))
    return np.percentile(vals, [2.5, 97.5])

print("p99.9 95% CI (us):", np.round(block_bootstrap_ci(lat, 99.9), 2))

# Plots: log-count histogram and CCDF
fig, ax = plt.subplots(1, 2, figsize=(11, 4))
ax[0].hist(lat, bins=200, log=True)
ax[0].set_xlabel("wake-up latency (us)")
ax[0].set_ylabel("count (log scale)")
xs = np.sort(lat)
ccdf = 1.0 - np.arange(n) / n                 # P(latency >= x)
ax[1].semilogy(xs, ccdf)
ax[1].set_xlabel("latency (us)")
ax[1].set_ylabel("P(latency >= x)")
fig.tight_layout()
fig.savefig("latency_plots.png", dpi=120)
```

**Peaks-over-threshold sketch** (append to the script, and validate the fit before trusting it):

```python
from scipy.stats import genpareto

u = np.percentile(lat, 99)                  # threshold: check with a mean-residual-life plot
exc = lat[lat > u] - u
xi, _, sigma = genpareto.fit(exc, floc=0)
zeta = len(exc) / len(lat)

def exceed_prob(x):
    return zeta * genpareto.sf(x - u, xi, loc=0, scale=sigma)

def level_for_prob(p):                      # level exceeded with probability p per activation
    return u + genpareto.isf(p / zeta, xi, loc=0, scale=sigma)

print("estimated level exceeded with p=1e-6 (us):", level_for_prob(1e-6))
```

**Output**

Illustrative:

```text
samples: 600000
wake-up latency (us): {'p50': 4.9, 'p90': 6.2, 'p99': 9.4, 'p99.9': 13.8, 'p99.99': 19.5, 'p99.999': 26.1} min 2.6 max 31.7
period jitter RMS (us): 1.42  peak abs deviation (us): 27.4
deadline misses: 0
spectral peak at 250.000 Hz, power 4.1e+07
```

A sharp spectral peak (here at 250 Hz) points to a periodic interferer with a 4 ms period, such as a timer, kernel worker, or device poll. Confirm it with a trace.

---

### 8. Test Design and Load Generation

#### 8.1 Design of Experiments

A timing test is only as strong as its load. Idle-system results describe the floor, not the worst case.

| Scenario | Purpose | Example |
| --- | --- | --- |
| Idle | Platform floor | No other load |
| Nominal | Realistic behavior | Full robot software stack running (perception, planning, logging, networking) |
| CPU load on housekeeping cores | Verifies isolation | `taskset -c 0-1 stress-ng --cpu 2` |
| CPU load on all cores | Worst-case scheduling interference | `stress-ng --cpu $(nproc)` |
| Cache and memory bandwidth | Shared-resource contention | `stress-ng --stream 4 --cache 4` |
| Storage I/O | Interrupts, DMA, and page-cache activity | `fio` random writes, `stress-ng --hdd 2` |
| Network | Interrupt and softirq load | `iperf3 -c <server> -P 8`, packet floods |
| Interrupt storm | Interrupt handling under pressure | High-rate device interrupts |
| Thermal | Throttling and derating | Long run at high ambient temperature under full load |
| Fault and transition events | Rarely exercised code paths | Mode changes, error recovery, reconnects, log rotation |

**Rules**

- Pin the **stressors** and the **measured task** deliberately, and run both isolation cases (stress on other cores) and worst-case cases (stress on the same shared resources).
- Run **long enough** to expose rare events (hours to days for high-assurance targets), and repeat across power cycles, since state such as memory layout and cache contents differs between boots.
- **Record metadata** with every run: hardware revision, firmware/BIOS settings, kernel and OS build, configuration, boot parameters, CPU frequency policy, temperature, load, and software version.
- **Change one variable at a time** when tuning, and keep the raw data for later re-analysis.

#### 8.2 Measurement Workflow

```mermaid
flowchart TD
    A["Derive timing requirement: deadline, jitter budget, miss tolerance"] --> B["Choose metric and observation points"]
    B --> C["Choose instrument: hardware probe, software timestamps, or tracing"]
    C --> D["Calibrate: timestamp cost, clock resolution, probe delay"]
    D --> E["Baseline run on idle system"]
    E --> F["Loaded run: representative and worst-case stress"]
    F --> G["Collect samples with metadata: kernel, config, load, temperature"]
    G --> H["Analyze: histogram, CCDF, percentiles, spectrum, autocorrelation"]
    H --> I{"Requirement met with margin?"}
    I -- "No" --> J["Root-cause using traces, then fix and repeat"]
    J --> E
    I -- "Yes" --> K["Automate as regression test and monitor in production"]
```

---

### 9. Diagnosing Outliers

The shape of the data often identifies the cause. Match the signature, then confirm with the named tool.

| Signature in the data | Likely cause | Confirm with |
| --- | --- | --- |
| Isolated spikes of tens to hundreds of µs on an idle system, seen on all cores at once | SMI or firmware activity | `hwlat` tracer, comparison across cores |
| Latency steps up after idle periods | Deep idle-state exit or frequency ramp | cpuidle statistics in sysfs, `turbostat`, fixed-frequency test |
| Spikes at a fixed interval (spectral peak) | Timer tick, RCU, kernel worker, driver poll, housekeeping thread | FFT of the series, ftrace `timer` and `workqueue` events, `rtla osnoise` |
| Bimodal histogram | Two regimes: warm and cold cache, two clock speeds, local and remote memory | Split samples by CPU frequency or performance counters |
| Tail grows with memory or cache stress | Shared-cache or memory-controller contention | `stress-ng --stream` test, cache and bandwidth partitioning, performance counters |
| Spikes only in first iterations | Page faults, lazy symbol binding, cold caches | `getrusage` fault counters, memory locking, warm-up phase |
| Slow rise over hours | Thermal throttling, fragmentation, leak, growing logs | Temperature logging, memory statistics |
| Constant offset from expectation | Measurement bias, timer slack, timestamp cost | Calibration, policy check |
| Sawtooth drift of the period | Relative sleeps, or clock discipline steps | Absolute-time scheduling, compare `CLOCK_MONOTONIC` and `CLOCK_MONOTONIC_RAW` |
| Values quantized to multiples of 1 ms or more | Tick-based timers or coarse OS timer resolution | Check tick configuration, use high-resolution timers |

```mermaid
flowchart TD
    A["Latency outlier observed"] --> B{"Does it occur on an idle system?"}
    B -- "Yes" --> C{"Duration tens to hundreds of microseconds and CPU-wide?"}
    C -- "Yes" --> D["Suspect SMI or firmware: run hwlat tracer"]
    C -- "No" --> E["Suspect deep idle exit or frequency change: check C-states and governor"]
    B -- "No, only under load" --> F{"Do outliers repeat at a fixed interval?"}
    F -- "Yes" --> G["Suspect periodic source: tick, timer, housekeeping thread, or driver poll. Use FFT and trace"]
    F -- "No" --> H{"Does the outlier grow with memory or cache pressure?"}
    H -- "Yes" --> I["Suspect cache or bus contention: partition cache, isolate cores, review DMA"]
    H -- "No" --> J["Suspect preemption or lock delay: trace irqsoff, preemptoff, wakeup, and lock events"]
```

---

### 10. Acceptance Criteria, Regression Gating, and Runtime Monitoring

#### 10.1 Writing Testable Timing Requirements

A testable requirement names the metric, the bound, the confidence or duration, and the conditions:

> "Under nominal load plus CPU, memory-bandwidth, and network stress, over 72 hours, the joint control task shall show zero deadline misses and a wake-up latency with $p_{99.999} \le 40$ µs and a maximum $\le 120$ µs, measured against scheduled release times on the target hardware."

Add a **margin policy** (for example, requiring the observed maximum to be at most half of the deadline [design guidance]), because observed maxima are lower bounds on the true worst case.

#### 10.2 Regression Gate in Continuous Integration

Run a timing test on representative hardware (a hardware-in-the-loop runner) for each release candidate, and fail the build when the distribution degrades.

```python
#!/usr/bin/env python3
"""Fail if a candidate latency run violates absolute limits or shifts versus a baseline."""
import sys
import numpy as np
import pandas as pd
from scipy.stats import ks_2samp

base = pd.read_csv(sys.argv[1])["wake_lat_ns"].to_numpy() / 1e3   # baseline run (us)
cand = pd.read_csv(sys.argv[2])["wake_lat_ns"].to_numpy() / 1e3   # candidate run (us)

LIMITS_US = {99.9: 20.0, 99.99: 30.0, 100.0: 80.0}                 # example absolute limits
failed = False
for q, lim in LIMITS_US.items():
    v = np.percentile(cand, q)
    ok = v <= lim
    failed |= not ok
    print(f"p{q}: {v:.2f} us (limit {lim} us) {'OK' if ok else 'FAIL'}")

# Distribution shift check (heuristic: samples are serially correlated, so treat p-values as a screen)
stat, p = ks_2samp(base, cand)
print(f"KS statistic {stat:.4f}, p-value {p:.3g}")
if stat > 0.05:
    print("WARNING: latency distribution shifted noticeably versus baseline")

sys.exit(1 if failed else 0)
```

#### 10.3 Runtime Monitoring in Production

- **Deadline and overrun counters** in the control loop, exported through a low-priority channel.
- **Loop-period and latency histograms** using the online statistics structure, periodically read and reset by a non-real-time thread.
- **Watchdog supervision:** a supervisor feeds an independent watchdog only when timing counters stay within limits.
- **Excursion capture:** on a violation, save a short ring buffer of recent timestamps and scheduler events for later analysis.
- **Thermal and frequency logging** next to the timing statistics, so drift can be correlated with environment.

The monitoring code is part of the timed system. Keep it bounded, allocation-free, and non-blocking.

---

### 11. Logical (Functional) Determinism

Temporal determinism does not imply that outputs are reproducible. Common sources of nondeterministic *results*:

| Source | Example | Mitigation |
| --- | --- | --- |
| Thread interleaving | Data race, unspecified lock acquisition order | Deterministic message ordering, single-writer designs, thread-safety analysis and race detectors |
| Floating-point variation | Compiler contraction (fused multiply-add), fast-math, differing math library builds, reduction order in parallel loops | Fix compiler flags and library versions, avoid fast-math where results must be reproducible, use fixed reduction order |
| Uninitialized or stale memory | Reading uninitialized variables | Zero-initialize, sanitizers (MemorySanitizer, Valgrind) |
| Time-dependent logic | Behavior that reads wall-clock time | Inject time through a controllable clock interface |
| Container iteration order | Hash-map iteration order | Ordered containers where output order matters |
| Input timing | Sensor arrival order and timestamps varying | Timestamped input logging, deterministic input buffering |

**Record and replay** checks reproducibility: log every external input with its timestamp, replay it into the system, and compare the outputs bit-for-bit.

```bash
./controller --replay inputs.bin --out run1.bin
./controller --replay inputs.bin --out run2.bin
sha256sum run1.bin run2.bin        # identical hashes indicate bitwise reproducibility
```

A difference between runs directs the investigation toward one of the sources in the table.

---

### 12. Worked Example: Latency Budget for a 1 kHz Joint Loop

**Scenario.** A joint controller runs at $T = 1$ ms over a cyclic fieldbus. Control analysis gave a delay margin $\tau_{max} = 2.5$ ms, and the designers allow at most 1.0 ms of total loop delay in the worst case (40% of the margin [design choice]).

| Stage | Symbol | Typical (µs) | Worst observed (µs) | Measured with |
| --- | --- | --- | --- | --- |
| Sensor latch to fieldbus frame | $L_{samp}$ | 50 | 60 | Scope: stimulus edge to frame on the wire |
| Frame transport to master NIC | $L_{in}$ | 80 | 95 | NIC hardware timestamps |
| NIC interrupt to control-thread wake-up | $L_{wake}$ | 20 | 85 | Timer latency probe under load |
| Control computation | $C$ | 120 | 160 | Thread CPU time with cold-cache and stress runs |
| Command transmit to drive | $L_{out}$ | 80 | 95 | NIC transmit hardware timestamps |
| Drive applies command | $L_{apply}$ | 100 | 200 | Scope: frame end to output pin change |
| **Sum** | $L_{e2e}$ | **450** | **695** | End-to-end scope measurement as cross-check |

Illustrative numbers.

**Analysis**

- Worst-case sum: $60 + 95 + 85 + 160 + 95 + 200 = 695$ µs.
- Budget: 1000 µs. Timing margin: $M = (1000 - 695)/1000 = 30.5\%$.
- Effective loop delay including the sampling delay: $\tau_{eff} \approx 695\ \mu s + T/2 = 695 + 500 = 1195$ µs, which is below $\tau_{max} = 2.5$ ms (about 48% of the delay margin).

**Verification steps**

1. Confirm the stage sum against a direct end-to-end scope measurement. A mismatch above the combined measurement uncertainty means a stage is unaccounted for.
2. Re-run the wake-up latency test with worst-case memory and network load, since $L_{wake}$ has the largest gap between typical and worst-case values.
3. Log period jitter and, if the estimator assumes a fixed $T$, replace that assumption with hardware timestamps to remove the $\delta/T$ velocity error.
4. Run the 72-hour campaign and evaluate the rule-of-three bound on deadline-miss probability.

---

### 13. Common Measurement Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| `printf` or file I/O inside the measured loop | Adds large, variable delay and hides real behavior | Store samples in memory, write after the run |
| Relative sleeps (`nanosleep` without absolute time) | Cumulative drift, misleading period statistics | Absolute-time sleeps against a monotonic clock |
| `CLOCK_REALTIME` for intervals | Jumps corrupt results | `CLOCK_MONOTONIC` |
| Measuring a non-real-time thread | Default timer slack (commonly tens of µs for normal threads) and fair-share scheduling dominate the result | Use a real-time scheduling policy for the measured thread |
| Idle-only tests | Hide contention effects | Test under worst-case load |
| Short runs | Rare events never appear | Run for hours or days, and use the sample-size rules |
| Reporting only mean and standard deviation | Tail is invisible | Report percentiles, maximum, and CCDF |
| Coordinated omission | Under-counted stalls | Measure against the schedule |
| Aliasing with periodic interferers | A load whose period is a multiple of the sampling period may always hit or always miss the samples | Vary test periods, add random phase offsets, use trace-based checks |
| Tick-quantized measurements | Cannot resolve below one tick | Use cycle counters or hardware timers |
| Counter wrap | Negative or huge intervals | Unsigned subtraction and interval shorter than the wrap period |
| Unstable time source (fallback clock source, virtual machine, unsynchronized TSC) | Noisy or inconsistent timestamps | Verify the clock source, avoid virtualized timing for critical measurements |
| Tracing overhead ignored | Measurement perturbs the system | Compare traced and untraced runs, prefer hardware probes for final numbers |
| Dev-board results applied to production hardware | Different firmware, thermal, and bus behavior | Measure on the final hardware and configuration |
| Frequency scaling or thermal throttling during test | Non-stationary timing | Fix frequency, log temperature and frequency |

---

### 14. Tool Summary

| Category | Tools |
| --- | --- |
| Linux latency benchmarks | `cyclictest`, `hackbench`, `rtla timerlat`, `rtla osnoise`, `hwlat` tracer |
| Linux tracing | ftrace, `trace-cmd`, KernelShark, `perf sched`, LTTng, `bpftrace`, BCC `runqlat` |
| Load generation | `stress-ng`, `fio`, `iperf3`, custom workload replay |
| RTOS instrumentation | Zephyr timing and tracing, FreeRTOS run-time statistics, Percepio Tracealyzer, SEGGER SystemView |
| Hardware instruments | Oscilloscope, logic analyzer (vendor tools, sigrok/PulseView), time interval analyzer, DAQ boards |
| Time synchronization and network timing | `linuxptp` (`ptp4l`, `phc2sys`, `pmc`), `ethtool -T`, hardware-timestamping-capable NICs |
| ROS 2 | `ros2 topic hz`, `ros2 topic delay`, `ros2_tracing` |
| Analysis | Python (NumPy, pandas, SciPy, Matplotlib), HdrHistogram |

---

### 15. Hands-On Exercises

1. **Calibrate the floor:** measure the back-to-back timestamp cost on your platform with `clock_gettime`, then with a cycle counter. Report min, median, and max.
2. **Periodic probe:** build the periodic task probe, run it for 10 minutes idle and 10 minutes under `stress-ng` on all cores, and compare histograms and CCDFs.
3. **Find the periodic interferer:** use the spectral analysis on a loaded run, identify any peak, and confirm its source with an ftrace capture.
4. **Coordinated omission:** deliberately stall the measurement thread for 20 ms. Compare a naive "interval since previous wake-up" metric with the schedule-relative metric, and count the samples each records.
5. **Hardware ground truth:** toggle a GPIO pin from the periodic thread and capture the pulse train on a logic analyzer. Compare the instrument-measured jitter with the software-measured jitter.
6. **Interrupt latency on an MCU:** implement the timer-compare method and plot the histogram with and without a competing high-rate interrupt.
7. **Rule of three:** compute the 95% miss-probability bound for the campaigns in exercise 2, and state what additional evidence would justify a stronger claim.
8. **Regression gate:** run the gate script against a baseline and a deliberately degraded candidate (for example with a memory-bandwidth stressor added), and tune the thresholds.
9. **Reproducibility test:** record a set of controller inputs, replay them twice, and compare output hashes. If they differ, isolate the source using the mitigation table.

---

**Conclusion**

Latency, jitter, and determinism are properties of a defined pair of events under defined conditions, so a valid measurement states its endpoints, clock, load, duration, and tooling. Reliable practice combines schedule-relative timestamps, calibrated instruments, an independent hardware reference for critical paths, long-duration testing under worst-case load, and tail-aware statistics (histograms, CCDFs, high percentiles, bounds for rare events). The results tie back to requirements through control-theoretic delay margins, safety constraints, and stage-by-stage latency budgets, and they persist as automated regression gates and runtime monitors. Observed maxima and extrapolated tails are evidence, not proofs. Safety-relevant timing claims need analysis, margin, and independent supervision in addition to measurement.

**Related Topics**

- Worst-Case Execution Time analysis: static, measurement-based, and hybrid approaches
- Response-time analysis and schedulability tests for fixed-priority and deadline-based scheduling
- Real-time Linux tuning (kernel preemption, CPU isolation, interrupt affinity) and RTOS timing configuration
- Time synchronization: IEEE 1588 PTP, IEEE 802.1AS, and distributed clocks in fieldbuses
- Time-Sensitive Networking scheduling and latency guarantees
- Multicore interference analysis: cache, memory-bandwidth, and bus contention partitioning
- Control performance under sampling jitter and delay: co-design of controller and scheduler
- Hardware-in-the-loop testing and automated timing regression infrastructure
- Distributed tracing and observability for robotics middleware (ROS 2 tracing)
- Record-and-replay and deterministic execution for debugging and verification