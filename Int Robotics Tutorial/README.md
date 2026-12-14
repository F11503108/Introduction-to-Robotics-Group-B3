<div align="center">

#  Introduction to Robotics: Group B3

**115/1 Semester Review.**

![Robot](https://img.shields.io/badge/robot-Epson%20C3--A600S-blue)
![Controller](https://img.shields.io/badge/controller-RC180-orange)
![Software](https://img.shields.io/badge/software-Epson%20RC%2B%205.0-red)
![Language](https://img.shields.io/badge/language-SPEL%2B%20%7C%20Python-green)
![HMI](https://img.shields.io/badge/HMI-Weintek%20MT8072iP-purple)

[📖 About](#-about) •
[🧰 Hardware](#-hardware-and-software) •
[📁 Projects](#-projects) •
[👥 Team](#-team)

</div>

---

## 📖 About

This repository contains the three projects we built for the **Introduction to Robotics** course using the robot number 4 an **Epson C3-A600S** 6-axis robot arm.

The projects by difficulty:

| # | Project | Main idea | Level |
|---|---------|-----------|-------|
| 1 | Pick and Place | Sort tokens and blocks into the correct holes | ⭐⭐ |
| 2 | Stacking | Build a tower by alternating blocks and tokens | ⭐ |
| 3 | Chess Robot | Play chess against a human using Stockfish | ⭐⭐⭐ |

---

## 🧰 Hardware and Software

<details>
<summary><b>Click to see everything we used</b></summary>

<br>

| Item | Details |
|------|---------|
| 🦾 Robot | Epson C3-A600S |
| 🎛️ Controller | Epson RC180 |
| 💻 Robot software | Epson RC+ 5.0 (programs written in SPEL+) |
| ✋ Gripper | Chelic gripper |
| 🖨️ Custom part | 3D-printed adapter for the gripper (Task 3) |
| 🖥️ HMI | Weintek MT8072iP touch panel (Task 3) |
| 🐍 Python | Script that runs Stockfish (Task 3) |
| ♟️ Chess engine | Stockfish |

</details>

---

## 📁 Projects

Click a project to expand it 👇

<details>
<summary><b>🔹 Task 1: Pick and Place </b></summary>

<br>

**What it does:** The robot picks up **3 tokens and 3 blocks**, corrects their alignment, and places each piece in a tray with holes shaped for each type.


| Item | Details |
|------|---------|
| 📂 Folder | [`TASK 1`](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/tree/main/Int%20Robotics%20Tutorial/TASK%201) |
| 🧩 Pieces | 3 tokens + 3 blocks |
| 🎯 Key skill | Alignment correction before placing |
| 💻 Language | SPEL+ |


</details>

<details>
<summary><b>🔹 Task 2: Stacking Tokens and Blocks</b></summary>

<br>

**What it does:** The robot builds a tower by **interleaving 10 tokens and 10 blocks**, one on top of the other.


| Item | Details |
|------|---------|
| 📂 Folder | [`TASK 2`](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/tree/main/Int%20Robotics%20Tutorial/TASK%202) |
| 🧩 Pieces | 10 tokens + 10 blocks |
| 🎯 Key skill | Repeating a pattern while the tower gets taller |
| 💻 Language | SPEL+ |


</details>

<details>
<summary><b>🔹 Task 3: Chess Robot (Human vs Machine)</b></summary>

<br>

**What it does:** A human plays chess against the robot. The human enters their move on a **Weintek HMI**, **Stockfish** (running in a Python script) calculates the best reply, and the robot makes that move on a real board using a **3D-printed adapter** on its Chelic gripper. The HMI also keeps a **record of all the moves**.


| Item | Details |
|------|---------|
| 📂 Folder | [`TASK 3`](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/tree/main/Int%20Robotics%20Tutorial/TASK%203) |
| 🧩 Extra parts | 3D-printed gripper adapter, chess board and pieces |
| 🎯 Key skill | Connecting a robot, a Python script and an HMI |
| 💻 Languages | SPEL+ and Python |

**How to run it:**
1. Install Stockfish and the Python requirements
2. Start the robot program in Epson RC+ 5.0
3. Set the chess board local coordinates
4. Start the Python script
5. Enter your move on the HMI and watch the robot answer 

</details>

---

## 🚀 Getting Started


### 1. Tools implemented

<details>
<summary> Click to see the requirements</summary>

<br>

- Epson RC+ 5.0 installed on your PC
- Epson C3-A600S robot with RC180 controller
- For Task 3 only:
  - Python 3.x
  - Stockfish chess engine (separate download):
    - Download it from https://stockfishchess.org/download/ (choose the version for your OS and CPU)
    - Place the executable (`stockfish.exe` on Windows) in the same folder as the Python script, or change the path in the code:
      ```python
      RUTA_STOCKFISH = r"stockfish.exe"
      ```
  - Python library (python-chess):
    ```bash
    pip install chess
    ```
  - Weintek HMI with the project file loaded

</details>

### 2. Open a project and follow the instructions

---

## 📂 Repository Structure

```
Introduction-to-Robotics-Group-B3/Int-Robotics-Tutorial
├── TASK-1/   # Sorting tokens and blocks
├── TASK-2/   # Tower of 10 tokens + 10 blocks
├── TASK-3/   # Robot code, Python script, HMI project
├── docs/                    # Photos, videos, reports
└── README.md                # You are here 
```

---

## ✅ Progress

- [x] Task 1: Pick and place
- [x] Task 2: Stacking
- [x] Task 3: Chess robot

---

## 🎥 Demos

### Task 1: Pick and Place
![Task 1 demo](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/blob/main/Int%20Robotics%20Tutorial/docs/gif-TASK1.gif)

### Task 2: Stacking
![Task 2 demo](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/blob/main/Int%20Robotics%20Tutorial/docs/gif%20task%202.gif)

### Task 3: Chess Robot
![Task 3 demo](https://github.com/F11503108/Introduction-to-Robotics-Group-B3/blob/main/Int%20Robotics%20Tutorial/docs/giftask3-ezgif.com-optimize.gif)

---

## 👥 Team

| Name | Role | GitHub |
|------|------|--------|
| Fiorella Filippi | Epson Robot | [@F11503108](https://github.com/F11503108) |
| Belen Chamorro | *e.g., Frontend Developer / UI-UX Designer* | [@mariachamorro12](https://github.com/mariachamorro12) |
| Jennifer Alvarez | Mechanical | [@jenniferalvarez-oss](https://github.com/jenniferalvarez-oss) |
| Sol Perez | *e.g., QA Engineer / Documentation Lead* | [@Solperezt](https://github.com/Solperezt) |
| Eliezer Ruiz | GitHub | [@F11503123-EliezerRuiz](https://github.com/F11503123-EliezerRuiz) |


---
