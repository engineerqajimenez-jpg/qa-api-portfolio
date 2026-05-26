# 🧪 QA API Testing — Trello | Update Card's Cover

Proyecto de pruebas de API sobre la plataforma **Trello**, específicamente el endpoint de actualización de Cover (portada) de una tarjeta.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento del endpoint `PUT /cards/:id` de la API de Trello al actualizar el cover de una tarjeta, cubriendo covers por color sólido, imagen desde ordenador (PNG, GIF, JPG), imagen desde URL web, y casos con IDs inválidos o nulos.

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
GX2-31978 | Trello (API) | Card | Update Card's Cover
│
├── PRC (Precondiciones)
│   ├── POST  PRC: Tablero
│   ├── POST  PRC: Lista Cover Color
│   ├── POST  PRC: Lista Cover Imagen
│   ├── POST  PRC: Carta Color
│   └── POST  PRC: Carta Imagen
│
└── GX2-31979 | TS (Test Suite)
    ├── Escenario 1 → Cover por color sólido (TC1 - TC2)
    ├── Escenario 2 → Cover por imagen desde ordenador (TC3 - TC5)
    ├── Escenario 3 → Cover por imagen desde URL web (TC6 - TC7)
    ├── Escenario 4 → Actualizar cover existente (TC8 - TC11)
    └── IdCard inválido/null (TC12 - TC13)
```

---

## 📋 Casos de prueba

### Escenario 1 — Cover por color sólido

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Agregar cover de color sólido por defecto a una carta | ✅ Happy Path |
| TC2 | NO agregar cover con color sólido no permitido | ❌ Negativo |

### Escenario 2 — Cover por imagen desde ordenador

| TC | Descripción | Tipo |
|---|---|---|
| TC3 | Agregar cover personalizado formato PNG | ✅ Happy Path |
| TC4 | Agregar cover personalizado formato GIF | ✅ Happy Path |
| TC5 | Agregar cover personalizado formato JPG | ✅ Happy Path |

### Escenario 3 — Cover por imagen desde URL web

| TC | Descripción | Tipo |
|---|---|---|
| TC6 | Agregar cover personalizado desde la web | ✅ Happy Path |
| TC7 | NO agregar cover desde la web con URL inválida | ❌ Negativo |

### Escenario 4 — Actualizar cover existente

| TC | Descripción | Tipo |
|---|---|---|
| TC8 | Actualizar cover de color a un color diferente | ✅ Happy Path |
| TC9 | Actualizar cover de la web por otra imagen de la web | ✅ Happy Path |
| TC10 | Actualizar cover del ordenador con color por defecto aleatorio | ✅ Happy Path |
| TC11 | Actualizar cover de color por imagen de la web | ✅ Happy Path |

### IdCard inválido / null

| TC | Descripción | Tipo |
|---|---|---|
| TC12 | NO agregar cover con IdCard inválido | ❌ Negativo |
| TC13 | NO agregar cover con IdCard null | ❌ Negativo |

---

## ⚙️ Variables de colección

| Variable | Descripción |
|---|---|
| `idTablero` | ID del tablero creado en PRC |
| `idListColor` | ID de la lista para covers de color |
| `idListImagen` | ID de la lista para covers de imagen |
| `idCartaColor` | ID de la carta para pruebas de color |
| `idCartaImagen` | ID de la carta para pruebas de imagen |

---

## 🚀 Cómo ejecutar

1. Importar `GX2-31978_Trello_Card_Update_Cover.json` en Postman
2. Configurar variables de entorno:
   - `base_Url` → `https://api.trello.com/1`
   - `Key` → tu API Key de Trello
   - `Token` → tu Token de Trello
3. Ejecutar primero la carpeta **PRC** completa en orden
4. Luego ejecutar cada escenario del **TS** en orden

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `GX2-31978_Trello_Card_Update_Cover.json` | Colección Postman lista para importar |
| `matriz-casos-de-prueba.png` | Diseño de casos en Google Sheets |

---

## 📚 Técnicas aplicadas

- ✅ Pruebas por escenarios agrupados por funcionalidad
- ✅ Pruebas con diferentes tipos de archivo (PNG, GIF, JPG)
- ✅ Pruebas negativas con IDs inválidos y nulos
- ✅ Pruebas de actualización de datos existentes
- ✅ Encadenamiento de variables entre requests
