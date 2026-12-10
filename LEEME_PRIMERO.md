# NEXODESK Experience Desk — UT03.03 XSS

**Repositorio exclusivo de alumnado** · Módulo 5023 — Puesta en Producción Segura · Curso 2026/2027.

**Requisitos:** Python 3.10+ y navegador Firefox/Chromium. **Sin pip ni dependencias externas.**

### Inicio en Kali o Ubuntu

```bash
cd NEXODESK_XSS_5023
bash ARRANCAR_EN_KALI.sh
```

En otra terminal, para ver las pruebas:

```bash
python3 -m unittest discover -s tests -v
```

### Inicio en Windows

Haz doble clic en `ARRANCAR_EN_WINDOWS.bat`, o en PowerShell:

```powershell
py -3 aplicacion\portal.py
py -3 -m unittest discover -s tests -v
```

**Dirección:** http://127.0.0.1:8089

Si el puerto estuviese ocupado, Kali/Ubuntu:

```bash
NX_PORT=8091 python3 aplicacion/portal.py
```

Windows PowerShell: `$env:NX_PORT='8091'; py -3 aplicacion\portal.py`.

## Cuentas ficticias (sin datos personales)

| Perfil | Usuario | Contraseña |
|---|---|---|
| Cliente | `cliente@nexodesk.lab` | `Cliente2026!` |
| Soporte técnico | `soporte@nexodesk.lab` | `Soporte2026!` |

## Rutas y tareas

- **Fase 1 / Reflected XSS:** `/ayuda/buscar` — buscador de conocimiento.
- **Fase 2 / Stored XSS:** `/soporte/tickets/1042` — conversación compartida cliente/soporte.
- **Fase 3 / DOM-based XSS:** `/portal/vista-previa` — notificaciones basadas en fragmento de URL.
- **Fase 4:** corregir en `aplicacion/portal.py` y `aplicacion/site.js` y verificar regresión.

Los fallos de las pruebas de seguridad **son esperados al principio**. No edites pruebas para hacerlas pasar. El solucionario docente no figura en este paquete.

**Material de trabajo:** `GUIA_ALUMNADO.pdf` y `FICHA_ENTREGA.md`.
