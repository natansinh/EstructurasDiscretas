module Practica5 where
import Auxiliar

{- Función: hollerBack
Descripción: toma una cadena de letras minúsculas y devuelve la cadena en mayúsculas y su orden original
Uso: hollerBack "haskell" = HASKELL 
-}
import Data.Char (toUpper)
hollerBack :: String -> String
hollerBack []     = []
hollerBack (x:xs) = toUpper x : hollerBack xs

{- Función: decimalBinario
Descripción: la función recibe un decimal entero y devuelve si equivalente en binario.
Uso: decimalBinario 10 = [1, 0, 1, 0] 
-}
decimalBinario :: Int -> [Int]
decimalBinario 0 = [0]
decimalBinario 1 = [1]
decimalBinario n = decimalBinario (div n 2) ++ [mod n 2]

{- Función: replica
Descripción: la función toma dos enteros y devuelve el primer entero repetido las veces del segundo entero.
Uso: replica 2 5 = [2,2,2,2,2] 
-}
replica :: Int -> Int -> [Int]
replica x 0 = []
replica x n = if n<0 then error "Introduzca números naturales" else x:replica x (n-1)

{- Función: recuperaElemento 
Descripción: La función toma una lista y un número, y devuelve el elemento de la lista que se encuentre en la posición especificada.
Uso: recuperaElemento [2, 4, 6] 1 = 4
-}
recuperaElemento :: [a] -> Int -> a
recuperaElemento [] _ = error "índice inválido"
recuperaElemento (x:xs) 0 = x
recuperaElemento (x:xs) n
    | n < 0 = error "Índice inválido"
    | otherwise = recuperaElemento xs (n - 1)


{- Función: rota
Descripción: manda la cabeza de la lista n veces al final.
Uso: rota [1, 2, 3, 4, 5] 2 = [3, 4, 5, 1, 2] 
-}
rota :: [a] -> Int -> [a]
rota [] _ = []
rota xs 0 = xs
rota (x:xs) n
    | n < 0 = error "Introduzca un número natural"
    | otherwise = rota (xs ++ [x]) (n - 1)


{- Función: extranio
Descripción: toma un número entero y lo transforma con multiplicaciones y divisiones hasta volverlo 1, sin usar decimales.
Uso: extranio 13 = [13 ,40 ,20 ,10 ,5 ,16 ,8 ,4 ,2 ,1] 
-}
extranio :: Int -> [Int]
extranio 1 = [1]
extranio n 
    | esPar n = n : extranio (mitad n)
    | otherwise = n : extranio (tripleMas n)
