# ============================================================
# LABORATORIO 4: ENSAYO DEL PROBLEM SET
# PAUTA PARA AYUDANTES (NO SE SUBE)
# ESTADISTICA (CSS2241)
# DEPARTAMENTO POLITICA Y GOBIERNO, UAH
# PROF. NEREA C. PALMA
# Base CEP 94 (base_94.Rds), mayo 2025, n = 1.507
# ============================================================

# >> ==========================================================
# >> CUANDO: S1 y S2 lunes 30/11 (lab). La S3 no hace este
# >> laboratorio en computador: el viernes 27/11 trabaja las
# >> preguntas 2, 3 y 6 en papel, con los resultados de esta
# >> pauta proyectados.
# >>
# >> COMO SE USA LA CLASE (80 min):
# >> - 60 min de ensayo en condiciones reales: sin internet,
# >>   solo apuntes a mano. Ustedes solo ayudan con errores de R.
# >> - 15 min de revision con esta pauta, proyectando el codigo.
# >> - 5 min de asistencia.
# >>
# >> El ensayo no lleva nota. La pauta con puntajes sirve para
# >> que vean como se corrige el problem set: puntaje completo
# >> solo con interpretacion, no basta con el numero.
# >>
# >> La trampa del ensayo es el codigo 6 ("No conoce"). Quien no
# >> lo saca obtiene medias de 3,31 (Kast) y 4,17 (Ossandon), y
# >> todo lo que sigue sale mal. Es el mismo error de la media
# >> 1,72 del Laboratorio 2: el computador siempre contesta.
# >> Si alguien cae, no lo corrijan durante el ensayo: se ve
# >> en la revision.
# >> ==========================================================


library(tidyverse)
library(haven)

datos <- readRDS("base_94.Rds")
datos <- zap_labels(datos)


# PREGUNTA 1 (6 puntos) ----------------------------------------

# a) Tablas de frecuencias (1 punto)

# VERSION TIDYVERSE
datos %>% count(eval_act_pol_1_dv)
datos %>% count(eval_act_pol_1_fa)

# VERSION R BASE
table(datos$eval_act_pol_1_dv)
table(datos$eval_act_pol_1_fa)

# b) Codigos que no son evaluacion (1 punto)
# >> -8 (No sabe), -9 (No contesta) y 6 (No conoce a la persona).

# c) Recodificar (2 puntos: 1 por variable)

# VERSION TIDYVERSE
datos <- datos %>%
  mutate(
    kast     = ifelse(eval_act_pol_1_dv %in% c(-8, -9, 6), NA, eval_act_pol_1_dv),
    ossandon = ifelse(eval_act_pol_1_fa %in% c(-8, -9, 6), NA, eval_act_pol_1_fa)
  )

# VERSION R BASE
datos$kast     <- ifelse(datos$eval_act_pol_1_dv %in% c(-8, -9, 6), NA, datos$eval_act_pol_1_dv)
datos$ossandon <- ifelse(datos$eval_act_pol_1_fa %in% c(-8, -9, 6), NA, datos$eval_act_pol_1_fa)

# Revision:
table(datos$kast, useNA = "ifany")
table(datos$ossandon, useNA = "ifany")


# d) Por que el 6 tambien pasa a NA (2 puntos)
# >> Porque "No conoce" no es una opinion sobre la persona: no
# >> es un punto mas de la escala que va de muy negativa (1) a
# >> muy positiva (5). Si se deja, R lo promedia como si fuera
# >> una evaluacion "mas que muy positiva" y la media sube
# >> artificialmente.
# >> 1 punto por decir que no es una evaluacion; 1 punto por
# >> explicar que distorsiona los calculos.
# >>
# >> Datos de referencia: Kast queda con 1.209 respuestas
# >> validas (218 no lo conocen y 80 no saben o no contestan).
# >> Ossandon queda con 820 (608 no lo conocen, 79 NS/NC).


# PREGUNTA 2 (5 puntos) ----------------------------------------

# VERSION TIDYVERSE
datos %>%
  summarise(
    media_kast       = mean(kast, na.rm = TRUE),
    mediana_kast     = median(kast, na.rm = TRUE),
    media_ossandon   = mean(ossandon, na.rm = TRUE),
    mediana_ossandon = median(ossandon, na.rm = TRUE)
  )

datos %>% count(kast)
datos %>% count(ossandon)

# VERSION R BASE
mean(datos$kast, na.rm = TRUE)
median(datos$kast, na.rm = TRUE)
table(datos$kast)

mean(datos$ossandon, na.rm = TRUE)
median(datos$ossandon, na.rm = TRUE)
table(datos$ossandon)

# >> Kast:     media 2,82; mediana 3; moda 4 (341 personas).
# >> Ossandon: media 2,81; mediana 3; moda 3 (377 personas).
# >> (3 puntos: 0,5 por cada medida correcta.)
# >>
# >> Interpretacion (2 puntos):
# >> - Las medias son practicamente iguales y quedan un poco bajo
# >>   el 3 ("ni negativa ni positiva"): en promedio, la
# >>   evaluacion de ambos es levemente negativa.
# >> - La mediana es 3 en los dos: la persona del medio no tiene
# >>   una opinion ni negativa ni positiva.
# >> - La moda los distingue: para Ossandon la respuesta mas
# >>   comun es la neutral (3); para Kast es "Positiva" (4), aun
# >>   cuando su media esta bajo 3. Eso pasa porque Kast tambien
# >>   tiene muchas respuestas en 1 y 2: las tres medidas de
# >>   centro no cuentan la misma historia.


# PREGUNTA 3 (5 puntos) ----------------------------------------

# VERSION TIDYVERSE
datos %>%
  summarise(
    rango_kast     = max(kast, na.rm = TRUE) - min(kast, na.rm = TRUE),
    de_kast        = sd(kast, na.rm = TRUE),
    rango_ossandon = max(ossandon, na.rm = TRUE) - min(ossandon, na.rm = TRUE),
    de_ossandon    = sd(ossandon, na.rm = TRUE)
  )

# VERSION R BASE
max(datos$kast, na.rm = TRUE) - min(datos$kast, na.rm = TRUE)
sd(datos$kast, na.rm = TRUE)
max(datos$ossandon, na.rm = TRUE) - min(datos$ossandon, na.rm = TRUE)
sd(datos$ossandon, na.rm = TRUE)

# >> a) Rango = 4 en ambos (de 1 a 5). DE Kast = 1,15;
# >>    DE Ossandon = 0,85. (2 puntos)
# >> b) La evaluacion de Kast es mas dispersa (DE mas grande).
# >>    El rango no sirve para distinguirlas: es 4 en las dos.
# >>    (1 punto)
# >> c) Las evaluaciones de Kast se alejan, en promedio, mas o
# >>    menos 1,15 puntos de su media (2,82). Es decir, las
# >>    opiniones sobre Kast estan mas repartidas a lo largo de
# >>    la escala. (2 puntos: 1 por "distancia tipica a la
# >>    media", 1 por decirlo en el contexto de la escala.)


# PREGUNTA 4 (5 puntos) ----------------------------------------

# VERSION TIDYVERSE
datos %>%
  summarise(
    q1_kast      = quantile(kast, 0.25, na.rm = TRUE),
    q3_kast      = quantile(kast, 0.75, na.rm = TRUE),
    ric_kast     = IQR(kast, na.rm = TRUE),
    q1_ossandon  = quantile(ossandon, 0.25, na.rm = TRUE),
    q3_ossandon  = quantile(ossandon, 0.75, na.rm = TRUE),
    ric_ossandon = IQR(ossandon, na.rm = TRUE)
  )

# VERSION R BASE
quantile(datos$kast, na.rm = TRUE)
IQR(datos$kast, na.rm = TRUE)
quantile(datos$ossandon, na.rm = TRUE)
IQR(datos$ossandon, na.rm = TRUE)

# >> a) Kast: Q1 = 2, mediana = 3, Q3 = 4, RIC = 2.
# >>    Ossandon: Q1 = 2, mediana = 3, Q3 = 3, RIC = 1.
# >>    (2 puntos)
# >> b) Kast: el 50% central de las evaluaciones va de
# >>    "Negativa" (2) a "Positiva" (4): cruza de un lado al
# >>    otro de la escala. Ossandon: el 50% central va de
# >>    "Negativa" (2) a "Ni negativa ni positiva" (3): mucho mas
# >>    concentrado. (3 puntos: 1,5 por cada interpretacion
# >>    con las categorias de la escala, no solo con numeros.)
# >>
# >> Ojo: si alguien olvida na.rm = TRUE, quantile() da error.
# >> Es un error de R: ahi si pueden ayudar.


# PREGUNTA 5 (4 puntos) ----------------------------------------

# a) Histogramas

# VERSION TIDYVERSE
ggplot(datos, aes(x = kast)) +
  geom_histogram(binwidth = 1)

ggplot(datos, aes(x = ossandon)) +
  geom_histogram(binwidth = 1)

# VERSION R BASE
hist(datos$kast, breaks = seq(0.5, 5.5, by = 1))
hist(datos$ossandon, breaks = seq(0.5, 5.5, by = 1))

# b) Boxplots

# VERSION TIDYVERSE
ggplot(datos, aes(y = kast)) +
  geom_boxplot()

ggplot(datos, aes(y = ossandon)) +
  geom_boxplot()

# VERSION R BASE (las dos cajas en el mismo grafico)
boxplot(datos$kast, datos$ossandon, names = c("Kast", "Ossandon"))

# >> a) y b): 1 punto por los histogramas, 1 por los boxplots.
# >>
# >> c) (2 puntos)
# >> - Kast: las respuestas estan repartidas entre 1 y 4 (entre
# >>   193 y 341 personas en cada categoria) y caen fuerte en el
# >>   5. No hay un peak claro: las opiniones estan divididas.
# >> - Ossandon: un peak claro en el 3 (46% de sus respuestas
# >>   validas) y pocas respuestas en los extremos.
# >> - En el boxplot, la caja de Kast (2 a 4) es el doble de
# >>   ancha que la de Ossandon (2 a 3). En Ossandon la mediana
# >>   coincide con Q3, por eso la linea queda en el borde de
# >>   arriba de la caja.
# >> - Atipicos: Kast no tiene. En Ossandon el 5 ("Muy positiva",
# >>   17 personas) es atipico: limite superior = 3 + 1,5 x 1 =
# >>   4,5. Aparece como un punto suelto.


# PREGUNTA 6 (5 puntos) ----------------------------------------

# >> Respuesta esperada: el titular es correcto solo a medias.
# >> - Es cierto que tienen la misma media (2,82 y 2,81) y la
# >>   misma mediana (3).
# >> - Pero la evaluacion de Kast esta mucho mas dividida: DE
# >>   1,15 contra 0,85 y RIC 2 contra 1. A Kast lo evaluan
# >>   negativamente el 40% y positivamente el 33% de quienes lo
# >>   evaluan; a Ossandon casi la mitad lo evalua de forma
# >>   neutral. Se ve en los histogramas y en el ancho de las
# >>   cajas.
# >> - Ademas, las medias no son de las mismas personas: Kast
# >>   tiene 1.209 evaluaciones validas y Ossandon 820, porque
# >>   608 personas no conocen a Ossandon (contra 218 en el caso
# >>   de Kast).
# >>
# >> Puntaje:
# >> 1 punto: toma posicion (de acuerdo solo en parte, o en
# >>          desacuerdo) y la justifica.
# >> 2 puntos: usa al menos dos medidas correctamente (una de
# >>          centro y una de dispersion o posicion).
# >> 1 punto: usa un grafico para mostrar la diferencia.
# >> 1 punto: menciona que el numero de personas que evalua a
# >>          cada uno es distinto (por los "No conoce").
# >>
# >> Para conectar con la clase: es la misma idea de la pregunta
# >> D3 de la Prueba 2. Mismo centro no es misma distribucion:
# >> siempre hay que mirar tambien la dispersion.


# FIN DE LA PAUTA
