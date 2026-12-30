# Parque Caldas 2026

Plaza en pixel art del Parque Caldas de Popayán para despedir el 2026 con los amigos: cada quien mueve su personaje, lanza pólvora y deja sus deseos.

## Archivos

```
parque-caldas-2026/
├── index.html                 ← la página completa (lo único que publica Render)
├── README.md
└── supabase/
    ├── 01_tablas.sql          ← crea la tabla, los permisos y el tiempo real
    └── 02_invitados.sql       ← carga los 17 invitados
```

## 1. Supabase

1. En tu proyecto de Supabase abre **SQL Editor → New query**, pega `supabase/01_tablas.sql` y dale **Run**.
2. Abre otra consulta nueva, pega `supabase/02_invitados.sql` y dale **Run**.
3. En **Project Settings → API** copia la **Project URL** y la **anon public key**.
4. En `index.html`, busca estas dos líneas cerca del inicio del `<script>` y pega los valores:

```js
const SUPABASE_URL = "https://xxxx.supabase.co";
const SUPABASE_ANON_KEY = "eyJ...";
```

Nunca pegues la **service_role key**: esa es secreta.

## 2. GitHub

Sube esta carpeta tal cual a un repositorio (por ejemplo `parque-caldas-2026`). El archivo de la página tiene que llamarse exactamente `index.html` y estar en la raíz.

## 3. Render

**New → Static Site** → conecta el repositorio y usa:

| Campo | Valor |
|---|---|
| Branch | `main` |
| Root Directory | (vacío) |
| Build Command | (vacío) |
| Publish Directory | `.` |

Render te da un enlace `https://parque-caldas-2026.onrender.com`: ese es el que se comparte. Cada vez que subas un cambio a GitHub, Render lo publica solo.

## Admin

El botón **Admin** pide la clave que está en `ADMIN_PIN` dentro de `index.html` (por defecto `2412`). Cámbiala antes de compartir el enlace.
