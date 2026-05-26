# 🧪 QA Database Testing — Sakila | Database

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando la clasificación de películas por género de rating.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar que la tabla `film` de Sakila contiene correctamente las clasificaciones de rating (PG, G, NC-17, PG-13, R) y que las películas están correctamente asignadas a cada categoría.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL Workbench** | Ejecución de queries SQL |
| **Sakila DB** | Base de datos bajo prueba |
| **Google Sheets** | Documentación de casos de prueba |

---

## 📋 Casos de prueba

| TC | Descripción | Query |
|---|---|---|
| TC1 | Validar existencia de todos los géneros de rating (PG, G, NC-17, PG-13, R) | `SELECT DISTINCT rating` |
| TC2 | Validar clasificación de películas por género PG | `SELECT WHERE title IN (...)` |
| TC3 | Validar clasificación de películas por género G | `SELECT WHERE title IN (...)` |
| TC4 | Validar clasificación de películas por género NC-17 | `SELECT WHERE title IN (...)` |
| TC5 | Validar clasificación de películas por género PG-13 | `SELECT WHERE title IN (...)` |
| TC6 | Validar clasificación de películas por género R | `SELECT WHERE title IN (...)` |
| TC7 | Validar cantidad de películas por cada categoría de clasificación | `SELECT COUNT GROUP BY rating` |

---

## 🗃️ Géneros de rating validados

| Rating | Descripción |
|---|---|
| G | General Audiences |
| PG | Parental Guidance |
| PG-13 | Parents Strongly Cautioned |
| R | Restricted |
| NC-17 | Adults Only |

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar las queries del archivo `sakila-database.sql` en orden

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-database.sql` | Queries SQL listas para ejecutar |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Consultas con `SELECT DISTINCT`
- ✅ Filtros con `WHERE IN`
- ✅ Agrupación con `GROUP BY`
- ✅ Conteo con `COUNT`
- ✅ Validación de datos por categoría
