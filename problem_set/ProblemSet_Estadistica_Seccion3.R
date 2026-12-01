# ============================================================
# PROBLEM SET
# ESTADISTICA (CSS2241), SECCION 3
# DEPARTAMENTO DE POLITICA Y GOBIERNO, UAH
# PROF. NEREA C. PALMA
# Base CEP 94 (base_94.Rds), mayo 2025, n = 1.507
# ============================================================
#
# Nombre completo:
#
# INSTRUCCIONES
# 1. Guarda este archivo como PS_Apellido_Nombre.R en la misma
#    carpeta donde esta base_94.Rds.
# 2. Ve a Session > Set Working Directory > To Source File
#    Location.
# 3. Corre el BLOQUE INICIAL (Ctrl + Enter; en Mac, Cmd + Enter).
# 4. En cada pregunta escribe tu codigo debajo de "Codigo:" y tu
#    respuesta debajo de "Respuesta:", como comentario (cada
#    linea de la respuesta empieza con #).
# 5. Puedes usar tidyverse o R base.
# 6. Es individual. No puedes usar IA, buscadores, mensajeria
#    ni ningun recurso en linea. Solo apuntes escritos a mano.
# 7. Los ayudantes solo pueden ayudarte con errores de R.
# 8. Puntaje total: 30 puntos. Para tener puntaje completo
#    tienes que interpretar los resultados: el numero solo
#    no basta.
# 9. ENTREGA: al terminar, guarda el archivo y envialo al
#    correo de tu ayudante (lo va a escribir en la pizarra).
#    El correo se usa solo para enviar el script al final.
#
# ============================================================
# BLOQUE INICIAL (correlo antes de empezar)
# ============================================================

library(tidyverse)
library(haven)

datos <- readRDS("base_94.Rds")
datos <- zap_labels(datos)


# PREGUNTA 1 (6 puntos) --------------------------------------
# Antes de calcular: mirar los codigos
#
# VARIABLES DE ESTA PREGUNTA
# eval_act_pol_1_el: Evaluacion de Camila Vallejo
# eval_act_pol_1_gq: Evaluacion de Paulina Vodanovic
#   Pregunta: "Ahora le voy a leer una lista de personas de
#   figuracion publica. Si ha oido hablar de estas personas, que
#   termino describe mejor su opinion sobre cada persona?"
#   Valores (los mismos para las dos variables):
#     1 = Muy negativa
#     2 = Negativa
#     3 = Ni negativa ni positiva
#     4 = Positiva
#     5 = Muy positiva
#     6 = No conoce a la persona
#    -8 = No sabe
#    -9 = No contesta
#
# a) Haz una tabla de frecuencias de eval_act_pol_1_el (Vallejo)
# y otra de eval_act_pol_1_gq (Vodanovic). (1 punto)
# b) Segun los valores de las variables, que codigos NO
# corresponden a una evaluacion de la persona? (1 punto)
# c) Crea dos variables nuevas, vallejo y vodanovic, en las que
# esos codigos queden como NA. Revisa con una tabla que quedaron
# bien. (2 puntos)
# d) El codigo 6 no es "No sabe" ni "No contesta". Por que
# tambien tiene que pasar a NA? (1 punto)
# e) Cuantas respuestas validas quedan en cada variable? A que
# se debe la diferencia? (1 punto)

# a)
# Codigo:


# Respuesta:
#
#

# b)
# Codigo:


# Respuesta:
#
#

# c)
# Codigo:


# Respuesta:
#
#

# d)
# Codigo:


# Respuesta:
#
#

# e)
# Codigo:


# Respuesta:
#
#


# PREGUNTA 2 (4 puntos) --------------------------------------
# Variable nominal: que medida corresponde
#
# VARIABLE DE ESTA PREGUNTA
# elec_pres_145_a
#   Pregunta: "Me gustaria ahora que mencionara cual es el
#   atributo que usted considera que es el mas importante para una
#   o un presidente."
#   Valores:
#     1 = Honestidad y confiabilidad
#     2 = Liderazgo
#     3 = Preparacion para ser presidente
#     4 = Capacidad para armar buenos equipos
#     5 = Capacidad de tomar decisiones dificiles
#     6 = Firmeza para enfrentar presiones
#     7 = Objetivos claros
#     8 = Sensatez, sentido comun
#     9 = Preocupacion por los problemas reales del pais
#    10 = Simpatia
#    11 = Preocupacion por los problemas de personas como uno
#    12 = Rectitud y principios morales
#    13 = Capacidad de generar dialogo y lograr acuerdos
#    -8 = No sabe
#    -9 = No contesta
#
# a) Haz una tabla de frecuencias de elec_pres_145_a. (1 punto)
# b) Cual es la moda? Interpretala. (1 punto)
# c) Un companero corrio mean(datos$elec_pres_145_a) y obtuvo
# 4,82. Que significa ese numero? Justifica tu respuesta
# usando el nivel de medicion de la variable. (2 puntos)

# a)
# Codigo:


# Respuesta:
#
#

# b)
# Codigo:


# Respuesta:
#
#

# c)
# Codigo:


# Respuesta:
#
#


# PREGUNTA 3 (5 puntos) --------------------------------------
# Medidas de centro
#
# Recuerda: vallejo y vodanovic van de 1 a 5:
#   1 = Muy negativa, 2 = Negativa, 3 = Ni negativa ni positiva,
#   4 = Positiva, 5 = Muy positiva
#
# a) Calcula la media, la mediana y la moda de vallejo y de
# vodanovic. (3 puntos)
# b) Interpreta: que dicen las tres medidas sobre como se evalua
# a cada uno? (2 puntos)

# a)
# Codigo:


# Respuesta:
#
#

# b)
# Codigo:


# Respuesta:
#
#


# PREGUNTA 4 (5 puntos) --------------------------------------
# Variabilidad
#
# Recuerda: vallejo y vodanovic van de 1 a 5:
#   1 = Muy negativa, 2 = Negativa, 3 = Ni negativa ni positiva,
#   4 = Positiva, 5 = Muy positiva
#
# a) Calcula el rango, la varianza y la desviacion estandar de
# vallejo y de vodanovic. (2 puntos)
# b) Cual de las dos evaluaciones es mas dispersa? Sirve el
# rango para responder esta pregunta? (1 punto)
# c) Interpreta la desviacion estandar de vallejo en el contexto
# de la escala. Por que no se interpreta directamente la
# varianza? (2 puntos)

# a)
# Codigo:


# Respuesta:
#
#

# b)
# Codigo:


# Respuesta:
#
#

# c)
# Codigo:


# Respuesta:
#
#


# PREGUNTA 5 (5 puntos) --------------------------------------
# Forma de la distribucion
#
# Trabaja con trabajo_20_b: importancia que la persona le da a
# tener altos ingresos en un trabajo.
#
# VARIABLE DE ESTA PREGUNTA
# trabajo_20_b
#   Pregunta: "Ahora por favor digame cuan importante es para
#   usted cada uno de los siguientes aspectos de un trabajo. Cuan
#   importante es...? Altos ingresos"
#   Valores:
#     1 = Muy importante
#     2 = Importante
#     3 = Ni importante ni sin importancia
#     4 = No importante
#     5 = Nada importante
#    -8 = No sabe
#
# a) Haz una tabla de frecuencias. Hay algun codigo que tengas
# que recodificar? Si lo hay, crea una variable nueva,
# altos_ingresos, con esos codigos como NA, y usala en el resto
# de la pregunta. (1 punto)
# b) Calcula la media y la mediana. (1 punto)
# c) Haz un histograma. (1 punto)
# d) La distribucion es simetrica o asimetrica? Si es
# asimetrica, hacia que lado? Justifica con el grafico y con la
# relacion entre la media y la mediana. (1 punto)
# e) Que medida de centro representa mejor a una persona (o a un
# hogar) tipico? Por que? (1 punto)

# a)
# Codigo:


# Respuesta:
#
#

# b)
# Codigo:


# Respuesta:
#
#

# c)
# Codigo:


# Respuesta:
#
#

# d)
# Codigo:


# Respuesta:
#
#

# e)
# Codigo:


# Respuesta:
#
#


# PREGUNTA 6 (5 puntos) --------------------------------------
# Sintesis
#
# Recuerda: vallejo y vodanovic van de 1 a 5:
#   1 = Muy negativa, 2 = Negativa, 3 = Ni negativa ni positiva,
#   4 = Positiva, 5 = Muy positiva
#
# Un medio publica este titular: "Paulina Vodanovic esta mejor
# evaluada que Camila Vallejo". Para escribirlo, el medio solo
# miro la media de cada uno.
#
# Estas de acuerdo con el titular? Responde en un parrafo,
# usando al menos una medida de centro, una medida de dispersion
# y la distribucion de las respuestas (tabla de frecuencias o
# grafico). (5 puntos)

# Codigo (si lo necesitas):


# Respuesta:
#
#
#
#
#


# ============================================================
# FIN DEL PROBLEM SET. Guarda el archivo antes de entregarlo.
# ============================================================
