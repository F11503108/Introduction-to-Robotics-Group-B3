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

- ## Project Log — November 29
- 
