# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**smr2d** is a 2D platformer built with **Godot 4.6** using GDScript and the Forward Plus renderer.

## Running the Project

- Open in Godot 4.6 Editor and press F5 (or Play) to run
- Main scene: `Game/main.tscn`
- No external build system, CI, or test framework — everything runs through the Godot Editor

## Architecture

### Directory Layout

- `Game/Script/` — GDScript source files
- `Game/main.tscn` — Main scene (entry point)
- `Asset/Animations/` — Sprite sheets organized by entity: `Player/`, `Enemy/`, `Other/`
- `Asset/Background/` — Parallax background layers (6 layers + close backgrounds)
- `Asset/Tilemap/` — Tilemap sprite sheet
- `Asset/VFX/` — Visual effect sprites (jump, land, bullet hit, fire)

### Scene Graph (main.tscn)

```
Node2D (root)
├── TileMapLayer (physics-enabled tilemap for level geometry)
└── CharacterBody2D (Player)
    ├── CollisionShape2D (capsule)
    ├── AnimatedSprite2D (unique name %, referenced via %AnimatedSprite2D)
    └── Camera2D (4x zoom, smooth follow)
```

### Physics Layers

| Layer | Name   |
|-------|--------|
| 1     | Level  |
| 2     | Player |
| 3     | Enemy  |

### Input Actions

Defined in `project.godot`: `Left`, `Right`, `Down`, `Jump` (Space), `Shoot` (Q).

## Code Conventions

- GDScript with type hints (e.g., `func _physics_process(delta: float) -> void:`)
- Node references use unique name syntax: `%NodeName`
- Physics constants defined as script-level `const` values
- Player movement uses `CharacterBody2D.move_and_slide()` with manual gravity
