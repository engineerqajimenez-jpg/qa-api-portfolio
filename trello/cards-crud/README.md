# 🧪 QA API Testing — Trello | Gestión de Tarjetas de un Tablero

Proyecto de pruebas de API sobre la plataforma **Trello**, cubriendo el ciclo completo de gestión de tarjetas: crear, modificar, mover y eliminar.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento de los endpoints de la API de Trello relacionados con la gestión de tarjetas (Cards), verificando operaciones CRUD completas con datos válidos, inválidos y vacíos.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **Postman** | Ejecución de requests y validación de respuestas |
| **Trello API** | Sistema bajo prueba |
| **Google Sheets** | Diseño de matriz de casos de prueba |
| **Variables de colección** | Encadenamiento dinámico de IDs entre requests |

---

## 🗂️ Estructura de la colección

```
GX2-32044 | Trello (API) | Cards | Crear, Modificar, Mover y Eliminar
│
├── PRC (Precondiciones)
│   ├── GET   PRC: IdMember
│   ├── POST  PRC: Tablero
│   ├── POST  PRC: Lista Backlog
│   ├── POST  PRC: Lista Active
│   ├── POST  PRC: Lista Done
│   └── POST  PRC: Label
│
├── Test Set C — 1er Escenario: Crear tarjeta (TC1 - TC9)
├── Test Set U — 2do Escenario: Actualizar tarjeta (TC10 - TC12)
├── Test Set M — 3er Escenario: Mover tarjeta (TC13)
└── Test Set D — 4to Escenario: Eliminar elementos (TC13 - TC21)
```

---

## 📋 Casos de prueba

### Test Set C — Crear tarjeta

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Crear una carta en la lista Active | ✅ Happy Path |
| TC2 | NO crear carta con IdList inválido | ❌ Negativo |
| TC3 | Crear un nuevo Label en una carta | ✅ Happy Path |
| TC4 | NO crear label con IdCard inválido | ❌ Negativo |
| TC5 | NO crear label con color inválido | ❌ Negativo |
| TC6 | Agregar un nuevo member a una carta | ✅ Happy Path |
| TC7 | NO agregar member con IdMember inválido | ❌ Negativo |
| TC8 | Añadir un comentario a una carta | ✅ Happy Path |
| TC9 | NO añadir comentario con campo texto vacío | ❌ Negativo |

### Test Set U — Actualizar tarjeta

| TC | Descripción | Tipo |
|---|---|---|
| TC10 | Actualizar una carta exitosamente | ✅ Happy Path |
| TC11 | NO actualizar carta con IdCard inválido | ❌ Negativo |
| TC12 | Actualizar carta de forma closed (True) | ✅ Happy Path |

### Test Set M — Mover tarjeta

| TC | Descripción | Tipo |
|---|---|---|
| TC13 | Mover cards de lista Active a lista Done | ✅ Happy Path |

### Test Set D — Eliminar elementos

| TC | Descripción | Tipo |
|---|---|---|
| TC13 | Borrar un comentario de la carta | ✅ Happy Path |
| TC14 | NO borrar comentario con IdAction inválido | ❌ Negativo |
| TC15 | Borrar un member de la carta | ✅ Happy Path |
| TC16 | NO borrar member con IdCard inválido | ❌ Negativo |
| TC17 | NO borrar member con IdMember inválido | ❌ Negativo |
| TC18 | Borrar un label de la carta | ✅ Happy Path |
| TC19 | NO borrar label con IdCard inválido | ❌ Negativo |
| TC20 | NO borrar label con IdLabel inválido | ❌ Negativo |
| TC21 | Borrar una carta | ✅ Happy Path |

---

## ⚙️ Variables de colección

| Variable | Descripción |
|---|---|
| `idMember` | ID del miembro obtenido en PRC |
| `idTablero` | ID del tablero creado en PRC |
| `idListBacklog` | ID de la lista Backlog |
| `idListActive` | ID de la lista Active |
| `idListDone` | ID de la lista Done |
| `idLabel` | ID del label creado en PRC |
| `idCarta` | ID de la carta creada en TC1 |
| `idAction` | ID del comentario creado en TC8 |

---

## 🚀 Cómo ejecutar

1. Importar `GX2-32044_Trello_Cards_CRUD.json` en Postman
2. Configurar variables de entorno:
   - `base_Url` → `https://api.trello.com/1`
   - `Key` → tu API Key de Trello
   - `Token` → tu Token de Trello
3. Ejecutar primero la carpeta **PRC** completa en orden
4. Luego ejecutar cada Test Set en orden (C → U → M → D)

> ⚠️ El orden importa — los Test Sets posteriores dependen de datos creados en los anteriores.

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `GX2-32044_Trello_Cards_CRUD.json` | Colección Postman lista para importar |
| `matriz-casos-de-prueba.png` | Diseño de casos en Google Sheets |

---

## 📚 Técnicas aplicadas

- ✅ Pruebas CRUD completas (Create, Read, Update, Delete)
- ✅ Pruebas negativas con IDs inválidos
- ✅ Pruebas de campos vacíos
- ✅ Encadenamiento de variables entre requests
- ✅ Pruebas de flujo completo end-to-end
