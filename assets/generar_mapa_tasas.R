# Desde la raíz del repositorio / From the repository root
# Rscript assets/generar_mapa_tasas.R          # Recuentos / Counts
# Rscript assets/generar_mapa_tasas.R --fhir   # Recursos sintéticos / Synthetic resources
# pobecu >= 0.4.0, geoecu >= 0.4.2, sf, ggplot2, ragg
library(ggplot2)
library(grid)

casos <- data.frame(dpa_canton = c("0809", "0802", "0801", "0805"),
                    anio = 2025L, casos = c(8L, 17L, 120L, 33L))
if ("--fhir" %in% commandArgs(trailingOnly = TRUE)) {
  source("assets/casos_fhir.R", encoding = "UTF-8")
  casos <- casos_fhir()
}

# Asignar una sola población a la unidad censal de Eloy Alfaro y Borbón.
casos$dpa_canton <- pobecu::homologar_canton(casos$dpa_canton)
casos <- aggregate(casos ~ dpa_canton + anio, casos, sum, na.action = na.pass)
tasas <- pobecu::pob_tasa(casos, "casos", nivel = "canton", por = 1e5)
capa <- pobecu::pob_mapa("canton", anio = 2025, provincia = "Esmeraldas",
                         resolucion = "alta", crs = 32617)
mapa <- merge(capa, tasas[c("dpa_canton", "casos", "tasa")],
              by = "dpa_canton", all.x = TRUE)
orden <- order(mapa$tasa, decreasing = TRUE, na.last = NA)
datos <- mapa[orden, ]
stopifnot(nrow(casos) == 3L, all(casos$anio == 2025), nrow(mapa) == 7L,
          sum(is.na(mapa$tasa)) == 4L, nrow(datos) == 3L,
          all(datos$dpa_canton == c("0805", "0801", "0802")),
          all(datos$casos == c(33, 120, 25)),
          all(datos$poblacion == c(55584, 232221, 52040)),
          all(round(datos$tasa, 2) == c(59.37, 51.67, 48.04)))
print(sf::st_drop_geometry(datos)[c("canton", "casos", "poblacion", "tasa")])

# Números de orden compartidos por el mapa y el gráfico, independientes del DPA.
colores <- c("#07546C", "#157D85", "#399F99")
gris <- "#DBE5EC"
tinta <- "#123149"
secundario <- "#435E71"
mapa$relleno <- gris
mapa$relleno[orden] <- colores
puntos <- sf::st_sf(posicion = seq_len(nrow(datos)),
                   geometry = sf::st_point_on_surface(sf::st_geometry(datos)))

dibujar <- function(esp) {
  idioma <- function(es, en) if (esp) es else en
  archivo <- idioma("mapa-tasas-esmeraldas.png", "mapa-tasas-esmeraldas-en.png")
  ragg::agg_png(file.path("assets", archivo), width = 1800, height = 940,
                res = 144, background = "white")
  on.exit(grDevices::dev.off())
  grid.newpage()
  texto <- function(etiqueta, x, y, tam, color = tinta, negrita = FALSE, lado = "left") {
    grid.text(etiqueta, x, y, just = c(lado, "center"),
              gp = gpar(col = color, fontsize = tam,
                        fontface = if (negrita) "bold" else "plain"))
  }
  bloque <- function(x, y, ancho, alto, color) {
    grid.rect(x, y, ancho, alto, just = c("left", "center"),
              gp = gpar(fill = color, col = NA))
  }
  texto(idioma("Esmeraldas  ·  Tasas cantonales en 2025",
               "Esmeraldas  ·  Canton rates in 2025"), .035, .926, 24, tinta, TRUE)
  texto(idioma("Casos ficticios por 100.000 habitantes  ·  Unidades del Censo 2022",
               "Synthetic cases per 100,000 people  ·  2022 census boundaries"),
        .035, .844, 14.5, secundario)
  bloque(.035, .788, .93, .003, gris)

  mapa_local <- ggplot(mapa) +
    geom_sf(aes(fill = relleno), colour = "white", linewidth = .45) +
    scale_fill_identity() +
    geom_sf(data = puntos, shape = 21, colour = "white", fill = "white", size = 9) +
    geom_sf_text(data = puntos, aes(label = posicion), size = 5.2,
                 fontface = "bold", colour = tinta) +
    coord_sf(datum = NA, expand = FALSE) + theme_void()
  print(mapa_local, vp = viewport(x = .25, y = .47, width = .435, height = .58))
  bloque(.055, .142, .019, .033, gris)
  texto(idioma("Sin recuento de casos", "No case count available"),
        .085, .142, 12.3, secundario)

  for (i in seq_len(nrow(datos))) {
    y <- .709 - .216 * (i - 1)
    grid.circle(.524, y, r = unit(4.6, "mm"), gp = gpar(col = NA, fill = colores[i]))
    texto(i, .524, y, 13, "white", TRUE, "centre")
    texto(datos$canton[i], .553, y, 16, tinta, TRUE)
    valor <- formatC(datos$tasa[i], digits = 2, format = "f",
                     decimal.mark = idioma(",", "."))
    texto(valor, .96, y, 18, tinta, TRUE, "right")
    # Escala común y origen cero. Las barras representan tasas, no recuentos.
    bloque(.51, y - .069, .45 * datos$tasa[i] / 60, .028, colores[i])
    poblacion <- format(datos$poblacion[i], big.mark = idioma(".", ","),
                        decimal.mark = idioma(",", "."), trim = TRUE)
    texto(paste(datos$casos[i], idioma("casos en", "cases among"), poblacion,
                idioma("habitantes", "residents")), .51, y - .133, 12.4, secundario)
  }
  bloque(.035, .093, .93, .003, gris)
  texto(idioma("Población del INEC, Revisión 2024  ·  Límites del CONALI 2026 agrupados con pobecu",
               "INEC population, 2024 revision  ·  CONALI 2026 boundaries grouped with pobecu"),
        .035, .047, 11.4, secundario)
  invisible(NULL)
}
dibujar(TRUE)
dibujar(FALSE)
