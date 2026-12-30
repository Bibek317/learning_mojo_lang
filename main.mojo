from std.python import Python, PythonObject

from mathz import double 

def scale(x: Int64) -> Int64:
	return x * 3;

def main() raises:
    var np = Python.import_module("numpy")

    var numbers: PythonObject = [10, 20, 30, 40, 50]

    var array = np.array(numbers)

    print(t"the array is {array}")
    print(array.sum())
    print(array.mean())
    print(array * 2)
    
    var value = scale(50)
    print(t"The results is {double(value)}")