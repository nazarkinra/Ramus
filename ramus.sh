#!/bin/bash
cd ~/ramus-2.0
if [ -n "$1" ]; then
    ./gradlew runLocal -Pargs="$1"
else
    ./gradlew runLocal
fi
