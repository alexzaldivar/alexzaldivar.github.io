# EpiNexus

Sitio web: <https://alexzaldivar.github.io/epinexus/>.

Abra **`EpiNexus.Rproj`** en RStudio. Edite **`epinexus/contenido.R`** y genere la página desde la raíz:

```r
# Instalar una sola vez:
install.packages(c("whisker", "jsonlite"))

# Después de guardar los contenidos:
source("actualizar.R", encoding = "UTF-8")
```

Suba los cambios junto con `epinexus/index.html` a GitHub para actualizar el sitio. El diseño se configura en `epinexus/tema.css` y la estructura visual en `epinexus/plantillas/pagina.html`.

[Guía de edición, diseño y publicación](epinexus/README.md).
