import ballerina/test;

type SortFn function (int[]? arr) returns int[]?;

final int[] countingInput1 = [4, 2, 2, 8, 3, 3, 1];
final int[] countingOutput1 = [1, 2, 2, 3, 3, 4, 8];
final int[] radixInput1 = [170, 45, 75, 90, 802, 24, 2, 66];
final int[] radixOutput1 = [2, 24, 45, 66, 75, 90, 170, 802];
final int[] shellInput1 = [12, 34, 54, 2, 3];
final int[] shellOutput1 = [2, 3, 12, 34, 54];
final int[] countingInput2 = [0, 0, 1, 0];
final int[] countingOutput2 = [0, 0, 0, 1];
final int[] bucketInput1 = [8, 2, 4, 1];
final int[] bucketOutput1 = [1, 2, 4, 8];
final int[] bucketInputEqual = [5, 5, 5, 5];
final int[] bucketOutputEqual = [5, 5, 5, 5];
final int[] bucketInputSparse = [2, 1, 0, 16];
final int[] bucketOutputSparse = [0, 1, 2, 16];
final int[] bucketRadixInput = [1000, 0, 10, 1000];
final int[] bucketRadixOutput = [0, 10, 1000, 1000];
final int[] radixInputDigits = [21, 12, 11];
final int[] radixOutputDigits = [11, 12, 21];
final int[] radixInputZeros = [0, 0];
final int[] radixOutputZeros = [0, 0];
final int[] shellInputGaps = [4, 0, 5, 1, 6, 2, 7, 3];
final int[] shellOutputGaps = [0, 1, 2, 3, 4, 5, 6, 7];
final int[] emptyInput = [];
final int[] emptyOutput = [];
final int[] singleInput = [5];
final int[] singleOutput = [5];
final int[] commonInput = [3, 0, 3, 1];
final int[] commonOutput = [0, 1, 3, 3];

function assertSorts(SortFn fn, string subject, string caseName, int[] input, int[] expected) {
    int[]? actual = fn(input.clone());
    test:assertEquals(actual, expected, string `${subject} should sort ${caseName}`);
}

function assertAllSort(string caseName, int[] input, int[] expected) {
    assertSorts(bucketSort, "bucketSort", caseName, input, expected);
    assertSorts(shellSort, "shellSort", caseName, input, expected);
    assertSorts(countingSort, "countingSort", caseName, input, expected);
    assertSorts(radixSort, "radixSort", caseName, input, expected);
}

@test:Config {}
function testCountingSort() {
    assertSorts(countingSort, "countingSort", "[4,2,2,8,3,3,1]", countingInput1, countingOutput1);
    assertSorts(countingSort, "countingSort", "[0,0,1,0]", countingInput2, countingOutput2);
}

@test:Config {}
function testRadixSort() {
    assertSorts(radixSort, "radixSort", "[170,45,75,90,802,24,2,66]", radixInput1, radixOutput1);
    assertSorts(radixSort, "radixSort", "[1000,0,10,1000]", bucketRadixInput, bucketRadixOutput);
    assertSorts(radixSort, "radixSort", "[21,12,11]", radixInputDigits, radixOutputDigits);
    assertSorts(radixSort, "radixSort", "[0,0]", radixInputZeros, radixOutputZeros);
}

@test:Config {}
function testShellSort() {
    assertSorts(shellSort, "shellSort", "[12,34,54,2,3]", shellInput1, shellOutput1);
    assertSorts(shellSort, "shellSort", "[4,0,5,1,6,2,7,3]", shellInputGaps, shellOutputGaps);
}

@test:Config {}
function testBucketSort() {
    assertSorts(bucketSort, "bucketSort", "[8,2,4,1]", bucketInput1, bucketOutput1);
    assertSorts(bucketSort, "bucketSort", "[5,5,5,5]", bucketInputEqual, bucketOutputEqual);
    assertSorts(bucketSort, "bucketSort", "[2,1,0,16]", bucketInputSparse, bucketOutputSparse);
    assertSorts(bucketSort, "bucketSort", "[1000,0,10,1000]", bucketRadixInput, bucketRadixOutput);
}

@test:Config {}
function testEmptyAndSingle() {
    assertAllSort("empty []", emptyInput, emptyOutput);
    assertAllSort("single [5]", singleInput, singleOutput);
}

@test:Config {}
function testCommonInput() {
    assertAllSort("[3,0,3,1]", commonInput, commonOutput);
}

@test:Config {}
function testAbsentInput() {
    int[]? absentInput = ();
    test:assertEquals(bucketSort(absentInput), (), "bucketSort should return failure indicator () for absent input");
    test:assertEquals(shellSort(absentInput), (), "shellSort should return failure indicator () for absent input");
    test:assertEquals(countingSort(absentInput), (), "countingSort should return failure indicator () for absent input");
    test:assertEquals(radixSort(absentInput), (), "radixSort should return failure indicator () for absent input");
    int[]? emptyResult = bucketSort(emptyInput.clone());
    test:assertNotEquals(emptyResult, (), "bucketSort should distinguish empty input from absent");
}
