# Generador estático: R prepara los contenidos; Mustache aplica la plantilla.
# Las clases y la estructura visual pertenecen a plantillas/pagina.html y a los CSS.

validar_contenido <- function(contenido) {
  error <- function(ruta, mensaje) stop(paste0(ruta, ": ", mensaje), call. = FALSE)
  texto <- function(x) {
    is.atomic(x) && length(x) == 1L && !is.na(x) && nzchar(trimws(as.character(x)))
  }
  campos <- function(x, nombres, ruta) {
    if (!is.list(x)) error(ruta, "debe ser una lista de R.")
    for (nombre in nombres) {
      if (!texto(x[[nombre]])) error(paste(ruta, nombre, sep = "$"), "falta un texto o valor válido.")
    }
  }
  elementos <- function(x, nombres, ruta, vacio = FALSE) {
    if (!is.list(x) || (!vacio && !length(x))) error(ruta, "debe contener elementos list(...).")
    for (i in seq_along(x)) campos(x[[i]], nombres, paste0(ruta, "[[", i, "]]"))
  }
  vector_texto <- function(x, ruta) {
    if (!is.character(x) || !length(x) || anyNA(x) || any(!nzchar(trimws(x)))) {
      error(ruta, "use c(\"Texto 1\", \"Texto 2\") con textos no vacíos.")
    }
  }
  url_web <- function(x, ruta) {
    if (!texto(x) || !grepl("^https?://[^[:space:]<>]+$", x)) error(ruta, "use una URL completa http:// o https://.")
  }
  if (!is.list(contenido)) error("contenido", "debe ser una lista de R.")
  campos(contenido$sitio, c("nombre", "subtitulo", "idioma", "locale", "url", "titulo", "descripcion",
    "titulo_social", "descripcion_social", "descripcion_servicio", "anio"), "sitio")
  url_web(contenido$sitio$url, "sitio$url")
  campos(contenido$interfaz, c("saltar", "menu", "navegacion", "servicios", "proposito", "nueva_pestana",
    "inicio", "volver"), "interfaz")
  elementos(contenido$navegacion, c("destino", "texto"), "navegacion")
  for (enlace in contenido$navegacion) {
    if (!enlace$destino %in% c("#inicio", "#servicios", "#enfoque", "#perfil", "#contacto")) {
      error("navegacion$destino", "el destino debe corresponder a una sección de la página.")
    }
    if (!is.logical(enlace$boton) || length(enlace$boton) != 1L || is.na(enlace$boton)) {
      error("navegacion$boton", "use TRUE o FALSE.")
    }
  }
  campos(contenido$portada, c("antetitulo", "titulo", "destacado", "descripcion", "accion_principal",
    "accion_secundaria", "nota"), "portada")
  campos(contenido$ilustracion, c("encabezado", "titulo", "descripcion", "vigilancia", "conexiones",
    "territorio", "leyenda", "tipo"), "ilustracion")
  elementos(contenido$propositos, c("icono", "verbo", "objeto"), "propositos")
  campos(contenido$especialidades, c("antetitulo", "titulo", "descripcion", "resultados_etiqueta",
    "publicos_etiqueta", "publicos"), "especialidades")
  elementos(contenido$servicios, c("id", "icono", "nombre", "resumen", "titulo", "descripcion",
    "resultados", "enlace_texto"), "servicios")
  ids <- vapply(contenido$servicios, function(x) as.character(x$id), character(1))
  if (any(!grepl("^[a-z][a-z0-9-]*$", ids)) || anyDuplicated(ids)) {
    error("servicios$id", "los id deben ser únicos y usar minúsculas, números o guiones, sin espacios ni acentos.")
  }
  nombres <- vapply(contenido$servicios, function(x) as.character(x$nombre), character(1))
  if (anyDuplicated(nombres)) error("servicios$nombre", "use nombres distintos para identificar las opciones del formulario.")
  for (i in seq_along(contenido$servicios)) {
    vector_texto(contenido$servicios[[i]]$puntos, paste0("servicios[[", i, "]]$puntos"))
  }
  campos(contenido$enfoque, c("antetitulo", "titulo", "descripcion"), "enfoque")
  elementos(contenido$enfoque$pasos, c("icono", "titulo", "descripcion"), "enfoque$pasos")
  campos(contenido$investigacion, c("antetitulo", "titulo", "descripcion", "enlace", "enlace_texto"), "investigacion")
  url_web(contenido$investigacion$enlace, "investigacion$enlace")
  elementos(contenido$investigacion$publicaciones, c("revista", "tipo", "titulo", "idioma", "autores", "nota", "doi"),
    "investigacion$publicaciones", vacio = TRUE)
  for (i in seq_along(contenido$investigacion$publicaciones)) {
    publicacion <- contenido$investigacion$publicaciones[[i]]
    elementos(publicacion$metricas, c("etiqueta", "valor"), paste0("investigacion$publicaciones[[", i, "]]$metricas"), vacio = TRUE)
    if (!grepl("^10\\.[0-9]{4,9}/[^[:space:]<>]+$", publicacion$doi)) {
      error(paste0("investigacion$publicaciones[[", i, "]]$doi"), "escriba el identificador DOI, sin https://doi.org/.")
    }
  }
  campos(contenido$perfil, c("antetitulo", "nombre", "nombre_completo", "iniciales", "areas"), "perfil")
  vector_texto(contenido$perfil$parrafos, "perfil$parrafos")
  elementos(contenido$perfil$credenciales, c("grado", "institucion"), "perfil$credenciales")
  campos(contenido$preguntas, c("antetitulo", "titulo"), "preguntas")
  elementos(contenido$preguntas$items, c("pregunta", "respuesta"), "preguntas$items", vacio = TRUE)
  campos(contenido$contacto, c("antetitulo", "titulo", "descripcion", "correo", "ubicacion", "ciudad", "pais",
    "copiar", "copiado", "error_copia"), "contacto")
  if (!grepl("^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$", contenido$contacto$correo)) {
    error("contacto$correo", "escriba una dirección de correo válida.")
  }
  campos(contenido$contacto$formulario, c("titulo", "etiqueta_area", "consulta_general", "etiqueta_resumen",
    "placeholder", "boton", "nota"), "contacto$formulario")
  if (contenido$contacto$formulario$consulta_general %in% nombres) {
    error("contacto$formulario$consulta_general", "debe distinguirse de los nombres de servicios.")
  }
  campos(contenido$contacto$borrador, c("saludo", "introduccion", "despedida"), "contacto$borrador")
  campos(contenido$pie, "lema", "pie")
  invisible(contenido)
}

construir_sitio <- function(raiz = ".", contenido = NULL, salida = file.path(raiz, "epinexus", "index.html")) {
  for (paquete in c("whisker", "jsonlite")) {
    if (!requireNamespace(paquete, quietly = TRUE)) {
      stop('Instale las dependencias una sola vez: install.packages(c("whisker", "jsonlite"))', call. = FALSE)
    }
  }
  carpeta <- file.path(normalizePath(raiz, mustWork = TRUE), "epinexus")
  if (is.null(contenido)) {
    entorno <- new.env(parent = globalenv())
    source(file.path(carpeta, "contenido.R"), local = entorno, chdir = TRUE, encoding = "UTF-8")
    if (!exists("contenido", envir = entorno, inherits = FALSE)) {
      stop("contenido.R debe definir el objeto contenido <- list(...).", call. = FALSE)
    }
    contenido <- entorno$contenido
  }
  validar_contenido(contenido)
  contenido$investigacion$mostrar <- length(contenido$investigacion$publicaciones) > 0L
  contenido$preguntas$mostrar <- length(contenido$preguntas$items) > 0L
  contenido$investigacion$publicaciones <- lapply(contenido$investigacion$publicaciones, function(x) {
    x$tiene_metricas <- length(x$metricas) > 0L
    x
  })
  datos <- list(
    "@context" = "https://schema.org", "@type" = "ProfessionalService",
    name = contenido$sitio$nombre, url = contenido$sitio$url,
    description = contenido$sitio$descripcion_servicio, email = contenido$contacto$correo,
    founder = list("@type" = "Person", name = contenido$perfil$nombre_completo),
    address = list("@type" = "PostalAddress", addressLocality = contenido$contacto$ciudad,
      addressCountry = contenido$contacto$pais),
    knowsAbout = I(vapply(contenido$servicios, function(x) as.character(x$nombre), character(1)))
  )
  json <- as.character(jsonlite::toJSON(datos, auto_unbox = TRUE))
  # Impide que un texto como </script> cierre el bloque JSON-LD del documento.
  contenido$datos_estructurados <- gsub("<", "\\u003c", json, fixed = TRUE)
  plantilla <- readLines(file.path(carpeta, "plantillas", "pagina.html"), encoding = "UTF-8", warn = FALSE)
  pagina <- enc2utf8(whisker::whisker.render(paste(plantilla, collapse = "\n"), contenido))
  pagina <- gsub("(?m)[ \\t]+$", "", pagina, perl = TRUE)
  salida <- path.expand(salida)
  if (!dir.exists(dirname(salida))) stop("No existe la carpeta de salida: ", dirname(salida), call. = FALSE)
  temporal <- tempfile(".epinexus-", tmpdir = dirname(salida), fileext = ".html")
  on.exit(unlink(temporal), add = TRUE)
  writeLines(pagina, temporal, useBytes = TRUE)
  if (!file.copy(temporal, salida, overwrite = TRUE)) stop("No se pudo guardar ", salida, call. = FALSE)
  message("Página generada: ", normalizePath(salida, winslash = "/", mustWork = TRUE))
  invisible(salida)
}
