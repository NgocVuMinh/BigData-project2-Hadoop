#!/usr/bin/env python

import sys

salesMax = 0
oldKey = None

for line in sys.stdin:
    data = line.strip().split("\t")

    if len(data) != 2:
        continue

    thisKey, thisSale = data
    thisSale = float(thisSale)

    if oldKey and oldKey != thisKey:
        print("{0}\t{1}".format(oldKey, salesMax))
        salesMax = 0

    oldKey = thisKey
    if thisSale > salesMax:
        salesMax = thisSale

if oldKey != None:
    print("{0}\t{1}".format(oldKey, salesMax))

