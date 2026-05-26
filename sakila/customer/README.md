# 🧪 QA Database Testing — Sakila | Customer

Proyecto de pruebas de base de datos sobre la BD **Sakila** de MySQL, validando consultas sobre clientes activos e inactivos por país.

---

## 👤 Autor

**Jose Jimenez**  
QA Engineer en formación  
📅 2026

---

## 🎯 Objetivo

Validar consultas SQL sobre la tabla `customer` de Sakila, verificando la distribución de clientes activos e inactivos por país usando `INNER JOIN`, `GROUP BY`, `ORDER BY` y `LIMIT`.

---

## 🛠️ Herramientas utilizadas

| Herramienta | Uso |
|---|---|
| **MySQL Workbench** | Ejecución de queries SQL |
| **Sakila DB** | Base de datos bajo prueba |
| **Google Sheets** | Documentación de casos de prueba |

---

## 🗃️ Background

Tablas habilitadas en la base de datos:
- `customer`
- `address`
- `city`
- `country`

---

## 📋 Casos de prueba

| TC | Descripción | Técnica |
|---|---|---|
| TC1 | Validar top 5 países con mayor cantidad de clientes activos | `WHERE active = 1` + `LIMIT 5` |
| TC2 | Validar top 5 países con clientes inactivos | `WHERE active != 1` + `LIMIT 5` |
| TC3 | Validar que NO exista la propiedad NULL en clientes activos | `WHERE active = 0` |
| TC4 | Validar 5 países con menor cantidad de clientes activos | `ORDER BY asc` + `LIMIT 5` |

---

## 🗃️ Relaciones entre tablas

```
customer ──── address ──── city ──── country
```

---

## 🚀 Cómo ejecutar

1. Instalar MySQL y la base de datos Sakila
2. Abrir MySQL Workbench
3. Ejecutar las queries del archivo `sakila-customer.sql` en orden

---

## 📁 Archivos del proyecto

| Archivo | Descripción |
|---|---|
| `sakila-customer.sql` | Queries SQL listas para ejecutar |
| `evidence/` | Screenshots de resultados en MySQL Workbench |

---

## 📚 Técnicas aplicadas

- ✅ Consultas con múltiples `INNER JOIN`
- ✅ Filtros con `WHERE` y condiciones de estado
- ✅ Agrupación con `GROUP BY`
- ✅ Ordenamiento con `ORDER BY`
- ✅ Limitación de resultados con `LIMIT`
