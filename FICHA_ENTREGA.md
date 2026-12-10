# Ficha de entrega · UT03.03 · NEXODESK XSS

**Alumno/a:** _____________________ **Fecha:** ______ 

## Tabla de evidencias

| Fase | Fuente (source) | Destino (sink/contexto) | Qué has observado | Corrección (archivo/línea) | Regresión |
|---|---|---|---|---|---|
| Reflected | | | | | |
| Stored | | | | | |
| DOM-based | | | | | |

## Análisis

1. ¿Por qué una consulta SQLite parametrizada no evita por sí sola el Stored XSS?
2. En la fase DOM, ¿por qué la marca de la URL después de `#` no se ve en la petición HTTP del servidor?
3. ¿Por qué no basta con eliminar la etiqueta `script` de una entrada?
4. ¿Qué significa que una corrección debe ser específica del contexto de salida?
5. ¿Por qué `HttpOnly` y CSP son defensas complementarias y no sustituyen a una codificación correcta?

## Evidencias mínimas

- Captura de la funcionalidad normal antes de la prueba.
- Captura del efecto de una marca inocua o de la creación del nodo HTML inesperado (nunca exfiltrar datos).
- En Stored, una captura de **dos sesiones diferenciadas**, una como cliente y otra como soporte.
- Fragmento de código original, fragmento corregido y explicación técnica.
- Resultado íntegro de `python3 -m unittest discover -s tests -v` después de reparar.
- Conclusión de máximo media página sobre límites de las pruebas.

**Entrega:** un ZIP con `portal.py` / `site.js` modificados y un PDF de 3–5 páginas con las evidencias. No incluyas `datos/`, historiales de navegador ni cookies.
