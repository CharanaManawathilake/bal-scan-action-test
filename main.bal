import ballerina/io;

function getResult() returns int|error => 1;

function unusedParameter(int used, int unused) returns int { // ballerina:2
    return used;
}

public function publicHelper() returns int { // ballerina:3
    return 1;
}

public class Counter { // ballerina:5
    private int count = 0;
    private string unusedField = "x"; // ballerina:11

    public function get() returns int { // ballerina:4
        return self.count;
    }
}

public type Shape object { // ballerina:6
    public function area() returns float;
};

public function main() {
    int result = checkpanic getResult(); // ballerina:1
    boolean alwaysTrue = result <= int:MAX_VALUE; // ballerina:7
    boolean alwaysFalse = result > int:MAX_VALUE; // ballerina:8
    boolean sameValue = alwaysTrue || false; // ballerina:9
    int x = 10;
    x = x; // ballerina:10
    foreach int i in 10 ..< 1 { // ballerina:12
        x += i;
    }
    Counter c = new;
    io:println(unusedParameter(result, x), publicHelper(), c.get(), alwaysFalse, sameValue);
}

// One issue for each core rule of 1.0.0, ballerina:1 to ballerina:12 (single-files/core-rules without the
// ballerina:13 and ballerina:14 lines, which 1.0.0 does not have).
