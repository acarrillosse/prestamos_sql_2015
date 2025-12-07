
# **Análisis de Operaciones de Préstamos — SQL (2015)**

Este proyecto desarrolla un análisis completo de las operaciones de financiación realizadas durante el año 2015 por una empresa que concede préstamos para compras en comercios asociados. El objetivo es explorar el comportamiento de las operaciones, la actividad de los comercios, los reembolsos y el estado general del portafolio financiero mediante consultas SQL estructuradas.

El repositorio incluye el diseño del modelo de datos, la construcción del esquema en MySQL y un conjunto de consultas analíticas que responden a distintos requerimientos de negocio.

---

## **Estructura del repositorio**

```
prestamos_sql_2015/
│
├── data/
│   ├── merchants.csv
│   ├── orders.csv
│   └── refunds.csv
│
├── erd/
│   └── modelo_entidad_relacion.png
│   └── modelo_logico.png
│
├── sql/
│   ├── prestamos_2015.sql
│
├── docs/
│   └── Bases de Datos SQL - Tarea Final.pdf
│
└── README.md
```

---

## **Descripción del caso de estudio**

La empresa financiera analiza las operaciones registradas en tres tablas:

* **orders**: préstamos concedidos, su valor y su estado (“Active”, “Closed”, “Delinquent”, “Cancelled”).
* **merchants**: comercios asociados, país y políticas de devolución.
* **refunds**: devoluciones realizadas por los clientes, pudiendo existir varias por operación.

El objetivo principal es obtener métricas operativas, comparar países y comercios, identificar patrones y detectar comportamientos relevantes.

---

## **Modelo de datos**

El repositorio incluye:

* **Modelo Entidad–Relación (E-R)**
* **Modelo Lógico**
* **Modelo Físico mediante DDL**

---

## **Ejercicios incluidos**

### **Ejercicio 1 — Diseño y construcción del esquema**

* Creación del esquema `prestamos_2015`.
* Creación de tablas mediante DDL totalmente tipado.
* Carga de datos desde CSV.
* Diagramas E-R y Modelo Físico.

### **Ejercicio 2 — Consultas analíticas por país y estado de operación**

Consultas enfocadas en:

* Promedio de operaciones.
* Filtrado avanzado por fechas, países y rango de importes.
* Identificación de los países con mayor volumen de operaciones.
* Máximos y mínimos de importes por país.

### **Ejercicio 3 — Análisis por comercio y creación de vistas**

Incluye:

* Métricas por país y comercio.
* Identificación automática de comercios que aceptan devoluciones.
* Creación de la vista `orders_view` con operaciones enriquecidas por datos agregados de devoluciones.

### **Ejercicio 4 — Funcionalidad propia e insight**

Funcionalidad diseñada para aportar un insight adicional relevante usando SQL.
Incluye:

* Planteamiento del objetivo.
* Query desarrollada.
* Insight obtenido a partir de los resultados.
* Reflexión final.

---

## **Cómo reproducir el proyecto**

1. Instalar MySQL (≥ 8.0)
   Referencia: [https://dev.mysql.com/doc/](https://dev.mysql.com/doc/)

2. Ejecutar el ejercicio:

   ```sql
   SOURCE sql/prestamos_2015.sql;
   ...
   ```

---

## **Insight principal**

El análisis revela patrones significativos en el comportamiento de préstamos y devoluciones según país y comercio. Las diferencias entre políticas de devolución, actividad de cada país y distribución de importes permiten entender mejor el riesgo, la calidad del portafolio y la actividad comercial de la empresa.

---
