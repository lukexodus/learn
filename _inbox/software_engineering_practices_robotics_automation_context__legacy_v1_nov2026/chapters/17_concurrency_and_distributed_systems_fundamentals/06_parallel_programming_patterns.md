## Parallel Programming Patterns


Robotic and automation software is full of work that can be split and run simultaneously: a perception pipeline that processes camera frames while a planner evaluates thousands of candidate trajectories, a fleet simulator that steps hundreds of robots, a point-cloud filter that touches millions of points per scan, a motion planner sampling configurations in parallel. A **parallel programming pattern** is a reusable, named way of structuring such work so that it runs correctly and efficiently on multiple cores, accelerators, or machines. Patterns matter because they capture proven decompositions, synchronization strategies, and pitfalls, so engineers do not rediscover them by trial and error.

This reference covers the theory of parallel speedup, how to decompose problems, the core computational and structural patterns (data parallelism, task parallelism, pipeline, fork-join, map, reduce, scan, stencil, divide-and-conquer, master-worker, and others), working code in several languages, performance pitfalls such as false sharing and load imbalance, robotics-specific applications, and testing and validation.

**Key Points**

- Parallelism means executing work simultaneously on multiple processing units. It is distinct from concurrency, which means structuring a program as independently progressing tasks that may or may not run at the same instant.
- The achievable speedup is limited by the serial fraction of the program (Amdahl's law) and by overheads such as synchronization, communication, and load imbalance.
- Most parallel patterns fall into a small set: decompose by **data** or by **task**, combine with **reduction** or **scan**, and sequence with **pipeline** or **fork-join**.
- The safest parallel code avoids shared mutable state. Patterns that partition data so that each worker writes to disjoint memory need no locks.
- Floating-point addition is not associative, so parallel reductions can produce results that differ slightly from the serial result and between runs. This matters for reproducibility in estimation and control code.
- Performance behavior described here may vary by hardware, compiler, runtime, operating system, and workload. Always measure on the target platform.

---

### Foundations

#### Terminology

| Term | Meaning |
| --- | --- |
| Task | A unit of work that can be scheduled independently |
| Thread | An operating-system schedulable execution context that shares memory with its process |
| Process | An isolated execution context with its own address space |
| Work | $T_1$, the total time to execute all operations on one processor |
| Span (critical path) | $T_\infty$, the time to execute with unlimited processors, equal to the longest chain of dependent operations |
| Speedup | $S_p = T_1 / T_p$ for $p$ processors |
| Efficiency | $E_p = S_p / p$ |
| Granularity | The size of a task relative to the overhead of scheduling it |
| Data dependency | An operation requires the result of another, which forces an order |
| Embarrassingly parallel | Work that splits into fully independent tasks with no communication |

#### Amdahl's Law

If a fraction $f$ of a program is inherently serial and the rest parallelizes perfectly over $p$ processors, the speedup is bounded by:

$$S_p = \frac{1}{f + \frac{1 - f}{p}}$$

As $p \to \infty$, the speedup approaches $1/f$. With $f = 0.1$, no number of processors gives more than a 10x speedup. With $p = 8$ and $f = 0.1$:

$$S_8 = \frac{1}{0.1 + \frac{0.9}{8}} = \frac{1}{0.2125} \approx 4.7$$

#### Gustafson's Law

Amdahl's law fixes the problem size. When the problem grows with the machine (a finer map, more particles, a larger fleet), the scaled speedup is:

$$S_p = p - f\,(p - 1)$$

Both laws are correct under their own assumptions. Amdahl describes strong scaling (fixed problem, more processors), and Gustafson describes weak scaling (problem grows with processors).

#### Work-Span Model

For a computation with work $T_1$ and span $T_\infty$, the time on $p$ processors under an ideal greedy scheduler satisfies Brent's bound:

$$\max\!\left(\frac{T_1}{p},\ T_\infty\right) \le T_p \le \frac{T_1}{p} + T_\infty$$

The quantity $T_1 / T_\infty$ is the **parallelism** of the algorithm, an upper limit on useful processor count. Adding processors beyond that number cannot help.

**Example (worked calculation)**

A trajectory-scoring job has $T_1 = 800$ ms of total work and a critical path of $T_\infty = 50$ ms. Its parallelism is $800/50 = 16$. On $p = 8$ cores, Brent's bound gives $100 \le T_8 \le 150$ ms. More than 16 cores would not reduce the runtime below the 50 ms span.

#### Sources of Overhead

| Overhead | Cause |
| --- | --- |
| Synchronization | Locks, barriers, atomics that serialize workers |
| Communication | Moving data between threads, NUMA nodes, processes, or machines |
| Load imbalance | Some workers finish early and idle while others still run |
| Scheduling | Creating, queueing, and dispatching tasks |
| Memory bandwidth | Many cores competing for the same memory bus |
| False sharing | Independent variables sharing a cache line, causing coherence traffic |
| Serial sections | Initialization, I/O, and final merging |

---

### Decomposition Strategies

Designing a parallel program begins with deciding how to split the problem.

```mermaid
flowchart TD
    A[Identify work to parallelize] --> B{Same operation on many data items?}
    B -->|Yes| C[Data decomposition: map, stencil, reduce]
    B -->|No| D{Independent different activities?}
    D -->|Yes| E[Task decomposition: task graph, fork-join]
    D -->|No| F{Stages applied to a stream of items?}
    F -->|Yes| G[Pipeline decomposition]
    F -->|No| H{Problem splits into smaller copies of itself?}
    H -->|Yes| I[Recursive decomposition: divide and conquer]
    H -->|No| J[Re-examine dependencies or restructure the algorithm]
```

| Decomposition | Split by | Typical pattern | Robotics example |
| --- | --- | --- | --- |
| Data | Partitioning the data | Map, stencil, reduce | Filtering each point in a point cloud |
| Task | Distinct activities | Task graph, fork-join | Localization, mapping, and planning running side by side |
| Pipeline | Processing stages | Pipeline | Capture, rectify, detect, track |
| Recursive | Subproblem size | Divide and conquer | k-d tree construction, recursive path refinement |
| Speculative | Guessing branches | Speculative execution | Evaluating multiple plan candidates, keeping the best |
| Exploratory | Search space | Parallel search | Sampling-based motion planning with many samplers |

#### Granularity

Tasks that are too small make scheduling overhead dominate. Tasks that are too large cause load imbalance and leave cores idle. A common rule is to produce several times more tasks than cores, each large enough that its execution time comfortably exceeds the scheduling cost. The right size depends on the runtime and workload, so measure it.

#### Dependency Analysis

Three kinds of dependencies restrict parallelism:

- **True (flow) dependence**: read after write. The reader needs the writer's value. This cannot be removed without changing the algorithm.
- **Anti-dependence**: write after read. Can often be removed by renaming or copying.
- **Output dependence**: write after write. Can often be removed by giving each writer its own location.

```python
# Loop-carried flow dependence: iteration i needs the result of iteration i-1. Not directly parallel.
for i in range(1, n):
    x[i] = x[i - 1] * a + b

# Independent iterations: safe to parallelize
for i in range(n):
    y[i] = f(x[i])
```

---

### Data-Parallel Patterns

#### Map

Apply the same pure function independently to every element. Output element $i$ depends only on input element $i$, so the pattern is embarrassingly parallel and needs no synchronization.

$$y_i = f(x_i), \quad i = 0, \dots, n-1$$

**Example (C++17 parallel algorithms)**

```cpp
#include <algorithm>
#include <cmath>
#include <execution>
#include <vector>

int main() {
    std::vector<float> range(1'000'000, 2.0f);
    std::vector<float> inv_range(range.size());

    std::transform(std::execution::par_unseq,
                   range.begin(), range.end(), inv_range.begin(),
                   [](float r) { return 1.0f / std::sqrt(r); });
}
```

The execution policy `par_unseq` permits parallel and vectorized execution. The lambda must not perform data races or blocking synchronization. Support and performance of execution policies vary by standard-library implementation, and some implementations require an additional backend such as Intel oneTBB.

**Example (Python multiprocessing)**

```python
from multiprocessing import Pool

def score(pose):
    x, y, theta = pose
    return -(x * x + y * y) - abs(theta)     # pure function of its input

if __name__ == "__main__":
    poses = [(i * 0.1, i * 0.2, i * 0.01) for i in range(10_000)]
    with Pool(processes=4) as pool:
        scores = pool.map(score, poses, chunksize=500)   # chunking reduces per-task overhead
    print(max(scores))
```

The `chunksize` parameter batches items so that inter-process communication cost is amortized. Arguments and results must be picklable, and the `if __name__ == "__main__"` guard is required on platforms that start workers by spawning.

#### Reduce

Combine many values into one with an associative operator $\oplus$, such as sum, min, max, or logical AND.

$$r = x_0 \oplus x_1 \oplus \cdots \oplus x_{n-1}$$

Associativity lets the runtime group the operations as a balanced tree. A tree reduction of $n$ elements has work $O(n)$ and span $O(\log n)$.

```mermaid
flowchart TD
    x0[x0] --> a[x0+x1]
    x1[x1] --> a
    x2[x2] --> b[x2+x3]
    x3[x3] --> b
    x4[x4] --> c[x4+x5]
    x5[x5] --> c
    x6[x6] --> d[x6+x7]
    x7[x7] --> d
    a --> e[a+b]
    b --> e
    c --> f[c+d]
    d --> f
    e --> r[Result]
    f --> r
```

**Example (OpenMP)**

```cpp
#include <omp.h>
#include <vector>
#include <cstdio>

int main() {
    std::vector<double> errors(10'000'000, 0.001);
    double sum = 0.0;

    #pragma omp parallel for reduction(+:sum)
    for (long i = 0; i < (long)errors.size(); ++i) {
        sum += errors[i];             // each thread keeps a private partial sum; OpenMP combines them
    }
    std::printf("total error = %f\n", sum);
}
```

Without `reduction(+:sum)`, every thread would update the shared `sum` concurrently, which is a data race.

**Floating-point caveat.** Floating-point addition is not associative, so the grouping chosen by a parallel reduction can change low-order bits of the result, and the grouping may differ between runs when the runtime assigns work dynamically. If bitwise reproducibility matters (for example, regression tests on an estimator), use a fixed reduction tree, a fixed chunk assignment, or compensated summation (Kahan), and compare results with a tolerance.

**Example (deterministic chunked sum in Python)**

```python
from concurrent.futures import ProcessPoolExecutor
import math

def chunk_sum(chunk):
    return math.fsum(chunk)              # exactly rounded sum of the chunk

def deterministic_sum(data, workers=4):
    n = len(data)
    size = (n + workers - 1) // workers
    chunks = [data[i:i + size] for i in range(0, n, size)]   # fixed partition
    with ProcessPoolExecutor(max_workers=workers) as ex:
        partials = list(ex.map(chunk_sum, chunks))            # map preserves input order
    return math.fsum(partials)                                # fixed combination order

if __name__ == "__main__":
    print(deterministic_sum([0.1] * 1_000_000))
```

#### Map-Reduce (Transform-Reduce)

Fusing a map and a reduce avoids materializing the intermediate array and saves memory bandwidth.

```cpp
#include <numeric>
#include <execution>
#include <vector>

double sum_of_squares(const std::vector<double>& v) {
    return std::transform_reduce(std::execution::par, v.begin(), v.end(), 0.0,
                                 std::plus<>{},                    // reduce
                                 [](double x) { return x * x; });  // map
}
```

#### Scan (Prefix Sum)

A scan produces all running totals. The inclusive scan of $x$ is:

$$y_i = x_0 \oplus x_1 \oplus \cdots \oplus x_i$$

It looks inherently serial because each output depends on the previous one, yet for an associative operator it parallelizes with $O(n)$ work and $O(\log n)$ span. Scans are a building block for stream compaction, histogram construction, radix sort, and resource allocation.

**Example (stream compaction with scan)**

Keep only the valid lidar returns and pack them densely.

| Step | Data |
| --- | --- |
| Input values | `[5, 0, 7, 0, 0, 3, 9, 0]` |
| Flags (1 if valid) | `[1, 0, 1, 0, 0, 1, 1, 0]` |
| Exclusive scan of flags | `[0, 1, 1, 2, 2, 2, 3, 4]` |
| Output index for each valid element | 0, 1, 2, 3 |
| Packed output | `[5, 7, 3, 9]` |

Each valid element writes to `out[scan[i]]`, so all writes go to distinct positions and need no locking.

```python
import numpy as np

x = np.array([5, 0, 7, 0, 0, 3, 9, 0])
flags = (x != 0).astype(np.int64)
idx = np.cumsum(flags) - flags            # exclusive scan
out = np.empty(flags.sum(), dtype=x.dtype)
out[idx[flags == 1]] = x[flags == 1]
print(out)
```

**Output**



```
[5 7 3 9]
```

#### Stencil

Each output element is computed from a fixed neighborhood of input elements. Stencils are common in image filtering, occupancy-grid updates, cost-map inflation, and finite-difference simulation.

$$y_{i,j} = \sum_{(a,b) \in N} w_{a,b}\; x_{i+a,\, j+b}$$

Key techniques:

- **Double buffering**: read from one array and write to another, then swap, so that no cell is read after being overwritten in the same step.
- **Tiling (blocking)**: process small tiles that fit in cache to reuse neighboring data.
- **Halo (ghost) exchange**: when the grid is partitioned across workers or machines, each partition needs copies of the border cells from its neighbors.

**Example (parallel 3x3 box blur with double buffering, C++/OpenMP)**

```cpp
#include <vector>

void blur(const std::vector<float>& in, std::vector<float>& out, int H, int W) {
    #pragma omp parallel for
    for (int r = 1; r < H - 1; ++r) {             // rows are independent: disjoint writes
        for (int c = 1; c < W - 1; ++c) {
            float acc = 0.0f;
            for (int dr = -1; dr <= 1; ++dr)
                for (int dc = -1; dc <= 1; ++dc)
                    acc += in[(r + dr) * W + (c + dc)];
            out[r * W + c] = acc / 9.0f;
        }
    }
}
```

The loop never writes to `in` and each thread writes to distinct rows of `out`, so there are no races. Border rows and columns are left untouched here for brevity.

#### Gather and Scatter

- **Gather**: `out[i] = in[index[i]]`. Reads are irregular and writes are regular, so it is race-free.
- **Scatter**: `out[index[i]] = in[i]`. If two indices collide, the result is a race or an overwrite, so scatter needs a collision policy (atomic accumulate, last-writer-wins, or a conflict-free index set).

```cpp
// Histogram scatter with atomic accumulation: correct, but contended on popular bins
std::vector<std::atomic<int>> hist(256);
#pragma omp parallel for
for (long i = 0; i < n; ++i) {
    hist[pixels[i]].fetch_add(1, std::memory_order_relaxed);
}
```

A faster design gives each thread a private histogram and merges them at the end (a reduction over histograms), which avoids contention.

---

### Task-Parallel Patterns

#### Fork-Join

A task spawns child tasks (fork), continues or waits, and later waits for them to finish (join). The structure is a directed acyclic graph of tasks.

```mermaid
flowchart TD
    P[Parent task] --> F{Fork}
    F --> T1[Child 1]
    F --> T2[Child 2]
    F --> T3[Child 3]
    T1 --> J{Join}
    T2 --> J
    T3 --> J
    J --> N[Parent continues]
```

**Example (Python futures, joined before continuing)**

```python
from concurrent.futures import ThreadPoolExecutor

def read_lidar():  return "scan"
def read_imu():    return "imu"
def read_camera(): return "frame"

with ThreadPoolExecutor(max_workers=3) as pool:
    futures = [pool.submit(f) for f in (read_lidar, read_imu, read_camera)]   # fork
    lidar, imu, cam = (f.result() for f in futures)                           # join
```

Futures propagate exceptions: calling `result()` re-raises an exception from the child task, so handle failures at the join point.

#### Divide and Conquer (Recursive Parallelism)

Split a problem into independent subproblems, solve them in parallel, and combine. Below a size threshold, switch to a serial algorithm to avoid excessive task overhead.

**Example (parallel merge sort, C++)**

```cpp
#include <algorithm>
#include <future>
#include <vector>

template <typename It>
void psort(It first, It last, int depth = 0) {
    const auto n = std::distance(first, last);
    if (n < 10'000 || depth > 4) {                 // cutoff: serial below threshold
        std::sort(first, last);
        return;
    }
    It mid = first + n / 2;
    auto left = std::async(std::launch::async, [=] { psort(first, mid, depth + 1); });
    psort(mid, last, depth + 1);                   // run the other half on this thread
    left.get();                                    // join
    std::inplace_merge(first, mid, last);          // combine (serial here)
}
```

The merge step here is serial, which limits scalability. The span is dominated by the top-level merge, and parallel merge algorithms exist to reduce it. The cutoff thresholds are illustrative and need tuning.

Work-stealing runtimes (Intel oneTBB, Cilk, Rust's Rayon, Java's ForkJoinPool, Go's scheduler) make recursive parallelism efficient: each worker keeps a local deque of tasks, and idle workers steal from other workers' queues.

#### Task Graph (DAG) Execution

Tasks declare their dependencies, and a scheduler runs any task whose prerequisites have finished.

**Example (dependency-driven execution, Python)**

```python
from concurrent.futures import ThreadPoolExecutor
from graphlib import TopologicalSorter

def run_dag(tasks: dict, deps: dict, workers: int = 4):
    """tasks: name -> callable taking a dict of finished results. deps: name -> set of prerequisite names."""
    ts = TopologicalSorter(deps)
    ts.prepare()
    results, running = {}, {}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        while ts.is_active():
            for name in ts.get_ready():                              # newly runnable tasks
                running[pool.submit(tasks[name], dict(results))] = name
            done = next(iter(_wait_first(running)))                  # wait for one to finish
            name = running.pop(done)
            results[name] = done.result()                            # re-raises task exceptions
            ts.done(name)
    return results

def _wait_first(running):
    from concurrent.futures import wait, FIRST_COMPLETED
    done, _ = wait(list(running), return_when=FIRST_COMPLETED)
    return done

tasks = {
    "capture":   lambda r: "image",
    "detect":    lambda r: f"boxes({r['capture']})",
    "depth":     lambda r: f"depth({r['capture']})",
    "fuse":      lambda r: f"fused({r['detect']},{r['depth']})",
}
deps = {"capture": set(), "detect": {"capture"}, "depth": {"capture"}, "fuse": {"detect", "depth"}}
print(run_dag(tasks, deps)["fuse"])
```

**Output**



```
fused(boxes(image),depth(image))
```

`detect` and `depth` can run in parallel once `capture` completes, and `fuse` waits for both. Production systems use established task-graph libraries (oneTBB flow graph, Taskflow, Dask, or framework schedulers) rather than hand-written schedulers.

#### Master-Worker (Task Farm)

A master distributes independent tasks to workers and collects results. Workers pull from a shared queue, which provides **dynamic load balancing**: faster workers take more tasks.

**Example (Go)**

```go
package main

import (
	"fmt"
	"sync"
)

type Job struct{ ID, Seed int }
type Result struct{ ID int; Cost float64 }

func plan(seed int) float64 { return float64(seed%7) + 0.5 } // stands in for a sampling-based planner run

func main() {
	jobs := make(chan Job)
	results := make(chan Result)

	var wg sync.WaitGroup
	for w := 0; w < 4; w++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for j := range jobs {           // workers pull work when ready
				results <- Result{j.ID, plan(j.Seed)}
			}
		}()
	}

	go func() {                             // master feeds jobs, then closes the channel
		for i := 0; i < 20; i++ {
			jobs <- Job{ID: i, Seed: i * 31}
		}
		close(jobs)
	}()

	go func() { wg.Wait(); close(results) }() // close results after all workers exit

	best := Result{Cost: 1e9}
	for r := range results {
		if r.Cost < best.Cost {
			best = r
		}
	}
	fmt.Println("best plan:", best.ID, best.Cost)
}
```

The master-worker pattern is a good fit when task times vary. Its weakness is a single-queue bottleneck when tasks are tiny, which batching or work stealing addresses.

#### Speculative and Racing Execution

Run several alternatives in parallel and use the first acceptable result, cancelling the rest. This is common for planners (several algorithms or random seeds) and for redundant sensor or service requests.

```python
import concurrent.futures as cf

def first_successful(callables, timeout=1.0):
    with cf.ThreadPoolExecutor(max_workers=len(callables)) as pool:
        futures = [pool.submit(c) for c in callables]
        done, pending = cf.wait(futures, timeout=timeout, return_when=cf.FIRST_COMPLETED)
        for f in pending:
            f.cancel()                      # only prevents tasks that have not started
        for f in done:
            if f.exception() is None:
                return f.result()
    return None
```

`Future.cancel()` cannot stop a task already running. Long-running speculative tasks need cooperative cancellation (a shared flag checked periodically), and tasks with side effects need care, because a "losing" task may still complete its side effects.

---

### Pipeline Pattern

A pipeline splits processing into stages that run concurrently, each working on a different item. Stage $k$ processes item $i$ while stage $k-1$ processes item $i+1$.

```mermaid
flowchart LR
    C[Capture] -->|bounded queue| R[Rectify]
    R -->|bounded queue| D[Detect]
    D -->|bounded queue| T[Track]
    T --> O[Output command]
```

#### Throughput and Latency

For a pipeline with stage times $t_1, \dots, t_k$:

$$\text{throughput} = \frac{1}{\max_j t_j}, \qquad \text{latency} \ge \sum_j t_j$$

The slowest stage, the **bottleneck**, sets throughput. A pipeline improves throughput but does not reduce the latency of any single item, and queues between stages may add to it. With stage times of 10, 40, and 15 ms, throughput is limited to 25 items per second and per-item latency is at least 65 ms.

To improve throughput, parallelize the bottleneck stage itself (several workers for the slow stage), which turns it into a **farm inside a pipeline**.

**Example (threaded pipeline with bounded queues, Python)**

```python
import queue
import threading

SENTINEL = object()

def stage(fn, q_in, q_out):
    while True:
        item = q_in.get()
        if item is SENTINEL:
            q_out.put(SENTINEL)              # propagate shutdown downstream
            return
        q_out.put(fn(item))

q1, q2, q3 = (queue.Queue(maxsize=4) for _ in range(3))    # bounded: natural backpressure
results = []

threads = [
    threading.Thread(target=stage, args=(lambda x: x + 1,   q1, q2)),   # stage A
    threading.Thread(target=stage, args=(lambda x: x * 10,  q2, q3)),   # stage B
]
collector = threading.Thread(target=lambda: results.extend(iter(q3.get, SENTINEL)))
for t in threads + [collector]:
    t.start()

for i in range(5):
    q1.put(i)
q1.put(SENTINEL)
for t in threads + [collector]:
    t.join()
print(results)
```

**Output**



```
[10, 20, 30, 40, 50]
```

The queues are bounded so a fast stage cannot overwhelm a slow one. Ordering is preserved because each stage has exactly one worker. Parallelizing a stage with several workers requires sequence numbers and a reordering step if output order matters.

**Robotics considerations.** For sensor streams where only fresh data is useful, use small queues that drop the oldest item when full, and never let the pipeline accumulate latency in a closed-loop control path.

---

### Shared-State Patterns

#### Partition to Avoid Sharing

The most scalable approach is to ensure each worker writes only to its own portion of the output.

```cpp
#include <thread>
#include <vector>

void process_block(const float* in, float* out, size_t begin, size_t end) {
    for (size_t i = begin; i < end; ++i) out[i] = in[i] * 2.0f;   // disjoint writes: no locking
}

void parallel_process(const std::vector<float>& in, std::vector<float>& out, unsigned workers) {
    std::vector<std::thread> pool;
    size_t n = in.size(), chunk = (n + workers - 1) / workers;
    for (unsigned w = 0; w < workers; ++w) {
        size_t b = w * chunk, e = std::min(n, b + chunk);
        if (b < e) pool.emplace_back(process_block, in.data(), out.data(), b, e);
    }
    for (auto& t : pool) t.join();
}
```

#### Thread-Local Accumulation, Then Merge

Workers accumulate into private storage and a final serial or tree merge combines the results. This replaces per-update contention with one merge at the end.

```python
from concurrent.futures import ThreadPoolExecutor
from collections import Counter

def count_chunk(words):
    c = Counter()                         # private to this task
    c.update(words)
    return c

def parallel_count(words, workers=4):
    size = (len(words) + workers - 1) // workers
    chunks = [words[i:i + size] for i in range(0, len(words), size)]
    total = Counter()
    with ThreadPoolExecutor(max_workers=workers) as ex:
        for partial in ex.map(count_chunk, chunks):
            total.update(partial)         # merge in the calling thread
    return total
```

#### Locks, Atomics, and Lock-Free Structures

When sharing is unavoidable:

| Tool | Use when |
| --- | --- |
| Mutex | Multiple variables must change together as one invariant |
| Atomic | A single variable needs an indivisible update |
| Reader-writer lock | Reads far outnumber writes |
| Lock-free queue or structure | Contention or priority inversion makes blocking unacceptable (hard to write correctly, so prefer vetted libraries) |
| Immutable snapshot with atomic pointer swap | Many readers need a consistent view of rarely updated data |

#### Barrier and Phased Computation

A barrier makes all workers wait until everyone has reached a point. It fits iterative algorithms with phases, such as particle updates where every robot must finish step $t$ before any begins step $t + 1$.

```python
import threading

N_WORKERS, STEPS = 4, 3
barrier = threading.Barrier(N_WORKERS)
state = [0] * N_WORKERS
snapshot = [0] * N_WORKERS

def worker(i):
    for step in range(STEPS):
        snapshot[i] = state[i]              # phase 1: everyone publishes
        barrier.wait()
        left = snapshot[(i - 1) % N_WORKERS]
        state[i] = state[i] + left + 1      # phase 2: read neighbor's published value
        barrier.wait()                      # all updates finish before the next step's publish

threads = [threading.Thread(target=worker, args=(i,)) for i in range(N_WORKERS)]
for t in threads: t.start()
for t in threads: t.join()
print(state)
```

Barriers cost the time of the slowest worker at every phase, so load imbalance is amplified. Keep phases coarse when possible.

---

### Pattern Selection Guide

| Problem shape | Pattern | Notes |
| --- | --- | --- |
| Same pure function over a large array | Map | Embarrassingly parallel. Choose chunk size by overhead |
| Aggregate to a single value | Reduce | Requires an associative operator. Mind floating-point nondeterminism |
| Running totals, compaction, allocation | Scan | $O(\log n)$ span. Basis for many other algorithms |
| Neighborhood update on a grid | Stencil | Double buffer, tile, exchange halos |
| Independent heterogeneous activities | Task parallelism / fork-join | Join before using results. Handle exceptions |
| Recursive problem | Divide and conquer | Use a serial cutoff. Prefer a work-stealing runtime |
| Streaming items through stages | Pipeline | Bounded queues. Parallelize the bottleneck stage |
| Many independent jobs of varying cost | Master-worker / task farm | Dynamic balancing through a shared queue |
| Try alternatives, take the first good one | Speculative execution | Cooperative cancellation, watch side effects |
| Iterative phases with global dependency | Bulk synchronous (barrier) | Sensitive to stragglers |
| Data too large for one machine | Distributed map-reduce or partitioned processing | Communication cost dominates |

---

### Hardware-Aware Parallelism

#### Levels of Parallelism

| Level | Mechanism | Typical tool |
| --- | --- | --- |
| Instruction | Out-of-order and superscalar execution | Handled by the CPU |
| Data (SIMD) | Vector instructions over several elements | Compiler auto-vectorization, intrinsics, `std::execution::unseq`, `#pragma omp simd` |
| Thread | Multiple cores sharing memory | OpenMP, oneTBB, `std::thread`, Rayon |
| Process | Isolated address spaces, possibly multiple machines | Multiprocessing, MPI |
| Accelerator (SIMT) | Thousands of lightweight GPU threads | CUDA, OpenCL, SYCL, Vulkan compute |

#### False Sharing

Cores keep data in cache lines, commonly 64 bytes on current x86 processors (this varies by architecture). If two threads write to different variables that share a cache line, each write invalidates the other core's copy, and performance can collapse even though there is no logical sharing.

**Example (problem and fix)**

```cpp
#include <thread>
#include <vector>

// Problem: adjacent counters share a cache line
struct Bad  { long count; };
// Fix: pad each counter to its own cache line
struct Good { alignas(64) long count; };

template <typename Counter>
void run(int threads, long iters) {
    std::vector<Counter> c(threads);
    std::vector<std::thread> ts;
    for (int t = 0; t < threads; ++t)
        ts.emplace_back([&c, t, iters] {
            for (long i = 0; i < iters; ++i) ++c[t].count;   // each thread touches only its own element
        });
    for (auto& th : ts) th.join();
}
```

`run<Good>` typically outperforms `run<Bad>` on multicore CPUs. The magnitude depends on hardware and compiler optimization (an optimizer may keep the counter in a register and hide the effect), so benchmark with realistic code. C++17 provides `std::hardware_destructive_interference_size` as a portable hint, although toolchain support varies.

#### NUMA and Memory Bandwidth

On multi-socket machines, memory is faster when accessed from the socket that owns it. Memory-bound loops such as a simple map over a large array can saturate memory bandwidth with only a few threads, after which adding cores yields little benefit. Initialize data in parallel with the same partitioning as the compute loop so that pages land near the threads that use them (the "first touch" policy on Linux, which may vary by configuration).

#### GPU Data Parallelism

GPUs execute the same kernel across thousands of threads and suit map, reduce, scan, and stencil patterns on large data. Costs include host-device transfer and kernel launch latency, so small workloads can be slower on a GPU than on a CPU. Overlap transfers with compute using streams, and keep data resident on the device between kernels.

**Example (a map kernel in Python with Numba CUDA)**

```python
from numba import cuda
import numpy as np

@cuda.jit
def scale(x, out, k):
    i = cuda.grid(1)                     # global thread index
    if i < x.size:                       # guard for the final partial block
        out[i] = x[i] * k

x = np.arange(1_000_000, dtype=np.float32)
d_x = cuda.to_device(x)
d_out = cuda.device_array_like(d_x)
threads = 256
blocks = (x.size + threads - 1) // threads
scale[blocks, threads](d_x, d_out, 2.0)
out = d_out.copy_to_host()
```

This requires an NVIDIA GPU, a CUDA toolkit, and the Numba package.

---

### Robotics Applications

| Application | Pattern | Notes |
| --- | --- | --- |
| Point-cloud filtering (voxel grid, outlier removal) | Map, reduce, scatter | Partition points spatially. Per-thread voxel maps merged at the end |
| Occupancy-grid and cost-map updates | Stencil, map | Double buffering. Inflation is a stencil-like operation |
| Particle filter | Map (propagate and weight), reduce (normalize), scan (resample) | Resampling is the hard-to-parallelize step |
| Sampling-based motion planning | Master-worker, speculative | Many samplers or seeds. Early cancellation when a path is found |
| Trajectory optimization (candidate rollouts) | Map over candidates, reduce to best | Model predictive control and MPPI evaluate thousands of rollouts per cycle |
| Visual perception | Pipeline plus data parallelism | Stages on different threads, GPU for inference |
| Multi-robot simulation | Partitioned data parallelism with barrier per step | Keep the step deterministic when possible |
| SLAM back end | Task parallelism plus parallel linear algebra | Front end and back end decoupled through queues |
| Batch collision checking | Map | Independent checks per configuration |

**Example (parallel rollout evaluation, MPPI-style)**

```python
import numpy as np
from concurrent.futures import ProcessPoolExecutor

def rollout_cost(args):
    seed, x0, goal = args
    rng = np.random.default_rng(seed)             # independent stream per task
    x, cost = np.array(x0, float), 0.0
    for _ in range(30):
        u = rng.normal(0.0, 0.3, size=2)          # random control sample
        x += 0.1 * u
        cost += np.linalg.norm(x - goal)
    return cost, seed

def best_rollout(x0, goal, n=2000, workers=4):
    tasks = [(s, x0, goal) for s in range(n)]
    with ProcessPoolExecutor(max_workers=workers) as ex:
        costs = list(ex.map(rollout_cost, tasks, chunksize=100))
    return min(costs)                             # reduce

if __name__ == "__main__":
    print(best_rollout([0.0, 0.0], np.array([1.0, 1.0])))
```

Each task derives its own random stream from its seed, so results are reproducible regardless of scheduling order and worker count. Sharing one global random generator across workers would be a race, or would produce correlated samples.

**Real-time caution.** Parallel libraries commonly allocate memory, create threads, and use locks internally, all of which are unsuitable inside a hard real-time control loop. Run parallel computation outside the real-time thread and hand results to it through a lock-free queue or atomic snapshot. Bound the worker thread count so that parallel work cannot starve the real-time thread of CPU time, and consider CPU pinning and isolation for the control loop.

---

### Performance Measurement and Tuning

#### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Speedup | $T_1 / T_p$ | Overall benefit |
| Efficiency | $S_p / p$ | How well cores are used |
| Strong-scaling curve | Fixed problem size, varying $p$ | Reveals serial fraction and overheads |
| Weak-scaling curve | Problem size grows with $p$ | Reveals communication and memory limits |
| Tail latency (p99) | 99th percentile of task time | Important for deadlines |

**Example (estimating the serial fraction from measurements)**

Given measured speedup $S_p$ on $p$ processors, the Karp-Flatt metric estimates the serial fraction:

$$e = \frac{\frac{1}{S_p} - \frac{1}{p}}{1 - \frac{1}{p}}$$

With $S_8 = 4.7$ on $p = 8$: $e = \frac{0.2128 - 0.125}{0.875} \approx 0.10$, consistent with the 10 percent serial fraction used earlier. If $e$ grows as $p$ increases, overhead such as synchronization or communication is growing too, rather than a fixed serial section limiting speedup.

**Example (simple strong-scaling benchmark)**

```python
import time
from concurrent.futures import ProcessPoolExecutor

def work(n):
    s = 0
    for i in range(n):
        s += i * i
    return s

def measure(workers, total=40_000_000, tasks=32):
    per = total // tasks
    t0 = time.perf_counter()
    with ProcessPoolExecutor(max_workers=workers) as ex:
        list(ex.map(work, [per] * tasks))
    return time.perf_counter() - t0

if __name__ == "__main__":
    t1 = measure(1)
    for p in (1, 2, 4, 8):
        tp = measure(p)
        print(f"p={p}: {tp:.2f}s  speedup={t1 / tp:.2f}  efficiency={t1 / tp / p:.2f}")
```

Results depend on the machine. Run each configuration several times and report the median, since a single run is noisy.

#### Tuning Checklist

1. **Profile first.** Identify where time goes before parallelizing. Parallelizing a function that takes 2 percent of the runtime cannot yield more than a 2 percent gain.
2. **Reduce the serial fraction** and the amount of synchronization.
3. **Choose granularity** so tasks are large relative to scheduling overhead yet numerous enough to balance load.
4. **Prefer dynamic scheduling** when task costs vary, and static scheduling when they are uniform (lower overhead).
5. **Improve locality**: contiguous arrays, structure-of-arrays layouts for SIMD, tiling.
6. **Avoid false sharing** with padding or thread-local accumulators.
7. **Check memory bandwidth.** If the loop is bandwidth-bound, more threads will not help.
8. **Check oversubscription**: more runnable threads than cores (or nested parallel libraries each spawning a pool) causes context-switch thrash.

---

### Common Pitfalls

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Data race | Unsynchronized conflicting access to shared data | Partition data, use reductions, atomics, or locks |
| Nondeterministic floating-point results | Reduction order changes rounding | Fixed reduction tree, compensated sums, tolerance-based comparison |
| False sharing | Independent variables on one cache line | Pad and align, use thread-local accumulators |
| Load imbalance | Uneven task cost leaves workers idle | Dynamic scheduling, smaller tasks, work stealing |
| Excessive granularity | Tasks too small, so overhead dominates | Coarsen tasks, add a serial cutoff |
| Thread oversubscription | Nested parallelism multiplies thread counts | Single shared pool, limit worker counts, configure library thread settings |
| Serial bottleneck | A single lock or queue serializes workers | Shard the structure, use per-thread state, batch |
| Python GIL | Threads do not speed up CPU-bound pure-Python code in standard CPython builds | Processes, native extensions that release the GIL, vectorized libraries such as NumPy (for many operations), or free-threaded builds where available |
| Hidden shared state | Global variables, singletons, random generators, lazily initialized caches | Make state explicit and per-worker, seed generators per task |
| Deadlock | Circular waiting among locks or barriers | Lock ordering, timeouts, avoid locks inside tasks |
| Barrier mismatch | A worker skips a barrier and all others wait forever | Keep barrier calls in identical control flow for all workers |
| Unhandled task exceptions | A failed task is silently lost | Check futures, propagate and log errors at join points |
| Premature parallelization | Parallelizing before profiling or before the algorithm is efficient | Optimize the serial algorithm first, then parallelize hotspots |

---

### Testing and Validation

1. **Compare against a serial reference.** Run the serial version and the parallel version on the same inputs and compare results, using tolerances for floating-point data.
2. **Vary thread counts.** Test with 1, 2, and many workers. A result that depends on worker count signals a hidden dependency or nondeterministic reduction.
3. **Stress with perturbed timing.** Inject random delays to expose races and deadlocks, and repeat tests many times.
4. **Use race detectors.** ThreadSanitizer (`-fsanitize=thread`) for C and C++, Go's `-race`, and Helgrind/DRD find data races that normal testing misses. A clean run is evidence, not proof.
5. **Test edge cases.** Empty input, a single element, sizes not divisible by the worker count, and very large sizes.
6. **Check determinism where required.** Fix random seeds per task and assert bitwise or tolerance-bounded equality across repeated runs.
7. **Benchmark under realistic load.** Measure on target hardware with realistic data sizes, and include tail latency, not only averages.

**Example (serial-versus-parallel equivalence test)**

```python
import math
import random

def serial_sum_sq(xs):
    return math.fsum(x * x for x in xs)

def test_parallel_matches_serial():
    rng = random.Random(1234)
    for n in (0, 1, 7, 1000, 100_003):                  # includes sizes not divisible by worker count
        xs = [rng.uniform(-1, 1) for _ in range(n)]
        expected = serial_sum_sq(xs)
        for workers in (1, 2, 3, 8):
            got = parallel_sum_sq(xs, workers)          # the implementation under test
            assert math.isclose(got, expected, rel_tol=1e-9, abs_tol=1e-12), (n, workers)
```

---

### Design Checklist

- Profile first, and confirm the target region is worth parallelizing using Amdahl's law.
- Choose the decomposition (data, task, pipeline, recursive) that matches the problem's dependencies.
- Prefer patterns where each worker writes only to its own memory, and avoid shared mutable state.
- Express reductions with an associative operator and decide whether bitwise reproducibility is required.
- Make tasks coarse enough to amortize scheduling cost and numerous enough to balance load.
- Bound queues in pipelines and pick a drop or block policy for each stage.
- Give each task its own random stream and explicit state, with no hidden globals.
- Use a single well-sized thread pool, and avoid nested parallelism that oversubscribes cores.
- Keep parallel runtime machinery out of hard real-time loops, and connect with lock-free handoff.
- Propagate exceptions from tasks and handle cancellation cooperatively.
- Validate against a serial reference, test with varied worker counts, and run race detectors.
- Measure speedup, efficiency, and tail latency on the actual target hardware.

**Conclusion**

Parallel programming patterns give structure to the otherwise error-prone task of making software use many processing units at once. A small vocabulary covers most practical cases: map and stencil for independent or neighborhood-local data updates, reduce and scan for combining results, fork-join and task graphs for heterogeneous work, pipelines for streams, and master-worker for irregular job pools. The theory of work, span, Amdahl's law, and Gustafson's law explains the limits, and the practical pitfalls (false sharing, load imbalance, nondeterministic floating-point reductions, oversubscription, hidden shared state) explain why real speedups usually fall short of ideal ones. In robotics and automation, the additional constraints are determinism, bounded latency, and isolation of real-time loops, so the dependable approach is to partition data, keep workers independent, hand results across threads through well-defined channels, and verify everything against a serial baseline on the actual hardware.

**Next Steps**

- Profile a perception or planning routine, estimate its parallel fraction, and compute the Amdahl bound before choosing a pattern.
- Convert one hot loop to a map or reduce using a vetted library (OpenMP, oneTBB, Rayon, or a parallel STL) and compare against the serial reference under ThreadSanitizer.
- Build a two- or three-stage pipeline with bounded queues, then measure the bottleneck stage and parallelize it.

**Related Topics**

- Race conditions, deadlocks, and livelocks
- Message passing and actor models
- Callback and executor concurrency models
- Memory models, atomics, and lock-free data structures
- SIMD vectorization and cache-aware data layouts
- GPU programming with CUDA, SYCL, and OpenCL
- Work-stealing schedulers (oneTBB, Cilk, Rayon)
- MPI and distributed-memory programming
- MapReduce and dataflow frameworks (Dask, Spark, Ray)
- Real-time scheduling and CPU isolation on Linux
- Performance profiling tools (perf, VTune, Nsight)
- Deterministic parallelism and reproducible floating-point computation