<h1 align="center">Dr. Fabricio Salas Guerrero</h1>

<p align="center"><strong>Médico epidemiólogo · Interoperabilidad clínica · Ciencia de datos en salud</strong><br>Ecuador</p>

<p align="center">
  <strong>Español</strong> · <a href="https://github.com/f-slg/f-slg/blob/main/README.en.md">English</a> &nbsp; | &nbsp;
  <a href="https://www.hl7ecuador.org/">HL7 Ecuador</a> ·
  <a href="https://www.linkedin.com/in/fslg/">LinkedIn</a> ·
  <a href="https://aipocrates.blog/">AIpócrates</a>
</p>

Trabajo en vigilancia epidemiológica en el **Ministerio de Salud Pública del Ecuador**,
presido **HL7 Ecuador** y enseño en programas de posgrado. Desarrollo herramientas
abiertas en R para responder preguntas de salud pública con registros clínicos,
datos de población y mapas.

[FHIR Stack for R](#fhir-stack-for-r) · [Paquetes](#paquetes-de-r) · [En preparación](#en-preparación) · [Ejemplo de Esmeraldas](#de-fhir-al-mapa-de-esmeraldas) · [Galería](#galería) · [Investigación y docencia](#investigación-y-docencia) · [Trayectoria](#trayectoria) · [Colaboración](#colaboración)

## FHIR Stack for R

Ecosistema abierto y modular para transformar, intercambiar y analizar datos de salud. R es la interfaz principal; los componentes nativos se utilizan cuando aportan valor medible. Cinco paquetes integran el flujo de interoperabilidad clínica, y un sexto paquete experimental conecta ese flujo con modelos analíticos comunes (CDM), inicialmente OMOP. Un séptimo, [fhirsafe](https://github.com/f-slg/fhirsafe), seudonimiza recursos FHIR y está en desarrollo.

```mermaid
flowchart TD
  S["Sistemas clínicos, HL7 y bases de datos"] --> E["fhiretl · extracción y reconciliación"]
  E --> B["fhirbuild · construcción y transformación"]
  C["fhircore · modelos e identidad"] --> B
  C --> E
  B --> V["fhirviews · cliente y SQL on FHIR"]
  V <--> F["Servidor FHIR R4 · HAPI / Helios"]
  V --> P["Análisis en R · pobecu / geoecu"]
  V --> O["fhircdm · transformación experimental"]
  O --> R["CDM · investigación observacional"]
  T["fhirstack · integración y reproducibilidad"] -.-> E
  T -.-> V
```

| Paquete | Responsabilidad | Estado y evidencia |
|---|---|---|
| [**fhircore**](https://github.com/f-slg/fhircore) | Catálogo versionado de modelos HL7® FHIR®, metadatos, identidad multisistema y diferencias estructurales. | [0.1.0 preparado](https://github.com/f-slg/fhircore/tree/0fc87bce11a6898dc70804e25ff5e39578c0e9cd) · [Pruebas multiplataforma](https://github.com/f-slg/fhircore/actions/runs/53011739370) |
| [**fhirbuild**](https://github.com/f-slg/fhirbuild) | Construcción estructural por versión y transformaciones acotadas de HL7 v2, v3 y CDA. | [0.2.0 preparado](https://github.com/f-slg/fhirbuild/tree/677a599cc194d79d0fc883239369af1e5af9817f) · [Pruebas multiplataforma](https://github.com/f-slg/fhirbuild/actions/runs/53015682575) |
| [**fhiretl**](https://github.com/f-slg/fhiretl) | Extracción, límites, precisión, reconciliación e integración desde fuentes heterogéneas. | [0.2.0 preparado](https://github.com/f-slg/fhiretl/tree/090e570ed6b2907890049d55ca5ad9241077ce0c) · [Pruebas multiplataforma](https://github.com/f-slg/fhiretl/actions/runs/53015713843) |
| [**fhirviews**](https://github.com/f-slg/fhirviews) | Cliente FHIR R4 y motor analítico SQL on FHIR desde R. | [CRAN 0.5.1](https://cran.r-project.org/package=fhirviews) · [0.6.0 preparado](https://github.com/f-slg/fhirviews/tree/04595aedb4ef9702530c311ecc74764433bfce29) |
| [**fhirstack**](https://github.com/f-slg/fhirstack) | Integración reproducible, comprobaciones de versiones y pruebas de extremo a extremo. | [0.1.0 preparado](https://github.com/f-slg/fhirstack/tree/3fab1795f580a4bbc30e21a97a2910ebeb0f0086) · [Pruebas en Windows y macOS](https://github.com/f-slg/fhirstack/actions/runs/53209210532) · [Guion de pruebas en Linux](https://github.com/f-slg/fhirstack/blob/3fab1795f580a4bbc30e21a97a2910ebeb0f0086/tools/check-linux.sh) |
| [**fhircdm**](https://github.com/f-slg/fhircdm) | Previsualización trazable FHIR R4 → OMOP CDM 5.4, primer adaptador. Tres tablas en el MVP; seis en la rama experimental; PCORnet 7.0 DEMOGRAPHIC experimental. | [Renombrado R verificado](https://github.com/f-slg/fhircdm/actions/runs/52030059329) · [Seis tablas en desarrollo](https://github.com/f-slg/fhircdm/actions/runs/52030065349) · [PCORnet experimental](https://github.com/f-slg/fhircdm/actions/runs/52030664230) |

**Versiones actuales (1 de enero de 2027).** Los enlaces de la tabla llevan al código probado de los cinco paquetes en preparación. La [prueba conjunta](https://github.com/f-slg/fhirstack/blob/3fab1795f580a4bbc30e21a97a2910ebeb0f0086/tools/check-linux.sh) instala en Linux los seis paquetes que coordina fhirstack y comprueba que funcionan juntos con datos ficticios; usa fhirviews 0.5.1, la versión publicada en CRAN. Se ejecuta en el equipo del autor, no en GitHub, y pasó el 1 de enero de 2027. Incluye la [revisión corregida de fhirsafe](https://github.com/f-slg/fhirsafe/tree/40a5bba55df2322b68e1f9734fad9e6a4e89a764), que todavía no debe usarse con datos reales. Las versiones preparadas todavía no se han enviado a CRAN.

**Historial: primera preparación de los cinco paquetes originales.** Corresponde a versiones anteriores a las de la tabla. [Manifiesto reproducible y SHA-256](https://github.com/f-slg/fhircore/blob/qa/final-five-source-freeze-no-submission/docs/FINAL-FIVE-SOURCE-FREEZE.md) · [CI de instalación conjunta](https://github.com/f-slg/fhircore/actions/runs/52006642444). Son archivos fuente preparados, no envíos ni aceptaciones de CRAN. Las ampliaciones de desarrollo y fhircdm no forman parte de esa versión congelada.

**Historial: resultados de laboratorio de versiones anteriores**

Estas pruebas se hicieron con candidatas de desarrollo previas a las versiones de la tabla.

- [Motores de bases de datos con fhiretl](https://github.com/f-slg/fhiretl/actions/runs/52003372264) y [construcción con varias versiones de FHIR](https://github.com/f-slg/fhirbuild/actions/runs/51995331443).
- [Integración exacta de los seis paquetes R](https://github.com/f-slg/fhirstack/actions/runs/52031657764): dos configuraciones experimentales con fhircdm, seis tablas OMOP y una vista DEMOGRAPHIC de PCORnet separada.
- [143 tipos de recurso R4](https://github.com/f-slg/fhirstack/actions/runs/52026692069): 147 ejemplos construidos y leídos estrictamente, 143 tablas SQLite y repetición idempotente por tabla; tres tipos especiales siguen rutas independientes. No equivale a conformidad clínica completa.
- [Matriz de capacidades](https://github.com/f-slg/fhiretl/blob/fb9ff5f9a5a443c5453adfcbae43204e5df4e142/docs/SIX-PACKAGE-CAPABILITY-MATRIX.md) · [límites y requisitos de publicación](https://github.com/f-slg/fhircore/blob/fb87a87985e048767643597217fda04be0301ee0/docs/SIX-RELEASE-BOUNDARY-REVIEW.md).

- [776 pares recurso-versión](https://github.com/f-slg/fhirbuild/actions/runs/51993381163): sondas estructurales acotadas y rechazos de campos desconocidos, de DSTU2 a R6 snapshot (experimental).
- [100.000 pacientes sintéticos](https://github.com/f-slg/fhirstack/actions/runs/52002622687) construidos y reconciliados con verificaciones de repetición y recuperación; una medición de laboratorio, no una garantía de rendimiento.
- [Helios HFS](https://github.com/f-slg/fhirstack/actions/runs/51980487200) y [HAPI FHIR](https://github.com/f-slg/fhiretl/actions/runs/51974335800): intercambio R4 aislado, complementando servidores FHIR.
- [Inventario independiente de HL7 Validator](https://github.com/f-slg/fhircore/actions/runs/52002118686): 146 informes de validación (59 sin errores/fallos fatales, 87 con incidencias), y [grafo sintético cerrado de vigilancia](https://github.com/f-slg/fhircore/actions/runs/52003213281) sin errores, con advertencias conservadas.

El propósito es complementar, no sustituir, servidores FHIR, OMOP y herramientas OHDSI. El alcance de cada prueba es explícito; la validación clínica, los perfiles nacionales, los vocabularios autorizados y la seguridad de producción requieren trabajo adicional. Todos los ejemplos citados usan datos ficticios.

*HL7® y FHIR® son marcas registradas de Health Level Seven International. Este ecosistema es independiente; no implica aval de HL7 u OHDSI, ni certificación clínica. La solicitud para usar «FHIR» en los nombres de estos proyectos se presentó a HL7 el 28 de diciembre de 2026 y está pendiente de aceptación escrita.*

## Paquetes de R

Paquetes publicados en CRAN para interoperabilidad y análisis de salud pública.

<table>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/fhirviews/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhirviews/a1657f80b23bf7784671fbde348db68310c5aeb0/man/figures/logo.png" height="66" alt="" /><br><strong>fhirviews</strong></a></td>
    <td>Convierte recursos HL7® FHIR® R4 en tablas con SQL on FHIR. También construye siete tipos de recursos R4 desde R o SQL con mapeos explícitos.<br><a href="https://f-slg.github.io/fhirviews/">Documentación</a> · <a href="https://github.com/f-slg/fhirviews/blob/main/README.es.md#de-sql-a-fhir">De SQL a FHIR</a> · <a href="https://doi.org/10.5281/zenodo.24238725">DOI</a><br>
      <a href="https://cran.r-project.org/package=fhirviews"><img src="https://www.r-pkg.org/badges/version/fhirviews" alt="CRAN · fhirviews" height="20" /></a>
      <a href="https://github.com/f-slg/fhirviews/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/fhirviews/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="fhirviews · R-CMD-check" height="20" /></a>
      <a href="https://github.com/f-slg/fhirviews/blob/main/README.es.md#conformidad-y-pruebas"><img src="https://img.shields.io/badge/SQL%20on%20FHIR-144%2F144-2a78d6.svg" alt="SQL on FHIR · 144/144" height="20" /></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/pobecu"><img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/logo.png" height="66" alt="" /><br><strong>pobecu</strong></a></td>
    <td>Elige la población de referencia por año, edad, sexo y lugar de residencia. Calcula tasas, ajusta por edad y compara escenarios demográficos.<br><a href="https://f-slg.github.io/pobecu/">Documentación</a> · <a href="https://doi.org/10.32614/CRAN.package.pobecu">DOI</a><br>
      <a href="https://cran.r-project.org/package=pobecu"><img src="https://www.r-pkg.org/badges/version/pobecu" alt="CRAN · pobecu" height="20" /></a>
      <a href="https://github.com/f-slg/pobecu/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/pobecu/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="pobecu · R-CMD-check" height="20" /></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/geoecu"><img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/logo.png" height="66" alt="" /><br><strong>geoecu</strong></a></td>
    <td>Crea mapas de provincias, cantones y parroquias del Ecuador. Incluye cuencas, lluvia y susceptibilidad a inundaciones.<br><a href="https://f-slg.github.io/geoecu/articles/galeria.html">Galería</a> · <a href="https://doi.org/10.32614/CRAN.package.geoecu">DOI</a><br>
      <a href="https://cran.r-project.org/package=geoecu"><img src="https://www.r-pkg.org/badges/version/geoecu" alt="CRAN · geoecu" height="20" /></a>
      <a href="https://github.com/f-slg/geoecu/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/geoecu/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="geoecu · R-CMD-check" height="20" /></a></td>
  </tr>
</table>

### En preparación

Estos seis paquetes completan el ecosistema FHIR en R. Están en GitHub para probarlos con **datos ficticios**. Todavía no están en CRAN y pueden cambiar.

<table>
  <tr>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhircore/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhircore/64e97009887b610c09e648b51e11f87afca84a09/man/figures/logo.png" height="110" alt="" /><br><strong>fhircore</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Modelos de FHIR® por versión, identidad y procedencia de los datos.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirbuild/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhirbuild/657911b33bbf1e2e15e722adbc7ed8d94d108251/man/figures/logo.png" height="110" alt="" /><br><strong>fhirbuild</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Construye recursos FHIR® desde tablas y desde mensajes HL7 v2, v3 y CDA.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhiretl/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhiretl/89a2773862abe80ad64e48abf05d00cea74aed65/man/figures/logo.png" height="110" alt="" /><br><strong>fhiretl</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Lleva los datos a tablas SQL, con control de cambios y recuperación.</td>
  </tr>
  <tr>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhircdm/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhircdm/3fb330f2d0a07b33a2bc49912a82c7d98361ebb6/man/figures/logo.png" height="110" alt="" /><br><strong>fhircdm</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Convierte FHIR® R4 a modelos de investigación, primero OMOP.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirsafe/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhirsafe/245aa3904647682b9a429c9e8e2099bef41230d7/man/figures/logo.png" height="110" alt="" /><br><strong>fhirsafe</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Seudonimiza recursos FHIR® R4. <strong>Aún no apto para datos reales.</strong></td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirstack/blob/main/README.es.md"><img src="https://raw.githubusercontent.com/f-slg/fhirstack/e9e7b11525a827816b03cb6b8a18141d5067cb3f/man/figures/logo.png" height="110" alt="" /><br><strong>fhirstack</strong></a><br>
      <img src="https://img.shields.io/badge/en%20preparaci%C3%B3n-e69f00.svg" alt="en preparación" height="20" /><br>Comprueba qué paquetes del ecosistema tienes y si sus versiones encajan.</td>
  </tr>
</table>

<a id="cómo-se-relacionan"></a>

## De FHIR al mapa de Esmeraldas

**¿El cantón con más casos tiene también la tasa más alta?** En este ejemplo con
178 casos ficticios, Esmeraldas concentra 120. San Lorenzo registra 33, pero su
población es menor y su tasa es la más alta de los tres cantones con datos.

![Tasas ficticias por 100.000 habitantes en 2025. San Lorenzo 59,37, Esmeraldas 51,67 y Eloy Alfaro 48,04. Los otros cuatro cantones carecen de recuento.](assets/mapa-tasas-esmeraldas.png)

**¿Por qué 223 cantones en el mapa nacional y 221 en las tasas?** Los límites
del CONALI de julio de 2026 incluyen dos cantones creados después del Censo 2022.
Para usar la población del INEC, agrupo los casos y los polígonos de la misma manera.

| Cantones del CONALI en 2026 | Unidad censal de 2022 |
|---|---|
| Borbón (`0809`) y Eloy Alfaro (`0802`) | Eloy Alfaro (`0802`) |
| Sevilla Don Bosco (`1413`) y Morona (`1401`) | Morona (`1401`) |

En Esmeraldas, **8 casos de Borbón + 17 de Eloy Alfaro** dan 25 casos sobre
52.040 habitantes, o **48,04 por 100.000**. Los cantones sin recuento quedan en gris.

[Recursos FHIR sintéticos](assets/casos_fhir.R) · [Código del mapa](assets/generar_mapa_tasas.R) · [Otro ejemplo con dengue simulado en cuatro provincias](https://f-slg.github.io/fhirviews/articles/tasas-pobecu.html)

<details>
<summary><strong>Reproducir las tasas y el mapa en R</strong></summary>

Si ya tienes `pobecu`, puedes empezar por los recuentos. Conserva los códigos
como texto para mantener los ceros iniciales.

```r
casos <- data.frame(dpa_canton = c("0809", "0802", "0801", "0805"),
                    anio = 2025, casos = c(8, 17, 120, 33))
casos$dpa_canton <- pobecu::homologar_canton(casos$dpa_canton)
casos <- aggregate(casos ~ dpa_canton + anio, casos, sum, na.action = na.pass)
pobecu::pob_tasa(casos, "casos", nivel = "canton", por = 100000)
```

El ejemplo completo usa `fhirviews` para cruzar 178 recursos `Patient` con 180
recursos `Condition`. Descarta un evento refutado y otro de 2024. Con los 178
eventos restantes, `pobecu` calcula las tasas y agrupa los límites de `geoecu`.
Los recursos se generan localmente, sin un servidor FHIR.

Para ejecutarlo, descarga [el repositorio](https://github.com/f-slg/f-slg/archive/refs/heads/main.zip),
descomprímelo y abre R en la carpeta que contiene `assets/`. Instala las dependencias una vez con R 4.1 o posterior.

```r
install.packages(c("pobecu", "geoecu", "sf", "ggplot2", "ragg", "remotes"))
options(timeout = max(600, getOption("timeout")))
remotes::install_github("f-slg/fhirviews", ref = "a1657f80b23bf7784671fbde348db68310c5aeb0")
```

Desde la terminal, ejecuta `Rscript assets/generar_mapa_tasas.R --fhir`.
El script genera las dos imágenes en `assets/`. Sin `--fhir` parte de los cuatro
recuentos. La primera ejecución descarga los límites de alta resolución.

</details>

<details>
<summary><strong>Versiones, pruebas y fuentes de población</strong></summary>

- **fhirviews.** En la rama principal, V8 y el motor experimental DuckDB pasan
  [144 de 144 pruebas cada uno](https://github.com/f-slg/fhirviews/blob/main/README.es.md#conformidad-y-pruebas)
  del banco incluido de SQL on FHIR (133 de la categoría *shareable* y 11 experimentales).
  El resultado se limita a esas pruebas. La [versión de CRAN](https://cran.r-project.org/package=fhirviews)
  puede ser anterior a la de GitHub.
- **pobecu.** La serie nacional del INEC cubre 1950–2050, la provincial
  1990–2035 y la cantonal 2010–2035. La serie parroquial de 2010–2035 es una
  estimación de pobecu que, en el escenario base, suma el total cantonal.
  La [auditoría de la versión 0.2.0](https://github.com/f-slg/pobecu/tree/main/validacion)
  del 28 de octubre de 2026 encontró coincidencia con los tabulados del INEC
  en 2.696.094 celdas de edad simple y 560.574 de grupos quinquenales.
  También puedes [rastrear los denominadores](https://github.com/f-slg/pobecu#procedencia-de-cada-cifra)
  y [ajustar tasas por edad](https://github.com/f-slg/pobecu/blob/main/inst/scripts/06_tasa_ajustada_edad.R).
- **geoecu.** La cartografía del CONALI comprende 24 provincias, 223 cantones y
  1.048 unidades parroquiales, además de las zonas en estudio. La
  [guía de mapas con pobecu](https://f-slg.github.io/pobecu/articles/pobecu-geoecu.html)
  explica cómo adaptar los límites a los denominadores.

</details>

## Galería

### ¿Cómo cambia la estructura por edad en Ecuador?

Las dos pirámides usan el mismo eje y expresan cada grupo como porcentaje de
la población nacional de su año. La proyección del INEC para 2050 muestra una
mayor proporción de personas de 65 años o más.

[![Pirámides por edad y sexo de Ecuador en 2025 y 2050. Se estrecha la base y crece el peso de las edades mayores. INEC, Revisión 2024.](https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramide-portada.png)](https://f-slg.github.io/pobecu/)

<details>
<summary><strong>Menores de cinco años en 2030 · Escenarios de fecundidad</strong></summary>

Para Ecuador, el escenario central de pobecu estima 1.064.178 menores de cinco
años frente a 1.273.862 en la proyección oficial del INEC. La diferencia nacional
es de **−16,5 %**. El escenario usa nacimientos registrados y es una estimación del paquete.

![Comparación del escenario central con la proyección oficial en seis provincias y referencia nacional de −16,5 %.](https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-menores-2030.png)

[Comparar las 24 provincias y consultar el método](https://github.com/f-slg/pobecu#escenarios-ajustados-por-la-fecundidad-registrada)

</details>

### ¿Qué parte de una cuenca queda en cada cantón?

El cruce con los límites cantonales reparte la cuenca preliminar de la estación
H0371 entre cinco cantones. Para el 5 de diciembre de 2026, CHIRPS v3 preliminar
estima **50,59 mm** de lluvia media, con datos en toda la cuenca.

[![Cuencas del Ecuador continental, estaciones hidrológicas y superficie de la cuenca H0371 por cantón.](https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-hidrografia.png)](https://github.com/f-slg/geoecu#cuencas-y-precipitación)

[Calcular la lluvia media y su cobertura](https://f-slg.github.io/geoecu/reference/geoecu_resumir_precipitacion.html) · [Galería cartográfica](https://f-slg.github.io/geoecu/articles/galeria.html)

<details>
<summary><strong>Susceptibilidad a inundaciones · Servicios de salud y vías</strong></summary>

Al 12 de diciembre de 2026, las zonas de susceptibilidad alta del MAG coincidían
con **32 establecimientos fijos**, **8 ubicaciones de unidades móviles** y
**454,78 km de vías estatales**. El cruce describe exposición potencial.
Para saber qué se inundó en un evento concreto hacen falta observaciones de ese evento.

![Establecimientos fijos y kilómetros de red vial estatal en zonas de susceptibilidad alta por provincia. Guayas registra 15 establecimientos y 201,16 km.](https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-exposicion.png)

[Fuentes, cobertura y limitaciones](https://f-slg.github.io/geoecu/articles/datos.html#exposicion-nacional)

</details>

### Más mapas y gráficos de población

Abre una colección para ver cada figura a tamaño completo. [Ejemplos cartográficos](https://github.com/f-slg/geoecu/blob/main/EJEMPLOS.md) · [Métodos demográficos](https://github.com/f-slg/pobecu/blob/main/GUIA.md)

<details>
<summary><strong>geoecu · Provincias, cantones y parroquias</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-provincias.png" width="100%" alt="Las 24 provincias por región natural, con Galápagos en un recuadro" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-cantones.png" width="100%" alt="Número de parroquias por cantón, con límites provinciales" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-parroquias.png" width="100%" alt="Tipos de parroquia y detalle de Puyango, Loja" />

</details>

<details>
<summary><strong>geoecu · Mapas nacionales, Loja y densidad de población</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-nacional.png" width="100%" alt="Cantones del Ecuador con Galápagos reubicado para la visualización" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-loja.png" width="100%" alt="Los 16 cantones de Loja y sus parroquias" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-densidad.png" width="100%" alt="Habitantes por kilómetro cuadrado en los tres niveles administrativos" />

</details>

<details>
<summary><strong>geoecu · Localidades, calles y usos del suelo</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-referencias.png" width="100%" alt="Localidades del Ecuador continental y detalle cantonal" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-osm-loja.png" width="100%" alt="Hidrografía, edificios, puntos de interés y vías de Loja según OpenStreetMap" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-cobertura-suelo.png" width="100%" alt="Cobertura de la cuenca H0371 según WorldCover y las clases históricas del MAE" />

</details>

<details>
<summary><strong>geoecu · Clima, precipitación y caudal en H0371</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-clima.png" width="100%" alt="Temperatura y humedad mensuales y lluvia diaria estimada por CHIRPS" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-eventos.png" width="100%" alt="Nivel máximo horario disponible por día y lluvia estimada en dos episodios de 2026" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-simulacion.png" width="100%" alt="Caudal observado y dos simulaciones para 2016 con distintos supuestos de lluvia" />

</details>

<details>
<summary><strong>geoecu · Susceptibilidad a inundaciones y accesos a servicios de salud</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-susceptibilidad.png" width="100%" alt="Proporción de la superficie de cada provincia en la categoría de susceptibilidad alta del MAG" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-exposicion.png" width="100%" alt="Establecimientos de salud y vía E491 en la cuenca H0371, con detalle de Montalvo" />

</details>

<details>
<summary><strong>pobecu · Población nacional y comparación provincial</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-principal.png" width="100%" alt="Ecuador entre 1950 y 2050, pirámides de 2025 y 2050 y densidad en 221 cantones censales" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-serie-1.png" width="100%" alt="Serie nacional del INEC con estimaciones hasta 2022 y proyecciones a partir de 2023" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-provincias-1.png" width="100%" alt="Las diez provincias más pobladas en 2025" />

</details>

<details>
<summary><strong>pobecu · Pirámides, envejecimiento y residencia urbana o rural</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramides.png" width="100%" alt="Distribución porcentual por edad y sexo a lo largo del tiempo" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramide-1.png" width="100%" alt="Población nacional por sexo y edad en 2025 y 2050" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-estructura.png" width="100%" alt="Envejecimiento en Ecuador y estructura urbana y rural en Chimborazo" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-areas-1.png" width="100%" alt="Composición urbana y rural de tres provincias en 2025" />

</details>

<details>
<summary><strong>pobecu · Densidad cantonal y estimaciones parroquiales</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-mapa-1.png" width="100%" alt="Densidad de los cantones de Loja en 2025 con límites agrupados a unidades censales" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-parroquias.png" width="100%" alt="Crecimiento parroquial estimado entre 2025 y 2035 y participación de las parroquias de Salinas" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-parroquias-1.png" width="100%" alt="Estimaciones de pobecu para las parroquias de Puyango" />

</details>

<details>
<summary><strong>pobecu · Reconstrucción histórica y escenarios hasta 2100</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-nacional-1.png" width="100%" alt="Serie nacional y bandas de simulación del modelo de pobecu" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-territorios-1.png" width="100%" alt="Reconstrucción y escenarios para Ecuador y sus territorios" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-sensibilidad-1.png" width="100%" alt="Sensibilidad de las cifras nacionales a cuatro supuestos del modelo" />

</details>

<details>
<summary><strong>pobecu · Fecundidad y población menor de cinco años</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-bayestfr.png" width="100%" alt="Tasa global de fecundidad de bayesTFR, variantes de pobecu y referencias del INEC y de Naciones Unidas" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-nacional-1.png" width="100%" alt="Proyección nacional del INEC comparada con escenarios ajustados por fecundidad" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-provincias-1.png" width="100%" alt="Diferencia provincial en la población de 0 a 4 años en 2030 entre el escenario central y la proyección oficial" />

</details>

<a id="investigación-y-trayectoria"></a>

## Investigación y docencia

**Publicaciones seleccionadas**

- [Metodología en la optimización de bases de datos de los sistemas de información en salud de Ecuador para el monitoreo en tiempo real de eventos críticos para la vigilancia epidemiológica](https://doi.org/10.16921/pfr.v8i3.292). Villagrán Pancho LE, **Salas Guerrero RF** y colaboradores. *Práctica Familiar Rural*, 2023.
- [Effectiveness of COVID-19 vaccines in Ecuador: A test-negative design](https://doi.org/10.1016/j.jvacx.2023.100404). Pérez-Tasigchana F y colaboradores, entre ellos **Salas R**. *Vaccine: X*, 2023. [PubMed](https://pubmed.ncbi.nlm.nih.gov/38033879/)

**Docencia de posgrado** en informática médica, analítica de datos y sistemas de
información en salud en la Universidad UTE y la Universidad Continental. También
participo en el curso de Telemedicina de la Escuela de Salud Pública del IAEN
y en el [comité científico de Cienf 2026](https://unl.edu.ec/cienf2026/comite-cientifico)
de la Universidad Nacional de Loja.

### Aprendizaje y prototipos

- [**Aprende FHIR**](https://f-slg.github.io/aprende-fhir/) · Taller en español con un caso ecuatoriano, fichas de recursos R4 y ejercicios en Postman, R y curl. [Código](https://github.com/f-slg/aprende-fhir)
- [**Agenda FHIR**](https://github.com/f-slg/agenda-fhir-r) · Prototipo educativo en R y Shiny con datos sintéticos. Lo desarrollé con Catherine Solarte Godoy y Néstor Fabián López en el FHIR Camp de HL7 Colombia.
- [**sql-on-fhir.js**](https://github.com/f-slg/sql-on-fhir.js) · Copia de la implementación de referencia que uso para contribuir el informe de conformidad de fhirviews.

Preparo *Ciencia de datos con R para la salud pública*, un libro abierto en Quarto con casos de Ecuador y Latinoamérica.

<a id="trabajo-institucional-y-colaborativo"></a>

## Trayectoria

<details>
<summary><strong>Experiencia profesional y trabajo institucional</strong></summary>

Presido [HL7 Ecuador](https://www.hl7ecuador.org/) desde 2025, tras ejercer como
copresidente. Trabajo en adopción de estándares y gobernanza de datos.
[Actividad institucional](https://www.linkedin.com/company/hl7-ecuador/)

En el Ministerio de Salud Pública del Ecuador trabajo como médico epidemiólogo y
analista de datos en vigilancia nacional. Antes fui director distrital de salud
y médico del primer nivel de atención en Loja.

Mis proyectos institucionales y colaborativos incluyen guías FHIR R4 en FSH
para Ecuador, perfiles IHE y un índice maestro de pacientes en borrador.
También trabajo en una plataforma de alertas con HAPI FHIR y Kafka probada con
datos sintéticos, vigilancia de infecciones asociadas a la atención en salud
y brotes, y una sala situacional con canales endémicos, pronósticos ARIMA y
detección de anomalías. Colaboro en investigaciones sobre inteligencia artificial
y grandes volúmenes de datos en salud.

</details>

<details>
<summary><strong>Estándares y herramientas</strong></summary>

- Interoperabilidad clínica con HL7 FHIR, SQL on FHIR, SNOMED CT, LOINC, CIE-11, DICOM, IHE, openEHR y GS1 Healthcare.
- Ingeniería de datos con Python, SQL, TypeScript, PostgreSQL, DuckDB, Kafka, CloudEvents y Docker.
- Análisis y publicación con R, `sf`, Shiny y Quarto.

</details>

<details>
<summary><strong>Formación</strong></summary>

- Medicina y maestría en Epidemiología, Universidad Nacional de Loja.
- **Doctorado en Inteligencia Artificial y *Machine Learning* en curso**, Walsh College (2025–2028).
- Postgraduate Program in Artificial Intelligence and Machine Learning: Business Applications, The University of Texas at Austin (2025).
- Curso de fundamentos de SNOMED CT, SNOMED International (2026). FHIR Camp de HL7 Colombia (2026).
- Formación en gerencia de instituciones de salud, telemedicina, interoperabilidad y ciencia de datos.

Historial académico, cargos y certificaciones actualizados en [LinkedIn](https://www.linkedin.com/in/fslg/).

</details>

<details>
<summary><strong>Divulgación</strong></summary>

- [La interoperabilidad basada en inteligencia artificial: ¿la nueva torre de Babel?](https://aipocrates.blog/2025/03/09/la-interoperabilidad-basada-en-inteligencia-artificial-la-nueva-torre-de-babel/)
- [El médico, la IA y la autopista cuántica (Parte 1)](https://aipocrates.blog/2025/08/03/el-medico-la-ia-y-la-autopista-cuantica-repensando-el-futuro-de-la-medicina-desde-la-interoperabilidad-sistemica-parte-1-2/)
- [AIpócrates](https://aipocrates.blog/): reflexiones sobre IA, estándares y transformación de la salud.

</details>

## Colaboración

Me interesa colaborar con equipos de Latinoamérica en interoperabilidad clínica,
vigilancia epidemiológica y análisis geográfico de la salud. Escríbeme por
[LinkedIn](https://www.linkedin.com/in/fslg/) para propuestas académicas o institucionales.
Para reportar un error o proponer código, abre un *issue* o una *pull request* en
[el repositorio correspondiente](https://github.com/f-slg?tab=repositories).
Puedes escribir en español o en inglés.
