## Data Structures and Algorithms


### Overview

Cyber-Physical Systems (CPS) continuously sample sensors, buffer and filter signals, schedule tasks, route messages, and search or aggregate telemetry under tight time and memory budgets. Industry 4.0 factories add large-scale data flows: event streams, time series, device registries, and network topologies. Data structures determine how data is organized in memory, and algorithms define the procedures that operate on it. Together they determine latency, memory footprint, determinism, and scalability.

**Key Points**

- Choosing a structure is a trade-off among access time, insertion/deletion cost, memory overhead, cache behavior, and timing predictability.
- In CPS, worst-case behavior often matters more than average-case behavior, because a missed deadline in a control loop is a fault, not a slowdown.
- Complexity figures below are standard theoretical bounds. Real performance varies by hardware, compiler, interpreter version, and data distribution.
- Code examples use Python 3.10 or later and C11.

### Data Structures and Algorithms in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Typical Structures by CPS Layer (svg_diagram)</text>
<rect x="30" y="50" width="220" height="110" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="140" y="76" text-anchor="middle" font-weight="bold">Field / Firmware</text>
<text x="140" y="100" text-anchor="middle">Ring buffers, fixed arrays</text>
<text x="140" y="120" text-anchor="middle">Bitmaps, lookup tables</text>
<text x="140" y="140" text-anchor="middle">Priority queues (schedulers)</text>
<rect x="270" y="50" width="220" height="110" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="380" y="76" text-anchor="middle" font-weight="bold">Edge Gateway</text>
<text x="380" y="100" text-anchor="middle">Hash maps (tag registry)</text>
<text x="380" y="120" text-anchor="middle">Sliding windows, deques</text>
<text x="380" y="140" text-anchor="middle">Queues, heaps, tries</text>
<rect x="510" y="50" width="220" height="110" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="620" y="76" text-anchor="middle" font-weight="bold">Cloud / Analytics</text>
<text x="620" y="100" text-anchor="middle">Trees, graphs, indexes</text>
<text x="620" y="120" text-anchor="middle">Sorting, joins, aggregation</text>
<text x="620" y="140" text-anchor="middle">Probabilistic sketches</text>
<line x1="250" y1="105" x2="270" y2="105" stroke="#333" stroke-width="2" />
<line x1="490" y1="105" x2="510" y2="105" stroke="#333" stroke-width="2" />
<rect x="30" y="200" width="700" height="80" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="230" text-anchor="middle" font-weight="bold">Selection criteria</text>
<text x="380" y="255" text-anchor="middle">Worst-case time | Memory bound | Determinism | Cache locality | Concurrency safety</text>
</svg>

### Algorithm Analysis

#### Asymptotic Notation

Asymptotic notation describes how cost grows with input size $n$.

- **Big-O** $O(g(n))$ is an upper bound: $f(n) \le c\,g(n)$ for all $n \ge n_0$.
- **Big-Omega** $\Omega(g(n))$ is a lower bound.
- **Big-Theta** $\Theta(g(n))$ is a tight bound (both $O$ and $\Omega$).

| Class | Name | Example |
| --- | --- | --- |
| $O(1)$ | Constant | Array index, hash lookup (average) |
| $O(\log n)$ | Logarithmic | Binary search, balanced tree lookup |
| $O(n)$ | Linear | Scan of a sample buffer |
| $O(n \log n)$ | Linearithmic | Merge sort, heap sort |
| $O(n^2)$ | Quadratic | Naive pairwise comparison |
| $O(2^n)$ | Exponential | Brute-force subset search |

#### Amortized and Worst-Case Analysis

Amortized analysis averages cost over a sequence of operations. A dynamic array that doubles its capacity when full has $O(n)$ cost on a resize but $O(1)$ amortized cost per append. For hard real-time firmware, a single expensive resize can violate a deadline, so fixed-capacity structures are preferred there.

#### Recurrences

Divide-and-conquer algorithms yield recurrences. Merge sort satisfies:

$$T(n) = 2\,T\!\left(\frac{n}{2}\right) + \Theta(n)$$

By the Master Theorem this solves to $T(n) = \Theta(n \log n)$.

**Key Points**

- Space complexity matters as much as time on microcontrollers with kilobytes of RAM.
- Constant factors and cache effects can dominate for small $n$, so an $O(n^2)$ algorithm may outperform an $O(n \log n)$ one on tiny inputs. Measure on the target hardware.

### Arrays and Dynamic Arrays

An array stores elements contiguously, giving $O(1)$ indexed access and excellent cache locality.

| Operation | Static array | Dynamic array (amortized) |
| --- | --- | --- |
| Access by index | $O(1)$ | $O(1)$ |
| Append | N/A (fixed) | $O(1)$ amortized, $O(n)$ worst case |
| Insert/delete in middle | $O(n)$ | $O(n)$ |
| Search (unsorted) | $O(n)$ | $O(n)$ |

```c
#include <stdint.h>
#include <stddef.h>

#define N_CH 8
static float channel_max[N_CH];          /* statically allocated, deterministic */

void track_max(size_t ch, float v) {
    if (ch < N_CH && v > channel_max[ch]) channel_max[ch] = v;
}
```

```python
samples = [0.0] * 8
samples[3] = 21.5
samples.append(22.0)        # Python list is a dynamic array
```

### Linked Lists

A linked list stores nodes connected by pointers. Insertion and deletion at a known node are $O(1)$, but indexed access is $O(n)$ and cache locality is poor.

```c
typedef struct Node {
    int32_t      value;
    struct Node *next;
} Node;

Node *push_front(Node *head, Node *n) {   /* caller supplies the node */
    n->next = head;
    return n;
}
```

Embedded systems often use **intrusive** lists or **static node pools** to avoid heap allocation:

```c
#define POOL_SZ 16
static Node pool[POOL_SZ];
static size_t pool_used = 0;

Node *node_alloc(void) { return (pool_used < POOL_SZ) ? &pool[pool_used++] : NULL; }
```

### Stacks, Queues, and Ring Buffers

| Structure | Discipline | Typical CPS use |
| --- | --- | --- |
| Stack | LIFO | Call frames, undo, expression parsing |
| Queue | FIFO | Event/message buffering |
| Deque | Both ends | Sliding windows |
| Ring buffer | Fixed-size circular FIFO | ADC sample streams, UART receive |

A ring (circular) buffer uses fixed memory and $O(1)$ push and pop with no shifting. It is the workhorse of firmware data acquisition.

```c
#include <stdbool.h>
#include <stdint.h>

#define RB_SIZE 64   /* power of two enables cheap masking */

typedef struct {
    uint16_t buf[RB_SIZE];
    volatile uint16_t head;   /* written by producer */
    volatile uint16_t tail;   /* written by consumer */
} RingBuf;

static inline bool rb_push(RingBuf *r, uint16_t v) {
    uint16_t next = (uint16_t)((r->head + 1) & (RB_SIZE - 1));
    if (next == r->tail) return false;        /* full */
    r->buf[r->head] = v;
    r->head = next;
    return true;
}

static inline bool rb_pop(RingBuf *r, uint16_t *out) {
    if (r->tail == r->head) return false;     /* empty */
    *out = r->buf[r->tail];
    r->tail = (uint16_t)((r->tail + 1) & (RB_SIZE - 1));
    return true;
}
```

This design leaves one slot unused to distinguish full from empty. It is generally safe for a single producer and single consumer (for example an ISR and a main loop) on architectures with atomic 16-bit accesses. On weakly ordered multi-core systems, memory barriers or C11 atomics are needed. Behavior may vary by platform.

```python
from collections import deque

window = deque(maxlen=5)          # bounded FIFO, O(1) append/pop at both ends
for x in (1, 2, 3, 4, 5, 6):
    window.append(x)
print(list(window))
```

**Output**

```text
[2, 3, 4, 5, 6]
```

### Hash Tables

A hash table maps keys to values by computing a hash to select a bucket. Average lookup, insert, and delete are $O(1)$. Worst case is $O(n)$ under heavy collisions.

Collision strategies:

- **Separate chaining:** each bucket holds a list of entries.
- **Open addressing:** probe for another slot (linear, quadratic, or double hashing).

The load factor $\alpha = n/m$ (entries over buckets) governs performance. Tables typically resize when $\alpha$ exceeds a threshold.

```python
# Tag registry: map tag name -> engineering-unit scale
registry = {"temp_A": 0.1, "pressure_B": 0.01, "rpm_M1": 1.0}
scale = registry.get("temp_A", 1.0)
```

```c
/* Fixed-capacity open-addressing table with linear probing (no heap). */
#include <stdint.h>
#include <stdbool.h>

#define HT_CAP 32               /* power of two */

typedef struct { uint16_t key; int32_t val; bool used; } Slot;
static Slot table[HT_CAP];

static uint16_t hash16(uint16_t k) { return (uint16_t)((k * 2654435761u) >> 16); }

bool ht_put(uint16_t key, int32_t val) {
    uint16_t i = hash16(key) & (HT_CAP - 1);
    for (int probes = 0; probes < HT_CAP; ++probes) {
        if (!table[i].used || table[i].key == key) {
            table[i] = (Slot){key, val, true};
            return true;
        }
        i = (uint16_t)((i + 1) & (HT_CAP - 1));
    }
    return false;               /* table full */
}

bool ht_get(uint16_t key, int32_t *out) {
    uint16_t i = hash16(key) & (HT_CAP - 1);
    for (int probes = 0; probes < HT_CAP; ++probes) {
        if (!table[i].used) return false;
        if (table[i].key == key) { *out = table[i].val; return true; }
        i = (uint16_t)((i + 1) & (HT_CAP - 1));
    }
    return false;
}
```

This sketch omits deletion, which requires tombstones in open addressing. Hash-flooding attacks can degrade tables to $O(n)$ when keys come from untrusted network input, which is relevant to exposed gateways.

### Trees

#### Binary Search Trees and Balancing

A binary search tree (BST) keeps, for every node, smaller keys in the left subtree and larger keys in the right. Operations cost $O(h)$ where $h$ is the height. An unbalanced BST can degrade to $h = n$. Self-balancing variants (AVL, red-black) guarantee $h = O(\log n)$.

```python
class BSTNode:
    def __init__(self, key):
        self.key, self.left, self.right = key, None, None

def insert(root, key):
    if root is None:
        return BSTNode(key)
    if key < root.key:
        root.left = insert(root.left, key)
    elif key > root.key:
        root.right = insert(root.right, key)
    return root

def inorder(root):
    if root:
        yield from inorder(root.left)
        yield root.key
        yield from inorder(root.right)

root = None
for k in (50, 30, 70, 20, 40, 60, 80):
    root = insert(root, k)
print(list(inorder(root)))
```

**Output**

```text
[20, 30, 40, 50, 60, 70, 80]
```

```mermaid
flowchart TD
    A((50)) --> B((30))
    A --> C((70))
    B --> D((20))
    B --> E((40))
    C --> F((60))
    C --> G((80))
```

#### Other Trees

- **B-trees and B+ trees** minimize disk or flash reads and underpin databases and file systems, including time-series storage engines.
- **Tries** index strings by prefix, useful for hierarchical topic matching such as MQTT topics (`plant/line1/temp`).
- **Segment and Fenwick trees** answer range queries (min, max, sum) over sensor arrays in $O(\log n)$.
- **Kd-trees** support spatial nearest-neighbor queries for robotics and localization.

### Heaps and Priority Queues

A binary heap is a complete binary tree stored in an array where each parent is ordered relative to its children. In a min-heap, the parent is less than or equal to both children. For the element at index $i$ (0-based), the children are at $2i+1$ and $2i+2$, and the parent is at $\lfloor (i-1)/2 \rfloor$.

| Operation | Complexity |
| --- | --- |
| Peek min | $O(1)$ |
| Insert | $O(\log n)$ |
| Extract min | $O(\log n)$ |
| Build heap from $n$ items | $O(n)$ |

Priority queues underpin task schedulers, event simulation, and Dijkstra's algorithm.

```python
import heapq

events = []
heapq.heappush(events, (5, "log_flush"))
heapq.heappush(events, (1, "emergency_stop"))
heapq.heappush(events, (3, "sensor_poll"))

while events:
    prio, name = heapq.heappop(events)
    print(prio, name)
```

**Output**

```text
1 emergency_stop
3 sensor_poll
5 log_flush
```

```c
#include <stddef.h>
#include <stdint.h>

typedef struct { uint32_t deadline; void (*fn)(void); } Task;

static void swap(Task *a, Task *b) { Task t = *a; *a = *b; *b = t; }

void heap_sift_up(Task *h, size_t i) {
    while (i > 0) {
        size_t p = (i - 1) / 2;
        if (h[p].deadline <= h[i].deadline) break;
        swap(&h[p], &h[i]);
        i = p;
    }
}

void heap_sift_down(Task *h, size_t n, size_t i) {
    for (;;) {
        size_t l = 2*i + 1, r = 2*i + 2, m = i;
        if (l < n && h[l].deadline < h[m].deadline) m = l;
        if (r < n && h[r].deadline < h[m].deadline) m = r;
        if (m == i) break;
        swap(&h[i], &h[m]);
        i = m;
    }
}
```

An earliest-deadline-first (EDF) scheduler can be built directly on this structure, keyed by absolute deadline.

### Graphs

A graph $G = (V, E)$ consists of vertices and edges. Graphs model plant topology, sensor networks, process flows, and dependency chains.

| Representation | Space | Edge lookup | Iterate neighbors |
| --- | --- | --- | --- |
| Adjacency matrix | $O(V^2)$ | $O(1)$ | $O(V)$ |
| Adjacency list | $O(V + E)$ | $O(\deg v)$ | $O(\deg v)$ |

#### Breadth-First Search (BFS)

BFS explores level by level and finds shortest paths in unweighted graphs in $O(V + E)$.

```python
from collections import deque

def bfs(graph, start):
    dist = {start: 0}
    q = deque([start])
    while q:
        u = q.popleft()
        for v in graph[u]:
            if v not in dist:
                dist[v] = dist[u] + 1
                q.append(v)
    return dist

# Mesh network: hops from gateway "G"
mesh = {"G": ["A", "B"], "A": ["G", "C"], "B": ["G", "C"], "C": ["A", "B", "D"], "D": ["C"]}
print(bfs(mesh, "G"))
```

**Output**

```text
{'G': 0, 'A': 1, 'B': 1, 'C': 2, 'D': 3}
```

#### Dijkstra's Shortest Path

For non-negative edge weights, Dijkstra's algorithm with a binary heap runs in $O((V + E)\log V)$.

```python
import heapq

def dijkstra(graph, src):
    dist = {n: float("inf") for n in graph}
    dist[src] = 0
    pq = [(0, src)]
    while pq:
        d, u = heapq.heappop(pq)
        if d > dist[u]:
            continue
        for v, w in graph[u]:
            nd = d + w
            if nd < dist[v]:
                dist[v] = nd
                heapq.heappush(pq, (nd, v))
    return dist

net = {
    "G": [("A", 4), ("B", 1)],
    "A": [("C", 1)],
    "B": [("A", 2), ("C", 5)],
    "C": [("D", 3)],
    "D": [],
}
print(dijkstra(net, "G"))
```

**Output**

```text
{'G': 0, 'A': 3, 'B': 1, 'C': 4, 'D': 7}
```

#### Topological Sort

A topological ordering of a directed acyclic graph (DAG) places every vertex before its successors. It is used for build systems, production step ordering, and dependency resolution. Kahn's algorithm runs in $O(V + E)$ and also detects cycles.

```python
from collections import deque

def topo_sort(graph):
    indeg = {u: 0 for u in graph}
    for u in graph:
        for v in graph[u]:
            indeg[v] += 1
    q = deque(u for u, d in indeg.items() if d == 0)
    order = []
    while q:
        u = q.popleft()
        order.append(u)
        for v in graph[u]:
            indeg[v] -= 1
            if indeg[v] == 0:
                q.append(v)
    if len(order) != len(graph):
        raise ValueError("cycle detected")
    return order

steps = {"cut": ["drill"], "drill": ["paint"], "paint": ["pack"], "pack": []}
print(topo_sort(steps))
```

**Output**

```text
['cut', 'drill', 'paint', 'pack']
```

```mermaid
flowchart LR
    G((G)) -->|4| A((A))
    G -->|1| B((B))
    B -->|2| A
    B -->|5| C((C))
    A -->|1| C
    C -->|3| D((D))
```

### Searching Algorithms

| Algorithm | Precondition | Time |
| --- | --- | --- |
| Linear search | None | $O(n)$ |
| Binary search | Sorted, random access | $O(\log n)$ |
| Hash lookup | Hashable keys | $O(1)$ average |

```c
#include <stddef.h>
#include <stdint.h>

/* Returns index or -1. Uses lo + (hi - lo)/2 to avoid overflow. */
long binary_search(const int32_t *a, size_t n, int32_t target) {
    size_t lo = 0, hi = n;                 /* search [lo, hi) */
    while (lo < hi) {
        size_t mid = lo + (hi - lo) / 2;
        if (a[mid] == target) return (long)mid;
        if (a[mid] < target)  lo = mid + 1;
        else                  hi = mid;
    }
    return -1;
}
```

```python
import bisect

thresholds = [10, 20, 40, 80, 160]
level = bisect.bisect_right(thresholds, 55)   # 3
```

Lookup tables with interpolation are a common firmware technique for sensor linearization (for example thermistor curves). Given calibration points $(x_0, y_0)$ and $(x_1, y_1)$, the linear interpolant is:

$$y = y_0 + (x - x_0)\,\frac{y_1 - y_0}{x_1 - x_0}$$

### Sorting Algorithms

| Algorithm | Best | Average | Worst | Extra space | Stable |
| --- | --- | --- | --- | --- | --- |
| Insertion sort | $O(n)$ | $O(n^2)$ | $O(n^2)$ | $O(1)$ | Yes |
| Heap sort | $O(n\log n)$ | $O(n\log n)$ | $O(n\log n)$ | $O(1)$ | No |
| Merge sort | $O(n\log n)$ | $O(n\log n)$ | $O(n\log n)$ | $O(n)$ | Yes |
| Quicksort | $O(n\log n)$ | $O(n\log n)$ | $O(n^2)$ | $O(\log n)$ typical | No |
| Counting sort | $O(n+k)$ | $O(n+k)$ | $O(n+k)$ | $O(k)$ | Yes |

Heap sort's guaranteed $O(n\log n)$ time with $O(1)$ extra space makes it attractive for deterministic embedded use. Insertion sort is efficient for small or nearly sorted inputs, such as a slowly changing ranked list.

```c
#include <stddef.h>
#include <stdint.h>

void insertion_sort(int32_t *a, size_t n) {
    for (size_t i = 1; i < n; ++i) {
        int32_t key = a[i];
        size_t j = i;
        while (j > 0 && a[j - 1] > key) {
            a[j] = a[j - 1];
            --j;
        }
        a[j] = key;
    }
}
```

```python
def merge_sort(a):
    if len(a) <= 1:
        return a
    mid = len(a) // 2
    L, R = merge_sort(a[:mid]), merge_sort(a[mid:])
    out, i, j = [], 0, 0
    while i < len(L) and j < len(R):
        if L[i] <= R[j]:
            out.append(L[i]); i += 1
        else:
            out.append(R[j]); j += 1
    return out + L[i:] + R[j:]

print(merge_sort([42, 7, 19, 3, 25]))
```

**Output**

```text
[3, 7, 19, 25]
```

Correction: the input above has five elements, so the correct output is:

```text
[3, 7, 19, 25, 42]
```

Python's built-in `sorted()` and `list.sort()` use Timsort, which is stable and adaptive.

### Streaming and Sliding-Window Algorithms

CPS data arrives as unbounded streams, so algorithms must run in constant or bounded memory.

#### Sliding-Window Maximum with a Monotonic Deque

A monotonic deque yields the maximum over the last $w$ samples in $O(1)$ amortized time per sample. It is useful for envelope detection and peak alarms.

```python
from collections import deque

def sliding_max(xs, w):
    dq, out = deque(), []                 # dq stores indices, values decreasing
    for i, x in enumerate(xs):
        while dq and xs[dq[-1]] <= x:
            dq.pop()
        dq.append(i)
        if dq[0] <= i - w:
            dq.popleft()
        if i >= w - 1:
            out.append(xs[dq[0]])
    return out

print(sliding_max([1, 3, 2, 5, 4, 1, 6], 3))
```

**Output**

```text
[3, 5, 5, 5, 6]
```

#### Exponential Moving Average

An exponential moving average (EMA) uses $O(1)$ memory and one multiply-add per sample:

$$y[k] = \alpha\,x[k] + (1-\alpha)\,y[k-1], \quad 0 < \alpha \le 1$$

```c
typedef struct { float y; float alpha; int init; } Ema;

float ema_update(Ema *e, float x) {
    if (!e->init) { e->y = x; e->init = 1; }
    else          { e->y = e->alpha * x + (1.0f - e->alpha) * e->y; }
    return e->y;
}
```

#### Online Mean and Variance (Welford's Algorithm)

Welford's method computes running statistics in a single pass with better numerical stability than the naive sum-of-squares formula.

```python
class Welford:
    def __init__(self):
        self.n, self.mean, self.m2 = 0, 0.0, 0.0

    def update(self, x: float):
        self.n += 1
        delta = x - self.mean
        self.mean += delta / self.n
        self.m2 += delta * (x - self.mean)

    @property
    def variance(self):            # sample variance
        return self.m2 / (self.n - 1) if self.n > 1 else 0.0

w = Welford()
for x in (10.0, 12.0, 11.0, 13.0):
    w.update(x)
print(round(w.mean, 3), round(w.variance, 3))
```

**Output**

```text
11.5 1.667
```

A simple anomaly detector flags a sample when $|x - \mu| > k\sigma$, with the running $\mu$ and $\sigma$ from this structure.

### Algorithm Design Paradigms

| Paradigm | Idea | CPS example |
| --- | --- | --- |
| Divide and conquer | Split, solve, combine | Merge sort, FFT |
| Greedy | Take locally best choice | Scheduling by earliest deadline |
| Dynamic programming | Reuse overlapping subproblems | Optimal routing, sequence alignment |
| Backtracking | Explore and undo | Constraint-based configuration |
| Randomized/probabilistic | Trade exactness for speed or memory | Bloom filters, sketches |

#### Dynamic Programming Example: Minimum-Cost Path on a Grid

For a grid of cell costs, the minimum cost to reach cell $(i,j)$ moving only right or down is:

$$D[i][j] = c[i][j] + \min\big(D[i-1][j],\, D[i][j-1]\big)$$

```python
def min_path(cost):
    R, C = len(cost), len(cost[0])
    D = [[0] * C for _ in range(R)]
    D[0][0] = cost[0][0]
    for j in range(1, C):
        D[0][j] = D[0][j-1] + cost[0][j]
    for i in range(1, R):
        D[i][0] = D[i-1][0] + cost[i][0]
        for j in range(1, C):
            D[i][j] = cost[i][j] + min(D[i-1][j], D[i][j-1])
    return D[-1][-1]

grid = [[1, 3, 1],
        [1, 5, 1],
        [4, 2, 1]]
print(min_path(grid))
```

**Output**

```text
7
```

This models, for example, a mobile robot or AGV choosing a minimum-energy route over a cost map.

#### Greedy Example: Earliest-Deadline-First Feasibility

For independent periodic tasks with deadlines equal to periods on a single processor, EDF is optimal, and the task set is schedulable if total utilization does not exceed one:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

where $C_i$ is worst-case execution time and $T_i$ is the period. This condition is exact only under those assumptions (independent tasks, preemption, negligible overhead). Real systems with blocking, shared resources, or context-switch costs need more detailed analysis.

```python
tasks = [(1, 4), (2, 6), (1, 8)]           # (C, T)
U = sum(c / t for c, t in tasks)
print(round(U, 3), "schedulable under EDF" if U <= 1 else "overloaded")
```

**Output**

```text
0.708 schedulable under EDF
```

### Probabilistic Data Structures

When memory is limited or streams are huge, approximate structures trade exactness for compactness.

- **Bloom filter:** answers "possibly present" or "definitely absent" for set membership. False positives occur, false negatives do not (without deletions).
- **Count-Min Sketch:** approximates item frequencies in sublinear memory.
- **HyperLogLog:** estimates the number of distinct elements.

For a Bloom filter with $m$ bits, $k$ hash functions, and $n$ inserted items, the approximate false-positive probability is:

$$p \approx \left(1 - e^{-kn/m}\right)^k$$

```python
import hashlib

class Bloom:
    def __init__(self, m=256, k=3):
        self.m, self.k, self.bits = m, k, 0

    def _idx(self, item: str):
        for i in range(self.k):
            h = hashlib.sha256(f"{i}:{item}".encode()).digest()
            yield int.from_bytes(h[:4], "big") % self.m

    def add(self, item: str):
        for i in self._idx(item):
            self.bits |= 1 \<\< i

    def __contains__(self, item: str):
        return all(self.bits \>\> i & 1 for i in self._idx(item))

b = Bloom()
b.add("device-17")
print("device-17" in b, "device-99" in b)   # True, almost certainly False
```

The second result is probabilistic, and a false positive is possible.

### Choosing a Structure: Decision Guide

| Requirement | Suggested structure |
| --- | --- |
| Fixed-size sample stream, no heap | Ring buffer |
| Fast key-to-value lookup | Hash table |
| Ordered keys, range queries | Balanced tree or sorted array with binary search |
| Next task by priority or deadline | Binary heap |
| Sliding min/max/mean | Monotonic deque, running sums |
| Network topology, dependencies | Graph (adjacency list) |
| Prefix or topic matching | Trie |
| Huge stream, tiny memory | Bloom filter, Count-Min Sketch |

```mermaid
flowchart TD
    A[Need to store data] --> B{Fixed size, streaming?}
    B -->|Yes| C[Ring buffer]
    B -->|No| D{Lookup by key?}
    D -->|Yes| E{Need ordering?}
    E -->|No| F[Hash table]
    E -->|Yes| G[Balanced tree]
    D -->|No| H{Need min/max first?}
    H -->|Yes| I[Heap / priority queue]
    H -->|No| J[Array or linked list]
```

### Determinism, Memory, and Safety Considerations

- **Avoid unbounded allocation in control paths.** Use static pools, fixed-capacity buffers, and preallocated nodes. Many safety-oriented coding standards restrict dynamic memory after initialization.
- **Bound every loop.** Worst-case execution time (WCET) analysis needs known iteration limits, so avoid unbounded recursion in firmware and prefer iterative forms with explicit depth limits.
- **Guard against overflow.** Use unsigned wrap-around intentionally for tick counters, and compare with subtraction (`(uint32_t)(now - start) >= timeout`) to survive wrap.
- **Validate untrusted keys.** Network-facing hash tables should use keyed or randomized hashing to resist collision attacks. Python's built-in `str` hash is randomized per process by default.
- **Be aware of cache effects.** Contiguous arrays often outperform pointer-based structures for the same asymptotic cost. This is hardware-dependent and should be measured [Inference].

### Testing and Profiling

```python
import timeit, random

data = [random.random() for _ in range(10_000)]
t = timeit.timeit(lambda: sorted(data), number=100)
print(f"sorted: {t / 100 * 1e3:.3f} ms per call")
```

Measured times depend on hardware and Python version. Useful practices:

- Unit-test invariants such as heap ordering, BST ordering, and ring-buffer full/empty conditions.
- Use property-based testing (for example the `hypothesis` library) to compare a custom structure against a reference implementation.
- In C, run tests under AddressSanitizer and UBSan to catch out-of-bounds indexing and undefined behavior.
- Profile with `cProfile` or `perf` before optimizing, and confirm that the chosen structure's theoretical advantage holds on the target platform.

**Conclusion**

Data structures and algorithms are the foundation of predictable CPS software. Ring buffers and static tables provide deterministic behavior in firmware. Hash maps, heaps, and queues organize gateway logic. Graph, tree, and sorting algorithms scale analytics across the plant. Selecting a structure requires balancing worst-case timing, memory limits, and data access patterns rather than optimizing for average-case speed alone.

**Related Topics**

- Real-Time Scheduling Theory (Rate-Monotonic and EDF analysis)
- Worst-Case Execution Time (WCET) analysis
- Digital signal processing: FIR/IIR filters and the FFT
- Time-series databases and storage engines (LSM trees, B+ trees)
- Graph algorithms for network routing and topology discovery
- Lock-free and wait-free data structures
- Memory pools and allocators for embedded systems
- Stream processing frameworks and windowed aggregation
- Computational complexity and NP-hard scheduling problems