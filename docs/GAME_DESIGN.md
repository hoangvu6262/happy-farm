# Happy Farm — Game Design Document

Version: 1.0
Status: Initial Design
Genre: Cozy Farming Simulation
Platform: Desktop
Engine: Godot 4.x

## 1. Game Vision

Happy Farm is a peaceful 3D animal farming simulation game where players raise animals, build beautiful farms, and enjoy a relaxing countryside environment.

The game emphasizes freedom, creativity, gradual progression, and satisfying animal interactions rather than competition or stressful management.

Players should enjoy watching their farms even when they are not actively performing tasks.

## 2. Design Pillars

### 2.1 Relaxation

- No mandatory daily missions.
- No competitive pressure.
- No forced real-time attendance.
- No punishment for taking a break.
- No animal death caused by neglect.
- Peaceful audiovisual presentation.

### 2.2 Living Animals

Animals should appear alive through movement, animation, individual needs, and interactions with their surroundings.

### 2.3 Creative Freedom

Players should eventually be able to customize farm layouts, buildings, fences, decorations, and animal habitats.

### 2.4 Meaningful Progression

Players gradually unlock new animals, buildings, decorations, and farm improvements.

Progression should feel rewarding without requiring excessive grinding.

### 2.5 Visual Satisfaction

The farm should look attractive through consistent models, soft lighting, natural colors, animation, and environmental detail.

## 3. Target Audience

- Players who enjoy cozy games.
- Animal lovers.
- Casual simulation players.
- Players who enjoy building and decorating.
- Players seeking a low-stress gaming experience.

A typical play session may last 10–30 minutes, but longer sessions should remain enjoyable.

## 4. Game Perspective

- Isometric 3D perspective.
- Free camera movement.
- Camera rotation.
- Camera zoom.
- Mouse-based interaction.
- No controllable human character required for the initial release.

The player manages the farm directly through the camera and user interface.

## 5. Core Gameplay Loop

1. Acquire animals.
2. Provide food and water.
3. Observe and care for animals.
4. Animals grow and become happier.
5. Breed or trade animals.
6. Earn money.
7. Improve and expand the farm.
8. Discover new animals and decorations.

Players may ignore economic progression and focus on decorating or observing their animals.

## 6. Game Modes

### 6.1 Normal Mode

The primary game mode.

- Limited starting money.
- Animal care and growth.
- Building purchases.
- Gradual progression.
- Trading and breeding.

### 6.2 Sandbox Mode

Future feature.

- Unlimited or configurable money.
- Optional animal needs.
- All decorations available.
- Free building and customization.

## 7. Initial Farm

The player starts with:

- A small farm area.
- One pig shelter.
- One fenced enclosure.
- Two piglets.
- One feeding trough.
- One water trough.
- A small supply of food.
- Starting money.

Initial map size target: approximately 50 × 50 metres.

The prototype may use a fixed farm layout.

## 8. World System

### 8.1 Environment

The world should include:

- Grass terrain.
- Dirt paths.
- Trees.
- Bushes.
- Flowers.
- Rocks.
- Farm buildings.
- Fenced animal enclosures.
- Mud areas.
- Optional decorative pond.

### 8.2 World Expansion

Future versions may allow players to purchase adjacent land.

Expansion should unlock additional space without requiring a completely new map.

### 8.3 World Boundaries

Animals must remain within accessible farm areas.

The camera must have configurable movement and zoom limits.

## 9. Camera System

Supported controls:

| Input                | Action             |
| -------------------- | ------------------ |
| W/A/S/D              | Pan camera         |
| Arrow keys           | Pan camera         |
| Mouse wheel          | Zoom               |
| Q/E                  | Rotate             |
| Middle mouse drag    | Pan                |
| Left click           | Select entity      |
| Right click / Escape | Cancel or deselect |

Requirements:

- Smooth movement.
- Configurable movement speed.
- Configurable zoom limits.
- Configurable map boundaries.
- Frame-rate-independent movement.
- Camera input should not interfere with UI interaction.

## 10. Animal System

### 10.1 Supported Species

Initial release:

- Pig

Future species:

- Chicken
- Duck
- Cow
- Sheep
- Goat
- Rabbit

### 10.2 Animal Attributes

Each animal may contain:

- Unique ID
- Species
- Name
- Sex
- Age
- Growth stage
- Hunger
- Thirst
- Happiness
- Energy
- Health
- Cleanliness
- Position
- Current behavior
- Visual variant

Only attributes required by the current sprint should be implemented.

### 10.3 Initial Attribute Scale

Needs and status values use a normalized range of 0–100.

- Hunger: 0 means not hungry; 100 means very hungry.
- Thirst: 0 means not thirsty; 100 means very thirsty.
- Happiness: 0 means unhappy; 100 means very happy.
- Energy: 0 means exhausted; 100 means fully rested.
- Health: 0 means poor condition; 100 means excellent condition.
- Cleanliness: 0 means dirty; 100 means clean.

Animals cannot die from neglected needs.

### 10.4 Animal Selection

Clicking an animal should display its information.

The information panel may include:

- Name
- Species
- Age
- Growth stage
- Hunger
- Happiness
- Available interactions

Selected animals should have a visible selection indicator.

### 10.5 Animal Interactions

Initial interactions:

- Select
- Feed
- Rename

Future interactions:

- Pet
- Clean
- Play
- Move to another enclosure
- Breed
- Sell

## 11. Animal Behavior

### 11.1 Initial Behavior States

IDLE:

Animal stands still and plays an idle animation.

WANDER:

Animal selects a reachable destination and moves toward it.

MOVE_TO_FOOD:

Animal navigates toward an available feeding location.

EAT:

Animal consumes food and reduces hunger.

REST:

Animal stops moving and recovers energy when the energy system is implemented.

### 11.2 Future Behavior States

- MOVE_TO_WATER
- DRINK
- SLEEP
- PLAY
- SOCIALIZE
- MUD_BATH
- BREED
- FOLLOW

### 11.3 Behavior Rules

- Animals should not constantly move.
- Animals should alternate between movement and idle behavior.
- Animals should avoid obstacles where practical.
- Animals should remain inside accessible areas.
- Animals should not overlap excessively.
- Failed navigation should recover gracefully.
- Behavior should be readable through animation.

### 11.4 Animation Requirements

Initial animations:

- Idle
- Walk
- Eat
- Rest or Sleep

Optional animations:

- Run
- Drink
- Play
- Happy
- Mud bath

If an animation is unavailable, use a documented temporary fallback.

## 12. Feeding System

### 12.1 Food Types

Initial food:

- Standard pig feed

Future food:

- Corn
- Vegetables
- Premium feed
- Species-specific feed

### 12.2 Feeding Interaction

Players can add food to a feeding trough.

The trough contains:

- Capacity
- Current food amount
- Food type
- Feeding interaction points

Hungry animals should attempt to access an available trough.

Eating consumes food and reduces hunger.

Food amounts must not become negative.

### 12.3 Empty Trough

When no food is available:

- Animals return to another valid behavior.
- The UI may indicate that food is required.
- Animals remain alive.
- Growth may slow until needs improve.

## 13. Water System

Water troughs provide drinking locations.

Initial implementation may use a simple refillable water supply.

Future improvements:

- Automatic water supply.
- Water storage.
- Water distribution.
- Multiple drinking locations.

## 14. Growth System

### 14.1 Growth Stages

- Baby
- Juvenile
- Adult

Animals progress through stages based on in-game time and care.

Growth should be visible through model scaling or model replacement.

### 14.2 Growth Rules

- Adequate food supports growth.
- Poor care may slow growth.
- Growth must not reverse.
- Adult animals stop normal growth.
- Visual scaling must preserve valid movement and collision behavior.

### 14.3 Initial Balancing

Prototype growth durations should be short enough to test easily.

Final durations must be configurable and adjusted through playtesting.

## 15. Breeding System

Adult animals may produce offspring when breeding requirements are satisfied.

Potential requirements:

- Compatible species.
- Compatible sex.
- Adult growth stage.
- Sufficient happiness.
- Available enclosure capacity.
- Breeding cooldown.

Breeding must not create uncontrolled population growth.

Players should be able to control whether breeding is enabled.

### 15.1 Genetics

Future feature.

Offspring may inherit:

- Skin color
- Patterns
- Size
- Ear shape
- Rare visual traits

Genetics should initially be cosmetic rather than medically realistic.

## 16. Building System

### 16.1 Building Categories

Animal housing:

- Pig shelter
- Barn
- Chicken coop
- Animal pen

Utility buildings:

- Storage shed
- Feeding station
- Water station
- Silo

Decorations:

- Trees
- Flowers
- Benches
- Lamps
- Rocks
- Paths

### 16.2 Placement

The player selects an object and previews its position before placement.

Requirements:

- Placement preview.
- Grid snapping where appropriate.
- Rotation.
- Collision validation.
- Farm boundary validation.
- Price validation.
- Cancel placement.

Invalid placement should be visually indicated.

### 16.3 Editing

Players should eventually be able to:

- Move objects.
- Rotate objects.
- Remove objects.
- Sell objects.
- Upgrade buildings.

### 16.4 Fences

Fences should support modular placement.

Initial components:

- Straight segment
- Corner
- Gate

Advanced automatic fence connection may be implemented later.

## 17. Economy System

### 17.1 Currency

The game uses one fictional currency: Farm Coins.

No premium currency is required.

### 17.2 Income Sources

- Selling animals.
- Selling farm products in future versions.
- Optional farm achievements.
- Optional market orders.

### 17.3 Expenses

- Buying animals.
- Buying food.
- Building construction.
- Decorations.
- Land expansion.
- Automation upgrades.

### 17.4 Economy Rules

- Currency cannot become negative.
- Invalid purchases must not change game state.
- Prices should be configurable.
- Transactions should be atomic.
- Selling animals should use a non-graphic trading interaction.

## 18. Shop System

Initial shop categories:

- Animals
- Food
- Buildings
- Decorations

The shop displays:

- Item name
- Icon
- Description
- Price
- Availability
- Purchase action

Items may be unlocked through progression.

## 19. Inventory System

The initial inventory stores stackable resources.

Examples:

- Pig feed
- Corn
- Water supplies
- Building materials

Requirements:

- Add resources.
- Remove resources.
- Query quantity.
- Prevent negative quantities.
- Display available resources.

A complex slot-based inventory is not required for the initial release.

## 20. Time System

The game uses an internal simulation clock.

Requirements:

- Pause.
- Normal speed.
- Optional faster simulation speed.
- Configurable day length.
- Consistent simulation updates.

Animal needs and growth must follow simulation time.

Closing the game pauses simulation in the initial release.

Offline progression is optional and deferred.

## 21. Day and Night

Future environmental progression:

- Morning
- Daytime
- Evening
- Night

Visual changes may include:

- Sun direction.
- Light color.
- Ambient intensity.
- Building lights.
- Environmental audio.

The day-night cycle should not make the farm difficult to view.

## 22. Weather System

Future weather types:

- Sunny
- Cloudy
- Light rain
- Fog

Weather should primarily enhance atmosphere.

Destructive storms and severe penalties are outside the initial scope.

## 23. User Interface

### 23.1 Main HUD

Displays:

- Farm Coins
- Food supply
- Simulation time
- Game speed
- Animal count

### 23.2 Animal Panel

Displays selected animal information and available interactions.

### 23.3 Building Menu

Allows players to select buildings, fences, and decorations.

### 23.4 Shop

Allows purchasing animals, food, and available items.

### 23.5 Pause Menu

- Resume
- Save
- Load
- Settings
- Exit

### 23.6 Settings

- Master volume
- Music volume
- Sound effect volume
- Camera sensitivity
- Graphics quality
- Display settings

### 23.7 UI Design

- Soft colors.
- Rounded panels.
- Clear icons.
- Readable typography.
- Minimal screen clutter.
- Consistent button behavior.
- Tooltips for unfamiliar actions.

## 24. Art Direction

### 24.1 Visual Style

Stylized or semi-realistic 3D with a consistent cozy presentation.

### 24.2 Color Palette

- Soft green vegetation.
- Warm brown wood.
- Natural soil colors.
- Soft pink animals.
- Warm sunlight.
- Muted interface colors.

### 24.3 Asset Sources

- Quaternius: Environment and prototype models.
- Sketchfab: Animal models with verified licenses.
- Kenney: UI and supporting assets.
- ambientCG: Terrain and building textures.
- AI-generated assets: Optional, subject to optimization and usage rights.

### 24.4 Visual Quality

Prioritize:

- Consistent scale.
- Smooth animal animation.
- Soft shadows.
- Attractive lighting.
- Natural environment composition.
- Appropriate material quality.

Avoid mixing incompatible art styles.

## 25. Audio Direction

### 25.1 Ambient Audio

- Birds.
- Wind.
- Leaves.
- Rain.
- Countryside ambience.

### 25.2 Animal Audio

- Pig grunts.
- Eating sounds.
- Footsteps.
- Happy animal sounds.

### 25.3 Music

- Calm instrumental music.
- Gentle melodies.
- Optional music playback.
- No stressful audio cues.

### 25.4 UI Audio

- Button clicks.
- Purchase confirmation.
- Placement confirmation.
- Gentle notifications.

## 26. Visual Effects

Potential effects:

- Hearts when animals are happy.
- Sparkles when animals grow.
- Dust during movement.
- Water splashes.
- Mud splashes.
- Rain particles.
- Floating coin indicators.

Effects should remain subtle and avoid excessive screen clutter.

## 27. Save and Load

The save system should preserve:

- Currency.
- Inventory.
- Animal attributes.
- Animal positions.
- Building placement.
- Simulation time.
- Progression state.
- Player settings where applicable.

Requirements:

- Local persistence.
- Versioned save format.
- Manual save.
- Optional autosave.
- Graceful error handling.

## 28. Progression

Potential progression milestones:

- Raise the first adult pig.
- Build a larger enclosure.
- Breed the first piglet.
- Unlock new visual variants.
- Expand the farm.
- Unlock additional animal species.
- Automate feeding.
- Complete decoration collections.

Progression milestones should not be mandatory.

## 29. Automation

Future automation systems:

- Automatic feeders.
- Automatic water supply.
- Food production.
- Resource storage.
- Animal care upgrades.

Automation should reduce repetitive tasks while preserving meaningful player choices.

## 30. Performance Targets

Initial desktop targets:

- Smooth camera movement.
- Stable gameplay with 20 active pigs.
- Target 60 FPS on a defined reference machine.
- Configurable graphics quality.
- No persistent runtime errors.

Later targets:

- 50–100 active animals.
- Larger farms.
- Optimized repeated vegetation.
- Reduced distant simulation cost.

Final performance targets must be validated through profiling.

## 31. Prototype Scope

The first playable prototype must contain:

- One farm map.
- Camera pan, rotation, and zoom.
- Basic environment.
- One pig model.
- At least two pig instances.
- Idle and walking behavior.
- Feeding interaction.
- Animal selection.
- Basic hunger display.

The prototype does not require:

- Breeding.
- Economy.
- Building placement.
- Save/load.
- Day-night cycle.
- Weather.
- Multiple animal species.

## 32. MVP Scope

The first complete MVP includes:

- A playable farm environment.
- Pig care.
- Animal growth.
- Basic breeding.
- Food and water.
- Currency and purchases.
- Animal trading.
- Building placement.
- Basic decoration.
- Save/load.
- Functional UI.
- Basic audio.
- Performance validation.

## 33. Post-MVP Features

- Additional animal species.
- Genetics.
- Farming crops.
- Product production.
- Land expansion.
- Advanced automation.
- Weather.
- Seasonal changes.
- Sandbox mode.
- Achievements.
- Additional maps.

## 34. Out of Scope

The following are not planned for the initial release:

- Multiplayer.
- Online accounts.
- Cloud services.
- Competitive gameplay.
- Combat.
- Animal slaughter mechanics.
- Real-money trading.
- Mandatory daily login.
- Blockchain integration.
- Machine learning animal AI.

## 35. Design Success Criteria

Happy Farm is successful when:

- Players enjoy observing their animals.
- The farm feels peaceful and visually appealing.
- Basic interactions are intuitive.
- Progression is satisfying without pressure.
- The game remains enjoyable during short sessions.
- New content can be introduced without major architectural rewrites.

## 36. Design Change Policy

All balancing values and visual references are provisional.

Changes should be documented when they affect gameplay requirements, technical architecture, or sprint acceptance criteria.
