import ballerina/io;
import ballerina/test;

type SortFunction function (int[]? arr) returns int[]?;

type SortCase record {|
    string name;
    int[][] standardInputs;
    int[][] standardOutputs;
|};

// Casos base de ordenamiento de la especificación.
final SortCase[] sortCases = [
    {name: "unordered sequence", standardInputs: [[12, 11, 13, 5, 6, 7]], standardOutputs: [[5, 6, 7, 11, 12, 13]]},
    {name: "sequence with duplicates", standardInputs: [[4, 10, 3, 5, 1, 4]], standardOutputs: [[1, 3, 4, 4, 5, 10]]},
    {name: "all equal", standardInputs: [[5, 5, 5]], standardOutputs: [[5, 5, 5]]},
    {name: "ascending", standardInputs: [[1, 2, 3, 4, 5]], standardOutputs: [[1, 2, 3, 4, 5]]},
    {name: "reverse-ordered sequence", standardInputs: [[9, 8, 7, 6, 5, 4]], standardOutputs: [[4, 5, 6, 7, 8, 9]]},
    {name: "odd and even sized sequences", standardInputs: [[3, 1, 2], [4, 2, 1, 3]], standardOutputs: [[1, 2, 3], [1, 2, 3, 4]]},
    {name: "sequence with negatives", standardInputs: [[0, -5, 7, -2, 3]], standardOutputs: [[-5, -2, 0, 3, 7]]},
    {name: "two elements", standardInputs: [[2, 1], [1, 2], [1, 1]], standardOutputs: [[1, 2], [1, 2], [1, 1]]},
    {name: "repeated negatives", standardInputs: [[-1, 0, -1]], standardOutputs: [[-1, -1, 0]]},
    {name: "single element and empty", standardInputs: [[1], []], standardOutputs: [[1], []]}
];

final int[] absentProbeZero = [0];
final int[] absentProbeNegative = [-1];

// Secuencias de referencia para verificar las invariantes del LLRB tras cada inserción.
final int[][] treeInputs = [
    [1, 2],
    [3, 2, 1],
    [3, 1, 2],
    [1, 2, 3, 4, 5, 6, 7],
    [7, 6, 5, 4, 3, 2, 1],
    [2, 2, 1, 3, 2]
];

final string[] treeNames = [
    "left rotation [1, 2]",
    "right rotation and colors [3, 2, 1]",
    "combined rotations [3, 1, 2]",
    "propagation [1..7]",
    "reverse propagation [7..1]",
    "counters [2, 2, 1, 3, 2]"
];

final int[][] heapInputs = [
    [12, 11, 13, 5, 6, 7],
    [4, 10, 3, 5, 1, 4],
    [3, 1, 2],
    [4, 2, 1, 3],
    [0, -5, 7, -2, 3],
    [1, 2, 3, 4, 5]
];

@test:BeforeSuite
function beforeSuiteFunc() {
    io:println("Starting efficient_sort test suite...");
}

// Ejecutor compartido: valida cada caso sobre copias aisladas.
function runSortCases(SortFunction sorter, string subject) {
    foreach SortCase sortCase in sortCases {
        foreach int i in 0 ..< sortCase.standardInputs.length() {
            int[] input = sortCase.standardInputs[i].clone();
            int[] standardOutput = sortCase.standardOutputs[i];
            int[]? result = sorter(input);
            string label = string `${subject} ${sortCase.name} #${i}`;
            test:assertTrue(result is int[], label + " should return a present sequence");
            if result is int[] {
                test:assertEquals(result.length(), standardOutput.length(), label + " should preserve length");
                test:assertEquals(result, standardOutput, label + " should be sorted ascending with all duplicates");
            }
        }
    }
}

function assertSameContainer(SortFunction sorter, string subject) {
    foreach SortCase sortCase in sortCases {
        foreach int i in 0 ..< sortCase.standardInputs.length() {
            int[] input = sortCase.standardInputs[i].clone();
            int[]? result = sorter(input);
            string label = string `${subject} ${sortCase.name} #${i}`;
            test:assertTrue(result is int[] && result === input, label + " should return the same sequence");
            test:assertEquals(input, sortCase.standardOutputs[i], label + " should hold the sorted output in place");
        }
    }
}

function assertNewContainer(SortFunction sorter, string subject) {
    foreach SortCase sortCase in sortCases {
        foreach int i in 0 ..< sortCase.standardInputs.length() {
            int[] input = sortCase.standardInputs[i].clone();
            int[]? result = sorter(input);
            string label = string `${subject} ${sortCase.name} #${i}`;
            test:assertTrue(result is int[] && result !== input, label + " should return a different container");
            test:assertEquals(input, sortCase.standardInputs[i], label + " should not modify its input");
        }
    }
}

function assertAbsent(SortFunction sorter, string subject) {
    test:assertEquals(sorter(()), (), subject + " should return absent for absent input");
    int[] empty = [];
    int[]? emptyResult = sorter(empty);
    test:assertTrue(emptyResult is int[], subject + " should return present empty for []");
    test:assertEquals(emptyResult, [], subject + " should return [] for []");
    int[]? zeroResult = sorter(absentProbeZero.clone());
    test:assertEquals(zeroResult, [0], subject + " should keep [0] distinct from absent");
    int[]? negativeResult = sorter(absentProbeNegative.clone());
    test:assertEquals(negativeResult, [-1], subject + " should keep [-1] distinct from absent");
}

@test:Config {}
function testQuickSortCases() {
    runSortCases(quickSort, "quickSort");
}

@test:Config {}
function testMergeSortCases() {
    runSortCases(mergeSort, "mergeSort");
}

@test:Config {}
function testHeapSortCases() {
    runSortCases(heapSort, "heapSort");
}

@test:Config {}
function testRedBlackTreeSortCases() {
    runSortCases(redBlackTreeSort, "redBlackTreeSort");
}

@test:Config {}
function testQuickSortOwnership() {
    assertSameContainer(quickSort, "quickSort");
}

@test:Config {}
function testHeapSortOwnership() {
    assertSameContainer(heapSort, "heapSort");
}

@test:Config {}
function testMergeSortOwnership() {
    assertNewContainer(mergeSort, "mergeSort");
}

@test:Config {}
function testRedBlackTreeSortOwnership() {
    assertNewContainer(redBlackTreeSort, "redBlackTreeSort");
}

@test:Config {}
function testQuickSortAbsent() {
    assertAbsent(quickSort, "quickSort");
}

@test:Config {}
function testMergeSortAbsent() {
    assertAbsent(mergeSort, "mergeSort");
}

@test:Config {}
function testHeapSortAbsent() {
    assertAbsent(heapSort, "heapSort");
}

@test:Config {}
function testRedBlackTreeSortAbsent() {
    assertAbsent(redBlackTreeSort, "redBlackTreeSort");
}

// Invariantes del heap: `padre >= hijos` en los primeros `n` elementos.
function heapViolation(int[] arr, int n) returns string? {
    foreach int i in 0 ..< n {
        int left = 2 * i + 1;
        int right = 2 * i + 2;
        if left < n && arr[i] < arr[left] {
            return string `parent ${i} should be >= left child ${left}`;
        }
        if right < n && arr[i] < arr[right] {
            return string `parent ${i} should be >= right child ${right}`;
        }
    }
    return ();
}

// Sufijo ordenado desde `active` y todo valor del prefijo `<=` inicio del sufijo.
function suffixViolation(int[] arr, int active) returns string? {
    foreach int i in active ..< arr.length() - 1 {
        if arr[i] > arr[i + 1] {
            return string `suffix should be sorted at index ${i}`;
        }
    }
    if active > 0 && active < arr.length() {
        foreach int i in 0 ..< active {
            if arr[i] > arr[active] {
                return string `prefix value at ${i} should be <= suffix start`;
            }
        }
    }
    return ();
}

@test:Config {}
function testHeapInvariants() {
    foreach int[] heapInput in heapInputs {
        int[] arr = heapInput.clone();
        int n = arr.length();
        string label = string `heap ${heapInput.toString()}`;
        heapBuild(arr);
        test:assertEquals(heapViolation(arr, n), (), label + " should satisfy parent >= children after build");
        test:assertEquals(arr.length(), n, label + " should keep its length after build");
        int active = n;
        while active > 1 {
            int last = active - 1;
            int tmp = arr[0];
            arr[0] = arr[last];
            arr[last] = tmp;
            active = last;
            siftDown(arr, active, 0);
            test:assertEquals(heapViolation(arr, active), (), label + string ` should satisfy parent >= children with ${active} active`);
            test:assertEquals(suffixViolation(arr, active), (), label + string ` should keep sorted suffix with ${active} active`);
        }
        test:assertEquals(arr, heapInput.clone().sort(), label + " should end sorted ascending");
    }
}

// Invariantes del LLRB: devuelve `[alturaNegra, sumaContadores]` o el fallo detectado.
function treeCheck(RedBlackNode? node, int? lower, int? upper, boolean parentRed) returns [int, int]|string {
    if node is () {
        return [1, 0];
    }
    if lower is int && node.key <= lower {
        return string `key ${node.key} should be > ancestor bound ${lower}`;
    }
    if upper is int && node.key >= upper {
        return string `key ${node.key} should be < ancestor bound ${upper}`;
    }
    if node.count <= 0 {
        return string `key ${node.key} should have a positive count`;
    }
    if node.red && parentRed {
        return string `key ${node.key} should not be red below a red parent`;
    }
    RedBlackNode? right = node.right;
    if right is RedBlackNode && right.red {
        return string `key ${node.key} should not have a red right link`;
    }
    [int, int]|string leftResult = treeCheck(node.left, lower, node.key, node.red);
    if leftResult is string {
        return leftResult;
    }
    [int, int]|string rightResult = treeCheck(node.right, node.key, upper, node.red);
    if rightResult is string {
        return rightResult;
    }
    if leftResult[0] != rightResult[0] {
        return string `key ${node.key} should have equal black height on both sides`;
    }
    int ownBlack = node.red ? 0 : 1;
    return [leftResult[0] + ownBlack, leftResult[1] + rightResult[1] + node.count];
}

@test:Config {}
function testRedBlackTreeInvariants() {
    foreach int i in 0 ..< treeInputs.length() {
        int[] treeInput = treeInputs[i];
        string label = string `tree ${treeNames[i]}`;
        RedBlackNode? root = ();
        int inserted = 0;
        foreach int value in treeInput {
            root = llrbInsert(root, value);
            inserted += 1;
            test:assertTrue(root is RedBlackNode, label + string ` should have a root after ${inserted} insertions`);
            if root is RedBlackNode {
                root.red = false;
                [int, int]|string treeResult = treeCheck(root, (), (), false);
                test:assertTrue(treeResult is [int, int], label + string ` should satisfy invariants after ${inserted} insertions`);
                if treeResult is [int, int] {
                    test:assertEquals(treeResult[1], inserted, label + string ` should have counts summing to ${inserted}`);
                }
            }
        }
        int[] emitted = [];
        appendInOrder(root, emitted);
        test:assertEquals(emitted, treeInput.clone().sort(), label + " should emit sorted in-order with duplicates");
    }
}
