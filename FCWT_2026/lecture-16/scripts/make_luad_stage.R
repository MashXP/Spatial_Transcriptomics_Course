#!/usr/bin/env Rscript
# Slide: most lung adenocarcinoma is found late, and stage is what decides
# survival. SEER 21 (2016-2022), lung and bronchus: 24% localized / 65.5%
# 5-year survival, 21% regional / 38.2%, 51% distant / 10.5%.
source(file.path(dirname(normalizePath(sub("--file=", "", grep("--file=", commandArgs(trailingOnly = FALSE), value = TRUE)[1]))), "style.R"))

d <- data.frame(
  stage  = rep(c("Localized", "Regional", "Distant"), 2),
  metric = rep(c("Diagnosed at this stage", "Alive after 5 years"), each = 3),
  value  = c(24, 21, 51, 65.5, 38.2, 10.5)
)
d$stage  <- factor(d$stage, levels = c("Localized", "Regional", "Distant"))

p <- ggplot(d, aes(stage, value, fill = metric)) +
  geom_col(position = position_dodge(0.72), width = 0.62) +
  geom_text(aes(label = paste0(value, "%")), position = position_dodge(0.72),
            vjust = -0.4, size = 4.4, colour = text, fontface = "bold") +
  scale_fill_manual(values = c("Diagnosed at this stage" = fade,
                               "Alive after 5 years"      = gold),
                    guide = guide_legend(title = NULL)) +
  pct_axis(80, 20) +
  labs(title = "Stage at diagnosis, and what it means for survival") +
  dark_theme()

save_fig(p, "luad_stage.png")
