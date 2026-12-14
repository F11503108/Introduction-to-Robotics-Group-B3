# 🔹 Task 3: Chess Robot (Human vs Machine)

A human plays chess against the Epson C3-A600S. The human enters a move on a **Weintek MT8072iP HMI**, **Stockfish** (in a Python script) calculates the best reply, and the robot plays it on a real board using a **3D-printed adapter** on the Chelic gripper. The HMI also shows the game status and keeps a record of the moves.

## 🔄 How it works

```mermaid
flowchart LR
    A["Human enters move on HMI"] --> B["Robot program sends it to Python"]
    B --> C["Stockfish calculates reply"]
    C --> D["Robot moves the piece"]
    D --> A
```

## 🧱 The three parts

| Part | Role | Connection |
|------|------|------------|
| 🦾 Robot program (`main.prg`) | Controls the game flow and moves the pieces | Runs in Epson RC+ 5.0 |
| 🐍 Python script | Checks the human move and asks Stockfish for the reply | TCP port `5050` |
| 🖥️ Weintek MT8072iP HMI | Human input, game status and move record | TCP port `5051` |

## 📍 Pallets (the chess board and the graveyard)

The robot uses Epson **Pallets**, which turn a few taught corner points into a grid of positions.

| Pallet | Meaning | Taught points |
|--------|---------|---------------|
| `Pallet 1` | Chess board, 8 x 8 = 64 squares | `P1` = A1, `P2` = H1, `P3` = A8 |
| `Pallet 2` | Graveyard for captured pieces, 8 x 2 = 16 slots | `P4`, `P5`, `P6` (corners) |

Squares are numbered **1 to 64**, row by row starting at A1:

```
A1 = 1,  B1 = 2,  ...  H1 = 8,
A2 = 9,  B2 = 10, ...  H8 = 64
```

## 📨 Messages

**HMI → Robot** (the human's move):

| Message | Meaning |
|---------|---------|
| `MOVE,05,21` | Move from square 5 to square 21 (two digits each, 01 to 64) |
| `QUIT` | End the game |

**Robot → Python:** the human move as coordinates, for example `E1E3`.

**Python → Robot** (the answer):

| Message | Meaning |
|---------|---------|
| `ERROR` | The human move was illegal |
| `FIN` | The game is over and the human won |
| 5 characters, for example `XD7D5` | Robot move. The first character is `X` if it captures a piece. The next four characters are the origin and destination squares. |
| Same move ending in `#` | Robot move that gives checkmate |

**Robot → HMI** (sent every 0.3 s): `state,robot move,captured count,message`

| State | Meaning |
|-------|---------|
| `0` | Game ended |
| `1` | Human's turn |
| `2` | Stockfish is thinking |
| `3` | Robot is moving |
| `4` | Error (illegal move or bad input) |

## 🧩 Functions

| Function | What it does |
|----------|--------------|
| `main` | Sets up the pallets, opens both connections, waits for Python and the HMI, and then runs the game loop until the game ends. |
| `ComHMI` | Background task that is the only one using the HMI port. Every 0.3 s it sends the current status to the HMI and reads any new command. |
| `ActualizarHMI` | Saves the new state, robot move, captured count and message so `ComHMI` can send them. |
| `PalletToStr$` | Converts a square number (1 to 64) to a coordinate such as `E3`. |
| `StrToPallet` | Converts a coordinate such as `E3` back to a square number. |
| `MovePiece` | Picks a piece from one pallet position and places it at another, going above each position before moving down. |
| `DiscardPiece` | Moves a captured piece from the board to the next free slot in the graveyard. |
| `BailecitoMate` | Victory dance after a checkmate: wrist turns, side-to-side moves and little hops. |

## 🎮 One turn, step by step

1. The state is `1` and the HMI shows "Your turn".
2. The human selects origin and destination, and the HMI sends `MOVE,xx,yy`.
3. The robot converts the numbers to coordinates and sends them to Python (state `2`).
4. Python answers with `ERROR`, `FIN` or the robot's move.
5. If the move captures a piece, the robot first removes the captured piece to the graveyard with `DiscardPiece`.
6. The robot moves its piece with `MovePiece` (state `3`).
7. If the answer ends with `#`, the robot does its victory dance and the game ends.
8. Otherwise the loop goes back to step 1.

## 🔌 Gripper control

- `On 11` → close the gripper (grab the piece)
- `Off 11` → open the gripper (release the piece)




## Project Log — November 13

### Robot Controller and Simulator Compatibility
- RC+ 5.0, the only version currently compatible with the physical robot controller, does not establish a real TCP/IP socket connection with the virtual controller used by the simulator. It only simulates the connection.
- Testing with the simulator requires migrating the project to RC+ 7.0, which supports establishing the connection.
- A project import and migration process is available. Compatibility when migrating the project back to RC+ 5.0 still needs to be verified.

### Gripper Control
- The current `Move piece` functions move the gripper tip to the specified coordinates but do not activate its I/O port.
- The gripper still needs to be designed and built.

### Board and Print Feasibility
- Verify whether the 200 × 200 mm board provides enough room for the pieces and sufficient clearance for the gripper to move without collisions.
- Determine whether the board can be printed as a single piece or must be divided into sections.
- Confirm whether the printer used by T.A. can accommodate the required dimensions.

### Chess Pieces
- The chess pieces have been modeled, but their diameters vary considerably relative to their height.
- Find a visually appealing design that maintains a consistent cross-section of at least **X mm**, avoids excessive height, and does not interfere with the gripper.

## Project Log — November 29

### Robot controller migration
- The entire code main.prg, points, and local coordinates has been migrated to RC +5.0, but it is uncertain if it will work properly using the real robot.

### Board changes and gripper adjustments
- A prefabricated chess board was adquired to save time in 3d printing, it contains a magnetized surface that combined with the magnets on the base of the pieces allows more precision in each position 
  its measurements are, 21 x 21 cm, with an approx. of 26.25 mm per block, giving space to the arm to move precisely. 
- To ensure a smooth grip of each piece, considering that each has a diferent base diameter. the base of the pieces will be modified and a gripper capable of attach them from there with an approximation of a diameter of 10mm per piece.

## Project Log — December 8

### Completed
* **Software Migration:** The project was successfully migrated from **EPSON RC+ 7.0** to **EPSON RC+ 5.0**, maintaining full functionality without requiring changes to the TCP/IP port configurations.
* **Hardware / Gripper:** The custom gripper jaws were 3D-printed and successfully installed on the pneumatic gripper.

### Pending / Next Steps
* **Gripping Tests:** Evaluate and calibrate the gripping force with the assembly mounted on the robotic arm.
* **Piece Adjustments:** Widen the base of the pawns, as they are currently too small for the gripper to hold properly.

### Status Notes
* **Chessboard:** Sustained physical damage, though it remains fully functional for system operation and testing.
