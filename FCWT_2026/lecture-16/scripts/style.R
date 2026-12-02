#!/usr/bin/env Rscript
# Shared style for every lecture-16 figure script, copied from lecture-09's style.R.
# Nothing here draws a figure.
#
# Canvas: 1120 x 640 px (5.6 x 3.2 in at 200 dpi). Palette matched to the deck's
# dark background: bg #1e2233, text #e6e6ef, accent pink #d6336c, gold #e7ad52,
# muted #98a3c7, grid #2a2f45, bold sans.

library(ggplot2)

bg     <- "#1e2233"
text   <- "#e6e6ef"
accent <- "#d6336c"
gold   <- "#e7ad52"
fade   <- "#98a3c7"
grid   <- "#2a2f45"
band   <- "#3a4160"

fig_w    <- 5.6
fig_h    <- 3.2
fig_dpi  <- 200

script_dir <- function() {
  a <- commandArgs(trailingOnly = FALSE)
  f <- grep("--file=", a, value = TRUE)
  if (length(f)) return(dirname(normalizePath(sub("--file=", "", f[1]))))
  getwd()
}

assets_dir <- function() normalizePath(file.path(script_dir(), "../_assets"))

# The dark theme shared by every bar figure: title, bold axis labels, muted ticks,
# panel grid under the bars, no border.
dark_theme <- function() {
  theme_minimal() +
    theme(
      plot.title   = element_text(size = 13.5, face = "bold", colour = text,
                                  hjust = 0, margin = margin(b = 6)),
      axis.title   = element_blank(),
      axis.text.x  = element_text(size = 10, colour = text),
      axis.text.y  = element_text(size = 9, colour = fade),
      axis.line    = element_blank(),
      panel.border = element_blank(),
      panel.grid.major.x = element_blank(),
      panel.grid.major.y = element_line(colour = grid, linewidth = 0.4),
      panel.grid.minor   = element_blank(),
      plot.background    = element_rect(fill = bg, colour = NA),
      panel.background   = element_rect(fill = bg, colour = NA),
      legend.position    = "top",
      legend.text        = element_text(size = 10, colour = text),
      plot.margin        = margin(10, 12, 10, 10)
    )
}

# Percent axis: 0 at the bottom, ticks every step, labels with the % sign.
pct_axis <- function(top, step) {
  scale_y_continuous(limits = c(0, top), breaks = seq(0, top, step),
                     expand = expansion(mult = c(0, 0.05)),
                     labels = function(x) paste0(x, "%"))
}

# Diagram label. ggplot's annotate("text", ...) takes `fontface`, not `face`; a
# call written with `face = "bold"` is dropped with "Ignoring unknown parameters:
# face", so bold diagram labels silently render plain. This wrapper takes a bold
# flag and can never send `face`.
lbl <- function(x, y, label, colour = text, size = 3.0, bold = FALSE,
                hjust = 0.5, vjust = 0.5) {
  annotate("text", x = x, y = y, label = label, size = size,
           fontface = if (bold) "bold" else "plain",
           colour = colour, hjust = hjust, vjust = vjust)
}

save_fig <- function(p, name) {
  ggsave(file.path(assets_dir(), name), p,
         width = fig_w, height = fig_h, dpi = fig_dpi, bg = bg)
  cat("wrote", file.path(assets_dir(), name), "\n")
}
