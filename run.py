#!/usr/bin/env python3

import sys
import subprocess

if len(sys.argv) > 1 and sys.argv[1] == "clean":
    subprocess.run(["rm", "-rf", "build"])
    sys.exit(0)

subprocess.run(["mkdir", "-p", "build"], check=True)

subprocess.run(["gcc", "-x", "objective-c", "-c", "src/main.m", "-o", "build/main.o", "-I", "src/include", "-std=c23", "-lobjc"], check=True)
subprocess.run(["gcc", "-x", "objective-c", "-c", "src/player.m", "-o", "build/player.o", "-I", "src/include", "-std=c23", "-lobjc"], check=True)
subprocess.run(["gcc", "-c", "src/str.c", "-o", "build/str.o", "-I", "src/include", "-std=c23", "-lobjc"], check=True)
subprocess.run(["gcc", "build/main.o", "build/player.o", "build/str.o", "-o", "build/third-option", "-lobjc", "-std=c23"], check=True)

if len(sys.argv) > 1 and sys.argv[1] == "nostart":
    sys.exit(0)
subprocess.run(["./build/third-option"])