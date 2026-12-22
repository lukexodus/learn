## Python Bindings with pybind11 and nanobind


### Overview

A **binding layer** exposes C++ classes and functions to Python so that performance-critical robotics code (kinematics, control loops, state estimation, perception kernels) stays in C++ while orchestration, experimentation, and tooling live in Python.

**pybind11** is the long-established header-only library for this. **nanobind** is its successor by the same original author (Wenzel Jakob). It targets the same problem with a smaller, faster runtime, requires C++17, and drops some legacy features.

**Key Points**

- Both libraries use C++ templates and compile-time introspection to generate CPython extension modules. No separate IDL or code generator is needed.
- Bindings sit at a language boundary, so the main design goals are: few crossings, no unnecessary copies, correct object lifetimes, and correct GIL handling.
- The **GIL** (Global Interpreter Lock) is the CPython mutex that must be held whenever Python objects are touched. C++ threads that call into Python must acquire it, and long-running C++ calls should release it.
- The **buffer protocol** and **DLPack** are the standard mechanisms for sharing array memory between C++ and NumPy or other frameworks without copying.

### Architecture

```mermaid
flowchart LR
    PY[Python Application / ROS 2 node / Notebook] --> EXT[Extension Module .so / .pyd]
    EXT --> GLUE[Binding Glue: pybind11 or nanobind]
    GLUE --> CORE[C++ Core Library: kinematics, control, planning]
    CORE --> EIGEN[Eigen / std containers]
    GLUE -. zero-copy .-> NP[NumPy ndarray]
    CORE --> RT[Real-time threads / drivers]
    RT -. callbacks, needs GIL .-> PY
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="monospace" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold">Binding Layering (svg_diagram)</text>
<rect x="180" y="40" width="280" height="44" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="320" y="67" text-anchor="middle">Python: scripts, notebooks, tests</text>
<rect x="180" y="104" width="280" height="44" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="320" y="131" text-anchor="middle">Extension module (.so / .pyd)</text>
<rect x="180" y="168" width="280" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="320" y="195" text-anchor="middle">pybind11 / nanobind glue</text>
<rect x="180" y="232" width="280" height="44" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="320" y="259" text-anchor="middle">C++ core (Eigen, control, planning)</text>
<line x1="320" y1="84" x2="320" y2="104" stroke="#111" marker-end="url(#a)" />
<line x1="320" y1="148" x2="320" y2="168" stroke="#111" />
<line x1="320" y1="212" x2="320" y2="232" stroke="#111" />
<rect x="490" y="150" width="140" height="60" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="560" y="175" text-anchor="middle">NumPy buffer</text>
<text x="560" y="193" text-anchor="middle">(zero-copy)</text>
<line x1="460" y1="190" x2="490" y2="180" stroke="#111" stroke-dasharray="4" />
</svg>

### pybind11 vs nanobind

| Aspect | pybind11 | nanobind |
| --- | --- | --- |
| Header model | Header-only, heavy template use | Small headers plus a compiled support library (`libnanobind`), linked statically or shared |
| Minimum C++ | C++11 (C++17 recommended) | C++17 |
| Binary size and compile time | Larger, slower | Smaller, faster (vendor-reported, roughly 2 to 3x on compile time and around 3x on size; results vary by project) |
| Call overhead | Higher per call | Lower per call [Inference: gains are most visible for tiny functions called in tight loops] |
| STL conversions | Enabled by including `pybind11/stl.h` | Per-type includes such as `nanobind/stl/vector.h` |
| NumPy / tensors | `py::array_t`, buffer protocol | `nb::ndarray` (supports NumPy, PyTorch, JAX, CuPy, TensorFlow via DLPack and buffer protocol) |
| Eigen | `pybind11/eigen.h` | `nanobind/eigen/dense.h` |
| Property helpers | `def_readwrite`, `def_readonly`, `def_property` | `def_rw`, `def_ro`, `def_prop_rw`, `def_prop_ro` |
| Keyword literal | `"x"_a` in `py::literals` | `"x"_a` in `nb::literals` |
| Trampolines | `PYBIND11_OVERRIDE*` macros | `NB_TRAMPOLINE` plus `NB_OVERRIDE*` macros |
| Stable ABI | Not supported | Optional (`STABLE_ABI`, Python 3.12+) |
| Ownership defaults | `return_value_policy::automatic` | `nb::rv_policy::automatic`, stricter and more explicit |
| Python versions | Broad, including older releases | Newer minimum requirements (version-dependent; check the release notes) |

**Choosing between them**

- Choose **nanobind** for new projects, tensor-heavy interfaces, size-sensitive wheels, and when C++17 is available.
- Choose **pybind11** when you must support older toolchains or Python versions, when you rely on a large existing pybind11 ecosystem, or when a dependency exposes pybind11 types in its API.
- Both can coexist in a repository, but a single extension module should use only one of them.

### Project Setup

#### Layout

```plaintext
robotkit/
├── pyproject.toml
├── CMakeLists.txt
├── include/robotkit/robot_core.hpp
├── src/bindings_pb11.cpp
├── src/bindings_nb.cpp
├── python/robotkit/__init__.py
└── tests/test_bindings.py
```

#### pyproject.toml (scikit-build-core)

```toml
[build-system]
requires = ["scikit-build-core>=0.10", "nanobind>=2.0", "pybind11>=2.13"]
build-backend = "scikit_build_core.build"

[project]
name = "robotkit"
version = "0.1.0"
requires-python = ">=3.9"
dependencies = ["numpy"]

[tool.scikit-build]
minimum-version = "build-system.requires"
cmake.build-type = "Release"
wheel.packages = ["python/robotkit"]
# Optional, nanobind only: build one wheel for CPython 3.12+
# wheel.py-api = "cp312"
```

#### CMakeLists.txt

```cmake
cmake_minimum_required(VERSION 3.18)
project(robotkit LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_POSITION_INDEPENDENT_CODE ON)

find_package(Python 3.9 COMPONENTS Interpreter Development.Module REQUIRED)
find_package(Eigen3 REQUIRED NO_MODULE)

# ---- pybind11 variant ----
find_package(pybind11 CONFIG REQUIRED)
pybind11_add_module(_robotkit_pb11 src/bindings_pb11.cpp)
target_include_directories(_robotkit_pb11 PRIVATE include)
target_link_libraries(_robotkit_pb11 PRIVATE Eigen3::Eigen)
install(TARGETS _robotkit_pb11 LIBRARY DESTINATION robotkit)

# ---- nanobind variant ----
find_package(nanobind CONFIG REQUIRED)
nanobind_add_module(_robotkit_nb STABLE_ABI NB_STATIC src/bindings_nb.cpp)
target_include_directories(_robotkit_nb PRIVATE include)
target_link_libraries(_robotkit_nb PRIVATE Eigen3::Eigen)
install(TARGETS _robotkit_nb LIBRARY DESTINATION robotkit)
```

**Key Points**

- `STABLE_ABI` only takes effect when building against Python 3.12 or newer. Otherwise nanobind silently builds a version-specific module.
- `NB_STATIC` links the support library statically into the module. It is simplest for single-module projects. When shipping several nanobind modules that share types, use the shared variant so the type registry is common.
- The Python module name passed to `PYBIND11_MODULE` or `NB_MODULE` must match the CMake target name. A mismatch produces an `ImportError` about a missing `PyInit_*` symbol.

### Shared C++ Core

The examples below bind this core, which is written to be independent of any binding library.

```cpp
// include/robotkit/robot_core.hpp
#pragma once
#include <Eigen/Dense>
#include <atomic>
#include <chrono>
#include <cstddef>
#include <functional>
#include <memory>
#include <stdexcept>
#include <thread>

namespace robot {

struct JointState {
    Eigen::VectorXd q;   // joint positions [rad]
    Eigen::VectorXd dq;  // joint velocities [rad/s]
    double stamp{0.0};   // seconds
};

// Abstract control law: torque = f(state, target)
class Controller {
public:
    virtual ~Controller() = default;
    virtual Eigen::VectorXd compute(const JointState& s,
                                    const Eigen::VectorXd& target) = 0;
};

class PDController : public Controller {
public:
    PDController(double kp, double kd) : kp_(kp), kd_(kd) {
        if (kp < 0.0 || kd < 0.0) throw std::invalid_argument("gains must be >= 0");
    }
    Eigen::VectorXd compute(const JointState& s,
                            const Eigen::VectorXd& target) override {
        if (s.q.size() != target.size())
            throw std::invalid_argument("state/target size mismatch");
        return kp_ * (target - s.q) - kd_ * s.dq;
    }
    double kp() const { return kp_; }
    void set_kp(double v) { kp_ = v; }
private:
    double kp_, kd_;
};

// Planar 2-link arm forward kinematics
class Arm2Link {
public:
    Arm2Link(double l1, double l2) : l1_(l1), l2_(l2) {}
    Eigen::Vector2d fk(const Eigen::Vector2d& q) const {
        return {l1_ * std::cos(q[0]) + l2_ * std::cos(q[0] + q[1]),
                l1_ * std::sin(q[0]) + l2_ * std::sin(q[0] + q[1])};
    }
    double l1() const { return l1_; }
    double l2() const { return l2_; }
private:
    double l1_, l2_;
};

// Background periodic loop; invokes a callback at a fixed rate
class ControlLoop {
public:
    ~ControlLoop() { stop(); }
    void start(double hz, std::function<void(std::size_t)> on_tick) {
        if (running_.exchange(true)) throw std::runtime_error("already running");
        worker_ = std::thread([this, hz, cb = std::move(on_tick)] {
            const auto period = std::chrono::duration<double>(1.0 / hz);
            std::size_t tick = 0;
            while (running_) {
                cb(tick++);
                std::this_thread::sleep_for(period);
            }
        });
    }
    void stop() {
        running_ = false;
        if (worker_.joinable()) worker_.join();
    }
    bool running() const { return running_; }
private:
    std::atomic<bool> running_{false};
    std::thread worker_;
};

}  // namespace robot
```

### pybind11 Bindings

```cpp
// src/bindings_pb11.cpp
#include <pybind11/pybind11.h>
#include <pybind11/eigen.h>
#include <pybind11/numpy.h>
#include <pybind11/stl.h>
#include <pybind11/functional.h>
#include "robotkit/robot_core.hpp"

namespace py = pybind11;
using namespace pybind11::literals;

// Trampoline: lets Python subclasses override the C++ virtual method
class PyController : public robot::Controller {
public:
    using robot::Controller::Controller;
    Eigen::VectorXd compute(const robot::JointState& s,
                            const Eigen::VectorXd& target) override {
        PYBIND11_OVERRIDE_PURE(Eigen::VectorXd, robot::Controller, compute, s, target);
    }
};

// Zero-copy input, freshly allocated output
py::array_t<double> fk_batch(const robot::Arm2Link& arm,
                             py::array_t<double, py::array::c_style | py::array::forcecast> q) {
    if (q.ndim() != 2 || q.shape(1) != 2)
        throw py::value_error("q must have shape (N, 2)");
    const py::ssize_t n = q.shape(0);
    py::array_t<double> out({n, py::ssize_t(2)});
    auto in = q.unchecked<2>();
    auto o = out.mutable_unchecked<2>();
    {
        py::gil_scoped_release release;   // pure C++ loop, no Python objects touched
        for (py::ssize_t i = 0; i < n; ++i) {
            o(i, 0) = arm.l1() * std::cos(in(i, 0)) + arm.l2() * std::cos(in(i, 0) + in(i, 1));
            o(i, 1) = arm.l1() * std::sin(in(i, 0)) + arm.l2() * std::sin(in(i, 0) + in(i, 1));
        }
    }
    return out;
}

PYBIND11_MODULE(_robotkit_pb11, m) {
    m.doc() = "robotkit bindings (pybind11)";

    py::class_<robot::JointState>(m, "JointState")
        .def(py::init<>())
        .def_readwrite("q", &robot::JointState::q)
        .def_readwrite("dq", &robot::JointState::dq)
        .def_readwrite("stamp", &robot::JointState::stamp);

    py::class_<robot::Controller, PyController, std::shared_ptr<robot::Controller>>(m, "Controller")
        .def(py::init<>())
        .def("compute", &robot::Controller::compute, "state"_a, "target"_a);

    py::class_<robot::PDController, robot::Controller,
               std::shared_ptr<robot::PDController>>(m, "PDController")
        .def(py::init<double, double>(), "kp"_a, "kd"_a = 0.0)
        .def_property("kp", &robot::PDController::kp, &robot::PDController::set_kp);

    py::class_<robot::Arm2Link>(m, "Arm2Link")
        .def(py::init<double, double>(), "l1"_a, "l2"_a)
        .def("fk", &robot::Arm2Link::fk, "q"_a)
        .def("fk_batch", &fk_batch, "q"_a);

    py::class_<robot::ControlLoop>(m, "ControlLoop")
        .def(py::init<>())
        .def("start", &robot::ControlLoop::start, "hz"_a, "on_tick"_a)
        // stop() joins a thread that may be waiting for the GIL, so release it
        .def("stop", &robot::ControlLoop::stop, py::call_guard<py::gil_scoped_release>())
        .def_property_readonly("running", &robot::ControlLoop::running);
}
```

### nanobind Bindings

```cpp
// src/bindings_nb.cpp
#include <nanobind/nanobind.h>
#include <nanobind/eigen/dense.h>
#include <nanobind/ndarray.h>
#include <nanobind/trampoline.h>
#include <nanobind/stl/function.h>
#include <nanobind/stl/shared_ptr.h>
#include "robotkit/robot_core.hpp"

namespace nb = nanobind;
using namespace nb::literals;

struct PyController : robot::Controller {
    NB_TRAMPOLINE(robot::Controller, 1);   // 1 = number of virtual methods to override
    Eigen::VectorXd compute(const robot::JointState& s,
                            const Eigen::VectorXd& target) override {
        NB_OVERRIDE_PURE(compute, s, target);
    }
};

using Pts2 = nb::ndarray<const double, nb::shape<-1, 2>, nb::c_contig, nb::device::cpu>;
using Out2 = nb::ndarray<nb::numpy, double, nb::shape<-1, 2>>;

Out2 fk_batch(const robot::Arm2Link& arm, Pts2 q) {
    const size_t n = q.shape(0);
    double* out = new double[n * 2];
    // Capsule frees the buffer when the NumPy array is garbage collected
    nb::capsule owner(out, [](void* p) noexcept { delete[] static_cast<double*>(p); });
    const double* in = q.data();
    {
        nb::gil_scoped_release release;
        for (size_t i = 0; i < n; ++i) {
            const double a = in[2 * i], b = in[2 * i + 1];
            out[2 * i]     = arm.l1() * std::cos(a) + arm.l2() * std::cos(a + b);
            out[2 * i + 1] = arm.l1() * std::sin(a) + arm.l2() * std::sin(a + b);
        }
    }
    return Out2(out, {n, 2}, owner);
}

NB_MODULE(_robotkit_nb, m) {
    m.doc() = "robotkit bindings (nanobind)";

    nb::class_<robot::JointState>(m, "JointState")
        .def(nb::init<>())
        .def_rw("q", &robot::JointState::q)
        .def_rw("dq", &robot::JointState::dq)
        .def_rw("stamp", &robot::JointState::stamp);

    nb::class_<robot::Controller, PyController>(m, "Controller")
        .def(nb::init<>())
        .def("compute", &robot::Controller::compute, "state"_a, "target"_a);

    nb::class_<robot::PDController, robot::Controller>(m, "PDController")
        .def(nb::init<double, double>(), "kp"_a, "kd"_a = 0.0)
        .def_prop_rw("kp", &robot::PDController::kp, &robot::PDController::set_kp);

    nb::class_<robot::Arm2Link>(m, "Arm2Link")
        .def(nb::init<double, double>(), "l1"_a, "l2"_a)
        .def("fk", &robot::Arm2Link::fk, "q"_a)
        .def("fk_batch", &fk_batch, "q"_a);

    nb::class_<robot::ControlLoop>(m, "ControlLoop")
        .def(nb::init<>())
        .def("start", &robot::ControlLoop::start, "hz"_a, "on_tick"_a)
        .def("stop", &robot::ControlLoop::stop, nb::call_guard<nb::gil_scoped_release>())
        .def_prop_ro("running", &robot::ControlLoop::running);
}
```

**Key Points**

- The two binding files are structurally almost identical. The main mechanical differences are the module macro (`PYBIND11_MODULE` vs `NB_MODULE`), property names (`def_readwrite` vs `def_rw`), per-type STL includes in nanobind, and the trampoline declaration.
- nanobind's `ndarray` template parameters (dtype, shape, contiguity, device) are validated at call time. A `float32` array passed to a `const double` parameter is rejected instead of silently converted, unless you use a permissive signature. pybind11's `forcecast` flag converts implicitly and therefore may copy.
- The `NB_TRAMPOLINE` count argument must equal the number of virtual methods you intend to override. Too small a count causes undefined behavior [Inference: typically manifesting as a crash or a missed override].

### Using the Bindings from Python

```python
import numpy as np
from robotkit import _robotkit_nb as rk  # or _robotkit_pb11

arm = rk.Arm2Link(0.5, 0.3)
print(arm.fk(np.array([0.0, 0.0])))

q = np.random.uniform(-np.pi, np.pi, size=(1_000_000, 2))
xy = arm.fk_batch(q)          # one boundary crossing for one million poses
print(xy.shape, xy.dtype)

# Python subclass of a C++ virtual class
class GravityComp(rk.Controller):
    def compute(self, state, target):
        return 2.0 * (target - state.q)

s = rk.JointState()
s.q = np.zeros(2); s.dq = np.zeros(2)
print(GravityComp().compute(s, np.array([0.1, -0.2])))
```

**Output**

```plaintext
[0.8 0. ]
(1000000, 2) float64
[ 0.2 -0.4]
```

### Type Conversion and Data Transfer

#### Conversion categories

- **Copy-converting types** such as `std::vector<double>`, `std::map`, `std::string`, and `std::optional`. The data is copied and converted on every call. This is convenient for small or infrequent data and costly for large arrays.
- **Wrapped types** such as bound classes. Python holds a handle to the C++ object, with no copy on transfer.
- **Buffer-based types** such as NumPy arrays and `Eigen::Ref`. Memory can be shared, so mutation and lifetime rules matter.
- **Opaque containers**. Both libraries let you bind a container as its own Python type (`PYBIND11_MAKE_OPAQUE` with `py::bind_vector`, or `nb::bind_vector`) so that it is shared rather than copied. The Python-side object then behaves like a list without conversion.

#### Strides and zero-copy addressing

An N-dimensional array is addressed by base pointer plus per-dimension strides $s_k$ (in bytes):

$$\text{addr}(i_0,\dots,i_{d-1}) = \text{base} + \sum_{k=0}^{d-1} i_k\, s_k$$

A C-contiguous array of shape $(N, 2)$ with `float64` elements has strides $s = (16, 8)$. A transposed view, or a slice such as `a[:, 0]`, has different strides. Requiring `c_contig` in a signature therefore forces a copy or rejection for such views, whereas a strided-aware interface such as `Eigen::Ref<..., Eigen::Stride<...>>` can accept them without copying.

#### Amortizing boundary cost

Let $c$ be the fixed per-call overhead, $N_{\text{calls}}$ the number of Python-to-C++ calls, and $W$ the useful C++ work. Total time is approximately:

$$T \approx N_{\text{calls}}\, c + W$$

Batching (one `fk_batch` call over $10^6$ poses rather than $10^6$ `fk` calls) reduces $N_{\text{calls}}$ and leaves $W$ unchanged. Per-call overhead is typically on the order of hundreds of nanoseconds to microseconds [Inference: it varies by library version, argument types, and hardware]. Benchmark on your own workload.

#### Eigen specifics

- `Eigen::VectorXd` and `Eigen::MatrixXd` parameters are copied from NumPy on entry. Returned Eigen values are moved into a new NumPy array where possible.
- `Eigen::Ref<const Eigen::VectorXd>` avoids copying when dtype and layout match. A non-const `Eigen::Ref<Eigen::VectorXd>` requires an exact match and raises `TypeError` otherwise, which is useful for in-place output arguments.
- Eigen defaults to column-major storage and NumPy to row-major. Specify `Eigen::RowMajor` in the type, or expect an implicit copy or a layout error.
- Fixed-size Eigen types with alignment requirements can hit alignment pitfalls inside containers or heap objects. Refer to Eigen's documentation on fixed-size vectorizable members.

### Ownership, Lifetime, and Return Policies

A **return value policy** tells the binding layer who owns a returned C++ object or reference.

| Policy (pybind11 / nanobind) | Meaning |
| --- | --- |
| `automatic` | Chooses `move` for rvalues and `copy` for lvalues, and `take_ownership` for pointers |
| `take_ownership` | Python takes ownership and deletes the object when it is collected |
| `copy` / `move` | Python receives its own copy or moved instance |
| `reference` | No copy and no ownership. C++ must keep the object alive |
| `reference_internal` | Reference tied to the lifetime of `self` (used for getters that return members) |

```cpp
// Getter returns a reference into the parent; keep the parent alive while the child is used
.def("state", &Robot::state, py::return_value_policy::reference_internal)

// The callee stores a raw pointer to 'ctrl'; keep it alive as long as 'self' lives
.def("set_controller", &Robot::set_controller, py::keep_alive<1, 2>())
```

The nanobind equivalents are `nb::rv_policy::reference_internal` and `nb::keep_alive<1, 2>()`. The template indices refer to argument positions: 0 is the return value, 1 is `self`, and 2 is the first explicit argument.

**Key Points**

- Prefer `std::shared_ptr` holders (pybind11: second template argument of `py::class_`; nanobind: include `nanobind/stl/shared_ptr.h`) when C++ and Python must share ownership, such as controllers registered into a long-lived executor.
- For `std::unique_ptr` transfer, pybind11 supports it as a parameter and return type with a default holder. Modern pybind11 releases add an opt-in `py::smart_holder` for more robust smart-pointer interop (version-dependent). nanobind supports `std::unique_ptr` via `nanobind/stl/unique_ptr.h` and provides intrusive reference counting for types that already carry a refcount.
- Dangling references are the most common source of crashes in binding code. A Python object can outlive the C++ object that a `reference` policy points into.

### Virtual Functions and Python Subclassing

A **trampoline class** derives from the C++ base class and overrides its virtual methods to look up and call a Python override, falling back to C++ if none exists. The examples above show the pattern for both libraries.

**Key Points**

- Every abstract or virtual method you want overridable needs a trampoline entry. Non-virtual methods cannot be overridden from Python in a way visible to C++ callers.
- A Python subclass must call the base `__init__` (implicitly via `super().__init__()` when it defines its own `__init__`). Skipping it leaves the C++ base uninitialized and typically triggers a runtime error.
- Every C++-to-Python virtual dispatch acquires the GIL and performs attribute lookup. For hard real-time loops (for example a 1 kHz torque loop), avoid dispatching to Python in the loop. Use Python only to configure C++ controllers.

### Threading and the GIL

```mermaid
sequenceDiagram
    participant Py as Python main thread
    participant Ext as Binding glue
    participant Cpp as C++ ControlLoop thread
    Py->>Ext: loop.start(100, on_tick)
    Ext->>Cpp: spawn thread (GIL released after return)
    loop every 10 ms
        Cpp->>Ext: on_tick(i)
        Ext->>Py: acquire GIL, run Python callable
        Py-->>Ext: return, release GIL
    end
    Py->>Ext: loop.stop() [GIL released via call_guard]
    Ext->>Cpp: running_=false, join()
    Cpp-->>Ext: thread exits
```

**Rules of thumb**

- **Release the GIL** (`py::gil_scoped_release` or `nb::gil_scoped_release`, or `call_guard` on a bound method) around long-running C++ code that does not touch Python objects.
- **Acquire the GIL** (`py::gil_scoped_acquire` or `nb::gil_scoped_acquire`) before touching any Python object from a C++-created thread. The `std::function` casters of both libraries wrap Python callables so that invoking them from another thread acquires the GIL (behavior may vary by version; verify for your release).
- **Avoid join-while-holding-GIL deadlocks.** If `stop()` joins a thread that is blocked waiting for the GIL to run a callback, and the caller still holds the GIL, the process deadlocks. Bind such methods with a release guard, as shown.
- **Never touch Python objects while the GIL is released.** For example, reading `py::array` metadata inside a released section is only safe after extracting raw pointers and sizes.
- **Interpreter shutdown.** Stop background threads that call into Python before the interpreter finalizes, for example with `atexit`, a context manager, or an explicit `close()` method.

```python
import atexit, threading
loop = rk.ControlLoop()
counter = 0
def tick(i):
    global counter
    counter = i

loop.start(100.0, tick)
atexit.register(loop.stop)
# ... run experiment ...
loop.stop()
```

### Exceptions

Standard C++ exceptions are translated automatically. Typical mappings are `std::invalid_argument` to `ValueError`, `std::out_of_range` to `IndexError`, and `std::runtime_error` to `RuntimeError`. Custom types can be registered:

```cpp
struct HardwareFault : std::runtime_error { using std::runtime_error::runtime_error; };

// pybind11
py::register_exception<HardwareFault>(m, "HardwareFault", PyExc_RuntimeError);

// nanobind
nb::exception<HardwareFault>(m, "HardwareFault", PyExc_RuntimeError);
```

Python exceptions raised inside a callback that C++ invokes propagate as `py::error_already_set` (pybind11) or `nb::python_error` (nanobind). C++ code that calls Python callbacks must be exception-safe, and exceptions escaping a `noexcept` function or a raw thread entry point call `std::terminate`.

### Enums, Operators, Properties, and Overloads

```cpp
enum class Mode { Idle, Position, Torque };

// nanobind
nb::enum_<Mode>(m, "Mode")
    .value("Idle", Mode::Idle)
    .value("Position", Mode::Position)
    .value("Torque", Mode::Torque);

// pybind11
py::enum_<Mode>(m, "Mode")
    .value("Idle", Mode::Idle)
    .value("Position", Mode::Position)
    .value("Torque", Mode::Torque);
```

- Operators: `#include <pybind11/operators.h>` or `<nanobind/operators.h>` and use `.def(py::self + py::self)` or `.def(nb::self + nb::self)`.
- Overloads: pybind11 uses `py::overload_cast<Args...>(&Class::method)`. nanobind uses `nb::overload_cast<Args...>(&Class::method)`. Overloads are tried in registration order, so register more specific signatures first.
- Docstrings and signatures: `.def("f", &f, "docstring", "arg"_a = 0.0)`. Default arguments are evaluated once at registration time, so avoid mutable defaults.

### Type Stubs and IDE Support

Generate `.pyi` stub files so that editors and type checkers understand the extension API.

- pybind11: third-party tools such as `pybind11-stubgen` generate stubs from the imported module.
- nanobind: ships a stub generator (`python -m nanobind.stubgen`) and the CMake helper `nanobind_add_stub` for build-time generation (version-dependent; consult the documentation for your release).
- Ship a `py.typed` marker and include the `.pyi` files in the wheel.

```cmake
nanobind_add_stub(
  _robotkit_nb_stub
  MODULE robotkit._robotkit_nb
  OUTPUT _robotkit_nb.pyi
  PYTHON_PATH $<TARGET_FILE_DIR:_robotkit_nb>
  DEPENDS _robotkit_nb)
```

### Testing

```python
# tests/test_bindings.py
import numpy as np
import pytest
from robotkit import _robotkit_nb as rk

def test_fk_matches_reference():
    arm = rk.Arm2Link(1.0, 1.0)
    q = np.array([[0.0, 0.0], [np.pi / 2, 0.0]])
    out = arm.fk_batch(q)
    np.testing.assert_allclose(out, [[2.0, 0.0], [0.0, 2.0]], atol=1e-12)

def test_size_mismatch_raises_value_error():
    ctrl = rk.PDController(10.0, 1.0)
    s = rk.JointState(); s.q = np.zeros(2); s.dq = np.zeros(2)
    with pytest.raises(ValueError):
        ctrl.compute(s, np.zeros(3))

def test_python_subclass_dispatch():
    class Zero(rk.Controller):
        def compute(self, state, target):
            return np.zeros_like(target)
    s = rk.JointState(); s.q = np.zeros(2); s.dq = np.zeros(2)
    assert np.all(Zero().compute(s, np.ones(2)) == 0)

def test_wrong_dtype_rejected():
    arm = rk.Arm2Link(1.0, 1.0)
    with pytest.raises(TypeError):
        arm.fk_batch(np.zeros((4, 2), dtype=np.float32))  # nanobind: strict dtype
```

**Key Points**

- The last test reflects nanobind's strict `ndarray` matching. With pybind11 and `forcecast`, the same input would be converted and would not raise.
- Run tests under AddressSanitizer or Valgrind in CI to catch lifetime bugs in `reference` policies. Use `PYTHONMALLOC=malloc` when checking with these tools.
- Add thread tests that call `stop()` from within the callback and from the main thread to guard against deadlocks.

### Packaging and Distribution

- Build wheels with `cibuildwheel` for Linux (manylinux), macOS, and Windows.
- For nanobind with `STABLE_ABI`, one `abi3` wheel per platform covers CPython 3.12 and newer, and separate wheels are still needed for older versions.
- Link Eigen as a header-only dependency. Avoid dynamic linking to system libraries that are not present in manylinux images, or use `auditwheel` to bundle them.
- For ROS 2 integration, build the extension as an `ament_cmake_python` target or a standalone wheel and ensure the Python interpreter and ABI match the ROS distribution's Python.

### Common Pitfalls

1. **Copies on hot paths.** Passing `std::vector<double>` or non-`Ref` Eigen types copies on every call. Use `Ref`, `ndarray`, or buffers.
2. **Dangling references.** `reference` policies and `keep_alive` mistakes cause use-after-free.
3. **GIL misuse.** Touching Python objects without the GIL, or holding it while joining a thread, causes crashes or deadlocks.
4. **Layout mismatch.** Column-major Eigen against row-major NumPy silently copies or transposes.
5. **ODR and ABI mismatches.** Mixing bindings compiled with different libstdc++ ABIs, or mixing pybind11 versions across modules that share types, can produce type-not-registered errors. pybind11 modules share types only when compiled with compatible internals versions.
6. **Blocking in callbacks.** A slow Python callback in a fixed-rate loop causes deadline misses. Keep the real-time path in C++.
7. **Header bloat.** Including `pybind11/stl.h` and `eigen.h` everywhere increases compile times. Isolate bindings in a few translation units.

**Conclusion**

pybind11 and nanobind share a similar programming model: declare classes, methods, and converters in a small binding translation unit, and keep the C++ core independent of Python. nanobind trades some legacy flexibility for smaller binaries, lower overhead, and stricter, more explicit tensor and ownership handling, so it suits most new robotics projects. pybind11 remains the safe choice for older toolchains and for ecosystems already built on it. In both cases the durable design rules are: cross the boundary rarely, share memory instead of copying it, make ownership explicit, and manage the GIL deliberately.

**Related Topics**

- Eigen memory layout, alignment, and `Eigen::Map` / `Eigen::Ref` semantics
- DLPack and the Python buffer protocol for interop with PyTorch, JAX, and CuPy
- Cython, CFFI, and ctypes as alternative binding approaches
- ROS 2 Python (`rclpy`) and `rclcpp` interoperability with custom extension modules
- `cibuildwheel` and `auditwheel` for cross-platform wheel distribution
- Real-time constraints: lock-free queues between C++ control threads and Python monitors
- Type stub generation and static typing for extension modules
- Pickling and serialization support (`py::pickle`, `__getstate__` / `__setstate__`) for bound classes
- Profiling boundary overhead (`perf`, `py-spy`, `pytest-benchmark`)
- Sanitizer-based testing (ASan, TSan) for extension modules