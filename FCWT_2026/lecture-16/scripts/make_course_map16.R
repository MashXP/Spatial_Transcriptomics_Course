#!/usr/bin/env Rscript
# Slide 2: "Where Lecture 16 sits". Landscape course map.
# Module V, Bulk RNA-seq Analysis, drawn as a two-row snake of eight lectures.
# Lecture 16 is highlighted. The other modules sit as a footer strip so the map
# stays honest about where the bulk chain lives inside the course.
# Boxes and labels come from one data frame, so a label can never land off its box.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

# slot 1..4 left-to-right; row 2 is read left-to-right, row 1 right-to-left,
# so row 1 boxes must be placed from the right to keep the lecture numbers in order
centres <- c(0.12, 0.36, 0.60, 0.84)
row2_y <- 0.66
row1_y <- 0.32

boxes <- data.frame(
  cx = c(centres, rev(centres)),
  cy = c(rep(row2_y, 4), rep(row1_y, 4)),
  label = c("Lecture 11\nCounts, Normalisation\n& PCA",
            "Lecture 12\nDESeq2, Volcano\n& Heatmap",
            "Lecture 13\nGO, KEGG, GSEA",
            "Lecture 14\nBulk RNA-seq\nData Analysis",
            "Lecture 15\nBulk RNA-seq\nData Analysis",
            "Lecture 16\nReading a Paper\nLike a Biologist",
            "Lecture 17\nThe Report",
            "Lecture 18\nThe Report"),
  here = c(FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, FALSE, FALSE)
)

p <- ggplot() +
  # header band
  annotate("rect", xmin = 0.02, xmax = 0.98, ymin = 0.80, ymax = 0.92,
           fill = fade, colour = NA) +
  annotate("text", x = 0.50, y = 0.86, label = "Module V: Bulk RNA-seq Analysis",
           size = 4.0, fontface = "bold", colour = bg, hjust = 0.5) +
  # the eight lecture boxes, then the highlighted one on top
  geom_rect(data = boxes,
            aes(xmin = cx - 0.095, xmax = cx + 0.095,
                ymin = cy - 0.10, ymax = cy + 0.10),
            fill = band, colour = fade, linewidth = 0.4) +
  geom_rect(data = boxes[boxes$here, ],
            aes(xmin = cx - 0.095, xmax = cx + 0.095,
                ymin = cy - 0.10, ymax = cy + 0.10),
            fill = accent, alpha = 0.22, colour = accent, linewidth = 1.1) +
  geom_text(data = boxes, aes(x = cx, y = cy, label = label), size = 2.4,
            colour = text, hjust = 0.5,
            fontface = ifelse(boxes$here, "bold", "plain")) +
  # the snake: right along row 2, down, left along row 1
  annotate("segment", x = 0.215, xend = 0.265, y = row2_y, yend = row2_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.455, xend = 0.505, y = row2_y, yend = row2_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.695, xend = 0.745, y = row2_y, yend = row2_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.84, xend = 0.84, y = 0.56, yend = 0.42,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.745, xend = 0.695, y = row1_y, yend = row1_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.505, xend = 0.455, y = row1_y, yend = row1_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  annotate("segment", x = 0.265, xend = 0.215, y = row1_y, yend = row1_y,
           colour = fade, linewidth = 0.7,
           arrow = arrow(length = unit(0.09, "cm"), type = "closed")) +
  # the footer strip: the rest of the course
  annotate("rect", xmin = 0.02, xmax = 0.24, ymin = 0.04, ymax = 0.14,
           fill = band, colour = NA) +
  annotate("rect", xmin = 0.26, xmax = 0.48, ymin = 0.04, ymax = 0.14,
           fill = band, colour = NA) +
  annotate("rect", xmin = 0.50, xmax = 0.72, ymin = 0.04, ymax = 0.14,
           fill = band, colour = NA) +
  annotate("rect", xmin = 0.74, xmax = 0.98, ymin = 0.04, ymax = 0.14,
           fill = band, colour = NA) +
  annotate("text", x = 0.13, y = 0.09, label = "Module I\nBasics", size = 2.0,
           colour = fade, hjust = 0.5) +
  annotate("text", x = 0.37, y = 0.09, label = "Module II\nIntro to Bulk RNA-seq",
           size = 2.0, colour = fade, hjust = 0.5) +
  annotate("text", x = 0.61, y = 0.09, label = "Module III\nSingle-cell RNA-seq",
           size = 2.0, colour = fade, hjust = 0.5) +
  annotate("text", x = 0.86, y = 0.09, label = "Module IV\nSpatial Transcriptomics",
           size = 2.0, colour = fade, hjust = 0.5) +
  # what today is
  annotate("text", x = 0.60, y = 0.19, label = "the pipeline you built, applied to a real paper",
           size = 2.2, colour = gold, fontface = "italic", hjust = 0.5) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0, 1)) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

ggsave(file.path(assets_dir(), "course_map16.png"), p,
       width = 6.4, height = 3.4, dpi = fig_dpi, bg = bg)
cat("wrote", file.path(assets_dir(), "course_map16.png"), "\n")
