## W3C Web of Things and Thing Descriptions


### Overview

The **W3C Web of Things (WoT)** is a set of standards that counter fragmentation in IoT and Cyber-Physical Systems (CPS). It does not replace protocols such as HTTP, CoAP, MQTT, Modbus, or OPC UA. It adds a protocol-agnostic **application-layer description** so that heterogeneous devices, gateways, and cloud services can be discovered, understood, and used by software without device-specific glue code.

The central artifact is the **Thing Description (TD)**: a machine-readable JSON-LD document that describes a Thing's metadata, its **interaction affordances** (properties, actions, events), the **forms** (hypermedia controls) that explain how to talk to each affordance over a concrete protocol, and the **security** needed to do so.

#### Problem Statement

| Problem in Industry 4.0 / CPS | WoT response |
| --- | --- |
| Vendor silos with proprietary APIs | A common information and interaction model |
| Many protocols on one shop floor (Modbus, OPC UA, MQTT, CoAP, HTTP) | Protocol Bindings expressed as forms inside the TD |
| Manual integration and hard-coded endpoints | Self-describing, machine-readable TDs plus discovery |
| Semantic ambiguity (what does "temp" mean? which unit?) | JSON-LD context extension to ontologies, plus a `unit` field and `@type` annotations |
| Digital-twin and asset-model proliferation | Thing Models (templates) that are instantiated into TDs |

#### Specification Landscape

Maturity levels are version-dependent. The following reflects the state at the time of writing, and current status should be verified at the W3C WoT Working Group pages [Unverified for any specification published after 2023].

| Specification | Purpose | Typical status |
| --- | --- | --- |
| WoT Architecture 1.1 | Abstract architecture, terminology, deployment patterns | W3C Recommendation (Dec 2023) |
| WoT Thing Description 1.1 | Information model and JSON-LD serialization | W3C Recommendation (Dec 2023); 1.0 was a Recommendation in Apr 2020 |
| WoT Discovery | Introduction and exploration mechanisms, Thing Description Directory API | W3C Recommendation (Dec 2023) |
| WoT Binding Templates | Protocol, payload, and platform binding guidance | Working Group Note |
| WoT Scripting API | Language-neutral (WebIDL) runtime API | Working Group Note |
| WoT Security and Privacy Guidelines | Threat considerations and practices | Working Group Note |
| WoT Profile | Constrained TD usage for out-of-the-box interoperability | Verify current maturity [Unverified] |

Work on a next TD version (often referred to as TD 2.0) was in progress; its scope and publication status should be checked directly [Unverified].

**Key Points**

- WoT is a **description and integration layer**, not a new wire protocol.
- A TD is valid **JSON** (consumable by any JSON parser) and valid **JSON-LD 1.1** (consumable as an RDF graph).
- The interaction model has exactly three affordance types: **Property**, **Action**, **Event**.
- **Forms** carry the protocol-specific details (URL, method, content type, operation).
- TDs describe security requirements but never carry secrets.
- Media types: `application/td+json` for TDs and `application/tm+json` for Thing Models.

---

### Architecture

#### Core Terminology

| Term | Definition |
| --- | --- |
| **Thing** | An abstraction of a physical or virtual entity (sensor, PLC, robot, digital twin) represented by a TD. |
| **Web Thing** | A Thing that is reachable through Web technologies and described by a TD. |
| **Consumer** | A software entity that parses a TD and interacts with the Thing. |
| **Servient** | A software stack that can both host (expose) Things and consume them. |
| **Exposed Thing** | The server-side runtime object that implements a Thing's behavior and publishes its TD. |
| **Consumed Thing** | The client-side runtime proxy generated from a TD. |
| **Intermediary** | A gateway or proxy that consumes one Thing and exposes a (possibly modified) Thing, for example protocol translation. |
| **Thing Description Directory (TDD)** | A registry service for storing, searching, and notifying about TDs. |
| **Protocol Binding** | The implementation that maps abstract operations such as `readproperty` to a protocol (HTTP, CoAP, MQTT, and so on). |
| **Thing Model (TM)** | A reusable template describing the class of a Thing, without instance-specific values such as forms and security. |

(svg_diagram) below shows how the building blocks relate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" role="img" font-family="Arial, sans-serif" font-size="13">
<title>WoT Building Blocks (svg_diagram)</title>
<rect width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">WoT Building Blocks (svg_diagram)</text>
<rect x="20" y="50" width="190" height="120" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="78" text-anchor="middle" font-weight="bold" fill="#0f172a">Consumer</text>
<text x="115" y="100" text-anchor="middle" fill="#0f172a">Servient + Scripting API</text>
<text x="115" y="120" text-anchor="middle" fill="#0f172a">consume(TD)</text>
<text x="115" y="140" text-anchor="middle" fill="#0f172a">Dashboards, MES, AI apps</text>
<rect x="285" y="50" width="190" height="120" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-weight="bold" fill="#0f172a">Thing Description</text>
<text x="380" y="100" text-anchor="middle" fill="#0f172a">JSON-LD metadata</text>
<text x="380" y="120" text-anchor="middle" fill="#0f172a">Properties, Actions, Events</text>
<text x="380" y="140" text-anchor="middle" fill="#0f172a">Forms + Security</text>
<rect x="550" y="50" width="190" height="120" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="645" y="78" text-anchor="middle" font-weight="bold" fill="#0f172a">Thing (Exposed Thing)</text>
<text x="645" y="100" text-anchor="middle" fill="#0f172a">Device, gateway, or twin</text>
<text x="645" y="120" text-anchor="middle" fill="#0f172a">produce(TD) + handlers</text>
<text x="645" y="140" text-anchor="middle" fill="#0f172a">PLC, robot, sensor</text>
<line x1="550" y1="105" x2="477" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="513" y="97" text-anchor="middle" font-size="11" fill="#334155">publishes</text>
<line x1="283" y1="105" x2="212" y2="105" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<text x="247" y="97" text-anchor="middle" font-size="11" fill="#334155">parsed by</text>
<line x1="115" y1="172" x2="115" y2="213" stroke="#334155" stroke-width="2" marker-end="url(#arr)" marker-start="url(#arr)" />
<line x1="645" y1="172" x2="645" y2="213" stroke="#334155" stroke-width="2" marker-end="url(#arr)" marker-start="url(#arr)" />
<rect x="20" y="215" width="720" height="62" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="380" y="240" text-anchor="middle" font-weight="bold" fill="#0f172a">Protocol Bindings: Forms (href + contentType + op)</text>
<text x="380" y="262" text-anchor="middle" fill="#0f172a">HTTP/SSE - CoAP - MQTT - WebSocket - Modbus - OPC UA</text>
<rect x="20" y="300" width="720" height="55" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="380" y="323" text-anchor="middle" font-weight="bold" fill="#0f172a">Discovery (locates TDs)</text>
<text x="380" y="343" text-anchor="middle" fill="#0f172a">mDNS/DNS-SD - /.well-known/wot - CoRE Link Format - Thing Description Directory</text>
</svg>

#### Servient Anatomy

A servient typically contains:

1. **Application / script layer**: business logic using the Scripting API.
2. **WoT Runtime**: parses TDs, manages Exposed and Consumed Things.
3. **Protocol Binding implementations**: server and client sides (for example HTTP server, MQTT client).
4. **Security and credential store**: supplies credentials to the runtime at interaction time; the TD only names the scheme.

#### Deployment Patterns

| Pattern | Description | CPS example |
| --- | --- | --- |
| **Direct Thing** | The device hosts its own servient and TD | A CoAP-capable sensor exposing its own TD |
| **Gateway / Intermediary** | A gateway wraps legacy interfaces and exposes TDs | An edge box translating Modbus registers to HTTP/JSON |
| **Cloud Twin** | A cloud servient mirrors device state and exposes a TD | A digital twin backed by a time-series store |
| **Mashup / Orchestration** | A consumer composes multiple Things into a new Thing | A line controller combining a conveyor, a vision system, and a robot |
| **Directory-centric** | TDs are registered in a TDD and found by query | Plant-wide asset inventory and search |

#### Lifecycle

```mermaid
flowchart LR
    TM["Thing Model (template, tm:ThingModel)"] -->|"instantiate, fill placeholders"| TD["Thing Description (instance)"]
    TD -->|"serve at /.well-known/wot"| T["Thing (Exposed Thing)"]
    TD -->|"register"| TDD["Thing Description Directory"]
    TDD -->|"search and retrieve"| C["Consumer"]
    C -->|"forms: HTTP, MQTT, CoAP"| T
```

---

### Interaction Model

WoT reduces all device interaction to three affordance types.

| Affordance | Semantics | Typical operations | Typical CPS use |
| --- | --- | --- | --- |
| **Property** | Exposes state that can be read, written, or observed | `readproperty`, `writeproperty`, `observeproperty` | Motor temperature, setpoint, operating mode |
| **Action** | A function that is invoked and may change state or take time | `invokeaction`, `queryaction`, `cancelaction` | Start conveyor, calibrate, run recipe |
| **Event** | A push notification of something that is not state | `subscribeevent`, `unsubscribeevent` | Overheat alarm, safety trip, batch complete |

Action semantics are described using `safe` (no externally visible state change, default `false`) and `idempotent` (repeated invocation has the same effect as one, default `false`). Consumers can use these hints to decide on retry behavior.

#### Polling vs Observation

For $N$ properties polled every $T_p$ seconds with an average payload of $S$ bytes, steady-state application traffic is approximately

$$B_{poll} = \frac{N \cdot S}{T_p} \qquad B_{obs} = N \cdot \lambda \cdot S$$

where $\lambda$ is the average change rate per property (changes per second) under observation. Observation is cheaper when $\lambda < 1/T_p$. This is a simplified model that ignores protocol overhead, keep-alives, and connection setup. Measured behavior varies by protocol and implementation.

---

### Thing Description Anatomy

#### Serialization and Processing

- A TD is serialized as **JSON** and must also be valid **JSON-LD 1.1**. JSON-LD is a JSON-based format that maps keys to globally unique IRIs through a `@context`, which lets the same document be read as an RDF graph.
- The default context for TD 1.1 is `https://www.w3.org/2022/wot/td/v1.1`. TD 1.0 used `https://www.w3.org/2019/wot/td/v1`, and TD 1.1 consumers are expected to tolerate it, though behavior may vary by implementation.
- Consumers that only need to interact (not reason semantically) can treat the TD as plain JSON.

#### Top-Level Terms

| Term | Required | Purpose |
| --- | --- | --- |
| `@context` | Yes | TD context, optionally extended with additional vocabularies and `@language` |
| `title` | Yes | Human-readable name |
| `securityDefinitions` | Yes | Named security scheme configurations |
| `security` | Yes | Which named schemes apply by default |
| `@type` | No | Semantic types, for example `"Thing"` plus ontology classes |
| `id` | No | Globally unique identifier, ideally a URN or IRI |
| `titles`, `descriptions` | No | Multi-language maps |
| `description` | No | Human-readable description |
| `version` | No | Object with `instance` (TD version) and optionally `model` |
| `created`, `modified` | No | ISO 8601 timestamps |
| `support` | No | Contact information (IRI) |
| `base` | No | Base IRI for resolving relative `href` values |
| `properties`, `actions`, `events` | No | Interaction affordance maps |
| `links` | No | Typed relations to other resources |
| `forms` | No | Thing-level (meta-interaction) forms |
| `uriVariables` | No | URI Template variables, usable in `href` |
| `schemaDefinitions` | No | Reusable data schemas (TD 1.1) |
| `profile` | No | Identifiers of profiles the TD conforms to (TD 1.1) |

#### Vocabulary Structure

```mermaid
classDiagram
    Thing "1" --> "*" PropertyAffordance : properties
    Thing "1" --> "*" ActionAffordance : actions
    Thing "1" --> "*" EventAffordance : events
    Thing "1" --> "1..*" SecurityScheme : securityDefinitions
    Thing "1" --> "*" Link : links
    Thing "1" --> "*" Form : forms
    PropertyAffordance --|> InteractionAffordance
    ActionAffordance --|> InteractionAffordance
    EventAffordance --|> InteractionAffordance
    PropertyAffordance --|> DataSchema
    InteractionAffordance "1" --> "1..*" Form : forms
    ActionAffordance "1" --> "0..1" DataSchema : input and output
    EventAffordance "1" --> "0..1" DataSchema : data
    Form "1" --> "0..1" ExpectedResponse : response
```

#### Data Schemas

Data schemas are a subset of JSON Schema vocabulary extended with WoT terms. They describe payloads for properties, action inputs and outputs, and event data.

| Keyword | Applies to | Notes |
| --- | --- | --- |
| `type` | all | `boolean`, `integer`, `number`, `string`, `object`, `array`, `null` |
| `unit` | numeric | Free-form string; best practice is an ontology reference such as a QUDT unit IRI |
| `minimum`, `maximum`, `exclusiveMinimum`, `exclusiveMaximum`, `multipleOf` | numeric | Range and resolution constraints |
| `minLength`, `maxLength`, `pattern`, `format` | string | Format examples: `date-time`, `uri` |
| `enum`, `const`, `default` | all | Value constraints |
| `properties`, `required` | object | Nested fields |
| `items`, `minItems`, `maxItems` | array | Element schema and bounds |
| `oneOf` | all | Alternative schemas |
| `contentEncoding`, `contentMediaType` | string | Embedding binary or encoded data |
| `readOnly`, `writeOnly` | property | Access intent |
| `observable` | property | Whether `observeproperty` is supported (default `false`) |

#### Forms and Operations

A **Form** is a hypermedia control that says: to perform operation `op`, send a request to `href` using `contentType`.

| Form member | Meaning |
| --- | --- |
| `href` | Target IRI (may be relative to `base`) |
| `op` | One operation type or an array of them |
| `contentType` | Media type of the payload (default `application/json`) |
| `contentCoding` | Content encoding such as `gzip` |
| `subprotocol` | Protocol variant such as `longpoll`, `sse`, `websub` |
| `security`, `scopes` | Per-form security override and OAuth 2.0 scopes |
| `response` | Expected response media type |
| `additionalResponses` | Alternative or error responses with their schemas |

Operation types:

- **Property**: `readproperty`, `writeproperty`, `observeproperty`, `unobserveproperty`
- **Action**: `invokeaction`, `queryaction`, `cancelaction` (the latter two for long-running actions, TD 1.1)
- **Event**: `subscribeevent`, `unsubscribeevent`
- **Thing-level**: `readallproperties`, `writeallproperties`, `readmultipleproperties`, `writemultipleproperties`, `observeallproperties`, `unobserveallproperties`, `subscribeallevents`, `unsubscribeallevents`, `queryallactions`

Default `op` values: properties default to read plus write (read only if `readOnly` is true), actions to `invokeaction`, and events to `subscribeevent` plus `unsubscribeevent`. HTTP methods are inferred from defaults (for example GET for `readproperty`, PUT for `writeproperty`, POST for `invokeaction`) and can be overridden with the HTTP vocabulary term `htv:methodName`. The `htv` prefix is already defined in the default context.

#### Links

`links` express typed relations, each with `href`, `rel`, and optionally `type`, `anchor`, `sizes`, and `hreflang`. Common uses:

- `"rel": "type"` pointing to the Thing Model (`"type": "application/tm+json"`)
- `"rel": "collection"` / `"rel": "item"` for composite Things
- `"rel": "icon"`, `"rel": "service-doc"`, `"rel": "alternate"`
- `"rel": "predecessor-version"` / `"rel": "latest-version"` for TD versioning

#### Security Definitions

| Scheme | Purpose | Key members |
| --- | --- | --- |
| `nosec` | No security | none |
| `auto` | Consumer determines scheme (TD 1.1) | none |
| `combo` | Combine schemes | `allOf` or `oneOf` |
| `basic` | HTTP Basic | `in`, `name` |
| `digest` | HTTP Digest | `in`, `name`, `qop` |
| `apikey` | API key | `in` (`header`, `query`, `body`, `cookie`), `name` |
| `bearer` | Bearer token | `in`, `name`, `format`, `alg`, `authorization` |
| `psk` | Pre-shared key | `identity` |
| `oauth2` | OAuth 2.0 | `flow` (`code`, `client`, `device`), `authorization`, `token`, `refresh`, `scopes` |

Security is applied at the top level through `security`, and can be overridden per form. The TD declares what is required, and the consumer's runtime supplies credentials out of band.

**Key Points**

- `securityDefinitions` declares schemes, and `security` activates them. Both are mandatory at the top level.
- Absolute `href` values in forms let one TD mix protocols and hosts (HTTP for actions, MQTT for events, Modbus for a legacy register).
- The `op` array is how a consumer chooses the correct form for the operation it needs.

---

### Complete Thing Description

**Example**

A packaging-line conveyor exposed over HTTP with Server-Sent Events (SSE). SSE is a unidirectional HTTP streaming mechanism that lets a server push events to a client over a long-lived response.

```json
{
  "@context": [
    "https://www.w3.org/2022/wot/td/v1.1",
    {
      "@language": "en",
      "ex": "https://example.com/ns/factory#",
      "qudtunit": "http://qudt.org/vocab/unit/"
    }
  ],
  "@type": ["Thing", "ex:Conveyor"],
  "id": "urn:uuid:3f1b7a52-6c1e-4f0e-9d0a-2b7c9c1e8a10",
  "title": "PackagingLineConveyor",
  "titles": {
    "en": "Packaging Line Conveyor",
    "de": "Verpackungslinien-Foerderer"
  },
  "description": "Belt conveyor with variable-speed drive and thermal monitoring.",
  "version": { "instance": "1.2.0", "model": "1.0.0" },
  "created": "2026-01-15T09:00:00Z",
  "modified": "2026-09-30T14:20:00Z",
  "base": "https://conveyor-07.plant.example.com/api/",
  "securityDefinitions": {
    "bearer_sc": {
      "scheme": "bearer",
      "in": "header",
      "format": "jwt",
      "alg": "ES256",
      "authorization": "https://auth.plant.example.com/token"
    }
  },
  "security": ["bearer_sc"],
  "links": [
    {
      "rel": "type",
      "href": "https://example.com/models/conveyor.tm.jsonld",
      "type": "application/tm+json"
    }
  ],
  "properties": {
    "speed": {
      "title": "Belt speed",
      "type": "number",
      "unit": "qudtunit:M-PER-SEC",
      "minimum": 0,
      "maximum": 2.5,
      "observable": true,
      "forms": [
        {
          "href": "properties/speed",
          "op": ["readproperty", "writeproperty"],
          "contentType": "application/json"
        },
        {
          "href": "properties/speed/observe",
          "op": "observeproperty",
          "subprotocol": "sse",
          "contentType": "text/event-stream"
        }
      ]
    },
    "motorTemperature": {
      "title": "Motor temperature",
      "type": "number",
      "unit": "qudtunit:DEG_C",
      "readOnly": true,
      "forms": [
        { "href": "properties/motorTemperature", "op": "readproperty" }
      ]
    },
    "state": {
      "title": "Operating state",
      "type": "string",
      "enum": ["stopped", "running", "fault"],
      "readOnly": true,
      "observable": true,
      "forms": [
        { "href": "properties/state", "op": "readproperty" },
        {
          "href": "properties/state/observe",
          "op": "observeproperty",
          "subprotocol": "sse",
          "contentType": "text/event-stream"
        }
      ]
    }
  },
  "actions": {
    "start": {
      "title": "Start belt",
      "idempotent": true,
      "forms": [ { "href": "actions/start", "op": "invokeaction" } ]
    },
    "stop": {
      "title": "Stop belt",
      "idempotent": true,
      "safe": false,
      "forms": [ { "href": "actions/stop", "op": "invokeaction" } ]
    },
    "setRamp": {
      "title": "Configure speed ramp",
      "input": {
        "type": "object",
        "properties": {
          "targetSpeed": { "type": "number", "unit": "qudtunit:M-PER-SEC", "minimum": 0, "maximum": 2.5 },
          "rampSeconds": { "type": "number", "unit": "qudtunit:SEC", "minimum": 0.5 }
        },
        "required": ["targetSpeed", "rampSeconds"]
      },
      "output": {
        "type": "object",
        "properties": { "accepted": { "type": "boolean" } }
      },
      "forms": [
        {
          "href": "actions/setRamp",
          "op": "invokeaction",
          "contentType": "application/json",
          "additionalResponses": [
            { "success": false, "contentType": "application/problem+json", "htv:statusCodeValue": 422 }
          ]
        }
      ]
    }
  },
  "events": {
    "overheat": {
      "title": "Motor overheat alarm",
      "data": {
        "type": "object",
        "properties": {
          "temperature": { "type": "number", "unit": "qudtunit:DEG_C" },
          "timestamp": { "type": "string", "format": "date-time" }
        }
      },
      "forms": [
        {
          "href": "events/overheat",
          "op": "subscribeevent",
          "subprotocol": "sse",
          "contentType": "text/event-stream"
        }
      ]
    }
  }
}
```

Notes on this TD:

- Relative `href` values resolve against `base`, so `properties/speed` becomes `https://conveyor-07.plant.example.com/api/properties/speed`.
- The `@type` array mixes the standard `Thing` class with a domain class from a custom namespace declared in the context.
- A property can have several forms for different operations. Here read/write uses plain HTTP and observation uses SSE.
- The `htv:statusCodeValue` term in `additionalResponses` is HTTP vocabulary from the default context. Verify exact member names against the TD version you target.

---

### Multi-Protocol Forms and Binding Templates

**WoT Binding Templates** define how to construct forms for specific protocols, payload formats, and platforms.

| Binding category | Purpose | Examples |
| --- | --- | --- |
| **Protocol binding** | Mapping operations to protocol methods and options | HTTP, CoAP, MQTT, Modbus, OPC UA, WebSocket |
| **Payload (content-type) binding** | Describing serialization | `application/json`, `application/cbor`, `application/senml+json`, `text/plain`, `application/octet-stream` |
| **Platform binding** | Ecosystem-specific conventions | OCF, oneM2M, LwM2M, ECHONET |

**Example**

A fragment mixing MQTT (Message Queuing Telemetry Transport, a publish/subscribe protocol brokered by a central server), Modbus (a serial/TCP fieldbus protocol with coil and register addressing), and CoAP (the Constrained Application Protocol, a REST-like UDP protocol for constrained devices). The binding vocabulary terms and namespace IRIs shown here follow Binding Templates drafts, which have changed between revisions, so they may vary by version [Unverified: confirm prefixes and member names against the current Binding Templates documents].

```json
{
  "@context": [
    "https://www.w3.org/2022/wot/td/v1.1",
    {
      "mqv": "http://www.example.org/mqtt-binding#",
      "modbus": "https://www.w3.org/2019/wot/modbus#",
      "cov": "http://www.example.org/coap-binding#"
    }
  ],
  "title": "HybridLineController",
  "securityDefinitions": { "nosec_sc": { "scheme": "nosec" } },
  "security": "nosec_sc",
  "properties": {
    "legacyPressure": {
      "type": "integer",
      "unit": "bar",
      "readOnly": true,
      "forms": [
        {
          "href": "modbus+tcp://192.168.10.50:502/1/0?quantity=1",
          "op": "readproperty",
          "modbus:function": "readHoldingRegisters",
          "modbus:entity": "HoldingRegister",
          "modbus:unitID": 1,
          "modbus:pollingTime": 1000,
          "modbus:type": "integer"
        }
      ]
    },
    "vibration": {
      "type": "number",
      "observable": true,
      "forms": [
        {
          "href": "coap://192.168.10.60/sensors/vibration",
          "op": ["readproperty", "observeproperty"],
          "contentType": "application/cbor",
          "subprotocol": "cov:observe"
        }
      ]
    }
  },
  "events": {
    "emergencyStop": {
      "data": { "type": "boolean" },
      "forms": [
        {
          "href": "mqtt://broker.plant.example.com:1883/plant/line1/estop",
          "op": "subscribeevent",
          "contentType": "application/json",
          "mqv:controlPacket": "subscribe",
          "mqv:qos": "1"
        }
      ]
    }
  }
}
```

A servient with matching client bindings can consume this single TD and talk to all three protocols through the same `readProperty` / `observeProperty` / `subscribeEvent` API calls.

---

### Thing Models

A **Thing Model (TM)** is a template for a class of Things. It uses the same vocabulary as a TD but omits instance-specific information (concrete `forms`, `security`, `base`) and may contain **placeholders** and optional elements. TMs support reuse across vendors and product lines and are the natural link to digital-twin and asset-model catalogs.

| TM feature | Description |
| --- | --- |
| `"@type": "tm:ThingModel"` | Marks the document as a Thing Model (`tm` prefix is in the default context) |
| Placeholders | Strings such as `"{{MAX_SPEED}}"` replaced during instantiation |
| `tm:optional` | Array of JSON Pointers to affordances that instances may omit |
| `tm:ref` | Imports a definition from another TM (for example `"https://example.com/base.tm.jsonld#/properties/status"`) |
| `links` with `"rel": "tm:extends"` | Extends another model |
| `links` with `"rel": "tm:submodel"` | Composes sub-models into a larger Thing |

**Example**

```json
{
  "@context": ["https://www.w3.org/2022/wot/td/v1.1", { "@language": "en" }],
  "@type": "tm:ThingModel",
  "title": "Conveyor Model {{MODEL_NAME}}",
  "properties": {
    "speed": {
      "type": "number",
      "unit": "m/s",
      "minimum": 0,
      "maximum": "{{MAX_SPEED}}",
      "observable": true
    },
    "motorTemperature": {
      "type": "number",
      "unit": "degC",
      "readOnly": true
    }
  },
  "actions": {
    "start": { "idempotent": true },
    "stop": { "idempotent": true }
  },
  "tm:optional": ["/properties/motorTemperature"]
}
```

Instantiation replaces placeholders, resolves `tm:ref` and `tm:extends`, and adds `securityDefinitions`, `security`, and forms, producing a valid TD. The Eclipse Thingweb tooling ecosystem includes a Thing Model processing tool for this purpose, and Eclipse Ditto can use TMs and TDs to build digital-twin definitions [Unverified for any feature added after 2023].

---

### Scripting API and Reference Implementation

The **WoT Scripting API** is a language-neutral (WebIDL) API that standardizes how application code produces and consumes Things.

| Interface | Selected members |
| --- | --- |
| `WoT` | `consume(td)`, `produce(init)`, `requestThingDescription(url)`, `discover(filter)`, `exploreDirectory(url)` |
| `ConsumedThing` | `readProperty`, `readMultipleProperties`, `readAllProperties`, `writeProperty`, `writeMultipleProperties`, `observeProperty`, `invokeAction`, `subscribeEvent`, `getThingDescription` |
| `ExposedThing` | `setPropertyReadHandler`, `setPropertyWriteHandler`, `setPropertyObserveHandler`, `setActionHandler`, `setEventSubscribeHandler`, `emitEvent`, `emitPropertyChange`, `expose`, `destroy` |
| `InteractionOutput` | `value()`, `arrayBuffer()`, `data`, `dataUsed`, `form`, `schema` |

**Eclipse Thingweb node-wot** is the most widely used open-source implementation (TypeScript/Node.js), with HTTP, CoAP, MQTT, WebSocket, Modbus, and OPC UA bindings available as separate packages. Other implementations exist in other languages. API signatures differ across releases, so check the version you install.

**Example**

Producer: exposes the conveyor from the earlier TD as a servient. Package names and handler signatures follow recent node-wot releases and may vary by version.

```typescript
import { Servient } from "@node-wot/core";
import { HttpServer } from "@node-wot/binding-http";

const servient = new Servient();
servient.addServer(new HttpServer({ port: 8080 }));

servient.start().then(async (WoT) => {
  const thing = await WoT.produce({
    title: "PackagingLineConveyor",
    description: "Belt conveyor with variable-speed drive",
    securityDefinitions: { nosec_sc: { scheme: "nosec" } },
    security: "nosec_sc",
    properties: {
      speed: { type: "number", unit: "m/s", minimum: 0, maximum: 2.5, observable: true },
      state: { type: "string", enum: ["stopped", "running", "fault"], readOnly: true, observable: true },
    },
    actions: {
      start: { idempotent: true },
      stop: { idempotent: true },
    },
    events: {
      overheat: { data: { type: "number", unit: "degC" } },
    },
  });

  let speed = 0;
  let state = "stopped";

  thing.setPropertyReadHandler("speed", async () => speed);
  thing.setPropertyWriteHandler("speed", async (input) => {
    const requested = (await input.value()) as number;
    if (requested < 0 || requested > 2.5) {
      throw new Error("speed out of range");
    }
    speed = requested;
    thing.emitPropertyChange("speed");
  });
  thing.setPropertyReadHandler("state", async () => state);

  thing.setActionHandler("start", async () => {
    state = "running";
    if (speed === 0) speed = 0.5;
    thing.emitPropertyChange("state");
  });
  thing.setActionHandler("stop", async () => {
    state = "stopped";
    speed = 0;
    thing.emitPropertyChange("state");
  });

  // Hardware integration (fieldbus read, interlock logic) would call this on a threshold crossing
  setInterval(() => {
    const motorTemp = 60 + Math.random() * 40;
    if (motorTemp > 90) thing.emitEvent("overheat", motorTemp);
  }, 5000);

  await thing.expose();
  console.log(JSON.stringify(thing.getThingDescription(), null, 2));
});
```

Consumer: discovers the TD, then reads, writes, invokes, and subscribes.

```typescript
import { Servient } from "@node-wot/core";
import { HttpClientFactory } from "@node-wot/binding-http";

const servient = new Servient();
servient.addClientFactory(new HttpClientFactory());

servient.start().then(async (WoT) => {
  // The path is derived from the Thing title by the binding implementation
  // and may differ by version; check the servient log or its discovery endpoint.
  const td = await WoT.requestThingDescription("http://localhost:8080/packaginglineconveyor");
  const thing = await WoT.consume(td);

  console.log("speed:", await (await thing.readProperty("speed")).value());

  await thing.writeProperty("speed", 1.2);
  await thing.invokeAction("start");

  await thing.observeProperty("state", async (data) => {
    console.log("state changed:", await data.value());
  });

  await thing.subscribeEvent("overheat", async (data) => {
    console.log("OVERHEAT:", await data.value());
  });
});
```

**Output**

Illustrative console output and equivalent raw HTTP interactions (exact paths, headers, and formatting depend on the implementation and version):

```plaintext
speed: 0
state changed: running
OVERHEAT: 93.41
```

```plaintext
$ curl http://localhost:8080/packaginglineconveyor/properties/speed
0
$ curl -X PUT -H "Content-Type: application/json" -d 1.2 http://localhost:8080/packaginglineconveyor/properties/speed
$ curl -X POST http://localhost:8080/packaginglineconveyor/actions/start
$ curl -N http://localhost:8080/packaginglineconveyor/events/overheat
data: 93.41
```

The consumer never hard-codes URLs or methods. It selects forms from the TD by operation type, which is what allows the same consumer logic to work if the Thing later moves to MQTT or CoAP.

---

### Discovery

WoT Discovery separates the problem into two phases.

| Phase | Goal | Mechanisms |
| --- | --- | --- |
| **Introduction** | Find a first contact point (a URL of a TD or a directory) | mDNS/DNS-SD, CoRE Link Format, `/.well-known/wot`, out-of-band (QR code, NFC, configuration) |
| **Exploration** | Retrieve, search, and monitor many TDs | Thing Description Directory (TDD) API |

#### Introduction Mechanisms

- **DNS-SD / mDNS**: A service of type `_wot._tcp` is advertised on the local network. DNS-SD (DNS Service Discovery) lets clients browse named services, and mDNS (multicast DNS) does so without a unicast DNS server. TXT records indicate the TD path (`td`, default `/.well-known/wot`), the kind of service (`type`: `Thing` or `Directory`), and the URL scheme (`scheme`).
- **`/.well-known/wot`**: A registered well-known URI. A GET returns the TD of the Thing, or the TD(s) describing a directory or related resources.
- **CoRE Link Format / Resource Directory**: For CoAP environments, a query to `/.well-known/core?rt=wot.thing` (or `rt=wot.directory`) returns links with the corresponding resource types.
- **Out-of-band**: QR codes, NFC tags, or a pre-provisioned URL.

#### Thing Description Directory API

| Endpoint | Method | Purpose |
| --- | --- | --- |
| `/things` | GET | List TDs, with pagination (`offset`, `limit`) and sorting (`sort_by`, `sort_order`) |
| `/things` | POST | Create a TD with a server-assigned identifier |
| `/things/{id}` | GET / PUT / PATCH / DELETE | Retrieve, create or replace, merge-patch, or delete a TD |
| `/search/jsonpath` | GET | Query using JSONPath |
| `/search/xpath` | GET | Query using XPath over a JSON-to-XML mapping |
| `/search/sparql` | GET / POST | Query using SPARQL over the RDF graph |
| `/events` | GET | Notification stream (SSE) for TD create, update, and delete |

Example JSONPath query selecting all Things that use bearer authentication: `$[?(@.securityDefinitions.*.scheme=='bearer')]` (the query must be URL-encoded when sent). The directory describes its own API using a TD, so a generic consumer can discover the directory the same way it discovers any Thing.

```mermaid
sequenceDiagram
    participant C as Consumer
    participant N as Network (mDNS or well-known)
    participant D as Thing Description Directory
    participant T as Thing (Servient)
    C->>N: Browse _wot._tcp
    N-->>C: Directory service at host:port
    C->>D: GET /.well-known/wot
    D-->>C: TD of the directory
    C->>D: GET /things?limit=10
    D-->>C: 200 OK, array of TDs
    C->>C: Validate TD, choose form by op and supported protocol
    C->>T: GET properties/speed
    T-->>C: 200 OK, 0.0
    C->>T: POST actions/start
    T-->>C: 200 OK
    C->>D: GET /events (SSE)
    D-->>C: Notifications on TD changes
```

---

### Security and Privacy

**Security model**

- The TD **describes** how a consumer must authenticate. Enforcement is the responsibility of the Thing, gateway, or platform.
- Credentials, tokens, and keys must never be placed in a TD.
- Schemes can be combined with `combo` (`allOf` or `oneOf`) and overridden per form for mixed-trust interfaces (for example, public status read, authenticated write).

**Example**

OAuth 2.0 device flow (suited to headless devices) combined with an API key for a legacy endpoint:

```json
{
  "securityDefinitions": {
    "oauth_dev": {
      "scheme": "oauth2",
      "flow": "device",
      "authorization": "https://auth.plant.example.com/device",
      "token": "https://auth.plant.example.com/token",
      "scopes": ["conveyor:read", "conveyor:control"]
    },
    "legacy_key": { "scheme": "apikey", "in": "header", "name": "X-Api-Key" },
    "both": { "scheme": "combo", "allOf": ["oauth_dev", "legacy_key"] }
  },
  "security": ["oauth_dev"],
  "actions": {
    "emergencyReset": {
      "forms": [
        {
          "href": "actions/emergencyReset",
          "op": "invokeaction",
          "security": ["both"],
          "scopes": ["conveyor:control"]
        }
      ]
    }
  }
}
```

**Threat and privacy considerations**

| Concern | Mitigation guidance |
| --- | --- |
| TD disclosure reveals topology and device inventory | Protect TD endpoints and directories with access control; consider serving reduced TDs to unauthenticated clients |
| Spoofed or tampered TDs (redirecting forms to malicious hosts) | Retrieve TDs over authenticated channels (TLS), validate against schemas, restrict allowed `href` hosts in consumers |
| Over-privileged consumers | Use scoped OAuth 2.0 tokens and per-form `scopes` |
| Identifier linkability | Avoid embedding personal or location-revealing data in `id`, `title`, or `links` |
| Constrained devices | Use transport security suited to the protocol (DTLS or OSCORE for CoAP, TLS for MQTT/HTTP) and the `psk` scheme where appropriate |
| Denial of service through observation or events | Rate limiting, conflation, and subscription quotas at the Thing or gateway |

WoT security guidance is non-normative, and the actual security posture depends on the deployment, protocol stack, and implementation.

---

### Semantic Interoperability and Industry 4.0 Integration

#### Semantic Annotation

Because a TD is JSON-LD, ontologies can be attached by extending `@context` and adding `@type` values.

| Ontology / vocabulary | Use |
| --- | --- |
| SAREF | Smart appliances, energy, and building concepts |
| SOSA/SSN | Sensors, observations, actuation |
| QUDT | Quantities and units |
| schema.org | General-purpose types |
| Domain / company namespaces | Plant-specific classes such as `ex:Conveyor` |

The default JSON-LD interpretation also allows querying a TD collection as an RDF graph. This SPARQL query finds all Things with a writable property, along with the target of the write form. The RDF mapping depends on JSON-LD processing, and the directory must support SPARQL search for this to run server-side.

```sparql
PREFIX td: <https://www.w3.org/2019/wot/td#>
PREFIX hctl: <https://www.w3.org/2019/wot/hypermedia#>

SELECT ?thing ?title ?target WHERE {
  ?thing a td:Thing ;
         td:title ?title ;
         td:hasPropertyAffordance ?prop .
  ?prop td:hasForm ?form .
  ?form hctl:hasOperationType td:writeProperty ;
        hctl:hasTarget ?target .
}
```

#### Relationship to Industry 4.0 Standards

| Standard / initiative | Relationship |
| --- | --- |
| **OPC UA** | A binding template exists for OPC UA, and a companion specification for WoT connectivity has been published by the OPC Foundation [Unverified: verify current specification number and scope]. WoT can expose OPC UA nodes as properties, actions, and events. |
| **Asset Administration Shell (AAS)** | The IDTA's Asset Interfaces Description submodel is based on the WoT TD concept to describe asset communication interfaces [Unverified: confirm the exact mapping in the current IDTA submodel version]. |
| **MQTT / Sparkplug** | MQTT forms in TDs can describe topics and QoS, so brokered telemetry is discoverable. |
| **Digital twin platforms** | Thing Models and TDs can seed twin definitions (for example in Eclipse Ditto). |
| **Fieldbuses (Modbus, PROFINET)** | Typically wrapped by a gateway servient that exposes a TD, with real-time loops left in the fieldbus layer. |

#### Common CPS Integration Patterns

1. **Gateway wrapping**: A servient on an edge device speaks Modbus or OPC UA southbound and exposes HTTP/SSE or MQTT northbound, publishing one TD per device.
2. **Directory-driven provisioning**: Orchestration software queries the TDD for all Things whose `@type` matches a class, then auto-generates dashboards from their property schemas.
3. **Closed-loop orchestration**: A consumer script reads an observable property, applies logic, and invokes an action. Timing is bounded by the underlying protocols, and WoT itself provides no real-time guarantees.
4. **Long-running actions**: A TD declares `queryaction` and `cancelaction` forms alongside `invokeaction`, so a consumer can poll status and cancel jobs such as a calibration run.
5. **Model-first engineering**: Engineering teams publish Thing Models per product line, and commissioning tools generate TDs by filling placeholders with site values.

---

### Profiles

A **WoT Profile** constrains the otherwise very flexible TD and binding space so that independent implementations interoperate without per-device configuration. A profile fixes details such as allowed protocols, mandatory operations, default content types, and the exact HTTP method and URL conventions for each operation. Profiles are referenced through the TD `profile` member (a string or array of strings).

Profile identifiers and the set of defined profiles (for example HTTP-based basic, SSE, and webhook variants) have been under development, so confirm current names and IRIs in the published profile specification before using them [Unverified]. Without a profile, a consumer must support every protocol, content type, and binding option that a TD might use. With a profile, a consumer needs only the profile's limited feature set to interoperate.

---

### Validation and Tooling

| Tool / artifact | Purpose |
| --- | --- |
| TD JSON Schema (published with the specification) | Syntactic validation of TD documents |
| SHACL shapes for TDs | Validation of the RDF interpretation |
| Eclipse Thingweb TD Playground | Browser-based editing, validation, and interaction testing |
| Eclipse Thingweb node-wot | Servient implementation with CLI and scripting support |
| Eclipse Thingweb TD tooling and Thing Description Directory | Parsing, validation, TM instantiation, and registry service |
| JSON-LD processors | Expansion, compaction, and conversion to RDF |
| W3C WoT Plugfests | Periodic interoperability testing events between implementations |

Recommended pipeline: author a TM, instantiate a TD, validate it against the JSON Schema, check the RDF with SHACL, register it in a directory, and run a consumer smoke test that exercises each form.

---

### Comparison With Related Technologies

| Aspect | WoT TD | OpenAPI | AsyncAPI | OPC UA information model | LwM2M | AAS |
| --- | --- | --- | --- | --- | --- | --- |
| Primary role | Describe Thing interfaces and metadata | Describe HTTP APIs | Describe message-driven APIs | Describe server address space and runtime | Device management object model | Describe asset and digital twin |
| Protocol coverage | Any via forms | HTTP | Brokers and messaging | OPC UA | CoAP-based | Technology-neutral |
| Events | First-class affordance | Limited (webhooks, callbacks) | First-class | Events and alarms | Notifications | Via submodels |
| Hypermedia (forms with operations) | Yes | No (static paths) | No | Browsable address space | Resource tree | Partly |
| Semantic annotation | JSON-LD native | Extension-based | Extension-based | Companion specifications | Registry of objects | Semantic IDs |
| Discovery | Standardized (DNS-SD, well-known, TDD) | Out of scope | Out of scope | OPC UA discovery server | Registration | Registries |

---

### Best Practices and Pitfalls

- **Stable identifiers**: Use a URN or IRI for `id` that survives IP address and hostname changes.
- **Relative links with `base`**: Reduces edits when a Thing is relocated.
- **Complete data schemas**: Include `type`, ranges, and `unit` so consumers can validate before writing to actuators.
- **Semantic units**: Prefer ontology IRIs for `unit` over free-form strings to avoid ambiguity.
- **Declare `readOnly`, `observable`, `safe`, `idempotent` accurately**: Consumers and orchestrators make retry and caching decisions from these hints.
- **Use separate forms per operation** when protocol endpoints differ (for example SSE for observation).
- **Never include credentials or secrets** in TDs, `links`, or `description`.
- **Validate before publishing**: JSON Schema plus SHACL, then test each form with a real consumer.
- **Version deliberately**: Increment `version.instance` on every change and use `predecessor-version` links for history.
- **Respect real-time boundaries**: WoT is an application-layer integration mechanism. Safety-critical and deterministic control loops should remain in fieldbus or controller layers, with WoT exposing supervisory data and commands.
- **Pin binding vocabulary versions**: Protocol binding terms and namespaces have changed between drafts, so test against the specific binding version your runtime supports.
- **Mind consumer assumptions**: A consumer that assumes a particular protocol (for example, always HTTP) loses the main benefit of TDs. Always select forms through `op`.

**Conclusion**

The W3C Web of Things provides a protocol-agnostic, semantically extensible description layer for CPS and Industry 4.0 systems. Thing Descriptions capture what a device offers (properties, actions, events), how to reach it (forms and protocol bindings), and what security it requires. Thing Models enable reusable templates, the Scripting API and implementations like node-wot provide uniform programmability, and the Discovery specification supplies standardized ways to find and manage TDs at scale. Combined with ontologies and complementary standards such as OPC UA and the Asset Administration Shell, WoT supports integration of heterogeneous plant assets without custom per-device adapters.

**Related Topics**

- Thing Model authoring, composition, and instantiation pipelines
- WoT Binding Templates for HTTP, CoAP, MQTT, Modbus, and OPC UA in depth
- WoT Scripting API and the node-wot servient configuration
- Thing Description Directory deployment, search, and access control
- WoT Profile specifications and conformance testing
- JSON-LD 1.1 contexts and RDF/SHACL validation of TDs
- OPC UA companion specification for WoT connectivity
- Asset Administration Shell Asset Interfaces Description and TD mapping
- Digital twin platforms with WoT integration (Eclipse Ditto)
- Security architectures for WoT: OAuth 2.0 device flow, OSCORE, DTLS, mutual TLS
- Semantic ontologies for CPS: SAREF, SOSA/SSN, QUDT