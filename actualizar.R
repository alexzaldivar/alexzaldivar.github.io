# Abra EpiNexus.Rproj y ejecute: source("actualizar.R", encoding = "UTF-8")
# Primera ejecución: install.packages(c("whisker", "jsonlite"))
# También funciona con: Rscript actualizar.R
local({
  archivos <- Filter(Negate(is.null), lapply(sys.frames(), function(x) x$ofile))
  if (length(archivos)) {
    archivo <- tail(archivos, 1L)[[1L]]
  } else {
    argumento <- grep("^--file=", commandArgs(), value = TRUE)
    archivo <- if (length(argumento)) sub("^--file=", "", argumento[[1L]]) else "actualizar.R"
  }
  raiz <- dirname(normalizePath(archivo, mustWork = TRUE))
  source(file.path(raiz, "R", "construir.R"), local = TRUE, encoding = "UTF-8")
  construir_sitio(raiz)
})
