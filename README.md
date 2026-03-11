# Ada Real-Time Station Controller

This folder contains an Ada program demonstrating concurrent programming and real-time systems features. The program simulates a train station with 3 tracks and an ingress railway switch.

## Key Concepts Demonstrated

- **Tasks (`task`)**: Represents independent, concurrent processes (the trains).
- **Protected Objects (`protected`)**: Monitors access to shared resources (the station tracks and switch) to prevent race conditions.
- **Entry Barriers (`when`)**: Synchronizes access so trains only enter when the condition is met.
- **Entry Families**: Allows parameterized entries (like indexing by track) within a protected object.
- **Asynchronous Transfer of Control (`select ... or delay`)**: Implements hard real-time behavior (timeouts/emergency braking if access isn't granted in time).

## Project Structure

- `station_controller.adb` - The main Ada source file containing the station simulation.
- `run.sh` - A helper shell script to easily compile and run the program.
- `bin/alr` - The Alire package manager executable (if you prefer managing Ada projects via Alire).

## Prerequisites

To build and run the code, you need:

1. **GNAT Compiler**: The Ada compiler. (e.g., `sudo apt install gnat` on Linux or via GNAT Studio / FSF GNAT on macOS/Windows).

## How to Run

### Method 1: Using the automated script

The easiest way to compile and run the program is by executing the provided shell script:

```bash
./run.sh
```

### Method 2: Manual compilation

You can manually build and run the source file using `gnatmake`:

```bash
gnatmake station_controller.adb
./station_controller
```
