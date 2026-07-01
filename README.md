# TaskBoard — demo del Curso de Supabase (Módulo 2)

Un tablero de tareas (kanban de 3 columnas) que se conecta a **tu propio proyecto de Supabase**.
Cada acción que haces en el tablero (crear, mover, completar, borrar una tarea) se convierte en una
**llamada real a la API de tu base de datos**, y la app te muestra —abajo— exactamente qué petición
se envió. Es la forma de *ver* cómo una app habla con Supabase.

Hecho a propósito **sin frameworks ni instalaciones**: solo HTML, `supabase-js` por CDN y un
mini-servidor de Node. Si tienes Node, ya puedes correrlo.

---

## 1. Requisitos

- **Node.js 18 o superior** instalado ([nodejs.org](https://nodejs.org)).
- Una cuenta gratis en [supabase.com](https://supabase.com) (para el modo conectado).

## 2. Clonar y arrancar

```bash
git clone <URL-DE-ESTE-REPO>
cd taskboard-vivo
node servidor.js
```

Abre **http://localhost:3220** en tu navegador. *(En Windows también puedes hacer doble clic en
`abrir-demo.bat`.)*

Al arrancar así, la app funciona en **modo demo**: trae 6 tareas de ejemplo en memoria y todo
funciona sin conectar nada. Perfecto para probarla en 30 segundos.

---

## 3. Conectar TU propio Supabase (modo real)

Cuando quieras que la app guarde de verdad en tu base de datos:

### Paso 1 — Crea la tabla
En tu proyecto de Supabase, abre **SQL Editor → New query**, pega el contenido de
[`setup.sql`](./setup.sql) y dale **Run**. Eso crea la tabla `tareas` con unas tareas de ejemplo.

> La tabla se crea **sin seguridad (RLS)** a propósito, para que la app pueda leer y escribir sin
> pedir login todavía. Está bien para aprender; **no lo uses con datos reales**. La seguridad se ve
> en el Módulo 3 del curso.

### Paso 2 — Copia tus dos datos
En tu proyecto: **⚙️ Project Settings**
- **Project URL** → sección *Data API* (algo como `https://xxxxxxxx.supabase.co`)
- **Publishable key** → sección *API Keys* (empieza con `sb_publishable_...`; si tu proyecto usa las
  claves antiguas, es la **anon** key, ese texto largo que empieza con `eyJ...`)

### Paso 3 — Pégalos en `config.js`
Abre el archivo `config.js` y rellena las dos líneas:

```js
window.SUPABASE_URL = "https://xxxxxxxx.supabase.co";
window.SUPABASE_ANON_KEY = "sb_publishable_...";
```

### Paso 4 — Recarga
Recarga http://localhost:3220. El indicador de arriba pasa de **"modo demo"** a **"conectado"**.
Ahora cada tarea que crees o muevas se guarda en tu base de Supabase de verdad. Compruébalo en el
**Table Editor** de tu proyecto: ahí están tus tareas.

---

## 4. ¿Es seguro poner la clave en `config.js`?

**Sí, la *publishable key* (o *anon*) es pública por diseño**: va en el frontend de toda app hecha
con Supabase, cualquiera puede verla, y está bien. Identifica tu proyecto, no da acceso total.

Lo que **JAMÁS** debes poner en `config.js` ni en ningún archivo del frontend es la **secret key**
(o *service_role*): esa se salta toda la seguridad y solo vive en un servidor. Si la tuya se filtra,
rótala desde el dashboard de Supabase.

---

## 5. Qué te muestra la app

- **Tablero de 3 columnas** (Por hacer / En curso / Hecho): crear, arrastrar, completar y borrar tareas.
- **Panel "lo que pasa por debajo":** por cada acción ves el método y el endpoint de la API
  (`POST` al crear, `PATCH` al mover, `DELETE` al borrar) y la respuesta. Así entiendes que la app
  no tiene magia: habla con una API REST que Supabase generó sola a partir de tu tabla.
- **Contadores en vivo** que reflejan lo que hay en tu tabla.

---

## 6. Solución de problemas

- **"La app dice 'modo demo' aunque llené `config.js'".** Recarga con caché limpia (Ctrl+F5) y
  revisa que no dejaste comillas vacías. La URL debe empezar con `https://`.
- **No aparece nada / error de permisos al conectar.** Asegúrate de haber corrido `setup.sql` en el
  **mismo** proyecto de donde copiaste la URL y la clave.
- **`node` no se reconoce.** Instala Node.js 18+ y reabre la terminal.

---

Hecho para el **Curso de Supabase de 0 a Experto**. Úsalo, rómpelo y apréndelo.
