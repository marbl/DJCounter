#!/bin/bash

# Prepare input files for computational benchmark plotting
mainDir="/data/RPC_CHM13/subsample_test/computing_resources/grch38"

echo -e "Sample\tREF\tTG\tTG_count\tBackground\tDJ_count\tMode" > fast.comp_benchmark.txt
cat ${mainDir}/*/*.GRCh38.noFilter.incGap.fast.byWGS.readCount.tg.txt | \
  awk '{print $0"\tFast"}' >> fast.comp_benchmark.txt

echo -e "Sample\tREF\tTG\tTG_count\tBackground\tDJ_count\tMode" > fast-precise.comp_benchmark.txt
cat ${mainDir}/*/*.GRCh38.filter_3332.incGap.fast-accurate.byWGS.readCount.tg.txt | \
  awk '{print $0"\tFast-precise"}' >> fast-precise.comp_benchmark.txt

echo -e "Sample\tREF\tTG\tTG_count\tBackground\tDJ_count\tMode" > high-resolution.comp_benchmark.txt
cat ${mainDir}/*/*.GRCh38.filter_3332.incGap.high-accurate-coverage.byChr.readCount.tg.txt | \
  awk '{print $0"\tHigh-resolution"}' >> high-resolution.comp_benchmark.txt



# Computational resources
cat /vf/users/RPC_CHM13/subsample_test/computing_resources/jobinfo.list | \
  awk -v OFS="\t" '$2!="high-accurate" {print $0}' > mapping.resources.txt
cp /vf/users/RPC_CHM13/subsample_test/computing_resources/kmer/resources.txt kmer.resources.txt

cat /vf/users/RPC_CHM13/subsample_test/computing_resources/mapping_grch38/jobinfo.list | \
  awk -v OFS="\t" '$2="Align" {print $0}' > mapping_grch38.resources.txt