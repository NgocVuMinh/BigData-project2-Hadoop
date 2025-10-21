#!/usr/bin/env bash

# Exercise 5.3: Purchase2.1: Total cost per product category per city
# Dependencies:   - ex5.3_mapper.py
#                 - ex5.3_reducer.py
#                 - purchases.txt (input data)
# Usage: ./ex5.3_main.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## The application is executed, the output log is `log/5.3.purchase2.1.log`:
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex5.3_mapper.py \
  -reducer ex5.3_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase2.1 2>&1 | tee -a log/5.3.purchase2.1.log


## Visualizing the results (the first 30 lines):
hdfs dfs -cat sales/output_purchase2.1/* | head -n 30
