module Practica6 where
import Auxiliar

{- Función: nVacios
Descripción: nos dice el total de nodos vacíos.
Uso: nVacios (( AB 4 ( Vacio ) ( AB 3 Vacio Vacio ) ) ) = 3 
-}
nVacios :: Arbol a -> Int
nVacios Vacio = 1
nVacios (AB _ ti td) = nVacios ti + nVacios td

{- Función: refleja
Descripción: devuelve un árbol binario reflejado verticalmente.
Uso: refleja ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = AB 4 ( AB 3 ( AB 5 Vacio Vacio ) Vacio ) Vacio 
-}
refleja :: Arbol a -> Arbol a
refleja Vacio = Vacio
refleja (AB x ti td) = AB x (refleja td) (refleja ti)

{- Función: maximo
Descripción: te dice cuál es el nodo de mayor valor en un árbol binario de números.
Uso: maximo ( AB 9.0 ( AB 4.0 Vacio ( AB 5.0 Vacio ( AB 6.1 Vacio Vacio )) ) Vacio ) = 9.0 
-}
maximo :: Arbol Float -> Float
maximo Vacio           = error "Falta de valores"
maximo (AB n Vacio Vacio) = n
maximo (AB n ti Vacio)    = max n (maximo ti)
maximo (AB n Vacio td)    = max n (maximo td)
maximo (AB n ti td)       = max n (max (maximo ti) (maximo td))

{- Función: recorrido
Descripción: devuelve la lista de un árbol binario recorrido InOrden
Uso: recorrido ( AB 4 Vacio ( AB 3 Vacio ( AB 5 Vacio Vacio ) ) ) = [4 ,3 ,5]
-}
recorrido :: Arbol a -> [a]
recorrido Vacio        = []
recorrido (AB n ti td) = recorrido ti ++ [n] ++ recorrido td

{- Función: esBalanceado
Descripción: nos dice si un árbol está balanceado o no
Uso: esBalanceado ( AB 1 ( AB 2 Vacio Vacio ) ( AB 3 Vacio Vacio ) ) = True
-}
esBalanceado :: Arbol a -> Bool
esBalanceado Vacio = True
esBalanceado (AB _ ti td) =
  abs (altura ti - altura td) <= 1 && esBalanceado ti && esBalanceado td

{- Función: listaArbol
Descripción: Convierte una lista en un árbol binario de búqueda.
Uso: listaArbol [5 ,3 ,7 ,1 ,9] = AB 5 ( AB 3 ( AB 1 Vacio Vacio ) Vacio ) ( AB 7 Vacio ( AB 9 Vacio Vacio ) )
-}
listaArbol :: Ord a => [a] -> Arbol a
listaArbol []     = Vacio
listaArbol (x:xs) = AB x (listaArbol menores) (listaArbol mayores)
  where
    menores = [y | y <- xs, y < x]
    mayores = [y | y <- xs, y >= x]