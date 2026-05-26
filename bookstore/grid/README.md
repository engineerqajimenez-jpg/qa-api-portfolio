# 🧪 QA API Testing — BookStore | Grid (Obtener y Agregar Libros)

Proyecto de pruebas de API sobre la plataforma **BookStore (DemoQA)**, cubriendo el módulo de libros: obtener información de libros del catálogo y agregar libros a la colección personal del usuario.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento de los endpoints `GET /BookStore/v1/Books` y `POST /BookStore/v1/Books` de la API BookStore, verificando la consulta del catálogo y la adición de libros a la colección del usuario con datos válidos, inválidos y vacíos.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **Postman** | Ejecución de requests y validación de respuestas |
| **BookStore API (DemoQA)** | Sistema bajo prueba |
| **JWT** | Autenticación en los requests |
| **Google Sheets** | Diseño de matriz de casos de prueba |
| **Variables de colección** | Encadenamiento dinámico de IDs entre requests |

---

## 🗂️ Estructura de la colección

```
GX2-322238 | BookStore (API) | Grid
│
├── PRC (Precondiciones)
│   ├── POST  PRC: UserId    → registra usuario y guarda userId
│   └── POST  PRC: Token     → genera token y guarda token
│
└── GX2-32239 | TS (Test Suite)
    ├── Escenario 1 → GET  /BookStore/v1/Books — Obtener libro (TC1 - TC3)
    ├── Escenario 2 → POST /BookStore/v1/Books — Agregar libro (TC4 - TC9)
    └── Escenario 3 → GET  /BookStore/v1/Books — Obtener todos los libros (TC10)
```

---

## 📋 Casos de prueba

### Escenario 1 — Obtener información de un libro

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Obtener información de un libro exitosamente | ✅ Happy Path |
| TC2 | NO obtener información con ISBN inválido | ❌ Negativo |
| TC3 | NO obtener información con campo ISBN vacío | ❌ Negativo |

### Escenario 2 — Agregar libro a colección del usuario

| TC | Descripción | Tipo |
|---|---|---|
| TC4 | Agregar libro a mi lista de libros exitosamente | ✅ Happy Path |
| TC5 | NO agregar libro con userId inválido | ❌ Negativo |
| TC6 | NO agregar libro con campo userId vacío | ❌ Negativo |
| TC7 | NO agregar libro con ISBN inválido | ❌ Negativo |
| TC8 | NO agregar libro con campo ISBN vacío | ❌ Negativo |
| TC9 | NO agregar el mismo libro dos veces a la lista | ❌ Negativo |

### Escenario 3 — Obtener todos los libros

| TC | Descripción | Tipo |
|---|---|---|
| TC10 | Obtener información de todos los libros | ✅ Happy Path |

---

## ⚙️ Variables de colección

| Variable | Descripción |
|---|---|
| `userId` | ID del usuario generado en PRC |
| `token` | Token de autenticación generado en PRC |
| `isbn` | ISBN del libro usado en las pruebas |

---

## 🚀 Cómo ejecutar

1. Importar `GX2-322238_BookStore_Grid.json` en Postman
2. Configurar variables de entorno:
   - `base_Url` → `https://demoqa.com`
3. Ejecutar primero la carpeta **PRC** completa en orden
4. Luego ejecutar cada escenario en orden (1 → 2 → 3)

> ⚠️ El orden importa — el TC9 depende de que el TC4 haya agregado el libro primero.

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `GX2-322238_BookStore_Grid.json` | Colección Postman lista para importar |
| `matriz-casos-de-prueba.png` | Diseño de casos en Google Sheets |

---

## 📚 Técnicas aplicadas

- ✅ Pruebas de consulta con parámetros válidos e inválidos
- ✅ Pruebas de duplicados (mismo libro dos veces)
- ✅ Pruebas negativas con IDs y campos vacíos
- ✅ Autenticación con JWT
- ✅ Encadenamiento de variables entre requests
