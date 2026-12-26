# GRCh38 DJ target
Find where are the DJ sequences found on hg38 by mapping hg38 to CHM13 chr13 DJ.

## Map hg38 to DJ

```sh
# Downlaod hg38 broad GATK version
# cd ../input
# wget https://rcs.bu.edu/examples/bioinformatics/gatk/ref/Homo_sapiens_assembly38.fasta
# cd ../src

module load minimap2/2.24
minimap2 -ax asm20 ../input/DJ.fasta -t24 ../input/Homo_sapiens_assembly38.fasta.gz > ../output/DJ.sam
k8 $mm2_path/misc/paftools.js sam2paf DJ.sam | cut -f1-16 - > DJ.paf
```

## Filter
See [Figure1D.DJ_on_GRCh38.ipynb](Figure1D.DJ_on_GRCh38.ipynb):

```R
library(SVbyEye)
paf.table <- readPaf(
    paf.file = '../input/DJ.paf',
    include.paf.tags = TRUE, restrict.paf.tags = "cg"
)
paf.table = paf.table[paf.table$q.name != 'chr4',]
paf.table = paf.table[paf.table$q.name != 'chr10', ]
paf.table = paf.table[paf.table$aln.len > 10000, ]
paf.table

# plot
p = plotMiro(paf.table = paf.table, color.by = "direction")
pdf(file = "../output/Figure1D.DJ_filt.svbyeye.pdf", width = 10, height = 3)
print(p)
dev.off()
```
![Fig1D.DJ_filt.svbyeye.png](../output/Fig1D.DJ_filt.svbyeye.png)

## IGV tracks
* Gap location was obtained with `seqtk gap -l0` and loaded along the `DJ.paf` and saved as `svg`.
* Tracks were merged and re-colored to match alignment orientation in `Fig1D.DJ_filt.svbyeye.pdf` on Adobe Illustrator.
