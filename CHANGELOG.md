# Changelog

A place to note what was changed. And maybe why too.

### Zombie Animation Bug

- BUG: Zombie animation flash on multiple zombies
- WHY: the animation was set to loop so when new zombies spawn into the game, they still have the animation playing, or are linked to the one being shot/hit somehow..
- FIX: In the `mob` scene, the `AnimatedSprite2Dz` node, look in the context window for the SpriteFrames tab. There are circular arrows. Uncheck that and it fixed it.

### TileMapLayer Errors

- WHY: The TileMapLayers were not configured properly.
- FIX: texture_region_size should be set to the same as the image size (128x128)

I redone the whole thing otherwise you'd have to go through all of the nodes, of which there were many.

I added a top layer and a bottom layer.
The bottom layer acts as a base layer, and the top layer can be for decorations or different sized tiles.
The top layer can also have partially transparent backgrounds so you can have images that aren't
just solid tiles.

### Separate Timers for Spawn & Gun

- WHY: you want to be able to adjust the enemy spawn & the gun shoot independently, so they need their own timers.

**Amendment**: there was already separate timers I just didn't find the other one until much later.

### Export variables for certain Stats

Look at the inspector for these nodes and there are now settings you can change.
Like Health & Damage Rate in `Player` → `Inspector` → `Player Stats`.

And `Gun` → `Inspector` → `Gun Settings`

- Player
- Gun

### Shoot control & Autofire toggle

Note: additional controls are in `player.gd`

- The Gun now has a value (in the Inspector) for `automatic_gun_shooting` toggle
- `RIGHT_CLICK` will now shoot the gun (if auto is on or off)
- Manual shooting doesn't limit fire rate (but that could be coded)
- `KEY_T` (the T key) will toggle the `automatic_gun_shooting`

**Amendment**: I display the controls in the GameOverUI for now.

### Special actions

- Special actions setup with number keys to select, Space to activate
  - health regeneration
  - immune from damage
  - full heal

The logic is setup, they can be applied when certain loot drops happen,
but is useful to have for debugging/testing the game.

### Player Facing Closest in-range enemy & More

This took a long time!

- The player will now face the closest in range enemy (same direction as shooting)
- The gun only shoots when an enemy is in range
- The player will face movement direction when no enemy in range

### Animation Adjustments

This also took a long time!

- Removed the hitflash animation, and use the AnimatedSprite2D modulate to flash
  - because the hitflash conflicted with the shooting animation
- Use single frame toggling instead of playing animation
  - This gave a better result
  - the AnimatedSprite2D is not good for fine control of animations
  - there are other tools to use (though I haven't tried them yet')

### Player can run

- Hold `Shift` while moving. The player will stop shooting and move faster
- I lowered the base speed from 600 to 400, and when running x1.5

### Kill Count & basic HUD

- The number of kills is tracked in the `player.gd` so can be used in game mechanic/rules
- I added a basic display to show the kills
- The display also shows the currently selected special

### In-world Enemy Count, Essence loot drops

- Count enemies as they spawn & when they are removed
- Display for enemy count (it got to about 200 when my laptop fan started getting loud)
- Essence drops fully implemented & with display
- Essence drops container node to add them to

### Camera Zoom

- The camera can now zoom
- Camera snapping & smoothing
- Current cam Controls:
  - MOUSE_BUTTON_MIDDLE
  - MOUSE_BUTTON_WHEEL_UP
  - MOUSE_BUTTON_WHEEL_DOWN
  - KEY_EQUAL
  - KEY_MINUS
- Controls in GameOverUI display

### Tidied up unused Nodes & refactored healthbar & mobs toggle

- There were a few nodes not being used or unecessarily being used
  - In the player & mobs scenes
- The healthbar wan't setup in a good way
  - The player needs to be centered on their frame (see ASSET_NOTES)
- the `Game` node now has an option to not spawn enemies, useful for debug/testing, and also later for **zombie waves feature**

### Pause Implemented

- Game can now pause
- Reuses the GameOverUI, just changes text & removed retry button

### Rate gated the manual Fire-rate

- Set auto/manual (exclusive) fire on Player node,
  no point having both on because manual will never get a chance to shoot
- Manual shooting is rate-limited

### Player: reframed sprite sheet

- Player idle animation uses a spritesheet now
- Sprite cented in frame & facing right (maybe not perfectly centered)
- Frame is 160x160 to allow the gun to fit after centering

Note: none of the other animations are currently used.
Everything is done with the idle animation frames.
Because theres just 2 frames, no need to play as an animation.

### Lots of new export variables for Inspector

Wrote docstrings for most of them.

Losts of variables for customizing each ones properties/stats:

- Gun
- Bullet
- Player
- Game
- Mobs
