# Efficient Sort — Ballerina

Implementación de la especificación [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) en **Ballerina**, estructurada como un paquete nativo con pruebas unitarias integradas (`bal test`).

Implementation of the [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) specification in **Ballerina**, structured as a native package with built-in unit tests (`bal test`).

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| [`efficient_sort.bal`](efficient_sort.bal) | Implementación de `quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort` y la clase propia `RedBlackNode` / Implementation of `quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort` and own class `RedBlackNode` |
| [`tests/lib_test.bal`](tests/lib_test.bal) | Suite de pruebas unitarias que cubre los casos de ordenamiento, propiedad de contenedor, ausencia e invariantes de heap y LLRB / Unit test suite covering sorting cases, container ownership, absence, and heap and LLRB invariants |
| [`Ballerina.toml`](Ballerina.toml) | Manifiesto del paquete: organización, nombre, versión y distribución / Package manifest: organization, name, version, and distribution |
| [`Dependencies.toml`](Dependencies.toml) | Registro de dependencias resueltas del compilador / Compiler resolved dependencies record |
| [`.devcontainer.json`](.devcontainer.json) | Configuración de contenedor de desarrollo / Devcontainer configuration |
| [`.gitignore`](.gitignore) | Exclusiones de Git para artefactos generados (`target/`, etc.) / Git exclusions for generated artifacts (`target/`, etc.) |

**Estructura de directorios / Directory structure:**

```text
efficient_sort/
├── efficient_sort.bal    # Implementación principal / Main implementation
├── Ballerina.toml         # Manifiesto / Manifest
├── Dependencies.toml      # Dependencias / Dependencies
├── .devcontainer.json     # Contenedor opcional / Optional devcontainer
├── .gitignore             # Exclusiones de Git / Git exclusions
└── tests/
    └── lib_test.bal       # Pruebas unitarias / Unit tests
```

**Desviación respecto a la ubicación esperada / Deviation from expected location:**

**ES:** La especificación propone `src/` y `test/` (singular). En Ballerina, la convención canónica del compilador ubica el código fuente en la raíz del paquete y las pruebas unitarias dentro del directorio obligatorio **`tests/`** (plural). No se requiere un ejecutable `run_tests` independiente ya que `bal test` actúa como runner nativo.

**EN:** The specification proposes `src/` and `test/` (singular). In Ballerina, canonical package layout places sources at the package root and unit tests inside the mandatory **`tests/`** (plural) directory. An independent `run_tests` runner executable is not required because `bal test` serves as the native runner.

---

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** El paquete se generó mediante la herramienta CLI de Ballerina (`bal new efficient_sort`) y se aplanó en el directorio correspondiente. Se implementaron los cuatro algoritmos de forma manual sin recurrir a funciones de ordenamiento ni árboles balanceados de biblioteca estándar. En Ballerina, los archivos dentro de `tests/` comparten visibilidad de módulo con los archivos de la raíz (Vía A), lo que permite a la suite verificar directamente procedimientos internos e inspeccionar la clase `RedBlackNode` sin romper la encapsulación pública del paquete.

**EN:** The package was created using the Ballerina CLI tool (`bal new efficient_sort`) and flattened in the target directory. All four algorithms were implemented manually without delegating sorting or balanced trees to standard libraries. In Ballerina, files under `tests/` share module visibility with package root sources (Path A), enabling the test suite to directly verify internal procedures and inspect the `RedBlackNode` class without compromising public package encapsulation.

---

## 📄 Configuración clave / Key Configuration

| Archivo / File | Contenido / Content |
|---|---|
| `Ballerina.toml` | `org = "yorche3"`, `name = "efficient_sort"`, `version = "0.1.0"`, `distribution = "2201.13.4"` |
| `Dependencies.toml` | Registro de dependencias resueltas por el compilador de Ballerina / Compiler dependency resolution record |

---

## 🚀 Compilación y ejecución / Build & Run

```bash
bal build    # Compila el paquete y genera el artefacto ejecutable / Build package and generate executable artifact
bal test     # Compila y ejecuta la suite de pruebas unitarias / Compile and run unit test suite
```

**Salida real / Actual output:**

```text
$ bal build
Compiling source
	yorche3/efficient_sort:0.1.0

Generating executable
	target/bin/efficient_sort.jar

$ bal test
Compiling source
	yorche3/efficient_sort:0.1.0

Running Tests

	efficient_sort
Starting efficient_sort test suite...


		14 passing
		0 failing
		0 skipped

		Test execution time : 0.042s
```

**ES:** Salida copiada de la última ejecución real verificada. El acta de evidencia del sprint se encuentra en [`docs/evidence/algorithms/efficient_sort/ballerina.md`](https://github.com/yorche3/programming_languages/blob/main/docs/evidence/algorithms/efficient_sort/ballerina.md).

**EN:** Output copied from the last verified real execution. The sprint evidence record is at [`docs/evidence/algorithms/efficient_sort/ballerina.md`](https://github.com/yorche3/programming_languages/blob/main/docs/evidence/algorithms/efficient_sort/ballerina.md).

---

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `quickSort(int[]? arr)` | `int[]? → int[]?` | Temporal: $O(n \log n)$ promedio, $O(n^2)$ peor. Auxiliar: $O(\log n)$ peor (pila) | Partición Hoare in-situ con pivote central; recurre en la partición menor e itera en la mayor. Devuelve la misma secuencia / In-place Hoare partition with middle pivot; recurses on smaller partition and iterates on larger. Returns the same sequence. |
| `mergeSort(int[]? arr)` | `int[]? → int[]?` | Temporal: $O(n \log n)$ en todos los casos. Auxiliar: $O(n)$ | División top-down recursiva y fusión con buffer auxiliar; `<=` garantiza estabilidad. Devuelve una secuencia nueva preservando la original / Recursive top-down halving and merge with auxiliary buffer; `<=` ensures stability. Returns a new sequence preserving input. |
| `heapSort(int[]? arr)` | `int[]? → int[]?` | Temporal: $O(n \log n)$ peor. Auxiliar: $O(1)$ | Max-heap plano in-situ sobre el array con `siftDown` iterativo; construcción $O(n)$ y extracciones sucesivas. Devuelve la misma secuencia / In-place flat max-heap on array with iterative `siftDown`; $O(n)$ build and successive extractions. Returns the same sequence. |
| `redBlackTreeSort(int[]? arr)` | `int[]? → int[]?` | Temporal: $O(n \log n)$ peor. Auxiliar: $O(n)$ | Inserción en LLRB 2-3 con contador de duplicados, raíz negra y recorrido in-order amortizado $O(1)$ por elemento. Devuelve una secuencia nueva / Insertion into 2-3 LLRB with duplicate counter, black root, and in-order traversal amortized $O(1)$ per item. Returns a new sequence. |

### Fundamento teórico / Theoretical foundation

- **Quick Sort:** Utiliza la partición de Hoare eligiendo como pivote el valor del índice central `arr[low + (high - low) / 2]`. Dos índices convergen desde los extremos intercambiando elementos fuera de lugar. Al devolver la frontera `j`, los subproblemas son estrictamente menores. Para acotar la pila de llamadas a $O(\log n)$ en el peor caso, la función auxiliar `quickSortHelp` invoca recursivamente la partición más pequeña y reutiliza el marco iterando sobre la partición más extensa.
- **Merge Sort:** Divide recursivamente la secuencia en dos mitades hasta llegar a secuencias de tamaño trivial (0 o 1). La función `mergeRuns` combina ambas mitades ordenadas en un buffer auxiliar comparando sus cabezas; ante igualdad, se prioriza la cabeza de la mitad izquierda (`arr[i] <= arr[j]`), garantizando estabilidad. Tras la fusión, copia los elementos del buffer de vuelta al segmento activo del array.
- **Heap Sort:** Modela un árbol binario completo implícito dentro del array mutable, donde los hijos del nodo `i` residen en `2i + 1` y `2i + 2`. La construcción bottom-up (`heapBuild`) inicia en los padres más profundos `(n / 2) - 1` y ejecuta `siftDown` en $O(n)$. En cada iteración, intercambia el elemento máximo en `arr[0]` con el último elemento del heap activo `arr[last]`, reduciendo el tamaño activo y restaurando la propiedad de max-heap con `siftDown(arr, active, 0)` iterativo, operando en $O(1)$ memoria auxiliar.
- **Red-Black Tree Sort (LLRB 2-3):** Construye un árbol balanceado donde los enlaces rojos representan enlaces internos de nodos lógicos 3-nodos inclinados a la izquierda. Cada nodo `RedBlackNode` almacena `key`, `count` (multiplicidad de duplicados), `red`, `left` y `right`. Tras insertar recursivamente, se corrigen invariantes: enlace rojo derecho mediante `llrbRotateLeft`, dos rojos izquierdos seguidos mediante `llrbRotateRight`, y dos hijos rojos mediante `llrbFlipColors`. Al completar cada inserción, la raíz se colorea de negro. La salida se emite mediante recorrido in-order añadiendo cada clave `count` veces en $O(n)$ acumulado.

### Ejemplo razonado / Worked example

Para la entrada `[4, 2, 4, 1]`:
1. **Quick Sort:** Con pivote central en índice 1 (`arr[1] = 2`), intercambia elementos para dejar valores menores o iguales a la izquierda y mayores o iguales a la derecha, particionando en `[1 | 2, 4, 4]` y resolviendo recursivamente hasta `[1, 2, 4, 4]`.
2. **Merge Sort:** Divide en `[4, 2]` y `[4, 1]`, que a su vez se ordenan en `[2, 4]` y `[1, 4]`. La fusión compara cabezas (`2` vs `1` → `1`, `2` vs `4` → `2`, `4` vs `4` → primer `4` por estabilidad, luego segundo `4`), produciendo `[1, 2, 4, 4]`.
3. **Heap Sort:** Construye max-heap `[4, 2, 4, 1]`. Extrae `4` a la posición 3 dejando heap activo `[4, 2, 1]`; extrae `4` a posición 2 dejando `[2, 1]`; extrae `2` a posición 1 dejando `[1]`, resultando en `[1, 2, 4, 4]`.
4. **Red-Black Tree Sort:** Inserta `4` (raíz negra, count 1); inserta `2` (hijo izquierdo rojo); inserta `4` (encuentra clave 4 existente, incrementa count a 2 sin crear nodo); inserta `1` (hijo izquierdo rojo de 2; rotación derecha y balanceo de colores). El recorrido in-order emite `1` (count 1), `2` (count 1) y `4` (count 2), generando `[1, 2, 4, 4]`.

---

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Visibilidad a nivel de módulo para `RedBlackNode` y helpers de heap / Module-level visibility for `RedBlackNode` and heap helpers | Helpers de inspección públicos (Vía B) / Public inspection helpers (Path B) | En Ballerina, los archivos en `tests/` forman parte del mismo módulo y acceden a símbolos no públicos, cumpliendo Vía A sin contaminar la API pública del paquete / In Ballerina, files in `tests/` share module scope and access non-public symbols, satisfying Path A without polluting package public API. |
| Acotación de recursión en `quickSortHelp` / Stack bounding in `quickSortHelp` | Recursión doble ingenua en ambas particiones / Naive double recursion on both partitions | Garantiza que la profundidad de pila no exceda $O(\log n)$ al recurrir únicamente sobre la partición menor e iterar sobre la mayor / Guarantees stack depth does not exceed $O(\log n)$ by recursing only on the smaller partition and iterating on the larger. |
| Inserción LLRB con contador de repeticiones / LLRB insertion with multiplicity counter | Inserción de nodos duplicados en subárbol izquierdo o derecho / Inserting duplicate nodes in left or right subtrees | Mantiene $O(d)$ nodos para $d$ claves distintas, preservando el balance estricto del árbol 2-3 y simplificando el recorrido in-order / Retains $O(d)$ nodes for $d$ distinct keys, preserving strict 2-3 balance and simplifying in-order traversal. |
| Buffer auxiliar compartido en `mergeSort` / Shared auxiliary buffer in `mergeSort` | Creación de nuevos arrays en cada paso de división / Allocating fresh arrays on each split step | Preasigna un buffer de tamaño $n$ y reutiliza memoria durante las fusiones sucesivas, acotando el uso auxiliar a $O(n)$ / Preallocates size $n$ buffer and reuses memory across merges, bounding auxiliary usage to $O(n)$. |

---

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `src/` y `test/` (singular) | Código en la raíz y pruebas en `tests/` (plural) | Convención canónica del compilador y herramienta `bal` / Canonical package layout required by the Ballerina compiler and `bal` CLI. |
| `absent` como valor conceptual | Tipo unión `int[]?` con `()` como ausencia | Representación idiomática de nulabilidad/ausencia en el sistema de tipos de Ballerina / Idiomatic representation of nil/absence in Ballerina's type system. |
| `quick_sort`, `merge_sort`, etc. (`snake_case`) | `quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort` (`camelCase`) | Convención de nombrado estándar para identificadores de funciones en Ballerina / Standard naming conventions for function identifiers in Ballerina. |

---

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quickSort(arr)` | Entrada ausente (`arr is ()`) / Absent input (`arr is ()`) | `()` (`nil`) | `quickSort(()) == ()` |
| `mergeSort(arr)` | Entrada ausente (`arr is ()`) / Absent input (`arr is ()`) | `()` (`nil`) | `mergeSort(()) == ()` |
| `heapSort(arr)` | Entrada ausente (`arr is ()`) / Absent input (`arr is ()`) | `()` (`nil`) | `heapSort(()) == ()` |
| `redBlackTreeSort(arr)` | Entrada ausente (`arr is ()`) / Absent input (`arr is ()`) | `()` (`nil`) | `redBlackTreeSort(()) == ()` |
| `siftDown(arr, n, root)` | Índices inválidos (`root < 0`, `root >= n`, `n > size`) / Invalid indices | Retorno inmediato sin mutación / Immediate return without mutation | `siftDown(arr, 3, 5)` no altera `arr` / does not mutate `arr` |

---

## ✅ Cobertura de pruebas / Test coverage

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada / Unordered sequence (`[12, 11, 13, 5, 6, 7]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Secuencia con duplicados / Sequence with duplicates (`[4, 10, 3, 5, 1, 4]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Todos iguales / All equal (`[5, 5, 5]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Ascendente / Ascending (`[1, 2, 3, 4, 5]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Secuencia ordenada inversamente / Reverse-ordered sequence (`[9, 8, 7, 6, 5, 4]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Secuencia de tamaño impar y par / Odd and even sized sequences (`[3, 1, 2]`, `[4, 2, 1, 3]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Secuencia con negativos / Sequence with negatives (`[0, -5, 7, -2, 3]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Dos elementos / Two elements (`[2, 1]`, `[1, 2]`, `[1, 1]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Negativos repetidos / Repeated negatives (`[-1, 0, -1]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Un solo elemento y vacía / Single element and empty (`[1]`, `[]`) | Sí / Yes | `tests/lib_test.bal:116`, `121`, `126`, `131` | Verificado para los 4 algoritmos / Verified for all 4 algorithms. |
| Entrada ausente / Absent input (`absent`) | Sí / Yes | `tests/lib_test.bal:156`, `161`, `166`, `171` | Comprueba retorno `()` para entrada ausente y distingue `[]`, `[0]`, `[-1]` / Checks `()` for absent input and distinguishes `[]`, `[0]`, `[-1]`. |
| Propiedad de contenedores / Container ownership | Sí / Yes | `tests/lib_test.bal:136`, `141`, `146`, `151` | Verifica in-place (`===`) para quick/heap e inmutabilidad con nuevo contenedor (`!==`) para merge/LLRB / Checks in-place (`===`) for quick/heap and input immutability with fresh container (`!==`) for merge/LLRB. |
| Invariantes de Heap / Heap invariants | Sí / Yes | `tests/lib_test.bal:208` | Verifica `padre >= hijos` tras `heapBuild` y tras cada extracción, junto a sufijo ordenado y prefijo `<= sufijo` / Verifies `parent >= children` after `heapBuild` and each extraction step, plus sorted suffix and prefix `<= suffix`. |
| Invariantes de Árbol LLRB / LLRB tree invariants | Sí / Yes | `tests/lib_test.bal:268` | Verifica orden ABB con cotas de ancestros, raíz negra, sin rojo-rojo, altura negra idéntica, sin rojo derecho y suma de contadores tras cada inserción / Verifies BST order with ancestor bounds, black root, no red-red, equal black height, no red right links, and count sums after each insertion. |

---

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| Ninguna / None | Ninguno / None | El módulo implementa los cuatro algoritmos cumpliendo las complejidades teóricas, preservación de duplicados y contratos de propiedad / The module implements all four algorithms satisfying theoretical complexities, duplicate preservation, and ownership contracts. |

---

## 📝 Notas de implementación / Implementation Notes

**ES:**
- **Inmutabilidad y mutabilidad:** `quickSort` y `heapSort` reciben y mutan el array in-situ, devolviendo la misma referencia física (`result === input`). `mergeSort` clona la entrada al inicio y opera con un buffer auxiliar del mismo tamaño, retornando una nueva secuencia. `redBlackTreeSort` inserta en el árbol LLRB y emite un nuevo array mediante `push`, garantizando que la entrada original permanezca inalterada.
- **Manejo de ausencia:** Se utiliza el tipo `int[]?`. El compilador distingue de manera estricta `()` (nil / ausente) del array vacío presente `[]` mediante el operador de verificación de tipo `is int[]`.
- **Estructura del LLRB:** La clase `RedBlackNode` se declara sin modificador `public`, manteniendo encapsulación a nivel de módulo. Dado que `tests/lib_test.bal` pertenece al mismo módulo, las pruebas pueden instanciar, insertar y recorrer los nodos directamente (Vía A).
- **Seguridad en límites:** `siftDown` verifica que `root >= 0 && root < n && n <= arr.length()` antes de proceder; llamadas con rangos inconsistentes retornan inmediatamente sin mutar el array.

**EN:**
- **Mutability and ownership:** `quickSort` and `heapSort` receive and mutate the array in-place, returning the identical physical reference (`result === input`). `mergeSort` clones the input at the start and uses an auxiliary buffer of identical size, returning a new sequence. `redBlackTreeSort` inserts into the LLRB tree and emits a new array via `push`, guaranteeing that the original input is untouched.
- **Absence handling:** The union type `int[]?` is used. The compiler strictly distinguishes `()` (nil / absent) from the present empty array `[]` via type narrowing with `is int[]`.
- **LLRB Structure:** The `RedBlackNode` class is declared without the `public` modifier, keeping package encapsulation. Because `tests/lib_test.bal` belongs to the same module, unit tests can instantiate, insert, and inspect nodes directly (Path A).
- **Bounds safety:** `siftDown` validates `root >= 0 && root < n && n <= arr.length()` before proceeding; calls with out-of-bound ranges return immediately without mutating the array.

---

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado cuando el módulo pertenece a Core. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example for Core modules.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_ (o `Omitido` con razón). / **EN:** Every specification case has its row in _Test coverage_ (or `Omitted` with a reason).
- [x] **ES:** Cada desviación del pseudocódigo, representación (incluyendo `Option`/`Maybe` por restricción para `absent`) o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation (including `Option`/`Maybe` by restriction for `absent`), or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y coste real/mutabilidad está en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and actual cost/mutability is in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

---

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [08_Efficient_Sort.md](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [08_Efficient_Sort.md](../../../../docs/implementations/08_Efficient_Sort.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`data_structures_basics/README.md`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`numbers/README.md`](../../foundations/numbers/README.md) |
| Guía de inicialización / Initialisation guide | [`00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Language official docs | [Ballerina Language Documentation](https://ballerina.io/learn/) |
