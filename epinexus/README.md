# EPINEXUS

Sitio de consultoría en epidemiología aplicada e inteligencia sanitaria, dirigido por el Dr. Alejandro Zaldívar Gómez.

## Ubicación

- Repositorio: `alexzaldivar/alexzaldivar.github.io`.
- Carpeta del sitio: `epinexus/`.
- Dirección prevista: <https://alexzaldivar.github.io/epinexus/>.

Esta carpeta es independiente de la página de inicio y de los materiales existentes en el repositorio.

## Publicar con GitHub Pages

En el repositorio, abrir **Settings → Pages → Build and deployment**. Seleccionar **Deploy from a branch**, rama **main** y carpeta **/(root)**, y guardar. Si esa configuración ya está activa, el cambio en `main` se publicará mediante el proceso de GitHub Pages. Verificar el resultado en la pestaña **Actions** y después en la URL pública.

Referencia oficial: <https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site>.

No se necesitan Node.js, instalación de paquetes ni un paso de compilación para publicar los archivos de esta carpeta.

## Edición

| Archivo | Contenido |
| --- | --- |
| `index.html` | Textos, servicios, perfil, correo, metadatos y datos estructurados. |
| `styles.css` | Diseño, colores y adaptación a pantallas pequeñas. |
| `app.js` | Navegación móvil, pestañas accesibles, selección del servicio y preparación del correo. |
| `assets/mark.svg` | Símbolo de la identidad visual propuesto para esta versión. |

Para cambiar el correo de contacto, sustituir `alejandrozg43@gmail.com` en `index.html` y `app.js`. Para trasladar el sitio a un dominio propio, actualizar las direcciones canónicas y los metadatos de `index.html`.

## Contacto

El botón **Redactar correo** abre la aplicación de correo del visitante con un borrador. El visitante revisa y envía el mensaje. No hay servidor de recepción ni se guardan consultas en GitHub. El enlace de correo directo funciona sin JavaScript.

La página no incorpora analítica, cookies, fuentes externas ni servicios externos de formularios.

## Accesibilidad y funcionamiento

- Menú móvil con estado accesible, cierre con Escape y navegación con teclado.
- Pestañas con teclas arriba/abajo, Inicio y Fin; los contenidos permanecen disponibles si JavaScript está desactivado.
- Respeto de la preferencia de movimiento reducido.
- Ilustración conceptual identificada como tal, sin datos de vigilancia simulados.

## Fuente científica

Zaldivar-Gomez A, Gomez-Vazquez JP, Martínez-López B, Suzán G, Rico-Chávez O (2024). *Analysis of the swine movement network in Mexico: A perspective for disease prevention and control*. PLOS ONE 19(8): e0309369. <https://doi.org/10.1371/journal.pone.0309369>.

Las cifras mostradas (662,255 movilizaciones y 1,334 municipios) corresponden a ese estudio de 2017–2019, no a datos sanitarios actuales. La publicación se presenta como investigación del director científico y sus colaboradores; no como un proyecto contratado a EPINEXUS.
