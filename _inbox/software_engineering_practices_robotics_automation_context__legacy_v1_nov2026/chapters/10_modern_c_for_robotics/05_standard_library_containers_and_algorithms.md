## Standard Library Containers and Algorithms


### Overview

Robotics software continuously stores and transforms sequences of data: LiDAR ranges, joint states, waypoints, occupancy grids, CAN frames, timestamped sensor samples, and lookup tables for calibration. The C++ standard library supplies **containers** (types that own and organize elements), **iterators** (a uniform abstraction for traversing them), and **algorithms** (generic operations expressed over iterators or ranges). Choosing the right container and algorithm affects cache behavior, latency determinism, memory allocation patterns, and correctness.

**Key Points**

- Containers fall into four families: sequence (`vector`, `array`, `deque`, `list`, `forward_list`), associative ordered (`map`, `set`, `multimap`, `multiset`), unordered (`unordered_map`, `unordered_set`, and multi variants), and adaptors (`stack`, `queue`, `priority_queue`, plus C++23 `flat_map`/`flat_set`).
- `std::vector` is the default choice. Contiguous storage is cache-friendly and works with C APIs, DMA buffers, and `std::span`.
- Algorithms operate on iterator pairs (`<algorithm>`, `<numeric>`) or on ranges (`std::ranges`, C++20), and are independent of the container type.
- Allocation is the main hazard in real-time loops. Reserve capacity up front, use `std::array` or fixed-capacity containers, or use `std::pmr` allocators.
- Complexity guarantees in this document follow the ISO C++ standard. Actual performance depends on the implementation, allocator, hardware, and data, so measure before optimizing.

### Container Taxonomy

```mermaid
flowchart TD
    C[Standard containers] --> S[Sequence]
    C --> A[Ordered associative]
    C --> U[Unordered associative]
    C --> D[Adaptors]
    C --> V[Views, non-owning]
    S --> S1[array]
    S --> S2[vector]
    S --> S3[deque]
    S --> S4[list / forward_list]
    A --> A1[set / multiset]
    A --> A2[map / multimap]
    U --> U1[unordered_set / multiset]
    U --> U2[unordered_map / multimap]
    D --> D1[stack]
    D --> D2[queue]
    D --> D3[priority_queue]
    D --> D4[flat_map / flat_set, C++23]
    V --> V1[span]
    V --> V2[string_view]
    V --> V3[mdspan, C++23]
```

### Sequence Containers

#### `std::array`

A fixed-size, stack-friendly wrapper around a C array. The size is part of the type, there is no dynamic allocation, and it is an aggregate.

```cpp
#include <array>
#include <numeric>
#include <iostream>

int main() {
    std::array<double, 6> jointAngles{0.0, 0.5, -0.3, 1.2, 0.0, 0.1};
    double sum = std::accumulate(jointAngles.begin(), jointAngles.end(), 0.0);
    std::cout << "sum = " << sum << ", size = " << jointAngles.size() << '\n';
}
```

**Output**



```
sum = 1.5, size = 6
```

Use it for kinematic chains with a known DOF count, small transformation tables, and control-loop scratch buffers.

#### `std::vector`

A dynamically sized contiguous array. It provides amortized O(1) `push_back`, O(1) indexing, and O(n) insertion or erasure in the middle.

```cpp
#include <vector>
#include <iostream>

struct Waypoint { double x, y, theta; };

int main() {
    std::vector<Waypoint> path;
    path.reserve(1000);                      // one allocation up front
    path.push_back({0.0, 0.0, 0.0});
    path.emplace_back(Waypoint{1.0, 0.5, 0.1});
    std::cout << path.size() << " of " << path.capacity() << '\n';
}
```

**Key Points**

- `reserve(n)` avoids reallocation. `capacity()` reports allocated slots. `shrink_to_fit()` is a non-binding request.
- Reallocation invalidates all iterators, pointers, and references to elements. Insertion or erasure invalidates iterators at or after the modified position.
- `data()` provides a raw pointer for C interop. Do not use it after reallocation.
- `std::vector<bool>` is a specialized bit-packed container whose `operator[]` returns a proxy. Prefer `std::vector<char>`, `std::vector<std::uint8_t>`, or `std::bitset`/`std::dynamic_bitset` alternatives when you need real references [Unverified for third-party alternatives].
- For a control loop, call `clear()` (which keeps capacity) instead of constructing a new vector every cycle.

#### `std::deque`

A sequence of fixed-size blocks that supports O(1) insertion and removal at both ends and O(1) random access, but is not contiguous. Insertion at either end does not invalidate references to elements (it can invalidate iterators). Common uses are sliding windows and command buffers where elements are consumed from the front.

#### `std::list` and `std::forward_list`

Node-based linked lists. Insertion and erasure at a known iterator position is O(1), and iterators and references remain valid on unrelated modifications. Each element is a separate allocation with poor cache locality, so they are rarely faster than `vector` in practice. Consider them only when stable element addresses and frequent mid-sequence splicing outweigh traversal cost [Inference: profile to confirm for your workload].

#### Sequence Container Comparison

| Container | Random access | Insert/erase at end | Insert/erase at front | Insert/erase middle | Contiguous | Allocation |
| --- | --- | --- | --- | --- | --- | --- |
| `array` | O(1) | n/a | n/a | n/a | Yes | None |
| `vector` | O(1) | Amortized O(1) | O(n) | O(n) | Yes | Heap |
| `deque` | O(1) | O(1) | O(1) | O(n) | No | Heap (blocks) |
| `list` | O(n) | O(1) | O(1) | O(1) given iterator | No | Per node |
| `forward_list` | O(n) | O(n) | O(1) | O(1) after iterator | No | Per node |

### Associative Containers

#### Ordered: `std::map`, `std::set`

Typically implemented as red-black trees. Lookup, insertion, and erasure are O(log n), and iteration is in key order. Iterators and references remain valid except for erased elements.

```cpp
#include <map>
#include <string>
#include <iostream>

int main() {
    std::map<double, std::string> events;     // timestamp -> description
    events.emplace(0.10, "boot");
    events.emplace(0.25, "motors_on");
    events.emplace(0.50, "estop");

    auto it = events.lower_bound(0.20);       // first event with t >= 0.20
    if (it != events.end())
        std::cout << it->first << " " << it->second \<\< '\n';
}
```

**Output**



```
0.25 motors_on
```

Use ordered containers for time-indexed data, range queries (`lower_bound`, `upper_bound`, `equal_range`), and when deterministic iteration order matters. Avoid floating-point keys when exact equality matters, since rounding makes equality unreliable.

**Heterogeneous lookup** (C++14 for ordered, C++20 for unordered) with a transparent comparator avoids constructing temporary keys:

```cpp
std::map<std::string, int, std::less<\>\> params;     // std::less<> is transparent
auto it = params.find(std::string_view{"max_speed"}); // no std::string temporary
```

#### Unordered: `std::unordered_map`, `std::unordered_set`

Hash tables with average O(1) and worst-case O(n) lookup, insertion, and erasure. Iteration order is unspecified. Rehashing invalidates iterators but not references or pointers to elements.

```cpp
#include <unordered_map>
#include <string>

int main() {
    std::unordered_map<std::string, double> calibration;
    calibration.reserve(64);                    // avoid rehashing during operation
    calibration["gyro_bias_x"] = 0.0021;
    calibration.try_emplace("gyro_bias_y", 0.0004);   // C++17: no overwrite if present

    if (auto it = calibration.find("gyro_bias_x"); it != calibration.end()) {
        // use it->second
    }
}
```

**Key Points**

- Custom key types need a hash function and equality. Specialize `std::hash` or pass a hasher as a template argument.
- `operator[]` inserts a default-constructed value if the key is missing, which can be a silent bug and an allocation. Use `find`, `at`, `contains` (C++20), or `try_emplace`.
- Node-based storage means each element is a separate allocation in typical implementations. `extract` and `merge` (C++17) move nodes between containers without reallocating.
- Hash quality and load factor affect performance. Tune with `max_load_factor` and `reserve`.

```cpp
struct GridCell { int x, y; bool operator==(const GridCell&) const = default; };

template <>
struct std::hash<GridCell> {
    std::size_t operator()(const GridCell& c) const noexcept {
        std::size_t h1 = std::hash<int>{}(c.x);
        std::size_t h2 = std::hash<int>{}(c.y);
        return h1 ^ (h2 + 0x9e3779b97f4a7c15ULL + (h1 \<\< 6) + (h1 \>\> 2));   // hash combine
    }
};

std::unordered_map<GridCell, float> sparseCostmap;
```

#### C++23 Flat Containers

`std::flat_map` and `std::flat_set` store keys (and values) in contiguous sorted sequences. Lookup is O(log n) with good cache behavior, and insertion is O(n). They suit read-mostly tables built once and queried often. Standard library availability varies by toolchain [Unverified for specific versions].

#### Choosing an Associative Container

| Need | Choice |
| --- | --- |
| Key-ordered iteration or range queries | `map` / `set` |
| Fast average lookup, no ordering | `unordered_map` / `unordered_set` |
| Small, read-mostly, cache-friendly | Sorted `vector` with `std::lower_bound`, or `flat_map` |
| Stable references under insertion | `map` or `unordered_map` (references remain valid) |
| Duplicate keys | `multimap` / `multiset` / `unordered_multimap` |

For small collections (roughly dozens of elements), a linear search over a `vector` often beats node-based containers because of cache locality [Inference: crossover depends on element size and hardware, so benchmark].

### Container Adaptors

```cpp
#include <queue>
#include <stack>
#include <vector>
#include <functional>

struct Task { int priority; int id; };
struct Lower {
    bool operator()(const Task& a, const Task& b) const { return a.priority < b.priority; }
};

int main() {
    std::queue<int> commands;                       // FIFO, default backing deque
    commands.push(1);
    commands.push(2);
    commands.pop();

    std::stack<int> undo;                            // LIFO
    undo.push(10);

    std::priority_queue<Task, std::vector<Task>, Lower> scheduler;   // max-heap by priority
    scheduler.push({5, 1});
    scheduler.push({9, 2});
    int top = scheduler.top().id;                    // 2
    (void)top;

    // Dijkstra-style min-heap of (cost, node)
    using Item = std::pair<double, int>;
    std::priority_queue<Item, std::vector<Item>, std::greater<>> open;
    open.emplace(0.0, 0);
}
```

Adaptors expose a restricted interface over an underlying container. `std::priority_queue` provides O(log n) push and pop and O(1) top. It does not support iteration or removal of arbitrary elements, so path planners that need a "decrease-key" typically push duplicates and skip stale entries, or use a custom heap.

C++23 adds `std::stack` and `std::queue` constructors taking iterator pairs and range-based constructors, and `std::priority_queue::push_range` [Unverified for specific versions].

### Non-Owning Views

| Type | Standard | Purpose |
| --- | --- | --- |
| `std::span<T, N>` | C++20 | View over contiguous elements (arrays, vectors, buffers) |
| `std::string_view` | C++17 | View over character data |
| `std::mdspan` | C++23 | Multidimensional view (images, grids, matrices) |
| `std::ranges::view` types | C++20 | Lazy composable views |

```cpp
#include <span>
#include <vector>
#include <numeric>

double meanRange(std::span<const double> ranges) {
    if (ranges.empty()) return 0.0;
    return std::accumulate(ranges.begin(), ranges.end(), 0.0) / static_cast<double>(ranges.size());
}

int main() {
    std::vector<double> scan(360, 1.0);
    double all   = meanRange(scan);                        // whole vector
    double front = meanRange(std::span{scan}.first(30));   // subrange, no copy
    (void)all; (void)front;
}
```

Views do not own data. A view over a vector is invalidated when the vector reallocates or is destroyed.

### Iterators

#### Categories

| Category | Capabilities | Example containers |
| --- | --- | --- |
| Input | Single-pass read | `istream_iterator` |
| Forward | Multi-pass read/write | `forward_list`, `unordered_*` |
| Bidirectional | Plus decrement | `list`, `map`, `set` |
| Random access | Plus `+n`, `-n`, `[]`, comparison | `vector`, `deque`, `array` |
| Contiguous (C++20) | Random access with contiguous memory | `vector`, `array`, `string`, `span` |

Algorithms declare the minimum category they need. `std::sort` requires random access iterators, so it does not work on `std::list` (use `list::sort`). C++20 encodes these categories as concepts (`std::forward_iterator`, `std::random_access_iterator`, and so on).

#### Invalidation Rules (Summary)

| Container | Insert | Erase |
| --- | --- | --- |
| `vector` | All invalidated if reallocation, else at/after the point | At/after the point |
| `deque` | All iterators invalidated on middle insert or, for end insert, iterators (references remain valid) | Erased element; all if middle erase |
| `list` / `forward_list` | None | Only erased element |
| `map` / `set` | None | Only erased element |
| `unordered_*` | All iterators if rehash, references remain valid | Only erased element |

Always consult the standard or cppreference for the precise rules before storing iterators across modifications.

#### Iterator Adaptors

`std::back_inserter`, `std::front_inserter`, `std::inserter`, `std::reverse_iterator`, `std::move_iterator`, `std::istream_iterator`, and `std::ostream_iterator` adapt existing iterators or containers to algorithm interfaces.

### Algorithms

#### Algorithm Families (`<algorithm>`, `<numeric>`)

| Family | Algorithms |
| --- | --- |
| Non-modifying | `find`, `find_if`, `count`, `count_if`, `any_of`, `all_of`, `none_of`, `equal`, `mismatch`, `search`, `adjacent_find`, `for_each` |
| Modifying | `copy`, `copy_if`, `move`, `transform`, `fill`, `generate`, `replace`, `remove`, `remove_if`, `unique`, `reverse`, `rotate`, `shuffle` |
| Sorting and order | `sort`, `stable_sort`, `partial_sort`, `nth_element`, `is_sorted`, `partition`, `stable_partition` |
| Binary search (sorted ranges) | `lower_bound`, `upper_bound`, `equal_range`, `binary_search` |
| Set operations (sorted ranges) | `merge`, `inplace_merge`, `set_union`, `set_intersection`, `set_difference` |
| Heap | `make_heap`, `push_heap`, `pop_heap`, `sort_heap` |
| Min/max | `min`, `max`, `minmax`, `min_element`, `max_element`, `clamp` |
| Numeric | `accumulate`, `reduce`, `transform_reduce`, `inner_product`, `partial_sum`, `inclusive_scan`, `exclusive_scan`, `iota`, `adjacent_difference` |

#### The Erase-Remove Idiom

`std::remove` and `std::remove_if` do not shrink the container. They shift kept elements forward and return the new logical end.

```cpp
#include <algorithm>
#include <vector>

std::vector<double> scan{0.0, 3.2, 0.0, 4.1, 12.5};

// Pre-C++20
scan.erase(std::remove_if(scan.begin(), scan.end(),
                          [](double r) { return r <= 0.05 || r >= 10.0; }),
           scan.end());

// C++20
std::erase_if(scan, [](double r) { return r <= 0.05 || r >= 10.0; });
```

After either form, `scan` contains `{3.2, 4.1}`. For `std::list`, prefer the member `remove_if`, and C++20's `std::erase_if` works on associative containers too.

#### Sorting and Searching

```cpp
#include <algorithm>
#include <vector>
#include <iostream>

struct Detection { double stamp; double score; int id; };

int main() {
    std::vector<Detection> dets{{0.3, 0.9, 1}, {0.1, 0.4, 2}, {0.2, 0.7, 3}};

    std::sort(dets.begin(), dets.end(),
              [](const Detection& a, const Detection& b) { return a.stamp < b.stamp; });

    auto it = std::lower_bound(dets.begin(), dets.end(), 0.15,
              [](const Detection& d, double t) { return d.stamp < t; });
    if (it != dets.end()) std::cout << "id " << it->id << '\n';   // id 3

    // Top-3 by score without sorting everything
    std::nth_element(dets.begin(), dets.begin() + 1, dets.end(),
              [](const Detection& a, const Detection& b) { return a.score > b.score; });
}
```

**Output**



```
id 3
```

**Key Points**

- The comparator must define a **strict weak ordering**. Using `<=` instead of `<` is undefined behavior and can crash `std::sort`.
- `std::sort` is not stable. Use `std::stable_sort` when equal elements must keep relative order.
- `nth_element` is O(n) on average, which suits median filters and top-k selection.
- Binary search algorithms require a range sorted with the same ordering.

#### Median Filter Example

```cpp
#include <algorithm>
#include <array>
#include <cstddef>

template <std::size_t N>
double medianOf(std::array<double, N> window) {          // copy: nth_element reorders
    static_assert(N % 2 == 1, "window size must be odd");
    auto mid = window.begin() + N / 2;
    std::nth_element(window.begin(), mid, window.end());
    return *mid;
}
```

The array copy stays on the stack, so the filter performs no heap allocation, which suits control loops.

#### Numeric Algorithms

```cpp
#include <numeric>
#include <vector>
#include <iostream>

int main() {
    std::vector<double> v{1.0, 2.0, 3.0, 4.0};

    double sum   = std::accumulate(v.begin(), v.end(), 0.0);
    double dot   = std::inner_product(v.begin(), v.end(), v.begin(), 0.0);
    std::vector<double> prefix(v.size());
    std::partial_sum(v.begin(), v.end(), prefix.begin());

    std::vector<int> ids(5);
    std::iota(ids.begin(), ids.end(), 100);               // 100..104

    std::cout << sum << " " << dot << " " << prefix.back() << '\n';
}
```

**Output**



```
10 30 10
```

`std::accumulate` uses the type of its initial value: `accumulate(v.begin(), v.end(), 0)` on doubles accumulates as `int` and truncates. Pass `0.0`. Sequential `accumulate` is strictly ordered, while `std::reduce` (C++17) permits reordering and requires associativity and commutativity, so floating-point results can differ slightly because addition is not exactly associative.

The sample mean and variance of readings $x_1,\dots,x_n$ are:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i, \qquad s^2 = \frac{1}{n-1}\sum_{i=1}^{n}(x_i-\bar{x})^2$$

```cpp
#include <cmath>
#include <numeric>
#include <vector>

struct Stats { double mean, variance; };

Stats computeStats(const std::vector<double>& x) {
    const double n = static_cast<double>(x.size());
    const double mean = std::accumulate(x.begin(), x.end(), 0.0) / n;
    const double ss = std::transform_reduce(x.begin(), x.end(), 0.0, std::plus<>{},
                          [mean](double v) { return (v - mean) * (v - mean); });
    return {mean, ss / (n - 1.0)};                       // requires n > 1
}
```

The two-pass form is simple and numerically better behaved than the naive sum-of-squares formula. For streaming data, Welford's online algorithm avoids storing samples.

### Ranges (C++20) and Views

Range algorithms take a whole container and support projections and sentinel types. Views are lazy, composable, non-owning adaptors.

```cpp
#include <algorithm>
#include <ranges>
#include <vector>
#include <iostream>

namespace rv = std::views;

struct Pose { double x, y; double stamp; };

int main() {
    std::vector<double> scan{0.02, 1.5, 3.0, 12.0, 4.4};

    auto valid = scan
| rv::filter([](double r) { return r > 0.05 && r < 10.0; })
| rv::transform([](double r) { return r * 100.0; });   // metres to cm, lazily

    for (double cm : valid) std::cout << cm << ' ';
    std::cout << '\n';

    std::vector<Pose> poses{{1, 2, 0.3}, {0, 0, 0.1}, {3, 1, 0.2}};
    std::ranges::sort(poses, {}, &Pose::stamp);                // projection

    auto firstTwo = poses | rv::take(2);
    (void)firstTwo;
}
```

**Output**



```
150 300 440
```

**Key Points**

- Views compute elements on access, so an expensive transform is re-evaluated each time you iterate. Materialize into a container when you iterate repeatedly (`std::ranges::to<std::vector>` in C++23).
- Some views cache internally (`filter` caches its `begin()`), so iterating a `filter_view` is not `const`-safe in general, and sharing across threads requires care.
- A view over a temporary container dangles.
- C++23 adds `views::zip`, `enumerate`, `chunk`, `slide`, `stride`, `join_with`, `cartesian_product`, and `ranges::to`. Availability varies by standard library version [Unverified for specific versions].

### Parallel and Vectorized Algorithms

C++17 added execution policies (`std::execution::seq`, `par`, `par_unseq`) for many algorithms.

```cpp
#include <algorithm>
#include <execution>
#include <vector>

void scale(std::vector<float>& pts, float k) {
    std::transform(std::execution::par_unseq, pts.begin(), pts.end(), pts.begin(),
                   [k](float v) { return v * k; });
}
```

Availability and backend requirements differ across implementations (some require linking a threading library such as TBB), and a policy is a permission rather than a guarantee of parallelism [Unverified per toolchain]. Parallel algorithms are unsuitable for hard real-time threads because thread scheduling adds nondeterminism. With `par` and `par_unseq`, element access functions must not throw (an exception calls `std::terminate`) and must not introduce data races.

### Memory and Real-Time Considerations

- **Reserve and reuse.** Call `reserve` at initialization and `clear` in loops. `clear()` destroys elements but keeps capacity for `vector`, `string`, `deque` (implementation-dependent for `deque`), and keeps buckets for `unordered_*`.
- **Avoid allocation in control loops.** Node-based containers (`map`, `list`, `unordered_map`) allocate per element. `push_back` beyond capacity allocates and copies or moves elements.
- **Polymorphic allocators (C++17).** `std::pmr` containers draw from a memory resource such as a preallocated arena:

```cpp
#include <array>
#include <memory_resource>
#include <vector>

int main() {
    std::array<std::byte, 16 * 1024> arena;
    std::pmr::monotonic_buffer_resource pool{arena.data(), arena.size(),
                                             std::pmr::null_memory_resource()};  // throws bad_alloc if exhausted
    std::pmr::vector<double> samples{&pool};
    samples.reserve(512);
    for (int i = 0; i < 512; ++i) samples.push_back(i * 0.1);
}   // arena memory released all at once
```

A `monotonic_buffer_resource` never frees individual allocations, so it suits per-cycle or per-frame scratch data that is discarded together.

- **Fixed-capacity containers.** The standard library has none until `std::inplace_vector` (C++26, not part of C++23). Until then, use `std::array` with a size counter, or a third-party library such as Boost.Container `static_vector` or ETL [Unverified: verify current library APIs].
- **Move semantics.** Storing move-only or heavy elements in `vector` benefits from `noexcept` move constructors. Otherwise reallocation may copy.
- **Exceptions.** Container operations can throw `std::bad_alloc`. In builds with `-fno-exceptions`, allocation failure typically terminates, so preallocate and size checks up front.
- **Cache behavior.** Prefer struct-of-arrays layouts over array-of-structs when a hot loop touches only one field per element, since it improves cache use and vectorization [Inference: benefit depends on access pattern].

### Concurrency and Containers

Standard containers provide no internal synchronization.

| Guarantee | Meaning |
| --- | --- |
| Concurrent reads (const access) | Safe |
| One writer with any other access | Data race, requires external synchronization |
| Different elements written by different threads (for non-`vector<bool>` sequence containers) | Safe, provided the container structure is not modified |

Patterns for robotics pipelines:

- Protect a shared container with a `std::mutex`, and keep critical sections short.
- Publish immutable snapshots as `std::shared_ptr<const std::vector<T>>` and replace the pointer under a lock.
- Use a single-producer single-consumer ring buffer (lock-free) between a real-time thread and a logging thread. The standard library does not provide one, so use a vetted third-party or custom implementation with `std::atomic` and correct memory ordering.
- Double-buffer sensor data: write into one buffer while readers use the other, and swap under synchronization.

### Bounded Ring Buffer Example

A fixed-capacity, single-threaded ring buffer with no allocation after construction:

```cpp
#include <array>
#include <cstddef>
#include <optional>

template <typename T, std::size_t N>
class RingBuffer {
    static_assert(N > 0);
    std::array<T, N> buf_{};
    std::size_t head_ = 0;      // next write
    std::size_t count_ = 0;
public:
    void push(const T& v) {                     // overwrites the oldest when full
        buf_[head_] = v;
        head_ = (head_ + 1) % N;
        if (count_ < N) ++count_;
    }
    std::optional<T> latest() const {
        if (count_ == 0) return std::nullopt;
        return buf_[(head_ + N - 1) % N];
    }
    std::size_t size() const noexcept { return count_; }
    static constexpr std::size_t capacity() noexcept { return N; }
};
```

This version is not thread-safe. Cross-thread use requires atomics with appropriate ordering or a lock, and both need careful design.

### Choosing a Container for Robotics Data

| Data | Recommended container | Rationale |
| --- | --- | --- |
| Joint vector with fixed DOF | `std::array<double, N>` | Stack, no allocation, size checked at compile time |
| LiDAR scan (per frame) | `std::vector<float>` with `reserve` | Contiguous, reusable, works with `span` |
| Trajectory waypoints | `std::vector<Waypoint>` | Sequential traversal, cache-friendly |
| Timestamped sensor history with lookup by time | `std::map<Time, T>` or sorted `vector` + `lower_bound` | Range queries, interpolation between samples |
| Parameter server | `std::unordered_map<std::string, V>` with transparent hashing | Fast key lookup |
| Sparse occupancy or cost map | `std::unordered_map<GridCell, float>` | Only occupied cells stored |
| Dense occupancy grid | `std::vector<uint8_t>` with `mdspan` (C++23) or index math | Contiguous 2D layout |
| Message queue between threads | `std::queue` + mutex/condvar, or lock-free SPSC ring | Ownership transfer |
| Planner open set | `std::priority_queue` | O(log n) extraction of the best node |
| Command buffer consumed from the front | `std::deque` or ring buffer | O(1) at both ends |

### Common Pitfalls

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Storing iterators, pointers, or references across `push_back` | Dangling after reallocation | Use indices, `reserve`, or stable containers |
| Using `operator[]` on `map`/`unordered_map` for lookup | Silent insertion | `find`, `at`, `contains`, `try_emplace` |
| Comparator not a strict weak ordering (`<=`, NaN keys) | Undefined behavior in sort or map | Use `<`, handle NaN explicitly |
| `erase` inside a range-for loop | Iterator invalidation | Erase-remove idiom, `std::erase_if`, or `it = c.erase(it)` |
| `remove`/`remove_if` without `erase` | Container size unchanged | Combine with `erase`, or use `std::erase_if` (C++20) |
| `std::accumulate` with integer init on doubles | Truncation | Use `0.0` |
| Using `std::list` by default | Poor cache performance | Prefer `vector` |
| `std::vector<bool>` proxy references | Surprising types with `auto&` | Use `vector<char>` or `bitset` |
| Sorting with a non-const or stateful comparator | Inconsistent results | Keep comparators pure |
| Views over temporaries or reallocated storage | Dangling | Materialize, or keep the owner alive |
| Assuming iteration order of `unordered_*` | Non-deterministic behavior across runs and platforms | Use ordered containers when order matters |
| Equality on floating-point keys | Missed lookups | Quantize to integer keys or use tolerance-based lookup |
| Concurrent modification without synchronization | Data races | Mutex, atomics, or immutable snapshots |
| Allocation inside a real-time loop | Latency spikes | Preallocate, `pmr`, fixed-capacity storage |

### Verification and Profiling

| Tool | Use |
| --- | --- |
| AddressSanitizer (`-fsanitize=address`) | Use-after-free after iterator invalidation |
| Debug iterator checks (`-D_GLIBCXX_DEBUG`, `_ITERATOR_DEBUG_LEVEL`) | Detect invalid iterators and out-of-range access, at a performance cost |
| Hardened library modes (for example, `_GLIBCXX_ASSERTIONS`, libc++ hardening modes) | Bounds checks on `operator[]` and similar, with lower overhead than full debug mode [Unverified for specific versions] |
| ThreadSanitizer (`-fsanitize=thread`) | Data races on shared containers |
| Google Benchmark, `perf`, `valgrind --tool=callgrind` | Measure the actual cost of container choices |
| `clang-tidy` (`performance-*`, `modernize-loop-convert`, `bugprone-*`) | Unnecessary copies, missed `reserve`, misuse of algorithms |

### Best Practices Checklist

1. Default to `std::vector`, and use `std::array` when the size is fixed at compile time.
2. Call `reserve` when the size is known or bounded, and reuse containers with `clear()` in loops.
3. Prefer algorithms and ranges over hand-written loops for clarity and intent.
4. Pass containers by `const&`, and pass contiguous data to functions as `std::span`.
5. Use `emplace_back` and `try_emplace` to avoid temporary objects, and `std::move` when transferring ownership.
6. Use the erase-remove idiom or `std::erase_if`, never `remove` alone.
7. Ensure comparators are strict weak orderings and free of side effects.
8. Use transparent comparators and heterogeneous lookup to avoid temporary key construction.
9. Use `find`, `contains`, `at`, or `try_emplace` instead of `operator[]` when you do not intend to insert.
10. Keep allocation, node-based containers, and unbounded growth out of hard real-time paths.
11. Protect shared containers with synchronization, or share immutable snapshots.
12. Profile and sanitize with the real data sizes and target hardware before changing container choices.

### Conclusion

The standard library's containers, iterators, and algorithms give robotics code a consistent, efficient vocabulary for storing and processing sensor data, plans, and state. Contiguous containers (`array`, `vector`) with algorithms and views cover most needs, ordered and hashed associative containers handle lookup by time or key, and adaptors provide queue and priority semantics for pipelines and planners. The main engineering concerns are iterator invalidation, comparator correctness, and allocation behavior in latency-sensitive loops, all of which can be addressed through preallocation, `pmr` arenas, fixed-capacity structures, and disciplined use of ranges and views.

**Related Topics**

- Ranges pipelines and custom range adaptors
- `std::pmr` memory resources and arena allocation
- Fixed-capacity containers (`std::inplace_vector` in C++26, Boost.Container `static_vector`, ETL)
- Lock-free SPSC and MPMC queues
- Custom allocators and allocator-aware containers
- `std::mdspan` and multidimensional data layouts
- Struct-of-arrays versus array-of-structs data layout
- Parallel algorithms and execution policies
- Spatial data structures (k-d trees, octrees, voxel hashing) built on standard containers
- Hashing strategies for custom key types
- Benchmarking containers with Google Benchmark
- Debug and hardened standard library modes