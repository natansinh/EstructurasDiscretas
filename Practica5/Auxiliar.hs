module Auxiliar where
{- Función: esPar
Descripción: nos dice si un número es par, en base a restarle 2.
uso: esPar 3 = False
-}
esPar :: Int -> Bool
esPar 0 = True
esPar 1 = False 
esPar n = esPar (n - 2)

{- Función: mitad
Descripción: Devuelve cuantas veces cabe 2 en el número.
Uso: mitad 3 = 1 
-}
mitad :: Int -> Int
mitad n
  | n < 2 = 0
  | otherwise = 1 + mitad (n - 2)

{- Función: tripleMas
Descripción: multiplica el número por 3 y le suma un 1
Uso: tripleMas 4 = 13 
-}
tripleMas :: Int -> Int 
tripleMas n = n + n + n + 1
