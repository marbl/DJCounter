#!/bin/bash

set -euo pipefail

echo -e "Sample\tPlatform\tPrediction\tMethod" > bnchmrk_longread.txt

# Illumina

## Mapped on CHM13
cat $projects/rpc/05.chm13/*/*.filter_3332.incGap.fast-accurate.byWGS.readCount.tg.txt | \
  awk '{print toupper($1)"\tIllumina\t"$6"\t"$2}' | \
  awk '$1 != "CHM13" && $1 != "GM14505"' >> bnchmrk_longread.txt

## Mapped on GRCh38, transformed
for f in $(ls $projects/rpc/06.hg38/*/dj.distribution.DJ_prediction.tsv)
do
  sample=$(basename $(dirname "$f"));
  platform="Illumina"
  awk -v sample="$sample" -v platform="$platform" 'NR != 1 {print toupper(sample)"\t"platform"\t"$2"\tGRCh38"}' "$f" >> bnchmrk_longread.txt
done

# Long reads

## Mapped on CHM13
for f in $(ls $projects/robertsonian/benchmark_longreads/CHM13/*/*/*tg.txt)
do
  sample=$(basename $(dirname "$f"));
  platform=$(basename $(dirname $(dirname "$f")))
  if [[ $platform == "ont" ]]; then
    platform="ONT"
  fi
  if [[ $platform == "hifi" ]]; then
    platform="HiFi"
  fi
  awk -v sample="$sample" -v platform="$platform" '{print toupper(sample)"\t"platform"\t"$6"\t"$2}' "$f" >> bnchmrk_longread.txt
done

## Mapped on GRCh38
for f in $(ls $projects/robertsonian/benchmark_longreads/GRCh38/*/*/dj.distribution.DJ_prediction.tsv)
do
  sample=$(basename $(dirname "$f"));
  platform=$(basename $(dirname $(dirname "$f")))
  if [[ $platform == "ont" ]]; then
    platform="ONT"
  fi
  if [[ $platform == "hifi" ]]; then
    platform="HiFi"
  fi
  awk -v sample="$sample" -v platform="$platform" 'NR != 1 {print toupper(sample)"\t"platform"\t"$2"\tGRCh38"}' "$f" >> bnchmrk_longread.txt
done

# k-mer

## Illumina
for f in $(ls $projects/robertsonian/kmer/*DJ_count.txt)
do
  sample=$(basename "$f" | cut -d'.' -f1)
  if [[ $sample =~ ^rob ]] || [[ $sample =~ ^GM14505 ]] || [[ $sample =~ ^chm13 ]]; then
    # Skipping RPC rob samples
    continue;
  fi
  platform="Illumina"
  awk -v platform="$platform" '{print toupper($1)"\t"platform"\t"$2"\tk-mer"}' "$f" >> bnchmrk_longread.txt
done

## Long reads
for f in $(ls $projects/robertsonian/benchmark_longreads/kmer/*/*/*DJ_count.txt)
do
  platform=$(basename $(dirname $(dirname "$f")))
  if [[ $platform == "ont" ]]; then
    platform="ONT"
  fi
  if [[ $platform == "hifi" ]]; then
    platform="HiFi"
  fi
  awk -v platform="$platform" '{print $1"\t"platform"\t"$4"\tk-mer"}' "$f" >> bnchmrk_longread.txt
done
