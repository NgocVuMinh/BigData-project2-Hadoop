#!/usr/bin/env bash

# Exercise 3.1: Testing MapReduce with Java MapReduce example

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## The Hadoop MapReduce program (`hadoop-mapreduce-examples-3.4.2.jar`) was executed on the `test.txt` file with the command:
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-3.4.2.jar \
  wordcount \
  wordcount/input/test.txt \
  wordcount/output 2>&1 | tee -a log/3.1.test_MR.log


## The results were stored in the `output` folder.
## Visualizing the results:
hdfs dfs -ls wordcount/output 
hdfs dfs -cat wordcount/output/*


