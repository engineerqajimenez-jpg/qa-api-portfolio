# 🧪 QA Database Testing — Sakila | Rental

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando la existencia y trazabilidad de las tablas `rental` y `payment`.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar la estructura y trazabilidad de las tablas `rental` y `payment` de la base de datos Sakila, verificando las relaciones entre tablas mediante consultas SQL con `INNER JOIN`.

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
| TC1 | Validar existencia de la tabla `rental` | `DESCRIBE rental` |
| TC2 | Validar existencia de la tabla `payment` | `DESCRIBE payment` |
| TC3 | Trazabilidad de tabla `payment` a tabla `customer` | `INNER JOIN` |
| TC4 | Trazabilidad de tabla `rental` a tabla `customer` | `INNER JOIN` |
| TC5 | Trazabilidad de tabla `payment` a tabla `film` | `INNER JOIN` x3 |
| TC6 | Trazabilidad de tabla `payment` a tabla `store` | `INNER JOIN` x3 |

---

## 🗃️ Relaciones entre tablas

```
payment ──── rental ──── inventory ──── film
                │                  └─── store
                └──── customer
```

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar las queries del archivo `sakila-rental.sql` en orden

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-rental.sql` | Queries SQL listas para ejecutar |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Validación de estructura de tablas con `DESCRIBE`
- ✅ Trazabilidad entre tablas con `INNER JOIN`
- ✅ Consultas de múltiples tablas relacionadas
