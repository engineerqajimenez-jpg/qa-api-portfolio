# 🧪 QA API Testing — Trello | Create CheckItems on Checklist

Proyecto de pruebas de API sobre la plataforma **Trello**, específicamente el endpoint de creación y consulta de CheckItems dentro de un Checklist.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento del endpoint `POST /checklists/:id/checkItems` y `GET /cards/:id/checkItem/:idCheckItem` de la API de Trello, verificando respuestas ante datos válidos, inválidos y vacíos.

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
GX2-31598 | Create Checkitems on Checklist
│
├── PRC (Precondiciones)
│   ├── POST  PRC: Tablero      → crea tablero y guarda idTablero
│   ├── POST  PRC: Lista        → crea lista y guarda idList
│   ├── POST  PRC: Carta        → crea carta y guarda idCarta
│   └── POST  PRC: Checklist    → crea checklist y guarda idCheckList
│
└── GX2-31599 | TS (Test Suite)
    ├── TC1  - TC15  → POST /checklists/:id/checkItems
    └── TC16 - TC20  → GET  /cards/:id/checkItem/:idCheckItem
```

---

## 📋 Casos de prueba

### Escenario 1 — POST: Crear CheckItem

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Crear un CheckItem exitosamente | ✅ Happy Path |
| TC2 | NO crear CheckItem con IdCheckList inválido | ❌ Negativo |
| TC3 | NO crear CheckItem con IdCheckList vacío | ❌ Negativo |
| TC4 | Crear CheckItem con name en valor máximo de longitud | ✅ Límite |
| TC5 | Crear CheckItem con EMOJI en campo name | ✅ Happy Path |
| TC6 | NO crear CheckItem con name que excede longitud máxima | ❌ Negativo |
| TC7 | NO crear CheckItem con campo name vacío | ❌ Negativo |
| TC8 | Crear CheckItem con pos valor TOP | ✅ Happy Path |
| TC9 | Crear CheckItem con pos valor BOTTOM | ✅ Happy Path |
| TC10 | NO crear CheckItem con valor negativo en campo pos | ❌ Negativo |
| TC11 | NO crear CheckItem con pos valor inválido | ❌ Negativo |
| TC12 | NO crear CheckItem con campo pos vacío | ❌ Negativo |
| TC13 | Crear CheckItem con checked TRUE | ✅ Happy Path |
| TC14 | Crear CheckItem con checked FALSE | ✅ Happy Path |
| TC15 | Crear CheckItem con campo checked vacío | ✅ Límite |

### Escenario 2 — GET: Obtener datos de un CheckItem

| TC | Descripción | Tipo |
|---|---|---|
| TC16 | Obtener datos de un CheckItem exitosamente | ✅ Happy Path |
| TC17 | NO obtener datos con IdCard inválido | ❌ Negativo |
| TC18 | NO obtener datos con IdCard vacío | ❌ Negativo |
| TC19 | NO obtener datos con IdCheckItem inválido | ❌ Negativo |
| TC20 | NO obtener datos con IdCheckItem vacío | ❌ Negativo |

---

## ⚙️ Variables de colección

El proyecto usa variables encadenadas — cada precondición guarda su ID para ser usado por el siguiente request:

| Variable | Descripción |
|---|---|
| `idTablero` | ID del tablero creado en PRC |
| `idList` | ID de la lista creada en PRC |
| `idCarta` | ID de la carta creada en PRC |
| `idCheckList` | ID del checklist creado en PRC |
| `idCheckItem` | ID del checkitem creado en TC1 |

---

## 🚀 Cómo ejecutar

1. Importar el archivo `GX2-31598_Create_Checkitems_on_Checklist.json` en Postman
2. Configurar las variables de entorno:
   - `base_Url` → `https://api.trello.com/1`
   - `Key` → tu API Key de Trello
   - `Token` → tu Token de Trello
3. Ejecutar primero la carpeta **PRC** completa en orden
4. Luego ejecutar la carpeta **GX2-31599 | TS** caso por caso

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `GX2-31598_Create_Checkitems_on_Checklist.json` | Colección Postman lista para importar |
| `matriz-casos-de-prueba.png` | Diseño de casos en Google Sheets |

---

## 📚 Técnicas aplicadas

- ✅ Análisis de valores límite (Boundary Value Analysis)
- ✅ Partición de equivalencia
- ✅ Pruebas negativas y de campos vacíos
- ✅ Encadenamiento de variables entre requests
- ✅ Pruebas de happy path
