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