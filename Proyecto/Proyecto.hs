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