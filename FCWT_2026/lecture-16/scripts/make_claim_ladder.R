#!/usr/bin/env Rscript
# Slide: the claim ladder — what a claim needs, rung by rung.
# Data -> statistics -> DEG list -> pathway -> mechanism -> phenotype -> in vivo
# -> target engagement. Song et al. fills every rung; Wei et al. fills the
# correlation rungs and leaves the two animal rungs open. Each rung needs a figure.

source(file.path(dirname(sub("--file=", "", grep("--file=", commandArgs(FALSE), value = TRUE)[1])), "style.R"))

rungs <- data.frame(
  y = 8:1,
  rung = c("Data", "Statistics", "DEG list", "Pathway", "Mechanism",
           "Phenotype", "In vivo", "Target engagement"),
  song = c("Fig 4a", "DESeq2", "Fig 4b", "KEGG + GO", "p57 / CDK2 / cyclin E2",
           "90% G1 + xenograft", "Fig 8", "p-VEGFR2,\nCD31"),
  song_ok = c(TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
  wei = c("FPKM matrix", "limma", "865 DEGs", "28 MSigDB sets",
          "AXL, CD274, YES1", "colony, apoptosis", "not done", "not done"),
  wei_ok = c(TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, FALSE, FALSE)
)

song_fill <- ifelse(rungs$song_ok, accent, band)
wei_fill  <- ifelse(rungs$wei_ok, gold, band)

p <- ggplot(rungs) +
  geom_rect(aes(xmin = 0.04, xmax = 0.96, ymin = y - 0.45, ymax = y + 0.45),
            fill = band, colour = NA) +
  # Song column, filled where the rung is covered
  annotate("rect", xmin = 0.33, xmax = 0.63,
           ymin = rungs$y - 0.40, ymax = rungs$y + 0.40,
           fill = song_fill, alpha = 0.28) +
  # Wei column
  annotate("rect", xmin = 0.66, xmax = 0.96,
           ymin = rungs$y - 0.40, ymax = rungs$y + 0.40,
           fill = wei_fill, alpha = 0.24) +
  geom_text(aes(x = 0.16, y = y, label = rung), size = 3.0,
            fontfontface = "bold", colour = text, hjust = 0) +
  geom_text(aes(x = 0.48, y = y, label = song), size = 3.0, colour = text) +
  geom_text(aes(x = 0.81, y = y, label = wei), size = 3.0, colour = text) +
  geom_text(aes(x = 0.34, y = y, label = ifelse(song_ok, "+", "·")), size = 3.6,
            colour = accent, hjust = 1) +
  geom_text(aes(x = 0.67, y = y, label = ifelse(wei_ok, "+", "·")), size = 3.6,
            colour = gold, hjust = 1) +
  annotate("text", x = 0.48, y = 8.9, label = "Song et al. 2019", size = 3.8,
           fontface = "bold", colour = accent, hjust = 0.5) +
  annotate("text", x = 0.81, y = 8.9, label = "Wei et al. 2020", size = 3.8,
           fontface = "bold", colour = gold, hjust = 0.5) +
  annotate("text", x = 0.16, y = 8.9, label = "the rung", size = 3.8,
           fontface = "bold", colour = text, hjust = 0) +
  scale_x_continuous(limits = c(0, 1)) +
  scale_y_continuous(limits = c(0.3, 9.4), breaks = NULL) +
  theme_void() +
  theme(plot.background = element_rect(fill = bg, colour = NA),
        plot.margin = margin(6, 6, 6, 6))

ggsave(file.path(assets_dir(), "claim_ladder.png"), p,
       width = 5.6, height = 4.1, dpi = fig_dpi, bg = bg)
cat("wrote", file.path(assets_dir(), "claim_ladder.png"), "\n")
