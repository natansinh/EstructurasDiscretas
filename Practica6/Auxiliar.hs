module Auxiliar where
data Arbol a = Vacio | AB a (Arbol a) (Arbol a) deriving (Eq, Ord, Show)

{- Función: altura
Descripción: Nos da la altura de un árbol binario.
Uso: altura ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) = 2 
-}
altura :: Arbol a -> Int
altura Vacio        = 0
altura (AB _ ti td) = 1 + max (altura ti) (altura td)

