#### Proyect 2 SQL Consultas y Buenas Practicas. 

#### 

##### Readme hecho por Andres Guizar Araiza 



##### Requisitos del proyecto



● Manejo de la herramienta DBeaver.



*-Como bien se indico en el inicio del modulo SQL, todas las consultas de este segundo proyecto fueron resueltas mediante el uso de DBeaver versión 25.2.2 mediante el motor PostGre\_17*



● Manejo de las consultas con una sola tabla de tu BBDD.



*-Este punto no lo termino de entender, ya que las mismas preguntas nos obligan a utilizar diferentes tablas de la base de datos, asi que se utilizaron las tablas correspondientes para su resolución.* 



● Manejo de las relaciones entre tablas.



*-Al igual que lo dicho en el comentario anterior, se hizo uso de las tablas correspondientes para la resolución de las consultas que involucraran dichas tablas. hay muchas consultas en las que se tuvieron que utilizar diferentes tipos de "joins" que precisamente justifican este punto.* 



● Manejo de las subconsultas.



*-Un punto complicado en el curso, ya que a partir de aquí, no se nos muestra mas videos que nos expliquen el uso de estas subconsultas de una forma mas clara, por ende fue complicado su entendimiento al inicio, aunque gracias a un poco de perseverancia y motivación se pudieron resolver, pero creo que esos video si que deberían estar en el curso, aprovecho para dejárselos saber y que puedan incluirlos.* 



● Vistas.



*-En este apartado del curso podemos encontrar el ultimo video del modulo SQL. la verdad que la creación de vistas es algo muy sencillo, y dentro de las preguntas había muy pocas que nos pidieran hacerlo, así que podrán encontrar esas consultas resultas muy fácilmente* 



● Estructura de datos temporales.



*-Similar a las vistas, es sencillo comprender el uso de estas "Estructuras Temporales" sin embargo, como lo anteriormente mencionado en el apartado de las "Subcunsultas" recomiendo que hagan videos de esto para la mejora de la compresión del modulo.* 



● Buenas prácticas.



*-Se observó con atención que el código de cada una de las consultas fuera perfectamente legible, con un orden que permitiera entenderlo fácilmente, creando espacios en donde fuese necesario para poder detectar fácilmente ejemplos con "Joins", Subconsultas, creación de vistas, creación de datos temporales, uso de funciones, y mas.* 



Herramientas con las que se realizo el proyecto



● PostgreSQL.



● DBeaver.





Consejos.



● Antes de empezar a realizar las consultas propuestas, dedica un tiempo a entender la base de datos, los datos con los que vas a trabajar y las relaciones entre tablas.



*-Es sumamente necesario comprender nuestra base de datos y como es que las tablas se relacionan entre si para su resolución, sin embargo también es necesario el conocimiento de ciertas funciones que nos pueden ayudar a resolver nuestras consultas, punto en el que es propio destacar que en la pregunta "57" se hizo uso de la función "INTERVAL" una función que facilita muchas cuestiones y que lamentablemente no se incluye en el curso, cosa que recomiendo fuertemente que hagan o en su caso que retiren esta pregunta del ejercicio, ya que fue muy frustrante intentar resolver la misma consulta sin el conocimiento de esta función, un punto bastante importante a considerar para la comprensión de este modulo.* 



● No te centres sólo en que tus consultas funcionen, analiza el resultado que obtienes y asegúrate de qué tiene sentido.



*-Todas las consultas fueron resueltas siguiendo esta metodología para comprobar que nuestros resultaron además de que tuvieran coherencia, fueran los correctos.* 





● Haz uso de las buenas prácticas. Tus consultas deben ser lo más legibles posibles, comenta el funcionamiento de aquellas líneas de código más complicadas de entender.



*-Gracias al orden de resolución de cada una de estas consultas, es comprensible el análisis de estas mismas.* 





● Cuidado con los JOINS, es necesario usar el correcto aunque haya más de uno que funcione.



*-Desafortunadamente esta parte no logre comprenderla del todo en el curso. utilice todos los joins que yo sabia que eran necesarios para la resolución de las consultas, sin embargo, no logro comprender mucho cuando se debería de utilizar un left, right o inner join, ya que las columnas que queremos que se muestren son precisamente seleccionadas en el apartado "Select" es decir, no le encuentre sentido del todo a diferenciar estos joins mas que para poder tener visible los valores "NULL" cuando las consultas nos lo soliciten, de echo muchos de estos joins ni siquiera necesitan tener marcado el left, right o inner en la consulta, el simple echo de poner "JOIN" ya nos da el resultado que buscamos normalmente, sin embargo utilice los joins vistos en el curso para resolver las consultas,  y ninguna vez un "join" por si solo como defecto.* 



●  Dedícale tiempo. Este proyecto se basa en consultas individuales, intenta dedicarle varios días al proyecto.



*Se le dedico un tiempo aproximado de 1 semana para su resolución.* 



*Aprovecho para recalcar, que es muy necesario que cada uno de los apartados del modulo tengan videos para poder comprender bien a fondo lo que se nos esta enseñando, me parece que esto podría haber sido resuelto con un poco de mas rapidez si hubiéramos tenido videos en los apartados de "Subconsultas", y también las "TCE"*

