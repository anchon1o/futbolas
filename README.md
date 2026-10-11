# Futbolas

Futbolín de bar para el navegador: Delgado, Presas, Tsunami y pies juntos. Se juega contra la máquina, a dos en el mismo dispositivo, **en línea** (1 contra 1, 2 contra 2, 1 contra 2) y con un **reto del día** con clasificación.

Archivos:

| Archivo | Qué es |
|---|---|
| `index.html` | El juego entero. Ya lleva puestas la dirección y la clave pública de tu Supabase. |
| `ranking.html` | Solo la clasificación del reto del día, para mostrarla en cagando dentro de un iframe. |
| `supabase.sql` | La tabla del reto del día (`futbolas_reto`). Se ejecuta una vez. |
| `.nojekyll` | Archivo vacío para GitHub Pages. |

No hay que compilar nada: son páginas sueltas.

---

## Paso 1. Crear la tabla del reto en Supabase

1. Entra en <https://supabase.com> y abre tu proyecto (`pmvbllviitutbnoqpnrs`).
2. En el menú de la izquierda, pulsa **SQL Editor** → **New query**.
3. Abre `supabase.sql` con un editor de texto, copia todo y pégalo.
4. Pulsa **Run**. Debe decir *Success. No rows returned*.
5. Comprueba Realtime (para el juego en línea): **Project Settings → Realtime**. Si existe la opción **Allow public access**, déjala activada (o desactivada la de *Private channels only*). Si no aparece ninguna, no hay que hacer nada.

## Paso 2. Subirlo a GitHub

1. En <https://github.com> pulsa **New**. Nombre: `futbolas`. Marca **Public** → **Create repository**.
2. Pulsa **uploading an existing file**.
3. Arrastra todos los archivos: `index.html`, `ranking.html`, `supabase.sql`, `README.md` y también `.nojekyll` (si tu ordenador no lo muestra porque empieza por punto, no pasa nada).
4. Pulsa **Commit changes**.

## Paso 3. Publicarlo

**Opción A, GitHub Pages:**

1. En el repositorio: **Settings → Pages**.
2. En **Source**: **Deploy from a branch** → rama **main** → carpeta **/ (root)** → **Save**.
3. En 1 o 2 minutos aparece la dirección: `https://TU-USUARIO.github.io/futbolas/`.
4. La clasificación queda en `https://TU-USUARIO.github.io/futbolas/ranking.html`.

**Opción B, Vercel** (como tus otras apps):

1. En <https://vercel.com> → **Add New → Project** → importa `futbolas`.
2. Framework: **Other**. No toques nada más → **Deploy**.
3. Quedará en `https://futbolas.vercel.app` (o el nombre que te asigne) y la clasificación en `/ranking.html`.

En las dos opciones los archivos se publican tal cual, así que `ranking.html` sale publicado sin hacer nada más. Ninguna de las dos pone cabeceras que impidan mostrarlo en un iframe desde cagando.

## Paso 4. Probarlo

1. Abre la dirección del juego en el móvil.
2. **Reto del día:** juega los 90 segundos, escribe tu nombre y pulsa **Enviar**. Debe aparecer en la clasificación.
3. **Ranking:** abre `.../ranking.html` y comprueba que sale tu partida.
4. **En línea:** con dos móviles, uno elige **En liña → Continuar → Crear sala** y el otro entra con el código.

## El reto del día

- 90 segundos contra la máquina en difícil.
- Cada gol tuyo suma 3 puntos; cada gol encajado resta 1 (mínimo 0).
- Cada día cambian el futbolín, la pista, la bola, la equipación del rival y un detalle especial (bola rápida, portería pequeña, sin sujetar la bola o partido normal). Es igual para todo el mundo, porque sale de la fecha en hora de España.
- Se puede repetir cuantas veces quieras; en la clasificación cuenta tu mejor partida (una línea por dispositivo).

## ranking.html: parámetros

`ranking.html?lang=gl&n=10&p=hoxe`

- `lang`: `gl` (por defecto), `es`, `ca`, `eu`.
- `n`: número de posiciones (por defecto 10).
- `p`: vista inicial: `hoxe` (por defecto), `semana` o `sempre`.
- `v`: no se usa, porque solo hay una clasificación.

El botón de abajo abre el reto en la página principal (`target="_top"`).

## Jugar en línea

1. Una persona elige **En liña**, prepara la partida (futbolín, equipaciones, pista, bola, control y goles) → **Continuar** → nombre → **Crear sala**.
2. Le sale un código de 4 letras y se lo pasa al resto.
3. Los demás: **En liña** → **Continuar** → nombre y código → **Entrar**.
4. Quien creó la sala elige el formato: **1 contra 1**, **2 contra 2**, **1 contra 2** o **2 contra 1**.
5. Cada uno toca su puesto. Quien juega solo lleva su equipo entero; en un equipo de dos, uno es **portero y defensa** y el otro **medios y delanteros**.
6. Con "La máquina cubre los puestos vacíos", los huecos los juega la máquina.
7. Quien creó la sala pulsa **Comezar**.

Para probar sin conexión: abre el juego con `?local=1` al final en dos pestañas del mismo navegador.
