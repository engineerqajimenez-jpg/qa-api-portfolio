# 🧪 QA Database Testing — Sakila | Language

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando la gestión de idiomas en películas: creación, actualización y eliminación.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar el comportamiento de las operaciones CRUD sobre la tabla `language` de Sakila, verificando la relación con la tabla `film` y las restricciones de integridad referencial.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL Workbench** | Ejecución de queries SQL |
| **Sakila DB** | Base de datos bajo prueba |
| **Google Sheets** | Documentación de casos de prueba |

---

## 🗃️ Background

Tablas habilitadas:
- `film`
- `language`

---

## 📋 Casos de prueba

| TC | Descripción | Operación | Tipo |
|---|---|---|---|
| TC1 | Validar existencia de películas con idioma "Spanish" | `SELECT` + `INNER JOIN` | ✅ Happy Path |
| TC2 | Crear de manera exitosa el idioma "Spanish" | `INSERT` | ✅ Happy Path |
| TC3 | Cambio de idiomas de películas de "English" a "Spanish" | `UPDATE` | ✅ Happy Path |
| TC4 | Borrar de manera exitosa un idioma que no se utilice | `DELETE` | ✅ Happy Path |
| TC5 | NO poder eliminar un idioma asignado a una película | `DELETE` | ❌ Negativo |
| TC6 | NO poder crear un idioma con language_id existente | `INSERT` | ❌ Negativo |

---

## 🗃️ Relaciones entre tablas

```
film ──── language
```

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar las queries del archivo `sakila-language.sql` en orden

> ⚠️ TC5 debería fallar por integridad referencial — eso es el comportamiento esperado.

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-language.sql` | Queries SQL listas para ejecutar |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Operaciones CRUD completas (SELECT, INSERT, UPDATE, DELETE)
- ✅ Pruebas de integridad referencial
- ✅ Pruebas negativas con restricciones de FK
- ✅ Consultas con `INNER JOIN`
