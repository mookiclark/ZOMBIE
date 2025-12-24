# Developer Notes

## Controls

Controls are a bit scattered. A control autoload script might be a good idea, or unify some other way.

- Control Locations:
  - Basic movement is handled with the Input Map Settings
  - Other player controls handled in the `player.gd`
  - Camera controls handled in the `Player/Camera2D`
  - GameOverUI controls pausing

Autoload InputManager can orchesrate the controls evn when using Input Map.

```
Input Map (settings)
   ↓
InputManager (autoload)
   ↓
Player / Camera / UI
```

### Example

InputManager.gd (autoload):

```
extends Node

enum Context {
	MENU,
	GAMEPLAY,
	CUTSCENE
}

var context := Context.GAMEPLAY

func is_action_pressed(action: String) -> bool:
	if not _action_allowed(action):
		return false
	return Input.is_action_pressed(action)

func is_action_just_pressed(action: String) -> bool:
	if not _action_allowed(action):
		return false
	return Input.is_action_just_pressed(action)

func _action_allowed(action: String) -> bool:
	match context:
		Context.MENU:
			return action.begins_with("ui_")
		Context.GAMEPLAY:
			return not action.begins_with("ui_")
		Context.CUTSCENE:
			return false
	return true
```

Example usage in Camera, Player, UI, etc:

```
if InputManager.is_action_just_pressed("zoom_in"):
	zoom_in()
```

## Code Architecture Suggestions

- **Container Nodes** The enemy units should be placed into a container node when they spawn, instead of adding them directly to the Game scene. Gives you more control.
- **Game manager** or main scene to store game data. Currently player stores some game data like kill count, which will be lost if the player is removed from the scene tree (not a problem now, but likely will later) eg. to show the score after the game ends or similar
- **Move the Camera** the camera might need to be moved out of the player node.

## Zombie Spawn position

- Make them spawn from the buildings instead of just appearing on the grass
- Make them spawn out of the ground with an accompanying animation

## Unused Animations in `Player/AnimatedSprite2D`

- Only idle is used, it contains idle & shoot images
- hitflash, shoot, walk can be removed
- Animations better handled else-wise

## CharacterBody2D motion settings for `move_and_slide()`

- I think these are mis-configured for the perspective of this game
  look into this.
  I think this is what causes the Zombies to get stuck to player.
  Happens when zombie above player?

## Manual shooting aiming

- TODO: Manual shooting needs an auto-aim OR a mouse aim
- TODO: Cycle through targets control, forward & back
