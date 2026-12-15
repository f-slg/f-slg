# Adaptado de https://f-slg.github.io/fhirviews/articles/tasas-pobecu.html
# Recursos ficticios de Esmeraldas. No se requiere conexión a un servidor FHIR.
casos_fhir <- function() {
  codigos <- c("0809", "0802", "0801", "0805")
  dpa <- rep(codigos, c(8, 17, 120, 33))
  url <- "https://f-slg.github.io/fhirviews/StructureDefinition/codigo-dpa"
  pacientes <- lapply(seq_along(dpa), function(i) {
    list(resourceType = "Patient", id = paste0("p", i),
         address = list(list(use = "home",
           extension = list(list(url = url, valueString = dpa[i])))))
  })
  # Dos controles adicionales para comprobar los filtros de estado y año.
  n <- length(pacientes)
  eventos <- lapply(seq_len(n + 2L), function(i) {
    list(resourceType = "Condition", id = paste0("c", i),
         subject = list(reference = paste0("Patient/p", min(i, n))),
         code = list(text = "Evento simulado"),
         verificationStatus = list(coding = list(list(
           system = "http://terminology.hl7.org/CodeSystem/condition-ver-status",
           code = if (i == n + 1L) "refuted" else "confirmed"))),
         onsetDateTime = if (i == n + 2L) "2024-06-30" else "2025-06-30")
  })
  recursos <- fhirviews::fhir_recursos(c(pacientes, eventos))
  vp <- fhirviews::vista_leer(r"-({
    "name":"pacientes","resource":"Patient",
    "constant":[{"name":"dpa","valueUri":"https://f-slg.github.io/fhirviews/StructureDefinition/codigo-dpa"}],
    "select":[{"column":[
      {"name":"id","path":"getResourceKey()"},
      {"name":"dpa_canton","path":"address.where(use = 'home').extension(%dpa).value.first()"}
    ]}]
  })-")
  ve <- fhirviews::vista_leer(r"-({
    "name":"eventos","resource":"Condition",
    "where":[{"path":"verificationStatus.coding.where(code = 'confirmed').exists()"}],
    "select":[{"column":[
      {"name":"id","path":"subject.getReferenceKey(Patient)"},
      {"name":"inicio","path":"onset.ofType(dateTime)","type":"date"}
    ]}]
  })-")
  p <- fhirviews::vista_ejecutar(recursos, vp)
  e <- fhirviews::vista_ejecutar(recursos, ve)
  x <- merge(e, p, by = "id", all.x = TRUE)
  stopifnot(nrow(p) == n, !anyDuplicated(p$id), nrow(e) == n + 1L, !anyNA(x))
  x$anio <- as.integer(substr(x$inicio, 1, 4))
  x <- x[x$anio == 2025L, ]
  stopifnot(nrow(x) == n, all(x$dpa_canton %in% codigos))
  data.frame(dpa_canton = codigos, anio = 2025L,
             casos = tabulate(match(x$dpa_canton, codigos), nbins = length(codigos)))
}
