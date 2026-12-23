module Proyecto where
import LineasMetrobus
import Auxiliar

{- Función: estacionesLinea
Descripción: Nos dice cuántas estaciones tiene una línea.
Uso: estacioneLinea linea2 = 36
-}
estacionesLinea :: Linea -> Int
estacionesLinea (Linea _ _ [])     = 0
estacionesLinea (Linea n nom (_:xs)) = 1 + estacionesLinea (Linea n nom xs)

{- Función: totalEstaciones
Descripción: Nos dice cuántas estaciones tienen en total nuestras 4 líneas ya seleccionadas.
Uso: totalLineas = 171
-}
totalEstaciones :: Int
totalEstaciones =
  estacionesLinea linea1
    + estacionesLinea linea2
    + estacionesLinea linea3
    + estacionesLinea linea5

{- Función: transbordos
Descripción: Toma dos líneas y devuelve una lista con las estaciones de transbordo entre ambas.
Uso: transbordos linea1 linea2 = [Nuevo León]
-}
transbordos :: Linea -> Linea -> [Estacion]
transbordos (Linea _ _ estacionesA) (Linea _ _ estacionesB) =
  intersecciones estacionesA estacionesB

{- Función: existeEstacion
Descripción: Indica si la estación está en la línea consultada; si no, muestra en qué líneas de las 4 aparece.
Uso: existeEstacion "Coyuya" linea1 = "False (se encuentra en linea: Morada, Fucsia)"
-}
existeEstacion :: Estacion -> Linea -> String
existeEstacion est (Linea _ nombre lista) =
  if contieneEstacion est lista
    then "True"
    else otrasLineas (lineasConEstacion est lineasMetrobus)

{- Función: agregaEstacion
Descripción: Esta función permite agregar una estación a una línea.
Uso: agregaEstacion "Jaquelín Palmeros" linea1 = Linea {numeroLinea = 1, nombreLinea = "roja", estaciones = ["Indios Verdes, ..., "Jaquelín Palmeros"]}
Comentario extra: No soy un usuario de los metrobuses, justamente porque me queda lejos. Añadiriía una estación yendo hacia el Ajusco (porque hacen falta varias de intermedio) de nombre "Jaquelín Palmeros", fundadora del grupo "Una Luz en Camino", un grupo de madres buscadoras del Ajusco.
-}
agregaEstacion :: Estacion -> Linea -> Linea
agregaEstacion nueva (Linea numero nombre lista) =
  Linea numero nombre (lista ++ [nueva])
