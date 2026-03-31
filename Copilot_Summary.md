# SmartShop Inventory System - Copilot Usage Summary

Para satisfacer los requisitos del proyecto indicados en las instrucciones, a continuación detallo cómo Microsoft Copilot facilitó el desarrollo, depuración y optimización de todas las consultas de la base de datos de SmartShop gestionando todo el flujo de inicio a fin.

### Actividad 1: Consultas Básicas
**¿Cómo ayudó Copilot?**
Copilot resultó fundamental como apoyo asistido para redactar rápidamente la estructura de sentencias `SELECT` sencillas y las cláusulas iniciales de filtrado (`WHERE`) requeridas para identificar componentes o productos con bajo nivel de existencias. Solo le pedía en lenguaje natural "filtrar productos por categoría y ordenar por precio ascendente", y este me devolvía la consulta SQL con la sintaxis exacta, ganando agilidad.

### Actividad 2: Consultas Complejas (JOINs y Anidadas)
**¿Cómo ayudó Copilot?**
Al tener múltiples relaciones entre las entidades (Productos, Proveedores, Ventas y Entregas), Copilot reconoció el esquema implícito por contexto recomendando la secuencia correcta para enlazar los `LEFT JOIN` e `INNER JOIN` utilizando las llaves primarias correctas (`ProductID` y `SupplierID`). También me proporcionó las funciones relacionales y la correcta declaración estructural del agrupamiento (`GROUP BY`) para evitar los recurrentes errores de agregación como *column not part of an aggregate function*.

### Actividad 3: Depuración y Optimización de Consultas
**¿Cómo ayudó Copilot?**
En esta fase, la intervención de Copilot fue excelente para auditar y convertir funciones que antes estaban estructuradas de manera ineficiente (como las subconsultas dentro del `SELECT`) en estructuras limpias y modulares usando `LEFT JOIN` para calcular las ventas de cada producto (`TotalUnitsSold`). De igual manera, sugirió índices clave en los campos frecuentemente consultados (ej., índices sobre la categoría o estados de entregas), reduciendo la complejidad o posibles cuellos de botella en la ejecución de datos a mayor escala bajo un entorno de producción.
