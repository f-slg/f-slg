<h1 align="center">Dr. Fabricio Salas Guerrero</h1>

<p align="center"><strong>Physician epidemiologist · Clinical interoperability · Health data science</strong><br>Ecuador</p>

<p align="center">
  <a href="https://github.com/f-slg">Español</a> · <strong>English</strong> &nbsp; | &nbsp;
  <a href="https://www.hl7ecuador.org/">HL7 Ecuador</a> ·
  <a href="https://www.linkedin.com/in/fslg/">LinkedIn</a> ·
  <a href="https://aipocrates.blog/">AIpócrates</a>
</p>

I work in epidemiological surveillance at **Ecuador’s Ministry of Public Health**,
serve as President of **HL7 Ecuador** and teach graduate courses. I develop
open-source R tools to answer public health questions using clinical records,
population data and maps.

[Packages](#r-packages) · [Esmeraldas example](#from-fhir-to-a-map-of-esmeraldas) · [Gallery](#gallery) · [Research and teaching](#research-and-teaching) · [Background](#background) · [Collaboration](#collaboration)

## R packages

<table>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/fhirviews/blob/main/README.en.md"><img src="https://raw.githubusercontent.com/f-slg/fhirviews/a1657f80b23bf7784671fbde348db68310c5aeb0/man/figures/logo.png" height="66" alt="" /><br><strong>fhirviews</strong></a></td>
    <td>Read HL7 FHIR R4 resources as tables using SQL on FHIR. Build seven R4 resource types from R or SQL with explicit mappings.<br><a href="https://f-slg.github.io/fhirviews/">Documentation</a> · <a href="https://github.com/f-slg/fhirviews/blob/main/README.en.md#from-sql-to-fhir">SQL to FHIR</a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/pobecu/blob/main/README.en.md"><img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/logo.png" height="66" alt="" /><br><strong>pobecu</strong></a></td>
    <td>Choose the population at risk by year, age, sex and place of residence. Calculate rates, apply age adjustment with the GitHub example and compare demographic scenarios.<br><a href="https://f-slg.github.io/pobecu/">Documentation</a> · <a href="https://cran.r-project.org/package=pobecu">CRAN</a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/geoecu/blob/main/README.en.md"><img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/logo.png" height="66" alt="" /><br><strong>geoecu</strong></a></td>
    <td>Map Ecuador’s provinces, cantons and parishes in R. Explore watersheds, rainfall and flood susceptibility in the GitHub version.<br><a href="https://f-slg.github.io/geoecu/articles/galeria.html">Map gallery</a> · <a href="https://cran.r-project.org/package=geoecu">CRAN</a></td>
  </tr>
</table>

<a id="how-they-fit-together"></a>

## From FHIR to a map of Esmeraldas

**Does the canton with the most cases also have the highest rate?** In this
example, Esmeraldas accounts for 120 of the 178 synthetic cases. San Lorenzo
has 33 cases and a smaller population, giving it the highest rate among the
three cantons with reported counts.

![Synthetic rates per 100,000 in 2025. San Lorenzo 59.37, Esmeraldas 51.67 and Eloy Alfaro 48.04. The other four cantons have no case count.](assets/mapa-tasas-esmeraldas-en.png)

**Why does the national map have 223 cantons while the population data cover
221?** CONALI’s July 2026 boundaries include two cantons created after the 2022
census. To match the population estimates from Ecuador’s national statistics
institute (INEC), I group the case counts and polygons in the same way.

| CONALI cantons in 2026 | 2022 census unit |
|---|---|
| Borbón (`0809`) and Eloy Alfaro (`0802`) | Eloy Alfaro (`0802`) |
| Sevilla Don Bosco (`1413`) and Morona (`1401`) | Morona (`1401`) |

In Esmeraldas province, **8 cases in Borbón + 17 in Eloy Alfaro** yield 25 cases
among 52,040 people, or **48.04 per 100,000**. Grey areas have no case count.

[Synthetic FHIR resources](assets/casos_fhir.R) · [Map code](assets/generar_mapa_tasas.R) · [Another example using simulated dengue cases in four provinces](https://f-slg.github.io/fhirviews/articles/tasas-pobecu.html)

<details>
<summary><strong>Reproduce the rates and map in R</strong></summary>

If you already have `pobecu`, start with the counts. Keep the codes as strings
to preserve leading zeros.

```r
casos <- data.frame(dpa_canton = c("0809", "0802", "0801", "0805"),
                    anio = 2025, casos = c(8, 17, 120, 33))
casos$dpa_canton <- pobecu::homologar_canton(casos$dpa_canton)
casos <- aggregate(casos ~ dpa_canton + anio, casos, sum, na.action = na.pass)
pobecu::pob_tasa(casos, "casos", nivel = "canton", por = 100000)
```

The full example uses `fhirviews` to join 178 `Patient` resources with 180
`Condition` resources. It excludes one refuted event and one from 2024.
For the remaining 178 events, `pobecu` calculates rates and groups boundaries
from `geoecu`. The script generates the resources locally without a FHIR server.

To run it, [download the repository](https://github.com/f-slg/f-slg/archive/refs/heads/main.zip),
unzip it and open R in the directory containing `assets/`. Install the dependencies once using R 4.1 or later.

```r
install.packages(c("pobecu", "geoecu", "sf", "ggplot2", "ragg", "remotes"))
options(timeout = max(600, getOption("timeout")))
remotes::install_github("f-slg/fhirviews", ref = "a1657f80b23bf7784671fbde348db68310c5aeb0")
```

Run `Rscript assets/generar_mapa_tasas.R --fhir` in your terminal. This writes
both images to `assets/`. Omit `--fhir` to start from the four counts. The first
run downloads high-resolution boundaries.

</details>

<details>
<summary><strong>Versions, test results and population sources</strong></summary>

- **fhirviews.** On the main branch, V8 and the experimental DuckDB engine
  [each pass 144 of 144 tests](https://github.com/f-slg/fhirviews/blob/main/README.en.md#conformance-and-tests)
  in the bundled SQL on FHIR suite (133 shareable and 11 experimental).
  This result applies only to those tests. The [0.5.1 CRAN resubmission](https://github.com/f-slg/fhirviews/pull/36)
  is tracked separately from GitHub development.
- **pobecu.** INEC’s national series spans 1950–2050, the provincial series
  1990–2035 and the canton series 2010–2035. The package estimates parish
  populations for 2010–2035. Under the baseline scenario they sum to each
  canton’s total. The [audit of version 0.2.0](https://github.com/f-slg/pobecu/tree/main/validacion)
  on 28 October 2026 found that 2,696,094 single-year age cells and 560,574
  five-year age group cells matched the INEC tables. The GitHub version lets
  you [trace denominators](https://github.com/f-slg/pobecu/blob/main/GUIDE.en.md#exporting-figures-with-their-provenance)
  and includes a [worked example of age adjustment](https://github.com/f-slg/pobecu/blob/main/inst/scripts/06_tasa_ajustada_edad.R).
- **geoecu.** CONALI’s maps cover 24 provinces, 223 cantons and 1,048 parish
  units, plus areas under review. The [mapping guide](https://f-slg.github.io/pobecu/articles/pobecu-geoecu.html)
  explains how to align boundaries with the population data.

</details>

## Gallery

### How is Ecuador’s age structure changing?

The pyramids share a horizontal scale. Each bar represents a percentage of the
national population in that year. INEC projects a larger share of people aged
65 and over by 2050.

[![Age and sex structure of Ecuador in 2025 and 2050. The base narrows as older groups account for a larger share. INEC, 2024 revision.](https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramide-portada-en.png)](https://github.com/f-slg/pobecu/blob/main/README.en.md)

<details>
<summary><strong>Children under five in 2030 · Fertility scenarios</strong></summary>

For Ecuador, the central scenario estimates 1,064,178 children under five
compared with 1,273,862 in INEC’s official projection. The national difference
is **−16.5%**. This scenario is a pobecu estimate based on registered births.

![Central scenario compared with the official projection in six provinces, with a national reference line at −16.5%.](https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-menores-2030-en.png)

[Compare all 24 provinces and review the method](https://github.com/f-slg/pobecu/blob/main/README.en.md#fertility-adjusted-scenarios)

</details>

### How much of a watershed lies in each canton?

The preliminary watershed for station H0371 spans five cantons. For 5 December
2026, preliminary CHIRPS v3 data give a mean rainfall estimate of **50.59 mm**
with coverage across the entire watershed.

[![Mainland Ecuador’s watersheds, hydrological stations and the area of H0371 in each canton. Figure labels in Spanish.](https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-hidrografia.png)](https://github.com/f-slg/geoecu/blob/main/README.en.md#watersheds-and-rainfall)

[Calculate rainfall and coverage](https://f-slg.github.io/geoecu/reference/geoecu_resumir_precipitacion.html) · [Map gallery](https://github.com/f-slg/geoecu/blob/main/EXAMPLES.md#thematic-maps-and-analysis)

<details>
<summary><strong>Flood susceptibility · Health services and roads</strong></summary>

On 12 December 2026, areas classified by MAG as highly susceptible to flooding
intersected **32 fixed health facilities**, **8 mobile unit locations** and
**454.78 km of national roads**. This analysis describes potential exposure.
Determining which places flooded during a specific event requires observations
from that event.

![Fixed health facilities and kilometres of national roads in highly susceptible areas by province. Guayas has 15 facilities and 201.16 km of roads. Figure labels in Spanish.](https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-exposicion.png)

[Sources, coverage and limitations](https://github.com/f-slg/geoecu/blob/main/README.en.md#national-flood-exposure-workflow)

</details>

<a id="research-and-background"></a>

## Research and teaching

**Selected publications**

- [Metodología en la optimización de bases de datos de los sistemas de información en salud de Ecuador para el monitoreo en tiempo real de eventos críticos para la vigilancia epidemiológica](https://doi.org/10.16921/pfr.v8i3.292). Villagrán Pancho LE, **Salas Guerrero RF** et al. *Práctica Familiar Rural*, 2023. In Spanish.
- [Effectiveness of COVID-19 vaccines in Ecuador: A test-negative design](https://doi.org/10.1016/j.jvacx.2023.100404). Pérez-Tasigchana F et al., including **Salas R**. *Vaccine: X*, 2023. [PubMed](https://pubmed.ncbi.nlm.nih.gov/38033879/)

I teach **graduate courses** in medical informatics, data analytics and health
information systems at Universidad UTE and Universidad Continental. I also
teach in the IAEN School of Public Health’s telemedicine course and serve on
the [Cienf 2026 scientific committee](https://unl.edu.ec/cienf2026/comite-cientifico)
at Universidad Nacional de Loja.

### Learning and prototypes

- [**Aprende FHIR**](https://f-slg.github.io/aprende-fhir/) · A Spanish-language workshop with an Ecuadorian case study, R4 resource guides and exercises in Postman, R and curl. [Code](https://github.com/f-slg/aprende-fhir)
- [**Agenda FHIR**](https://github.com/f-slg/agenda-fhir-r) · An educational R and Shiny prototype using synthetic data. I built it with Catherine Solarte Godoy and Néstor Fabián López at HL7 Colombia’s FHIR Camp.
- [**sql-on-fhir.js**](https://github.com/f-slg/sql-on-fhir.js) · My fork of the reference implementation, used to contribute the fhirviews conformance report.

I am writing *Ciencia de datos con R para la salud pública*, an open book in Spanish built with Quarto and illustrated with cases from Ecuador and Latin America.

<a id="institutional-and-collaborative-work"></a>

## Background

<details>
<summary><strong>Professional experience and institutional projects</strong></summary>

I have served as President of [HL7 Ecuador](https://www.hl7ecuador.org/) since 2025,
after serving as co-chair. My work focuses on standards adoption and data governance.
[Chapter activities](https://www.linkedin.com/company/hl7-ecuador/)

At Ecuador’s Ministry of Public Health, I work as an epidemiologist and data
analyst in national surveillance. I previously served as district health director
and primary care physician in Loja.

My collaborative projects include draft FHIR R4 implementation guides for Ecuador
written in FSH, IHE profiles and a master patient index. I also work on an alerting
platform using HAPI FHIR and Kafka tested with synthetic data, surveillance of
healthcare-associated infections and outbreaks, and a situation room with endemic
channels, ARIMA forecasts and anomaly detection. I collaborate on research into
artificial intelligence and large health datasets.

</details>

<details>
<summary><strong>Standards and tools</strong></summary>

- Clinical interoperability with HL7 FHIR, SQL on FHIR, SNOMED CT, LOINC, ICD-11, DICOM, IHE, openEHR and GS1 Healthcare.
- Data engineering with Python, SQL, TypeScript, PostgreSQL, DuckDB, Kafka, CloudEvents and Docker.
- Analysis and publishing with R, `sf`, Shiny and Quarto.

</details>

<details>
<summary><strong>Education</strong></summary>

- MD and MSc in Epidemiology, Universidad Nacional de Loja.
- **Doctorate in Artificial Intelligence and Machine Learning in progress**, Walsh College (2025–2028).
- Postgraduate Program in Artificial Intelligence and Machine Learning: Business Applications, The University of Texas at Austin (2025).
- SNOMED CT Foundation course, SNOMED International (2026). FHIR Camp, HL7 Colombia (2026).
- Training in healthcare management, telemedicine, interoperability and data science.

Up-to-date academic history, positions and certifications on [LinkedIn](https://www.linkedin.com/in/fslg/).

</details>

<details>
<summary><strong>Writing (in Spanish)</strong></summary>

- [AI-based interoperability: the new Tower of Babel?](https://aipocrates.blog/2025/03/09/la-interoperabilidad-basada-en-inteligencia-artificial-la-nueva-torre-de-babel/)
- [The physician, AI and the quantum highway (Part 1)](https://aipocrates.blog/2025/08/03/el-medico-la-ia-y-la-autopista-cuantica-repensando-el-futuro-de-la-medicina-desde-la-interoperabilidad-sistemica-parte-1-2/)
- [AIpócrates](https://aipocrates.blog/): essays on AI, standards and the transformation of health care.

</details>

## Collaboration

I welcome collaborations with teams across Latin America on clinical interoperability,
epidemiological surveillance and health geography. Contact me on
[LinkedIn](https://www.linkedin.com/in/fslg/) for academic or institutional projects.
To report a bug or contribute code, open an issue or pull request in the
[relevant repository](https://github.com/f-slg?tab=repositories).
English and Spanish are both welcome.
