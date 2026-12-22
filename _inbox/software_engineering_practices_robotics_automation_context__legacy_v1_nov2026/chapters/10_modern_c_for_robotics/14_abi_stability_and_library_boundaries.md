## ABI Stability and Library Boundaries


### Overview

An **API** (Application Programming Interface) is the source-level contract of a library: names, signatures, and semantics that client source code compiles against. An **ABI** (Application Binary Interface) is the binary-level contract: how compiled code agrees on object layout, symbol names, calling conventions, and runtime behavior. Two pieces of compiled code can link and run correctly only if they agree on the ABI, even when the API is unchanged.

In robotics, ABI issues appear constantly. A perception plugin built by one team is loaded by a runtime built by another. A vendor ships a closed-source driver as a `.so`. A ROS 2 distribution pins compiler and standard library versions while a Python extension is built against a different toolchain. A hot-swappable controller plugin is rebuilt while the host executable is not. Any mismatch can produce crashes, silent data corruption, or link errors that are far harder to diagnose than compile errors.

**Key Points**

- The C++ standard does not define an ABI. ABIs are defined by platforms and vendors (for example the Itanium C++ ABI on Linux and macOS, and the Microsoft ABI on Windows), and behavior varies by compiler, standard library, and version.
- **Source compatibility** does not imply **binary compatibility**. Adding a private data member is source compatible but usually changes `sizeof` and breaks ABI.
- The safest boundary is a narrow, deliberately designed one: a C interface, or a small set of abstract classes with a frozen layout.
- ABI breakage often manifests as undefined behavior, not as a clean error message, so prevention through design and tooling matters more than debugging after the fact.

### What Makes Up the ABI

```mermaid
flowchart TD
    ABI[C++ ABI surface] --> SYM[Symbol naming: name mangling, namespaces, inline namespaces]
    ABI --> LAY[Type layout: sizeof, alignof, member offsets, padding, base class order]
    ABI --> VT[Virtual dispatch: vtable layout, RTTI, typeinfo identity]
    ABI --> CC[Calling convention: register use, stack, struct pass and return rules]
    ABI --> STDL[Standard library types: std::string, std::vector, std::function layouts]
    ABI --> EXC[Exception handling: unwinding tables, personality routines]
    ABI --> RT[Runtime: allocator, CRT instance, static initialization]
    ABI --> INL[Inline functions and templates instantiated in client code]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 250" width="640" height="250" font-family="monospace" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Library Boundary (svg_diagram)</text>
<rect x="20" y="40" width="240" height="180" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="62" text-anchor="middle">Host executable</text>
<text x="140" y="90" text-anchor="middle">built: GCC 13, libstdc++</text>
<text x="140" y="110" text-anchor="middle">own allocator, own RTTI</text>
<rect x="380" y="40" width="240" height="180" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="500" y="62" text-anchor="middle">Plugin / vendor .so</text>
<text x="500" y="90" text-anchor="middle">built: Clang 17, libc++</text>
<text x="500" y="110" text-anchor="middle">own allocator, own RTTI</text>
<rect x="265" y="100" width="110" height="60" fill="#fef3c7" stroke="#92400e" />
<text x="320" y="125" text-anchor="middle">Boundary</text>
<text x="320" y="143" text-anchor="middle">C ABI / PODs</text>
<line x1="260" y1="130" x2="265" y2="130" stroke="#111" />
<line x1="375" y1="130" x2="380" y2="130" stroke="#111" />
<text x="320" y="200" text-anchor="middle" fill="#991b1b">Only the boundary is shared</text>
</svg>

#### Name mangling

C++ encodes namespaces, parameter types, and qualifiers into symbol names so that overloads are distinct. The encoding differs between ABIs.

```plaintext
$ c++filt _ZN5robot13PDController7computeERKNS_10JointStateERKN5Eigen6MatrixIdLin1ELi1ELi0ELin1ELi1EEE
robot::PDController::compute(robot::JointState const&, Eigen::Matrix<double, -1, 1, 0, -1, 1> const&)
```

Changing a parameter type, a `const` qualifier, or a namespace changes the mangled name, so previously linked binaries fail with an undefined symbol.

#### Type layout

Layout covers `sizeof`, `alignof`, member order, padding, and base class subobject placement.

```cpp
struct SensorPacketV1 {
    std::uint32_t id;
    double        value;
};                                    // typically sizeof == 16 (4 padding bytes after id)

struct SensorPacketV2 {
    std::uint32_t id;
    std::uint32_t flags;              // new field consumes former padding on common ABIs
    double        value;
};                                    // still sizeof == 16, but member offsets changed
```

Even when `sizeof` is unchanged, moving `value` from offset 8 to offset 8 with new data placed before it is safe only by coincidence of padding. Adding a member before existing ones shifts offsets and breaks any binary that reads the old layout. Compilers may lay out non-standard-layout types differently, so only **standard-layout** types have a portable, predictable layout.

#### Virtual tables

Adding, removing, or reordering virtual functions changes the vtable. Clients compiled against the old header call through fixed slot indices, so a new virtual function inserted in the middle causes calls to land in the wrong function.

```cpp
class Driver {
public:
    virtual ~Driver() = default;
    virtual bool open() = 0;         // slot 2 (after destructor slots, layout is ABI specific)
    virtual bool close() = 0;        // slot 3
    // virtual void reset();         // inserting here would shift later slots: ABI break
    virtual int  read(void* buf, std::size_t n) = 0;
};
```

Safe pattern: append new virtual functions only at the end of the most derived interface, and only for classes clients do not derive from. If clients derive from the class, adding a virtual function can still break them.

#### Standard library types

`std::string`, `std::vector`, `std::list`, `std::function`, and similar types have implementation-defined layouts that can differ between standard library implementations and between versions of the same one.

The best-known case is libstdc++'s **dual ABI**. GCC 5 introduced a new `std::string` (with a small string optimization) and a new `std::list`, selected by the macro `_GLIBCXX_USE_CXX11_ABI`. Code compiled with different values of this macro cannot exchange these types.

```cpp
// Compiled with -D_GLIBCXX_USE_CXX11_ABI=0 in the plugin,
// and with the default (1) in the host:
extern "C++" void set_name(const std::string& s);   // link error or runtime corruption at the boundary
```

Typical symptoms are undefined references mentioning `std::__cxx11::basic_string` or, worse, silent misbehavior when the type crosses a boundary through a pointer or reference.

#### Exceptions and RTTI

- Exceptions thrown across a boundary require compatible unwinding tables and matching `typeinfo` identity. If a plugin throws a type defined in a header that both sides compile, the two copies of `typeinfo` must be merged by the dynamic linker. Behavior depends on symbol visibility and platform (for example, `RTLD_LOCAL` loading and `-fvisibility=hidden` can cause `catch` clauses to fail to match).
- `dynamic_cast` and `typeid` across shared-library boundaries can fail for the same reason.
- Exceptions must never propagate through a C interface. Catch and translate them to error codes at the boundary.

#### Memory ownership and the allocator

On Windows, each DLL linked against a separate CRT instance has its own heap. Allocating in one module and freeing in another is undefined behavior. Similar issues occur on Linux when two modules use different allocator interposition or when static linking embeds separate allocators. Follow the rule: **whoever allocates also deallocates**, or pass a deleter that belongs to the allocating module.

#### Inline functions, templates, and header-only code

Inline functions and templates are compiled into each client. If the library later changes their implementation or the layout of a type they touch, old clients still contain the old code. Mixing old client code and new library code yields inconsistent assumptions. ODR (One Definition Rule) violations arise when two definitions of the same entity differ between translation units, and are not required to be diagnosed.

### What Is and Is Not ABI Compatible

| Change | Typically ABI-breaking? | Notes |
| --- | --- | --- |
| Add a new free function | No | Old clients do not reference it |
| Add a non-virtual member function | No | Does not affect layout |
| Add a data member to a public class | Yes | Changes `sizeof` and possibly offsets |
| Reorder data members | Yes | Offsets change |
| Change a parameter or return type | Yes | Mangled name and calling convention change |
| Change a default argument | No at binary level | Default is baked into clients, so behavior silently diverges until recompiled |
| Add or reorder virtual functions | Yes | vtable layout changes |
| Add a new virtual function at the end (final leaf class, no external derivation) | Often no | Depends on whether clients derive or construct the class |
| Change an inline function body | Not a link error, but a semantic mismatch | Old clients keep old behavior |
| Change a `constexpr` value or `enum` underlying type | Yes or semantically divergent | Values are baked into clients |
| Add an enumerator | Usually no | Unless code depends on a count or switch exhaustiveness |
| Change compiler flags (`-fno-rtti`, `-fno-exceptions`, `-fpack-struct`, struct alignment options) | Yes | Layout and runtime assumptions change |
| Change the C++ standard version | Sometimes | Standard library types and `noexcept` in the type system (C++17) can change signatures |
| Change the standard library implementation or version | Often | Layouts and mangling differ |

Behavior varies by platform and compiler, so treat this table as a starting checklist and verify with tooling.

### Strategy 1: C ABI Boundary

The C ABI is the most stable and widely interoperable. It has no mangling, no exceptions, no overloads, and a straightforward layout for plain structs. Nearly every language (Python `ctypes`/`cffi`, Rust, Go, C#) can consume it.

```cpp
// robotkit_c.h : the stable public boundary
#ifndef ROBOTKIT_C_H
#define ROBOTKIT_C_H

#include <stddef.h>
#include <stdint.h>

#ifdef _WIN32
  #ifdef ROBOTKIT_BUILD
    #define RK_API __declspec(dllexport)
  #else
    #define RK_API __declspec(dllimport)
  #endif
#else
  #define RK_API __attribute__((visibility("default")))
#endif

#ifdef __cplusplus
extern "C" {
#endif

typedef struct rk_controller rk_controller;        // opaque handle

typedef enum { RK_OK = 0, RK_ERR_INVALID_ARG = 1, RK_ERR_INTERNAL = 2 } rk_status;

typedef struct {
    uint32_t struct_size;      // sizeof(rk_state) as seen by the caller: enables versioning
    uint32_t n_joints;
    const double* q;           // borrowed pointer, caller-owned
    const double* dq;
} rk_state;

RK_API uint32_t   rk_abi_version(void);
RK_API rk_status  rk_controller_create(double kp, double kd, rk_controller** out);
RK_API rk_status  rk_controller_compute(rk_controller* c, const rk_state* s,
                                        const double* target, double* tau_out, size_t n);
RK_API void       rk_controller_destroy(rk_controller* c);   // matching deallocation in the same module

#ifdef __cplusplus
}
#endif
#endif
```

```cpp
// robotkit_c.cpp : implementation is free to use any C++ internally
#include "robotkit_c.h"
#include "robot_core.hpp"
#include <exception>
#include <new>

struct rk_controller { robot::PDController impl; };

extern "C" rk_status rk_controller_create(double kp, double kd, rk_controller** out) {
    if (!out) return RK_ERR_INVALID_ARG;
    try {
        *out = new rk_controller{robot::PDController(kp, kd)};
        return RK_OK;
    } catch (const std::invalid_argument&) { return RK_ERR_INVALID_ARG; }
      catch (...)                          { return RK_ERR_INTERNAL; }   // never leak exceptions
}

extern "C" void rk_controller_destroy(rk_controller* c) { delete c; }
```

**Key Points**

- **Opaque handles** hide layout entirely, so the implementation can change without breaking clients.
- **`struct_size` as the first field** lets a newer library accept structs from older clients (read only the fields that fit within `struct_size`) and lets a client detect an older library. This pattern is used by many C APIs (Win32, Vulkan `sType` and `pNext` are related variations).
- **Fixed-width integers** (`uint32_t`) avoid dependence on `int` and `long` sizes, which differ between LP64 (Linux) and LLP64 (Windows).
- **Explicit padding and static assertions** on public structs prevent accidental layout drift: `static_assert(sizeof(rk_state) == 24, "ABI");` guarded by pointer-size conditions.
- Provide a matching **destroy** function for every **create** function.
- Catch all exceptions inside every exported function. An exception crossing an `extern "C"` boundary is undefined behavior or terminates, depending on platform and flags.

### Strategy 2: Abstract Interface (Pure Virtual) Boundary

A COM-like approach exposes pure abstract classes and factory functions. It preserves object-oriented design while keeping the layout stable, because clients only see a vtable pointer and never construct or size the object.

```cpp
// idriver.h : frozen interface
struct IDriver {
    virtual int  open() noexcept = 0;
    virtual int  read(void* buf, std::size_t n) noexcept = 0;
    virtual void close() noexcept = 0;
    virtual void release() noexcept = 0;         // replaces the virtual destructor across the boundary
protected:
    ~IDriver() = default;                        // prevents delete through the interface
};

extern "C" {
    using create_driver_fn = IDriver* (*)(const char* config);
    // Exported by each plugin:
    // IDriver* create_driver(const char* config);
}
```

**Rules for a stable abstract interface**

- Use only primitive types, pointers, and simple standard-layout structs in signatures. Avoid `std::string`, `std::vector`, `std::function`, and exceptions.
- Mark methods `noexcept` and return error codes.
- **Never reorder or remove virtual functions.** Add new capability with a **new interface** (`IDriver2 : IDriver`) or a query mechanism such as `query_interface(interface_id, void** out)`.
- Do not expose data members.
- Use a `release()` method so that deletion occurs in the module that allocated the object.
- Be aware that the vtable layout for multiple and virtual inheritance is more complicated and less uniform across compilers. Prefer single inheritance of interfaces.

```cpp
// Versioned extension without breaking existing implementers
struct IDriver2 : IDriver {
    virtual int set_rate_hz(double hz) noexcept = 0;   // appended in a new interface
};
```

Because both the host and the plugin must agree on the vtable layout of `IDriver`, they must be compiled by compilers that implement the same C++ ABI on the platform (for example both Itanium-ABI compilers on Linux). This is a weaker guarantee than the C ABI.

### Strategy 3: Pimpl Idiom

The **pointer to implementation** idiom hides data members behind an opaque pointer so that private changes do not alter `sizeof` or member offsets of the public class.

```cpp
// planner.h
class Planner {
public:
    Planner();
    ~Planner();
    Planner(Planner&&) noexcept;
    Planner& operator=(Planner&&) noexcept;
    bool plan(const double* start, const double* goal, std::size_t dof);
private:
    struct Impl;
    Impl* impl_;                        // the only data member: stable layout
};
```

```cpp
// planner.cpp
struct Planner::Impl {
    std::vector<double> scratch;
    // can change freely across releases
};
Planner::Planner() : impl_(new Impl) {}
Planner::~Planner() { delete impl_; }
```

Pimpl stabilizes layout and speeds up compilation, but the class still has mangled names, still depends on the C++ ABI, and still ties the client to the same standard library if its public signatures use standard types. It costs one heap allocation and one pointer indirection per object [Inference: usually negligible except on hot construction paths]. Use `std::unique_ptr<Impl>` with the destructor defined in the `.cpp` file, where `Impl` is complete.

### Strategy 4: Symbol Visibility and Version Scripts

Exporting only what you intend to support shrinks the ABI surface and prevents accidental dependence on internals.

```cmake
set(CMAKE_CXX_VISIBILITY_PRESET hidden)
set(CMAKE_VISIBILITY_INLINES_HIDDEN ON)

include(GenerateExportHeader)
add_library(robotkit SHARED src/robotkit.cpp)
generate_export_header(robotkit)                # creates robotkit_export.h with ROBOTKIT_EXPORT
set_target_properties(robotkit PROPERTIES
    VERSION 2.3.1
    SOVERSION 2)
```

```cpp
#include "robotkit_export.h"
class ROBOTKIT_EXPORT Planner { /* ... */ };    // explicitly exported
```

**Linux version scripts** attach version nodes to symbols so that a library can evolve while retaining old symbols.

```plaintext
# robotkit.map
ROBOTKIT_2.0 {
  global:
    rk_controller_create;
    rk_controller_destroy;
  local:
    *;
};

ROBOTKIT_2.1 {
  global:
    rk_controller_set_gain;
} ROBOTKIT_2.0;
```

```cmake
target_link_options(robotkit PRIVATE -Wl,--version-script=${CMAKE_SOURCE_DIR}/robotkit.map)
```

Symbol versioning lets you keep an old implementation of a function under an old version node while providing a new one as the default (using `.symver` directives, as glibc does). This is advanced and platform specific.

### Strategy 5: Inline Namespaces and Versioned Types

An **inline namespace** makes its members appear in the enclosing namespace while giving them distinct mangled names. Changing the inline namespace when a type's layout changes turns a silent ABI mismatch into a link-time error.

```cpp
namespace robotkit {
inline namespace v2 {             // bumped when ABI changes
    struct JointCommand {
        std::uint32_t joint;
        double        effort;
        double        velocity;   // added in v2
    };
    void send(const JointCommand&);
}
}
```

Libraries such as libc++ use `std::__1` for this purpose. Versioned namespaces provide detection, not compatibility: old binaries fail to link rather than misbehave.

### Strategy 6: Evolvable Data Structures and Serialization

When data crosses process, machine, or version boundaries, use a schema-based format rather than raw struct memory.

- **Serialization frameworks** such as Protocol Buffers, FlatBuffers, Cap'n Proto, and CDR (used by DDS in ROS 2) define wire formats with explicit evolution rules: new fields with new tags or offsets are ignored by old readers.
- **Fixed-layout, versioned headers** for shared memory or memory-mapped files:

```cpp
struct alignas(8) ShmHeader {
    std::uint32_t magic;          // 'RKIT'
    std::uint16_t version_major;  // break on major
    std::uint16_t version_minor;  // append-only on minor
    std::uint32_t header_size;
    std::uint32_t payload_size;
};
static_assert(std::is_standard_layout_v<ShmHeader>);
static_assert(std::is_trivially_copyable_v<ShmHeader>);
static_assert(sizeof(ShmHeader) == 16);
```

- Use `std::is_standard_layout_v` and `std::is_trivially_copyable_v` to guard structs that are copied as raw bytes (`memcpy`, shared memory, network).
- Specify **endianness** and use fixed-width types explicitly when data leaves the machine.

### Semantic Versioning and ABI

**Semantic versioning** (`MAJOR.MINOR.PATCH`) is most useful when its meaning for ABI is stated explicitly:

- Increase **PATCH** for changes that preserve both API and ABI.
- Increase **MINOR** for backward-compatible additions (new symbols) that keep ABI for existing symbols.
- Increase **MAJOR** for any ABI or API break.
- On ELF platforms, the shared object **SONAME** (`libfoo.so.2`) encodes the ABI major version so that the dynamic linker loads compatible libraries. Bump `SOVERSION` when ABI breaks.

```plaintext
$ readelf -d libro botkit.so | grep SONAME
 0x000000000000000e (SONAME)             Library soname: [librobotkit.so.2]
```

**ROS 2 context:** ROS distributions (for example Humble, Jazzy) freeze ABI within a released distribution for core packages, so packages released into a distribution are expected to keep ABI compatible for its lifetime, and breaking changes land in the next distribution (policy details and exceptions are documented by the ROS 2 project and may change between distributions).

### Dynamic Loading and Plugin Systems

Plugins are the most common ABI boundary in robotics (controllers, drivers, planners, `pluginlib` in ROS, `ros2_control` hardware interfaces).

```cpp
#include <dlfcn.h>
#include <cstdio>

IDriver* load_driver(const char* path, const char* config) {
    void* h = dlopen(path, RTLD_NOW | RTLD_LOCAL);      // resolve eagerly, keep symbols local
    if (!h) { std::fprintf(stderr, "%s\n", dlerror()); return nullptr; }

    using abi_fn = std::uint32_t (*)();
    auto abi = reinterpret_cast<abi_fn>(dlsym(h, "plugin_abi_version"));
    if (!abi || abi() != kHostAbiVersion) { dlclose(h); return nullptr; }   // handshake before use

    auto create = reinterpret_cast<create_driver_fn>(dlsym(h, "create_driver"));
    return create ? create(config) : nullptr;
}
```

**Key Points**

- Perform an **ABI version handshake** (exported version function or descriptor struct with `struct_size`) before using any other symbol.
- `RTLD_LOCAL` avoids leaking a plugin's symbols into the global namespace and prevents cross-plugin symbol interposition. `RTLD_GLOBAL` is sometimes required when plugins share RTTI or singletons and is a common source of subtle issues.
- Do not `dlclose` a library that still owns live objects, registered callbacks, running threads, or thread-local storage. Unloading code that is still referenced is undefined behavior.
- Static objects, function-local statics, and singletons can be duplicated when a header-defined singleton is instantiated in several shared objects loaded with `RTLD_LOCAL`. Hold shared state in the host and pass it explicitly.
- Build the host and plugins with the same compiler family, standard library, C++ standard, and relevant flags, or restrict the boundary to the C ABI.

### Toolchain Consistency Checklist

| Item | Why it matters | Where to check |
| --- | --- | --- |
| Compiler family and major version | ABI evolves with compiler releases; some compilers differ on layout details | `--version` |
| Standard library (libstdc++, libc++, MSVC STL) | Type layouts and symbol names differ | `ldd`, `readelf -d`, `otool -L` |
| `_GLIBCXX_USE_CXX11_ABI` | Selects the old or new `std::string` and `std::list` | Compile flags, `nm -C` output |
| C++ standard (`-std=`) | `noexcept` in function types (C++17), aligned `new`, and library changes | Compile flags |
| RTTI and exceptions (`-fno-rtti`, `-fno-exceptions`) | Affects `dynamic_cast`, `typeid`, and unwinding | Compile flags |
| Struct packing and alignment flags (`-fpack-struct`, `#pragma pack`, `-malign-double`) | Changes layout | Compile flags, headers |
| Windows CRT (`/MD`, `/MT`, `/MDd`) and iterator debug level | Separate heaps and incompatible STL debug layouts | Project settings |
| Architecture and data model (LP64, LLP64, 32 vs 64 bit) | `long` and pointer sizes | `uname -m`, compile flags |
| Sanitizers | ASan and TSan change runtime and sometimes layout assumptions | Compile flags |
| Position-independent code | Required for shared libraries on most Linux targets | `-fPIC` |

### Detecting ABI Breaks

```plaintext
$ abidiff libplanner_old.so libplanner_new.so            # libabigail: compares DWARF and ELF ABI
$ abidiff --headers-dir1 old/include --headers-dir2 new/include old.so new.so
$ abi-compliance-checker -lib planner -old old.xml -new new.xml
$ nm -D --defined-only libplanner.so | c++filt           # list exported symbols
$ readelf -d libplanner.so | grep -E 'SONAME|NEEDED'     # soname and dependencies
$ ldd ./host                                             # resolved shared libraries
$ objdump -p libplanner.so | grep -A8 "Version definitions"
```

- **libabigail** (`abidiff`, `abipkgdiff`) compares two builds and reports changed types, removed symbols, and layout differences. It requires debug information for full type analysis.
- Run ABI diff checks in **CI** against the previously released binary and fail the build on unreviewed changes.
- **Compile-time layout guards** catch accidental changes in reviewed public structs:

```cpp
static_assert(sizeof(rk_state) == (sizeof(void*) == 8 ? 24 : 16), "rk_state ABI changed");
static_assert(offsetof(rk_state, q) == 8, "rk_state::q offset changed");
static_assert(std::is_standard_layout_v<JointCommand>, "must stay standard layout");
```

- Test with **mixed builds**: build the host at release N and the plugin at release N+1 (and the reverse) as an automated test.

### Windows-Specific Considerations

- Use `__declspec(dllexport)` and `__declspec(dllimport)` via an export macro (shown above).
- Exporting a class that contains standard library members triggers warning C4251. Avoid members of standard types in exported classes, or use pimpl.
- The Microsoft C++ ABI is stable across recent Visual Studio versions (2015, 2017, 2019, 2022) for binaries built with the v14x toolset, which Microsoft documents as binary compatible; mixing Debug and Release runtimes and mixing `/MD` with `/MT` is still unsafe.
- Allocate and free across DLL boundaries only through the same CRT, or provide explicit free functions.
- Mingw and MSVC use different C++ ABIs and cannot exchange C++ types.

### Bindings and Language Boundaries

- **Python extension modules** (pybind11, nanobind) are compiled against a specific Python ABI. The **stable ABI** (`abi3`, Limited API) lets one binary work across multiple CPython versions, at some cost in features and speed. pybind11 modules that share types across modules require compatible pybind11 internals versions, while nanobind ties shared types to a matching ABI tag.
- **Rust FFI** should target `extern "C"` and use tools such as `cbindgen` and `bindgen`. Rust has no stable Rust ABI, so `#[repr(C)]` types and `extern "C"` functions are the boundary.
- **Wheels for Linux** should follow the `manylinux` policy, which fixes a baseline glibc and libstdc++ symbol version so wheels run across distributions. Use `auditwheel` to verify and repair.
- **ROS 2 message types** are generated per language from IDL. The typed C++ interface is not a stable binary boundary between different builds. The stable boundary is the serialized message on the wire.

### Worked Example: Evolving a Plugin Interface Safely

Requirement: a host loads controller plugins, and a newer plugin adds an anti-windup option. Older plugins must keep working with the new host, and the new plugin must degrade gracefully on the old host.

```cpp
// controller_api.h : shipped with the host SDK
#pragma once
#include <cstddef>
#include <cstdint>

extern "C" {

struct rk_plugin_info {
    std::uint32_t struct_size;       // sizeof(rk_plugin_info) from the plugin's compile
    std::uint32_t abi_major;         // must match the host exactly
    std::uint32_t abi_minor;         // plugin was built against this minor
    const char*   name;
};

struct rk_controller_v1 {
    std::uint32_t struct_size;
    void*         self;                                          // plugin-owned state
    int  (*compute)(void* self, const double* q, const double* dq,
                    const double* target, double* tau, std::size_t n);
    void (*destroy)(void* self);
    // ---- fields below are appended in minor versions; readable only if struct_size covers them
    int  (*set_anti_windup)(void* self, double limit);           // minor 1
};

int rk_plugin_query(rk_plugin_info* out);                        // exported by plugin
int rk_plugin_create(const char* config, rk_controller_v1* out); // exported by plugin
}
```

```cpp
// Host side
#include <cstddef>

constexpr std::uint32_t kHostMajor = 2, kHostMinor = 1;

bool accept(const rk_plugin_info& info) {
    if (info.struct_size < offsetof(rk_plugin_info, name) + sizeof(info.name)) return false;
    return info.abi_major == kHostMajor;           // minor may differ in either direction
}

bool try_set_anti_windup(const rk_controller_v1& c, double limit) {
    const std::size_t needed = offsetof(rk_controller_v1, set_anti_windup)
                             + sizeof(c.set_anti_windup);
    if (c.struct_size < needed || !c.set_anti_windup) return false;   // old plugin: feature absent
    return c.set_anti_windup(c.self, limit) == 0;
}
```

The host zero-initializes `rk_controller_v1` before calling `rk_plugin_create`, and the plugin fills in only the fields it knows, setting `struct_size` to its own view. This gives forward and backward compatibility without sharing any C++ types, and the plugin can be built with any compiler or language that supports the C ABI.

### Design Checklist

1. Decide the boundary type: in-process C++ (same toolchain guaranteed), C ABI (any toolchain), or wire format (any process or machine).
2. Minimize the exported surface and hide everything else (`-fvisibility=hidden`).
3. Keep standard library types, exceptions, and RTTI out of any boundary that spans toolchains.
4. Use opaque handles, `struct_size` fields, and explicit version handshakes.
5. Define ownership: the allocating module frees, exposed through create and destroy pairs.
6. Version the library (SONAME, symbol versions, inline namespaces) and document the compatibility policy.
7. Freeze toolchain and flags across all modules that share C++ types, and record them in CI.
8. Add `static_assert` guards on public struct layout and standard-layout status.
9. Run `abidiff` or equivalent in CI, and test old-host and new-plugin combinations.
10. Prefer serialization for anything that persists, travels, or crosses machines.

### Common Pitfalls

1. **Silent default argument drift.** Defaults are compiled into callers, so changing them in the library does not change old clients.
2. **Adding a member to a public class** in a minor release and assuming that it is compatible.
3. **Passing `std::string` or `std::vector` across a plugin boundary** built with a different standard library or a different `_GLIBCXX_USE_CXX11_ABI`.
4. **Throwing exceptions across shared-library or language boundaries.**
5. **Freeing memory in the wrong module**, especially on Windows with different CRTs.
6. **Inline and template code assumed to update with the library.** It is compiled into every client.
7. **Duplicate singletons and statics** when a header-only global is instantiated in several shared objects.
8. **Unloading plugins** (`dlclose`) while objects, threads, or callbacks from that plugin are still alive.
9. **Relying on `enum` sizes and `bool` representation** across compilers, rather than fixed-width integers.
10. **Assuming Debug and Release builds are interchangeable**, particularly with MSVC iterator debugging and different runtime libraries.
11. **Insufficient testing of version combinations.** ABI bugs appear only in mixed builds, so tests that always rebuild everything together do not find them.

**Conclusion**

ABI stability is a property that must be designed into a library boundary rather than assumed. Because the C++ ABI depends on the compiler, standard library, flags, and platform, the most reliable boundaries are narrow ones: a C interface with opaque handles and versioned structs, or a minimal frozen set of abstract interfaces built with a controlled toolchain. Complement that design with hidden-by-default symbols, SONAME and symbol versioning, standard-layout and trivially-copyable guards, explicit ownership rules, runtime handshakes, and CI checks that compare binaries and test mixed-version combinations. For data that leaves the process, use schema-based serialization so that evolution rules, not memory layout, define compatibility.

**Related Topics**

- Itanium C++ ABI and Microsoft C++ ABI specification details
- libabigail, `abi-compliance-checker`, and ABI checking in CI
- ELF symbol versioning, `.symver`, and the dynamic linker (`ld.so`) search and binding rules
- `pluginlib`, `ros2_control` hardware interface plugins, and class loader internals in ROS 2
- Python stable ABI (`abi3`), `manylinux` policy, and `auditwheel`
- CDR, Protocol Buffers, FlatBuffers, and Cap'n Proto schema evolution rules
- Rust and C++ interoperability (`cxx`, `cbindgen`, `bindgen`)
- Shared-memory IPC layouts and lock-free structures with versioned headers
- Static versus dynamic linking trade-offs and link-time optimization across boundaries
- Symbol interposition, `LD_PRELOAD`, and `RTLD_*` flags in plugin systems