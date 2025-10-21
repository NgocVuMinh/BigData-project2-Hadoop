#!/usr/bin/env bash

# Exercise 3.2: MapReduce with a bigger text file: `mobydick.txt`
# Usage: ./ex3.2_MR_mobydick.sh

# export HADOOP_HOME=/opt/homebrew/Cellar/hadoop/3.4.2/libexec


## To run the word count program on a bigger text file, a new file named `mobydick.txt` was downloaded from http://www.gutenberg.org/files/2701/2701-0.txt
wget https://www.gutenberg.org/files/2701/2701-0.txt
mv 2701-0.txt mobydick.txt


## The file was then copied into HDFS word count input directory:
hdfs dfs -copyFromLocal mobydick.txt wordcount/input/mobydick.txt


## The MapReduce program was executed, the output was written into `log/3.2.MR_mobydick.log`
hadoop jar $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-3.4.2.jar \ 
  wordcount \
  wordcount/input/mobydick.txt \
  wordcount/output_mobydick 2>&1 | tee -a log/3.2.MR_mobydick.log


## Visualizing the results
hdfs dfs -cat wordcount/output_mobydick/*