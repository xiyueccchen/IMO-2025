# draw plots with overlapped genes

# step 1, extract overlapped genes with  from gene list

DEG <-read.csv(file='/all_genes.csv', header = TRUE)
DEG$gene <- as.character(DEG$gene)
head(DEG)

up <-read.table(file='/up.txt', header = FALSE)
down <-read.table(file='/down.txt', header = FALSE)
up$V1
DEG$gene %in% up$V1



# create custom key-value pairs for 'high', 'low', 'mid' expression by fold-change
# this can be achieved with nested ifelse statements
keyvals.colour <- ifelse(
  DEG$gene %in% up$V1, 'red',
  ifelse(DEG$gene %in% down$V1, 'blue',
         'grey'))
keyvals.colour[is.na(keyvals.colour)] <- 'grey'
names(keyvals.colour)[keyvals.colour == 'blue'] <- 'Downregulated'
names(keyvals.colour)[keyvals.colour == 'red'] <- 'Upregulated'


library(EnhancedVolcano)
library(airway)

EnhancedVolcano(DEG,
                lab = DEG$gene,
                x = 'logFC',
                y = 'fdr',
                selectLab = c('Prmt5'),
                max.overlaps = 100,
                xlab = bquote(~Log[2]~'FC'),
                ylab = bquote(~-Log[10]~italic(FDR)),
                xlim = c(-10, 10),
                ylim = c(0,15),
                pCutoff = 0.05,
                FCcutoff = 0.5,
                pointSize = 2.0,
                labSize = 4.0,
                labCol = 'black',
                labFace = 'bold',
                boxedLabels = TRUE,
                colAlpha = 1,
                legendLabSize = 14,
                legendIconSize = 4.0,
                drawConnectors = TRUE,
                widthConnectors = 0.5,
                gridlines.major = FALSE,
                gridlines.minor = FALSE,
                cutoffLineWidth = 0.5,
                axisLabSize = 14,
                border = 'full',
                title = "Prmt5AKO_vs_WT",
                subtitle = bquote(italic('Volcano plot')),
                colCustom = keyvals.colour)
