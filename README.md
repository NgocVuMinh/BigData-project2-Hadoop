# Sources for Project 2: Hadoop

Minh Ngoc VU - M2 GENIOMHE - 20245664

## Submission details

This GitHub repository contains the source files for the project. A .zip file of the same content has been deposited on eCampus.

This includes:

- Bash scripts for all the executions on the command line (e.g., *`ex5.1_main.sh`* contains all the Hadoop commands used to answer the question in exercise 5.1)

- Python scripts for mappers and reducers (e.g., *`ex5.1_mapper.py`* means the mapper used for exercise 5.1)

- Input text files: `test.txt`, `mobydick.txt`, and `purchases.txt` (reduced to 1000 lines due to memory issues with git, but the full file is included in the zip)

- HDFS input and output directories

- A log directory: contains the log file i.e., the command line output of all executions

The repository has the following structure:

```
.
├── ex2_hdfs_interaction.sh         # exercise 2
├── ex3.1_MR_test.sh                # exercise 3.1, ...
├── ex3.2_MR_mobydick.sh
├── ex4.1_MR_python.sh
├── ex4.1_mapper.py
├── ex4.1_reducer.py
├── ex4.2_MR_streaming.sh
├── ex5.1_main.sh
├── ex5.1_mapper.py
├── ex5.1_reducer.py
├── ex5.2_main.sh
├── ex5.2_mapper.py
├── ex5.2_reducer.py
├── ex5.3_main.sh
├── ex5.3_mapper.py
├── ex5.3_reducer.py
├── ex5.4_main.sh
├── ex5.4_mapper.py
├── ex5.4_reducer.py
├── ex5.5_main.sh
├── ex5.5_mapper.py
├── ex5.5_reducer.py
├── log                             # log folder
│   ├── 3.1.test_MR.log
│   ├── 3.2.MR_mobydick.log
│   ├── 4.2.MR_custom_mobydick.log
│   ├── 4.2.MR_custom_test.log
│   ├── 5.1.purchase1.0.log
│   ├── 5.2.purchase2.0.log
│   ├── 5.3.purchase2.1.log
│   ├── 5.4.purchase2.2.log
│   ├── 5.5.purchase3.0.log
│   └── 5.5.purchase3.0_yarn.log
├── test.txt
├── mobydick.txt
├── sales                           # HDFS directory for purchases
│   ├── input
│   │   └── purchases.txt
│   ├── output_purchase1.0
│   ├── output_purchase2.0
│   ├── output_purchase2.1
│   ├── output_purchase2.2
│   ├── output_purchase3.0
│   └── output_purchase3.0_yarn
└── wordcount                       # HDFS directory for word count
    ├── input
    │   ├── mobydick.txt
    │   └── test.txt
    ├── output
    ├── output_custom_mobydick
    ├── output_custom_test
    └── output_mobydick
```

## Report
Please find the report on the eCampus submission.