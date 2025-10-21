#!/usr/bin/env bash

# Exercise 4.1: Develop your own Python MapReduce application
# Dependencies:   - ex4.1_mapper.py
#                 - ex4.1_reducer.py
# Usage: ./ex4.1_MR_python.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## We write out own mapper (`ex4.1_mapper.py`:) and reducer (`ex4.1_reducer.py`) in Python.

echo "Testing locally before running MapReduce:"

echo "jack be nimble jack be quick" | python ex4.1_mapper.py | sort

echo "jack be nimble jack be quick" | python ex4.1_mapper.py | sort | python ex4.1_reducer.py



