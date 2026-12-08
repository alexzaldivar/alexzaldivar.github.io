# Ejecutar desde la raíz: Rscript tests/probar_sitio.R
source("R/construir.R", encoding = "UTF-8")
entorno <- new.env()
source("epinexus/contenido.R", local = entorno, chdir = TRUE, encoding = "UTF-8")
base <- entorno$contenido
salida <- tempfile(fileext = ".html")
leer <- function() paste(readLines(salida, encoding = "UTF-8", warn = FALSE), collapse = "\n")
generar <- function(x = base) {
  suppressMessages(construir_sitio(contenido = x, salida = salida))
  leer()
}
contar <- function(patron, texto) {
  posiciones <- gregexpr(patron, texto, fixed = TRUE)[[1L]]
  if (posiciones[1L] < 0L) 0L else length(posiciones)
}
rechazar <- function(x) {
  anterior <- leer()
  resultado <- tryCatch({generar(x); NULL}, error = identity)
  stopifnot(inherits(resultado, "error"), identical(anterior, leer()))
}

# Generación reproducible y contenido de todas las áreas actuales.
original <- generar()
stopifnot(identical(original, generar()), grepl("Zaldívar Gómez", original, fixed = TRUE))
stopifnot(contar('class="service-tab"', original) == 4L, contar("<option", original) == 5L)
stopifnot(contar('class="publication"', original) == 1L, contar("<details>", original) == 3L)

# Un cambio de correo actualiza enlaces, formulario y metadatos en una sola ejecución.
cambio <- base
cambio$contacto$correo <- "proyectos@example.org"
pagina <- generar(cambio)
stopifnot(!grepl(base$contacto$correo, pagina, fixed = TRUE))
stopifnot(contar("mailto:proyectos@example.org", pagina) == 2L)
stopifnot(grepl('"email":"proyectos@example.org"', pagina, fixed = TRUE))

# El nuevo servicio aparece en pestaña, panel, formulario y datos estructurados.
nuevo <- base$servicios[[1L]]
nuevo$id <- "bioseguridad"
nuevo$nombre <- "Bioseguridad & prevención"
cambio$servicios <- c(base$servicios, list(nuevo))
pagina <- generar(cambio)
stopifnot(contar('class="service-tab"', pagina) == 5L, contar("<option", pagina) == 6L)
stopifnot(grepl('id="panel-bioseguridad"', pagina, fixed = TRUE))
stopifnot(grepl('data-interest="Bioseguridad &amp; prevención"', pagina, fixed = TRUE))
cambio$servicios <- list(nuevo)
pagina <- generar(cambio)
stopifnot(contar('class="service-tab"', pagina) == 1L, contar("<option", pagina) == 2L)
stopifnot(!grepl('id="panel-vigilancia"', pagina, fixed = TRUE))
json <- sub('.*<script type="application/ld\\+json">(.*?)</script>.*', "\\1", pagina)
stopifnot(is.list(jsonlite::fromJSON(json, simplifyVector = FALSE)$knowsAbout))

# Los textos se escapan como HTML y los cierres de script dentro de JSON son seguros.
cambio <- base
cambio$portada$descripcion <- 'Texto con "comillas", & acentos: México <script>alert(1)</script>'
cambio$sitio$descripcion_servicio <- "</script><script>alert(2)</script>"
pagina <- generar(cambio)
stopifnot(grepl("&lt;script&gt;alert(1)&lt;/script&gt;", pagina, fixed = TRUE))
stopifnot(!grepl("<script>alert", pagina, fixed = TRUE))
json <- sub('.*<script type="application/ld\\+json">(.*?)</script>.*', "\\1", pagina)
stopifnot(identical(jsonlite::fromJSON(json)$description, cambio$sitio$descripcion_servicio))

# Las listas opcionales pueden vaciarse y las publicaciones pueden crecer.
cambio <- base
cambio$investigacion$publicaciones <- c(base$investigacion$publicaciones, base$investigacion$publicaciones)
stopifnot(contar('class="publication"', generar(cambio)) == 2L)
cambio$investigacion$publicaciones <- list()
cambio$preguntas$items <- list()
pagina <- generar(cambio)
stopifnot(!grepl('id="research-title"', pagina, fixed = TRUE), !grepl('id="faq-title"', pagina, fixed = TRUE))

# Una edición incompleta no sustituye la última página generada.
cambio <- base
cambio$servicios[[2L]]$id <- cambio$servicios[[1L]]$id
rechazar(cambio)
cambio <- base
cambio$servicios <- list()
rechazar(cambio)
cambio <- base
cambio$portada$descripcion <- NULL
rechazar(cambio)
cambio <- base
cambio$contacto$correo <- "correo inválido"
rechazar(cambio)
cambio <- base
cambio$investigacion$enlace <- "javascript:alert(1)"
rechazar(cambio)
unlink(salida)
cat("Pruebas correctas: generación, servicios variables, contacto, publicaciones, escape y validación.\n")
