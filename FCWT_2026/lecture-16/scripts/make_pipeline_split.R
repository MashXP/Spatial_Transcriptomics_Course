#!/usr/bin/env Rscript
# Slide: same RNA, two pipelines, 2631 vs 865 DEGs.
# Song et al. 2019: DESeq2, log2FC > 1, q < 0.05.
# Wei et al. 2020: limma on log2-FPKM, FDR < 0.05, log2FC > 1, mean FPKM > 1.
# The DEG count is a product of normalisation, test and expression filter.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

p <- ggplot() +
  # shared input
  annotate("rect", xmin = 0.31, xmax = 0.69, ymin = 0.72, ymax = 0.93,
           fill = band, colour = fade, linewidth = 0.5) +
  annotate("text", x = 0.50, y = 0.87, label = "the same RNA-seq run",
           size = 3.9, fontface = "bold", colour = text, hjust = 0.5) +
  annotate("text", x = 0.50, y = 0.79, label = "PC9 vs PC9GR  ·  GSE129221",
           size = 3.0, colour = gold, hjust = 0.5) +
  # two arrows down
  annotate("segment", x = 0.40, xend = 0.20, y = 0.72, yend = 0.57,
           colour = accent, linewidth = 1.0, arrow = arrow(length = unit(0.12, "cm"), type = "closed")) +
  annotate("segment", x = 0.60, xend = 0.80, y = 0.72, yend = 0.57,
           colour = gold, linewidth = 1.0, arrow = arrow(length = unit(0.12, "cm"), type = "closed")) +
  # left path
  annotate("rect", xmin = 0.02, xmax = 0.36, ymin = 0.14, ymax = 0.57,
           fill = band, colour = accent, linewidth = 0.7) +
  annotate("text", x = 0.19, y = 0.50, label = "Song et al. 2019", size = 3.5,
           fontface = "bold", colour = accent, hjust = 0.5) +
  annotate("text", x = 0.19, y = 0.36, label = "DESeq2\nraw counts\nlog2FC > 1\nq < 0.05",
           size = 3.2, colour = text, hjust = 0.5) +
  annotate("text", x = 0.19, y = 0.21, label = "2631 DEGs", size = 4.6,
           fontface = "bold", colour = accent, hjust = 0.5) +
  # right path
  annotate("rect", xmin = 0.64, xmax = 0.98, ymin = 0.14, ymax = 0.57,
           fill = band, colour = gold, linewidth = 0.7) +
  annotate("text", x = 0.81, y = 0.50, label = "Wei et al. 2020", size = 3.5,
           fontface = "bold", colour = gold, hjust = 0.5) +
  annotate("text", x = 0.81, y = 0.36, label = "limma on log2-FPKM\nFDR < 0.05\nlog2FC > 1\nmean FPKM > 1",
           size = 3.2, colour = text, hjust = 0.5) +
  annotate("text", x = 0.81, y = 0.21, label = "865 DEGs", size = 4.6,
           fontface = "bold", colour = gold, hjust = 0.5) +
  # the gap, with the reason
  annotate("segment", x = 0.42, xend = 0.58, y = 0.21, yend = 0.21,
           colour = fade, linewidth = 0.8) +
  annotate("segment", x = 0.42, xend = 0.44, y = 0.23, yend = 0.19,
           colour = fade, linewidth = 0.8) +
  annotate("segment", x = 0.58, xend = 0.56, y = 0.23, yend = 0.19,
           colour = fade, linewidth = 0.8) +
  annotate("text", x = 0.50, y = 0.31, label = "one expression filter\naccounted for the gap",
           size = 2.6, colour = fade, hjust = 0.5) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0, 1)) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

save_fig(p, "pipeline_split.png")
