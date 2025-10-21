#!/usr/bin/env bash

# Exercise 5.5: Purchase3.0: The total of everything & YARN
# Dependencies:   - ex5.4_mapper.py
#                 - ex5.4_reducer.py
#                 - purchases.txt (input data)
# Usage: ./ex5.5_main.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## The application is executed, the output log is `log/5.5.purchase3.0.log`
hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar \
  -mapper ex5.5_mapper.py \
  -reducer ex5.5_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase3.0 2>&1 | tee -a log/5.5.purchase3.0.log


## Visualizing the results:
hdfs dfs -cat sales/output_purchase3.0/*


## Run in YARN, the output file is `log/5.5.purchase3.0_yarn.log`
yarn jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.4.2.jar\
  -mapper ex5.5_mapper.py \
  -reducer ex5.5_reducer.py \
  -input sales/input/purchases.txt \
  -output sales/output_purchase3.0_yarn 2>&1 | tee -a log/5.5.purchase3.0_yarn.log


## Visualizing the YARN results:
hdfs dfs -cat sales/output_purchase3.0_yarn/*
