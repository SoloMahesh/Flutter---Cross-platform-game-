#!/bin/bash
if command -v flutter &> /dev/null
then
    flutter test
else
    echo "Flutter not found. Skipping tests."
fi
