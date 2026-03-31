# Contexto:

Para empezar, revise el siguiente escenario relacionado con la construcción del "Sistema de Inventario SmartShop"

Imagine que es un ingeniero de bases de datos encargado de desarrollar el **Sistema de Inventario Smart** Shop para una empresa minorista ficticia, SmartShop. Este sistema debe gestionar los datos de inventario a través de múltiples tiendas, proporcionando información en tiempo real sobre los niveles de existencias, tendencias de ventas, y la información del proveedor. La empresa necesita

1. Una base de datos para almacenar y recuperar datos de inventario de manera eficiente.  
2. Consultas complejas para analizar tendencias y relaciones entre productos, ventas y proveedores.  
3. Operaciones de base de datos optimizadas para garantizar un alto rendimiento y escalabilidad.

Su objetivo es aprovechar Microsoft Copilot para crear, depurar y optimizar consultas SQL, garantizando que el sistema cumpla los requisitos de rendimiento y precisión. Este proyecto abarcará tres actividades y culminará en una completa base de datos de gestión de inventario.

Los requisitos iniciales de SmartShop incluyen

* Recuperar detalles de productos como nombre, precio y niveles de existencias.  
* Filtrar productos por categorías y disponibilidad.  
* Ordenar los datos para mejorar la legibilidad.

Para empezar, utilizará Copilot para generar consultas básicas que satisfagan estas necesidades.

1. Utilice Copilot para escribir una consulta que recupere los detalles de un producto, incluyendo:  
   * **ProductName**, **Category**, **Price**, y **StockLevel**.

A continuación, trabajará en las funciones de filtrado y ordenación.

* Escriba consultas con Copilot para filtrar  
  * Productos de una categoría específica  
  * Productos con bajo nivel de existencias  
* Añadir ordenación para mostrar los productos por **Price** en orden ascendente.

Al final de esta actividad, usted habrá:

* Escrito consultas SQL básicas utilizando Copilot para recuperar y organizar datos de inventario.  
* Consultas preparadas para su ampliación y perfeccionamiento en la Actividad 2\.

Guardar todas las consultas en su entorno sandbox. Estas consultas básicas se ampliarán y utilizarán en la Actividad 2\.

En la Actividad 1, usted escribió consultas SQL básicas para recuperar y filtrar datos de inventario. Ahora, SmartShop tiene requerimientos adicionales:

* Analizar tendencias de ventas uniendo datos de productos y ventas.  
* Generar informes sobre el rendimiento de los proveedores utilizando funciones agregadas.  
* Combinar datos de varias tablas para realizar un seguimiento de los niveles de inventario en todas las tiendas.

Las nuevas necesidades de SmartShop incluyen:

* Seguimiento de las ventas de productos por fecha y tienda.  
* Identificar a los proveedores con mejor rendimiento en función de las existencias entregadas.  
* Combinar los datos de inventario de todas las tiendas para obtener informes consolidados.

Para esta actividad no necesitará los datos reales de la tabla. Sin embargo, deberá aplicar sus conocimientos sobre consultas y la estructura de la tabla en nuestro escenario para ejecutar las consultas.

Para empezar, utilizará Copilot para generar consultas JOIN multi-tabla.

1. Utilice Copilot para escribir la consulta para unir las tablas **Products**, **Sales** y **Suppliers**.  
2. Escriba una consulta para mostrar:  
   1. **ProductName**, **SaleDate**, **StoreLocation**, y **UnitsSold**.

A continuación, implementará las consultas anidadas y la agregación.

* Escriba subconsultas con Copilot para:  
  * Calcular las ventas totales de cada producto.  
  * Identificar los proveedores con más retrasos en las entregas.  
* Utilizar funciones de agregación (por ejemplo, **SUM**, **AVG**, **MAX**) para analizar tendencias y resumir datos.

Al final de esta actividad, usted habrá:

* Consultas SQL complejas generadas para satisfacer los requisitos avanzados de SmartShop.  
* Un conjunto de consultas listas para depuración y optimización.

Guarde todas las consultas complejas en su entorno sandbox. Estas serán depuradas y optimizadas en la Actividad 3\.

En la Actividad 2, usted escribió consultas SQL complejas para los datos de inventario y ventas de SmartShop. Algunas consultas pueden tener ineficiencias o errores, incluyendo:

* Tiempos de ejecución lentos para grandes conjuntos de datos.  
* Cláusulas JOIN o WHERE incorrectas que causan errores.  
* Uso ineficiente de funciones agregadas.

Utilice Copilot para identificar y corregir errores en:

* Sentencias JOIN que causan resultados no coincidentes.  
* Consultas anidadas con sintaxis incorrecta.

Utilice Copilot para sugerir e implementar optimizaciones tales como:

* Añadir índices adecuados a las columnas consultadas con frecuencia.  
* Reestructurar las consultas para mejorar los planes de ejecución.  
* Reducir los cálculos innecesarios.

Por último, utilice Copilot para probar y validar.

* Ejecute las consultas optimizadas y compare su rendimiento con el de las versiones originales.  
* Asegúrese de que los resultados son precisos y de que se reduce el tiempo de ejecución.

Al final de esta actividad, usted habrá:

* Depurado y optimizado consultas SQL complejas.  
* Un conjunto final de consultas de alto rendimiento para el sistema de base de datos de SmartShop.

Guarde las consultas depuradas y optimizadas en su entorno sandbox. Estas consultas servirán como los entregables finales para el Sistema de Inventario SmartShop.

