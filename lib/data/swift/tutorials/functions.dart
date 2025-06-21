const functions_in_swift = '''
A function is a set of statements organized together to perform a specific task. A Swift function can be as simple as a simple C function to as complex as an Objective C language function. It allows us to pass local and global parameter values inside the function calls. Also, we can define a function inside another function to encapsulate its functionality inside another function.

Function plays an important role in structuring code, modularity and increasing code readability. They also provide various features such as parameter labels, default parameter values, variadic parameters, and multiple return types.

## Function Definition in Swift

In Swift, a function is defined by the "**func**" keyword. When a function is newly defined, it may take one or several values as input 'parameters' to the function and it will process the functions in the main body and pass back the values to the functions as output 'return types'.

Every function has a function name, which describes the task that the function performs. To use a function, you "call" that function with its name and pass input values (known as arguments) that match the types of the function's parameters. Function parameters are also called as 'tuples'.

A function's arguments must always be provided in the same order as the function's parameter list and the return values are followed by ->.

### Syntax

Following is the syntax for creating a function −
```
func funcname(Parameters) \-> returntype {
   Statement1
   Statement2
   \---
   Statement N
   return parameters
}
```
### Example

Swift program to demonstrate how to create a function.
```
// Function with return type
func student(name: String) \-> String {
   return name
}

print(student(name: "First Program"))
print(student(name:"About Functions"))
```
#### Output

It will produce the following output −

> First Program 
>
> About Functions

## Calling a Function in Swift

Calling a function means executing the set of statements present inside the function. We can call a function through its name and at the time of calling it is necessary to provide all the arguments (if available).

Let us suppose we defined a function called 'display' to Consider for example to display the numbers a function with function name 'display' is initialized first with argument 'no1' which holds integer data type.

Then the argument 'no1' is assigned to argument 'a' which hereafter will point to the same data type integer. Now the argument 'a' is returned to the function. Here display() function will hold the integer value and return the integer values every time the function is invoked.

### Syntax

Following is the syntax for calling a function −
```
funcName(parameters)
```
### Example

Swift program to demonstrate how to call a function.
```
// Creating function
func display(no1: Int) \-> Int {
   let a \= no1
   return a
}

// Calling function
print(display(no1: 100))
print(display(no1: 200))
```
#### Output

It will produce the following output −

> 100
>
> 200

## Type of Function Parameters in Swift

Parameters are the variables that are specified in the function declaration to get input when the function is called. Or they allow us to pass values to the function at the time of calling and can perform operations on those values. They are always specified inside the function along with the label, type and value(if available). Swift function supports the following types of parameters −

*   Regular Parameters
*   Varadic Parameters
*   In-Out parameters

Let us discuss all types of parameters in detail.

## Regular Parameters

Regular parameters are the most commonly used parameters in the function. They allow us to perform basic operations according to the specified value. A function can have a single or multiple regular parameters. Each regular parameter has its argument label, and explicit type and they are separated by comma.

We can also specify the default value in the regular parameter, which means if we omit that parameter while calling that function, then the default value present in that parameter will used.

#### Syntax

Following is the syntax for regular parameters −
```
func funcname(name1: Type, name2:Type \= defualtValue) \-> returntype {
   Statement
   return value
}
```

## Variadic Parameters

Swift provide a special type of parameter named a varadic parameter. The variadic parameter allows us to accept multiple input values of the same type in the function. This parameter is useful when we want to pass an arbitrary number of values of the same type inside the function without specifying the exact count of the values.

A single function can contain multiple variadic parameters and after the first variadic parameter, the next variadic parameters must contain argument labels to distinguish them. The values passed inside the variadic parameters are available as an array in the function. A variadic parameter is not marked as inout.

#### Syntax

Following is the syntax for variadic parameters −
```
func funcname(\_name1: Type, name2:Type, name3: Type) \-> returntype
{
   Statement
   return value
}
```

## In-Out Parameter

In-Out parameters in Swift provide the functionality to retain the parameter values even though their values are modified after the function call. At the beginning of the function parameter definition, '**inout**' keyword is declared to retain the member values.

It derives the keyword 'inout' since its values are passed 'in' to the function and its values are accessed and modified by its function body and it is returned back 'out' of the function to modify the original argument. The in-out parameter does not contain a default value.

Variables are only passed as an argument for in-out parameters since their values alone are modified inside and outside the function. Hence no need to declare strings and literals as in-out parameters. '&' before a variable name refers to that we are passing the argument to the in-out parameter.

#### Syntax

Following is the syntax for In-Out parameters −
```
func funcname(\_name1: inout Type, \_name2: inout Type) \-> returntype
{
   Statement
   return value
}
```
## Parameters and Return Values in Swift

Swift provides flexible function parameters and its return values from simple to complex values. We can create functions in various forms such as −

*   Function with parameters
    
*   Function without parameters
    
*   Function with return type
    
*   Function without return type
    
*   Function with optional return type
''';