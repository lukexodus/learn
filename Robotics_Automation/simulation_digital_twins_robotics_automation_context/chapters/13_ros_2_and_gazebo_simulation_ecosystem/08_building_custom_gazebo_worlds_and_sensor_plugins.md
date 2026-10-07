## Building Custom Gazebo Worlds and Sensor Plugins


### Overview

Custom Gazebo worlds define the physical environment — terrain, static structures, lighting, physics parameters — in which robots are simulated, authored using the Simulation Description Format (SDF). Custom sensor plugins extend Gazebo's built-in sensor capabilities (camera, LiDAR, IMU) by implementing new sensor models or specialized behavior not covered by stock sensor types, using the `gz-sensors` library's plugin interface layered on top of the `gz-sim` ECS architecture. Together, these two capabilities let developers construct simulation scenarios and sensor rigs precisely tailored to a target robot and deployment environment, rather than relying solely on stock example worlds and sensor definitions.

### Key Points

- **SDF is the authoring format for both worlds and models**: worlds, models (robots, obstacles, furniture), lights, and physics parameters are all defined in XML-based SDF, which Gazebo parses into ECS entities and components at load time.
- **Worlds compose reusable models**: rather than authoring every object from scratch, worlds typically `<include>` models from a local model path or Gazebo Fuel (the online model/world repository), promoting reuse across projects.
- **Sensor plugins operate at two levels**: a *sensor* definition (attached to a link via `<sensor>`) configures a built-in sensor type (camera, GPU LiDAR, IMU) with its physical parameters (FOV, range, noise), while a *system plugin* can implement entirely custom sensing logic beyond what built-in sensor types support.
- **Noise modeling is declarative**: built-in sensors support Gaussian noise parameters (mean, standard deviation) specified directly in SDF, while custom noise models or non-Gaussian behavior require a custom plugin.
- **World physics and lighting configuration affects both accuracy and performance**: physics engine choice, step size, and rendering settings (shadows, GI) are set at the world level and materially affect simulation fidelity vs. computational cost trade-offs.

### SDF World Authoring

A minimal custom world file structure:

```xml
<?xml version="1.0"?>
<sdf version="1.10">
  <world name="warehouse_world">

    <physics name="default_physics" type="dart">
      <max_step_size>0.001</max_step_size>
      <real_time_factor>1.0</real_time_factor>
    </physics>

    <plugin filename="gz-sim-physics-system" name="gz::sim::systems::Physics"/>
    <plugin filename="gz-sim-sensors-system" name="gz::sim::systems::Sensors">
      <render_engine>ogre2</render_engine>
    </plugin>
    <plugin filename="gz-sim-user-commands-system" name="gz::sim::systems::UserCommands"/>
    <plugin filename="gz-sim-scene-broadcaster-system" name="gz::sim::systems::SceneBroadcaster"/>

    <light type="directional" name="sun">
      <cast_shadows>true</cast_shadows>
      <pose>0 0 10 0 0 0</pose>
      <diffuse>0.8 0.8 0.8 1</diffuse>
      <direction>-0.5 0.1 -0.9</direction>
    </light>

    <include>
      <uri>model://ground_plane</uri>
    </include>

    <include>
      <uri>model://warehouse_shelf</uri>
      <name>shelf_1</name>
      <pose>3 2 0 0 0 0</pose>
    </include>

    <model name="obstacle_box">
      <static>true</static>
      <link name="box_link">
        <collision name="collision">
          <geometry><box><size>0.5 0.5 0.5</size></box></geometry>
        </collision>
        <visual name="visual">
          <geometry><box><size>0.5 0.5 0.5</size></box></geometry>
          <material>
            <ambient>0.8 0.2 0.2 1</ambient>
            <diffuse>0.8 0.2 0.2 1</diffuse>
          </material>
        </visual>
      </link>
    </model>

  </world>
</sdf>
```

### World Architecture and Composition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" font-family="Helvetica, Arial, sans-serif">
<text x="450" y="28" font-size="18" text-anchor="middle" font-weight="bold">Custom World Composition (svg_diagram)</text>
<rect x="330" y="50" width="240" height="60" rx="6" fill="#e9d8fd" stroke="#6b46c1" />
<text x="450" y="75" font-size="13" text-anchor="middle" font-weight="bold">world.sdf</text>
<text x="450" y="93" font-size="10" text-anchor="middle">Physics, lighting, world plugins</text>
<rect x="60" y="150" width="180" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="150" y="175" font-size="12" text-anchor="middle" font-weight="bold">ground_plane</text>
<text x="150" y="193" font-size="10" text-anchor="middle">&lt;include&gt; from</text>
<text x="150" y="208" font-size="10" text-anchor="middle">local model path</text>
<rect x="270" y="150" width="180" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="360" y="175" font-size="12" text-anchor="middle" font-weight="bold">warehouse_shelf</text>
<text x="360" y="193" font-size="10" text-anchor="middle">&lt;include&gt; from</text>
<text x="360" y="208" font-size="10" text-anchor="middle">Gazebo Fuel</text>
<rect x="480" y="150" width="180" height="70" rx="6" fill="#c6f6d5" stroke="#2f855a" />
<text x="570" y="175" font-size="12" text-anchor="middle" font-weight="bold">obstacle_box</text>
<text x="570" y="193" font-size="10" text-anchor="middle">Inline &lt;model&gt;</text>
<text x="570" y="208" font-size="10" text-anchor="middle">definition</text>
<rect x="690" y="150" width="180" height="70" rx="6" fill="#fefcbf" stroke="#b7791f" />
<text x="780" y="175" font-size="12" text-anchor="middle" font-weight="bold">robot.sdf</text>
<text x="780" y="193" font-size="10" text-anchor="middle">Spawned at runtime</text>
<text x="780" y="208" font-size="10" text-anchor="middle">via gz service / ros_gz_sim</text>
<rect x="270" y="270" width="360" height="90" rx="6" fill="#fed7d7" stroke="#c53030" />
<text x="450" y="295" font-size="12" text-anchor="middle" font-weight="bold">Attached Sensor Plugins</text>
<text x="450" y="315" font-size="10" text-anchor="middle">Built-in: camera, GPU LiDAR, IMU, contact</text>
<text x="450" y="330" font-size="10" text-anchor="middle">Custom: gz-sensors plugin subclass</text>
<text x="450" y="345" font-size="10" text-anchor="middle">registered via GZ_ADD_PLUGIN</text>
<line x1="450" y1="110" x2="150" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="110" x2="360" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="110" x2="570" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="450" y1="110" x2="780" y2="150" stroke="#333" stroke-width="1.2" />
<line x1="780" y1="220" x2="450" y2="270" stroke="#333" stroke-width="1.2" />
</svg>

### Physics and Rendering Configuration Options

| Parameter | Location | Effect |
| --- | --- | --- |
| `<max_step_size>` | `<physics>` | Smaller values increase accuracy at higher computational cost |
| `<real_time_factor>` | `<physics>` | Target simulation speed relative to wall-clock time; set >1 for faster-than-real-time batch testing |
| `<render_engine>` | Sensors system plugin | `ogre2` for full photorealistic rendering; alternatives trade quality for performance |
| `<cast_shadows>` | `<light>` | Shadow rendering cost vs. visual/sensor realism trade-off |
| Physics engine type | `<physics type="...">` | `dart`/`bullet` for accurate articulated dynamics, `tpe` for lightweight kinematic-only simulation |

### Attaching a Built-In Sensor to a Robot Link

```xml
<link name="camera_link">
  <sensor name="rgb_camera" type="camera">
    <pose>0.1 0 0.05 0 0 0</pose>
    <camera>
      <horizontal_fov>1.047</horizontal_fov>
      <image>
        <width>640</width>
        <height>480</height>
        <format>R8G8B8</format>
      </image>
      <clip>
        <near>0.1</near>
        <far>50</far>
      </clip>
      <noise>
        <type>gaussian</type>
        <mean>0.0</mean>
        <stddev>0.007</stddev>
      </noise>
    </camera>
    <always_on>true</always_on>
    <update_rate>30</update_rate>
    <visualize>true</visualize>
    <topic>camera</topic>
  </sensor>

  <sensor name="gpu_lidar" type="gpu_lidar">
    <pose>0 0 0.1 0 0 0</pose>
    <lidar>
      <scan>
        <horizontal>
          <samples>360</samples>
          <resolution>1</resolution>
          <min_angle>-3.14159</min_angle>
          <max_angle>3.14159</max_angle>
        </horizontal>
      </scan>
      <range>
        <min>0.12</min>
        <max>10.0</max>
        <resolution>0.01</resolution>
      </range>
      <noise>
        <type>gaussian</type>
        <mean>0.0</mean>
        <stddev>0.02</stddev>
      </noise>
    </lidar>
    <always_on>true</always_on>
    <update_rate>10</update_rate>
    <topic>lidar</topic>
  </sensor>
</link>
```

### Writing a Custom Sensor Plugin

For sensing behavior beyond stock sensor types (e.g., a specialized proximity sensor with a non-standard detection cone, or a simulated gas/chemical concentration sensor), a custom `gz-sensors`-based plugin or a custom ECS system plugin querying sensor-adjacent components is required:

```cpp
#include <gz/sim/System.hh>
#include <gz/sim/components/Sensor.hh>
#include <gz/sim/components/Pose.hh>
#include <gz/transport/Node.hh>
#include <gz/msgs/double.pb.h>
#include <gz/plugin/Register.hh>

class ProximitySensorPlugin
    : public gz::sim::System,
      public gz::sim::ISystemConfigure,
      public gz::sim::ISystemPostUpdate
{
public:
  void Configure(const gz::sim::Entity &entity,
                 const std::shared_ptr<const sdf::Element> &sdf,
                 gz::sim::EntityComponentManager &ecm,
                 gz::sim::EventManager &) override
  {
    this->sensorEntity = entity;
    this->detectionRange = sdf->Get<double>("range", 2.0).first;
    this->publisher = this->node.Advertise<gz::msgs::Double>("proximity_reading");
  }

  void PostUpdate(const gz::sim::UpdateInfo &info,
                  const gz::sim::EntityComponentManager &ecm) override
  {
    if (info.paused) return;

    auto sensorPose = gz::sim::worldPose(this->sensorEntity, ecm);
    double closestDistance = this->detectionRange;

    // Custom detection logic: iterate nearby entities,
    // compute distance within a defined cone, update closestDistance

    gz::msgs::Double msg;
    msg.set_data(closestDistance);
    this->publisher.Publish(msg);
  }

private:
  gz::sim::Entity sensorEntity;
  double detectionRange{2.0};
  gz::transport::Node node;
  gz::transport::Node::Publisher publisher;
};

GZ_ADD_PLUGIN(ProximitySensorPlugin,
              gz::sim::System,
              ProximitySensorPlugin::ISystemConfigure,
              ProximitySensorPlugin::ISystemPostUpdate)

GZ_ADD_PLUGIN_ALIAS(ProximitySensorPlugin, "gz::sim::systems::ProximitySensor")
```

Attaching this custom plugin in SDF:

```xml
<plugin filename="libProximitySensorPlugin.so"
        name="gz::sim::systems::ProximitySensor">
  <range>1.5</range>
</plugin>
```

### Build Configuration (CMake)

```cmake
cmake_minimum_required(VERSION 3.10)
project(custom_gz_plugins)

find_package(gz-cmake3 REQUIRED)
find_package(gz-sim8 REQUIRED)
find_package(gz-plugin2 REQUIRED COMPONENTS register)

add_library(ProximitySensorPlugin SHARED src/ProximitySensorPlugin.cc)
target_link_libraries(ProximitySensorPlugin
  gz-sim8::gz-sim8
  gz-plugin2::gz-plugin2
)

install(TARGETS ProximitySensorPlugin
  LIBRARY DESTINATION lib
)
```

### World-Building and Plugin Development Workflow

```mermaid
flowchart TD
    A[Define scenario requirements:<br/>terrain, obstacles, sensor rig] --> B{Existing model/sensor covers need?}
    B -- Yes --> C[Compose world from &lt;include&gt; of existing models]
    B -- No --> D[Author new SDF model or sensor block]
    C --> E[Configure physics, lighting, sensor noise in SDF]
    D --> E
    E --> F{Custom sensing behavior needed<br/>beyond built-in sensor types?}
    F -- No --> G[Load world, validate via gz sim GUI]
    F -- Yes --> H[Implement custom gz-sim system plugin in C++]
    H --> I[Build shared library via CMake]
    I --> J[Reference plugin filename/name in SDF &lt;plugin&gt; tag]
    J --> G
    G --> K[Bridge relevant topics via ros_gz_bridge]
    K --> L[Validate sensor output against expected physical behavior]
    L --> M{Meets fidelity requirements?}
    M -- No --> E
    M -- Yes --> N[World and plugin ready for use in test suite]
```

### Sourcing and Sharing Models

- **Gazebo Fuel**: an online repository of community and vendor-contributed models and worlds, referenced directly via URI (`model://` or a Fuel-hosted URL), avoiding the need to author common objects (furniture, industrial equipment, vehicles) from scratch.
- **`GZ_SIM_RESOURCE_PATH`**: environment variable defining local search paths for custom models and worlds, allowing project-specific asset directories to be referenced by short model name in `<include>` tags.

```bash
export GZ_SIM_RESOURCE_PATH=$HOME/my_gazebo_project/models:$GZ_SIM_RESOURCE_PATH
gz sim warehouse_world.sdf
```

### Design Considerations

- **Static vs. dynamic model overhead**: marking non-moving world geometry (`<static>true</static>`) allows the physics engine to skip dynamics computation for those entities, materially reducing computational cost in complex worlds with many fixed structures.
- **Sensor update rate vs. simulation performance trade-off**: high-frequency, high-resolution sensors (e.g., a 3D LiDAR at high point density and update rate) can dominate simulation compute cost; matching simulated sensor rates to the actual target hardware's rate (rather than defaulting to maximum fidelity) keeps simulation performance representative and tractable.
- **Custom plugin thread-safety**: [Inference] system plugins that read/write ECS components across `PreUpdate`/`PostUpdate` phases should avoid assumptions about single-threaded execution, since Gazebo's ECS scheduler may parallelize independent systems; shared mutable state within a plugin should be protected accordingly if accessed from multiple callback registrations.
- **Fuel model licensing and provenance**: community-contributed Fuel models vary in licensing terms and geometric/physical accuracy; models intended for use in fidelity-sensitive testing (e.g., precise collision geometry for grasping) should be inspected rather than assumed accurate out of the box.
- **Plugin API stability across Gazebo versions**: [Unverified] the `gz-sim`/`gz-sensors` plugin API has evolved across named release collections (Fortress, Garden, Harmonic, Ionic); a custom plugin written against one collection's API may require adaptation when migrating to a newer collection, so version-specific API documentation should be consulted during upgrades.

### Related Topics

- Gazebo ECS architecture and system plugin lifecycle
- Gazebo Fuel model repository and asset management
- Physics engine selection and tuning (DART, Bullet, TPE)
- Sensor noise modeling for realistic perception testing
- `ros_gz_bridge` configuration for custom sensor topics
- Photorealistic rendering configuration (OGRE2, ray tracing)