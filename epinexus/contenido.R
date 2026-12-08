# CONTENIDOS DE EPINEXUS
# Edite este archivo desde RStudio. No necesita escribir HTML ni CSS.
# Después, desde la raíz del proyecto: source("actualizar.R", encoding = "UTF-8")
# Use \n dentro de un título para introducir un salto de línea.
# Para agregar servicios, publicaciones o preguntas, copie un list(...) de esa sección.
# Los id de servicios deben ser únicos, sin espacios ni acentos (por ejemplo, "bioseguridad").
# Puede usar expresiones de R para preparar sus contenidos antes de crear esta lista.
# Las rutas relativas de este archivo se resuelven desde la carpeta epinexus/.

contenido <- list(
  sitio = list(
    nombre = "EPINEXUS",
    subtitulo = "Epidemiología aplicada",
    idioma = "es-MX",
    locale = "es_MX",
    url = "https://alexzaldivar.github.io/epinexus/",
    titulo = "EPINEXUS | Epidemiología aplicada e inteligencia sanitaria",
    descripcion = "Consultoría en epidemiología veterinaria, vigilancia sanitaria, análisis de riesgos, análisis espacial y ciencia de datos. Dirección científica: Dr. Alejandro Zaldívar Gómez.",
    titulo_social = "EPINEXUS | Ciencia para anticipar. Datos para decidir.",
    descripcion_social = "Epidemiología aplicada, análisis de riesgos y ciencia de datos para decisiones en salud animal.",
    descripcion_servicio = "Consultoría en epidemiología aplicada e inteligencia sanitaria.",
    anio = "2026"
  ),
  interfaz = list(
    saltar = "Saltar al contenido",
    menu = "Menú",
    navegacion = "Navegación principal",
    servicios = "Áreas de servicio",
    proposito = "Propósito de la consultoría",
    nueva_pestana = "(se abre en otra pestaña)",
    inicio = "inicio",
    volver = "volver al inicio"
  ),
  navegacion = list(
    list(
      destino = "#servicios",
      texto = "Servicios",
      boton = FALSE
    ),
    list(
      destino = "#enfoque",
      texto = "Nuestro enfoque",
      boton = FALSE
    ),
    list(
      destino = "#perfil",
      texto = "Perfil",
      boton = FALSE
    ),
    list(
      destino = "#contacto",
      texto = "Hablemos de tu proyecto",
      boton = TRUE
    )
  ),
  portada = list(
    antetitulo = "Epidemiología aplicada e inteligencia sanitaria",
    titulo = "Ciencia para\nanticipar.",
    destacado = "Datos para decidir.",
    descripcion = "Conectamos epidemiología, territorio y ciencia de datos para comprender los riesgos y orientar decisiones en salud animal.",
    accion_principal = "Conversemos",
    accion_secundaria = "Explorar servicios",
    nota = "Rigor científico. Perspectiva aplicada."
  ),
  ilustracion = list(
    encabezado = "El valor de conectar la evidencia",
    titulo = "Territorio, conexiones y conocimiento",
    descripcion = "Ilustración conceptual de una red de puntos conectados sobre curvas de nivel. Representa la integración de información para la salud animal; no contiene datos de vigilancia.",
    vigilancia = "Vigilancia",
    conexiones = "Conexiones",
    territorio = "Territorio",
    leyenda = "Una perspectiva conectada de la salud.",
    tipo = "Ilustración conceptual"
  ),
  propositos = list(
    list(
      icono = "◎",
      verbo = "Comprender",
      objeto = "el riesgo"
    ),
    list(
      icono = "⌁",
      verbo = "Orientar",
      objeto = "la vigilancia"
    ),
    list(
      icono = "⊕",
      verbo = "Fortalecer",
      objeto = "capacidades"
    )
  ),
  especialidades = list(
    antetitulo = "Áreas de especialidad",
    titulo = "De la pregunta sanitaria\na una respuesta útil.",
    descripcion = "Cada proyecto parte de una necesidad concreta. Integramos métodos epidemiológicos y herramientas analíticas para responderla con claridad.",
    resultados_etiqueta = "Resultados posibles",
    publicos_etiqueta = "Soluciones para",
    publicos = "sector productivo · servicios veterinarios · organismos de cooperación · academia"
  ),
  servicios = list(
    list(
      id = "vigilancia",
      icono = "◎",
      nombre = "Epidemiología y vigilancia",
      resumen = "Detectar, describir y priorizar",
      titulo = "Evidencia para orientar\nla acción sanitaria.",
      descripcion = "Diseño y evaluación de estrategias de vigilancia, análisis de información sanitaria e investigación epidemiológica para identificar prioridades.",
      puntos = c(
        "Diseño de indicadores y estrategias de muestreo.",
        "Análisis de tendencias y patrones de ocurrencia.",
        "Evaluación de la calidad y utilidad de los datos."
      ),
      resultados = "Informes epidemiológicos, indicadores y propuestas de vigilancia.",
      enlace_texto = "Consultar sobre vigilancia"
    ),
    list(
      id = "riesgo",
      icono = "◷",
      nombre = "Riesgo y modelización",
      resumen = "Explorar escenarios e incertidumbre",
      titulo = "Comprender la incertidumbre.\nComparar alternativas.",
      descripcion = "Evaluación cualitativa y cuantitativa de riesgos sanitarios, con supuestos explícitos y escenarios que ayuden a valorar opciones de prevención y control.",
      puntos = c(
        "Análisis de rutas de introducción y exposición.",
        "Simulación de escenarios y análisis de sensibilidad.",
        "Modelos epidemiológicos y evaluación de intervenciones."
      ),
      resultados = "Modelos documentados, perfiles de riesgo y análisis de escenarios.",
      enlace_texto = "Consultar sobre riesgos"
    ),
    list(
      id = "territorio",
      icono = "⌘",
      nombre = "Territorio y redes",
      resumen = "Entender patrones y conexiones",
      titulo = "El lugar importa.\nLas conexiones también.",
      descripcion = "Análisis de la distribución de eventos sanitarios y de las redes de movilización animal para reconocer patrones, áreas prioritarias y puntos de conexión.",
      puntos = c(
        "Análisis espacial y espacio-temporal.",
        "Caracterización de redes de movilización y trazabilidad.",
        "Integración de información sanitaria y territorial."
      ),
      resultados = "Mapas temáticos, métricas de redes y criterios de priorización.",
      enlace_texto = "Consultar sobre análisis espacial"
    ),
    list(
      id = "datos",
      icono = "⊞",
      nombre = "Datos, herramientas y formación",
      resumen = "Convertir análisis en capacidades",
      titulo = "Análisis que se pueden\nusar y reproducir.",
      descripcion = "Desarrollo de flujos de trabajo reproducibles, visualizaciones y herramientas digitales, acompañado de capacitación ajustada al contexto del equipo.",
      puntos = c(
        "Limpieza, integración y validación de bases de datos.",
        "Tableros y aplicaciones interactivas con R y Shiny.",
        "Capacitación en R, epidemiología espacial y análisis de riesgo."
      ),
      resultados = "Código documentado, herramientas de consulta y talleres aplicados.",
      enlace_texto = "Consultar sobre herramientas y formación"
    )
  ),
  enfoque = list(
    antetitulo = "Nuestro enfoque",
    titulo = "La utilidad del análisis\nempieza con una buena pregunta.",
    descripcion = "Un proceso de trabajo que conecta el problema, la evidencia disponible y la decisión que necesitas tomar.",
    pasos = list(
      list(
        icono = "?",
        titulo = "Definir el problema",
        descripcion = "Acordamos la pregunta, el alcance y los productos esperados, considerando el contexto sanitario y operativo."
      ),
      list(
        icono = "∿",
        titulo = "Construir la evidencia",
        descripcion = "Revisamos los datos y aplicamos métodos pertinentes. Documentamos supuestos, incertidumbre y limitaciones."
      ),
      list(
        icono = "✓",
        titulo = "Apoyar la decisión",
        descripcion = "Entregamos resultados comprensibles y recomendaciones vinculadas con la pregunta y la capacidad de acción."
      )
    )
  ),
  investigacion = list(
    antetitulo = "Investigación aplicada",
    titulo = "Conocer las conexiones\npara orientar la prevención.",
    descripcion = "La investigación del Dr. Alejandro Zaldívar Gómez y colaboradores sobre la movilización porcina en México ejemplifica cómo el análisis de redes contribuye a identificar municipios y comunidades relevantes para la vigilancia.",
    enlace = "https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0309369",
    enlace_texto = "Leer la publicación en PLOS ONE",
    publicaciones = list(
      list(
        revista = "PLOS ONE",
        tipo = "Artículo científico · 2024",
        titulo = "Analysis of the swine movement network in Mexico: A perspective for disease prevention and control",
        idioma = "en",
        autores = "Zaldivar-Gomez A. y colaboradores",
        metricas = list(
          list(
            etiqueta = "Movilizaciones analizadas",
            valor = "662,255"
          ),
          list(
            etiqueta = "Municipios en la red",
            valor = "1,334"
          )
        ),
        nota = "Registros correspondientes a 2017–2019. Resultados de investigación; no representan una evaluación de la situación sanitaria actual.",
        doi = "10.1371/journal.pone.0309369"
      )
    )
  ),
  perfil = list(
    antetitulo = "Dirección científica",
    nombre = "Dr. Alejandro\nZaldívar Gómez",
    nombre_completo = "Alejandro Zaldívar Gómez",
    iniciales = "AZ",
    areas = "Salud animal\nCiencia de datos\nPerspectiva territorial",
    parrafos = c(
      "Médico veterinario con formación en ciencias de la salud, sistemas de información geográfica y salud animal. Su trabajo integra vigilancia epidemiológica, análisis cuantitativo de riesgos y estudio de las redes de movilización animal.",
      "EPINEXUS reúne estas áreas para desarrollar consultoría científica con una orientación práctica: que los resultados sean comprensibles, reproducibles y pertinentes para cada decisión."
    ),
    credenciales = list(
      list(
        grado = "Doctorado en Ciencias de la Producción y de la Salud Animal",
        institucion = "Universidad Nacional Autónoma de México"
      ),
      list(
        grado = "Maestría en Ciencias de la Salud",
        institucion = "Instituto Politécnico Nacional"
      ),
      list(
        grado = "Especialidad en Sistemas de Información Geográfica",
        institucion = "Universidad Autónoma del Estado de México"
      )
    )
  ),
  preguntas = list(
    antetitulo = "Antes de comenzar",
    titulo = "Claridad desde\nel primer contacto.",
    items = list(
      list(
        pregunta = "¿Qué se necesita para plantear un proyecto?",
        respuesta = "Una descripción del problema, la decisión que deseas apoyar y los plazos previstos. Si ya cuentas con datos o documentos de referencia, podemos definir qué información conviene revisar al acordar el alcance."
      ),
      list(
        pregunta = "¿El servicio puede adaptarse a mi organización?",
        respuesta = "El alcance, los métodos y los productos se definen según la pregunta, la información disponible y las necesidades del equipo. Un proyecto puede incluir análisis, herramientas, capacitación o una combinación de estos componentes."
      ),
      list(
        pregunta = "¿Se puede trabajar a distancia?",
        respuesta = "Los proyectos analíticos y las actividades de capacitación pueden organizarse de forma remota. Las necesidades de trabajo presencial se valoran al definir el proyecto."
      )
    )
  ),
  contacto = list(
    antetitulo = "Conectemos",
    titulo = "¿Qué decisión\nnecesitas apoyar?",
    descripcion = "Cuéntanos el reto de tu organización. El primer paso es entender tu pregunta y explorar cómo podemos contribuir.",
    correo = "alejandrozg43@gmail.com",
    ubicacion = "Ciudad de México · Colaboración remota",
    ciudad = "Ciudad de México",
    pais = "MX",
    copiar = "Copiar correo",
    copiado = "Correo copiado.",
    error_copia = "Puedes seleccionar y copiar el correo que aparece arriba.",
    formulario = list(
      titulo = "Hablemos de tu proyecto",
      etiqueta_area = "Área de interés",
      consulta_general = "Consulta general",
      etiqueta_resumen = "¿En qué podemos ayudarte?",
      placeholder = "Describe brevemente el problema, el objetivo y los plazos de tu proyecto.",
      boton = "Redactar correo",
      nota = "Se abrirá tu aplicación de correo con el resumen para que lo revises y lo envíes. También puedes escribir directamente al correo indicado."
    ),
    borrador = list(
      saludo = "Hola, Alejandro:",
      introduccion = "Me interesa conversar sobre un proyecto de",
      despedida = "Saludos."
    )
  ),
  pie = list(
    lema = "Conectamos ciencia, datos y decisiones."
  )
)
