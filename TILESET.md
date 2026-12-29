# Instructions for the tileset PNG and JSON

This document specifies the JSON metadata that accompanies each tileset PNG. The metadata must describe the generated image exactly: for every tileset file `x.png`, a corresponding `x.json` file is required.

## Conventions

- Positions are `[row, column]`, starting at `[0, 0]` in the top-left corner.
- Sizes are always `[height, width]` and pixel coordinates are `[y, x]`, in the same order as positions.
- `size_in_tiles` is `[height, width]`, that is, rows and then columns.
- For tile `[r, c]`, the top-left pixel is at `x = c * width` and `y = r * height`.
- Every tile must use exactly the same square size: `tile_size = [height, width]`, where `height == width`.
- Divide the PNG into a uniform grid using `tile_size`; do not use margins, separations, or grid lines between tiles.
- Use tab characters to indent the JSON file, not spaces.
- Output valid JSON only: use English keys and values, double-quoted strings, no comments, no trailing commas, and no extra text outside the JSON object.

## Tileset PNG file

- Do not include margins, separators, or grid lines between tiles.
- The canvas size must be exact: `height = tile_height * number_of_rows` and `width = tile_width * number_of_columns` pixels.
- Leave every empty cell, and the background around objects, fully transparent (`alpha = 0`). Do not add ground or other background imagery.

## JSON: root fields (required, in this order)

| Field | Type | Description |
|---|---|---|
| `tile_size` | `[height, width]` | Height and width of one tile, in pixels |
| `rows` | integer | Number of rows in the PNG |
| `columns` | integer | Number of columns in the PNG |
| `tiles` | list | One item per occupied cell |
| `animations` | list | One item per animation; use `[]` if there is none |

## JSON: fields of each `tiles` item

Required:

| Field | Type | Description |
|---|---|---|
| `pos` | `[row, column]` | Position of the cell |
| `name` | string | Name describing the drawing; unique per object |
| `type` | string | `"floor"`, `"wall"`, `"object"`, `"building"` or `"decoration"` |
| `size_in_tiles` | `[height, width]` |

For large objects (objects that occupy more than one tile), only the **top-left** tile is specified.

### Optional (omit if not applicable):

| Field | Type | Description |
|---|---|---|
| `base_point` | `[y, x]` | Point where the object touches the ground, in pixels from the object's top-left corner |
| `note` | string | Free-form remarks |

### Transition tiles

A transition tile is a tile that represents the visual change between two areas or terrain types. A transition tile must include the following fields in addition to the required tile fields:

| Field | Type | Description |
|---|---|---|
| `transition` | boolean | Always `true` |
| `tile_top_left` | string | Name of the tile represented by the top-left corner of the transition |
| `tile_top_right` | string | Name of the tile represented by the top-right corner of the transition |
| `tile_bottom_left` | string | Name of the tile represented by the bottom-left corner of the transition |
| `tile_bottom_right` | string | Name of the tile represented by the bottom-right corner of the transition |


- `tile_top_left`, `tile_top_right`, `tile_bottom_left`, and `tile_bottom_right` must each match the `name` of an existing tile item in `tiles`.
- The referenced tiles must occupy the same grid and use the same `tile_size`.
- A non-transition tile must not include `transition` or any of the `tile_top_left`, `tile_top_right`, `tile_bottom_left`, or `tile_bottom_right` fields.


## JSON: fields of each `animations` item (all required)

| Field | Type | Description |
|---|---|---|
| `name` | string | Unique name of the animation |
| `frames` | list of `[row, column]` | Position of each frame, in display order |

Each frame must also be described in `tiles`. If each frame is larger than one tile, list in `frames` only the position of the top-left tile of each frame.

**Example:** an animation with two frames of 2x2 tiles, placed side by side starting at row 4, column 0, has `"frames": [[4, 0], [4, 2]]`. All frames of an animation must have the same size.

## Rules

- Write all keys and values in English.
- List every tile and object drawn, without reusing a name for different objects.
- Do not describe empty cells.
- Objects must not overlap or exceed the image bounds.

## Before delivering

1. Check that the PNG measures exactly `rows * height` by `columns * width` pixels (height x width), with no margin or separation.
2. Check the position and size of each item against the image, including the `"invalid"` cells.
3. Check that every animation frame points to an existing item in `tiles`.
4. Validate the JSON syntax.
