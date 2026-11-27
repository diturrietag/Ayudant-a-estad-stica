# ============================================================
# LABORATORIO 3: MEDIDAS DE POSICION
#                CUARTILES, RIC, VALORES ATIPICOS Y BOXPLOT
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
# >> CUANDO: viernes 27/11, las tres secciones.
# >> S1 y S2 en laboratorio. S3 en sala SIN computadores.
# >> TIEMPO: 80 min = 75 de trabajo + 5 de asistencia al final.
# >>
# >> Idea de la clase: los cuartiles parten la distribucion en
# >> cuatro partes con el mismo numero de personas. El RIC es la
# >> dispersion del 50% central y, igual que la mediana, es
# >> resistente a los valores extremos. El boxplot es el dibujo
# >> de los cuartiles. Esto ya se vio a mano el 06/11: hoy es
# >> hacerlo en R e interpretarlo.
# >>
# >> SECCION 3 (sin computadores): proyectar el script y correrlo
# >> en vivo. Que los estudiantes copien el codigo A MANO en sus
# >> apuntes (es lo unico que podran usar en el problem set del
# >> martes 01/12) e interpreten en voz alta. Los ultimos 20
# >> minutos: preguntas 2, 3 y 6 del Laboratorio 4 (ensayo),
# >> proyectando los resultados que estan en la version
# >> ayudantes de ese laboratorio.
# >>
# >> Nota tecnica: R calcula los cuartiles con un metodo que
# >> interpola y puede diferir un poco del metodo a mano de la
# >> clase. Con estas variables da lo mismo, pero si alguien lo
# >> pregunta: ambos son correctos, son convenciones distintas.
# >> ==========================================================


# 1. CARGAR R Y LA BASE ------------------------------------------
# >> Es la misma receta del Laboratorio 2.

library(tidyverse)
library(haven)

datos <- readRDS("base_94.Rds")

# Saca las etiquetas del formato SPSS y deja todo como numeros.
datos <- zap_labels(datos)


# 2. CUARTILES DE LA EDAD -----------------------------------------


# Variable: edad (edad exacta, en anos)
# Esta variable no tiene codigos de no respuesta: igual hay que
# revisarlo, por ejemplo mirando el minimo y el maximo.

# VERSION TIDYVERSE
datos %>%
  summarise(
    minimo  = min(edad),
    q1      = quantile(edad, 0.25),
    mediana = median(edad),
    q3      = quantile(edad, 0.75),
    maximo  = max(edad),
    ric     = IQR(edad)
  )

# VERSION R BASE
quantile(datos$edad)
IQR(datos$edad)

# Atajo: summary() entrega minimo, Q1, mediana, media, Q3 y
# maximo de una sola vez.
summary(datos$edad)

# >> Minimo 18, Q1 35, mediana 50, Q3 64, maximo 89. RIC = 29.
# >> Como se lee:
# >> - El 25% de las personas encuestadas tiene 35 anos o menos.
# >> - La mitad tiene 50 anos o menos.
# >> - El 75% tiene 64 anos o menos (o sea, un 25% tiene mas).
# >> - El 50% central tiene entre 35 y 64 anos: RIC = 64 - 35 = 29.
# >>
# >> Comparar RIC con rango: rango = 89 - 18 = 71. El rango
# >> depende de las dos personas mas extremas; el RIC no.
# >>
# >> Para conectar con la Clase 3: el minimo es 18 porque la CEP
# >> solo encuesta a mayores de edad. Es una decision del marco
# >> muestral, no un dato sobre Chile.


# 3. BOXPLOT DE LA EDAD -------------------------------------------


# VERSION TIDYVERSE
ggplot(datos, aes(y = edad)) +
  geom_boxplot()

# VERSION R BASE
boxplot(datos$edad)

# >> Como se lee el boxplot:
# >> - La caja va de Q1 (35) a Q3 (64): ahi esta el 50% central.
# >> - La linea dentro de la caja es la mediana (50).
# >> - Los bigotes llegan hasta el valor mas lejano que NO es
# >>   atipico (aqui, el minimo 18 y el maximo 89).
# >> - No hay puntos sueltos: no hay edades atipicas.
# >>
# >> La mediana esta casi al medio de la caja (15 anos hasta Q1,
# >> 14 hasta Q3): distribucion bastante simetrica. Coincide con
# >> que la media (49,7) y la mediana (50) son casi iguales.


# 4. VALORES ATIPICOS: PERSONAS QUE VIVEN EN EL HOGAR ------------
# >> 

# Variable: info_hogar_1
# "Cuantas personas viven permanentemente en este hogar?"
# (numero de personas; no tiene codigos de no respuesta)

# Paso 1: cuartiles y RIC.

# VERSION TIDYVERSE
datos %>%
  summarise(
    q1      = quantile(info_hogar_1, 0.25),
    mediana = median(info_hogar_1),
    q3      = quantile(info_hogar_1, 0.75),
    ric     = IQR(info_hogar_1)
  )

# VERSION R BASE
quantile(datos$info_hogar_1)
IQR(datos$info_hogar_1)

# Paso 2: los limites para detectar atipicos (a mano, con la
# calculadora o en R):
#   limite inferior = Q1 - 1,5 x RIC
#   limite superior = Q3 + 1,5 x RIC
# Todo lo que queda fuera de esos limites es un valor atipico.

2 - 1.5 * 2
4 + 1.5 * 2

# Paso 3: cuantos hogares quedan sobre el limite superior?

# VERSION TIDYVERSE
datos %>%
  filter(info_hogar_1 > 7) %>%
  count(info_hogar_1)

# VERSION R BASE
sum(datos$info_hogar_1 > 7)
table(datos$info_hogar_1)

# Paso 4: el boxplot.

# VERSION TIDYVERSE
ggplot(datos, aes(y = info_hogar_1)) +
  geom_boxplot()

# VERSION R BASE
boxplot(datos$info_hogar_1)

# >> Q1 = 2, mediana = 3, Q3 = 4, RIC = 2.
# >> La mitad de los hogares tiene entre 2 y 4 personas.
# >>
# >> Limites: 2 - 1,5 x 2 = -1 y 4 + 1,5 x 2 = 7.
# >> Ningun hogar tiene menos de -1 personas, asi que no hay
# >> atipicos abajo. Arriba, todo hogar con MAS de 7 personas es
# >> atipico: son 17 hogares (8 de 8 personas, 2 de 9, 3 de 10
# >> y 4 de 12). Son los puntos sueltos del boxplot.
# >>
# >> Atipico no significa error: un hogar de 12 personas existe.
# >> Significa que esta muy lejos del resto.
# >>
# >> Para mostrar la resistencia del RIC: el rango es 12 - 1 = 11,
# >> y lo arma un solo hogar de 12 personas. El RIC (2) no cambia
# >> aunque ese hogar tuviera 30 personas. Es la misma idea de la
# >> mediana resistente que vieron en la Prueba 2.
# >>
# >> Si alguien pregunta por la media (2,89) y la mediana (3):
# >> aqui casi no se separan, porque la variable tiene pocos
# >> valores posibles y el 94% de los hogares tiene de 1 a 5
# >> personas. La cola derecha se ve mejor en el boxplot (los
# >> puntos sueltos arriba) que comparando media y mediana.


# 5. SI SOBRA TIEMPO: BOXPLOT POR GRUPOS --------------------------
# >> Se pone una caja al lado de otra.
# >> Variables: posicion social subjetiva por anos de estudio.

# posicion: educacion_104_a, escala de 1 (nivel mas bajo) a
#           10 (nivel mas alto). -8 = No sabe, -9 = No contesta
# escolaridad: esc_2, anos de estudio aprobados.
#           1 = 0-3, 2 = 4-8, 3 = 9-12, 4 = 13 o mas.
#           -8 = No sabe, -9 = No contesta

# VERSION TIDYVERSE
datos <- datos %>%
  mutate(
    posicion    = ifelse(educacion_104_a %in% c(-8, -9), NA, educacion_104_a),
    escolaridad = ifelse(esc_2 %in% c(-8, -9), NA, esc_2)
  )

datos %>%
  filter(!is.na(escolaridad)) %>%
  ggplot(aes(x = factor(escolaridad), y = posicion)) +
  geom_boxplot()

# VERSION R BASE
datos$posicion    <- ifelse(datos$educacion_104_a %in% c(-8, -9), NA, datos$educacion_104_a)
datos$escolaridad <- ifelse(datos$esc_2 %in% c(-8, -9), NA, datos$esc_2)

boxplot(posicion ~ escolaridad, data = datos)

# >> En el eje x: 1 = 0-3 anos, 2 = 4-8, 3 = 9-12, 4 = 13 o mas.
# >> Medianas: 3, 4, 5 y 5. Cajas (Q1 a Q3): 1-5, 3-5, 4-6, 5-6.
# >> A mas anos de estudio, las personas se ubican mas arriba en
# >> la escala social. El grupo de 0-3 anos tiene la caja mas
# >> ancha, pero son menos de 50 personas: ojo con sacar
# >> conclusiones de grupos chicos.
# >> En el grupo de 13 o mas anos la caja es angosta (5 a 6) y la
# >> mediana coincide con Q1: por eso la linea queda en el borde
# >> de abajo de la caja. Con una caja tan angosta, los limites
# >> de atipicos quedan cerca y aparecen puntos sueltos arriba y
# >> abajo. Es un buen ejemplo de que "atipico" depende del RIC
# >> del grupo.
# >> R avisa "Removed 34 rows...": son las personas sin dato en
# >> posicion social. Es un aviso, no un error.
# >> Es una descripcion, no una explicacion causal: por ejemplo,
# >> las personas mayores tienden a tener menos anos de estudio
# >> (variable omitida, Clase 3).


# 6. PREGUNTAS PARA INTERPRETAR -----------------------------------

# 1. Que significa que el Q1 de la edad sea 35?
# >> Que el 25% de las personas encuestadas tiene 35 anos o menos.

# 2. Que mide el RIC de la edad (29) y en que se diferencia
#    del rango (71)?
# >> El RIC es la amplitud del 50% central (de 35 a 64 anos).
# >> El rango usa solo los dos valores mas extremos.

# 3. Como se ve en el boxplot que la edad es simetrica?
# >> La mediana queda casi al centro de la caja y los bigotes
# >> son de largo parecido.

# 4. Desde cuantas personas un hogar es atipico? Cuantos son?
# >> Desde 8 personas (mas que el limite de 7). Son 17 hogares.

# 5. Un hogar atipico es un error de la encuesta?
# >> No. Es un valor posible, pero muy lejano del resto.

# 6. Si un hogar de 12 personas pasara a tener 20, que cambia
#    mas: el rango o el RIC? Por que?
# >> Cambia el rango (de 11 a 19). El RIC sigue en 2: solo
# >> depende del 50% central, por eso es resistente.


# FIN DEL LABORATORIO 3
