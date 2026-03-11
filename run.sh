#!/bin/bash
set -e # Abort execution in case of compilation errors

echo "Compiling and running CONTRACT TESTS (DbC):"
# The -gnata flag enables assertions and contract checking in Ada!
gnatmake -gnata tests.adb
./tests

echo "--------------------------------------------------------"

echo "Compiling and running STATION CONTROLLER:"
gnatmake -gnata station_controller.adb
./station_controller
