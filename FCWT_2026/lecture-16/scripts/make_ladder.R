#!/usr/bin/env Rscript
# Slide: "The validation ladder, five rungs" — Song et al. 2019's own ladder.
# qPCR -> Western blot -> flow cytometry -> xenograft -> IHC, climbing upward.
# Each rung carries the assay, the layer it measures, and the number it produced.
# The rails are the ladder; the order is the argument.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

rungs <- data.frame(
  y = c(1, 2, 3, 4, 5),
  assay = c("qPCR", "Western blot", "Flow cytometry", "Xenograft", "IHC"),
  layer = c("RNA", "protein", "phenotype", "animal", "target engagement"),
  finding = c("CDKN1C up, CDK2 / CCNE2 / E2F1 / E2F2 down",
              "p57 up, CDK2 / cyclin E2 / pRb down, p27 flat",
              "90.03% in G1 at 8 uM, PC9GR only",
              "1065 -> 388 mm3 in resistant grafts, p < 0.01",
              "p-VEGFR2 down, CD31 down, total VEGFR2 unchanged")
)

p <- ggplot(rungs) +
  # rails, with tick ends
  annotate("segment", x = 0.055, xend = 0.055, y = 0.4, yend = 5.7,
           colour = fade, linewidth = 1.4) +
  annotate("segment", x = 0.945, xend = 0.945, y = 0.4, yend = 5.7,
           colour = fade, linewidth = 1.4) +
  annotate("segment", x = 0.945, xend = 0.905, y = 5.7, yend = 5.7,
           colour = fade, linewidth = 1.4) +
  annotate("segment", x = 0.945, xend = 0.905, y = 5.45, yend = 5.45,
           colour = fade, linewidth = 1.4) +
  annotate("segment", x = 0.055, xend = 0.095, y = 0.4, yend = 0.4,
           colour = fade, linewidth = 1.4) +
  annotate("segment", x = 0.055, xend = 0.095, y = 0.65, yend = 0.65,
           colour = fade, linewidth = 1.4) +
  # rungs
  geom_rect(aes(xmin = 0.055, xmax = 0.945, ymin = y - 0.42, ymax = y + 0.42),
            fill = band, colour = NA) +
  geom_text(aes(x = 0.5, y = y + 0.21, label = assay),
            size = 4.1, fontface = "bold", colour = text) +
  geom_text(aes(x = 0.5, y = y - 0.06, label = layer),
            size = 3.2, colour = gold, fontface = "italic") +
  geom_text(aes(x = 0.5, y = y - 0.29, label = finding),
            size = 3.1, colour = fade) +
  # the climb, on the left rail
  annotate("segment", x = 0.028, xend = 0.028, y = 0.6, yend = 5.4,
           colour = accent, linewidth = 1.1,
           arrow = arrow(length = unit(0.11, "cm"), type = "closed")) +
  annotate("text", x = 0.012, y = 3, label = "weaker        stronger",
           size = 2.9, colour = accent, angle = 90, hjust = 0.5) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0.2, 6.2), breaks = NULL) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

# taller canvas: five rungs need vertical room
ggsave(file.path(assets_dir(), "ladder.png"), p,
       width = 5.2, height = 4.1, dpi = fig_dpi, bg = bg)
cat("wrote", file.path(assets_dir(), "ladder.png"), "\n")
