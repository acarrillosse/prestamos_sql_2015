### EJECICIO 1 ###
# Creamos el Schema prestamos_2015
CREATE SCHEMA `prestamos_2015`;

# Creamos las tres tablas correspondientes con Table Import Wizard: orders, refunds y merchants

CREATE TABLE `merchants` (
  `merchant_id` VARCHAR(100) DEFAULT NULL,
  `name` VARCHAR(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `orders` (
  `order_id` VARCHAR(100) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `status` VARCHAR(50) DEFAULT NULL,
  `amount` double DEFAULT NULL,
  `merchant_id` VARCHAR(100) DEFAULT NULL,
  `country` VARCHAR(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `refunds` (
  `order_id` VARCHAR(100) DEFAULT NULL,
  `refunded_at` datetime DEFAULT NULL,
  `amount` double DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

### EJERCICIO 2 ###

# Consulta donde obtengamos por país y estado de operación, el total de operaciones y su importe promedio. 
SELECT country AS Pais, status AS Estado,
COUNT(*) AS Cantidad_operaciones, 
ROUND(AVG(amount)) AS Promedio
FROM orders
WHERE country IN ("Portugal", "Francia", "Espana") AND created_at > 2015-07-01 AND amount BETWEEN 100 AND 1500
GROUP BY country, status
ORDER BY Promedio DESC;

# Consulta donde obtengamos los 3 países con el mayor número de operaciones, el total de operaciones, 
# la operación con un valor máximo y la operación con el valor mínimo para cada país
SELECT country AS Pais,
COUNT(*) AS Cantidad_operaciones,
ROUND(SUM(amount)) AS Total_operaciones,
MAX(amount) AS Operacion_maxima,
MIN(amount) AS Operacion_minima
FROM orders
WHERE status NOT IN ("DELINQUENT", "CANCELLED") AND amount > 100
GROUP BY country
ORDER BY Cantidad_operaciones DESC
LIMIT 3;

### EJERCICIO 3 ###
# Consulta donde obtengamos, por país y comercio, el total de operaciones, su valor promedio y el total de devoluciones. 
# a. Se debe mostrar el nombre y el id del comercio.
# b. Comercios con más de 10 ventas.
# c. Comercios de Marruecos, Italia, España y Portugal.
# d. Creamos un campo que identifique si el comercio acepta o no devoluciones.
# Si no acepta (total de devoluciones es igual a cero) el campo debe contener el valor “No” y si sí lo acepta 
# (total de devoluciones es mayor que cero) el campo debe contener el valor “Sí”. Llamaremos al campo “acepta_devoluciones”

SELECT o.country AS Pais,
o.merchant_id AS Comercio,
m.name AS Nombre_Comercio,
COUNT(*) AS Cantidad_operaciones, 
ROUND(AVG(o.amount), 2) AS Promedio,
CASE WHEN COUNT(r.amount) > 0 THEN 'Sí' ELSE 'No' END AS Acepta_devoluciones
FROM orders o
INNER JOIN merchants m
ON o.merchant_id = m.merchant_id
LEFT JOIN refunds r
ON o.order_id = r.order_id
WHERE o.country IN ("Marruecos", "Portugal", "Italia", "Espana") 
GROUP BY o.country, Comercio, Nombre_Comercio
HAVING Cantidad_operaciones > 10
ORDER BY Cantidad_operaciones;

# Consulta donde vamos a traer todos los campos de las tablas operaciones y comercios. 
# De la tabla devoluciones vamos a traer el conteo de devoluciones por operación y la suma del valor de las devoluciones. 
# Una vez tengamos la consulta anterior, creamos una vista con el nombre orders_view dentro del esquema prestamos_2015 con esta consulta
# La tabla refunds contiene más de una devolución por operación por lo que, para hacer el cruce, es muy importante que agrupemos las devoluciones.

CREATE VIEW prestamos_2015.orders_view AS
SELECT o.order_id,
o.created_at,
o.status,
o.amount,
o.merchant_id,
o.country AS Pais,
m.merchant_id AS Comercio_id,
m.name AS Nombre_Comercio,
COUNT(r.order_id) AS Conteo_devoluciones,
SUM(r.amount) AS Valor_devoluciones
FROM orders o
INNER JOIN merchants m
ON o.merchant_id = o.merchant_id
LEFT JOIN refunds r
ON o.order_id = r.order_id
GROUP BY o.order_id, o.created_at, o.status, o.amount, o.merchant_id, o.country, m.merchant_id, m.name;

### EJERCICIO 4 ###

# Análisis exploratorio del status de las operaciones por cada comercio y país de nuestra base de datos.

SELECT o.country AS Pais,
m.name AS Nombre_Comercio,
o.status,
COUNT(o.order_id) AS Total_operaciones,
ROUND(SUM(o.amount),2) AS Valor_total
FROM orders o
INNER JOIN merchants m ON o.merchant_id = m.merchant_id
GROUP BY o.country, m.name, o.status
ORDER BY o.country, m.name, o.status;

######
# Comercios por país en los cuáles la liquidación de prestamos ha sido positiva o negativa. Cuando el monto de los
# prestamos cerrados (Closed) ha sido mayor que los que están abiertos (Active) más los impagados
# (Delinquente), la Liquidación (de prestamos) será “Positiva”. Si por el contrario lo que le queda por
# cobrar al establecimiento es mayor que lo pagado, Liquidación tendrá el valor “Negativa”. 

SELECT o.country AS Pais,
m.name AS Nombre_Comercio,
CASE WHEN SUM(CASE WHEN o.status = 'CLOSED' THEN o.amount ELSE 0 END) >
(SUM(CASE WHEN o.status = 'ACTIVE' THEN o.amount ELSE 0 END) + SUM(CASE WHEN o.status = 'DELINQUENT' THEN o.amount ELSE 0 END))
THEN 'Positiva' ELSE 'Negativa' END AS Liquidacion
FROM orders o
INNER JOIN merchants m 
ON o.merchant_id = m.merchant_id
GROUP BY o.country, m.name
ORDER BY o.country, m.name;
    
########
# Cantidad total de prestamos por cobrar por comercio y país de aquellos comercios que fueron clasificados con Liquidación Negativa.

SELECT
o.country AS Pais,
m.name AS Nombre_Comercio,
CASE WHEN SUM(CASE WHEN o.status = 'CLOSED' THEN o.amount ELSE 0 END) >
(SUM(CASE WHEN o.status = 'ACTIVE' THEN o.amount ELSE 0 END) + SUM(CASE WHEN o.status = 'DELINQUENT' THEN o.amount ELSE 0 END))
THEN 'Positiva'
ELSE 'Negativa'
END AS Liquidacion,
CASE WHEN (SUM(CASE WHEN o.status = 'CLOSED' THEN o.amount ELSE 0 END) > 
(SUM(CASE WHEN o.status = 'ACTIVE' THEN o.amount ELSE 0 END) + SUM(CASE WHEN o.status = 'DELINQUENT' THEN o.amount ELSE 0 END)))
THEN '' ELSE ROUND((SUM(CASE WHEN o.status = 'ACTIVE' THEN o.amount ELSE 0 END) +
SUM(CASE WHEN o.status = 'DELINQUENT' THEN o.amount ELSE 0 END)) - SUM(CASE WHEN o.status = 'CLOSED' THEN o.amount ELSE 0 END),2)
END AS Pendiente_liquidar
FROM orders o
INNER JOIN merchants m 
ON o.merchant_id = m.merchant_id
GROUP BY o.country, m.name
HAVING Liquidacion = 'Negativa'
ORDER BY o.country, Pendiente_liquidar;

