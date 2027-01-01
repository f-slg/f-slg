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

[FHIR Stack for R](#fhir-stack-for-r) · [Packages](#r-packages) · [In preparation](#in-preparation) · [Esmeraldas example](#from-fhir-to-a-map-of-esmeraldas) · [Gallery](#gallery) · [Research and teaching](#research-and-teaching) · [Background](#background) · [Collaboration](#collaboration)

## FHIR Stack for R

An open, modular ecosystem for transforming, exchanging and analysing healthcare data. R is the primary interface, with native components where they add measurable value. Five packages integrate clinical interoperability, and a sixth independent experimental R package connects that workflow to analytical common data models (CDMs), initially OMOP. A seventh, [fhirsafe](https://github.com/f-slg/fhirsafe), pseudonymizes FHIR resources and is in development.

```mermaid
flowchart TD
  S["Clinical systems, HL7 and databases"] --> E["fhiretl · extraction and reconciliation"]
  E --> B["fhirbuild · construction and transformation"]
  C["fhircore · models and identity"] --> B
  C --> E
  B --> V["fhirviews · client and SQL on FHIR"]
  V <--> F["FHIR R4 server · HAPI / Helios"]
  V --> P["R analytics · pobecu / geoecu"]
  V --> O["fhircdm · experimental transformation"]
  O --> R["CDM · observational research"]
  T["fhirstack · integration and reproducibility"] -.-> E
  T -.-> V
```

| Package | Responsibility | Status and evidence |
|---|---|---|
| [**fhircore**](https://github.com/f-slg/fhircore) | Versioned HL7® FHIR® model catalogue, metadata, scoped identities and structural differences. | [0.1.0 prepared](https://github.com/f-slg/fhircore/tree/0fc87bce11a6898dc70804e25ff5e39578c0e9cd) · [Multiplatform checks](https://github.com/f-slg/fhircore/actions/runs/53011739370) |
| [**fhirbuild**](https://github.com/f-slg/fhirbuild) | Version-specific structural assembly and scoped HL7 v2, v3 and CDA transformations. | [0.2.0 prepared](https://github.com/f-slg/fhirbuild/tree/677a599cc194d79d0fc883239369af1e5af9817f) · [Multiplatform checks](https://github.com/f-slg/fhirbuild/actions/runs/53015682575) |
| [**fhiretl**](https://github.com/f-slg/fhiretl) | Data source extraction, limits, precision, reconciliation and FHIR integration. | [0.2.0 prepared](https://github.com/f-slg/fhiretl/tree/090e570ed6b2907890049d55ca5ad9241077ce0c) · [Multiplatform checks](https://github.com/f-slg/fhiretl/actions/runs/53015713843) |
| [**fhirviews**](https://github.com/f-slg/fhirviews) | FHIR R4 client and SQL on FHIR analytics engine in R. | [CRAN 0.5.1](https://cran.r-project.org/package=fhirviews) · [0.6.0 prepared](https://github.com/f-slg/fhirviews/tree/04595aedb4ef9702530c311ecc74764433bfce29) |
| [**fhirstack**](https://github.com/f-slg/fhirstack) | Reproducible integration, version checks and end-to-end diagnostics. | [0.1.0 prepared](https://github.com/f-slg/fhirstack/tree/3fab1795f580a4bbc30e21a97a2910ebeb0f0086) · [Windows and macOS checks](https://github.com/f-slg/fhirstack/actions/runs/53209210532) · [Linux check script](https://github.com/f-slg/fhirstack/blob/3fab1795f580a4bbc30e21a97a2910ebeb0f0086/tools/check-linux.sh) |
| [**fhircdm**](https://github.com/f-slg/fhircdm) | Traceable FHIR R4 → OMOP CDM 5.4 preview, first adapter. Three MVP tables; six in the experimental branch; PCORnet 7.0 DEMOGRAPHIC experimental. | [Verified R rename](https://github.com/f-slg/fhircdm/actions/runs/52030059329) · [Six development tables](https://github.com/f-slg/fhircdm/actions/runs/52030065349) · [Experimental PCORnet](https://github.com/f-slg/fhircdm/actions/runs/52030664230) |

**Current versions (1 January 2027).** The links in the table lead to the tested code of the five packages in preparation. The [joint check](https://github.com/f-slg/fhirstack/blob/3fab1795f580a4bbc30e21a97a2910ebeb0f0086/tools/check-linux.sh) installs on Linux the six packages that fhirstack coordinates and confirms that they work together with fictitious data; it uses fhirviews 0.5.1, the version published on CRAN. It runs on the author's computer, not on GitHub, and passed on 1 January 2027. It includes the [corrected revision of fhirsafe](https://github.com/f-slg/fhirsafe/tree/40a5bba55df2322b68e1f9734fad9e6a4e89a764), which must not yet be used with real data. The prepared versions have not been submitted to CRAN yet.

**History: first preparation of the original five packages.** It covers versions older than those in the table. [Reproducible manifest and SHA-256](https://github.com/f-slg/fhircore/blob/qa/final-five-source-freeze-no-submission/docs/FINAL-FIVE-SOURCE-FREEZE.md) · [Joint source installation CI](https://github.com/f-slg/fhircore/actions/runs/52006642444). These are prepared source packages, not CRAN submissions or acceptances. Development extensions and fhircdm are not part of the frozen set.

**History: laboratory results from earlier versions**

These checks used development candidates older than the versions in the table.

- [Database engines with fhiretl](https://github.com/f-slg/fhiretl/actions/runs/52003372264) and [construction with several FHIR versions](https://github.com/f-slg/fhirbuild/actions/runs/51995331443).
- [Exact six R package integration](https://github.com/f-slg/fhirstack/actions/runs/52031657764): two experimental configurations with fhircdm, six OMOP tables and a separate PCORnet DEMOGRAPHIC preview.
- [143 R4 resource types](https://github.com/f-slg/fhirstack/actions/runs/52026692069): 147 constructed/strictly read examples, 143 SQLite tables with per-table idempotent replay; three special resource types have separate paths. Not complete clinical conformance.
- [Capability matrix](https://github.com/f-slg/fhiretl/blob/fb9ff5f9a5a443c5453adfcbae43204e5df4e142/docs/SIX-PACKAGE-CAPABILITY-MATRIX.md) · [Release boundaries and prerequisites](https://github.com/f-slg/fhircore/blob/fb87a87985e048767643597217fda04be0301ee0/docs/SIX-RELEASE-BOUNDARY-REVIEW.md).

- [776 resource-version pairs](https://github.com/f-slg/fhirbuild/actions/runs/51993381163): bounded structural probes and unknown-field rejections, from DSTU2 through the experimental R6 snapshot.
- [100,000 synthetic patients](https://github.com/f-slg/fhirstack/actions/runs/52002622687) built and reconciled with replay and recovery checks. This is a laboratory measurement, not a performance guarantee.
- [Helios HFS](https://github.com/f-slg/fhirstack/actions/runs/51980487200) and [HAPI FHIR](https://github.com/f-slg/fhiretl/actions/runs/51974335800): isolated R4 interoperability, complementing FHIR servers.
- [Independent HL7 Validator inventory](https://github.com/f-slg/fhircore/actions/runs/52002118686): 146 validation outcomes (59 without errors/fatal issues, 87 with issues), and a [closed synthetic surveillance graph](https://github.com/f-slg/fhircore/actions/runs/52003213281) without errors, retaining warnings.

The goal is to complement, not replace, FHIR servers, OMOP and OHDSI tooling. Test scope is explicit; clinical validation, jurisdiction-specific profiles, authorised vocabularies and production security require additional work. All cited examples use synthetic data.

*HL7® and FHIR® are registered trademarks of Health Level Seven International. This independent ecosystem is not endorsed by HL7 or OHDSI, nor clinically certified. The application to use "FHIR" in the names of these projects was submitted to HL7 on 28 December 2026 and is awaiting written acceptance.*

## R packages

CRAN-published packages for interoperability and public health analytics.

<table>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/fhirviews/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhirviews/a1657f80b23bf7784671fbde348db68310c5aeb0/man/figures/logo.png" height="66" alt="" /><br><strong>fhirviews</strong></a></td>
    <td>Read HL7® FHIR® R4 resources as tables using SQL on FHIR. Build seven R4 resource types from R or SQL with explicit mappings.<br><a href="https://f-slg.github.io/fhirviews/">Documentation</a> · <a href="https://github.com/f-slg/fhirviews/blob/main/README.md#from-sql-to-fhir">SQL to FHIR</a> · <a href="https://doi.org/10.5281/zenodo.24238725">DOI</a><br>
      <a href="https://cran.r-project.org/package=fhirviews"><img src="https://www.r-pkg.org/badges/version/fhirviews" alt="CRAN · fhirviews" height="20" /></a>
      <a href="https://github.com/f-slg/fhirviews/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/fhirviews/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="fhirviews · R-CMD-check" height="20" /></a>
      <a href="https://github.com/f-slg/fhirviews/blob/main/README.md#conformance-and-tests"><img src="https://img.shields.io/badge/SQL%20on%20FHIR-144%2F144-2a78d6.svg" alt="SQL on FHIR · 144/144" height="20" /></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/pobecu/blob/main/README.en.md"><img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/logo.png" height="66" alt="" /><br><strong>pobecu</strong></a></td>
    <td>Choose the population at risk by year, age, sex and place of residence. Calculate rates, adjust them by age and compare demographic scenarios.<br><a href="https://f-slg.github.io/pobecu/">Documentation</a> · <a href="https://doi.org/10.32614/CRAN.package.pobecu">DOI</a><br>
      <a href="https://cran.r-project.org/package=pobecu"><img src="https://www.r-pkg.org/badges/version/pobecu" alt="CRAN · pobecu" height="20" /></a>
      <a href="https://github.com/f-slg/pobecu/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/pobecu/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="pobecu · R-CMD-check" height="20" /></a></td>
  </tr>
  <tr>
    <td align="center"><a href="https://github.com/f-slg/geoecu/blob/main/README.en.md"><img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/logo.png" height="66" alt="" /><br><strong>geoecu</strong></a></td>
    <td>Map Ecuador’s provinces, cantons and parishes in R. Explore watersheds, rainfall and flood susceptibility.<br><a href="https://f-slg.github.io/geoecu/articles/galeria.html">Map gallery</a> · <a href="https://doi.org/10.32614/CRAN.package.geoecu">DOI</a><br>
      <a href="https://cran.r-project.org/package=geoecu"><img src="https://www.r-pkg.org/badges/version/geoecu" alt="CRAN · geoecu" height="20" /></a>
      <a href="https://github.com/f-slg/geoecu/actions/workflows/R-CMD-check.yaml"><img src="https://github.com/f-slg/geoecu/actions/workflows/R-CMD-check.yaml/badge.svg?branch=main" alt="geoecu · R-CMD-check" height="20" /></a></td>
  </tr>
</table>

### In preparation

These six packages complete the FHIR ecosystem in R. They are on GitHub to try with **synthetic data**. They are not on CRAN yet and may change.

<table>
  <tr>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhircore/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhircore/64e97009887b610c09e648b51e11f87afca84a09/man/figures/logo.png" height="110" alt="" /><br><strong>fhircore</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>FHIR® models by version, identity and provenance of the data.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirbuild/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhirbuild/657911b33bbf1e2e15e722adbc7ed8d94d108251/man/figures/logo.png" height="110" alt="" /><br><strong>fhirbuild</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>Builds FHIR® resources from tables and from HL7 v2, v3 and CDA messages.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhiretl/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhiretl/89a2773862abe80ad64e48abf05d00cea74aed65/man/figures/logo.png" height="110" alt="" /><br><strong>fhiretl</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>Loads the data into SQL tables, with change control and recovery.</td>
  </tr>
  <tr>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhircdm/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhircdm/3fb330f2d0a07b33a2bc49912a82c7d98361ebb6/man/figures/logo.png" height="110" alt="" /><br><strong>fhircdm</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>Converts FHIR® R4 to research models, OMOP first.</td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirsafe/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhirsafe/245aa3904647682b9a429c9e8e2099bef41230d7/man/figures/logo.png" height="110" alt="" /><br><strong>fhirsafe</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>Pseudonymizes FHIR® R4 resources. <strong>Not ready for real data.</strong></td>
    <td align="center" valign="top" width="33%"><a href="https://github.com/f-slg/fhirstack/blob/main/README.md"><img src="https://raw.githubusercontent.com/f-slg/fhirstack/e9e7b11525a827816b03cb6b8a18141d5067cb3f/man/figures/logo.png" height="110" alt="" /><br><strong>fhirstack</strong></a><br>
      <img src="https://img.shields.io/badge/in%20preparation-e69f00.svg" alt="in preparation" height="20" /><br>Checks which packages of the ecosystem you have and if their versions fit.</td>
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
  [each pass 144 of 144 tests](https://github.com/f-slg/fhirviews/blob/main/README.md#conformance-and-tests)
  in the bundled SQL on FHIR suite (133 shareable and 11 experimental).
  This result applies only to those tests. The [CRAN version](https://cran.r-project.org/package=fhirviews)
  may be older than the GitHub one.
- **pobecu.** INEC’s national series spans 1950–2050, the provincial series
  1990–2035 and the canton series 2010–2035. The package estimates parish
  populations for 2010–2035. Under the baseline scenario they sum to each
  canton’s total. The [audit of version 0.2.0](https://github.com/f-slg/pobecu/tree/main/validacion)
  on 28 October 2026 found that 2,696,094 single-year age cells and 560,574
  five-year age group cells matched the INEC tables. The package also lets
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

### More maps and population charts

Explore individual collections below. Figure labels are in Spanish. [Map examples](https://github.com/f-slg/geoecu/blob/main/EXAMPLES.md) · [Population methods](https://github.com/f-slg/pobecu/blob/main/GUIDE.en.md)

<details>
<summary><strong>geoecu · Provinces, cantons and parishes</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-provincias.png" width="100%" alt="The 24 provinces by natural region, with a Galápagos inset" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-cantones.png" width="100%" alt="Parish counts per canton with provincial boundaries" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-parroquias.png" width="100%" alt="Parish types and a close-up of Puyango in Loja" />

</details>

<details>
<summary><strong>geoecu · National maps, Loja and population density</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-nacional.png" width="100%" alt="Ecuadorian cantons with Galápagos repositioned for display" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-loja.png" width="100%" alt="Loja’s 16 cantons and their parishes" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-densidad.png" width="100%" alt="Residents per square kilometre at three administrative levels" />

</details>

<details>
<summary><strong>geoecu · Settlements, streets and land cover</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-referencias.png" width="100%" alt="Mainland settlements and canton detail" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-osm-loja.png" width="100%" alt="OpenStreetMap waterways, buildings, points of interest and roads in Loja" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-cobertura-suelo.png" width="100%" alt="Land cover in the H0371 watershed from WorldCover and historical MAE classifications" />

</details>

<details>
<summary><strong>geoecu · Climate, rainfall and streamflow at H0371</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-clima.png" width="100%" alt="Monthly temperature and humidity and daily CHIRPS rainfall estimates" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-eventos.png" width="100%" alt="Daily peaks in available hourly river levels and estimated rainfall for two events in 2026" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-simulacion.png" width="100%" alt="Observed streamflow and two simulations for 2016 with different rainfall inputs" />

</details>

<details>
<summary><strong>geoecu · Flood susceptibility and access to health facilities</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-susceptibilidad.png" width="100%" alt="Share of each province in MAG’s high flood susceptibility class" />

<img src="https://raw.githubusercontent.com/f-slg/geoecu/d12b1103470ae589b0e88875ffd2c43d50f99473/man/figures/README-h0371-exposicion.png" width="100%" alt="Health facilities and road E491 in the H0371 watershed, with a close-up of Montalvo" />

</details>

<details>
<summary><strong>pobecu · National population and provincial comparisons</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-principal.png" width="100%" alt="Ecuador from 1950 to 2050, age pyramids in 2025 and 2050 and density in 221 census cantons" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-serie-1.png" width="100%" alt="INEC national estimates through 2022 and projections from 2023" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-provincias-1.png" width="100%" alt="The ten most populous provinces in 2025" />

</details>

<details>
<summary><strong>pobecu · Population pyramids, ageing and urban or rural residence</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramides.png" width="100%" alt="Age and sex distribution over time as a share of the population" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-piramide-1.png" width="100%" alt="Population by age and sex in 2025 and 2050" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-estructura.png" width="100%" alt="Ageing in Ecuador and urban and rural population structure in Chimborazo" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-areas-1.png" width="100%" alt="Urban and rural shares in three provinces in 2025" />

</details>

<details>
<summary><strong>pobecu · Canton density and parish estimates</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-mapa-1.png" width="100%" alt="Population density in Loja’s cantons in 2025 using census boundaries" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-parroquias.png" width="100%" alt="Estimated parish growth from 2025 to 2035 and parish population shares in Salinas" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-parroquias-1.png" width="100%" alt="Parish estimates for Puyango from pobecu" />

</details>

<details>
<summary><strong>pobecu · Historical reconstruction and scenarios to 2100</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-nacional-1.png" width="100%" alt="National series and simulation bands from the pobecu model" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-territorios-1.png" width="100%" alt="Reconstruction and scenarios for Ecuador and its territories" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-modelo-sensibilidad-1.png" width="100%" alt="Sensitivity of national totals to four model assumptions" />

</details>

<details>
<summary><strong>pobecu · Fertility and children under five</strong></summary>

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-bayestfr.png" width="100%" alt="Fertility trajectories from bayesTFR and pobecu compared with INEC and United Nations series" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-nacional-1.png" width="100%" alt="National INEC projection compared with fertility-adjusted scenarios" />

<img src="https://raw.githubusercontent.com/f-slg/pobecu/5e387596f7c7285e1a301e021469b5bca3bece9e/man/figures/README-escenarios-provincias-1.png" width="100%" alt="Provincial differences in the number of children under five in 2030 between the central scenario and official projection" />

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
