# Práctica 05: Listas por Recursión

## Información general
**Objetivo:** Implementar funciones recursivas sobre listas en Haskell (manejo de cadenas como listas de caracteres, conversión decimal a binario, replicación de elementos, acceso por índice, rotación de listas y simulación de la secuencia del algoritmo `extranio`), separando funciones auxiliares en el módulo `Auxiliar.hs` y verificando el comportamiento mediante pruebas unitarias con HUnit.
**Tiempo requerido:** aproximadamente 2 horas 


## Cuestionario
### 1. ¿Qué es la Recursión de cola (*tail recursion*)?
La recursión de cola ocurre cuando la llamada recursiva es **la última operación** que realiza una función antes de devolver su resultado; es decir, ya no queda ninguna operación pendiente por calcular sobre el valor que regrese esa llamada.

### 2. ¿Cuál es la relación entre las funciones de orden superior `foldr` y `foldl` con este tipo de recursión?
Tanto `foldr` como `foldl` abstraen patrones de recursión sobre listas, pero se comportan distinto respecto a la asociatividad y a cómo se construye el cómputo:

* **`foldr` (pliegue por la derecha):** asocia a la derecha (`f x1 (f x2 (f x3 z))`). Su definición estándar en Haskell no es recursión de cola estricta porque envuelve la llamada recursiva dentro de la función `f` (`f x (foldr f z xs)`), aunque gracias a la evaluación perezosa puede trabajar con listas infinitas o cortocircuitar si `f` no necesita evaluar su segundo argumento.
* **`foldl` (pliegue por la izquierda):** asocia a la izquierda (`f (f (f z x1) x2) x3`) y está escrita como recursión de cola usando un acumulador (`go acc (x:xs) = go (f acc x) xs`). Sin embargo, en Haskell `foldl` puede acumular *thunks* (cálculos sin evaluar) en el acumulador si no se fuerza la evaluación, por lo que en la práctica suele preferirse `foldl'` (de `Data.List`) cuando se busca evitar acumular cadenas de suspensiones en memoria.