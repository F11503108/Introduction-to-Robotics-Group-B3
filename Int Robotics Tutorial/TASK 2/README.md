# 🔹 Task 2: Stacking Tokens and Blocks

The Epson C3-A600S builds a tower by **interleaving 10 blocks and 10 tokens**. It picks each piece from the infeed and stacks it on top of the previous one, starting with a block.

## 🔄 How it works

```mermaid
flowchart LR
    A["Pick block"] --> B["Place on stack"]
    B --> C["Pick token"]
    C --> D["Place on stack"]
    D --> A
```

Each loop turn stacks **one block, then one token on top of it**. The loop repeats 10 times, so the final tower has 20 pieces.

## 📍 Points used

These points are taught on the robot and saved in the point file:

| Point | Meaning |
|-------|---------|
| `Retract_Safe` | Safe home position, used at start and end |
| `Infeed_Token` / `Infeed_Block` | Where the pieces are picked up |
| `Align_Block` | Base of the tower (the square in the alignment tray) |

To build the tower somewhere else, teach a new point and replace `Align_Block` in the two `Place_Stack` functions.

## 🧩 Functions

| Function | What it does |
|----------|--------------|
| `main` | Turns the motors on, sets speed and acceleration, and goes to `Retract_Safe`. It then runs the stacking loop 10 times (block first, then token). Finally it returns to `Retract_Safe`. |
| `Pick_Infeed_Token(id)` | Goes above the token stack, moves down, closes the gripper (`On 8`), waits 0.5 s, and lifts. |
| `Pick_Infeed_Block(id)` | Same as the token pick, using the block height. |
| `Place_Stack_Block(z)` | Moves above the tower, lowers slowly to height `z`, opens the gripper (`Off 8`), and lifts straight up. |
| `Place_Stack_Token(z)` | Same as the block placement, but for a token. |

## 🔢 The numbers that make it work

**`id` (piece number):** the loop counts down from 9 to 0. The robot takes the **top** piece of each infeed stack first. The pick height is `id × piece height`, so each pick goes a little lower as the stack gets smaller.

**`StackZ` (tower height):** this variable remembers how tall the tower is. It starts at `0`, and after each piece is placed it grows by that piece's height:

```
Block placed  →  StackZ = StackZ + 6
Token placed  →  StackZ = StackZ + 6
```

The next piece is then placed at the new `StackZ`. After all 20 pieces, the tower is about **120 mm** tall (20 × 6 mm).

## ⚙️ Settings you can change

| Variable | Value | Meaning |
|----------|-------|---------|
| `TotalBlocks` / `TotalTokens` | `9` | Count goes from 9 down to 0, so **10 pieces** each |
| `TokenHeight` / `BlockHeight` | `6` | Thickness of each piece in mm |
| `Speed` / `Accel` | `30` | Normal speed |
| `Speed` / `Accel` (placing) | `10` | Slower when lowering onto the tower, then restored |

## 🔌 Gripper control

- `On 8` → close the gripper (grab)
- `Off 8` → open the gripper (release)

