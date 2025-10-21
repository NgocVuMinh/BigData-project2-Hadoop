#!/usr/bin/env bash

# Exercise 5.1: Purchase1.0: Total cost per store (city)
# Dependencies:   - ex5.1_mapper.py
#                 - ex5.1_reducer.py
#                 - purchases.txt (input data)
# Usage: ./ex5.1_main.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## HDFS directories are created
hdfs dfs -mkdir -p sales/input

## The `purchases.txt` file is then submitted to HDFS
hdfs dfs -copyFromLocal purchases.txt sales/input

## The program is executed, the full output log file is saved in `log/5.1.purchase1.0.log`
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex5.1_mapper.py \
  -reducer ex5.1_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase1.0 2>&1 | tee -a log/5.1.purchase1.0.log

## Visualizing the output
hdfs dfs -cat sales/output_purchase1.0/* | head -n 10