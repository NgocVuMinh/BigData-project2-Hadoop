#!/usr/bin/env python

import sys

total = 0.0

for line in sys.stdin:
    data = line.strip().split("\t")
    if len(data) != 2:
        continue
    _, cost = data
    total += float(cost)

print("Total: {0}".format(total))

