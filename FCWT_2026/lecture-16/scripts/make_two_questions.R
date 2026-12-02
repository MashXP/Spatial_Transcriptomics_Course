#!/usr/bin/env Rscript
# Slide: "The sequel" — same cells, same accession, two questions.
# Song et al. 2019 asks why the resistant cells arrest. Wei et al. 2020 asks
# which shelf drug kills them. The RNA is identical; the question is not.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

p <- ggplot() +
  # the shared box: same cells, same run
  geom_rect(aes(xmin = 0.30, xmax = 0.70, ymin = 0.62, ymax = 0.86),
            fill = band, colour = fade, linewidth = 0.5) +
  annotate("text", x = 0.50, y = 0.79, label = "PC9 / PC9GR", size = 4.1,
           face = "bold", colour = text) +
  annotate("text", x = 0.50, y = 0.70, label = "one sequencing run\nGSE129221", size = 3.2,
           colour = gold) +
  # two arrows to two questions
  annotate("segment", x = 0.40, xend = 0.18, y = 0.62, yend = 0.48,
           colour = accent, linewidth = 1.0, arrow = arrow(length = unit(0.12, "cm"), type = "closed")) +
  annotate("segment", x = 0.60, xend = 0.82, y = 0.62, yend = 0.48,
           colour = gold, linewidth = 1.0, arrow = arrow(length = unit(0.12, "cm"), type = "closed")) +
  # question boxes
  geom_rect(aes(xmin = 0.02, xmax = 0.34, ymin = 0.06, ymax = 0.44),
            fill = band, colour = accent, linewidth = 0.6) +
  geom_rect(aes(xmin = 0.66, xmax = 0.98, ymin = 0.06, ymax = 0.44),
            fill = band, colour = gold, linewidth = 0.6) +
  annotate("text", x = 0.18, y = 0.37, label = "Song et al. 2019", size = 3.6,
           face = "bold", colour = accent) +
  annotate("text", x = 0.18, y = 0.26, label = "WHY do the resistant\ncells arrest at the G1 gate?",
           size = 3.2, colour = text) +
  annotate("text", x = 0.18, y = 0.12, label = "mechanism + validation", size = 2.9,
           colour = fade, fontface = "italic") +
  annotate("text", x = 0.82, y = 0.37, label = "Wei et al. 2020", size = 3.6,
           face = "bold", colour = gold) +
  annotate("text", x = 0.82, y = 0.26, label = "WHICH shelf drug kills\nthem, and at what dose?",
           size = 3.2, colour = text) +
  annotate("text", x = 0.82, y = 0.12, label = "correlation + dose-response", size = 2.9,
           colour = fade, fontface = "italic") +
  annotate("text", x = 0.50, y = 0.94, label = "same RNA, two questions", size = 4.2,
           face = "bold", colour = text, hjust = 0.5) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0, 1)) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

save_fig(p, "two_questions.png")
