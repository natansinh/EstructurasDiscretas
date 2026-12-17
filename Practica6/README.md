# Práctica 06: Árboles binarios

## Información general:
**Objetivo;** Esta práctica busca que conozcamos y comprendamos la estructura de los árboles binarios para saber cómo operarlos de forma recursiva, visualizarlos y aprovechar sus propiedades.
**Tiempo requerido:** aproximadamente 2 horas y media.

## Síntaxis
1. Árboles en Mermaid: 
```mermaid
graph TB
  N1["A"] --> N2["B"]
  N1["A"] --> N3["C"]
  N2["B"] --> N4["D"]
  N2["B"] --> N5["E"]
  N3["C"] --> N6["F"]
  N3["C"] --> N7["G"]
  N4["D"] --> V1["Vacio"]
  N4["D"] --> V2["Vacio"]
  N5["E"] --> N8["H"]
  N5["E"] --> V3["Vacio"]
  N6["F"] --> V4["Vacio"]
  N6["F"] --> V5["Vacio"]
  N7["G"] --> V6["Vacio"]
  N7["G"] --> N9["K"]
  N8["H"] --> V7["Vacio"]
  N8["H"] --> V8["Vacio"]
  N9["K"] --> V9["Vacio"]
  N9["K"] --> V10["Vacio"]
```

```mermaid
graph TB
   N1["4"] --> N2["7"]
   N1["4"] --> N3["2"] 
   N2["7"] --> N4["3"]
   N2["7"] --> N5["12"]
   N3["2"] --> N6["0"]
   N3["2"] --> N7["5"]
   N4["3"] --> V1["Vacio"]
   N4["3"] --> V2["Vacio"]
   N5["12"] --> V3["Vacio"]
   N5["12"] --> V4["Vacio"]
   N6["0"] --> V5["Vacio"]
   N6["0"] --> V6["Vacio"]
   N7["5"] --> V7["Vacio"]
   N7["5"] --> V8["Vacio"]
``` 
 
2. Crear representación visual de los árboles:
a) AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio));
```mermaid
graph TB
   N1["4"] --> V1["Vacio"]
   N1["4"] --> N2["3"]
   N2["3"] --> V2["Vacio"]
   N2["3"] --> N4["5"]
   N4["5"] --> V3["Vacio"]
   N4["5"] --> V4["Vacio"]
```
b) AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio) (AB 10 Vacio Vacio));
```mermaid
graph TB
   N1["3"] --> N2["7"]
   N1["3"] --> N3["6"]
   N2["7"] --> N4["12"]
   N2["7"] --> V1["Vacio"]
   N3["6"] --> N5["11"]
   N3["6"] --> N6["10"]
   N4["12"] --> V2["Vacio"]
   N4["12"] --> V3["Vacio"]
   N5["11"] --> V4["Vacio"]
   N5["11"] --> V5["Vacio"]
   N6["10"] --> V6["Vacio"]
   N6["10"] --> V7["Vacio"]
``` 

c) AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio):
```mermaid
graph TB
   N1["8"] --> N2["6"]
   N1["8"] --> N7["15"]
   N2["6"] --> N3["1"]
   N2["6"] --> N6["7"]
   N3["1"] --> V1["Vacio"]
   N3["1"] --> N4["4"]
   N4["4"] --> N5["2"]
   N4["4"] --> V2["Vacio"]
   N5["2"] --> V3["Vacio"]
   N5["2"] --> V4["Vacio"]
   N6["7"] --> V5["Vacio"]
   N6["7"] --> V6["Vacio"]
   N7["15"] --> V7["Vacio"]
   N7["15"] --> V8["Vacio"]
``` 

## Cuestionario
### 6. ¿Qué sucede cuando la lista no está ordenada y cuando lo está?
Si la lista está ordenada, el árbol sigue siendo un árbol binario de búsqueda, pero con esta función queda desbalanceado porque siempre se toma el primer elemento como raíz. La mayor diferencia está en la raíz y en cómo se reparten los nodos: cuando la lista no está ordenada, los elementos pueden repartirse mejor entre izquierda y derecha, aunque tampoco se garantiza que quede balanceado.

### 7.a) De  acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante es un BST balanceado?
Es un árbol balanceado. Vemos en el resultado que la diferencia de altura entre los nodos derechos e izquierdos son de 1 o 0.

### 7.b) De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude a insertar BST balanceados?
En vez de insertar una lista tal cual o en un orden que incline el árbol, la secuencia de inserciones elija valores centrales/intermedios primero para que los subárboles izquierdo y derecho no crezcan de forma muy desigual.

### 7.c) ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr?
Acumula el resultado de izquierda a derecha (en el orden natural de la lista) y cuando se aplica con una función estricta(como lo es foldl), ayuda a evitar acumular cadenas gigantes de thunks sin evaluar en listas largas.

### 7.d) ¿Cuáles son las ventajas que tienen las funciones foldr sobre foldl?
Trabaja de derecha a izquierda y puede aprovechar la lazy evaluation de Haskell; si el constructor o la función combinadora no necesita evaluar todo el resto de la lista, puede detenerse antes.