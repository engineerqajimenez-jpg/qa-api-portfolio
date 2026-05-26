# 🧪 QA Database Testing — Sakila | Login

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando el sistema de login mediante **Triggers**, **Business Rules** y un sistema de logs de validación.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento del formulario de login de Sakila implementando un sistema de reglas de negocio (Business Rules) con Triggers de MySQL que registran automáticamente cada validación en un log.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL Workbench** | Ejecución de queries y triggers |
| **Sakila DB** | Base de datos bajo prueba |
| **MySQL Triggers** | Validación automática de reglas de negocio |
| **Google Sheets** | Documentación de casos de prueba |

---

## 🗃️ Arquitectura del sistema

```
staff (INSERT) 
    → TRIGGER dispara automáticamente
        → Valida cada campo contra Business Rules
            → Registra resultado en VALIDATIONLOG
```

### Tablas creadas

| Tabla | Descripción |
|---|---|
| `business_rules` | Reglas de negocio con mensajes de error |
| `staff_form` | Campos del formulario (FIRST NAME, LAST NAME, etc.) |
| `validationlog` | Log automático de cada validación |

---

## 📋 Reglas de negocio (BR)

| BR | Descripción |
|---|---|
| BR1 | Campo Válido — campo correctamente rellenado |
| BR2 | Campo Requerido — campo no puede estar vacío |
| BR3 | Formato Name No Válido — sin números ni caracteres especiales |
| BR4 | Formato Email No Válido — solo acepta @gmail.com |
| BR5 | Usuario Ya Existente — username único |
| BR6 | Contraseña No Válida — entre 5 y 20 caracteres |
| BR7 | Contraseña Con Espacios — no puede tener espacios |
| BR8 | Contraseña Sin Números — mínimo 1 número |
| BR9 | Contraseña Sin Letras — mínimo 1 letra |

---

## 📋 Casos de prueba

| TC | Descripción | Tipo |
|---|---|---|
| TC1 | Validar hacer login exitosamente | ✅ Happy Path |
| TC2 | Validar NO hacer login con data inválida | ❌ Negativo |
| TC3 | Validar NO hacer login con campos user y password vacíos | ❌ Negativo |
| TC4 | Validar NO hacer login con user válido y password inválida | ❌ Negativo |
| TC5 | Validar NO hacer login con user válido y password vacío | ❌ Negativo |
| TC6 | Validar NO hacer login con user inválido y password válida | ❌ Negativo |
| TC7 | Validar NO hacer login con user inválido y password vacío | ❌ Negativo |
| TC8 | Validar NO hacer login con campo user vacío y password válida | ❌ Negativo |
| TC9 | Validar NO hacer login con campo user vacío y password inválida | ❌ Negativo |

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar el archivo `sakila-login.sql` en orden:
   - Crear tablas (`business_rules`, `staff_form`, `validationlog`)
   - Insertar Business Rules
   - Crear Triggers
   - Ejecutar casos de prueba

> ⚠️ Los triggers deben crearse antes de insertar registros en `staff`.

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-login.sql` | Setup completo + queries de prueba |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Creación de tablas con constraints y FK
- ✅ Triggers AFTER INSERT para validación automática
- ✅ Sistema de Business Rules documentado
- ✅ Log de validaciones con trazabilidad completa
- ✅ Pruebas negativas con particiones equivalentes
- ✅ Particiones equivalentes y valores límite en password
