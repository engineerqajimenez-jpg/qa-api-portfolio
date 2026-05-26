# 🧪 QA Database Testing — Sakila | Staff

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando el registro de staff mediante **Triggers**, **Business Rules** y un sistema de logs de validación aplicado al formulario de login.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento del sistema de login de Sakila implementando Triggers que validan automáticamente username y password contra las reglas de negocio definidas, registrando cada resultado en un log.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL Workbench** | Ejecución de queries y triggers |
| **Sakila DB** | Base de datos bajo prueba |
| **MySQL Triggers** | Validación automática de reglas de negocio |
| **Google Sheets** | Diseño de matriz de casos de prueba |

---

## 🗃️ Arquitectura del sistema

```
login (INSERT)
    → TRIGGER BRL2_AI dispara automáticamente
        → Valida username y password contra LOGIN_RULES
            → Registra resultado en LOGINLOG
```

### Tablas

| Tabla | Descripción |
|---|---|
| `login` | Intentos de login (username + password) |
| `login_rules` | Reglas de negocio con mensajes |
| `login_form` | Campos del formulario (USERNAME, PASSWORD) |
| `loginlog` | Log automático de cada validación |

---

## 📋 Reglas de negocio (BRL)

| BRL | Descripción |
|---|---|
| BRL1 | Campo Válido — correctamente rellenado |
| BRL2 | Campo Requerido — no puede estar vacío |
| BRL3 | Valor no coincide — no existe en la BD |
| BRL4 | No se pudo validar la password — usuario requerido primero |

---

## 📋 Casos de prueba — Grupo 1 (18 TCs)

| TC | First Name | Last Name | Email | Username | Password | Tipo |
|---|---|---|---|---|---|---|
| TC1 | Válido | Válido | Válido | Válido | Válido (Long10) | ✅ Happy Path |
| TC2 | Inválido (!) | Válido | Válido | Válido | Válido | ❌ Negativo |
| TC3 | Válido | Inválido (#) | Válido | Válido | Válido | ❌ Negativo |
| TC4 | Válido | Válido | Inválido (@yopmail) | Válido | Válido | ❌ Negativo |
| TC5 | Válido | Válido | Válido | Existente | Válido | ❌ Negativo |
| TC6 | Válido | Válido | Válido | Válido | Long 4 | ❌ Negativo |
| TC7 | Válido | Válido | Válido | Válido | Inválido (!) | ❌ Negativo |
| TC8 | Válido | Válido | Válido | Válido | Inválido (#) | ❌ Negativo |
| TC9 | Válido | Válido | Válido | Válido | Long 21 | ❌ Negativo |
| TC10 | Válido | Válido | Válido | Válido | Inválido (_) | ❌ Negativo |
| TC11 | Válido | Válido | Válido | Válido | Sin # | ❌ Negativo |
| TC12 | Válido | Válido | Válido | Válido | Sin letras | ❌ Negativo |
| TC13 | Vacío | Vacío | Vacío | Vacío | Vacío | ❌ Negativo |
| TC14 | Vacío | Válido | Válido | Válido | Válido | ❌ Negativo |
| TC15 | Válido | Vacío | Válido | Válido | Válido | ❌ Negativo |
| TC16 | Válido | Válido | Vacío | Válido | Válido | ❌ Negativo |
| TC17 | Válido | Válido | Válido | Vacío | Válido | ❌ Negativo |
| TC18 | Válido | Válido | Válido | Válido | Vacío | ❌ Negativo |

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar `sakila-staff.sql` en orden:
   - Crear tablas
   - Insertar Business Rules
   - Crear Trigger
   - Ejecutar casos de prueba

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-staff.sql` | Setup completo + queries de prueba |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Triggers AFTER INSERT para validación automática
- ✅ Sistema de Business Rules con logs
- ✅ Particiones equivalentes y valores límite
- ✅ Pruebas negativas exhaustivas
- ✅ Trazabilidad completa en loginlog
