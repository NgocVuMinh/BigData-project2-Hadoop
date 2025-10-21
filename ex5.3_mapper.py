#!/usr/bin/env python

import sys

for line in sys.stdin:
    data = line.strip().split("\t")
    if len(data) == 6:
        date, time, store, item, cost, payment = data
        store_category = " - ".join([store, item])
        print("{0}\t{1}".format(store_category, cost))


        