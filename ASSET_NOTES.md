# Asset Notes

ASSET_TODO: resize player sprite onto a larger canvas.
Required for idle animation frames 0 & 1. - `unit_infantry_topdown_idle_v02.png` - `unit_infantry_topdown_shoot_v02.png`

- 160x160 probably good, might be needed so the aiming gun stays in frame after centering
- (PRIORITY)center within frame
- Rotate to face right also worth doing at the same time
- Export as a sprite sheet with both the idle & shoot frames
- (Optionally) create/add flash frames, eg. white flash, red flash, green flash, blue flash
- (Otionally) a bloody/injured frame

- Sprite sheets should be used for animations instead of single files

  - each frame should be the same size in an animation otherwise this might break anything that uses the sprites dimensions for positioning
  - eg. the health bar will look like it moves position

- Terrain tile sheets shouldn't contain duplicates

- Theres a lot of clutter asset files, I don't know if they are all being used.
  There seems to be duplicates.
  Assets should be sheeted up to keep the filesystem clean & organized
  & has performance benefits

- Possibly the filenames are too long (look into this), a naming convention will be useful
