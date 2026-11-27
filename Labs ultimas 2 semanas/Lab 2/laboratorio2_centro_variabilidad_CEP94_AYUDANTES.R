# ============================================================
# LABORATORIO 2: CARGA DE LA BASE, VALORES PERDIDOS,
#                CENTRO Y VARIABILIDAD
# ESTADISTICA (CSS2241)
# DEPARTAMENTO POLITICA Y GOBIERNO, UAH
# PROF. NEREA C. PALMA
# Ayudantes: Francisca Hernandez, Cristobal Castro y Diego Iturrieta
# Base CEP 94 (base_94.Rds), mayo 2025, n = 1.507
#
# Antes de comenzar:
# 1. Guarda este archivo .R en la misma carpeta que base_94.Rds.
# 2. Abre el archivo en RStudio.
# 3. Ejecuta el codigo por bloques, usando Ctrl + Enter
#    (Cmd + Enter en Mac).
#
# En cada paso hay DOS versiones del mismo codigo:
#   - VERSION TIDYVERSE
#   - VERSION R BASE
# Las dos dan el mismo resultado. Elige la que te acomode y
# anotala A MANO en tus apuntes: en el problem set solo vas a
# poder usar tus apuntes manuscritos.
# ============================================================

# >> ==========================================================
# >> VERSION AYUDANTES: las lineas que parten con ">>" son la
# >> interpretacion para conectar con la clase. NO se suben.
# >> Los numeros son los que da R con la base_94.Rds.
# >>
# >> CUANDO: S1 y S2 lunes 23/11 (lab). S3 martes 24/11 (lab).
# >> TIEMPO: 80 min = 75 de trabajo + 5 de asistencia al final.
# >>
# >> Idea de la clase: antes de calcular cualquier cosa hay que
# >> mirar los codigos. Despues: centro (media, mediana, moda)
# >> y variabilidad (rango, varianza, DE), siempre con grafico.
# >> Hilo que conecta con la teoria: la DE como "distancia
# >> tipica a la media" y la mediana como medida resistente.
# >>
# >> SECCION 3: este mismo martes cierren con la seccion 8
# >> (adelanto de cuartiles y boxplot). Para
# >> que les alcance, pasen rapido por las secciones 1 y 2.
# >> ==========================================================


# 1. CARGAR R Y LA BASE ------------------------------------------
# >> 

library(tidyverse)
library(haven)

datos <- readRDS("base_94.Rds")

# La base viene con etiquetas (formato SPSS). Esta linea las
# saca y deja todo como numeros. Sin ella, table() da error.
datos <- zap_labels(datos)

# Cuantas filas (personas) y columnas (variables) tiene.
dim(datos)

# >> R responde 1507 214: 1.507 personas encuestadas y 214
# >> variables. Recordar: filas = personas, columnas = variables
# >> (Agresti 1.3, Clase 2).
# >>
# >> Sobre zap_labels(): la base_94.Rds guarda las etiquetas del
# >> cuestionario y algunas funciones de R base (como table())
# >> se caen con eso. haven viene instalado con tidyverse. Si en
# >> algun computador library(haven) da error, avisar: es lo
# >> unico que hay que tener instalado ademas de tidyverse.


# 2. ANTES DE CALCULAR: MIRAR LOS CODIGOS -----------------------
# >> 

# Variable: iden_pol_2 (autoubicacion izquierda-derecha)
# 1 = Izquierda ... 10 = Derecha
# -8 = No sabe
# -9 = No contesta

# Que pasa si calculamos la media sin mirar los datos?
mean(datos$iden_pol_2)

# Miremos la tabla de frecuencias.
table(datos$iden_pol_2)

# >> La media da 1,72. Si la creyeramos, Chile seria un pais de
# >> extrema izquierda. Preguntarles: les parece creible?
# >> La tabla muestra por que: hay 249 personas con -8 (no sabe)
# >> y 162 con -9 (no contesta). R los promedio como si fueran
# >> posiciones politicas. "El computador siempre va a
# >> contestar" (Agresti 1.3): no avisa que el calculo no tiene
# >> sentido. Por eso SIEMPRE se mira el diccionario primero.
# >>
# >> Ojo con la diferencia entre bases: en la CEP los codigos de
# >> no respuesta son -8 y -9; en otras (como ELSOC) son -666, -777, -888 y
# >> -999. La receta es la misma, cambian los numeros.


# 3. RECODIFICAR: LOS CODIGOS -8 Y -9 PASAN A NA ----------------
# >> 

# NA significa "dato perdido": R entiende que ahi no hay
# respuesta. Creamos una variable NUEVA (ideologia) y dejamos
# la original intacta.
#
# Como se lee ifelse(): "si iden_pol_2 es -8 o -9, pon NA;
# si no, deja el mismo valor".
# Corre UNA de las dos versiones (si corres las dos, da igual).

# VERSION TIDYVERSE
datos <- datos %>%
  mutate(ideologia = ifelse(iden_pol_2 %in% c(-8, -9), NA, iden_pol_2))

# VERSION R BASE
datos$ideologia <- ifelse(datos$iden_pol_2 %in% c(-8, -9), NA, datos$iden_pol_2)

# Revisamos: los -8 y -9 ahora aparecen como NA.
table(datos$ideologia, useNA = "ifany")

# >> Aparecen 411 NA (249 + 162) y quedan 1.096 respuestas
# >> validas. El 27% de la muestra no se ubico en la escala.
# >> Esto conecta con la Clase 3: la no respuesta no es un
# >> detalle tecnico, puede ser un sesgo (las personas que no se
# >> ubican pueden ser distintas de las que si lo hacen).


# 4. MEDIDAS DE CENTRO --------------------------------------------
# >> 

# na.rm = TRUE le dice a R: "calcula sin los NA".
# Si lo sacas, R responde NA. Pruebalo para que lo veas.

# VERSION TIDYVERSE
datos %>%
  summarise(
    media   = mean(ideologia, na.rm = TRUE),
    mediana = median(ideologia, na.rm = TRUE)
  )

# VERSION R BASE
mean(datos$ideologia, na.rm = TRUE)
median(datos$ideologia, na.rm = TRUE)

# MODA: el valor que mas se repite. Se lee en la tabla de
# frecuencias: es el valor con el n mas grande.

# VERSION TIDYVERSE
datos %>%
  count(ideologia)

# VERSION R BASE
table(datos$ideologia)

# >> Media = 5,51. Mediana = 5. Moda = 5 (464 personas, el 42%
# >> de las 1.096 respuestas validas).
# >> Comparar con el 1,72 de la seccion 2: recodificar cambio
# >> completamente la conclusion.
# >> Media y mediana son parecidas: la distribucion es mas o
# >> menos simetrica. La media queda un poco por encima de la
# >> mediana porque hay mas personas en el 10 (111) que en el
# >> 1 (73): el extremo derecho tira un poco la media.
# >> Dato curioso para comentar: el punto medio de una escala de
# >> 1 a 10 es 5,5, no 5. Mucha gente elige el 5 porque lo
# >> siente como "el centro".


# 5. MEDIDAS DE VARIABILIDAD --------------------------------------
# >> 

# VERSION TIDYVERSE
datos %>%
  summarise(
    minimo        = min(ideologia, na.rm = TRUE),
    maximo        = max(ideologia, na.rm = TRUE),
    rango         = max(ideologia, na.rm = TRUE) - min(ideologia, na.rm = TRUE),
    varianza      = var(ideologia, na.rm = TRUE),
    desv_estandar = sd(ideologia, na.rm = TRUE)
  )

# VERSION R BASE
max(datos$ideologia, na.rm = TRUE) - min(datos$ideologia, na.rm = TRUE)
var(datos$ideologia, na.rm = TRUE)
sd(datos$ideologia, na.rm = TRUE)

# >> Rango = 9 (de 1 a 10). Basta una persona en cada extremo
# >> para que el rango sea el maximo posible: dice poco.
# >> Varianza = 5,16, pero esta en "puntos de la escala al
# >> cuadrado": no se interpreta directamente.
# >> DE = 2,27: en promedio, las respuestas se alejan unos 2,3
# >> puntos de la media (5,51). Es la "distancia tipica" a la
# >> media, en las mismas unidades de la escala.


# 6. GRAFICO: HISTOGRAMA CON MEDIA Y MEDIANA ----------------------
# >> 

# Linea azul = media. Linea roja = mediana.

# VERSION TIDYVERSE
ggplot(datos, aes(x = ideologia)) +
  geom_histogram(binwidth = 1) +
  geom_vline(xintercept = mean(datos$ideologia, na.rm = TRUE), color = "blue") +
  geom_vline(xintercept = median(datos$ideologia, na.rm = TRUE), color = "red")

# R avisa "Removed 411 rows...". Es un AVISO, no un error:
# son los 411 NA que no se pueden graficar.

# VERSION R BASE
hist(datos$ideologia, breaks = seq(0.5, 10.5, by = 1))
abline(v = mean(datos$ideologia, na.rm = TRUE), col = "blue")
abline(v = median(datos$ideologia, na.rm = TRUE), col = "red")

# >> Que mirar en el grafico:
# >> - Un peak enorme en el 5: es la moda.
# >> - Colas hacia ambos lados, con dos peaks chicos en los
# >>   extremos (73 personas en el 1 y 111 en el 10).
# >> - Media y mediana casi juntas: forma mas o menos simetrica.
# >> - La DE de 2,27 se "ve": hay harta gente lejos del centro,
# >>   sobre todo en los extremos. Esos extremos son los que
# >>   inflan la DE.


# 7. COMPARAR LA DISPERSION: POSICION SOCIAL SUBJETIVA ------------
# >> 

# Variable: educacion_104_a
# "En nuestra sociedad hay grupos que tienden a ubicarse en los
# niveles mas altos y grupos que tienden a ubicarse en los
# niveles mas bajos. Donde se ubicaria usted?"
# 1 = Nivel mas bajo ... 10 = Nivel mas alto
# -8 = No sabe
# -9 = No contesta
#
# Es la MISMA receta: recodificar, calcular y graficar.

# VERSION TIDYVERSE
datos <- datos %>%
  mutate(posicion = ifelse(educacion_104_a %in% c(-8, -9), NA, educacion_104_a))

datos %>%
  summarise(
    media         = mean(posicion, na.rm = TRUE),
    mediana       = median(posicion, na.rm = TRUE),
    desv_estandar = sd(posicion, na.rm = TRUE)
  )

ggplot(datos, aes(x = posicion)) +
  geom_histogram(binwidth = 1)

# VERSION R BASE
datos$posicion <- ifelse(datos$educacion_104_a %in% c(-8, -9), NA, datos$educacion_104_a)

mean(datos$posicion, na.rm = TRUE)
median(datos$posicion, na.rm = TRUE)
sd(datos$posicion, na.rm = TRUE)

hist(datos$posicion, breaks = seq(0.5, 10.5, by = 1))

# >> Posicion social: media 4,80, mediana 5, DE 1,71
# >> (1.464 respuestas validas; solo 43 NA).
# >> Ideologia:       media 5,51, mediana 5, DE 2,27.
# >>
# >> Las dos escalas van de 1 a 10 y tienen la misma mediana,
# >> pero la DE de ideologia es mas grande: sus respuestas estan
# >> mas dispersas. En el histograma de posicion social casi no
# >> hay gente en los extremos (solo 29 personas se ubican en
# >> el 9 o el 10); en ideologia, 184 personas estan en el 1 o
# >> en el 10. Mismo centro, distinta dispersion: es la idea de
# >> la pregunta D3 de la Prueba 2.
# >>
# >> La media de posicion social (4,80) queda un poco bajo la
# >> mediana: pocas personas se ubican arriba de la escala.
# >>
# >> Ojo con los NA: ideologia tiene 411 y posicion social 43.
# >> Mucha mas gente prefiere no ubicarse en el eje
# >> izquierda-derecha que en la escala social. Es un dato
# >> politico en si mismo.


# 8. SOLO SECCION 3: ADELANTO DE CUARTILES Y BOXPLOT --------------
# >> (solo S3, el martes 24/11)
# >> Objetivo: que lo corran una vez en el computador antes del
# >> viernes, que es sin laboratorio. No hace falta interpretar
# >> a fondo: eso se hace el viernes.

# VERSION TIDYVERSE
ggplot(datos, aes(y = posicion)) +
  geom_boxplot()

# VERSION R BASE
summary(datos$posicion)
boxplot(datos$posicion)

# >> summary() entrega minimo, Q1 (4), mediana (5), media,
# >> Q3 (6) y maximo. La caja va de 4 a 6: ahi esta el 50%
# >> central. El punto suelto de arriba (el 10) es un valor
# >> atipico: el viernes vemos como se calcula.


# 9. PREGUNTAS PARA INTERPRETAR -----------------------------------
# >> (ir haciendolas a medida que avanzan o darles algunos minutos para que las hagan solos)

# 1. Por que la media de iden_pol_2 sin recodificar dio 1,72?
# >> Porque R promedio los -8 y -9 como si fueran posiciones en
# >> la escala. No son numeros: son codigos de no respuesta.

# 2. Cuantas personas tienen una respuesta valida en ideologia?
#    De que total?
# >> 1.096 de 1.507. Las otras 411 no saben o no contestan.

# 3. La media, la mediana y la moda de ideologia se parecen?
#    Que dice eso de la forma de la distribucion?
# >> Si (5,51; 5; 5). Forma mas o menos simetrica, con la media
# >> un poco a la derecha por los 111 que eligieron el 10.

# 4. Que significa una DE de 2,27 en esta escala?
# >> Que la distancia tipica entre una respuesta y la media es
# >> de unos 2,3 puntos de la escala izquierda-derecha.

# 5. Que variable tiene mas dispersion: ideologia o posicion
#    social? Como se ve eso en los histogramas?
# >> Ideologia (DE 2,27 contra 1,71). En su histograma hay mucha
# >> mas gente en los extremos 1 y 10.

# 6. Por que ideologia tiene muchos mas NA que posicion social?
#    Puede eso afectar lo que concluimos?
# >> Respuesta abierta. Mucha gente no se identifica con el eje
# >> izquierda-derecha. Si quienes no responden son distintos
# >> de quienes si responden, la media de ideologia describe
# >> solo a quienes se ubicaron (no respuesta como sesgo).


# FIN DEL LABORATORIO 2
