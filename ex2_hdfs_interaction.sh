#!/usr/bin/env bash

# Exercise 2: Interacting and using HDFS


## Creating a simple test file with one sentence to test the word count program:
echo "jack be nimble jack be quick" > test.txt


## The HDFS directories `wordcount` for the program, and `input` to store the input files were created:
hdfs dfs -mkdir -p wordcount/input


## The `test.txt` file was copied to the `input` HDFS directory:
hdfs dfs -copyFromLocal test.txt wordcount/input/test.txt


