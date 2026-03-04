#!/bin/bash

SPLIT=$HOME/software/hlahd.1.7.1/HLA_gene.split.3.50.0.txt
DICT=$HOME/software/hlahd.1.7.1/dictionary
FREQ=$HOME/software/hlahd.1.7.1/freq_data
OUT=$HOME/Genomics/test_ref_hla/hlahd_test_ref_6
#/home/rose/Genomics/test_ref_hla

mkdir -p $OUT

while read ID R1 R2
do
    echo "Running $ID"

    hlahd.sh -t 16 -m 50 -f $FREQ \
        $R1 \
        $R2 \
        $SPLIT \
        $DICT \
        $ID \
        $OUT

done < samples.tsv

