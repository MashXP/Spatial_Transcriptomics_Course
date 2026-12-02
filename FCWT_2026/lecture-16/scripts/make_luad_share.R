#!/usr/bin/env Rscript
# Slide: lung cancer is not one disease. Adenocarcinoma is the biggest slice,
# and it is the one this course follows. Shares are the histology split used by
# ACS/SEER reporting (NSCLC ~85% of lung cancer, adenocarcinoma the largest
# single subtype).
source(file.path(dirname(normalizePath(sub("--file=", "", grep("--file=", commandArgs(trailingOnly = FALSE), value = TRUE)[1]))), "style.R"))

d <- data.frame(
  type  = c("Adenocarcinoma", "Squamous", "Small cell", "Other NSCLC"),
  share = c(50, 25, 15, 10),
  col   = c(accent, fade, fade, fade)
)

d$type  <- factor(d$type, levels = c("Adenocarcinoma", "Squamous", "Small cell", "Other NSCLC"))

p <- ggplot(d, aes(type, share, fill = I(col))) +
  geom_col(width = 0.62) +
  geom_text(aes(label = paste0(share, "%")), vjust = -0.4, size = 5,
            colour = text, fontface = "bold") +
  pct_axis(60, 20) +
  labs(title = "Lung cancer, by cell type (% of cases)") +
  dark_theme()

save_fig(p, "luad_share.png")
