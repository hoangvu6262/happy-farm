# Happy Farm — Sprint Plan

Version: 1.0

## 1. Project Status

- Total sprints: 8
- Total tickets: 64
- Current sprint: Sprint 1
- Current ticket: GAME-001
- Completed tickets: 0
- Project status: Planning

Initial statuses are provisional until the existing project is inspected.

## 2. Ticket Management

### Statuses

- TODO
- IN_PROGRESS
- BLOCKED
- REVIEW
- DONE

### Priorities

- P0: Critical foundation or blocking requirement.
- P1: Required gameplay feature.
- P2: Improvement or supporting feature.
- P3: Optional enhancement.

### Workflow

1. Select a ticket.
2. Verify dependencies.
3. Update status to IN_PROGRESS.
4. Implement the requested scope.
5. Validate acceptance criteria.
6. Update status and validation notes.

Implement one ticket at a time unless explicitly instructed otherwise.

## 3. Sprint Overview

| Sprint | Name | Tickets | Milestone |
|---|---|---|---|
| 1 | Project Foundation | GAME-001–008 | Running project |
| 2 | World & Environment | GAME-009–016 | Farm environment |
| 3 | Animal System | GAME-017–024 | Living animals |
| 4 | Animal Care | GAME-025–032 | Playable prototype |
| 5 | Growth & Breeding | GAME-033–040 | Animal lifecycle |
| 6 | Economy & Building | GAME-041–048 | Core gameplay |
| 7 | UI & Persistence | GAME-049–056 | Feature-complete MVP |
| 8 | Polish & Release | GAME-057–064 | MVP release |

---

# Sprint 1 — Project Foundation

Goal: Establish a clean, runnable Godot project with basic camera controls.

## GAME-001 — Initialize Godot Project

Status: TODO
Priority: P0
Dependencies: None

Tasks:

- Inspect existing project files.
- Confirm Godot 4.x configuration.
- Confirm GDScript usage.
- Configure desktop rendering.
- Verify project opens successfully.

Acceptance criteria:

- Valid project.godot exists.
- Godot opens the project.
- No blocking configuration errors.
- Existing user files are preserved.

## GAME-002 — Project Directory Structure

Status: TODO
Priority: P0
Dependencies: GAME-001

Tasks:

- Create required asset directories.
- Create scene directories.
- Create script directories.
- Create resources, docs, and tests directories.
- Avoid unnecessary empty placeholder scripts.

Acceptance criteria:

- Directory structure follows AGENTS.md.
- Existing directories are preserved.
- No unnecessary dependencies are added.

## GAME-003 — Documentation and Git Setup

Status: TODO
Priority: P0
Dependencies: GAME-002

Tasks:

- Review AGENTS.md.
- Review GAME_DESIGN.md and SPRINTS.md.
- Create or update README.md.
- Create ARCHITECTURE.md.
- Create ASSETS.md.
- Create ROADMAP.md.
- Configure Git ignore rules.
- Document project startup instructions.

Acceptance criteria:

- Required documentation exists.
- .godot/ is ignored.
- Existing documentation is preserved or reconciled.
- Project setup instructions are accurate.

## GAME-004 — Main World Scene

Status: TODO
Priority: P0
Dependencies: GAME-001, GAME-002

Tasks:

- Create scenes/world/main.tscn.
- Add a Node3D root.
- Add world organization nodes.
- Configure the main scene.

Acceptance criteria:

- Pressing Play launches the main scene.
- Scene loads without errors.
- World nodes have clear responsibilities.

## GAME-005 — Placeholder Terrain and Lighting

Status: TODO
Priority: P0
Dependencies: GAME-004

Tasks:

- Create approximately 50 × 50 metre ground.
- Add ground collision.
- Add DirectionalLight3D.
- Add WorldEnvironment.
- Configure procedural sky and shadows.

Acceptance criteria:

- Ground is visible.
- Ground collision exists.
- Lighting and sky render correctly.
- No missing resource errors.

## GAME-006 — Camera Pan and Zoom

Status: REVIEW
Priority: P0
Dependencies: GAME-005

Tasks:

- Create reusable camera rig.
- Configure isometric viewing angle.
- Add keyboard movement.
- Add mouse wheel zoom.
- Add configurable movement and zoom limits.

Acceptance criteria:

- Camera pans smoothly.
- Zoom works within configured limits.
- Movement is frame-rate independent.
- Camera remains within farm boundaries.

In `pig_pen.tscn`, WASD or arrow keys pan, the wheel zooms, and Home resets
the camera. Scene wiring was checked from the files. In-game input and
framing still need verification.

## GAME-007 — Camera Rotation and Mouse Controls

Status: TODO
Priority: P1
Dependencies: GAME-006

Tasks:

- Add Q/E rotation.
- Add middle mouse dragging.
- Configure camera input actions.
- Prepare UI input exclusion behavior.

Acceptance criteria:

- Camera rotates around its focus point.
- Mouse dragging works correctly.
- Camera does not jump unexpectedly.
- Input actions are documented.

## GAME-008 — Foundation Validation

Status: TODO
Priority: P0
Dependencies: GAME-001–007

Tasks:

- Run project validation.
- Test main scene.
- Test camera controls.
- Review Git configuration.
- Update documentation and ticket statuses.

Acceptance criteria:

- Project runs without known blocking errors.
- Camera controls work.
- Foundation is ready for asset integration.
- Validation results are documented.

Sprint exit criteria:

A runnable 3D scene with ground, lighting, sky, and camera controls.

---

# Sprint 2 — World & Environment

Goal: Create an attractive small farm using free or properly licensed assets.

## GAME-009 — Asset Inventory and Import Standards

Status: TODO
Priority: P0
Dependencies: GAME-008

Tasks:

- Document asset naming rules.
- Document GLB import workflow.
- Record asset source and license information.
- Define scale and orientation conventions.
- Review available downloaded assets.

Acceptance criteria:

- ASSETS.md contains an asset inventory format.
- Required asset sources are documented.
- Unverified assets are clearly identified.
- Import standards are defined.

## GAME-010 — Nature Asset Integration

Status: TODO
Priority: P1
Dependencies: GAME-009

Tasks:

- Import selected Quaternius environment assets.
- Select compatible trees, grass, bushes, and rocks.
- Organize imported assets.
- Create reusable environment scenes where necessary.

Acceptance criteria:

- Selected models import successfully.
- Models have consistent scale.
- No missing textures.
- Asset licenses are recorded.

## GAME-011 — Terrain Materials

Status: TODO
Priority: P1
Dependencies: GAME-009

Tasks:

- Import selected terrain textures.
- Create grass material.
- Create dirt material.
- Create mud material.
- Configure texture tiling.

Acceptance criteria:

- Terrain materials render correctly.
- Textures have reasonable resolution.
- Materials are reusable.
- No excessive visual stretching.

## GAME-012 — Farm Layout

Status: TODO
Priority: P1
Dependencies: GAME-010, GAME-011

Tasks:

- Design the initial farm layout.
- Define animal enclosure area.
- Define paths and decoration areas.
- Reserve space for future expansion.

Acceptance criteria:

- Farm layout is readable from the camera.
- Animal area is accessible.
- Farm has adequate open space.
- Layout does not require dynamic construction yet.

## GAME-013 — Pig Shelter and Fence Assets

Status: TODO
Priority: P1
Dependencies: GAME-012

Tasks:

- Import or create placeholder pig shelter.
- Import fence segments.
- Create reusable building scenes.
- Configure appropriate collision.

Acceptance criteria:

- Shelter and fences are visible.
- Animals can be contained by the enclosure.
- Building scale is consistent.
- Imported assets remain replaceable.

## GAME-014 — Farm Props

Status: TODO
Priority: P1
Dependencies: GAME-012

Tasks:

- Import feeding trough.
- Import water trough.
- Import selected farm props.
- Place props in the initial farm.

Acceptance criteria:

- Required props are visible.
- Props have consistent scale.
- Feeding locations can be defined later.
- No unnecessary high-poly assets are imported.

## GAME-015 — Environment Composition

Status: TODO
Priority: P1
Dependencies: GAME-010–014

Tasks:

- Place trees and bushes.
- Add grass and flowers.
- Add rocks and paths.
- Improve lighting and composition.
- Maintain accessible animal areas.

Acceptance criteria:

- Farm has a consistent visual style.
- Environment does not obstruct core gameplay.
- Camera can view the main enclosure.
- No major visual clipping issues.

## GAME-016 — World Validation

Status: TODO
Priority: P0
Dependencies: GAME-009–015

Tasks:

- Validate asset imports.
- Review collision.
- Review camera behavior.
- Measure initial environment performance.
- Update asset inventory.

Acceptance criteria:

- Farm environment loads successfully.
- No missing textures or resources.
- Performance baseline is recorded.
- Environment is ready for animals.

Sprint exit criteria:

A visually coherent 3D farm containing shelter, fences, nature assets, terrain materials, and feeding props.

---

# Sprint 3 — Animal System

Goal: Introduce reusable animated animals with autonomous movement.

## GAME-017 — Pig Model Selection and Import

Status: TODO
Priority: P0
Dependencies: GAME-009

Tasks:

- Review available pig models.
- Verify license and source.
- Inspect triangle count.
- Inspect rig and animations.
- Import selected game-ready model.
- Document missing animation requirements.

Acceptance criteria:

- Pig model imports successfully.
- Model has appropriate scale.
- Runtime model is reasonably optimized.
- License and source are recorded.
- Missing animations are documented.

## GAME-018 — Animal Data Resource

Status: TODO
Priority: P1
Dependencies: GAME-017

Tasks:

- Create reusable AnimalData Resource.
- Define species ID.
- Define display name.
- Define model reference.
- Define movement configuration.
- Create initial pig configuration.

Acceptance criteria:

- Pig data can be edited through Godot Inspector.
- Configuration is separate from runtime state.
- Future species can use the same data structure.

## GAME-019 — Base Animal Scene

Status: TODO
Priority: P0
Dependencies: GAME-017, GAME-018

Tasks:

- Create reusable animal scene.
- Add movement body and collision.
- Add visual model container.
- Add animal controller.
- Assign animal configuration.

Acceptance criteria:

- Animal scene can be instantiated repeatedly.
- Visual model is replaceable.
- Collision matches the animal reasonably.
- Each instance maintains independent runtime state.

## GAME-020 — Animal Animation Controller

Status: REVIEW
Priority: P1
Dependencies: GAME-019

Tasks:

- Configure AnimationPlayer or AnimationTree.
- Connect idle and walking animations.
- Add animation transition logic.
- Document unavailable animations.

Acceptance criteria:

- Idle animation plays while stationary.
- Walking animation plays during movement.
- Transitions are visually acceptable.
- Missing animations have safe fallbacks.

Prototype in `pig_pen.tscn`: four pigs use `idle` and `walk` while following
staggered routes. Trough visits and pauses use `idle` until dedicated animations
are available. Verify playback, facing direction, and transitions in Godot.

## GAME-021 — Navigation Setup

Status: TODO
Priority: P0
Dependencies: GAME-013, GAME-019

Tasks:

- Configure NavigationRegion3D.
- Generate navigation mesh.
- Add NavigationAgent3D to animals.
- Configure reachable enclosure areas.
- Handle unreachable destinations.

Acceptance criteria:

- Animals can navigate inside the enclosure.
- Animals avoid major static obstacles.
- Animals do not intentionally leave valid navigation areas.
- Navigation failures do not freeze the animal permanently.

## GAME-022 — Animal State Machine

Status: TODO
Priority: P1
Dependencies: GAME-020, GAME-021

Tasks:

- Implement IDLE state.
- Implement WANDER state.
- Add configurable idle duration.
- Add random reachable destinations.
- Connect state transitions to animations.

Acceptance criteria:

- Animals alternate between idle and wandering.
- Movement is visually natural.
- Animals do not constantly change direction.
- State transitions are predictable.

## GAME-023 — Animal Spawning and Selection

Status: TODO
Priority: P1
Dependencies: GAME-022

Tasks:

- Create initial animal spawning logic.
- Assign unique animal identifiers.
- Spawn at least two pigs.
- Implement mouse-based animal selection.
- Add selection indicator.

Acceptance criteria:

- Multiple pigs spawn correctly.
- Animal identifiers are unique.
- Clicking a pig selects it.
- Selection does not interfere with camera controls.

## GAME-024 — Animal System Validation

Status: TODO
Priority: P0
Dependencies: GAME-017–023

Tasks:

- Test multiple animal instances.
- Test navigation and animations.
- Test selection.
- Test invalid destinations.
- Record initial animal performance.

Acceptance criteria:

- At least two pigs wander independently.
- No persistent navigation or animation errors.
- Animals remain within intended areas.
- Known asset limitations are documented.

Sprint exit criteria:

A farm containing animated pigs that move independently and can be selected.

---

# Sprint 4 — Animal Care

Goal: Deliver the first playable prototype with feeding and basic animal needs.

## GAME-025 — Simulation Clock

Status: TODO
Priority: P0
Dependencies: GAME-024

Tasks:

- Create a central simulation clock.
- Support pause and resume.
- Provide periodic simulation updates.
- Expose configurable time scale.

Acceptance criteria:

- Simulation can pause.
- Simulation updates are consistent.
- Needs can use simulation time.
- No real-world offline progression occurs.

## GAME-026 — Animal Hunger

Status: TODO
Priority: P1
Dependencies: GAME-025

Tasks:

- Add hunger runtime value.
- Increase hunger using simulation time.
- Clamp hunger between 0 and 100.
- Add configurable hunger thresholds.
- Emit hunger change signals.

Acceptance criteria:

- Hunger increases over simulation time.
- Hunger stops changing when paused.
- Hunger remains within valid bounds.
- Hunger does not cause animal death.

## GAME-027 — Feeding Trough

Status: REVIEW
Priority: P1
Dependencies: GAME-014, GAME-026

Tasks:

- Create feeding trough gameplay scene.
- Add food capacity.
- Add current food amount.
- Add feeding interaction points.
- Implement refill and consumption operations.

Acceptance criteria:

- Food can be added and consumed.
- Food cannot exceed capacity.
- Food cannot become negative.
- Trough exposes available feeding locations.

The prototype troughs have larger reserves. Choose the feed bag in the
top-right toolbar, then click any feed trough below capacity to refill it.
The cursor keeps the selected supply for consecutive refills until canceled.
Manual check: verify the cursor and assess refill frequency in normal play.

## GAME-028 — Feeding Behavior

Status: REVIEW
Priority: P1
Dependencies: GAME-022, GAME-026, GAME-027

Tasks:

- Add MOVE_TO_FOOD state.
- Add EAT state.
- Find available feeding locations.
- Consume food while eating.
- Reduce hunger.
- Handle empty or unavailable troughs.

Acceptance criteria:

- Hungry pigs seek food.
- Eating reduces hunger.
- Trough food decreases correctly.
- Animals recover when food is unavailable.
- Multiple animals do not consume invalid quantities.

All seven pigs are assigned to troughs in the prototype. Pigs reserve a feeding
spot before approaching, use the idle clip while eating, and resume their
routes afterward. Godot 4.7.2 headless: verified that two pigs use their
assigned troughs, finish the feed, and become less hungry. Manual check:
watch pigs resume their routes with empty troughs.

## GAME-029 — Animal Information Panel

Status: REVIEW
Priority: P1
Dependencies: GAME-023, GAME-026

Tasks:

- Create basic animal panel.
- Display animal name.
- Display species.
- Display hunger.
- Add rename interaction.
- Update panel when selection changes.

Acceptance criteria:

- Selecting an animal opens its information.
- Displayed values match runtime state.
- Renaming updates the selected animal.
- Deselecting closes or clears the panel.

The card shows species, fullness, and activity. Edit the name and press Enter
to apply it for the current session. Godot 4.7.2 headless: verified naming,
empty input rejection, switching pigs, and closing the card. Manual check:
verify focus and legibility in the rendered scene. The activity and feeding
tests exit successfully but Godot reports resources still in use at shutdown.

## GAME-030 — Water and Thirst

Status: REVIEW
Priority: P1
Dependencies: GAME-027, GAME-028

Tasks:

- Add thirst attribute.
- Create water trough behavior.
- Add drinking interaction.
- Reduce thirst when drinking.
- Handle unavailable water.

Acceptance criteria:

- Thirst increases over simulation time.
- Animals can access water.
- Drinking reduces thirst.
- Water and thirst remain within valid bounds.

Adult pigs and piglets have separate water troughs that start full. Refill
either trough using the water bucket. The pig card shows thirst and offers
Eat and Drink commands for the selected pig. Each trough serves one pig at
a time and the card explains when a command cannot start.
Manual check: verify trough visibility, mouse interaction, and the pig card
in the rendered scene.

## GAME-031 — Happiness and Rest

Status: REVIEW
Priority: P1
Dependencies: GAME-028, GAME-030

Tasks:

- Add happiness.
- Add energy.
- Implement rest behavior.
- Recover energy while resting.
- Update happiness based on basic care.

Acceptance criteria:

- Animal care influences happiness.
- Animals can rest.
- Values remain within valid bounds.
- Poor care does not cause animal death.

Happiness approaches a score based on hunger, thirst and energy. Tired pigs
rest until their energy recovers, while available food or water takes priority.
The pig card displays both values and a reason when happiness is low.
Godot 4.7.2 headless verified declining happiness with unmet needs, recovery
after care, and returning to activity after resting. Verify the card and rest
pose in the rendered scene before closing the ticket.

## GAME-032 — Playable Prototype Validation

Status: REVIEW
Priority: P0
Dependencies: GAME-025–031

Tasks:

- Test complete feeding loop.
- Test drinking and resting.
- Test animal selection.
- Test pause and resume.
- Test unavailable food and water.
- Review visual experience.

Acceptance criteria:

- Player can observe and care for pigs.
- Animal needs respond correctly.
- Core interactions are understandable.
- No known blocking gameplay errors.
- Prototype milestone is documented.

Godot 4.7.2 headless verified selection and renaming, supply choice and
refills, adult and piglet trough routing, hunger and thirst response,
empty-trough messages, energy recovery, pause/resume, and day/night routes.
The care loop is ready for visual review. In the game window, check cursor
feedback, target picking, the piglet water trough position, and the resting
pose in daylight and at night before closing the milestone.

Sprint exit criteria:

A playable and relaxing pig farming prototype with basic care interactions.

---

# Sprint 5 — Growth & Breeding

Goal: Implement a meaningful animal lifecycle.

## GAME-033 — Animal Age and Growth Data

Status: REVIEW
Priority: P1
Dependencies: GAME-032

Tasks:

- Add animal age.
- Define baby, juvenile, and adult stages.
- Configure growth durations.
- Expose growth progress.

Acceptance criteria:

- Age follows simulation time.
- Growth stages are configurable.
- Growth progress remains valid.

Each pig has a starting age and configurable piglet and juvenile durations.
The default stage thresholds are 9 and 29 development days. GAME-035
separates development from chronological age. The farm clock advances age and growth
progress stays within 0–100%. Godot 4.7.2 headless verified configurable
stage boundaries, ages advancing together, pause/resume, negative time,
and capped growth progress. The pig card shows the countdown to the next
stage. GAME-032 is still in visual review. Model
scaling belongs to GAME-034 and care-based growth to GAME-035.

## GAME-034 — Visual Growth

Status: REVIEW
Priority: P1
Dependencies: GAME-033

Tasks:

- Apply visual growth scaling.
- Update collision appropriately.
- Adjust movement configuration where required.
- Support optional stage-specific models.

Acceptance criteria:

- Animals visibly grow.
- Growth does not break navigation.
- Adult size remains stable.

Piglets and the juvenile interpolate from their scene-authored size to a
configurable adult size as the farm clock advances. The clickable area
follows the model, while floor height and waypoint coordinates stay fixed.
The prototype uses its existing model across all stages. Godot 4.7.2 headless
checks growth, selection area size, ground height and the adult size cap.
Manual review: check spacing at the small troughs and inside the barn after
the pigs reach adult size. Growth based on care belongs to GAME-035.

## GAME-035 — Care-Based Growth

Status: REVIEW
Priority: P1
Dependencies: GAME-031, GAME-033

Tasks:

- Connect hunger and happiness to growth rate.
- Configure minimum growth behavior.
- Prevent reverse growth.
- Add growth completion events.

Acceptance criteria:

- Adequate care supports growth.
- Poor care slows growth appropriately.
- Growth cannot become negative.

The farm clock advances age equally for all pigs. Development advances
separately at 25–100% of the base rate by default, based on fullness,
hydration and happiness. The size and stage use development progress.
The HUD estimates time to the next stage using the current growth rate.
Stage changes play a short scale animation on the pig and queue a named,
centered congratulations notice that closes on click or after ten seconds.
The notice animates a 3D preview and shows both the previous and new stage.
The pig card shows the current stage name alongside the countdown.
It also displays simulated length and weight. Both use the same growth
curve as the stage: piglet below 60 cm and 20 kg, juvenile from those
thresholds, and adult at 135 cm and 110 kg. Model size follows the length
curve and the celebration animation does not affect either measurement.
In a fresh prototype session, Heo con 2 starts one
development day before the juvenile stage, with its basic needs met.
Godot 4.7.2 headless verifies same-age pigs developing at different rates,
no reverse growth, stable adult size, and one completion event. Manual
review: tune the rate over a normal session and check the HUD estimate.

## GAME-036 — Animal Sex and Breeding Eligibility

Status: REVIEW
Priority: P1
Dependencies: GAME-033

Tasks:

- Add animal sex.
- Add breeding eligibility checks.
- Require adult growth stage.
- Add configurable happiness requirement.
- Add breeding cooldown.

Acceptance criteria:

- Ineligible animals cannot breed.
- Eligibility is predictable.
- Breeding can be enabled or disabled.

Each pig has an assigned sex. Only adults can enable breeding on their card.
Candidates must weigh strictly more than 100 kg. The individual check also
requires a configurable happiness threshold
(70% by default), and no remaining cooldown. The default cooldown is six
game days and follows the farm clock. Pair compatibility, capacity and
breeding requests belong to GAME-037. Review the new card layout in-game.

## GAME-037 — Breeding System

Status: REVIEW
Priority: P1
Dependencies: GAME-036

Tasks:

- Implement breeding request.
- Validate compatible animals.
- Validate enclosure capacity.
- Configure offspring delay.
- Prevent duplicate breeding operations.

Acceptance criteria:

- Eligible animals can initiate breeding.
- Invalid requests are rejected.
- Population limits are respected.

The pig card can open a partner picker for an eligible pig. Confirmation
requires two compatible, opted-in adults in the same prototype enclosure.
The farm reserves four piglet places per litter by default, rejects duplicate
requests, and records a gestation of 12 game days. The boar starts cooldown
on confirmation. Headless Godot checks the picker, incompatible and opted-out
pairs, insufficient capacity, duplicate requests, and the due date. Check
the picker visually. GAME-038 materializes the reserved litter at birth.

## GAME-038 — Offspring Spawning

Status: REVIEW
Priority: P1
Dependencies: GAME-037

Tasks:

- Create offspring configuration.
- Assign unique identifiers.
- Spawn offspring at a valid location.
- Initialize baby growth stage.
- Assign initial attributes.

Acceptance criteria:

- Offspring spawn correctly.
- New animals behave independently.
- No duplicate identifiers.
- Offspring use valid navigation areas.

Due litters spawn in reserved batches at clear points in the piglet yard.
Each newborn has an individual ID and parent IDs, starts at age zero, can
be selected or listed in the herd panel, and follows a short individual
yard route. The litter reservation clears after birth and the sow starts
recovery. Godot headless verified due timing, bounds, unique IDs, selection
and independent movement. Check spacing and visibility in the game window.
Newborns use the existing piglet troughs; nursing and beds for the expanded
herd are future work.

## GAME-039 — Lifecycle UI

Status: TODO
Priority: P1
Dependencies: GAME-034, GAME-038

Tasks:

- Display age.
- Display growth stage.
- Display growth progress.
- Display sex.
- Display breeding availability.
- Add breeding interaction.

Acceptance criteria:

- Animal panel reflects lifecycle state.
- Breeding action is enabled only when valid.
- Growth changes are visible to the player.

## GAME-040 — Lifecycle Validation

Status: TODO
Priority: P0
Dependencies: GAME-033–039

Tasks:

- Test complete growth cycle.
- Test breeding restrictions.
- Test offspring spawning.
- Test population limits.
- Test pause behavior.

Acceptance criteria:

- Animals progress from baby to adult.
- Valid breeding produces offspring.
- Population growth remains controlled.
- No blocking lifecycle errors.

Sprint exit criteria:

A functional animal lifecycle from birth through adulthood and breeding.

---

# Sprint 6 — Economy & Building

Goal: Add purchases, animal trading, resource management, and farm customization.

## GAME-041 — Currency System

Status: TODO
Priority: P0
Dependencies: GAME-040

Tasks:

- Create Farm Coins balance.
- Implement credit and debit operations.
- Validate transactions.
- Configure starting money.

Acceptance criteria:

- Currency updates correctly.
- Invalid transactions are rejected.
- Balance cannot become negative.

## GAME-042 — Resource Inventory

Status: TODO
Priority: P1
Dependencies: GAME-041

Tasks:

- Create resource definitions.
- Store stackable quantities.
- Implement add and remove operations.
- Integrate food resources.

Acceptance criteria:

- Resource quantities are accurate.
- Invalid removal is rejected.
- Feeding can consume stored resources.

## GAME-043 — Shop and Purchasing

Status: TODO
Priority: P1
Dependencies: GAME-041, GAME-042

Tasks:

- Create shop item definitions.
- Add food purchasing.
- Add animal purchasing.
- Validate price and capacity.
- Implement basic shop UI.

Acceptance criteria:

- Valid purchases succeed.
- Invalid purchases do not change state.
- Purchased animals receive unique identifiers.
- Purchased food enters inventory.

## GAME-044 — Animal Trading

Status: TODO
Priority: P1
Dependencies: GAME-043

Tasks:

- Configure animal selling prices.
- Calculate value based on growth stage.
- Add selling confirmation.
- Remove sold animals safely.
- Credit currency.

Acceptance criteria:

- Animals can be sold.
- Currency is credited once.
- Sold animals are removed from selection and simulation.
- Invalid selling requests are rejected.

## GAME-045 — Building Data and Catalog

Status: TODO
Priority: P1
Dependencies: GAME-041

Tasks:

- Create BuildingData Resource.
- Define building IDs.
- Define scene references.
- Define prices and placement footprints.
- Create initial building catalog.

Acceptance criteria:

- Buildings are data-driven.
- Catalog includes shelter, fence, trough, and decorations.
- New buildings can be added through configuration.

## GAME-046 — Building Placement

Status: TODO
Priority: P0
Dependencies: GAME-045

Tasks:

- Implement placement preview.
- Implement grid snapping.
- Add rotation.
- Validate boundaries and collision.
- Validate purchase price.
- Add confirm and cancel actions.

Acceptance criteria:

- Valid objects can be placed.
- Invalid positions are indicated.
- Canceling does not consume money.
- Successful placement deducts the correct amount.

## GAME-047 — Building Editing and Decoration

Status: TODO
Priority: P1
Dependencies: GAME-046

Tasks:

- Add building selection.
- Add move and rotate actions.
- Add removal or selling.
- Add decorative objects.
- Prevent invalid changes to occupied areas.

Acceptance criteria:

- Players can customize the farm.
- Invalid editing actions are rejected.
- Navigation remains valid or is safely refreshed.
- Existing animals are not trapped by placement.

## GAME-048 — Economy and Building Validation

Status: TODO
Priority: P0
Dependencies: GAME-041–047

Tasks:

- Test purchases and sales.
- Test inventory operations.
- Test building placement.
- Test invalid transactions.
- Test navigation after building changes.
- Review gameplay balance.

Acceptance criteria:

- Players can earn and spend money.
- Players can acquire animals and food.
- Players can customize the farm.
- No negative currency or resource quantities.
- Core gameplay loop is functional.

Sprint exit criteria:

A functional farming game with animal care, breeding, trading, purchases, and building placement.

---

# Sprint 7 — UI & Persistence

Goal: Complete the user experience and preserve game progress.

## GAME-049 — UI Theme and Asset Integration

Status: TODO
Priority: P1
Dependencies: GAME-048

Tasks:

- Import selected Kenney UI assets.
- Configure Godot Theme.
- Configure typography.
- Standardize buttons and panels.
- Record licenses.

Acceptance criteria:

- UI uses a consistent theme.
- Text is readable.
- Buttons have appropriate interaction states.
- Asset sources are documented.

## GAME-050 — Main HUD

Status: TODO
Priority: P1
Dependencies: GAME-049

Tasks:

- Display currency.
- Display food inventory.
- Display animal count.
- Display simulation time.
- Add pause and speed controls.

Acceptance criteria:

- HUD reflects current game state.
- Controls work correctly.
- HUD does not obstruct primary gameplay.

## GAME-051 — Shop and Building Menu Improvements

Status: TODO
Priority: P1
Dependencies: GAME-049

Tasks:

- Organize shop categories.
- Add item icons.
- Display item prices.
- Add building selection menu.
- Add clear validation feedback.

Acceptance criteria:

- Players can find available items.
- Invalid purchases have understandable feedback.
- Building menu integrates with placement mode.

## GAME-052 — Animal Panel Improvements

Status: TODO
Priority: P1
Dependencies: GAME-039, GAME-049

Tasks:

- Display animal needs.
- Display growth progress.
- Display breeding availability.
- Add care actions.
- Add trading confirmation.

Acceptance criteria:

- Animal information is accurate.
- Actions reflect eligibility.
- UI updates when animal state changes.

## GAME-053 — Save System

Status: TODO
Priority: P0
Dependencies: GAME-048

Tasks:

- Define versioned save format.
- Serialize animal state.
- Serialize building state.
- Serialize inventory and currency.
- Serialize simulation time.
- Write save files under user://.
- Preserve previous valid save where practical.

Acceptance criteria:

- Current farm can be saved.
- Save data contains required gameplay state.
- Save format has a version.
- Save failures are handled safely.

## GAME-054 — Load System

Status: TODO
Priority: P0
Dependencies: GAME-053

Tasks:

- Validate save data.
- Restore buildings.
- Restore animal state.
- Restore inventory and currency.
- Restore simulation time.
- Handle missing or corrupted saves.

Acceptance criteria:

- Saved farm can be restored.
- Entity identifiers remain valid.
- Restored animals behave correctly.
- Invalid save files do not crash the game.

## GAME-055 — Main Menu, Pause Menu and Settings

Status: TODO
Priority: P1
Dependencies: GAME-050, GAME-054

Tasks:

- Create main menu.
- Add new game.
- Add continue game.
- Add pause menu.
- Add manual save and load.
- Add basic settings.
- Add exit action.

Acceptance criteria:

- Player can start and resume a farm.
- Pause menu works.
- Save and load are accessible.
- Settings persist where appropriate.

## GAME-056 — Persistence and UI Validation

Status: TODO
Priority: P0
Dependencies: GAME-049–055

Tasks:

- Test all primary UI interactions.
- Test save and load.
- Test corrupted save handling.
- Test repeated game sessions.
- Test UI input exclusion.
- Verify restored gameplay state.

Acceptance criteria:

- Farm progress persists between sessions.
- Primary menus are functional.
- No known blocking UI or persistence errors.
- MVP features are complete.

Sprint exit criteria:

A feature-complete MVP with functional menus, UI, and local persistence.

---

# Sprint 8 — Polish & Release

Goal: Improve presentation, performance, reliability, and release readiness.

## GAME-057 — Lighting and Visual Polish

Status: TODO
Priority: P1
Dependencies: GAME-056

Tasks:

- Refine sunlight and shadows.
- Adjust ambient lighting.
- Refine material consistency.
- Improve environment composition.
- Add subtle post-processing where appropriate.

Acceptance criteria:

- Farm has a coherent visual presentation.
- Animals remain clearly visible.
- Visual changes do not cause unacceptable performance regression.

## GAME-058 — Ambient Audio and Music

Status: TODO
Priority: P1
Dependencies: GAME-056

Tasks:

- Add countryside ambience.
- Add animal sounds.
- Add gentle background music.
- Configure audio buses.
- Add volume controls.
- Document audio licenses.

Acceptance criteria:

- Audio supports a relaxing atmosphere.
- Volume controls work.
- Audio assets have verified usage rights.

## GAME-059 — Interaction Effects and Feedback

Status: TODO
Priority: P2
Dependencies: GAME-056

Tasks:

- Add feeding feedback.
- Add growth effects.
- Add happiness indicators.
- Add placement feedback.
- Add gentle UI sounds.

Acceptance criteria:

- Important actions provide understandable feedback.
- Effects remain subtle.
- No persistent particle or audio leaks.

## GAME-060 — Day and Night Cycle

Status: REVIEW

The skip button next to the clock is enabled at night and advances the
simulation clock to 06:00, including pig age and development.
Priority: P2
Dependencies: GAME-025, GAME-057

Tasks:

- Connect sunlight to simulation time.
- Configure morning, daytime, evening, and night.
- Adjust ambient lighting.
- Add optional building lights.

Acceptance criteria:

- Lighting transitions smoothly.
- Farm remains readable at night.
- Cycle follows simulation time.

This ticket may be deferred without blocking the MVP release.

The pig pen prototype starts at 08:00 and runs a full day every 180 seconds.
Pigs use the barn doorway at 19:00 and return to the yard at 06:00. The clock
pauses with the game. In-game light levels, doorway clearance, and the
headless cycle test still need verification.

## GAME-061 — Performance Profiling and Optimization

Status: TODO
Priority: P0
Dependencies: GAME-057–059

Tasks:

- Define reference test hardware.
- Measure baseline performance.
- Test with at least 20 active pigs.
- Inspect CPU and GPU bottlenecks.
- Optimize identified issues.
- Review texture and geometry budgets.

Acceptance criteria:

- Performance measurements are documented.
- Major identified bottlenecks are addressed.
- Target performance is met or remaining limitations are explicitly reported.
- Gameplay remains correct after optimization.

## GAME-062 — Gameplay Balancing

Status: TODO
Priority: P1
Dependencies: GAME-056

Tasks:

- Review food consumption.
- Review growth duration.
- Review breeding cooldown.
- Review purchase and selling prices.
- Review starting resources.
- Adjust configurable values.

Acceptance criteria:

- Initial progression is understandable.
- Players are not forced into excessive grinding.
- Core gameplay remains relaxing.
- Balancing values are documented.

## GAME-063 — Regression Testing

Status: TODO
Priority: P0
Dependencies: GAME-057–059, GAME-061, GAME-062

Tasks:

- Test new game.
- Test animal care.
- Test breeding.
- Test trading.
- Test building placement.
- Test save and load.
- Test settings.
- Test extended gameplay session.
- Review known bugs.

Acceptance criteria:

- No known release-blocking defects.
- Required gameplay flows work.
- Known non-blocking issues are documented.
- Regression results are recorded.

## GAME-064 — MVP Export and Release

Status: TODO
Priority: P0
Dependencies: GAME-063

Tasks:

- Configure desktop export presets.
- Export supported desktop builds.
- Test exported builds where available.
- Review asset redistribution rights.
- Include required license notices.
- Update README.md.
- Create release notes.
- Document platform-specific limitations.

Acceptance criteria:

- At least one desktop release build is verified.
- Unsupported or untested platforms are explicitly documented.
- Release includes required license notices.
- No known release-blocking issues.
- MVP release milestone is documented.

Sprint exit criteria:

A tested and exportable desktop MVP.

---

# 4. Post-MVP Backlog

These features are not part of the initial 64-ticket implementation.

- Additional animal species.
- Animal genetics.
- Rare animal variants.
- Crop farming.
- Farm product production.
- Advanced animal social behavior.
- Weather system.
- Seasonal changes.
- Land expansion.
- Automatic feeders.
- Automatic water supply.
- Advanced building upgrades.
- Sandbox mode.
- Achievements.
- Multiple farm maps.
- Optional offline progression.
- Advanced graphics settings.
- Additional localization.

Create detailed tickets only when these features are approved.

# 5. Progress Tracking

| Sprint | Total | Done | Status |
|---|---:|---:|---|
| Sprint 1 | 8 | 0 | TODO |
| Sprint 2 | 8 | 0 | TODO |
| Sprint 3 | 8 | 0 | TODO |
| Sprint 4 | 8 | 0 | TODO |
| Sprint 5 | 8 | 0 | TODO |
| Sprint 6 | 8 | 0 | TODO |
| Sprint 7 | 8 | 0 | TODO |
| Sprint 8 | 8 | 0 | TODO |
| Total | 64 | 0 | 0% |

# 6. Ticket Completion Record

For every completed ticket, append or update:

- Ticket ID:
- Completion date:
- Implementation summary:
- Files changed:
- Validation performed:
- Acceptance criteria:
- Known limitations:
- Final status:

# 7. Next Action

Inspect the existing project and begin GAME-001.

Do not begin later gameplay systems until their required dependencies are complete.
