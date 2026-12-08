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
