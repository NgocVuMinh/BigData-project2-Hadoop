#!/usr/bin/env bash

# Exercise 5.4: Purchase2.2: Most expensive payment of each store
# Dependencies:   - ex5.4_mapper.py
#                 - ex5.4_reducer.py
#                 - purchases.txt (input data)
# Usage: ./ex5.4_main.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## The application is then executed, the output log is `log/5.4.purchase2.2.log`
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex5.4_mapper.py \
  -reducer ex5.4_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase2.2 2>&1 | tee -a log/5.4.purchase2.2.log


## Visualizing the results (the first 20 lines):
hdfs dfs -cat sales/output_purchase2.2/* | head -n 20
