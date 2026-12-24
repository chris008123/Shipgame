# The Last Light

A 2D top-down pixel-art mystery made in Godot 4.7.

The whole story is playable: the village, the forest, the shrine and both endings.

## Play

Open `project.godot` in Godot and press F5.

| Action | Keyboard | Gamepad |
| --- | --- | --- |
| Move | WASD or arrows | Left stick |
| Talk, read, take | E | A |
| Cover the lantern | Shift (hold) | Right trigger |

On a touch screen, drag on the left side to walk and use the USE and COVER buttons.

## Where things are

- `Scripts/story.gd`: all dialogue, and what each object does
- `Scenes/`: one scene per place, all editable in Godot
- `tools/make_audio.py`: makes every sound and piece of music
- `tools/build_scenes.gd`: generated the first scenes. Running it again overwrites edits made in Godot.

## Test

    godot --headless --fixed-fps 60 res://tests/playtest.tscn -- --part=village

Other parts: `forest`, `shrine`, `edges`, `touch`.
