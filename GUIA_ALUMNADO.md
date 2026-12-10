# PRÁCTICA UT03.03 — XSS EN UN PORTAL CORPORATIVO

**Módulo 5023 — Puesta en Producción Segura | Curso 2026/2027 | Digitech Sevilla**  
**Duración prevista:** 5 h (300 min) · **Modalidad:** individual o parejas · **Entorno:** solo localhost

## Contexto del encargo

La empresa ficticia **NEXODESK** prepara su portal de atención, con un buscador de conocimiento, un sistema de tickets compartido con soporte y una herramienta de vista previa de avisos. El equipo de aseguramiento necesita comprobar que los datos introducidos por usuarios se muestran como **texto y no como instrucciones para el navegador**.

El encargo consiste en encontrar, reproducir de forma inocua, comprender, corregir y verificar **Reflected, Stored y DOM-based XSS**, y preparar un informe reproducible. **No basta con lograr que aparezca una alerta**: tienes que identificar fuente, recorrido de datos, contexto de salida y corrección.

## Normas

1. Trabaja únicamente en `http://127.0.0.1:8089` sobre tu propia instancia. No uses la web del centro, direcciones externas o cuentas reales.
2. No utilices payloads de exfiltración, cookies, sesiones ajenas, redirecciones externas ni acciones destructivas. Las marcas de ejecución deben alterar solo una señal visible o un atributo del DOM **en tu propio navegador**.
3. Durante las fases de descubrimiento no cambies el código, ni los tests, ni el contenido de SQLite directamente. Guarda evidencias primero.
4. Después de la demostración, corrige el código manteniendo todas las funciones legítimas, y vuelve a comprobarlo con exactamente las mismas entradas.
5. No expongas el servidor en `0.0.0.0`. No distribuyas versiones vulnerables fuera del entorno de clase.

## Preparación — 25 min

1. Descomprime `NEXODESK_XSS_5023` y sitúate en esa carpeta.
2. Kali/Ubuntu: `python3 aplicacion/portal.py` (o `bash ARRANCAR_EN_KALI.sh`). Windows: `py -3 aplicacion\portal.py`.
3. Abre `http://127.0.0.1:8089`. Comprueba navegación, buscador, login, ticket y vista previa.
4. Credenciales ficticias: cliente `cliente@nexodesk.lab` / `Cliente2026!`; técnico `soporte@nexodesk.lab` / `Soporte2026!`.
5. Abre una segunda terminal y ejecuta `python3 -m unittest discover -s tests -v`. Anota la línea base: se esperan **24 pruebas**, algunas de seguridad fallidas a propósito.
6. Prepara Firefox DevTools (F12: Red, Inspector y Consola) u OWASP ZAP solo en modo manual.

## Fase 1 — Reflected XSS (45 min)

**Escenario:** `/ayuda/buscar` — documentación y FAQs. **Objetivo:** comprobar qué ocurre cuando la aplicación repite una búsqueda dentro del HTML de resultados.

- Busca una palabra ordinaria (`facturación`) y captura la página.
- Introduce contenido que contenga delimitadores HTML; compara cómo aparece en el campo del formulario y en el encabezado «Resultados de búsqueda».
- Identifica la petición HTTP y el parámetro recibido; observa **la respuesta HTML**, no solo el aspecto visible.
- Diseña una **marca JavaScript inocua** que cambie, por ejemplo, un atributo `data-` del `body` o añada una etiqueta de prueba; no debe realizar llamadas de red. Documenta si el navegador interpreta el contenido.
- Busca en `aplicacion/portal.py` la función que construye esa sección. ¿En qué lugar se presenta la búsqueda como HTML? ¿La misma variable se trata igual en todos los puntos de la página?

**Evidencias:** entrada ordinaria, solicitud, fragmento HTML, efecto observado y explicación del contexto. Pregunta: ¿un código HTTP 200 confirma que no hay XSS?

## Fase 2 — Stored XSS (60 min)

**Escenario:** `/soporte/tickets/1042` — ticket de cliente compartido con soporte. **Objetivo:** comprobar cómo se guardan y visualizan comentarios entre diferentes sesiones.

- Entra como `cliente@nexodesk.lab` y publica un comentario ordinario; verifica que sigue visible al recargar.
- Publica una segunda entrada de prueba que incluya marcado HTML y una marca inocua ejecutable en la página, sin recuperar datos.
- Abre **otra sesión de navegador o una ventana privada**, inicia sesión como `soporte@nexodesk.lab` y visita el mismo ticket.
- Verifica si el contenido persiste y se interpreta del mismo modo para el otro usuario. Registra pruebas de ambas sesiones.
- Examina `INSERT INTO comentarios` y la generación HTML de la conversación. ¿Por qué una escritura parametrizada de SQLite puede coexistir con un XSS?

**Evidencias:** usuario emisor y receptor, texto guardado, persistencia, DOM, efecto y explicación de las dos operaciones (almacenamiento / presentación).

## Fase 3 — DOM-based XSS (50 min)

**Escenario:** `/portal/vista-previa` — personalización de avisos. **Objetivo:** observar un dato que se procesa íntegramente en el navegador.

- Escribe un mensaje ordinario y pulsa «Actualizar vista previa». Observa cómo cambia la URL.
- Prueba contenido que parezca marcado HTML. En DevTools comprueba si el navegador crea elementos o muestra texto literal.
- Identifica en `aplicacion/site.js` la fuente (`source`), el procesamiento y el destino (`sink`) de la variable que se muestra.
- Verifica si el fragmento `#...` aparece en la pestaña Red como parte de la solicitud enviada al servidor.
- Construye una marca inocua de ejecución y compara respuesta HTTP, DOM y consola. ¿Qué significa que el HTML devuelto por el servidor no cambie?

**Evidencias:** fragmento URL, respuesta HTTP, DOM antes/después, línea fuente y explicación del sink.

## Fase 4 — Reparar sin romper el negocio (75 min)

**Ahora sí puedes modificar** `aplicacion/portal.py` y `aplicacion/site.js`.

- **Reflected:** el valor de búsqueda debe quedar como texto en la sección de resultados. La búsqueda ordinaria debe seguir devolviendo artículos y los caracteres especiales deben mostrarse correctamente.
- **Stored:** los comentarios siguen guardándose como los introduce el usuario, pero deben presentarse sin que el navegador interprete etiquetas o atributos ejecutables. Cliente y soporte deben seguir pudiendo leerlos.
- **DOM:** los mensajes de la URL deben representarse como texto dentro de la previsualización, preservando la actualización de la interfaz.
- No apliques una lista negra que elimine solo `<script>`; no es una corrección robusta. No suprimas las funcionalidades ni devuelvas `403` a todo.
- Reinicia el servidor si modificas Python (los cambios en JS pueden requerir una recarga fuerte). Repite las entradas de demostración **sin cambiarlas** y ejecuta `python3 -m unittest discover -s tests -v`.

**Objetivo de la batería:** 24/24. Es una verificación de comportamientos concretos, no una certificación de ausencia total de vulnerabilidades.

## Fase 5 — Entrega y cierre (30 min)

Entrega un ZIP con `aplicacion/portal.py`, `aplicacion/site.js` corregidos y un informe PDF de 3–5 páginas siguiendo `FICHA_ENTREGA.md`. Incluye antes, análisis, corrección, después, regresión y limitaciones. **No incluyas `datos/`, cookies ni información real**.

### Rúbrica orientativa (10 puntos)

- **3 puntos:** reproducir e interpretar las tres variantes sin impacto externo.
- **4 puntos:** reparar correctamente los tres flujos, sin regresiones funcionales.
- **2 puntos:** evidencias técnicas, pruebas y justificación de los resultados.
- **1 punto:** informe claro y reproducible.

**Vinculación curricular:** UT03, desarrollo web seguro, validación y tratamiento de salidas, y comprobación de vulnerabilidades. La rúbrica es orientativa; la calificación final seguirá los criterios de la programación del centro.

## Preguntas para entregar

1. ¿Cómo puede producirse Stored XSS aunque el `INSERT` esté parametrizado?
2. ¿Por qué la seguridad de una cadena depende del contexto donde termina?
3. ¿Por qué XSS puede existir sin una etiqueta `<script>`?
4. ¿Qué diferencia hay entre `innerHTML`, `textContent` y sanitización HTML?
5. ¿Por qué `HttpOnly`, una CSP y Trusted Types no sustituyen a la corrección del flujo vulnerable?

## Referencias

OWASP XSS Prevention Cheat Sheet: https://cheatsheetseries.owasp.org/cheatsheets/Cross_Site_Scripting_Prevention_Cheat_Sheet.html  
OWASP DOM-based XSS Prevention: https://cheatsheetseries.owasp.org/cheatsheets/DOM_based_XSS_Prevention_Cheat_Sheet.html  
OWASP ASVS 5.0.0: https://asvs.owasp.org/downloads/
