const basic_syntax_of_swift = '''
Swift is a powerful and expressive language to develop applications for Apples devices. It is designed to be easy to read, write and maintain. It also supports object-oriented and functional programming paradigms.

# Syntax

Its syntaxes are much more clear, concise and easy to read. Now let us now see the basic structure of a Swift program, so that it will be easy for you to understand the basic building blocks of the Swift programming language.

```

/\* My first Swift program \*/
var myString \= "Hello, World!"

print(myString)

```

Following is the output of the above program −

>Hello, World!

Now let us learn what are the basic syntaxes and how you can use them in your Swift program.

## Import Statement

You can use the **import** statement to import any Objective-C framework or C library) or Swift library directly into your Swift program. For example, the import cocoa statement makes all Cocoa libraries, APIs, and runtimes that form the development layer for all of OS X, available in Swift. Cocoa is implemented in Objective-C, which is a superset of C, so it is easy to mix C and even C++ into your Swift applications.

### Syntax

Following is the syntax of the import statement −
```


import frameworkName or LibraryName

```

### Example

```

import Foundation

```

## Tokens

A Swift program consists of various tokens. A token is the smallest unit of the program which is used to build the blocks of Swift programs. They can be either a keyword, an identifier, a constant, a string literal, or a symbol.

### Example

Swift program to demonstrate the use of tokens. Here the program contains 10 tokens such as import, Foundation, var, myString, etc.

```

import Foundation
var myString = 34
print(myString)

```
#### Output

>34

## Semicolons

In Swift, semicolons after each statement are optional. It is totally up to your choice whether you want or not to type a semicolon (;) after each statement in your code, the compiler does not complain about it.

However, if you are using multiple statements in the same line, then it is required to use a semicolon as a delimiter, otherwise, the compiler will raise a syntax error.

### Example

Swift program to demonstrate the use of semicolons in a single line.

```

// Separating multiple statements using semicolon
var myString \= "Hello, World!"; print(myString)

```

#### Output

>Hello, World!

## Identifiers

A Swift identifier is a name used to identify a variable, function, or any other user-defined item. An identifier name must start with the alphabet A to Z or a to z or an underscore \_ followed by zero or more letters, underscores, and digits (0 to 9).

Swift does not allow special characters such as @, \$, and % within identifiers. Swift is a **case-sensitive** programming language, so Manpower and manpower are two different identifiers in Swift.

### Example

Following are some valid identifiers in Swift −

>Azad       zara    abc   move\_name  a\_123
>myname50   \_temp   j     a23b9      retVal

## Keywords

Keywords are the special pre-defined words available in Swift that have some special meaning and functionality. They are also known as reserved words. These reserved words may not be used as constants, variables or any other identifier names unless they're escaped with backticks(\`).

For example, class is not a valid identifier, but \`class\` is valid. They are commonly designed to define the structure and behaviour of the programs. Swift supports the following keywords −

### Keywords used in declarations

The following are Keywords used in declarations

>Class 	deinit 	Enum 	extension
>
>Func 	import 	Init 	internal
>
>Let 	operator 	private 	protocol
>
>public 	static 	struct 	subscript
>
>typealias 	var 	

### Keywords used in statements

The following are Keywords used in statements

>break 	case 	continue 	default
>
>do 	else 	fallthrough 	for
>
>if 	in 	return 	switch
>
>where 	while

### Keywords used in expressions and types

The following are Keywords used in expressions and types

>as 	dynamicType 	false 	is
>
>nil 	self 	Self 	super
>
>true 	_COLUMN_ 	_FILE_ 	_FUNCTION_
>
>_LINE_

### Keywords used in particular contexts

The following are Keywords used in particular contexts

 >associativity 	convenience 	dynamic 	didSet
 >
 >final 	get 	infix 	inout
 >
 >lazy 	left 	mutating 	none
 >
 >nonmutating 	optional 	override 	postfix
 >
 >precedence 	prefix 	Protocol 	required
 >
 >right 	set 	Type 	unowned
 >
 >weak 	willSet

''';