# EPINEXUS: edición desde R

Sitio de consultoría en epidemiología aplicada e inteligencia sanitaria, dirigido por el Dr. Alejandro Zaldívar Gómez.

Sitio público: <https://alexzaldivar.github.io/epinexus/>.

Los contenidos se editan en **`contenido.R`**. R los combina con una plantilla HTML y genera `index.html`. El diseño conserva la identidad visual del sitio y se configura en los archivos CSS. La página publicada es estática; el visitante no necesita R ni una aplicación Shiny.

## Empezar en RStudio

1. Descargue o clone el repositorio `alexzaldivar/alexzaldivar.github.io` y abra **`EpiNexus.Rproj`**, en la raíz.
2. Instale estas dependencias una sola vez:

   ```r
   install.packages(c("whisker", "jsonlite"))
   ```

3. Edite y guarde **`epinexus/contenido.R`**.
4. Desde la consola de R, en la raíz del proyecto, genere la página:

   ```r
   source("actualizar.R", encoding = "UTF-8")
   ```

5. Revise el resultado en su navegador:

   ```r
   browseURL(normalizePath("epinexus/index.html"))
   ```

6. Envíe a GitHub los archivos modificados, incluyendo **`epinexus/index.html`**. GitHub Pages publica ese HTML desde `main`.

Ejecutar el script genera el archivo local. La publicación ocurre después de subirlo a GitHub. Las ediciones hechas únicamente en la consola de R no modifican `contenido.R`; guarde sus cambios en ese archivo para conservarlos en la siguiente generación.

## Dónde editar cada elemento

| Elemento | Ubicación dentro de `contenido.R` |
| --- | --- |
| Nombre, metadatos y dirección pública | `sitio` |
| Menú | `navegacion` |
| Título y presentación principal | `portada` |
| Textos de la ilustración | `ilustracion` |
| Propósitos | `propositos` |
| Presentación de los servicios y público | `especialidades` |
| Servicios, actividades y entregables | `servicios` |
| Método de trabajo | `enfoque` |
| Investigación y tarjetas de publicaciones | `investigacion` |
| Nombre, semblanza y formación | `perfil` |
| Preguntas frecuentes | `preguntas` |
| Correo, ubicación y formulario | `contacto` |
| Leyenda del pie | `pie` |

Puede escribir acentos, comillas escapadas con `\"` y símbolos como `&`. Los textos se escapan automáticamente como HTML. Para un salto de línea en los títulos, use `\n` dentro del texto, por ejemplo `titulo = "Primera línea\nSegunda línea"`. No escriba etiquetas HTML dentro de los contenidos.

### Agregar o quitar elementos

Los servicios son elementos `list(...)` dentro de `servicios = list(...)`. Copie un bloque, separe los elementos con comas y asigne un `id` distinto, como `bioseguridad`. R genera automáticamente la pestaña, el panel, la opción de contacto y los datos estructurados correspondientes. Conserve al menos un servicio.

Las publicaciones, preguntas, credenciales y pasos del método funcionan de la misma forma. Para omitir investigación o preguntas frecuentes, deje respectivamente `publicaciones = list()` o `items = list()`. Los demás bloques requieren contenido.

En una publicación, `doi` contiene solamente el identificador, sin el prefijo `https://doi.org/`. Las métricas pueden quedar como `metricas = list()` si no corresponde mostrarlas.

Los valores pueden calcularse con R. Por ejemplo, el campo `valor` de una métrica puede usar `format(662255, big.mark = ",", scientific = FALSE, trim = TRUE)`. También puede preparar objetos o leer archivos antes de `contenido <- list(...)`; las rutas relativas utilizadas en `contenido.R` parten de la carpeta `epinexus/`.

## Cambiar la estética

| Archivo | Función |
| --- | --- |
| `tema.css` | Paleta principal, tipografía, esquinas, ancho de contenido y espacio general. |
| `styles.css` | Estructura, componentes, accesibilidad y adaptación a móviles. |
| `plantillas/pagina.html` | Distribución de las secciones y componentes reutilizables, con variables Mustache. |
| `app.js` | Comportamiento del menú, pestañas y formulario. |
| `assets/mark.svg` | Símbolo de marca y favicon. |

Para modificar el color principal, ajuste `--green` y `--green-dark` en `tema.css`; para cambiar la fuente, ajuste `--font`. La ilustración y el símbolo SVG conservan su paleta propia. Algunas medidas cambian según el tamaño de pantalla para mantener la lectura en móviles.

No edite `index.html` directamente: se sustituye al ejecutar `actualizar.R`. Tampoco necesita cambiar JavaScript para actualizar el correo o los nombres de los servicios.

## Contacto y publicación

El correo se define una sola vez en `contacto$correo`. El generador lo aplica al enlace, al formulario y a los metadatos. **Redactar correo** abre la aplicación del visitante con un borrador que él revisa y envía. GitHub no recibe ni guarda consultas.

Se mantiene la publicación de GitHub Pages desde la rama `main`, carpeta `/(root)`. No es necesario cambiar el alojamiento ni configurar un servidor de R. No hay compilación automática de R en GitHub: genere `index.html` antes de subir los cambios.

La página no incorpora analítica, cookies, fuentes externas ni servicios externos de formularios. Los paneles permanecen disponibles sin JavaScript y se respeta la preferencia de movimiento reducido.

## Verificación

Desde la raíz del proyecto:

```r
source("tests/probar_sitio.R", encoding = "UTF-8")
```

Las pruebas comprueban generación reproducible, servicios de longitud variable, actualización del correo, publicaciones, escape de textos y rechazo de errores de contenido antes de reemplazar la página generada.

## Referencias

- [Whisker: plantillas Mustache para R](https://github.com/edwindj/whisker).
- [jsonlite: conversión entre R y JSON](https://cran.r-project.org/package=jsonlite).
- [Configuración de GitHub Pages](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site).
- Zaldivar-Gomez A. y colaboradores (2024). *Analysis of the swine movement network in Mexico: A perspective for disease prevention and control*. PLOS ONE 19(8): e0309369. <https://doi.org/10.1371/journal.pone.0309369>.

Las cifras del artículo corresponden a registros de 2017–2019. Se presentan como investigación del director científico y sus colaboradores; no como un proyecto contratado a EPINEXUS ni como una evaluación de la situación sanitaria actual.
