module Auxiliar where
import LineasMetrobus

{- Función: contieneEstación
Descripción: Nos dice si una estación está en una lista de estaciones.
Uso: contieneEstación "Tacubaya" (estaciones linea2)= True
-}
contieneEstacion :: Estacion -> [Estacion] -> Bool
contieneEstacion _ [] = False
contieneEstacion e (x:xs) = (e ==x) || contieneEstacion e xs

{- Función: intersecciones
Descripción: Nos dice que estaciones están en dos listas de estaciones.
uso: intersecciones (estaciones linea1) (estaciones linea2) = [Nuevo Leon]
-}
intersecciones :: [Estacion] -> [Estacion] -> [Estacion]
intersecciones [] _ = []
intersecciones (x:xs) ys =
  if contieneEstacion x ys
    then x : intersecciones xs ys
    else intersecciones xs ys