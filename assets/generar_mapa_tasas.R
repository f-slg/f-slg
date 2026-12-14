# Rscript assets/generar_mapa_tasas.R
# geoecu >= 0.4.2, pobecu >= 0.4.0, sf y ggplot2.
library(ggplot2)

casos <- data.frame(
  dpa_canton = c("0809", "0802", "0801", "0805"),
  anio = 2025,
  casos = c(8, 17, 120, 33)
)
casos$dpa_canton <- pobecu::homologar_canton(casos$dpa_canton)
casos <- aggregate(casos ~ dpa_canton + anio, casos, sum)
tasas <- pobecu::pob_tasa(casos, "casos", por = 100000)
capa <- pobecu::pob_mapa("canton", anio = 2025, provincia = "Esmeraldas",
                         resolucion = "alta", crs = 32617)
mapa <- merge(capa, tasas[c("dpa_canton", "tasa")],
              by = "dpa_canton", all.x = TRUE)
stopifnot(sum(casos$casos) == 178L, sum(is.finite(mapa$tasa)) == 3L,
          tasas$casos[tasas$dpa_canton == "0802"] == 25L)
observados <- mapa[is.finite(mapa$tasa), ]
puntos <- sf::st_point_on_surface(sf::st_geometry(observados))

for (idioma in c("es", "en")) {
  esp <- idioma == "es"
  numero <- formatC(observados$tasa, digits = 1, format = "f",
                    decimal.mark = if (esp) "," else ".")
  etiquetas <- sf::st_sf(texto = paste(observados$canton, numero, sep = "\n"),
                         geometry = puntos)
  grafico <- ggplot(mapa) +
    geom_sf(aes(fill = tasa), colour = "#FFFFFF", linewidth = 0.45) +
    geom_sf_label(data = etiquetas, aes(label = texto), fill = "#FFFFFF",
                  colour = "#142C41", size = 3.4, linewidth = 0.18) +
    scale_fill_viridis_c(option = "C", direction = -1, end = 0.86, begin = 0.12,
                         limits = c(0, NA), na.value = "#DFE6ED",
                         name = if (esp) "Casos por\n100.000 hab." else "Cases per\n100,000 people") +
    coord_sf(datum = NA, clip = "off") +
    labs(title = if (esp) "Tasas cantonales de ejemplo, Esmeraldas 2025"
                 else "Example canton rates, Esmeraldas 2025",
         subtitle = if (esp) "Casos ficticios agregados a unidades del Censo 2022"
                    else "Synthetic counts grouped to 2022 Census units",
         caption = if (esp) paste("Gris = sin numerador. Población: INEC, Revisión 2024.",
                                  "Límites: CONALI 2026, agrupados con pobecu.", sep = "\n")
                   else paste("Grey = no case count. Population: INEC, 2024 Revision.",
                              "Boundaries: CONALI 2026, grouped with pobecu.", sep = "\n")) +
    theme_void(base_size = 12) +
    theme(legend.position = "right", legend.key.height = grid::unit(21, "mm"),
          plot.background = element_rect(fill = "white", colour = NA),
          plot.title = element_text(size = 20, face = "bold", colour = "#142C41"),
          plot.subtitle = element_text(size = 13, colour = "#364E62",
                                        margin = margin(t = 4, b = 6)),
          plot.caption = element_text(size = 10, colour = "#364E62", hjust = 0,
                                       margin = margin(t = 8)),
          plot.margin = margin(18, 30, 16, 22))
  sufijo <- if (esp) "" else "-en"
  ggsave(file.path("assets", paste0("mapa-tasas-esmeraldas", sufijo, ".png")),
         grafico, width = 10.4, height = 6.2, dpi = 160, bg = "white")
}
