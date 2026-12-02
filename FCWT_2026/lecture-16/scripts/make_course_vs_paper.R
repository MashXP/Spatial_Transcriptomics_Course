#!/usr/bin/env Rscript
# Slide: the receipts table — course skill, what it produced in these papers,
# and what the paper needed beyond the course. The framing is honest: the course
# got you to the claim, not past it.
# Cell text is line-broken to stay inside its box: at size 2.4 mm a line of 26
# characters is ~32 mm, and the widest column is 48 mm.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

# column left edges and widths, in data units
c1x <- 0.02; c1w <- 0.26
c2x <- 0.30; c2w <- 0.32
c3x <- 0.64; c3w <- 0.34

rows <- data.frame(
  y = 4:1,
  course = c("Lecture 11\nCounts,\nnormalisation & PCA",
            "Lecture 12\nDESeq2, volcano\n& heatmap",
            "Lecture 13\nGO, KEGG, GSEA",
            "Beyond\nthe course"),
  claim = c("97% reads mapped;\nPC1 = 82% variance",
            "Song 2631 / 589 / 99\nDEGs; Wei 865",
            "7 KEGG + 10 GO BP (Song)\n28 MSigDB sets (Wei)",
            "signature comparison,\ncombination index, xenograft,\nIHC, STR authentication"),
  beyond = c("FPKM matrix,\nlog2 transform",
            "limma, + mean FPKM > 1\nexpression filter",
            "CCLE expression x CTRP\ndose-response join",
            "the clinical half\nof the paper")
)

p <- ggplot() +
  # header band: course skill | what it produced | what it needed beyond
  annotate("rect", xmin = c1x, xmax = c1x + c1w, ymin = 4.55, ymax = 5.15,
           fill = fade, colour = NA) +
  annotate("rect", xmin = c2x, xmax = c2x + c2w, ymin = 4.55, ymax = 5.15,
           fill = fade, colour = NA) +
  annotate("rect", xmin = c3x, xmax = c3x + c3w, ymin = 4.55, ymax = 5.15,
           fill = gold, colour = NA) +
  annotate("text", x = c1x + c1w / 2, y = 4.85, label = "the course skill",
           size = 3.0, fontface = "bold", colour = bg, hjust = 0.5) +
  annotate("text", x = c2x + c2w / 2, y = 4.85, label = "what it produced\nin these papers",
           size = 3.0, fontface = "bold", colour = bg, hjust = 0.5) +
  annotate("text", x = c3x + c3w / 2, y = 4.85, label = "what the paper\nneeded beyond",
           size = 3.0, fontface = "bold", colour = bg, hjust = 0.5) +
  # rows
  annotate("rect", xmin = c1x, xmax = c1x + c1w,
           ymin = rows$y - 0.47, ymax = rows$y + 0.47, fill = band, colour = NA) +
  annotate("rect", xmin = c2x, xmax = c2x + c2w,
           ymin = rows$y - 0.47, ymax = rows$y + 0.47, fill = band, colour = NA) +
  annotate("rect", xmin = c3x, xmax = c3x + c3w,
           ymin = rows$y - 0.47, ymax = rows$y + 0.47, fill = band,
           colour = gold, linewidth = 0.4) +
  geom_text(data = rows, aes(x = c1x + 0.012, y = y, label = course),
            size = 2.4, colour = text, fontface = "bold", hjust = 0) +
  geom_text(data = rows, aes(x = c2x + 0.012, y = y, label = claim),
            size = 2.4, colour = text, hjust = 0) +
  geom_text(data = rows, aes(x = c3x + 0.012, y = y, label = beyond),
            size = 2.4, colour = gold, hjust = 0) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0.3, 5.35)) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

ggsave(file.path(assets_dir(), "course_vs_paper.png"), p,
       width = 5.6, height = 3.6, dpi = fig_dpi, bg = bg)
cat("wrote", file.path(assets_dir(), "course_vs_paper.png"), "\n")
