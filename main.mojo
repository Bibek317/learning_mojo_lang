from std.python import Python, PythonObject
from std.reflection import reflect_fn
from std.collections import Optional 

from mathz import double 

def scale(x: Int64) -> Int64:
	return x * 3;

def divide(a: Int, b: Int) raises -> Int:
    if b == 0:
        raise Error("Division by zero")

    return a // b
    
    
trait Printable:
   def show(self):
      pass

struct Student(Printable):
   var name: String 
   var age:Int8
    
   def __init__(out self, name:String, age:Int8): 
       self.name = name 
       self.age = age
       
   def show(self):
      print(t"my name is {self.name} and I'm {self.age} years old")    
    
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
    print(t"name of function is {reflect_fn[divide].linkage_name()}")
    
    var a = Optional(50)
    print(a)
    
    var arr = [1,2,3,5,5]
    print(arr)
    
    
    