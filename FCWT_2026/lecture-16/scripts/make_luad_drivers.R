#!/usr/bin/env Rscript
# Slide: lung adenocarcinoma is driven by mutations in specific genes. TCGA LUAD
# (n = 412) significant mutated genes; EGFR is highlighted because it is the
# switch the rest of the lecture is about. Source: TCGA, Comprehensive molecular
# profiling of lung adenocarcinoma, Nature 2014.
source(file.path(dirname(normalizePath(sub("--file=", "", grep("--file=", commandArgs(trailingOnly = FALSE), value = TRUE)[1]))), "style.R"))

d <- data.frame(
  gene = c("TP53", "KRAS", "STK11", "KEAP1", "EGFR", "NF1", "BRAF",
          "RBM10", "MET", "PIK3CA"),
  freq = c(46, 33, 17, 17, 14, 11, 10, 8, 7, 7),
  col  = c(fade, fade, fade, fade, accent, fade, fade, fade, fade, fade)
)
d$gene <- factor(d$gene, levels = rev(d$gene))  # TP53 on top, PIK3CA at the bottom

p <- ggplot(d, aes(gene, freq, fill = I(col))) +
  geom_col(width = 0.62) +
  geom_text(aes(label = paste0(freq, "%")), hjust = -0.25, size = 4.4,
            colour = text, fontface = "bold") +
  coord_flip() +
  pct_axis(55, 10) +
  labs(title = "Mutated genes in lung adenocarcinoma (TCGA, n = 412)") +
  dark_theme() +
  theme(legend.position = "none")

save_fig(p, "luad_drivers.png")
