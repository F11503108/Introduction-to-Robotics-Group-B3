# 🔹 Task 1: Pick and Place with Alignment Correction

The Epson C3-A600S picks **3 tokens and 3 blocks** from the infeed, corrects their alignment at an alignment station, and places each one in its matching hole in the tray.

## 🔄 How it works

```mermaid
flowchart LR
    A[Pick from infeed] --> B[Align] --> C[Place in tray]
    C -->|next piece| A
```

The program does all **tokens first**, then all **blocks**.

## 📍 Points used

These points are taught on the robot and saved in the point file:

| Point | Meaning |
|-------|---------|
| `Retract_Safe` | Safe home position, used at start and end |
| `Infeed_Token` / `Infeed_Block` | Where the pieces are picked up |
| `Align_Token` / `Align_Block` | Alignment station |
| `Tray_Token` / `Tray_Block` | First hole in the tray for each piece type |

## 🧩 Functions

| Function | What it does |
|----------|--------------|
| `main` | Turns the motors on, sets speed and acceleration, and goes to `Retract_Safe`. It then loops over every token and then every block, calling pick → align → place for each. Finally it returns to `Retract_Safe`. |
| `Pick_Infeed_Token(id)` | Goes above the token stack, moves down, closes the gripper (`On 8`), waits 0.5 s, and lifts. |
| `Alignment_Token(id)` | Slows the robot down, then pushes the token against the alignment fixture to square it up. It releases, moves it, and grabs it again. Speed returns to normal at the end. |
| `Place_Tray_Token(id)` | Moves above the correct hole, goes down, opens the gripper (`Off 8`), and lifts. |
| `Pick_Infeed_Block(id)` | Same as the token pick, using the block heights. |
| `Alignment_Block(id)` | Same idea as the token alignment, but with a longer sequence of moves because the block must be aligned in both X and Y. |
| `Place_Tray_Block(id)` | Places the block in its hole at low speed, then lifts straight up so it doesn't hit the edges of the hole. |

## 🔢 The `id` number

`id` is the piece number. The loops count **down** (`2, 1, 0`), which does two things:

- **Picking:** the robot takes the **top** piece of the stack first. The height is `id × TokenHeight` (or `BlockHeight`), so each pick goes lower as the stack shrinks.
- **Placing:** each piece moves over by `30 mm × id` in X, so every piece lands in a different hole.

## ⚙️ Settings you can change

| Variable | Value | Meaning |
|----------|-------|---------|
| `TotalTokens` / `TotalBlocks` | `2` | Count goes from 2 down to 0, so **3 pieces** each |
| `TokenHeight` / `BlockHeight` | `6` | Thickness of each piece in mm, used to find the stack height |
| `Speed` / `Accel` | `30` | Normal speed |
| `Speed` / `Accel` (alignment) | `10` | Slower for precision, then restored to normal |

## 🔌 Gripper control

- `On 8` → close the gripper (grab)
- `Off 8` → open the gripper (release)
