# AGENTS.md

## Overview
Game made with the Godot engine (version 4.8, GDScript language).

## About the game
- Genre: RPG.
- 2D top-down gameplay.
- Uses GDScript for game logic and scripting.

## Folder structure
- `assets/`: images, sounds, and music.
- `scenes/`: scene files (`.tscn`).
- `scripts/`: GDScript scripts (`.gd`).

## Conventions
- File names use snake_case.
- Class names declared with `class_name` use PascalCase.
- Use static typing for variables and functions.
- One script per scene, with the same name as the scene.
- Use English in all file and folder names.
- Use English names for all variables, functions, classes, and other code identifiers.
- Indent with TAB characters, never spaces.
- Always use `self` when reading or modifying a property and when calling a method on the current object.
- Always declare explicit types for variables and constants, including collection element types when applicable.

## Image assets
- All artwork are stored in the `assets/` folder.
- Never create or edit image files; artwork is produced by humans or by another AI, referred to as Designer.
- Read `TILESET.md` before making any tilemap-related changes.
- When creating a scene with tilesets, use one `TileMapLayer` per object type (for example: floor, buildins, objects, and any other type).
- When placing a large tileset object on a TileMapLayer, paint every tile it occupies, not only the top-left tile.
- Fill all the tiles of the floor TileMapLayer.

## How to validate changes
- Validations will be performed by humans.

## Rules
- Never modify, delete, or move the `.godot/` directory or any of its contents.
- Never modify, delete, or move the `.git/` directory or any of its contents.
- Never modify, delete, or move the `.gitignore` file.
- Never modify, delete, or move the `AGENTS.md` file.
- Do not move assets without updating every scene reference to the new location.
- Before renaming a script, check the scenes that use it.