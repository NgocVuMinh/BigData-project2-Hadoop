#!/usr/bin/env bash

# Exercise 5.2: Purchase2.0: Total cost per product category
# Dependencies:   - ex5.1_mapper.py
#                 - ex5.1_reducer.py
#                 - purchases.txt (input data)
# Usage: ./ex5.2_main.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## The application is executed, the output log is `log/5.2.purchase2.0.log`
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex5.2_mapper.py \
  -reducer ex5.2_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase2.0 2>&1 | tee -a log/5.2.purchase2.0.log


## Visualizing the results (the first 10 lines):
hdfs dfs -cat sales/output_purchase2.0/* | head -n 10