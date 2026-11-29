// `quickSort` y `heapSort` ordenan in-situ; `mergeSort` y `redBlackTreeSort`
// devuelven una secuencia nueva. `()` representa ausencia y `[]` vacío presente.

// Nodo propio del LLRB, sin `public`: en Ballerina `tests/` pertenece al mismo
// módulo (Vía A), así que accede a él para verificar invariantes sin exponerlo.
class RedBlackNode {
    int key;
    int count = 1;
    boolean red = true;
    RedBlackNode? left = ();
    RedBlackNode? right = ();

    function init(int key) {
        self.key = key;
    }
}

// Ordena in-situ con partición Hoare sobre el pivote del índice central.
public function quickSort(int[]? arr) returns int[]? {
    if arr is int[] {
        int n = arr.length();
        if n <= 1 {
            return arr;
        }
        quickSortHelp(arr, 0, n - 1);
        return arr;
    }
    return ();
}

// Recurre sobre la partición menor e itera sobre la mayor para acotar la pila en O(log n).
function quickSortHelp(int[] arr, int low, int high) {
    int left = low;
    int right = high;
    while left < right {
        int p = partition(arr, left, right);
        if p - left < right - p - 1 {
            quickSortHelp(arr, left, p);
            left = p + 1;
        } else {
            quickSortHelp(arr, p + 1, right);
            right = p;
        }
    }
}

// Partición Hoare: devuelve la frontera `j` (`low <= j < high`), no la posición final del pivote.
function partition(int[] arr, int low, int high) returns int {
    int pivot = arr[low + ((high - low) / 2)];
    int i = low;
    int j = high;
    while true {
        while i < high && arr[i] < pivot {
            i += 1;
        }
        while j > low && arr[j] > pivot {
            j -= 1;
        }
        if i >= j {
            return j;
        }
        int held = arr[i];
        arr[i] = arr[j];
        arr[j] = held;
        i += 1;
        j -= 1;
    }
}

// Ordena sobre una copia clonada mediante división top-down y fusión con buffer auxiliar.
public function mergeSort(int[]? arr) returns int[]? {
    if arr is int[] {
        int[] result = arr.clone();
        int n = result.length();
        if n <= 1 {
            return result;
        }
        int[] buffer = arr.clone();
        mergeHelp(result, buffer, 0, n - 1);
        return result;
    }
    return ();
}

function mergeHelp(int[] arr, int[] buffer, int low, int high) {
    if low < high {
        int mid = low + ((high - low) / 2);
        mergeHelp(arr, buffer, low, mid);
        mergeHelp(arr, buffer, mid + 1, high);
        mergeRuns(arr, buffer, low, mid, high);
    }
}

// Fusiona `[low, mid]` y `[mid + 1, high]`; `<=` prioriza la mitad izquierda para preservar estabilidad.
function mergeRuns(int[] arr, int[] buffer, int low, int mid, int high) {
    int i = low;
    int j = mid + 1;
    int k = low;
    while i <= mid && j <= high {
        if arr[i] <= arr[j] {
            buffer[k] = arr[i];
            i += 1;
        } else {
            buffer[k] = arr[j];
            j += 1;
        }
        k += 1;
    }
    while i <= mid {
        buffer[k] = arr[i];
        i += 1;
        k += 1;
    }
    while j <= high {
        buffer[k] = arr[j];
        j += 1;
        k += 1;
    }
    foreach int index in low ... high {
        arr[index] = buffer[index];
    }
}

// Max-heap plano in-situ (hijos `2i + 1` y `2i + 2`): sin nodos enlazados.
public function heapSort(int[]? arr) returns int[]? {
    if arr is int[] {
        int n = arr.length();
        if n <= 1 {
            return arr;
        }
        heapBuild(arr);
        int active = n;
        while active > 1 {
            int last = active - 1;
            int held = arr[0];
            arr[0] = arr[last];
            arr[last] = held;
            active = last;
            siftDown(arr, active, 0);
        }
        return arr;
    }
    return ();
}

// Pasos del heap privados al módulo: la suite del mismo módulo los invoca directo para validar invariantes.
function heapBuild(int[] arr) {
    int n = arr.length();
    int i = (n / 2) - 1;
    while i >= 0 {
        siftDown(arr, n, i);
        i -= 1;
    }
}

// Descenso iterativo en `O(1)` auxiliar; llamadas fuera de rango no mutan ni lanzan excepciones.
function siftDown(int[] arr, int n, int root) {
    int size = arr.length();
    if n > size || root < 0 || root >= n {
        return;
    }
    int current = root;
    while current < n / 2 {
        int left = 2 * current + 1;
        int largest = left;
        int right = left + 1;
        if right < n && arr[right] > arr[largest] {
            largest = right;
        }
        if arr[largest] <= arr[current] {
            return;
        }
        int held = arr[current];
        arr[current] = arr[largest];
        arr[largest] = held;
        current = largest;
    }
}

// `()` representa la hoja negra `NIL`; nunca se desreferencia.
function isRed(RedBlackNode? node) returns boolean {
    if node is RedBlackNode {
        return node.red;
    }
    return false;
}

// Rotación izquierda LLRB: promueve al hijo derecho rojo transfiriendo el color entrante.
function llrbRotateLeft(RedBlackNode node) returns RedBlackNode {
    RedBlackNode? child = node.right;
    if child is RedBlackNode {
        node.right = child.left;
        child.left = node;
        child.red = node.red;
        node.red = true;
        return child;
    }
    return node;
}

// Rotación derecha LLRB: espejo de la rotación izquierda para corregir dos rojos seguidos.
function llrbRotateRight(RedBlackNode node) returns RedBlackNode {
    RedBlackNode? child = node.left;
    if child is RedBlackNode {
        node.left = child.right;
        child.right = node;
        child.red = node.red;
        node.red = true;
        return child;
    }
    return node;
}

// Divide un nodo lógico 4-nodo invirtiendo los colores del padre y ambos hijos rojos.
function llrbFlipColors(RedBlackNode node) {
    node.red = !node.red;
    RedBlackNode? left = node.left;
    if left is RedBlackNode {
        left.red = !left.red;
    }
    RedBlackNode? right = node.right;
    if right is RedBlackNode {
        right.red = !right.red;
    }
}

// Inserción LLRB privada al módulo (usada también por `tests/`): duplicados aumentan `count`.
function llrbInsert(RedBlackNode? node, int value) returns RedBlackNode? {
    if node is () {
        return new RedBlackNode(value);
    }
    RedBlackNode current = node;
    if value < current.key {
        current.left = llrbInsert(current.left, value);
    } else if value > current.key {
        current.right = llrbInsert(current.right, value);
    } else {
        current.count += 1;
    }
    if isRed(current.right) && !isRed(current.left) {
        current = llrbRotateLeft(current);
    }
    RedBlackNode? leftNode = current.left;
    boolean leftLeftRed = false;
    if leftNode is RedBlackNode {
        leftLeftRed = isRed(leftNode.left);
    }
    if isRed(current.left) && leftLeftRed {
        current = llrbRotateRight(current);
    }
    if isRed(current.left) && isRed(current.right) {
        llrbFlipColors(current);
    }
    return current;
}

// Emisión in-order en `O(n)`: añade cada clave `count` veces con `push` amortizado `O(1)`.
function appendInOrder(RedBlackNode? node, int[] result) {
    if node is RedBlackNode {
        appendInOrder(node.left, result);
        int i = 0;
        while i < node.count {
            result.push(node.key);
            i += 1;
        }
        appendInOrder(node.right, result);
    }
}

// Inserta todos los elementos en el LLRB, fija raíz negra y emite una secuencia nueva.
public function redBlackTreeSort(int[]? arr) returns int[]? {
    if arr is int[] {
        RedBlackNode? root = ();
        foreach int value in arr {
            root = llrbInsert(root, value);
        }
        if root is RedBlackNode {
            root.red = false;
        }
        int[] result = [];
        appendInOrder(root, result);
        return result;
    }
    return ();
}
