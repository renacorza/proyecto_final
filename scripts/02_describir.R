## Script 02- Estadísticas descriptivas y gráficos -----------------------------

# Renato Cortez y Constanza Pinilla
# 03-12-2026

## Carga de paquetes -----------------------------------------------------------

library(dplyr)
library(ggplot2)
library(scales)
library(patchwork)
library(tidyverse)

## Carga de datos limpios del script 01_limpiar.R ------------------------------

exp_limpio <- read.csv("data/processed/exportaciones_limpio.csv")

exp_orden <- exp_limpio |> 
  mutate(pais_destino = fct_reorder(pais_destino, peso_bruto_kg, .fun = median),
         transporte   = fct_reorder(transporte, peso_bruto_kg, .fun = median),
         tipo_carga   = fct_reorder(tipo_carga, peso_bruto_kg, .fun = median))

# Se ordenan los datos según la mediana para mejor visualización en los gráficos.

## Gráfico general -------------------------------------------------------------

g_general <- ggplot(exp_orden, aes(x = pais_destino, y = peso_bruto_kg, color = transporte)) +
  stat_summary(
    fun = median,
    fun.min = ~ quantile(.x, 0.25),
    fun.max = ~ quantile(.x, 0.75),
    position = position_dodge(width = 0.65),
    size = 0.45) +
  coord_flip() +
  scale_y_log10(breaks = c(0.1, 1, 10, 100, 1000, 10000, 1e5),
                labels = label_number(scale_cut = cut_short_scale())) +
  facet_wrap(~ tipo_carga) +
  labs(
    title = "China lidera con los frigorizados y Argentina con la carga general",
    x = NULL,
    y = "Peso bruto (kg, escala log10)",
    color = "Vía de transporte",
    caption = "Fuente: Servicio Nacional de Aduanas"
  ) +
  theme_minimal(base_size = 11) +
  theme(legend.position = "bottom",
        plot.title = element_text(face = "bold", size = 13),
        strip.background = element_rect(fill = "grey92", color = "grey70", linewidth = 0.5),
        strip.text = element_text(face = "bold", size = 11, color = "grey15", margin = margin(t = 5, b = 5)),
        panel.border = element_rect(color = "grey70", fill = NA, linewidth = 0.5),
        panel.spacing = unit(1.2, "lines")) ; g_general

 # Incorpora todas las variables de estudio

## Gráficos de peso bruto por variable -----------------------------------------

escala_y_comun <- scale_y_log10(
  limits = c(0.01, 1e9),
  breaks = c(0.1, 1, 10, 100, 1000, 10000, 1e5, 1e6, 1e7, 1e8, 1e9),
  labels = label_number(scale_cut = cut_short_scale()))

tema_combinado <- theme_minimal(base_size = 11) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(face = "bold", size = 13),
    axis.text.x = element_text(angle = 35, hjust = 1, face = "bold"))

g1 <- ggplot(exp_orden, aes(x = transporte, y = peso_bruto_kg)) +
  geom_boxplot(fill = "#2B5C8F", alpha = 0.85, width = 0.55, outlier.shape = NA) +
  escala_y_comun +
  labs(title = "Los envíos marítimos llevan la carga de mayor peso",
       x = NULL,
       y = "Peso bruto (kg, escala log10)",
       caption = "Fuente: Servicio Nacional de Aduanas") +
  tema_combinado ; g1

g2 <- ggplot(exp_orden, aes(x = tipo_carga, y = peso_bruto_kg)) +
  geom_boxplot(fill = "#2E8B57", alpha = 0.85, width = 0.55, outlier.shape = NA) +
  escala_y_comun +
  labs(title = "Frigorizados, mucho peso y poca dispersión",
       x = NULL,
       y = "Peso bruto (kg, escala log10)",
       caption = "Fuente: Servicio Nacional de Aduanas") +
  tema_combinado ; g2

g3 <- ggplot(exp_orden, aes(x = pais_destino, y = peso_bruto_kg)) +
  geom_boxplot(fill = "#D95F02", alpha = 0.85, width = 0.55, outlier.shape = NA) +
  escala_y_comun +
  labs(title = "Las exportaciones de mayor peso van a China ",
       x = NULL,
       y = "Peso bruto (kg, escala log10)",
       caption = "Fuente: Servicio Nacional de Aduanas") +
  tema_combinado ; g3
 
g_combinado <- ((g1 | g2 | g3) & labs(caption = NULL, title = NULL)) +
  plot_layout(widths = c(5, 4, 11)) + 
  plot_annotation(
    tag_levels = "A",
    title = "Lejos y refrigerado: la fórmula de los envíos de mayor peso",
    subtitle = "Comparación del peso bruto por envío según transporte, tipo de carga y destino",
    caption = "Fuente: Elaboración propia con datos del Servicio Nacional de Aduanas (2026).",
    theme = theme(
      plot.title = element_text(face = "bold", size = 14),
      plot.subtitle = element_text(color = "grey40", size = 11))) ; g_combinado

## Guardado de figuras creadas -------------------------------------------------

dir.create("output/figuras", recursive = TRUE, showWarnings = FALSE)

ggsave("output/figuras/peso_general.pdf", g_general, width = 11, height = 6)
ggsave("output/figuras/via_transporte.pdf", g1, width = 11, height = 6)
ggsave("output/figuras/tipo_carga.pdf", g2, width = 11, height = 6)
ggsave("output/figuras/países.pdf", g3, width = 11, height = 6)
ggsave("output/figuras/transporte_carga_país.pdf", g_combinado, width = 11, height = 6)


ggsave("output/figuras/peso_general.png", g_general, width = 11, height = 6, dpi = 300)
ggsave("output/figuras/via_transporte.png", g1, width = 11, height = 6, dpi = 300)
ggsave("output/figuras/tipo_carga.png", g2, width = 11, height = 6, dpi = 300)
ggsave("output/figuras/países.png", g3, width = 11, height = 6, dpi = 300)
ggsave("output/figuras/transporte_carga_país.png", g_combinado, width = 11, height = 6, dpi = 300)



