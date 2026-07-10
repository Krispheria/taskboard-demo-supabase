# TaskBoard — la app del Curso de Supabase (Módulo 2)

Un tablero de tareas que conectas a **tu propio proyecto de Supabase**. Cada vez que creas, mueves o borras una tarea, la app hace una **llamada real a tu base de datos** y te muestra —abajo— qué pasó por debajo. Es la forma de *ver* cómo una app habla con Supabase.

No necesitas saber programar. Hecho a propósito **sin instalaciones raras**: solo descargas, pones dos datos y funciona.

> ⏱️ **En unos 5 minutos lo tienes andando.** Sigue los pasos en orden, sin saltarte ninguno.

---

## 🎬 Primero, míralo funcionar (modo demo, sin configurar nada)

Antes de conectar nada, la app trae un **modo demo** con tareas de ejemplo. Sirve para verla en 30 segundos.

### Paso 1 — Instala Node.js (solo una vez)
Es el programa que "enciende" la app en tu computadora.
1. Entra a **[nodejs.org](https://nodejs.org)**.
2. Descarga el botón grande que dice **LTS** e instálalo (Siguiente → Siguiente → Finalizar).

### Paso 2 — Descarga esta app
1. En la página de este proyecto en GitHub, botón verde **`< > Code`** → **Download ZIP**.
2. **Descomprime** el ZIP (clic derecho → *Extraer todo*). Te queda una carpeta con los archivos de la app.

> ¿Sabes usar Git? Entonces: `git clone https://github.com/Krispheria/taskboard-demo-supabase.git`

### Paso 3 — Ábrela
- **En Windows:** entra a la carpeta y haz **doble clic en `abrir-demo.bat`**. Se abre sola en el navegador.
- **En Mac / Linux (o si el .bat no abre):** abre una terminal **dentro de esa carpeta** y escribe:
  ```bash
  node servidor.js
  ```
  Luego entra a **http://localhost:3220** en tu navegador.

Verás el tablero con tareas de ejemplo y, arriba, una etiqueta que dice **"modo demo"**. ¡Funciona! Ahora vamos a conectarlo a tu Supabase.

---

## 🔌 Conecta TU proyecto de Supabase (modo real)

Aquí la app empieza a guardar de verdad en tu base de datos. Son **4 pasos**.

### Paso 1 — Crea tu proyecto y tu tabla
1. Crea una cuenta gratis en **[supabase.com](https://supabase.com)** y dale a **New project** (elige un nombre y una contraseña; espera ~2 minutos a que se cree).
2. Cuando esté listo, en el menú de la izquierda abre **SQL Editor** → **New query**.
3. Abre el archivo **`setup.sql`** de esta carpeta, **copia todo** su contenido, **pégalo** en el SQL Editor y dale **Run** (▶).

Eso crea la tabla `tareas` con unas tareas de ejemplo. ✅

> La tabla se crea **sin seguridad** a propósito, para que la app funcione sin pedir login todavía. Está bien para aprender; **no la uses con datos reales**. La seguridad se ve en el Módulo 3.

### Paso 2 — Copia tus DOS datos
Necesitas dos cosas de tu proyecto. Las dos están en el mismo lugar: **⚙️ Project Settings** (abajo a la izquierda del dashboard).

| Dato | Dónde encontrarlo | Cómo se ve |
|---|---|---|
| **1. Project URL** | Project Settings → **Data API** | `https://abcdefg.supabase.co` |
| **2. Clave pública** | Project Settings → **API Keys** → **Publishable** | empieza con `sb_publishable_...` |

> 💡 Si tu proyecto todavía muestra las claves antiguas, la clave pública es la que se llama **`anon`** (un texto largo que empieza con `eyJ...`). Sirve igual.

### Paso 3 — Pega esos datos en `config.js`
En la carpeta de la app hay un archivo llamado **`config.js`**. Ábrelo con el Bloc de notas (o cualquier editor) y rellena las dos líneas, cada dato **entre las comillas**:

```js
window.SUPABASE_URL = "https://abcdefg.supabase.co";
window.SUPABASE_ANON_KEY = "sb_publishable_xxxxxxxxxxxxxxxxx";
```

**Guarda el archivo** (Ctrl+S).

> ⚠️ **La URL termina en `.supabase.co`** — nada después. Si copiaste algo que termina en `/rest/v1/`, bórralo hasta dejar solo `https://tu-proyecto.supabase.co`.

*(Hay un archivo `config.example.js` con el mismo formato, por si quieres ver un ejemplo.)*

### Paso 4 — Recarga y listo
Vuelve al navegador (http://localhost:3220) y **recarga con F5**. La etiqueta de arriba pasa de **"modo demo"** a **"conectado"**. 🎉

Desde ahora, cada tarea que crees o muevas se guarda de verdad en tu Supabase. Compruébalo: en tu proyecto, abre **Table Editor** → tabla `tareas`, y ahí están tus cambios.

---

## ❓ "¿Y el archivo `.env`? Yo esperaba un `.env`…"

**Esta app no usa `.env`, y no lo necesitas.** El `.env` se usa en apps que se "compilan" en un servidor. Esta es una web sencilla que corre directo en tu navegador, así que su configuración va en **`config.js`** — que es, en la práctica, tu archivo de configuración. Es más simple: pegas dos líneas y ya.

Y tranquilo por la seguridad: la clave que pones ahí es la **pública**, hecha para vivir en el navegador (se explica abajo). Ponerla en un `.env` no la haría "más secreta" en una app de este tipo.

---

## 🔐 ¿Es seguro poner la clave en `config.js`?

**Sí — porque es la clave PÚBLICA.** La *publishable key* (o *anon*) está diseñada para ir en el frontend de cualquier app de Supabase: cualquiera puede verla y no pasa nada, solo identifica tu proyecto.

Lo que **JAMÁS** debes poner aquí ni en ningún archivo de la app es la **secret key** (o *service_role*): esa se salta toda la seguridad y solo vive en servidores. Si alguna vez la expones por error, entra al dashboard de Supabase y **rótala** (la regeneras).

---

## 🆘 Si algo no funciona

| Lo que ves | Qué hacer |
|---|---|
| Sigue diciendo **"modo demo"** tras llenar `config.js` | Recarga con **F5**. Revisa que pegaste los datos **entre las comillas** y que **guardaste** el archivo. |
| **"La URL de Supabase no es válida"** | Tu URL debe ser `https://tu-proyecto.supabase.co`, sin `/rest/v1/` ni barra al final. Bórralo y recarga. |
| No aparecen tareas / **error de permisos** | Asegúrate de haber corrido `setup.sql` en el **mismo** proyecto del que copiaste la URL y la clave. |
| **`node` no se reconoce** | No instalaste Node.js (o hay que reabrir la terminal). Vuelve al Paso 1 del modo demo. |
| El navegador no abre solo | Escribe a mano **http://localhost:3220** en la barra de direcciones. |

---

## 🧩 Qué te muestra la app (para el curso)

- **Tablero de 3 columnas** (Por hacer / En curso / Hecho): crear, arrastrar, completar y borrar tareas.
- **Panel "lo que pasa por debajo":** por cada acción ves la llamada a la API (`POST` al crear, `PATCH` al mover, `DELETE` al borrar). Así entiendes que la app no tiene magia: habla con una API que Supabase generó sola a partir de tu tabla.
- **Contadores en vivo** que reflejan lo que hay en tu tabla.

---

Hecho para el **Curso de Supabase de 0 a Experto**. Úsalo, rómpelo y apréndelo.
