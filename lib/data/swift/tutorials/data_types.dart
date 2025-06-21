const data_types_in_swift = '''
While developing programs in any programming language, the utilization of variables is necessary for storing data. Variables are nothing but reserved memory locations to store data. This means that when we create a variable, we reserve some amount of space in memory.

Subsequently, when desiring to store data in the variable we can enter data of any type such as string, character, wide character, integer, floating point, Boolean, etc. Based on the data type of a variable, the operating system allocates memory and decides what can be stored in the reserved memory.

## Built-in Data Types in Swift

Swift offers the programmer a rich assortment of built-in data types, also known as primitive data types. They represent the basic values and are directly supported by the Swift language. Swift provides seven types of built-in data types and they are −

| Datatype Name | Description |
| --- | --- |
| Int or Uint | This is used for whole numbers. More specifically, you can use Int32, Int64 to define 32 or 64-bit signed integers, whereas UInt32 or UInt64 to define 32 or 64-bit unsigned integer variables. For example, 42 and -23. |
| Float | This is used to represent a 32-bit floating-point number and numbers with smaller decimal points. For example, 3.14159, 0.1, and -273.158. |
| Double | This is used to represent a 64-bit floating-point number and is used when floating-point values must be very large. For example, 3.14159, 0.1, and -273.158. |
| Bool | This represents a Boolean value which is either true or false. |
| String | This is an ordered collection of characters. For example, "Hello, World!" |
| Character | This is a single-character string literal. For example, "C" |
| Optional | This represents a variable that can hold either a value or no value. |

## Bound Values

The following table shows the data type, how much memory it takes to store the value in memory, and what is the maximum and minimum values that can be stored in such types of variables.

| Type | Typical Bit Width | Typical Range |
| --- | --- | --- |
| Int8 | 1 byte | -127 to 127 |
| UInt8 | 1 byte | 0 to 255 |
| Int32 | 4 bytes | -2147483648 to 2147483647 |
| UInt32 | 4 bytes | 0 to 4294967295 |
| Int64 | 8 bytes | -9223372036854775808 to 9223372036854775807 |
| UInt64 | 8 bytes | 0 to 18446744073709551615 |
| Float | 4 bytes | 1.2E-38 to 3.4E+38 (~6 digits) |
| Double | 8 bytes | 2.3E-308 to 1.7E+308 (~15 digits) |

## User-Defined Data Types in Swift

User-defined data types allow us to create customized data types according to their requirements. They provide more flexibility and abstraction. Following are some user-defined data types supported by Swift −

| Type Name | Description |
| --- | --- |
| Structures(struct) | They are value types; means they can have copied when passed around in the program. They are good for representing simple data structure. |
| Class | They are reference types; means they are passed as a reference. They are good for complex data models and objects. |
| Enumerations(Enum) | They are used to define a group of related values. They are good at representing finite set. |
| Protocols | They define a blueprint for methods and properties that is good for a particular task or piece of functionality. |

## Defining Data Types
Defining a data type is a process in which we specify what type of data will be stored in the variable. As we know, Swift supports two types of data - built-in and user-defined data types. So we will see how to define built-in data types −

### Syntax

Following is the syntax of the built-in data type −
```

var name : dataType \= Value

```

Now we will see how to define user-defined data types −

### Syntax

Following is the syntax of the user-defined data type −
```

struct Student {
   var name: String
   var age: Int
}

var myData \= Student(name: "Mona", age: 23)

```

## Type Safety in Swift

Swift is a type-safe language. It means that if a variable of your program expects a String, you can't pass int in it by mistake because Swift performs type-checks while compiling your code and displays an error message if it finds any type mismatch.

However, this does not imply that you have to specify the type of every variable or constant. Swift applies type inference which automatically determines the type of the variable or constant if it is not specified explicitly.

## Type Inference in Swift

Type inference is a special feature of Swift language; it allows the compiler to automatically deduce the type of the given expression at the time of compilation. It means you do not need to explicitly define the type of the variable at the time of declaration and still Swift will provide string type safety.

It is useful when you declare a constant or variable with its initial value.
''';