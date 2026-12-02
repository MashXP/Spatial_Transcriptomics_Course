#!/usr/bin/env Rscript
# Slide: EGFR-mutant lung adenocarcinoma is a pattern that fits this class. In
# Western LUAD cohorts EGFR mutations sit around 12-14% of tumours; in East
# Asian series 40-50%. Same disease, very different patient mix.
source(file.path(dirname(normalizePath(sub("--file=", "", grep("--file=", commandArgs(trailingOnly = FALSE), value = TRUE)[1]))), "style.R"))

d <- data.frame(
  region = c("West (US / Europe)", "East Asia"),
  share  = c(12, 45),
  label  = c("~12%", "~40-50%"),
  col    = c(fade, accent)
)

p <- ggplot(d, aes(region, share, fill = I(col))) +
  geom_col(width = 0.62) +
  geom_text(aes(label = label), vjust = -0.4, size = 5,
            colour = text, fontface = "bold") +
  pct_axis(60, 20) +
  labs(title = "EGFR mutation in LUAD, by patient population") +
  dark_theme() +
  theme(legend.position = "none")

save_fig(p, "egfr_geography.png")
