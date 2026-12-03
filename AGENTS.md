# AGENTS.md

## 1. Project Overview

Happy Farm is a cozy 3D animal farming simulation game focused on relaxation, animal care, farm customization, and gradual progression.

The initial version focuses on pig farming. Additional animal species may be introduced in future releases.

## 2. Technology Stack

- Engine: Godot 4.x Stable
- Language: GDScript
- Renderer: Forward+
- Platform: Desktop (macOS and Windows)
- Camera: Isometric 3D
- Game mode: Single-player
- Persistence: Local save files
- Version control: Git
- Asset format: GLB/glTF
- Backend: None
- Database: None

Use the Godot version configured in the existing project.

## 3. Source of Truth

Read only the documentation relevant to the current task.

| Document             | Purpose                           |
| -------------------- | --------------------------------- |
| AGENTS.md            | Development rules                 |
| docs/GAME_DESIGN.md  | Gameplay requirements             |
| docs/SPRINTS.md      | Tickets and implementation status |
| docs/ARCHITECTURE.md | Technical architecture            |
| docs/ASSETS.md       | Asset inventory and licenses      |
| docs/ROADMAP.md      | Release planning                  |

Do not duplicate documentation unnecessarily.

If requirements conflict, follow the latest explicit user instruction and report the conflict.

## 4. Development Principles

- Keep the architecture simple.
- Prefer native Godot features.
- Build working gameplay before introducing abstractions.
- Follow YAGNI, KISS, and DRY where appropriate.
- Avoid premature optimization.
- Avoid unnecessary dependencies.
- Prefer reusable scenes and composition.
- Keep gameplay logic independent from visual assets.
- Use data-driven configuration when multiple entities share behavior.
- Do not introduce multiplayer, networking, databases, or backend services without explicit approval.
- Do not implement unrelated features.

## 5. Project Structure

- assets/: Imported visual and audio assets.
- scenes/: Godot scenes and reusable game entities.
- scripts/: Gameplay and system scripts.
- resources/: Configurable game data.
- docs/: Project documentation.
- tests/: Automated tests and test scenes.

### Assets

- assets/animals/
- assets/buildings/
- assets/environment/
- assets/props/
- assets/textures/
- assets/ui/
- assets/audio/
- assets/licenses/

### Scenes

- scenes/world/
- scenes/animals/
- scenes/buildings/
- scenes/ui/

### Scripts

- scripts/core/
- scripts/camera/
- scripts/animals/
- scripts/systems/
- scripts/ui/

Do not create additional folders unless required by an implemented feature.

## 6. Coding Conventions

### Naming

- Files and folders: snake_case
- Variables and functions: snake_case
- Classes and node names: PascalCase
- Constants: UPPER_SNAKE_CASE
- Signals: snake_case
- Private members: prefix with underscore where appropriate

Examples:

- pig_controller.gd
- animal_data.gd
- farm_camera.gd
- feeding_system.gd
- PigController
- AnimalData
- MAX_HUNGER

### GDScript

- Use typed GDScript where practical.
- Prefer explicit return types.
- Use meaningful variable and function names.
- Keep functions focused on one responsibility.
- Avoid deeply nested conditions.
- Avoid hardcoded resource paths when exported references are more appropriate.
- Use constants or configurable Resources instead of unexplained magic numbers.
- Add comments only when they explain non-obvious behavior.

### Godot Lifecycle

- Use \_ready() for initialization.
- Use \_process() only for frame-dependent behavior.
- Use \_physics_process() for physics-related movement.
- Prefer signals and timers for periodic gameplay updates.
- Avoid expensive operations every frame.
- Avoid repeatedly searching the scene tree.

## 7. Architecture Rules

### Scene Composition

Each major game entity should have a reusable scene.

Examples:

- animal.tscn
- pig.tscn
- pig_barn.tscn
- feeding_trough.tscn
- farm_camera.tscn

Visual models must be replaceable without changing gameplay logic.

Imported GLB scenes should be instantiated inside wrapper scenes rather than modified directly.

### Animal System

Use shared animal behavior where practical.

Species-specific differences should be configured using Godot Resources.

Potential animal configuration fields:

- Species ID
- Display name
- Model scene
- Movement speed
- Maximum hunger
- Maximum thirst
- Growth duration
- Purchase price
- Selling price
- Breeding parameters

Do not create a separate implementation for every animal species unless necessary.

### State Management

Use a simple finite state machine for animal behavior.

Initial states:

- IDLE
- WANDER
- MOVE_TO_FOOD
- EAT
- REST

Additional states should be introduced only when required.

### Global Systems

Use Autoload only for genuinely global responsibilities.

Potential global systems:

- GameState
- TimeSystem
- SaveSystem

Do not introduce all global systems during initial setup.

Avoid using global managers for local entity behavior.

### Communication

- Prefer Godot signals for event-driven communication.
- Prefer explicit references for local dependencies.
- Avoid circular dependencies.
- Avoid a global event bus unless justified.

## 8. Asset Management

- Prefer GLB/glTF models.
- Keep imported source assets separate from gameplay scenes.
- Do not manually modify generated import cache files.
- Do not commit the .godot/ directory.
- Do not import unnecessary ZIP archives or high-poly source files.
- Preserve asset licenses and attribution requirements.
- Record asset sources in docs/ASSETS.md.
- Store original license evidence under assets/licenses/<provider>/ when practical, and use assets/licenses/ATTRIBUTION_TEMPLATE.md for new records.
- Keep CREDITS.md synchronized with verified, user-facing attribution requirements.
- Do not use assets with unclear distribution rights in release builds.

### Target Asset Budgets

These are initial targets, not strict requirements.

| Asset          | Triangle target | Texture         |
| -------------- | --------------: | --------------- |
| Piglet         |    5,000–10,000 | 1K–2K           |
| Adult pig      |    5,000–15,000 | 1K–2K           |
| Large building |    5,000–30,000 | 1K–2K           |
| Tree           |     1,000–5,000 | 1K              |
| Small prop     |       100–2,000 | 512–1K          |
| Fence segment  |         100–500 | Shared material |

Prefer shared meshes, textures, and materials for repeated objects.

High-poly source models must remain outside the runtime asset directory.

## 9. Performance Rules

- Target smooth desktop gameplay.
- Measure performance before optimizing.
- Avoid creating unique materials for identical objects.
- Avoid updating all animal AI decisions every frame.
- Use staggered or periodic simulation updates where appropriate.
- Use NavigationAgent3D when navigation is required.
- Consider LOD, MultiMesh, and visibility ranges when profiling identifies a need.
- Do not add advanced optimization systems before the prototype works.

## 10. Save System Rules

When persistence is implemented:

- Store saves under user://.
- Include a save format version.
- Use stable entity identifiers.
- Save gameplay state rather than runtime node references.
- Validate loaded data.
- Handle missing or corrupted saves gracefully.
- Preserve the previous valid save when possible.
- Do not introduce a database.

## 11. Ticket Workflow

Before implementing a ticket:

1. Read AGENTS.md.
2. Locate the requested ticket in docs/SPRINTS.md.
3. Read the relevant sections of GAME_DESIGN.md.
4. Inspect relevant existing files.
5. Check dependencies and acceptance criteria.
6. Implement only the requested scope.

After implementation:

1. Validate the project.
2. Run relevant tests or test scenes.
3. Check for parser errors and runtime errors.
4. Verify acceptance criteria.
5. Update the ticket status.
6. Record validation results.
7. Report remaining issues.

Do not mark a ticket DONE if required validation has not been completed.

## 12. Ticket Status

Supported statuses:

- TODO
- IN_PROGRESS
- BLOCKED
- REVIEW
- DONE

Use BLOCKED when required assets, information, or dependencies are unavailable.

Use REVIEW when implementation is complete but manual validation is still required.

## 13. Testing Requirements

For every implemented feature:

- Check that affected scripts parse successfully.
- Verify affected scenes load correctly.
- Test the expected gameplay behavior.
- Test relevant edge cases.
- Confirm existing gameplay remains functional.

Use Godot headless validation when available.

Do not claim tests passed if they were not executed.

Document any required manual testing.

## 14. Git Rules

- Preserve existing user changes.
- Do not overwrite unrelated files.
- Do not revert unrelated changes.
- Do not delete assets without approval.
- Do not commit generated cache files.
- Preserve Godot resource UID files where applicable.
- Keep changes focused on the requested ticket.
- Do not commit or push unless requested.

Suggested commit format:

feat(GAME-001): initialize project foundation

fix(GAME-012): correct animal navigation

docs(GAME-003): update development documentation

## 15. AI Context and Token Efficiency

- Do not scan the entire repository for every ticket.
- Read only relevant files and documentation sections.
- Use targeted searches.
- Avoid repeatedly printing unchanged files.
- Avoid duplicating documentation.
- Avoid unnecessary code generation.
- Do not regenerate existing systems.
- Prefer small, focused changes.
- Keep implementation summaries concise.
- Stop when the requested acceptance criteria are satisfied.

## 16. Definition of Done

A ticket is DONE only when:

- All required acceptance criteria are satisfied.
- Relevant scripts and scenes are valid.
- Required tests have passed.
- No known blocking errors remain.
- Documentation is updated where necessary.
- No unrelated changes were introduced.

## 17. Implementation Report

At the end of each task, report:

- Ticket ID
- Implementation summary
- Files created or modified
- Validation performed
- Acceptance criteria status
- Known limitations or blockers
- Suggested next ticket

Do not hide incomplete work.

## 18. Current Project Direction

The immediate goal is a playable pig farming prototype containing:

- A small 3D farm environment
- A controllable isometric camera
- Imported pig models
- Basic animal animation
- Autonomous animal movement
- Feeding interaction
- Basic animal status UI

Prioritize a playable, visually pleasing prototype before implementing advanced farming systems.
