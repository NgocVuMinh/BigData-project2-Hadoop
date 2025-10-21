#!/usr/bin/env bash

# Exercise 4.2: Testing with Hadoop Streaming utility
# Dependencies:   - ex4.1_mapper.py
#                 - ex4.1_reducer.py
#                 - test.txt 
#                 - mobydick.txt 
# Usage: ./ex4.2_MR_streaming.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## Run the Python programs with `test.txt` on Hadoop:
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex4.1_mapper.py \
  -reducer ex4.1_reducer.py \
  -input wordcount/input/test.txt \
  -output wordcount/output_custom_test 2>&1 | tee -a log/4.2.MR_custom_test.log


## Run the Python programs with `mobydick.txt` on Hadoop:
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex4.1_mapper.py \
  -reducer ex4.1_reducer.py \
  -input wordcount/input/mobydick.txt \
  -output wordcount/output_custom_mobydick 2>&1 | tee -a log/4.2.MR_custom_mobydick.log

