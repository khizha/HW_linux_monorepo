#!/bin/bash

ODD_DIR="opt/odd"
EVEN_DIR="opt/even"

EVEN_LIST="02468"

mkdir -p "$ODD_DIR"
mkdir -p "$EVEN_DIR"

for i in {1..100}
do
	touch "$ODD_DIR"/"$RANDOM"
done

mv "$ODD_DIR"/*["$EVEN_LIST"] "$EVEN_DIR/"


