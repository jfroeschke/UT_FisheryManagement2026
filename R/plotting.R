# R/plotting.R

make_impact_plot <- function(scores) {
  
  ggplot(
    scores,
    aes(
      x = time_horizon,
      y = score,
      color = dimension,
      group = dimension
    )
  ) +
    
    geom_hline(
      yintercept = 0,
      color = "gray50",
      linewidth = 0.6
    ) +
    
    geom_line(linewidth = 1.2) +
    
    geom_point(size = 3) +
    
    scale_y_continuous(
      limits = c(-5, 5),
      breaks = -5:5
    ) +
    
    scale_color_manual(
      values = c(
        "Biological" = "#238B45",
        "Economic" = "#2171B5",
        "Social" = "#D95F0E"
      )
    ) +
    
    labs(
      title = "Perceived Impacts Over Time",
      subtitle = "Student assessment of biological, economic, and social impacts",
      x = "Time horizon",
      y = "Impact score (-5 to +5)",
      color = "Impact dimension"
    ) +
    
    theme_minimal(base_size = 14) +
    
    theme(
      plot.title = element_text(face = "bold"),
      legend.position = "bottom",
      panel.grid.minor = element_blank()
    )
}