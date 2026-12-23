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

{- Función: lineasConEstacion
Descripción: Devuelve los nombres de las líneas donde aparece una estación dada.
Uso: lineasConEstacion "Coyuya" lineasMetrobus = ["Morada", "Fucsia"]
-}
lineasConEstacion :: Estacion -> [Linea] -> [String]
lineasConEstacion _ [] = []
lineasConEstacion est (Linea _ nombre lista : resto) =
  if contieneEstacion est lista
    then nombre : lineasConEstacion est resto
    else lineasConEstacion est resto

{- Función: unirNombres
Descripción: Une una lista de nombres de líneas separadas por coma sin usar Data.List.
Uso: unirNombres ["Morada", "Fucsia"] = "Morada, Fucsia"
-}
unirNombres :: [String] -> String
unirNombres [] = ""
unirNombres [x] = x
unirNombres (x:xs) = x ++ ", " ++ unirNombres xs

{- Función: otrasLineas
Descripción: Nos devuelve un texto auxiliar para nuestra función.
Uso: otrasLineas -}
otrasLineas :: [String] -> String
otrasLineas [] = "False (no aparece en ninguna de las 4 líneas)"
otrasLineas lineas = "False (se encuentra en linea: " ++ unirNombres lineas ++ ")"