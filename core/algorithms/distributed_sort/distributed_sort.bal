// distributed_sort.bal
// `()` representa ausencia y `[]` vacío presente. `bucketSort` devuelve una
// secuencia nueva sin modificar la entrada.

// Máximo de una secuencia no vacía; apoyo de bucketSort y radixSort.
// Pasos: 1) resultado := arr[0]; 2) para i de 1 a arr.length() - 1 conservar
// el mayor; 3) devolver resultado.
function maximum(int[] arr) returns int {
    int result = arr[0];
    foreach int i in 1 ... arr.length() - 1 {
        if arr[i] > result {
            result = arr[i];
        }
    }
    return result;
}

// Índice de la cubeta de value: floor(value * n / (maxVal + 1)) en 0 .. n - 1.
// `decimal` (128 bits) calcula value * n y maxVal + 1 sin desbordar `int`.
function bucketIndex(int value, int n, int maxVal) returns int {
    decimal scaled = <decimal>value * <decimal>n;
    decimal divisor = <decimal>maxVal + <decimal>1;
    return <int>decimal:floor(scaled / divisor);
}

// Inserción en el sitio con desplazamientos; apoyo de las cubetas.
// Pasos: 1) para i de 1 a arr.length() - 1: clave := arr[i], j := i - 1;
// 2) mientras j >= 0 y arr[j] > clave: arr[j + 1] := arr[j], j -= 1;
// 3) arr[j + 1] := clave.
function insertionSort(int[] arr) {
    foreach int i in 1 ... arr.length() - 1 {
        int key = arr[i];
        int j = i - 1;
        while j >= 0 && arr[j] > key {
            arr[j + 1] = arr[j];
            j -= 1;
        }
        arr[j + 1] = key;
    }
}

// Ordena con `n` cubetas sobre [0, max_val], inserción propia en cada cubeta
// y concatenación; O(n^2) en el peor caso.
// Pasos: 1) arr ausente -> (); 2) n := arr.length(), y n <= 1 devuelve arr;
// 3) max_val := maximum(arr); 4) n cubetas vacías; 5) para cada x:
// índice := floor(x * n / (max_val + 1)), agregar x a esa cubeta; 6) inserción
// propia en cada cubeta y concatenación en la salida; 7) devolver la salida.
public function bucketSort(int[]? arr) returns int[]? {
    if arr is () {
        return ();
    }
    int n = arr.length();
    if n <= 1 {
        // Copia: la salida es nueva también para 0 o 1 elementos.
        return arr.clone();
    }
    int max_val = maximum(arr);
    int[][] buckets = [];
    foreach int i in 0 ... n - 1 {
        buckets.push([]);
    }
    foreach int x in arr {
        int index = bucketIndex(x, n, max_val);
        buckets[index].push(x);
    }
    int[] result = [];
    foreach int[] bucket in buckets {
        insertionSort(bucket);
        result.push(...bucket);
    }
    return result;
}

// Ordena en el sitio con inserción y brechas por mitades
// (gap = floor(gap / 2)); O(n^2) en el peor caso, O(1) auxiliar y sin copia:
// ordena la secuencia recibida y devuelve la misma; () es la entrada ausente.
// Pasos: 1) arr ausente -> (); 2) n := arr.length(), gap := n / 2;
// 3) mientras gap > 0: para i de gap a n - 1: temp := arr[i], j := i; mientras
// j >= gap y arr[j - gap] > temp: arr[j] := arr[j - gap], j -= gap;
// arr[j] := temp; después gap := gap / 2; 4) devolver arr.
public function shellSort(int[]? arr) returns int[]? {
    if arr is () {
        return ();
    }
    int n = arr.length();
    int gap = n / 2;
    // Con n <= 1, gap es 0: el bucle no se ejecuta y se devuelve la misma
    // secuencia recibida, como en el resto de los casos.
    while gap > 0 {
        foreach int i in gap ... n - 1 {
            int temp = arr[i];
            int j = i;
            while j >= gap && arr[j - gap] > temp {
                arr[j] = arr[j - gap];
                j -= gap;
            }
            arr[j] = temp;
        }
        gap = gap / 2;
    }
    return arr;
}

// Ordena con una tabla de conteo acumulado de tamaño k = max_val + 1 y
// colocación estable leída de derecha a izquierda; Θ(n + k) para n >= 2.
// Devuelve una secuencia nueva sin modificar la entrada.
// Pasos: 1) arr ausente -> (); 2) n := arr.length(), y n <= 1 devuelve una
// copia; 3) max_val := maximum(arr); 4) count := k = max_val + 1 contadores
// a 0; 5) para cada x: count[x] += 1; 6) para i de 1 a max_val:
// count[i] += count[i - 1] (fin exclusivo de cada grupo); 7) de derecha a
// izquierda, para conservar la estabilidad: output[count[arr[i]] - 1] :=
// arr[i], count[arr[i]] -= 1; 8) devolver output.
public function countingSort(int[]? arr) returns int[]? {
    if arr is () {
        return ();
    }
    int n = arr.length();
    if n <= 1 {
        return arr.clone();
    }
    int max_val = maximum(arr);
    // La tabla es de k = max_val + 1 celdas, calculada en decimal para no
    // desbordar `int`. Si k no cabe en `int` o no hay memoria para la tabla,
    // falla el propio runtime (conversión, longitud del array o memoria): la
    // entrada es válida y () queda reservado para la ausencia.
    decimal kd = <decimal>max_val + <decimal>1;
    int k = <int>kd;
    int[] count = [];
    count.setLength(k);
    foreach int x in arr {
        count[x] += 1;
    }
    foreach int i in 1 ... max_val {
        count[i] += count[i - 1];
    }
    int[] output = [];
    output.setLength(n);
    int i = n - 1;
    while i >= 0 {
        // De derecha a izquierda: los iguales conservan su orden.
        output[count[arr[i]] - 1] = arr[i];
        count[arr[i]] -= 1;
        i -= 1;
    }
    return output;
}

// Una pasada estable de counting sort por el dígito div(x, exp) mod 10, con
// tabla de 10 contadores; apoyo de radixSort.
// Pasos: 1) count := 10 contadores a 0; 2) para cada x:
// digit := div(x, exp) mod 10, count[digit] += 1; 3) para i de 1 a 9:
// count[i] += count[i - 1]; 4) de derecha a izquierda:
// digit := div(arr[i], exp) mod 10, output[count[digit] - 1] := arr[i],
// count[digit] -= 1; 5) devolver output.
function countingSortByDigit(int[] arr, int exp) returns int[] {
    int n = arr.length();
    int[] count = [];
    count.setLength(10);
    foreach int x in arr {
        int digit = (x / exp) % 10;
        count[digit] += 1;
    }
    foreach int i in 1 ... 9 {
        count[i] += count[i - 1];
    }
    int[] output = [];
    output.setLength(n);
    int i = n - 1;
    while i >= 0 {
        int digit = (arr[i] / exp) % 10;
        output[count[digit] - 1] = arr[i];
        count[digit] -= 1;
        i -= 1;
    }
    return output;
}

// Ordena dígito a dígito con counting sort estable por dígito, LSD (menos
// significativo primero), base 10; O(n + d(n + b)) con d pasadas y b = 10.
// Devuelve una secuencia nueva sin modificar la entrada.
// Pasos: 1) arr ausente -> (); 2) n := arr.length(), y n <= 1 devuelve una
// copia; 3) max_val := maximum(arr); exp := 1; 4) mientras div(max_val, exp) > 0:
// arr := countingSortByDigit(arr, exp); si exp > div(max_val, 10) terminar;
// exp := exp * 10; 5) devolver arr.
public function radixSort(int[]? arr) returns int[]? {
    if arr is () {
        return ();
    }
    int n = arr.length();
    if n <= 1 {
        return arr.clone();
    }
    int max_val = maximum(arr);
    int exp = 1;
    // `arr` es argumento y no se reasigna: la salida arranca como copia y
    // cada pasada devuelve una secuencia nueva.
    int[] result = arr.clone();
    while max_val / exp > 0 {
        result = countingSortByDigit(result, exp);
        if exp > max_val / 10 {
            break;
        }
        exp *= 10;
    }
    return result;
}
