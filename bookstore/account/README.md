# 🧪 QA API Testing — BookStore | Account (Crear, Obtener y Eliminar Usuario)

Proyecto de pruebas de API sobre la plataforma **BookStore**, cubriendo el módulo de cuentas de usuario: registro, login, autorización y eliminación.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento de los endpoints del módulo Account de la API BookStore, verificando el ciclo completo de gestión de usuarios con datos válidos, inválidos y vacíos.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **Postman** | Ejecución de requests y validación de respuestas |
| **BookStore API** | Sistema bajo prueba |
| **JWT** | Autenticación en los requests |
| **Google Sheets** | Diseño de matriz de casos de prueba |
| **Variables de colección** | Encadenamiento dinámico de IDs entre requests |

---

## 🗂️ Estructura de la colección

```
GX2-32157 | BookStore (API) | Account
│
├── PRC (Precondiciones)
│
└── GX2-32158 | TS (Test Suite)
    ├── Escenario 1 → POST /Account/v1/User — Registro exitoso (TC1)
    ├── Escenario 2 → POST /Account/v1/User — Validaciones de password y username (TC2 - TC8)
    ├── Escenario 3 → POST /Account/v1/GenerateToken — Login exitoso (TC9)
    ├── Escenario 4 → POST /Account/v1/GenerateToken — Validaciones de login (TC10 - TC13)
    ├── Escenario 5 → POST /Account/v1/Authorized — Autorización (TC14 - TC18)
    ├── Escenario 6 → GET /Account/v1/User/{UUID} — Obtener usuario (TC19 - TC21)
    └── Escenario 7 → DELETE /Account/v1/User/{UUID} — Eliminar usuario (TC22 - TC25)
```

---

## 📋 Casos de prueba

### Escenario 1 — Registro exitoso

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Registrar un usuario exitosamente | ✅ Happy Path |

### Escenario 2 — Validaciones de registro

| TC | Descripción | Tipo |
|---|---|---|
| TC2 | NO registrar sin minúsculas en la password | ❌ Negativo |
| TC3 | NO registrar sin mayúsculas en la password | ❌ Negativo |
| TC4 | NO registrar sin números en la password | ❌ Negativo |
| TC5 | NO registrar sin caracteres especiales en la password | ❌ Negativo |
| TC6 | NO registrar sin cumplir longitud mínima en la password | ❌ Negativo |
| TC7 | NO registrar con campo password vacío | ❌ Negativo |
| TC8 | NO registrar con campo username vacío | ❌ Negativo |

### Escenario 3 — Login exitoso

| TC | Descripción | Tipo |
|---|---|---|
| TC9 | Validar login exitosamente | ✅ Happy Path |

### Escenario 4 — Validaciones de login

| TC | Descripción | Tipo |
|---|---|---|
| TC10 | NO hacer login con password inválida | ❌ Negativo |
| TC11 | NO hacer login con username inválido | ❌ Negativo |
| TC12 | NO hacer login con campo password vacío | ❌ Negativo |
| TC13 | NO hacer login con campo username vacío | ❌ Negativo |

### Escenario 5 — Autorización

| TC | Descripción | Tipo |
|---|---|---|
| TC14 | Validar autorización exitosa | ✅ Happy Path |
| TC15 | NO autorizar con username inválido | ❌ Negativo |
| TC16 | NO autorizar con campo username vacío | ❌ Negativo |
| TC17 | NO autorizar con campo password vacío | ❌ Negativo |
| TC18 | NO autorizar con password inválida | ❌ Negativo |

### Escenario 6 — Obtener usuario

| TC | Descripción | Tipo |
|---|---|---|
| TC19 | Obtener información de un usuario exitosamente | ✅ Happy Path |
| TC20 | NO obtener usuario con UserId inválido | ❌ Negativo |
| TC21 | NO obtener usuario con UserId vacío | ❌ Negativo |

### Escenario 7 — Eliminar usuario

| TC | Descripción | Tipo |
|---|---|---|
| TC22 | Borrar un usuario exitosamente | ✅ Happy Path |
| TC23 | NO borrar usuario con UserId inválido | ❌ Negativo |
| TC24 | NO borrar usuario sin autorización | ❌ Negativo |
| TC25 | NO borrar usuario con campo UserId vacío | ❌ Negativo |

---

## ⚙️ Variables de colección

| Variable | Descripción |
|---|---|
| `userId` | ID del usuario registrado en TC1 |
| `token` | Token generado en TC9 |
| `username` | Username usado en el registro |
| `password` | Password usada en el registro |

---

## 🚀 Cómo ejecutar

1. Importar `GX2-32157_BookStore_Account.json` en Postman
2. Configurar variables de entorno:
   - `base_Url` → `https://demoqa.com`
3. Ejecutar los escenarios en orden (1 → 7)

> ⚠️ El orden importa — el token generado en el Escenario 3 es requerido para los escenarios de autorización y eliminación.

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `GX2-32157_BookStore_Account.json` | Colección Postman lista para importar |
| `matriz-casos-de-prueba.png` | Diseño de casos en Google Sheets |

---

## 📚 Técnicas aplicadas

- ✅ Pruebas de registro con validaciones de contraseña segura
- ✅ Pruebas de autenticación con JWT
- ✅ Pruebas negativas con datos inválidos y vacíos
- ✅ Pruebas de autorización
- ✅ Flujo completo end-to-end (registro → login → autorización → eliminar)
