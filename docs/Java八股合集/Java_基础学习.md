# Java0_基础部分 

9.18

## JDK vs JVM vs JRE

在Java编程中，JDK、JVM和JRE是三个密切相关的概念，它们共同构成了Java的运行和开发环境。

### 1. **JDK (Java Development Kit)** - Java开发工具包
**JDK** 是用于开发Java应用程序的工具包，包含编写、编译、调试和运行Java程序所需的所有工具。开发人员使用JDK来编写和运行Java代码。

JDK 包含：
- **编译器（javac）**：用于将Java源代码（`.java`文件）编译为字节码（`.class`文件）。
- **JVM（Java虚拟机）**：用于执行编译后的字节码。
- **JRE（Java运行时环境）**：JDK包含了完整的JRE用于运行Java应用程序。
- **工具**：如`javadoc`、`jar`（用于打包应用）等开发工具。

JDK 是面向开发人员的，任何想要编写Java代码的人都需要安装JDK。

### 2. **JVM (Java Virtual Machine)** - Java虚拟机
**JVM** 是Java的核心组件之一，用于执行Java字节码。它提供了一种跨平台的执行环境，使Java程序可以在不同的操作系统上运行而无需修改代码。JVM将编译后的字节码翻译成机器码，并且在运行时负责内存管理、垃圾回收等任务。

JVM 的主要任务：
- **执行字节码**：JVM将Java编译器生成的字节码翻译为机器指令，并在不同的操作系统上执行。
- **垃圾回收**：自动管理内存，清理不再使用的对象。
- **跨平台性**：通过JVM，Java实现了“编写一次，运行到处”的理念。

JVM本身是与平台相关的，因为它需要根据不同的操作系统翻译成相应的机器代码。

### 3. **JRE (Java Runtime Environment)** - Java运行时环境
**JRE** 是Java程序的运行环境，它包含JVM和Java类库，但不包含编译器，因此只适合运行而不适合开发。JRE 提供了Java程序所需的类库、Java虚拟机和其他一些文件，确保Java应用可以顺利运行。

JRE 包括：
- **JVM**：用于执行字节码。
- **Java类库**：如`java.lang`、`java.util`等类库，提供了运行时支持。
- **支持文件**：JRE中还包含其他支持文件，用于提供Java应用所需的环境。

如果你只想运行Java程序而不是编写或编译代码，那么安装JRE就足够了。

![image-20240918150059254](./Java_基础学习/image-20240918150059254.png)





## java开发注意

![image-20240918152140784](./Java_基础学习/image-20240918152140784.png)

![image-20240918153544542](./Java_基础学习/image-20240918153544542.png)

### main 方法必须在类中定义

Java 和 C++ 的 `main` 方法之间的差异主要源于它们的编程理念和设计思路的不同。下面解释了为什么 Java 的 `main` 方法必须在类中定义，并与 C++ 的实现方式进行比较。

#### 1. **Java 是纯粹的面向对象语言**
Java 的设计理念是**一切皆对象**，这意味着所有的代码必须在类中定义。即使是`main`方法，它是程序的入口点，也必须在类中定义。

```java
public class Main {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```

- 在Java中，`main`方法是静态方法，属于类而不属于某个具体对象。当Java虚拟机（JVM）启动时，它会加载包含`main`方法的类，并执行该方法来启动程序。
- Java通过类加载机制管理所有程序组件，因此`main`方法必须是类的一部分，才能被JVM识别和执行。

#### 2. **C++ 是面向对象和过程式的混合语言**
与Java不同，C++是一种**混合式语言**，既支持面向对象编程，也支持过程式编程。因此，C++允许你在类之外定义`main`函数。

```cpp
#include <iostream>
using namespace std;

int main() {
    cout << "Hello, World!" << endl;
    return 0;
}
```

- 在C++中，`main`是程序的入口点，但它是全局函数，独立于任何类。C++的设计允许你编写过程式代码，因此不需要将所有的逻辑都放在类中。

#### 3. **Java的JVM架构与类加载机制**
Java通过**Java虚拟机（JVM）**运行，JVM依赖类加载器来管理类的加载和执行。在Java程序启动时，JVM会寻找`main`方法所在的类，并通过类加载器加载该类，然后执行`main`方法。

- **静态方法**：由于Java的`main`方法是静态的，JVM无需创建类的实例就可以执行`main`方法。这确保了程序可以从类的静态上下文中启动。
- **跨平台性**：Java的类机制与字节码相结合，使Java程序具备跨平台性。类文件包含必要的元信息，JVM通过加载这些类来解释并运行字节码。

#### 4. **C++ 编译方式与本地执行**
C++代码在编译时生成平台相关的机器代码，由操作系统直接调用`main`函数。由于C++编译生成的可执行文件是与操作系统和硬件绑定的，`main`函数不需要依赖类或任何其他运行时组件。

#### 结论
- **Java**的`main`方法必须在类中定义，因为Java是一个面向对象的语言，依赖于类的结构来运行程序。而且，JVM通过类加载器管理程序的启动过程。
- **C++**支持面向过程的编程，所以`main`函数可以独立存在，不依赖于类的结构。

因此，Java 和 C++ 的不同设计哲学导致了它们在处理程序入口时的差异。Java更强调类和对象的概念，而C++允许更灵活的编程风格，包括面向过程的方式。



### 不是每个类都有 main 方法

在Java中，**并不是每个类都必须有 `main` 方法**。Java的 `main` 方法是程序执行的入口点，它告诉**Java虚拟机（JVM）**从哪里开始运行程序。但是，`main` 方法只需要存在于应用程序的入口类中，其他类不需要包含 `main` 方法。

#### 1. **何时需要 `main` 方法？**
   - 只有当一个类被设计为程序的启动入口时，才需要在该类中定义 `main` 方法。Java程序的执行始于包含 `main` 方法的类。
   - `main` 方法的标准定义如下：
     ```java
     public static void main(String[] args) {
         // 程序的入口点
     }
     ```

#### 2. **普通类不需要 `main` 方法**
   - 在一个Java项目中，通常有许多类负责不同的功能，但大多数类不需要 `main` 方法。例如，数据模型类、工具类、服务类等都不需要 `main` 方法，它们的职责通常是被其他类使用，而不是作为程序的入口点。
   - 这些类的实例可以被 `main` 方法所在的类创建并使用。

#### 3. **多个类的项目结构**
   - 一个Java项目通常由多个类组成，只有一个类包含 `main` 方法，而其他类负责支持不同的功能。
   - 例如：
     ```java
     public class Calculator {
         public int add(int a, int b) {
             return a + b;
         }
     }
     
     public class Main {
         public static void main(String[] args) {
             Calculator calc = new Calculator();
             System.out.println("Result: " + calc.add(5, 3));
         }
     }
     ```
   - 在这个例子中，`Calculator` 类没有 `main` 方法，它只是被 `Main` 类调用来进行加法运算。

#### 4. **测试类中的 `main` 方法**
   - 有时为了测试一个类的功能，开发者会在类中临时添加 `main` 方法，但这仅仅是为了方便调试。最终的项目中，通常只有一个主类包含 `main` 方法。

#### 结论
在Java中，**并不是每个类都必须有 `main` 方法**。`main` 方法仅仅是程序的入口点，通常只需要在一个类中定义，而其他类可以通过 `main` 方法调用来实现特定功能。这与Java的面向对象编程理念一致，类之间通过方法调用和对象实例化来协作。





### 一个源文件中最多只能有**一个** public 类

在Java中，一个源文件中最多只能有**一个 `public` 类**的原因，主要与Java的文件组织和编译机制有关。具体原因如下：

#### 1. **类与文件名的强制一致性**
Java规定，**`public` 类的名称必须与源文件的名称完全相同**。例如，如果类名是 `MyClass`，那么该类必须定义在名为 `MyClass.java` 的文件中。这是为了保持文件系统中的类与代码中的类结构之间的一致性，使得代码更加易于管理和维护。

#### 2. **编译器和包机制的要求**
Java编译器在编译源文件时依赖文件名来确定类名。每个 `public` 类都需要以其类名命名的文件来保存。如果在一个文件中存在多个 `public` 类，那么文件名将无法与所有 `public` 类的名称匹配，因此这是不允许的。

此外，Java的包（package）结构与文件系统的目录结构直接映射，确保 `public` 类的唯一性能够避免命名冲突和文件结构混乱。允许每个文件中只包含一个 `public` 类有助于保持包和类的组织清晰且易于管理。

#### 3. **代码的可维护性**
限制每个源文件中只有一个 `public` 类，有助于提高代码的可维护性和可读性。开发者可以通过文件名轻松确定文件中定义的主要类，从而减少混乱。如果在一个文件中允许多个 `public` 类，代码维护起来会更加复杂，不利于团队协作和大规模项目的管理。

#### 4. **非 `public` 类的灵活性**
Java允许一个源文件中包含多个**非 `public` 类**，这些类可以为主 `public` 类提供支持。非 `public` 类的名称不需要与文件名匹配，编译器仍然会正常处理它们。非 `public` 类只能在同一个包中访问，提供了一定的封装性，允许开发者在一个文件中组织多个紧密相关的类，而不违反文件名规则。

#### 总结：
- **文件名与 `public` 类名必须一致**，这是Java语言规范的一部分。
- 只允许一个 `public` 类有助于保持类结构和文件系统的一致性，确保编译器能够正确识别类。
- 这种限制提升了代码的可维护性、可读性和包管理的清晰度。

通过这种设计，Java能够很好地保持代码结构的整洁和可扩展性。









## 标识符命名规则：

![image-20240918163108022](./Java_基础学习/image-20240918163108022.png)





###  **标识符命名的基本规则**（强制性规则）
这些规则是Java语法要求，必须遵守，否则代码将无法编译：

1. **字符集要求**：
   - 标识符只能由**字母**（大写或小写）、**数字**（0-9）、**下划线（_）**或**美元符号（$）**组成。
   - **不能以数字开头**，即标识符的第一个字符必须是字母、下划线或美元符号。
     - 例如，`myVariable`、`_myVariable`、`$myVariable` 是有效的，而 `1myVariable` 是无效的。
   
2. **区分大小写**：
   - Java中，标识符是**大小写敏感的**。例如，`myVariable` 和 `myvariable` 是两个不同的标识符。

3. **不能使用Java关键字**：
   - 标识符不能使用Java语言的**保留关键字**（如 `class`、`public`、`static`、`int` 等）作为名称。
   - 例如，`class` 不能作为标识符使用，但 `$class` 可以。

4. **长度限制**：
   - Java对标识符的长度没有明确的限制，但过长的标识符会影响代码的可读性，应该尽量避免。



### **标识符的命名规范**（推荐性规范）

这些是社区和官方文档推荐的命名约定，并不是强制要求，但遵循这些规范可以使代码更加一致和易于维护。

#### 1 **类名和接口名**
- **规范**：使用**大驼峰命名法**（PascalCase），即每个单词的首字母大写，单词之间不使用下划线或空格。
- **示例**：
  ```java
  public class MyFirstClass { }
  public interface DataProcessor { }
  ```

#### 2 **方法名和变量名**
- **规范**：使用**小驼峰命名法**（camelCase），即第一个单词首字母小写，后续单词的首字母大写，单词之间不使用下划线或空格。
- **示例**：
  ```java
  public void processData() { }
  int totalCount = 0;
  ```

#### 3 **常量名**
- **规范**：常量（使用 `final` 关键字修饰的变量）应该全部使用**大写字母**，并且使用**下划线**分隔单词。
- **示例**：
  ```java
  public static final int MAX_USERS = 100;
  public static final String DEFAULT_NAME = "Guest";
  ```

#### 4 **包名**
- **规范**：包名应全部使用**小写字母**，并且一般使用公司域名的反向形式作为前缀，避免命名冲突。
- **示例**：
  ```java
  package com.example.myproject;
  package org.openai.utilities;
  ```

#### 5 **局部变量名**
- **规范**：局部变量名遵循小驼峰命名法，但名称应该简洁且清晰，避免使用单个字母（除非是循环变量）。
- **示例**：
  ```java
  for (int i = 0; i < 10; i++) {
      // i 是可以接受的
  }
  String userName = "Alice";
  ```

###  **Java命名示例**

```java
// 类名：大驼峰命名法
public class UserManager {
    // 常量名：全大写+下划线
    public static final int MAX_LOGIN_ATTEMPTS = 5;

    // 变量名和方法名：小驼峰命名法
    private String userName;
    
    public void setUserName(String userName) {
        this.userName = userName;
    }

    // 方法名：小驼峰命名法
    public String getUserName() {
        return this.userName;
    }
}
```

















## 转义字符

![image-20240918152739248](./Java_基础学习/image-20240918152739248.png)

**Java常见的转义字符列表：**

​	1.	\n：换行符 (Newline)

​	2.	\t：制表符 (Tab)

​	3.	\b：退格符 (Backspace)

​	4.	\r：回车符 (Carriage return)

​	5.	\f：换页符 (Form feed)

​	6.	\'：单引号 (Single quote)

​	7.	\"：双引号 (Double quote)

​	8.	\\：反斜杠 (Backslash)



```java
public class EscapeCharacterExample {
    public static void main(String[] args) {
        // 输出包含所有转义字符的示例
        System.out.println("换行符: Hello\nWorld");
        System.out.println("制表符: Hello\tWorld");
        System.out.println("退格符: Hello\bWorld");
        System.out.println("回车符: Hello\rWorld");
        System.out.println("换页符: Hello\fWorld");
        System.out.println("单引号: \'Hello World\'");
        System.out.println("双引号: \"Hello World\"");
        System.out.println("反斜杠: Hello\\World");
    }
}
/*输出：
换行符: Hello
World
制表符: Hello	World
退格符: HellWorld
World
换页符: HelloWorld
单引号: 'Hello World'
双引号: "Hello World"
反斜杠: Hello\World
*/
```





## \t 字符详解

在 Java 中，**`\t`** 是一个**转义字符**，代表**“水平制表符”（Tab）**。它通常用于在输出中创建**水平间距**，使文本按列对齐，从而增强输出的可读性。

### 1. **`\t` 的基本作用**
- **`\t`** 是一个控制字符，它在文本中插入一个制表位。制表符的宽度通常是**固定的空白区域**，具体的宽度取决于使用的环境（比如控制台、文本编辑器等）。在多数编辑器或控制台中，一个制表符通常等于**8个空格**，但在某些环境中可能是4个空格或其他值。
- 当你使用 `System.out.println()` 输出带有 `\t` 的字符串时，输出结果会自动插入适当的空白区域，以对齐文本。

#### **示例：**
```java
public class TabExample {
    public static void main(String[] args) {
        System.out.println("Name\tAge\tGender");
        System.out.println("Alice\t25\tFemale");
        System.out.println("Bob\t30\tMale");
        System.out.println("Charlie\t22\tMale");
    }
}
```

#### **输出结果：**
```
Name    Age     Gender
Alice   25      Female
Bob     30      Male
Charlie 22      Male
```

在这个例子中，`\t` 用于在“Name”、“Age”和“Gender”之间插入制表符，使得输出的表格内容在列之间有对齐效果。可以看到，所有的内容被整理到三列中，而不是不规则地分布。

### 2. **如何使用**
- **在输出中对齐文本**：`\t` 最常用的场景是用于对齐文本。它可以让数据按列排列，使输出更有条理，特别适合显示表格类的数据。
- **多次使用**：可以在同一行中多次使用 `\t` 来创建多个制表符间隔，从而为不同的数据列提供一致的间隔。

#### **示例：**
```java
public class MultipleTabExample {
    public static void main(String[] args) {
        System.out.println("Item\t\tPrice\tQuantity");
        System.out.println("Apple\t\t$0.50\t5");
        System.out.println("Banana\t\t$0.30\t12");
        System.out.println("Orange\t\t$0.80\t7");
    }
}
```

#### **输出结果：**
```
Item        Price   Quantity
Apple       $0.50   5
Banana      $0.30   12
Orange      $0.80   7
```

在这里，`Item` 列和 `Price` 列之间用了两个制表符，以确保所有数据保持整齐对齐。

### 3. **注意事项**
- **制表符的宽度取决于环境**：不同的环境下，`\t` 的宽度可能不一样。在大多数终端和编辑器中，`\t` 对应8个空格，但有些编辑器的默认制表符宽度可能是4个或其他数值。如果你在不同的环境中运行代码，输出的列对齐效果可能略有不同。
- **对齐问题**：如果列中的数据长度差异较大，使用 `\t` 可能无法完全对齐数据。在这种情况下，可能需要借助格式化输出（如 `printf()` 方法）来精确控制输出格式。

### 4. **与其他转义字符的区别**
`\t` 是众多**转义字符**中的一种。转义字符用于表示某些特殊字符或控制字符，其他常见的转义字符包括：
- **`\n`**：表示换行。
- **`\r`**：表示回车。
- **`\\`**：表示反斜杠本身。
- **`\"`**：表示双引号。

#### **示例：**
```java
public class EscapeCharactersExample {
    public static void main(String[] args) {
        System.out.println("Hello\nWorld!");  // 换行
        System.out.println("This is a quote: \"Java\"");  // 双引号
        System.out.println("File path: C:\\Users\\John");  // 反斜杠
    }
}
```

#### **输出结果：**
```
Hello
World!
This is a quote: "Java"
File path: C:\Users\John
```

### 5. **使用 `printf()` 更精确的格式化**
当需要非常精确地控制输出的格式时，特别是在处理不同宽度的文本时，`\t` 可能并不总是足够精确。这时可以使用 `printf()` 方法进行格式化输出。

#### **示例：使用 `printf()` 进行格式化输出**
```java
public class PrintfExample {
    public static void main(String[] args) {
        System.out.printf("%-10s %-10s %-10s\n", "Name", "Age", "Gender");
        System.out.printf("%-10s %-10d %-10s\n", "Alice", 25, "Female");
        System.out.printf("%-10s %-10d %-10s\n", "Bob", 30, "Male");
        System.out.printf("%-10s %-10d %-10s\n", "Charlie", 22, "Male");
    }
}
```

#### **输出结果：**
```
Name       Age        Gender    
Alice      25         Female    
Bob        30         Male      
Charlie    22         Male      
```

- 这里使用了 **`%-10s`** 和 **`%-10d`**，它们表示左对齐且宽度为 10 的字符串和整数。
- 这种方式比 `\t` 更加精确，适用于需要严格对齐的场景。

### 6. **总结**
- **`\t`** 是 Java 中的**水平制表符**，用于在输出中创建水平空白区域，通常用于对齐表格数据。
- **应用场景**：它常用于输出多个列的数据，增强可读性，使数据按列对齐。
- **环境依赖性**：制表符的实际宽度可能因环境而异，输出效果也会随之变化。
- 当需要更精确的输出格式时，可以使用 `printf()` 方法来替代 `\t` 进行格式化输出。

通过 `\t`，我们可以让输出的数据更加整齐、易读，但在某些特定场景下，可能需要结合 `printf()` 来达到更高的格式化要求。







## DOS系统：相对路径 绝对路径

在计算机文件系统中，**相对路径**和**绝对路径**用于定位文件或目录。它们在不同操作系统中有一定的差异，特别是在路径分隔符（`/` 和 `\`）的使用上。下面我将系统介绍这两者，并说明它们在Windows和macOS（以及其他类Unix系统）中的区别。

### 1. **绝对路径（Absolute Path）**
绝对路径是从文件系统的根目录开始，完整地描述文件或目录的位置。它包含从根目录到目标文件或目录的所有层级。

#### 绝对路径的特点：
- 总是从根目录开始。
- 路径的每一部分都是明确的，独立于当前所在的目录。

#### 绝对路径的格式：
- **Windows**：绝对路径通常以驱动器号（如 `C:`）开头。
  - 示例：`C:\Users\John\Documents\file.txt`
- **macOS/Linux/Unix**：绝对路径始终以 `/`（根目录）开头。
  - 示例：`/Users/John/Documents/file.txt`

### 2. **相对路径（Relative Path）**
相对路径是相对于当前工作目录（当前所在的目录）来描述文件或目录的位置。它依赖于当前的上下文来解释路径。

#### 相对路径的特点：
- 基于当前所在的目录，可能更简短。
- 可以使用特殊符号，如 `.`（表示当前目录）和 `..`（表示上一级目录）。

#### 相对路径的格式：
- **Windows**：相对路径依赖于当前的工作目录，可以使用 `.` 和 `..` 进行导航。
  - 示例：如果当前目录是 `C:\Users\John`，则相对路径 `Documents\file.txt` 指向 `C:\Users\John\Documents\file.txt`。
- **macOS/Linux/Unix**：相对路径也是基于当前工作目录。
  - 示例：如果当前目录是 `/Users/John`，则相对路径 `Documents/file.txt` 指向 `/Users/John/Documents/file.txt`。

### 3. **路径分隔符的区别**
路径分隔符在不同操作系统中有所不同：
- **Windows** 使用反斜杠（`\`）作为路径分隔符。
  - 例如：`C:\Users\John\Documents\file.txt`
- **macOS/Linux/Unix** 使用正斜杠（`/`）作为路径分隔符。
  - 例如：`/Users/John/Documents/file.txt`

#### `\` 和 `/` 的区别及特殊情况：
- 在**Windows**系统中，尽管反斜杠是标准的分隔符，但**正斜杠也可以使用**，尤其是在编写代码时。例如：`C:/Users/John/Documents/file.txt` 也可以被Windows正确识别。
- 在**macOS/Linux/Unix**系统中，路径分隔符必须是正斜杠（`/`），因为这是类Unix系统的标准格式，反斜杠（`\`）通常不被用作路径分隔符，而是被用作转义字符（如 `\n` 表示换行符）。

### 4. **路径使用示例**

#### Windows 系统的示例：
- **绝对路径**：`C:\Program Files\MyApp\data.txt`
- **相对路径**：如果当前目录是 `C:\Program Files\MyApp`，则相对路径 `data.txt` 或 `.\data.txt` 都指向同一个文件。

#### macOS 或 Linux 的示例：
- **绝对路径**：`/usr/local/bin/script.sh`
- **相对路径**：如果当前目录是 `/usr/local/bin`，则相对路径 `script.sh` 或 `./script.sh` 都指向这个文件。

### 5. **路径的跨平台兼容性**
如果你在跨平台环境中开发程序，可能会遇到路径格式不一致的问题。为了解决这一问题，可以：
- 使用编程语言提供的路径处理函数，例如**Java**中的 `File.separator` 或**Python**中的 `os.path.join()`，它们会自动根据操作系统选择适当的分隔符。
- 使用正斜杠 `/` 在许多情况下是一个更安全的选择，尤其是Web开发或跨平台代码编写，因为现代Windows系统通常也能正确解析 `/`。









在路径操作中，符号如 `.`、`..`、`.../` 等等常用来表示当前目录或上级目录，它们的用法在操作系统的文件系统中非常常见。下面详细解释这些符号及它们的区别：

### 1. **`.` (当前目录)**
`.` 表示**当前所在的目录**。它是一个相对路径，用来表示当前文件夹（工作目录）的位置。比如，在命令行中，你可以使用 `./filename` 来访问当前目录下的文件 `filename`。

- **示例**：
  - `./file.txt` 表示当前目录下的 `file.txt` 文件。
  - `./script.sh` 表示运行当前目录下的 `script.sh` 脚本。

### 2. **`..` (上一级目录)**
`..` 表示**上一级目录**。它用于从当前目录导航到上一级目录，是一种相对路径的表示方法。

- **示例**：
  - `../file.txt` 表示当前目录的上一级目录中的 `file.txt` 文件。
  - `../folder/` 表示上一级目录中的 `folder` 文件夹。



### 4. **路径组合的使用**
路径符号 `.` 和 `..` 可以组合使用，来访问不同层级的目录。

- **`./`**：指代当前目录。`./filename` 等效于直接写 `filename`。
- **`../`**：指代上一级目录。`../../` 表示回到上两级目录。
  
#### 示例：
- **`./folder/file.txt`**：当前目录下的 `folder` 文件夹中的 `file.txt` 文件。
- **`../../file.txt`**：从当前目录回到上两级目录，然后寻找 `file.txt` 文件。

### 5. **操作系统中的路径规则**
- 在**类Unix系统**（如macOS和Linux）中，路径分隔符是 `/`，而且 `.` 和 `..` 都非常常用。
- 在**Windows系统**中，虽然路径分隔符是 `\`，但现代Windows系统也支持使用 `/`，并且 `.` 和 `..` 的用法与类Unix系统相同。

### 总结：
- **`.`**：当前目录。
- **`..`**：上一级目录。
- **路径导航**：通过组合 `.` 和 `..` 可以灵活地进行文件系统的导航。

这些符号让我们能够方便地在不同目录间导航和访问文件或文件夹。







## 数据类型

![image-20240918160853869](./Java_基础学习/image-20240918160853869.png)

在Java中，数据类型分为两大类：**基本数据类型**（primitive types）和**引用数据类型**（reference types）。了解这两类数据类型对于Java编程至关重要，尤其是在内存管理、性能优化以及类型转换方面。下面是对Java数据类型的详细系统介绍。

### 1. **基本数据类型（Primitive Types）**

Java的基本数据类型是最简单的数据结构，主要用于存储简单的值。这些类型在内存中直接存储数据，不涉及复杂的对象引用。Java有8种基本数据类型，分为四类：

#### 整数类型：
这些类型用于存储整数数值。不同的类型根据所占字节数的不同可以存储的范围也不同。

- **`byte`**：占用1个字节（8位），范围为 **-128** 到 **127**。
  - 示例：`byte b = 100;`
- **`short`**：占用2个字节（16位），范围为 **-32,768** 到 **32,767**。
  - 示例：`short s = 10000;`
- **`int`**：占用4个字节（32位），范围为 **-2^31** 到 **2^31-1**（即 **-2,147,483,648** 到 **2,147,483,647**）。
  - 示例：`int i = 100000;`
- **`long`**：占用8个字节（64位），范围为 **-2^63** 到 **2^63-1**，即非常大的整数范围。
  - 示例：`long l = 10000000000L;`（后缀 `L` 表示这是一个长整型数值）

#### 浮点数类型：
浮点数类型用于存储小数值，分为单精度和双精度。

- **`float`**：占用4个字节（32位），范围和精度有限，用于表示单精度浮点数。后缀`f`是必需的。
  - 示例：`float f = 3.14f;`
- **`double`**：占用8个字节（64位），用于表示双精度浮点数，是Java中默认的小数类型。
  - 示例：`double d = 3.1415926535;`

#### 字符类型：
- **`char`**：占用2个字节（16位），用于表示一个单一的Unicode字符，范围从 **'\u0000'** (即 **0**) 到 **'\uffff'** (即 **65,535**)。
  - 示例：`char c = 'A';`

#### 布尔类型：
- **`boolean`**：用于表示逻辑值，只有两个值：`true` 和 `false`。Java并没有规定其占用具体的字节数，它取决于JVM的实现。
  - 示例：`boolean isJavaFun = true;`

### 2. **引用数据类型（Reference Types）**

引用数据类型用于存储对象的引用，而不是实际的值。它们包含类、接口和数组。

#### 类（Class）
- 类是Java的核心概念之一，引用数据类型的实例通常是通过类的定义来创建的。类可以包含字段（属性）和方法。
  - 示例：`String str = "Hello, World!";` （`String`是类，`str`是引用类型变量）

#### 接口（Interface）
- 接口是Java中的一种抽象类型，定义了类必须实现的方法，但不提供具体实现。引用类型可以是某个实现了接口的对象。
  - 示例：`List<Integer> list = new ArrayList<>();`（`List`是接口）

#### 数组（Array）
- 数组也是一种引用数据类型，用于存储相同类型的多个数据。数组在创建时必须指定其大小。
  - 示例：`int[] arr = {1, 2, 3, 4};` （`arr`是一个整型数组）

### 3. **包装类（Wrapper Classes）**

虽然Java的基本数据类型不是对象，但Java提供了一组**包装类**，可以将基本类型转换为对象。包装类主要用于当你需要对象而不是基本类型的场景（例如泛型和集合类中）。

- `byte` 对应 `Byte`
- `short` 对应 `Short`
- `int` 对应 `Integer`
- `long` 对应 `Long`
- `float` 对应 `Float`
- `double` 对应 `Double`
- `char` 对应 `Character`
- `boolean` 对应 `Boolean`

包装类提供了基本类型的封装，可以用于对象的操作。它们还提供了各种有用的方法，如类型转换、最大/最小值等。

#### 示例：
```java
Integer intObj = Integer.valueOf(100);  // 将基本类型int转换为Integer对象
int intPrimitive = intObj.intValue();   // 将Integer对象转换为基本类型int
```

### 4. **类型转换**

Java允许对基本类型进行**自动类型转换**（widening）和**强制类型转换**（narrowing）。

#### 自动类型转换（Widening）
- 小范围类型可以自动转换为大范围类型。例如，`int`可以自动转换为`long`，`float`可以自动转换为`double`。
  - 示例：`int i = 100; long l = i;`

#### 强制类型转换（Narrowing） 
- 大范围类型需要显式转换为小范围类型，需要使用强制类型转换语法（即使用括号）。
  - 示例：`long l = 100L; int i = (int) l;`

### 5. **默认值**

当定义类的成员变量时，如果不显式初始化，Java会赋予这些变量**默认值**。例如：
- `int` 默认值是 `0`
- `boolean` 默认值是 `false`
- `char` 默认值是 `'\u0000'` （空字符）
- 引用类型默认值是 `null`

### 6. **内存分配**

- **基本数据类型**存储在栈（Stack）内存中，它们占用固定的内存空间，并且生命周期较短。
- **引用数据类型**的对象存储在堆（Heap）内存中，而引用本身则存储在栈内存中。引用类型的生命周期较长，通常需要依靠垃圾回收（Garbage Collection）来自动管理内存。







## java运算符

### 算术运算符

![image-20240918161740340](./Java_基础学习/image-20240918161740340.png)



### 关系运算符

![image-20240918161958815](./Java_基础学习/image-20240918161958815.png)



### 逻辑运算符

![image-20240918162107183](./Java_基础学习/image-20240918162107183.png)



### 短路& 逻辑&

![image-20240918162246806](./Java_基础学习/image-20240918162246806.png)



**短路逻辑运算符**（Short-Circuit Logical Operators）是Java中用来处理逻辑表达式的运算符。当涉及到多个逻辑条件时，这些运算符可以根据第一个操作数的结果，决定是否继续检查后面的操作数，从而提高效率。Java中有两种逻辑与（AND）运算符：短路与`&&` 和 普通逻辑与 `&`。

#### 1. **短路与运算符 `&&`**

**`&&`** 是 Java 中的短路与运算符，它首先检查左侧的操作数，如果左侧为 `false`，它就不再检查右侧的操作数，因为在与运算中，如果有一个操作数为 `false`，整个表达式必然为 `false`，无需再继续评估后面的条件。

- **语法**：`condition1 && condition2`
- **特点**：如果第一个条件为 `false`，则第二个条件不会被执行，这就是“短路”。
  

**示例：**

```java
int a = 10;
int b = 20;

if (a > 5 && b < 15) {
    System.out.println("条件为真");
} else {
    System.out.println("条件为假");
}
```

在这个示例中，由于 `b < 15` 是 `false`，所以程序不会再去评估 `b < 15` 的条件。此时程序不会执行右侧的逻辑操作。

#### 2. **逻辑与运算符 `&`**

**`&`** 是普通的逻辑与运算符，它会**评估所有操作数**，无论第一个条件是 `true` 还是 `false`。

- **语法**：`condition1 & condition2`
- **特点**：即使第一个条件为 `false`，也会继续评估第二个条件。

**示例：**

```java
int a = 10;
int b = 20;

if (a > 5 & b < 15) {
    System.out.println("条件为真");
} else {
    System.out.println("条件为假");
}
```

与 `&&` 不同，即使第一个条件 `a > 5` 为 `true`，程序也会继续评估 `b < 15`，即使结果已经可以确定。

#### 3. **短路与和逻辑与的区别**

| **特点**     | **短路与 `&&`**                          | **逻辑与 `&`**                         |
| ------------ | ---------------------------------------- | -------------------------------------- |
| **执行情况** | 只在第一个条件为 `true` 时评估第二个条件 | 始终评估两个条件                       |
| **性能**     | 更高效，适合复杂的条件判断               | 性能较低，因为始终评估所有条件         |
| **使用场景** | 多用于有可能导致异常的条件，如空指针等   | 在需要确保所有条件都被评估时使用       |
| **用途**     | 常见于条件判断和短路操作中               | 更多用于按位操作，或者确保所有条件执行 |

#### 4. **使用场景举例**

**短路与 `&&` 的场景：**

当需要避免出现异常时，`&&` 非常有用。例如，访问对象的属性时，先判断对象是否为 `null`：

```java
String str = null;

if (str != null && str.length() > 0) {
    System.out.println("字符串非空且长度大于0");
}
```

在这个例子中，如果使用 `&`，即使 `str` 为 `null`，程序也会继续尝试调用 `str.length()`，从而抛出 `NullPointerException`。但使用 `&&` 时，程序在 `str != null` 为 `false` 时会短路，跳过 `str.length()` 的评估，避免异常发生。

#### 5. **逻辑与 `&` 的场景：**

当你需要确保所有条件都被评估，或者是需要按位操作时，可以使用 `&`。

例如，在按位运算中：

```java
int x = 5;  // 0101
int y = 3;  // 0011

int result = x & y;  // 结果是 0001，也就是 1
System.out.println(result);
```

在这个例子中，`&` 执行的是位与运算，将每一位相对应的比特进行比较，只有都为1时，结果才为1。

#### 6. **总结**

- **短路与 `&&`**：在条件判断中，只有当第一个条件为 `true` 时，才会继续评估第二个条件，适合用来防止不必要的运算或避免潜在的异常。
- **逻辑与 `&`**：会始终评估所有条件，更多用于按位运算，但在需要确保所有条件执行的情况下也可以用于逻辑运算。







### 运算符优先级

![image-20240918162906098](./Java_基础学习/image-20240918162906098.png)







## 数组

在Java中，数组是一种数据结构，用于存储多个相同类型的数据项。数组可以分为两类：**静态数组**和**动态数组**。尽管Java中并没有直接使用"静态数组"和"动态数组"这样的术语，但这两个概念可以帮助我们理解数组的内存管理和使用模式。

### 1. **静态数组（Static Array）**

在Java中，数组的大小是**固定的**，一旦创建后，其大小就不能改变。这种固定大小的数组可以理解为**静态数组**。

#### 特点：

- **大小固定**：静态数组的大小在创建时确定，无法在运行时改变。
- **内存分配**：数组元素在连续的内存块中分配。
- **访问效率高**：因为数组的内存是连续分配的，访问数组元素的速度较快，时间复杂度是 O(1)。
- **类型一致**：数组中的所有元素类型必须相同。

#### 示例：

```java
public class StaticArrayExample {
    public static void main(String[] args) {
        // 创建一个大小为5的静态数组
        int[] numbers = new int[5]; // 数组大小固定为5
        // 给数组赋值
        numbers[0] = 10;
        // 遍历数组
        for (int i = 0; i < numbers.length; i++) {
            System.out.println(numbers[i]);
        }
    }
}
```

#### 限制：

- 静态数组的一个主要缺点是它的**大小不可变**。如果你需要动态调整数组的大小（例如在需要更多空间存储元素时），你需要重新创建一个更大的数组，并将原数组的内容复制到新数组中。

### 2. **动态数组（Dynamic Array）**

**动态数组**指的是一种可以**动态调整大小**的数据结构。在Java中，动态数组通常是通过类（如`ArrayList`）来实现的，而不是直接通过数组类型。Java中的`ArrayList`类是动态数组的典型实现，它可以根据需要自动调整大小。

#### 特点：

- **大小可变**：动态数组的大小不是固定的，它会根据需要自动增加或减少。
- **自动扩展**：当数组达到其容量上限时，动态数组会创建一个新的、更大的数组，并将原数组的元素复制到新数组中。
- **灵活性高**：动态数组允许在运行时增加、删除、或插入元素。

#### 示例：

```java
import java.util.ArrayList;

public class DynamicArrayExample {
    public static void main(String[] args) {
        // 创建一个动态数组（ArrayList）
        ArrayList<Integer> numbers = new ArrayList<>();

        // 动态添加元素
        numbers.add(10);
        numbers.add(20);
        numbers.add(30);
        numbers.add(40);
        numbers.add(50);

        // 遍历动态数组
        for (int number : numbers) {
            System.out.println(number);
        }

        // 删除一个元素
        numbers.remove(2); // 移除索引为2的元素
        System.out.println("After removal: " + numbers);
    }
}
```

#### 内部机制：

- `ArrayList` 是 Java中 `List` 接口的一个实现，它使用了一个内部的数组来存储数据。当需要增加新的元素且容量不足时，它会创建一个新的数组，并将原来的元素复制到新的数组中，通常会扩展原来容量的1.5倍或2倍。
- 由于这种动态调整，虽然 `ArrayList` 提供了较大的灵活性，但当需要扩展数组时，会有额外的时间消耗，因为需要进行数组的复制操作。

### **静态数组 vs 动态数组的对比**

| **特点**     | **静态数组**                 | **动态数组（ArrayList）**                |
| ------------ | ---------------------------- | ---------------------------------------- |
| **大小**     | 固定，不能改变               | 动态调整，根据需要扩展或缩小             |
| **内存分配** | 直接分配连续内存             | 根据需要动态调整，可能复制和扩展         |
| **性能**     | 访问速度快，时间复杂度 O(1)  | 访问速度较快，但扩展时性能稍低           |
| **灵活性**   | 不灵活，无法改变大小         | 非常灵活，可以增加、删除、插入元素       |
| **实现方式** | 直接使用数组                 | 使用 `ArrayList` 类来实现                |
| **功能**     | 仅包含基础功能（存储、访问） | 包含丰富的操作方法（增加、删除、查找等） |

### 结论：

- **静态数组**适用于大小固定且对性能有高要求的场景，例如当你知道数组的大小不会变化时，可以使用静态数组来获得更高效的内存和访问性能。
- **动态数组**适用于需要频繁增删元素或者无法预知数组大小的场景。`ArrayList` 是 Java 中动态数组的常见实现，它提供了很好的灵活性和功能，适合用于大多数需要动态调整数组大小的应用。

















# Java基础部分 oop



## 堆 栈 区

![image-20240918205102413](./Java_基础学习/image-20240918205102413.png)

在Java中，**类**和**对象**在内存中分别存储在不同的区域，这些区域包括堆、栈、方法区（常量池）等。理解这些概念对Java的内存管理以及性能优化非常重要。下面对Java类与对象的存储位置以及相关的内存区域做一个详细总结。

### 1. **堆（Heap）**
- **堆**是Java内存中的一块主要区域，用于存储**对象**和**实例变量**。每当使用 `new` 关键字创建一个对象时，都会在堆上分配内存。
- **垃圾回收**（Garbage Collection，GC）会定期在堆内存中回收不再使用的对象，防止内存泄漏。
- **特点**：
  - 动态分配内存。
  - 全局访问，所有线程共享。
  - 对象在堆中存储，方法调用后对象仍然存在。

**示例**：
```java
Person p = new Person(); // 在堆上创建一个Person对象
```

在这个例子中，`p` 是对堆中 `Person` 对象的引用。

### 2. **栈（Stack）**
- **栈**是用于存储**方法调用信息**的区域，包括**局部变量**、**方法参数**以及对对象的引用（指向堆中的对象）。
- 栈的内存分配是基于**后进先出**（LIFO）的原则，当一个方法调用结束后，栈帧会自动释放，存储在栈中的数据也随之销毁。
- **特点**：
  - 栈的大小是固定的，内存分配和释放非常快速。
  - 栈是线程私有的，每个线程有自己的栈。

**示例**：
```java
public static void main(String[] args) {
    int x = 10; // x 存储在栈中
}
```

在这个例子中，`x` 是一个局部变量，它被存储在栈中，当 `main` 方法结束后，`x` 被销毁。

### 3. **方法区（Method Area）**
- **方法区**（也叫**永久代（PermGen）** 或 **元空间（Metaspace）**，Java 8之后使用元空间替代永久代）用于存储**类的元数据**（如类的结构信息、字段、方法字节码等），还包括**静态变量**和**常量池**。
- 方法区是**全局共享**的，所有线程都可以访问这部分内存。
- **字符串常量池**（String Pool）也位于方法区中，它用来存储运行时所有的字符串字面量，避免重复创建相同的字符串对象。

**示例**：
```java
public class Example {
    public static int staticVar = 100; // 静态变量，存储在方法区
}
```

在这个例子中，`staticVar` 是一个静态变量，它被存储在方法区中。

### 4. **常量池（Constant Pool）**
- **常量池**主要存储编译时常量（如字符串字面量、基本数据类型的常量等），它位于方法区内。常量池的作用是为了节省内存，避免重复创建相同的常量对象。
- **字符串常量池**是常量池的一部分，用于存储字符串字面量。Java在编译时自动将所有字符串字面量放入字符串常量池中，以便重复使用。

**示例**：
```java
String s1 = "Hello";
String s2 = "Hello";
```

在这个例子中，`s1` 和 `s2` 引用的是字符串常量池中同一个 `"Hello"` 字符串对象，避免了重复创建。

### 5. **寄存器（Registers）**
- **寄存器**是与CPU直接交互的存储单元，用于存储操作数和指令。虽然Java程序不会直接操作寄存器，但编译器和JVM在执行字节码时会与寄存器交互。
- 寄存器的使用在Java中是隐式的，开发者无需直接管理。

### 6. **PC寄存器（Program Counter Register）**
- **PC寄存器**保存了当前线程执行的指令地址，用于跟踪线程的执行路径。每个线程都有自己的PC寄存器。

### 7. **Native方法栈（Native Method Stack）**
- **Native方法栈**用于存储本地方法（Native Methods）的调用信息。Java允许使用本地语言（如C或C++）编写的方法，并通过JNI（Java Native Interface）调用。

### 总结：类与对象的存储位置
- **堆（Heap）**：存储对象实例，所有线程共享。对象生命周期由垃圾回收机制管理。
- **栈（Stack）**：存储局部变量、方法参数和对象引用，线程私有，方法执行结束时自动销毁。
- **方法区（Method Area）**：存储类的元数据、静态变量、常量池和方法字节码，所有线程共享。
- **常量池（Constant Pool）**：存储编译时的常量和字符串字面量。



![image-20240918205358056](./Java_基础学习/image-20240918205358056.png)

![image-20240918205417056](./Java_基础学习/image-20240918205417056.png)





## 重载和可变参数

### 1. **Java中的方法重载（Overloading）**

**方法重载**是指在同一个类中，允许多个方法具有相同的名称，但它们的**参数列表不同**。这种机制使得同名方法可以根据参数的不同，执行不同的操作。方法重载是Java的多态性（编译时多态）的一种体现。

#### 方法重载的条件：
- **参数数量不同**：同名方法的参数数量不同。
- **参数类型不同**：参数数量相同，但参数的类型不同。
- **参数顺序不同**：参数的类型和数量相同，但参数的顺序不同。

**注意**：方法重载与返回值类型无关，也就是说，如果两个方法仅仅返回值类型不同而参数列表完全相同，则不能构成重载。

#### 方法重载的例子：
```java
public class OverloadExample {
    // 重载方法1：无参数
    public void display() {
        System.out.println("Display without parameters");
    }

    // 重载方法2：一个int参数
    public void display(int a) {
        System.out.println("Display with an integer: " + a);
    }

    // 重载方法3：两个int参数
    public void display(int a, int b) {
        System.out.println("Display with two integers: " + a + ", " + b);
    }

    // 重载方法4：一个double参数
    public void display(double a) {
        System.out.println("Display with a double: " + a);
    }

    public static void main(String[] args) {
        OverloadExample example = new OverloadExample();
        example.display();            // 调用无参数版本
        example.display(10);          // 调用带一个int参数的版本
        example.display(10, 20);      // 调用带两个int参数的版本
        example.display(10.5);        // 调用带double参数的版本
    }
}
```

### 2. **可变参数（Varargs）**

**可变参数**（Variable Arguments，或 Varargs）是在Java 5中引入的，它允许一个方法接收不确定数量的参数。在方法定义中，可以使用省略号 (`...`) 表示可变参数，它表示可以传入任意数量的参数，甚至可以是0个。

#### 可变参数的语法：
```java
public void methodName(Type... parameterName) {
    // method body
}
```

**可变参数的特点**：
- 可以接收0个或多个参数。
- 可变参数实际上被当作数组处理，可以像操作数组一样操作它。
- 一个方法最多只能有一个可变参数，且可变参数必须是该方法的最后一个参数。

#### 可变参数的例子：
```java
public class VarargsExample {
    // 带有可变参数的方法
    public static void sum(int... numbers) {
        int sum = 0;
        for (int num : numbers) {
            sum += num;
        }
        System.out.println("Sum: " + sum);
    }

    public static void main(String[] args) {
        sum(10, 20);             // 传入2个参数
        sum(1, 2, 3, 4, 5);      // 传入5个参数
        sum();                   // 传入0个参数
    }
}
```

在这个例子中，`sum` 方法使用了可变参数 `int... numbers`，可以接收任意数量的 `int` 类型参数。在方法体内，它被视为一个 `int[]` 数组。

### 3. **重载与可变参数的结合**

重载和可变参数可以一起使用，但要小心的是，如果存在多个重载方法，其中有一个方法使用了可变参数，编译器可能会优先调用其他匹配更好的重载方法。

#### 示例：
```java
public class OverloadVarargsExample {
    // 重载方法：无可变参数
    public void show(int a) {
        System.out.println("Method with one int: " + a);
    }

    // 重载方法：可变参数
    public void show(int... numbers) {
        System.out.println("Method with varargs, number of args: " + numbers.length);
    }

    public static void main(String[] args) {
        OverloadVarargsExample example = new OverloadVarargsExample();
        example.show(10);          // 调用第一个重载方法
        example.show(10, 20, 30);  // 调用第二个重载方法
    }
}
```

在这个例子中，调用 `example.show(10)` 时，由于有一个匹配的单参数方法，Java会优先调用非可变参数的版本。只有当传入多个参数时，才会调用带可变参数的版本。

### 4. **总结**

- **方法重载**：允许在同一个类中定义多个同名方法，前提是它们的参数列表不同。重载方法可以极大地增强代码的灵活性，使方法能够处理多种不同的输入。
- **可变参数**：允许方法接收不确定数量的参数，实际上它是一个数组的简化形式。可变参数必须放在参数列表的最后。







## 变量作用域

**作用域**（Scope）是在编程中变量或方法可以被访问的范围。Java中的作用域规定了变量和方法的**可见性**和**生命周期**，即它们在程序的哪些部分可以被访问，以及它们存在的时间。作用域不仅影响程序的设计，还对性能和内存管理有重要影响。

### Java的作用域分类

1. **类级作用域（Class Scope）**
2. **方法级作用域（Method Scope）**
3. **块级作用域（Block Scope）**
4. **局部作用域（Local Scope）**

#### 1. **类级作用域**
- 任何在类中定义的**成员变量**（属性）或**方法**，都具有类级作用域。这意味着这些成员可以在类的所有方法中被访问。
- 类级别的变量可以是**实例变量**或**静态变量**。

**实例变量**的生命周期：在类的对象创建时开始，当对象被垃圾回收时结束。  
**静态变量**：属于类，而不是类的实例，它在类加载时初始化，在程序结束时销毁。

```java
public class MyClass {
    int instanceVar;  // 实例变量
    static int staticVar;  // 静态变量

    public void show() {
        System.out.println(instanceVar);  // 访问实例变量
        System.out.println(staticVar);    // 访问静态变量
    }
}
```

#### 2. **方法级作用域**
- **方法参数**和**局部变量**属于方法级作用域。它们只能在定义它们的方法中使用，方法执行结束后，这些变量就会被销毁。
- 方法级作用域的变量的生命周期仅限于方法的执行周期。当方法执行完毕后，这些变量会被自动销毁。

```java
public class MyClass {
    public void display(int num) {  // num 具有方法级作用域
        int localVar = 10;  // 局部变量
        System.out.println(num);
        System.out.println(localVar);
    }
}
```

在上面的例子中，`num` 和 `localVar` 只能在 `display` 方法内访问，当 `display` 方法执行完后，它们的值将不可访问。

#### 3. **块级作用域**
- **块级作用域**是指在代码块中定义的变量，它们只能在该代码块内有效。这种作用域通常出现在**循环**、**条件语句**和**方法内部的代码块**中。
- 块级作用域有助于控制变量的可见范围，防止变量在不该被访问的地方被访问。

```java
public class MyClass {
    public void exampleMethod() {
        if (true) {
            int blockVar = 20;  // 块级作用域
            System.out.println(blockVar);  // 可以访问
        }
        // System.out.println(blockVar);  // 错误，blockVar超出作用域
    }
}
```

在上面的例子中，`blockVar` 只在 `if` 语句的块中有效，离开该块后不能再访问。

#### 4. **局部作用域**
- **局部作用域**是指在方法内部或块内部定义的变量，它只能在定义它的范围内有效。局部变量只在定义它的方法或块执行期间存在。

```java
public class MyClass {
    public void example() {
        int x = 10;  // 局部变量 x
        {
            int y = 20;  // 局部变量 y
            System.out.println(x);  // 可以访问局部变量 x
            System.out.println(y);  // 可以访问局部变量 y
        }
        // System.out.println(y);  // 错误，y超出局部作用域
    }
}
```

#### 作用域与变量的生命周期
- **类成员变量（实例变量）**：随着对象的创建和销毁而存在。
- **静态变量**：随着类的加载而存在，直到程序结束。
- **局部变量/方法参数**：随着方法调用开始存在，方法结束后消失。
- **块级变量**：随着代码块执行进入，离开代码块后消失。

### 作用域的使用注意事项
1. **变量隐藏**：如果在外部作用域中定义了变量，并且在内层作用域中定义了同名的变量，内层变量会隐藏外层变量。
2. **变量的初始化**：在Java中，局部变量在使用之前必须显式初始化，否则编译器会报错。类成员变量（实例变量和静态变量）则会自动初始化为默认值。

```java
public class MyClass {
    int x = 5;  // 成员变量

    public void method() {
        int x = 10;  // 局部变量，隐藏了成员变量
        System.out.println(x);  // 输出局部变量的值 10
    }
}
```

### 总结
- **类级作用域**：类的成员变量和方法可以在整个类中访问。
- **方法级作用域**：方法参数和局部变量只在方法中可见。
- **块级作用域**：在代码块内部声明的变量，只能在该代码块中使用。
- **局部作用域**：局部变量的作用范围只限于所在的方法或块中。

理解Java中的作用域有助于更好地管理变量的可见性和生命周期，避免变量冲突和内存浪费。



## 构造器

在Java中，**构造器**（Constructor）是一种特殊的方法，用于在创建对象时初始化对象的状态。与普通方法不同，构造器的名称必须与类名相同，并且没有返回类型（甚至没有`void`）。构造器在对象创建时被自动调用，用于初始化实例变量并为对象分配初始值。

### 构造器的特点：
1. **与类名相同**：构造器的名称必须与其所在类的名称相同。
2. **没有返回类型**：构造器没有返回类型，甚至不需要写`void`。
3. **自动调用**：当使用`new`关键字创建对象时，构造器会被自动调用。
4. **不能是`static`、`final`或`abstract`**：构造器不能有这些修饰符。

### 1. **默认构造器（无参构造器）**

如果类中没有定义任何构造器，Java会为类提供一个**默认的无参构造器**。它不做任何特别的初始化操作，只是创建对象并赋予默认值。默认构造器允许创建对象而不传递任何参数。

```java
public class Person {
    // 没有显式定义构造器，Java会自动生成无参构造器
    String name;
    int age;
}

public class Main {
    public static void main(String[] args) {
        Person p = new Person(); // 调用默认构造器
        System.out.println(p.name); // 输出null，默认值
        System.out.println(p.age);  // 输出0，默认值
    }
}
```

在上面的例子中，`Person`类中没有显式定义构造器，所以Java会生成一个无参构造器。

### 2. **有参构造器**

当你希望在创建对象时**传递参数**，以初始化对象的状态时，可以定义**有参构造器**。这样你可以在创建对象时设置初始值。

```java
public class Person {
    String name;
    int age;

    // 有参构造器
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }
}

public class Main {
    public static void main(String[] args) {
        Person p = new Person("Alice", 30);  // 调用有参构造器
        System.out.println(p.name); // 输出 Alice
        System.out.println(p.age);  // 输出 30
    }
}
```

在这个例子中，构造器 `Person(String name, int age)` 被调用，并且在对象创建时为 `name` 和 `age` 赋值。

### 3. **构造器重载**

Java允许构造器**重载**，即一个类可以有多个构造器，只要它们的参数列表不同。重载的构造器可以根据传入的参数数量和类型来初始化对象。

```java
public class Person {
    String name;
    int age;

    // 无参构造器
    public Person() {
        this.name = "Unknown";
        this.age = 0;
    }

    // 有参构造器
    public Person(String name) {
        this.name = name;
        this.age = 0;  // 默认值
    }

    // 有参构造器
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }
}

public class Main {
    public static void main(String[] args) {
        Person p1 = new Person();  // 调用无参构造器
        Person p2 = new Person("Alice");  // 调用有一个参数的构造器
        Person p3 = new Person("Bob", 25);  // 调用有两个参数的构造器

        System.out.println(p1.name + ", " + p1.age); // Unknown, 0
        System.out.println(p2.name + ", " + p2.age); // Alice, 0
        System.out.println(p3.name + ", " + p3.age); // Bob, 25
    }
}
```

### 4. **`this()` 调用另一个构造器**

在构造器中，你可以使用 `this()` 来调用**同一个类中的另一个构造器**。这通常用于避免代码重复。例如，可以在一个有参构造器中调用无参构造器进行初始化。

```java
public class Person {
    String name;
    int age;

    // 无参构造器
    public Person() {
        this("Unknown", 0);  // 调用带两个参数的构造器
    }

    // 有参构造器
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }
}

public class Main {
    public static void main(String[] args) {
        Person p1 = new Person();  // 调用无参构造器，实际上调用了带两个参数的构造器
        Person p2 = new Person("Alice", 30);  // 调用带两个参数的构造器

        System.out.println(p1.name + ", " + p1.age); // Unknown, 0
        System.out.println(p2.name + ", " + p2.age); // Alice, 30
    }
}
```

在这个例子中，`this("Unknown", 0)` 调用了有参构造器，避免了重复的初始化代码。

### 5. **静态构造器？**

Java中没有所谓的“静态构造器”（Static Constructor）。静态代码块可以在类加载时执行一些静态变量的初始化，而不是为对象初始化。它仅在类被加载到JVM时执行一次。

```java
public class StaticBlockExample {
    static {
        System.out.println("Static block executed.");
    }

    public static void main(String[] args) {
        StaticBlockExample obj = new StaticBlockExample();
    }
}
```

### 6. **私有构造器**

**私有构造器**（Private Constructor）通常用于**单例模式**，即限制类的实例化，防止外部类创建对象。这种方法可以确保类只能在内部创建实例，或者只能通过某种特定方式创建实例。

```java
public class Singleton {
    private static Singleton instance;

    // 私有构造器，禁止外部实例化
    private Singleton() {}

    // 提供公共的静态方法获取实例
    public static Singleton getInstance() {
        if (instance == null) {
            instance = new Singleton();
        }
        return instance;
    }
}

public class Main {
    public static void main(String[] args) {
        Singleton singleton = Singleton.getInstance();  // 只能通过getInstance()方法获取实例
    }
}
```

### 总结：
- **构造器**用于初始化对象，并且名称与类名相同。
- 可以根据需要定义**无参构造器**和**有参构造器**。
- **构造器重载**允许类有多个构造器，参数列表必须不同。
- 可以使用 `this()` 调用类中的另一个构造器，减少代码重复。
- **私有构造器**常用于限制对象的实例化，如单例模式。





## 访问控制符

在 Java 中，访问控制符号（也称为访问修饰符）用于控制类、方法、构造函数和变量的访问级别。它们可以决定其他类是否可以访问类中的成员（字段、方法、构造函数等）。Java 提供了四种访问控制符号：

### 1. **`public`**
`public` 修饰符允许所有类访问该成员或类，不受包或子类的限制。无论该类位于同一个包中还是在不同的包中，`public` 成员都可以被访问。

- **作用范围**：全局可见（跨包可见）。
- **使用场景**：通常用于允许所有外部代码访问某个类或方法，比如 API 的公共接口。

```java
public class MyClass {
    public int myVar = 10;  // 任何类都可以访问这个变量
    public void myMethod() { // 任何类都可以调用这个方法
        System.out.println("Hello, World!");
    }
}
```

### 2. **`private`**
`private` 修饰符只允许在当前类内部访问该成员。其他类（即使是子类）都无法直接访问 `private` 成员。这种修饰符主要用于隐藏类的实现细节，确保外部无法直接修改类的内部状态。

- **作用范围**：仅限于类内部。
- **使用场景**：通常用于隐藏类的细节，例如类的内部数据成员或辅助方法，保证封装性。

```java
public class MyClass {
    private int myVar = 10;  // 只能在 MyClass 内部访问
    private void myMethod() { // 只能在 MyClass 内部调用
        System.out.println("Hello, World!");
    }
}
```

### 3. **`protected`**
`protected` 修饰符允许当前类、同一包中的其他类以及子类访问该成员。`protected` 成员在同一个包中的任何类都可以访问，但在不同包中只有该类的子类可以访问它。

- **作用范围**：同包内可见 + 子类可见（跨包子类可见）。
- **使用场景**：通常用于允许子类访问父类的成员，同时隐藏不必要的细节给包外的其他类。

```java
public class MyClass {
    protected int myVar = 10;  // 同包类或子类可以访问
    protected void myMethod() { // 同包类或子类可以调用
        System.out.println("Hello, World!");
    }
}
```

### 4. **默认（无修饰符）**
如果没有显式指定修饰符，则默认采用“包级访问”权限，称为 **包私有** 或 **包访问**。这种修饰符只允许同一包中的类访问，其他包中的类无法访问。

- **作用范围**：仅限于同一包内的类。
- **使用场景**：用于包内部的实现细节，不希望暴露给包外的类，但允许同一个包内的类共享数据和行为。

```java
class MyClass {
    int myVar = 10;  // 同包类可以访问，但包外类不能访问
    void myMethod() { // 同包类可以调用，但包外类不能调用
        System.out.println("Hello, World!");
    }
}
```

### 访问控制符的作用范围总结表

| 修饰符      | 类内部 | 同包 | 子类 | 其他包         |
| ----------- | ------ | ---- | ---- | -------------- |
| `public`    | √      | √    | √    | √              |
| `protected` | √      | √    | √    | × (除非是子类) |
| 无修饰符    | √      | √    | ×    | ×              |
| `private`   | √      | ×    | ×    | ×              |

### 访问控制符的典型使用场景
1. **`public`**：用于公共 API、公共方法、常量等，任何地方都能访问。
2. **`private`**：用于封装内部数据或逻辑，不让外部直接访问，如私有字段、私有辅助方法等。
3. **`protected`**：用于允许子类继承和访问父类的成员，但不希望包外的非子类直接访问。
4. **无修饰符（包私有）**：用于包内共享的功能或数据，不打算暴露给外部。

### 实例分析

```java
public class Animal {
    public String name;      // 任何类都可以访问
    protected int age;       // 子类或同包类可以访问
    String type;             // 同包类可以访问（无修饰符）
    private boolean isAlive; // 只有当前类可以访问

    public Animal(String name, int age, String type) {
        this.name = name;
        this.age = age;
        this.type = type;
        this.isAlive = true;
    }

    public void displayInfo() {
        System.out.println("Name: " + name + ", Age: " + age + ", Type: " + type);
    }

    private void checkHealth() {
        if (isAlive) {
            System.out.println("Animal is healthy");
        }
    }
}
```

在这个例子中：
- `name` 是 `public` 的，可以被任何类访问。
- `age` 是 `protected` 的，能被同包类或子类访问。
- `type` 没有修饰符（包私有），只能被同包中的类访问。
- `isAlive` 是 `private` 的，只能在 `Animal` 类内部访问。

### 结论
Java 提供了四种访问控制符来定义类成员的可见性：`public`、`private`、`protected` 和默认无修饰符。这些控制符通过限制成员的访问范围，帮助我们实现封装、信息隐藏以及更安全的代码设计。在开发时，合理选择访问控制符能帮助我们控制类的行为，并避免不必要的耦合和错误。



## 继承

### Java 的继承（Inheritance）

继承是面向对象编程（OOP）中的一个核心特性，允许一个类从另一个类继承属性和方法。通过继承，一个类（称为子类或派生类）可以重用另一个类（称为父类或超类）的代码，这样就可以避免重复编写相同的代码。继承还可以实现代码的扩展和修改，而不会破坏已有的功能。

#### 1. **继承的基本概念**
- **父类（Super Class）**：也称为超类或基类，定义了通用的属性和行为。
- **子类（Sub Class）**：也称为派生类，继承父类的属性和方法，并可以增加自己的属性和方法，或重写（Override）父类的方法。

通过继承，子类可以获得父类的所有非私有属性和方法，从而实现代码的重用。例如，如果我们有一个 `Animal` 类，表示一般的动物，我们可以创建一个 `Dog` 类继承 `Animal`，这样 `Dog` 类就可以继承 `Animal` 类的属性和方法。

#### 2. **继承的语法**
Java 中的继承使用 `extends` 关键字来实现。子类继承父类时，使用以下语法格式：

```java
class 子类名 extends 父类名 {
    // 子类的属性和方法
}
```

#### 3. **继承的示例**

```java
// 父类 Animal
public class Animal {
    protected String name;

    public Animal(String name) {
        this.name = name;
    }

    public void eat() {
        System.out.println(name + " is eating.");
    }

    public void sleep() {
        System.out.println(name + " is sleeping.");
    }
}

// 子类 Dog 继承 Animal
public class Dog extends Animal {
    private String breed;

    public Dog(String name, String breed) {
        super(name);  // 调用父类的构造方法
        this.breed = breed;
    }

    public void bark() {
        System.out.println(name + " is barking.");
    }
}
```

在这个例子中：
- `Dog` 类通过 `extends` 关键字继承了 `Animal` 类。它继承了 `Animal` 的 `name` 属性和 `eat()`、`sleep()` 方法。
- `Dog` 类还增加了一个新的属性 `breed` 和一个新的方法 `bark()`。

我们可以创建 `Dog` 对象，并调用从 `Animal` 类继承的方法和 `Dog` 类自己定义的方法。

```java
public class Main {
    public static void main(String[] args) {
        Dog myDog = new Dog("Buddy", "Golden Retriever");
        myDog.eat();    // Buddy is eating.
        myDog.sleep();  // Buddy is sleeping.
        myDog.bark();   // Buddy is barking.
    }
}
```

#### 4. **`super` 关键字**
`super` 关键字用于子类调用父类的构造器和方法。通常在子类的构造器中使用 `super()` 来调用父类的构造器，从而完成父类属性的初始化。

- **调用父类构造器**：`super()` 必须是子类构造器的第一行代码。
- **调用父类方法**：可以使用 `super.methodName()` 调用父类的方法。

```java
public class Dog extends Animal {
    private String breed;

    // 子类构造器中调用父类的构造器
    public Dog(String name, String breed) {
        super(name);  // 调用父类 Animal 的构造器
        this.breed = breed;
    }

    // 子类方法
    public void bark() {
        System.out.println(name + " is barking.");
    }

    // 重写父类的方法，并在其中调用父类的方法
    @Override
    public void eat() {
        super.eat();  // 调用父类的 eat() 方法
        System.out.println(name + " is enjoying its meal.");
    }
}
```

在这个例子中，`super(name)` 调用了 `Animal` 类的构造器，`super.eat()` 调用了父类的 `eat()` 方法。

#### 5. **方法重写（Overriding）**
子类可以重写父类的方法，以便提供特定于子类的实现。重写时，方法签名必须和父类的方法完全一致，返回类型也必须相同或兼容。

- **重写的规则**：
  - 方法名、参数列表、返回类型必须相同。
  - 重写方法不能比被重写的方法更严格的访问权限（例如，不能把父类的 `public` 方法重写为 `private`）。
  - 必须使用 `@Override` 注解以表明这是一个重写的方法。

```java
public class Dog extends Animal {
    public Dog(String name, String breed) {
        super(name);
    }

    @Override
    public void eat() {
        System.out.println(name + " is eating dog food.");
    }
}
```

这里 `Dog` 类的 `eat()` 方法重写了 `Animal` 类的 `eat()` 方法，使得狗有自己特定的吃饭方式。

#### 6. **继承的限制**
- **单继承**：Java 不支持多继承，即一个类不能同时继承多个类。这是为了避免“菱形继承”问题（即多重继承引起的复杂性）。但是，可以通过接口实现多继承的效果。
  
```java
public class Cat extends Animal, Mammal {  // 错误，Java 不支持多继承
    // ...
}
```

- **继承构造器**：构造器不能被继承。虽然子类会继承父类的成员变量和方法，但它不会继承父类的构造器。

#### 7. **`final` 关键字的作用**
- **`final` 类**：如果一个类被声明为 `final`，则不能被继承。例如，`String` 类就是一个 `final` 类，任何其他类都不能继承 `String` 类。

```java
public final class FinalClass {
    // ...
}

// 错误，无法继承 final 类
public class SubClass extends FinalClass {
    // ...
}
```

- **`final` 方法**：`final` 方法不能被子类重写。如果你不希望子类修改父类的某个方法，可以将该方法声明为 `final`。

```java
public class Animal {
    public final void sleep() {
        System.out.println("This animal is sleeping.");
    }
}

public class Dog extends Animal {
    // 错误，不能重写 final 方法
    @Override
    public void sleep() {
        System.out.println("The dog is sleeping.");
    }
}
```

#### 8. **继承的好处**
- **代码重用**：通过继承，子类可以重用父类的代码，避免重复编写相同的功能。
- **层次结构**：继承允许我们建立类之间的层次结构，使代码更加模块化和有组织。
- **多态性**：继承支持多态（polymorphism），这意味着可以使用父类的引用指向子类的对象，从而允许父类方法在子类中表现出不同的行为。

#### 9. **多态性和继承**
继承与多态紧密相关。在 Java 中，可以用父类的类型引用子类的对象，这就是多态的实现方式。即同一方法在不同类中具有不同的实现，而调用时依赖于实际对象类型来确定调用的具体方法。

```java
Animal myAnimal = new Dog("Buddy", "Golden Retriever");
myAnimal.eat(); // 调用的是 Dog 类中的 eat() 方法
```

这里，虽然 `myAnimal` 被声明为 `Animal` 类型，但它实际引用的是一个 `Dog` 对象，因此会调用 `Dog` 类的 `eat()` 方法，这就是多态的一个典型示例。

### 总结
- **继承** 允许一个类从另一个类继承属性和方法，重用代码并实现扩展。
- **`extends` 关键字** 用于声明继承关系，子类可以继承父类的非私有成员。
- **`super` 关键字** 用于调用父类的构造器和方法。
- **方法重写** 允许子类提供父类方法的特定实现。
- **Java 支持单继承**，但可以通过接口实现类似多继承的效果。
- **`final`** 关键字可以用于防止类被继承或方法被重写。

继承不仅增强了代码的重用性，还为多态性提供了基础，从而提高了代码的可扩展性和灵活性。



## this关键字 - 类中调用其他构造器

在 Java 中，`this()` 是用来调用当前类中的**另一个构造器**的。它通常用于构造器重载时，避免重复代码。通过使用 `this()`，可以在一个构造器中调用同一个类的其他构造器，并且它必须位于构造器的第一行。

### `this()` 的作用
1. **在一个构造器中调用另一个构造器**，简化代码，减少重复的初始化逻辑。
2. **提高代码的可维护性**，如果初始化逻辑需要修改，只需修改一个地方。

### `this()` 的使用规则
- **只能在构造器内部使用**，并且必须是构造器中的第一条语句。
- 只能调用**同类中的另一个构造器**，不能调用父类的构造器（父类的构造器需要使用 `super()` 调用）。

### 例子：构造器重载与 `this()` 的使用

假设我们有一个 `Person` 类，它有多个构造器用于不同的初始化需求。通过使用 `this()`，可以简化构造器之间的调用。

```java
public class Person {
    private String name;
    private int age;

    // 第一个构造器，无参数
    public Person() {
        // 使用 this() 调用带参数的构造器，并传递默认值
        this("Unknown", 0);
    }

    // 第二个构造器，只接收 name 参数
    public Person(String name) {
        // 使用 this() 调用另一个带两个参数的构造器
        this(name, 0);  // 默认 age 为 0
    }

    // 第三个构造器，接收 name 和 age 参数
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }

    public void displayInfo() {
        System.out.println("Name: " + name + ", Age: " + age);
    }
}
```

### 示例解释：
- 在无参数的构造器 `Person()` 中，调用了 `this("Unknown", 0)`，即调用了第三个构造器，并传递了默认的名字和年龄。
- 在只接收 `name` 参数的构造器中，调用了 `this(name, 0)`，即调用第三个构造器，并将年龄设置为默认值 0。
- 最终的 `Person(String name, int age)` 构造器初始化了 `name` 和 `age` 成员变量。

通过这种方式，避免了重复的代码，同时保持了初始化逻辑的一致性。

### 使用 `this()` 的好处
- **减少代码重复**：多个构造器之间可以共享初始化逻辑。
- **代码更简洁**：不必在每个构造器中重复相同的初始化操作。
- **更灵活的对象创建**：通过构造器重载，可以根据不同的情况来灵活创建对象。

### 示例：创建对象

```java
public class Main {
    public static void main(String[] args) {
        // 使用无参构造器
        Person person1 = new Person();
        person1.displayInfo();  // 输出: Name: Unknown, Age: 0

        // 使用只接收 name 的构造器
        Person person2 = new Person("Alice");
        person2.displayInfo();  // 输出: Name: Alice, Age: 0

        // 使用接收 name 和 age 的构造器
        Person person3 = new Person("Bob", 25);
        person3.displayInfo();  // 输出: Name: Bob, Age: 25
    }
}
```

### 总结
- **`this()`** 用于在同一个类中调用另一个构造器，简化代码结构。
- **它只能出现在构造器的第一行**，并且只能调用当前类的其他构造器，不能调用父类的构造器。
- **主要用于构造器重载**，减少代码重复，增强可读性和可维护性。



## super 关键字

在 Java 中，`super` 关键字用于访问父类的成员（属性和方法）或者调用父类的构造器。它可以在子类中引用父类的实现，通常在继承的上下文中使用。

### 1. **`super` 的作用**
- **调用父类的构造器**：用于在子类的构造器中调用父类的构造器，以初始化继承自父类的成员。
- **访问父类的成员变量**：当子类和父类有相同的成员变量名时，可以通过 `super` 来引用父类的成员变量。
- **调用父类的方法**：当子类重写了父类的方法时，`super` 可以用来调用被重写的父类方法。

### 2. **使用 `super` 调用父类构造器**
`super()` 用于在子类的构造器中显式调用父类的构造器。调用父类构造器必须是构造器的第一条语句。如果子类的构造器没有显式调用 `super()`，编译器会自动插入一个对父类的无参构造器的调用。

#### 示例：
```java
public class Animal {
    protected String name;

    // 父类构造器
    public Animal(String name) {
        this.name = name;
    }
}

public class Dog extends Animal {
    private String breed;

    // 子类构造器，使用 super 调用父类构造器
    public Dog(String name, String breed) {
        super(name);  // 调用父类的构造器来初始化 name
        this.breed = breed;
    }

    public void displayInfo() {
        System.out.println("Name: " + name + ", Breed: " + breed);
    }
}

public class Main {
    public static void main(String[] args) {
        Dog dog = new Dog("Buddy", "Golden Retriever");
        dog.displayInfo();  // 输出: Name: Buddy, Breed: Golden Retriever
    }
}
```

在这个例子中，`Dog` 类通过 `super(name)` 调用了 `Animal` 类的构造器，以确保父类的成员变量 `name` 被正确初始化。

### 3. **使用 `super` 调用父类方法**
当子类重写了父类的方法时，`super` 可以用来调用被重写的父类方法。这在需要扩展父类功能时非常有用，比如在子类中增强父类的方法行为，但保留父类原有的逻辑。

#### 示例：
```java
public class Animal {
    public void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

public class Dog extends Animal {
    // 重写父类的方法
    @Override
    public void makeSound() {
        super.makeSound();  // 调用父类的 makeSound() 方法
        System.out.println("Dog is barking");
    }
}

public class Main {
    public static void main(String[] args) {
        Dog dog = new Dog();
        dog.makeSound();  // 输出: Animal is making a sound
                         //      Dog is barking
    }
}
```

在这个例子中，`Dog` 类重写了 `Animal` 类的 `makeSound()` 方法，并通过 `super.makeSound()` 调用了父类的实现，之后再增加了狗叫的逻辑。

### 4. **使用 `super` 访问父类的成员变量**
当子类和父类有相同的成员变量时，`super` 可以用来区分父类的成员变量和子类的成员变量。

#### 示例：
```java
public class Animal {
    protected String name = "Animal";
}

public class Dog extends Animal {
    protected String name = "Dog";

    public void displayNames() {
        System.out.println("Animal name: " + super.name);  // 父类的 name
        System.out.println("Dog name: " + this.name);      // 子类的 name
    }
}

public class Main {
    public static void main(String[] args) {
        Dog dog = new Dog();
        dog.displayNames();  // 输出: Animal name: Animal
                             //      Dog name: Dog
    }
}
```

在这个例子中，`super.name` 访问的是父类 `Animal` 中的 `name` 变量，而 `this.name` 访问的是子类 `Dog` 中的 `name` 变量。

### 5. **`super()` 与 `this()` 的区别**
- **`super()`**：用于调用父类的构造器。必须是子类构造器的第一条语句。如果不显式调用 `super()`，编译器会自动调用父类的无参构造器。
- **`this()`**：用于调用当前类中的另一个构造器。也必须是构造器中的第一条语句，不能和 `super()` 同时使用。

#### 示例：
```java
public class Animal {
    public Animal() {
        System.out.println("Animal constructor");
    }
}

public class Dog extends Animal {
    public Dog() {
        super();  // 调用父类构造器
        System.out.println("Dog constructor");
    }
}
```

输出结果：
```
Animal constructor
Dog constructor
```

### 6. **注意事项**
- **构造器中的 `super()`**：当子类构造器没有显式调用 `super()` 时，Java 会自动在子类构造器中插入对父类**无参构造器**的调用。如果父类没有无参构造器，必须在子类构造器中显式调用父类的构造器，否则会导致编译错误。
  
  ```java
  public class Animal {
      public Animal(String name) {
          System.out.println("Animal constructor with name: " + name);
      }
  }
  
  public class Dog extends Animal {
      public Dog() {
          // super(); // 错误，父类没有无参构造器
          super("Buddy");  // 必须显式调用父类带参构造器
          System.out.println("Dog constructor");
      }
  }
  ```

- **`super()` 与 `this()`** 不能同时在一个构造器中使用，因为它们都必须是构造器的第一条语句。

### 7. **总结**
- **`super` 关键字** 是用于访问父类成员或调用父类构造器的关键字。
- **`super()`** 用于调用父类的构造器，必须是构造器的第一条语句。如果没有显式调用父类构造器，Java 会自动调用父类的无参构造器。
- **`super.method()`** 可以在子类中调用父类的版本方法，特别是在子类重写了父类方法的情况下，这种方式可以保留和扩展父类的逻辑。
- **`super.variable`** 用于访问父类的成员变量，特别是当子类和父类有相同名字的成员变量时。

`super` 提供了访问和继承父类功能的途径，是 Java 继承机制中的重要工具，有助于实现代码的重用和扩展。



## override 重写

### Java 的 `@Override`

在 Java 中，`@Override` 是一个用于**方法重写**（overriding）的注解。方法重写是面向对象编程中多态性的重要特性之一，允许子类提供自己对父类方法的特定实现。`@Override` 注解是为了确保子类的某个方法确实在重写父类的一个方法，而不是意外地创建了一个新方法。

### 1. **方法重写的概念**

**方法重写**（overriding）是指子类提供了与父类在**方法签名**（包括方法名称、参数类型、参数数量等）完全相同的实现，目的是为了改变或扩展父类方法的行为。通过方法重写，子类可以按照自己的需求实现父类的功能，而调用方法时，具体执行的是子类的实现。

#### 方法重写的条件：
- 子类方法的**名称**、**返回类型**、**参数列表**必须和父类方法完全一致。
- 子类方法的访问权限不能比父类更严格（如父类方法是 `public`，子类方法也必须是 `public`）。
- 子类方法可以抛出**更少**或**更具体的异常**，但不能抛出更多或更通用的异常。

### 2. **`@Override` 注解**

`@Override` 是一个编译时注解，用于标记子类中重写父类方法的地方。虽然即使不加 `@Override`，重写也能生效，但使用 `@Override` 可以帮助编译器检查，防止由于拼写错误或参数不匹配导致没有正确地重写父类方法。它还使代码更加清晰易读。

#### 使用 `@Override` 的好处：
1. **编译时检查**：编译器会检查该方法是否真正重写了父类的方法。如果没有匹配的方法，会抛出编译错误。
2. **代码可读性**：为代码提供明确的意图，表明该方法是重写了父类的一个方法。
3. **防止错误**：避免子类的方法看似在重写父类的方法，实际上由于签名不一致而创建了一个新方法。

### 3. **方法重写的示例**

#### 示例：基本的重写
```java
// 父类
public class Animal {
    public void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

// 子类 Dog 重写 makeSound() 方法
public class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog is barking");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal animal = new Animal();
        animal.makeSound();  // 输出: Animal is making a sound

        Dog dog = new Dog();
        dog.makeSound();     // 输出: Dog is barking
    }
}
```

在这个例子中，`Dog` 类重写了 `Animal` 类的 `makeSound()` 方法，并使用了 `@Override` 注解来明确这一点。当调用 `dog.makeSound()` 时，调用的是子类 `Dog` 的方法，而不是父类 `Animal` 的方法。

#### 示例：返回类型的协变
在 Java 中，子类重写父类方法时，允许返回类型是父类方法返回类型的**子类**。这被称为**返回类型协变**。

```java
// 父类
public class Animal {
    public Animal makeSound() {
        System.out.println("Animal is making a sound");
        return this;
    }
}

// 子类 Dog 重写 makeSound() 方法，返回类型是父类返回类型的子类
public class Dog extends Animal {
    @Override
    public Dog makeSound() {
        System.out.println("Dog is barking");
        return this;
    }
}

public class Main {
    public static void main(String[] args) {
        Dog dog = new Dog();
        dog.makeSound();  // 输出: Dog is barking
    }
}
```

在这个例子中，`Dog` 类的 `makeSound()` 方法返回类型是 `Dog`，而父类 `Animal` 的 `makeSound()` 返回类型是 `Animal`。这种返回类型的协变使得代码在继承结构中更加灵活。

### 4. **重写和重载的区别**

**重写（Overriding）**和**重载（Overloading）**是两个不同的概念：

- **重写（Overriding）**：子类提供与父类方法相同的实现。需要保持方法的签名（包括方法名、参数列表、返回类型）完全一致。
  - 发生在继承关系中（父类和子类之间）。
  - 目的是为了修改或扩展父类的功能。
  - 使用 `@Override` 注解来确保正确重写父类的方法。

- **重载（Overloading）**：在同一个类中，方法名相同，但参数列表不同（参数类型、数量不同）的多个方法。
  - 发生在同一个类中。
  - 目的是为了提供相同操作的不同方式。
  - 不需要 `@Override` 注解。

#### 重载示例：
```java
public class Calculator {
    // 方法重载：同名方法，参数不同
    public int add(int a, int b) {
        return a + b;
    }

    public double add(double a, double b) {
        return a + b;
    }
}

public class Main {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        System.out.println(calc.add(5, 10));    // 调用 add(int, int)
        System.out.println(calc.add(5.0, 10.0)); // 调用 add(double, double)
    }
}
```

### 5. **访问控制与重写**

当子类重写父类的方法时，子类重写方法的访问权限不能比父类的方法更严格。例如，父类的方法是 `public`，子类的方法也必须是 `public`，但可以更宽松，比如 `protected` 的父类方法可以被 `public` 重写。

```java
public class Animal {
    protected void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

public class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog is barking");
    }
}
```

在这个例子中，`Animal` 类中的 `makeSound()` 是 `protected`，而 `Dog` 类中将其重写为 `public`，这是允许的，因为 `public` 提供了更宽松的访问权限。

### 6. **异常处理与重写**

子类重写父类方法时，抛出的异常必须是父类方法所抛出异常的**子类型**，或者不抛出异常。这意味着，子类不能抛出比父类更广泛或更多的异常。

#### 示例：
```java
public class Animal {
    public void makeSound() throws Exception {
        System.out.println("Animal sound");
    }
}

public class Dog extends Animal {
    @Override
    public void makeSound() throws NullPointerException {  // 可以抛出更具体的异常
        System.out.println("Dog is barking");
    }
}
```

在这个例子中，父类方法 `makeSound()` 抛出了 `Exception`，而子类重写时抛出的是 `NullPointerException`，这是允许的，因为 `NullPointerException` 是 `Exception` 的子类。

### 7. **`@Override` 的常见错误**

1. **拼写错误**：如果子类的方法签名不匹配父类的方法，比如方法名称或参数列表拼写错误，使用 `@Override` 时，编译器会报错。

```java
public class Animal {
    public void eat() {
        System.out.println("Animal is eating");
    }
}

public class Dog extends Animal {
    @Override
    public void Eat() {  // 方法名拼写错误，应为 eat()
        System.out.println("Dog is eating");
    }
}
```
编译错误：`method does not override or implement a method from a supertype`。

2. **不正确的参数列表**：如果重写方法的参数列表不匹配父类方法，编译器也会报错。

```java
public class Animal {
    public void eat(String food) {
        System.out.println("Animal is eating " + food);
    }
}

public class Dog extends Animal {
    @Override
    public void eat() {  // 参数列表不匹配，应有一个 String 参数
        System.out.println("Dog is eating");
    }
}
```
编译错误：`method does not override or implement a method from a supertype`。

### 8. **总结**
- **`@Override`** 是一个编译时注解，表明子类正在重写父类的方法。
- **方法重写（Overriding）**：子类提供了父类方法的特定实现，方法签名必须完全一致。
- 使用 `@Override` 可以帮助发现拼写错误或不匹配的签名，同时提高代码的可读性和维护性。
- 子类重写方法时可以更改返回类型（返回类型协变）、放宽访问控制权限、抛出更具体的异常。

`@Override` 是确保子类正确重写父类方法的重要工具，它能帮助开发者避免常见错误，同时保持代码的清晰性和一致性。





## 多态

### Java 的多态（Polymorphism）

**多态**（Polymorphism）是面向对象编程（OOP）的一个核心概念，指的是同一个方法或对象在不同的上下文中表现出不同的行为。多态允许程序使用父类的引用指向子类的对象，并在运行时决定调用哪个类的方法，这使得程序更加灵活和可扩展。

在 Java 中，多态主要通过**方法重写**（Overriding）和**接口**来实现，分为**编译时多态**（静态多态）和**运行时多态**（动态多态）。

### 1. **多态的分类**

#### a) 编译时多态（静态多态）
编译时多态是通过**方法重载**（Overloading）实现的，也称为静态绑定。方法的选择在编译阶段就已经确定了。

- **方法重载**：同一个类中存在多个方法，它们具有相同的名称，但参数列表不同（参数类型、数量不同）。

**示例：方法重载**
```java
public class Calculator {
    // 重载的方法
    public int add(int a, int b) {
        return a + b;
    }

    public double add(double a, double b) {
        return a + b;
    }
}

public class Main {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        System.out.println(calc.add(5, 10));      // 调用 add(int, int)，输出: 15
        System.out.println(calc.add(5.0, 10.0));  // 调用 add(double, double)，输出: 15.0
    }
}
```

在这个例子中，根据传递的参数类型，Java 编译器会在编译时决定调用哪个 `add()` 方法，这就是编译时多态。

#### b) 运行时多态（动态多态）
运行时多态是通过**方法重写**（Overriding）实现的，也称为动态绑定。方法的选择在运行时根据对象的实际类型决定。这通常涉及使用父类的引用指向子类的对象，并在运行时调用子类的方法。

- **方法重写**：子类重写父类的方法，并通过父类引用调用子类的实现。

**示例：方法重写实现的多态**
```java
// 父类
public class Animal {
    public void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

// 子类 Dog 重写 makeSound() 方法
public class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog is barking");
    }
}

// 子类 Cat 重写 makeSound() 方法
public class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat is meowing");
    }
}

public class Main {
    public static void main(String[] args) {
        // 父类引用指向子类对象
        //animal 编译类型 Animal  运行类型 Dog
        Animal myAnimal = new Dog();  // 动态绑定，运行时调用 Dog 的 makeSound()
        myAnimal.makeSound();         // 输出: Dog is barking

        myAnimal = new Cat();         // 动态绑定，运行时调用 Cat 的 makeSound()
        myAnimal.makeSound();         // 输出: Cat is meowing
    }
}
```

在这个例子中，`Animal` 类型的引用可以指向 `Dog` 或 `Cat` 对象，并根据实际的对象类型，在运行时调用相应的 `makeSound()` 方法。这就是运行时多态的典型应用。

### 2. **多态的实现机制**

#### a) **父类引用指向子类对象**
在 Java 中，父类的引用可以指向任何子类对象。这是多态的基础。例如：

```java
Animal myAnimal = new Dog();
```

这里，虽然 `myAnimal` 是 `Animal` 类型的引用，但它实际上指向的是 `Dog` 对象。这允许我们使用统一的父类接口操作不同的子类对象，增强了代码的灵活性。

#### b) **方法的动态绑定**
在多态机制中，方法的调用是在运行时动态决定的。当父类引用调用方法时，JVM 会根据引用指向的实际对象类型决定调用哪个类的方法。这就是**动态绑定**。

#### c) **重写方法的执行**
当子类重写了父类的方法时，通过父类引用调用该方法时，执行的是子类的重写版本。例如：

```java
Animal myAnimal = new Dog();
myAnimal.makeSound();  // 输出: Dog is barking
```

虽然 `myAnimal` 的编译时类型是 `Animal`，但运行时它实际指向的是 `Dog` 对象，所以调用的是 `Dog` 类中的 `makeSound()` 方法，而不是 `Animal` 类的版本。

### 3. **多态的好处**

- **代码复用和扩展性**：通过父类的引用操作子类对象，可以编写更通用的代码，避免重复代码。当添加新的子类时，现有代码无需修改，只需调用新子类的方法即可。
  
- **灵活性和可维护性**：通过多态，程序可以处理不同类型的对象，而不必为每个类型写特定的处理代码，从而提高代码的灵活性和可维护性。

- **支持接口与抽象类**：Java 多态性不仅限于类继承，也可以通过接口实现。一个类可以实现多个接口，这为多态提供了更多的灵活性。

### 4. **接口与多态**

在 Java 中，接口也是多态的重要实现途径。通过接口，多态允许不同的类实现相同的行为，而无需共享继承结构。

**示例：通过接口实现多态**
```java
// 定义接口
public interface Animal {
    void makeSound();
}

// Dog 类实现接口
public class Dog implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog is barking");
    }
}

// Cat 类实现接口
public class Cat implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat is meowing");
    }
}

public class Main {
    public static void main(String[] args) {
        // 接口引用指向具体的实现类对象
        Animal myAnimal = new Dog();
        myAnimal.makeSound();  // 输出: Dog is barking

        myAnimal = new Cat();
        myAnimal.makeSound();  // 输出: Cat is meowing
    }
}
```

在这个例子中，`Animal` 是一个接口，`Dog` 和 `Cat` 类都实现了 `Animal` 接口。通过接口引用，可以实现多态，从而动态地选择合适的实现。

### 5. **多态与类型转换**

在多态中，可以通过父类引用操作子类对象，但如果需要访问子类特有的方法，则需要**类型转换**。

**示例：向下转型**
```java
public class Animal {
    public void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

public class Dog extends Animal {
    public void bark() {
        System.out.println("Dog is barking");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 父类引用指向子类对象

        // 不能直接调用子类特有的方法，需要进行向下转型
        Dog myDog = (Dog) myAnimal;
        myDog.bark();  // 输出: Dog is barking
    }
}
```

在这个例子中，`myAnimal` 是 `Animal` 类型的引用，但它实际上指向的是 `Dog` 对象。为了调用 `Dog` 类特有的方法 `bark()`，需要将 `myAnimal` 向下转型为 `Dog` 类型。

### 6. **多态的局限性**

尽管多态增强了代码的灵活性，但它也有一些局限性：
- **只能访问父类的方法**：通过父类引用只能调用父类中定义的方法，而不能访问子类特有的方法。
- **性能开销**：多态的实现涉及运行时的动态绑定，这可能导致一定的性能开销，尤其是在频繁调用方法时。

### 7. **总结**

- **多态** 允许父类引用指向子类对象，并在运行时调用子类的具体实现。
- **方法重写** 是实现运行时多态的关键，通过子类重写父类方法，可以在运行时动态选择调用哪个类的方法。
- **接口** 提供了多态的另一种实现方式，通过接口引用可以实现对不同类的多态处理。
- 多态使代码更加灵活、易于扩展，并能有效减少重复代码。

Java 中的多态是构建灵活和可维护代码的基础之一，它结合了继承和接口的优势，使得程序能够应对更复杂的业务需求。





![image-20240919155826509](./Java_基础学习/image-20240919155826509.png)



## **方法的多态 和 对象的多态**

在 Java 中，多态（Polymorphism）可以分为两种主要形式：**方法的多态**和**对象的多态**。这两种形式虽然都属于多态的概念，但在实现方式和使用场景上有所不同。接下来，我将详细解释它们的区别和联系。

### 1. **方法的多态**
方法的多态主要通过**方法重载**（Overloading）和**方法重写**（Overriding）来实现。这允许相同的方法在不同的上下文中具有不同的行为。

#### a) **方法重载（Overloading）** - 编译时多态

**方法重载**是在同一个类中定义了多个同名方法，但它们的**参数列表**（参数类型、参数数量或顺序）不同。编译器在编译时根据方法调用时传递的参数来选择合适的重载方法。

这种多态性发生在编译时，因此又称为**编译时多态**或**静态多态**。

**示例：方法重载**

```java
public class Calculator {
    public int add(int a, int b) {
        return a + b;
    }

    public double add(double a, double b) {
        return a + b;
    }

    public int add(int a, int b, int c) {
        return a + b + c;
    }
}

public class Main {
    public static void main(String[] args) {
        Calculator calc = new Calculator();
        System.out.println(calc.add(5, 10));        // 调用 add(int, int)
        System.out.println(calc.add(5.0, 10.0));    // 调用 add(double, double)
        System.out.println(calc.add(5, 10, 15));    // 调用 add(int, int, int)
    }
}
```

在这个例子中，同一个 `add()` 方法根据不同的参数列表提供了不同的实现。方法重载体现了多态性，但它是在**编译时**决定调用哪个方法的。

#### b) **方法重写（Overriding）** - 运行时多态

**方法重写**是指子类重写父类的某个方法，并在子类中提供不同的实现。当使用父类引用调用该方法时，程序会根据**运行时**的对象类型决定调用哪一个方法。这种多态性是在运行时决定的，因此称为**运行时多态**或**动态多态**。

**示例：方法重写**
```java
class Animal {
    public void makeSound() {
        System.out.println("Animal is making a sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog is barking");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 父类引用指向子类对象
        myAnimal.makeSound();         // 调用子类的 makeSound() 方法
    }
}
```

在这个例子中，`myAnimal` 是 `Animal` 类型的引用，但它指向的是 `Dog` 对象。程序在运行时调用了 `Dog` 类中重写的 `makeSound()` 方法，而不是父类 `Animal` 的版本。这种行为是**运行时多态**的典型表现。

### 2. **对象的多态**
**对象的多态**是指**父类的引用**可以指向**子类的对象**，并且在运行时调用子类的方法。对象的多态是通过**继承**和**接口**实现的，是 Java 中实现动态方法调用的基础。

#### a) **通过继承实现的多态**

对象的多态性通常出现在继承结构中，子类对象可以被父类引用指向。这允许我们编写更加通用和灵活的代码，能够使用父类类型的变量来处理不同的子类对象。

**示例：对象的多态通过继承实现**
```java
class Animal {
    public void makeSound() {
        System.out.println("Animal sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barking");
    }
}

class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meowing");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal;

        myAnimal = new Dog();
        myAnimal.makeSound();  // 输出: Dog barking

        myAnimal = new Cat();
        myAnimal.makeSound();  // 输出: Cat meowing
    }
}
```

在这个例子中，`myAnimal` 是一个 `Animal` 类型的引用，但它可以指向不同的子类（如 `Dog` 和 `Cat`）对象，并在运行时调用子类的 `makeSound()` 方法。这种对象多态的特性，使得同一个父类引用可以表现出不同的行为。

#### b) **通过接口实现的多态**

接口也是实现对象多态的方式之一。一个类可以实现多个接口，接口类型的引用可以指向任何实现了该接口的类对象。

**示例：对象的多态通过接口实现**
```java
interface Animal {
    void makeSound();
}

class Dog implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barking");
    }
}

class Cat implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meowing");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal;

        myAnimal = new Dog();
        myAnimal.makeSound();  // 输出: Dog barking

        myAnimal = new Cat();
        myAnimal.makeSound();  // 输出: Cat meowing
    }
}
```

通过接口实现多态，`myAnimal` 是 `Animal` 接口类型的引用，但它可以指向 `Dog` 和 `Cat` 对象。运行时，它会调用实际对象的 `makeSound()` 方法。

### 3. **方法的多态 vs 对象的多态**

| **特性**     | **方法的多态**                                               | **对象的多态**                                               |
| ------------ | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **实现方式** | 通过**方法重载**（编译时多态）或**方法重写**（运行时多态）   | 通过父类引用指向子类对象（运行时多态）                       |
| **绑定时间** | 方法重载是**编译时绑定**，方法重写是**运行时绑定**           | **运行时绑定**                                               |
| **应用场景** | 同一个类中使用不同的参数列表定义同名方法，或在子类中重写父类方法 | 父类的引用可以指向子类对象，调用的具体方法取决于实际的对象类型 |
| **灵活性**   | 通过方法签名的变化或子类的重写来实现不同的行为               | 通过父类引用操作不同的子类对象，动态选择合适的行为           |
| **示例**     | `add(int, int)` 和 `add(double, double)`                     | `Animal myAnimal = new Dog(); myAnimal.makeSound()`          |

### 4. **总结**

- **方法的多态**：指通过方法重载（静态多态）或方法重写（动态多态）实现的多态性。方法重载在编译时确定，方法重写则是在运行时根据实际对象类型动态选择方法。
- **对象的多态**：指父类的引用可以指向子类对象，并在运行时调用子类的方法。它通过继承和接口实现，通常是在父类或接口中定义通用方法，子类或实现类提供具体实现。

这两种多态形式相辅相成，共同支持了 Java 中面向对象编程的灵活性和可扩展性。









## 向上转型 向下转型

### Java 的向上转型和向下转型

在 Java 的面向对象编程中，**类型转换**是一个重要的概念，特别是在类的继承结构中。对象的类型可以通过**向上转型**（Upcasting）和**向下转型**（Downcasting）来进行动态转换。这两种转换方式在处理父类与子类之间的关系时非常常见。

### 1. **向上转型（Upcasting）**

#### a) **什么是向上转型？**

**向上转型**是指将子类对象转换为父类类型。这种转换是**自动**的，也就是说，不需要显式进行转换。由于子类是父类的扩展，父类引用能够引用子类对象，这是继承的基本特性。向上转型常用于实现多态性。

**特点**：
- **自动进行**：子类对象可以自动转换为父类引用，不需要显式类型转换。
- **只能访问父类的成员**：向上转型后，父类引用只能访问父类中定义的成员（包括方法和属性），无法直接访问子类特有的成员。但如果子类重写了父类的方法，实际执行的是子类的方法。

#### b) **向上转型的示例**

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    public void makeSound() {  // 重写父类方法
        System.out.println("Dog barks");
    }

    public void fetch() {  // 子类特有的方法
        System.out.println("Dog fetches the ball");
    }
}

public class Main {
    public static void main(String[] args) {
        Dog myDog = new Dog();  // 创建子类对象
        Animal myAnimal = myDog;  // 向上转型：自动进行

        // 通过父类引用调用子类重写的方法
        myAnimal.makeSound();  // 输出: Dog barks

        // myAnimal.fetch();  // 错误：无法调用子类特有的方法
    }
}
```

在这个例子中，`myAnimal` 是 `Animal` 类型的引用，它实际上引用的是 `Dog` 对象。即使 `myAnimal` 是 `Animal` 类型的，它仍然会调用 `Dog` 类重写的 `makeSound()` 方法，这是多态性的表现。但是，它不能调用 `Dog` 类中特有的 `fetch()` 方法，因为 `myAnimal` 被视为 `Animal` 类型。

**这里主要还是记住，myAnimal 的编译时是 Animal类，运行时是 Dog 类。所以编译时会报错说他没有那个 fetch()，但是运行时又自动连接到 Dog 的 makesound()了。**

#### c) **向上转型的应用**

- **多态**：向上转型允许父类引用指向子类对象，进而支持在运行时选择具体的子类方法。这是 Java 中实现多态的基础。
- **通用方法处理**：例如，可以通过向上转型来编写更加通用的代码，使用父类或接口处理不同的子类对象。

```java
public void handleAnimal(Animal animal) {
    animal.makeSound();  // 调用不同子类的实现
}
```

### 2. **向下转型（Downcasting）**

#### a) **什么是向下转型？**

**向下转型**是指将父类引用转换为子类类型。这种转换是**显式**的，需要通过强制类型转换来进行。向下转型通常在你知道父类引用实际指向的是某个子类对象时进行，目的是为了访问子类的特有功能。

**特点**：

- **需要显式转换**：必须通过强制类型转换的方式进行，使用 `(子类类型)` 来进行转换。
- **可能抛出异常**：如果父类引用实际并不指向该子类的对象，向下转型会导致 `ClassCastException` 异常。因此，通常在向下转型前使用 `instanceof` 操作符检查类型。

#### b) **向下转型的示例**

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    public void fetch() {
        System.out.println("Dog fetches the ball");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 向上转型：父类引用指向子类对象
        myAnimal.makeSound();  // 输出: Dog barks

        // 向下转型，访问子类特有的方法
        if (myAnimal instanceof Dog) {  // 先检查 myAnimal 是否是 Dog 类型
            Dog myDog = (Dog) myAnimal;  // 向下转型
            myDog.fetch();  // 输出: Dog fetches the ball
        }
    }
}
```

在这个例子中，`myAnimal` 是 `Animal` 类型的引用，但它实际引用的是 `Dog` 对象。为了调用 `Dog` 类中的 `fetch()` 方法，需要将 `myAnimal` 向下转型为 `Dog` 类型。我们使用 `instanceof` 来确保 `myAnimal` 真的是 `Dog` 类型，然后再进行安全的类型转换。

#### c) **向下转型的风险**

向下转型有风险，如果父类引用的实际对象不是要转型的子类，会抛出 `ClassCastException` 异常。因此，最好在转型前使用 `instanceof` 检查引用的实际类型，避免不安全的转换。

```java
Animal myAnimal = new Animal();  // 实际是 Animal 类型
Dog myDog = (Dog) myAnimal;  // 错误：抛出 ClassCastException
```

### 3. **向上转型与向下转型的对比**

| **特性**              | **向上转型（Upcasting）**                            | **向下转型（Downcasting）**                                  |
| --------------------- | ---------------------------------------------------- | ------------------------------------------------------------ |
| **目的**              | 将子类对象转换为父类引用，以支持多态                 | 将父类引用转换为子类类型，访问子类特有的方法或属性           |
| **是否自动**          | 自动进行                                             | 需要显式类型转换，通过 `(子类类型)` 强制转换                 |
| **转换风险**          | 没有风险，子类总是父类的扩展，自动兼容               | 存在风险，可能抛出 `ClassCastException` 异常                 |
| **访问范围**          | 只能访问父类中定义的成员，无法访问子类特有成员       | 转型成功后，可以访问子类特有的成员                           |
| **常见用途**          | 实现多态，允许父类引用指向子类对象，动态调用子类实现 | 在知道父类引用实际指向的是子类对象时，用于访问子类的特定功能 |
| **需要 `instanceof`** | 不需要，向上转型总是安全的                           | 需要，为了避免不安全的转换，通常使用 `instanceof` 检查       |

### 4. **`instanceof` 操作符**

`instanceof` 操作符用于在进行向下转型之前检查对象的类型，确保类型安全。它的语法如下：

```java
if (对象 instanceof 类型) {
    // 执行代码
}
```

例如：

```java
if (myAnimal instanceof Dog) {
    Dog myDog = (Dog) myAnimal;
    myDog.fetch();
}
```

在这个例子中，`instanceof` 检查 `myAnimal` 是否是 `Dog` 类型的实例。如果返回 `true`，则进行类型转换；否则，避免了可能发生的 `ClassCastException` 异常。

### 5. **应用场景**

- **向上转型**：常用于多态编程，特别是在处理集合、方法参数和返回类型时。父类引用可以指向任意子类对象，因此编写的代码更具通用性和灵活性。例如，在处理集合时，列表中的对象可以是父类类型，通过向上转型来存储子类对象。
  
- **向下转型**：通常用于恢复子类特有的功能。在某些场景下，我们知道父类引用实际上是指向某个特定的子类对象，这时可以通过向下转型来调用子类的特定方法或属性。

### 6. **总结**

- **向上转型**（Upcasting）是将子类对象转换为父类引用，通常用于多态编程和代码通用性。向上转型是安全的、自动的，但在转型后，父类引用只能访问父类的成员。
- **向下转型**（Downcasting）是将父类引用转换为子类类型，需要显式转换，通常在需要访问子类特有的功能时使用。向下转型存在风险，因此建议使用 `instanceof` 操作符来确保安全。
  

这两种类型转换在 Java 的继承体系和多态编程中扮演了非常重要的角色，帮助开发者灵活地管理父类与子类之间的关系。

![image-20240919164707899](./Java_基础学习/image-20240919164707899.png)





## 🌟🌟🌟**属性的访问**基于**编译时类型**。**方法的调用**基于**运行时类型**（动态绑定）。

![image-20240919164301356](./Java_基础学习/image-20240919164301356.png)

<img src="./Java_基础学习/image-20240919163843890.png" alt="image-20240919163843890" style="zoom: 50%;" />

​	在这段代码中，Base 类和 Sub 类都有一个名为 count 的属性，分别赋值为 10 和 20。在 main 方法中，创建了一个 Base 类型的引用 base，但它指向了一个 Sub 对象（即向上转型）。

​	在这种情况下，**属性的访问**是基于**编译时类型**的，而不是运行时类型。虽然 base 实际上是一个 Sub 对象，但由于 base 的编译时类型是 Base，所以当你访问 base.count 时，访问的是 Base 类中的 count 属性，而不是 Sub 类中的 count 属性。

​	因此，**输出结果会是** 10，因为 base 的编译时类型是 Base，并且它访问的是 Base 类中的 count 属性，而不是 Sub 类中的 count 属性。











![image-20240919165029097](./Java_基础学习/image-20240919165029097.png)

在 Java 中，**方法的访问是基于运行时类型**（也称为动态绑定）。这意味着即使引用的编译时类型是父类类型，但如果方法在子类中被重写（Overriding），实际调用的将是子类的方法。

这种机制称为**动态绑定**，也就是说，方法的调用在运行时根据对象的实际类型（运行时类型）来决定，而不是编译时类型。









## 编译类型 运行类型

在 Java 中，每个对象都有两个类型概念：**编译时类型**（也称为静态类型）和**运行时类型**（也称为动态类型）。这两个概念对于理解多态、类型转换和方法调用的行为非常重要。接下来，我们将详细介绍对象的编译时类型和运行时类型，以及它们之间的区别与联系。

### 1. **编译时类型（Compile-time Type 或 Static Type）**

编译时类型是指**在编译阶段**，编译器根据代码中的声明确定的对象类型。它是变量声明时所使用的类型，也就是程序源代码中定义的类型。在编译阶段，编译器只能看到编译时类型，并根据它来检查语法、方法调用是否合法等。

- **编译时类型**是在代码中声明的类型，通常是类、接口或父类的类型。
- 在编译阶段，编译器使用编译时类型来决定能否调用某个方法或访问某个属性。
- 编译时类型决定了编译器能“看到”的属性和方法范围，但并不确定最终调用的是哪个方法（这取决于运行时类型）。

**示例：**

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    public void makeSound() {
        System.out.println("Dog barks");
    }

    public void fetch() {
        System.out.println("Dog fetches the ball");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 编译时类型是 Animal
        myAnimal.makeSound();  // 允许调用，因为 makeSound() 在 Animal 中定义
        // myAnimal.fetch();  // 编译错误，编译时类型 Animal 没有 fetch() 方法
    }
}
```

在这个例子中，`myAnimal` 的编译时类型是 `Animal`，所以编译器只允许调用 `Animal` 类中定义的方法，如 `makeSound()`。尽管 `myAnimal` 实际上是 `Dog` 对象（运行时类型），但编译器不知道这一点，所以不允许调用 `Dog` 类中特有的 `fetch()` 方法。

### 2. **运行时类型（Runtime Type 或 Dynamic Type）**

运行时类型是在程序运行时决定的，它是**实际创建的对象的类型**。即使一个变量的编译时类型是父类或接口类型，但它实际引用的对象在运行时可能是某个子类的实例，这就称为对象的运行时类型。

- 运行时类型是程序运行时对象的实际类型，它决定了实际调用哪个方法（尤其是在多态的情况下）。
- 即使编译时类型是父类或接口类型，运行时类型仍然是子类或实现类的类型。

**示例：**

```java
public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 编译时类型是 Animal，运行时类型是 Dog
        myAnimal.makeSound();  // 实际调用 Dog 的 makeSound() 方法，输出 "Dog barks"
    }
}
```

在这个例子中，`myAnimal` 的编译时类型是 `Animal`，但它的运行时类型是 `Dog`，因此在运行时调用的是 `Dog` 类的 `makeSound()` 方法，而不是 `Animal` 类的方法。这就是**多态**的典型应用，方法的调用在运行时根据对象的实际类型决定。

### 3. **编译时类型与运行时类型的区别**

| **特性**         | **编译时类型（静态类型）**                     | **运行时类型（动态类型）**                                 |
| ---------------- | ---------------------------------------------- | ---------------------------------------------------------- |
| **确定时间**     | 在编译阶段由代码中的声明决定                   | 在程序运行时由对象的实际类型决定                           |
| **类型决定方式** | 由变量的声明类型决定                           | 由 `new` 操作符创建的对象的实际类型决定                    |
| **方法调用**     | 编译器根据编译时类型决定可以调用哪些方法       | 运行时根据对象的实际类型决定最终调用哪个方法，尤其在多态时 |
| **转换限制**     | 不能调用子类特有的方法，除非进行类型转换       | 运行时可以调用子类的重写方法，体现多态性                   |
| **编译器检查**   | 编译器在编译时会检查编译时类型来确保语法正确性 | 编译器不能在编译时知道运行时类型，只有在运行时才能确定     |

### 4. **编译时类型与运行时类型的关系**

- **编译时类型**：决定变量的声明类型，它限制了编译阶段能调用的方法和能访问的属性。通常是父类类型或接口类型。
- **运行时类型**：决定对象的实际类型，它在运行时决定了实际调用的具体方法。通过多态，Java 允许父类类型的引用指向子类对象，从而在运行时选择子类的重写方法。

#### **示例：结合编译时类型和运行时类型**

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barks");
    }
    
    public void fetch() {
        System.out.println("Dog fetches the ball");
    }
}

class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meows");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 编译时类型是 Animal，运行时类型是 Dog
        myAnimal.makeSound();  // 输出: Dog barks （调用的是 Dog 的方法）
        
        // 进行向下转型，访问子类特有方法
        if (myAnimal instanceof Dog) {
            Dog myDog = (Dog) myAnimal;  // 向下转型
            myDog.fetch();  // 输出: Dog fetches the ball
        }

        myAnimal = new Cat();  // 运行时类型变为 Cat
        myAnimal.makeSound();  // 输出: Cat meows （调用的是 Cat 的方法）
    }
}
```

- 在编译阶段，编译器只知道 `myAnimal` 是 `Animal` 类型，所以它只允许调用 `Animal` 中定义的方法。
- 在运行时，`myAnimal` 的实际类型（运行时类型）是 `Dog` 或 `Cat`，因此方法调用将根据实际的对象类型选择子类的实现，而不是父类的实现。

### 5. **多态性与编译时类型、运行时类型**

**多态**是 Java 中的一个重要特性，它允许在程序运行时根据对象的实际类型动态选择方法实现。多态依赖于编译时类型和运行时类型的分离，即编译时使用父类类型，运行时使用子类对象。

- 编译时，代码通过父类类型或接口进行编写。
- 运行时，具体调用哪个子类的方法由实际的对象类型（运行时类型）决定。

```java
public void makeSound(Animal animal) {
    animal.makeSound();  // 编译时允许调用，因为 makeSound() 在 Animal 中定义
}
```

上面的例子中，方法参数类型是 `Animal`，所以编译时我们可以调用 `Animal` 类中的 `makeSound()` 方法。但是，运行时调用的是 `Dog` 或 `Cat` 类的实现，因为实际对象的运行时类型决定了方法的执行。

### 6. **向上转型与向下转型**

- **向上转型（Upcasting）**：子类对象被赋给父类引用，编译时类型是父类类型，运行时类型是子类类型。向上转型是自动的。
- **向下转型（Downcasting）**：父类引用被强制转换为子类类型，以便调用子类特有的方法。向下转型是手动的，且需要使用 `instanceof` 进行类型检查。

```java
Animal myAnimal = new Dog();  // 向上转型
Dog myDog = (Dog) myAnimal;   // 向下转型，访问 Dog 类特有的方法
myDog.fetch();  // 访问 Dog 类中的 fetch() 方法
```

### 7. **总结**

- **编译时类型**是在编译时由变量声明决定的类型，决定了可以调用哪些方法和访问哪些成员。通常是父类或接口类型。
- **运行时类型**是在程序运行时由对象的实际类型决定的，决定了方法调用时哪个类的实现会被执行。运行时类型通常是子类。
- **多态性**依赖于编译时类型和运行时类型的分离，通过父类引用指向子类对象，在运行时动态选择子类的实现。
- **向上转型**和**向下转型**是处理编译时类型和运行时类型的常见操作，向上转型是自动的，向下转型需要显式转换。

Java 中的编译时类型和运行时类型相互配合，实现了灵活的对象处理方式，特别是在继承和多态的场景中尤为重要。





## 动态绑定（Dynamic Binding）



> 回顾：**属性的访问**基于**编译时类型**。**方法的调用**基于**运行时类型**（动态绑定）。



### Java 的动态绑定机制（Dynamic Binding）

**动态绑定**（Dynamic Binding），又称**后期绑定**（Late Binding），是 Java 中多态性的重要实现机制之一。它允许在运行时根据对象的实际类型（运行时类型）决定调用哪个方法，而不是在编译时由编译器决定。这种机制使得 Java 程序在处理继承和多态时具有更大的灵活性。

### 1. **动态绑定的概念**

动态绑定是指**方法调用在运行时被绑定到具体的实现上**，即在执行时根据对象的实际类型来决定调用哪个类的具体方法。动态绑定的核心思想是：

- **编译时**：编译器检查方法是否存在于编译时类型中，并进行语法验证。
- **运行时**：实际调用的具体方法取决于对象的运行时类型，而不是它的编译时类型。

### 2. **静态绑定 vs 动态绑定**

#### a) **静态绑定（Static Binding）**

- 静态绑定是指在**编译时**决定调用哪个方法。
- 通常用于**方法重载**和**字段访问**。
- 静态方法、私有方法和字段的访问是静态绑定的，因为这些方法和字段在编译时就可以确定。

#### b) **动态绑定（Dynamic Binding）**

- 动态绑定是指在**运行时**根据对象的实际类型来决定调用哪个方法。
- 通常用于**方法重写**，尤其是在父类引用指向子类对象时。
- 这也是 Java 实现多态性的重要机制。

### 3. **动态绑定的示例**

动态绑定通常用于父类引用指向子类对象的场景，通过父类类型的引用调用方法，实际执行的是子类的重写方法。下面是一个动态绑定的示例：

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barks");
    }
}

class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meows");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal1 = new Dog();  // 父类引用指向子类对象
        myAnimal1.makeSound();  // 动态绑定，输出: Dog barks

        Animal myAnimal2 = new Cat();  // 父类引用指向另一个子类对象
        myAnimal2.makeSound();  // 动态绑定，输出: Cat meows
    }
}
```

#### **解释：**
- 编译时，编译器检查 `myAnimal1` 和 `myAnimal2` 的编译时类型是 `Animal`，验证方法 `makeSound()` 是否存在于 `Animal` 类中。
- 运行时，JVM 根据 `myAnimal1` 实际上是 `Dog` 类型，调用的是 `Dog` 类的 `makeSound()` 方法。同样，对于 `myAnimal2`，调用的是 `Cat` 类的 `makeSound()` 方法。这种行为是动态绑定的结果。

### 4. **动态绑定的应用场景**

动态绑定在面向对象编程中的继承、多态和接口实现中起着至关重要的作用，常见的应用场景包括：

#### a) **多态性**

Java 的多态性依赖于动态绑定。父类引用可以指向不同的子类对象，而在运行时根据子类对象的实际类型，动态调用相应的方法。

```java
public void handleAnimal(Animal animal) {
    animal.makeSound();  // 调用的具体方法由 animal 的运行时类型决定
}
```

在这种情况下，无论 `animal` 是 `Dog` 还是 `Cat`，运行时会根据实际的对象类型决定调用哪个类的 `makeSound()` 方法。

#### b) **方法重写（Overriding）**

方法重写是实现动态绑定的重要途径。当子类重写了父类的方法，使用父类引用调用该方法时，实际执行的是子类的重写版本，而非父类的方法。

```java
class Animal {
    public void sleep() {
        System.out.println("Animal is sleeping");
    }
}

class Dog extends Animal {
    @Override
    public void sleep() {
        System.out.println("Dog is sleeping");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myDog = new Dog();
        myDog.sleep();  // 输出: Dog is sleeping
    }
}
```

在这个例子中，尽管 `myDog` 的编译时类型是 `Animal`，但由于它的运行时类型是 `Dog`，因此调用的是 `Dog` 类的 `sleep()` 方法。

#### c) **接口的多态**

接口同样可以利用动态绑定。通过接口类型的引用可以指向不同的实现类对象，并在运行时根据实际的实现类类型调用相应的方法。

```java
interface Animal {
    void makeSound();
}

class Dog implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barks");
    }
}

class Cat implements Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meows");
    }
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();  // 接口引用指向 Dog 实例
        myAnimal.makeSound();  // 输出: Dog barks

        myAnimal = new Cat();  // 接口引用指向 Cat 实例
        myAnimal.makeSound();  // 输出: Cat meows
    }
}
```

### 5. **动态绑定的工作机制**

动态绑定的实现依赖于 Java 虚拟机（JVM）中的**方法表**。每个类都有一个**虚方法表**（Virtual Method Table，简称 vtable），它记录了类中方法的地址。在运行时，当对象调用方法时，JVM 根据对象的实际类型，查找该类的虚方法表，并调用对应的方法。

- 当父类引用调用一个方法时，JVM 并不会直接调用父类的方法，而是会根据对象的实际类型查找虚方法表中的对应方法。
- 这种查找是运行时进行的，因此能够支持多态性。

### 6. **静态绑定与动态绑定的区别**

| **特性**       | **静态绑定（Static Binding）**               | **动态绑定（Dynamic Binding）**                      |
| -------------- | -------------------------------------------- | ---------------------------------------------------- |
| **绑定时机**   | 编译时                                       | 运行时                                               |
| **适用场景**   | 方法重载、静态方法、私有方法、字段访问       | 方法重写，尤其是在父类引用指向子类对象时             |
| **方法的类型** | 静态方法、私有方法、final 方法               | 非静态的实例方法，尤其是子类重写父类方法时           |
| **编译器检查** | 编译时根据编译时类型决定调用哪个方法         | 运行时根据对象的实际类型决定调用哪个方法             |
| **性能**       | 更高的性能，因为编译时就确定了调用的方法地址 | 需要在运行时根据对象的类型查找方法地址，因此性能稍差 |

### 7. **动态绑定的限制**

尽管动态绑定提供了极大的灵活性，但它也有一些限制和注意事项：
- **静态方法**和**私有方法**不会参与动态绑定，因为它们在编译时就已经确定了调用关系（静态绑定）。
- **final 方法**不能被重写，因此也不适用于动态绑定。
- 字段的访问也不会参与动态绑定，字段访问是根据编译时类型决定的。

#### **示例：静态方法和字段访问的静态绑定**

```java
class Animal {
    public static void staticMethod() {
        System.out.println("Animal static method");
    }

    public int value = 10;
}

class Dog extends Animal {
    public static void staticMethod() {
        System.out.println("Dog static method");
    }

    public int value = 20;
}

public class Main {
    public static void main(String[] args) {
        Animal myAnimal = new Dog();
        
        // 静态方法和字段访问是静态绑定，取决于编译时类型
        myAnimal.staticMethod();  // 输出: Animal static method
        System.out.println(myAnimal.value);  // 输出: 10
    }
}
```

在这个例子中，虽然 `myAnimal` 的运行时类型是 `Dog`，但由于静态方法和字段访问是静态绑定的，因此输出的是 `Animal` 类的 `staticMethod()` 和 `value`。







### 🌟🌟🌟一个动态绑定的例子

```java
public class main {
    public static void main(String[] args) {
        // a 的编译类型是 A，运行类型是 B
        A a = new B();
        // a 在调用 sum（）时，先从运行类型B 类找有没有这个函数，没有，然后去调用 A 的。
        // 在 A 类中的 sum，调用了 getI()这个函数，牢记，因为运行类型是 B，所以还是先从 B 看有没有 getI（），发现有，调用 B 的 getI（）
        // B 的 getI 中，用到 B 的属性，所以 i=20，然后 20+10返回 30
        System.out.println(a.sum());
    }
}

class A {
    public int i = 10;

    public int sum() {
        return getI() + 10;
    }

    public int getI() {
        return i;
    }
}

class B extends A {
    public int i = 20;

    public int getI() {
        return i;
    }
}
```









## 多态数组

### Java 中的多态数组（Polymorphic Array）

**多态数组**是指**数组中元素的类型是父类类型或接口类型**，但实际存储的对象可以是父类的子类或实现了接口的对象。这种方式利用了多态的特性，使得我们可以通过一个父类或接口数组存储多个不同子类的对象。这种设计增强了程序的灵活性和可扩展性。

### 1. **多态数组的定义**

在 Java 中，数组可以声明为某个**父类**或**接口**类型。由于子类对象可以向上转型为父类，因此可以将多个子类对象存储在同一个父类类型的数组中。

**多态数组**的关键在于：
- **编译时类型**：数组的类型是父类或接口。
- **运行时类型**：数组的元素可以是父类的子类或接口的实现类。

### 2. **多态数组的示例**

以下是一个使用多态数组的例子，展示如何通过父类 `Animal` 的数组来存储不同的子类对象 `Dog` 和 `Cat`。

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barks");
    }
}

class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meows");
    }
}

public class Main {
    public static void main(String[] args) {
        // 创建一个 Animal 类型的多态数组
        Animal[] animals = new Animal[3];

        // 将不同的子类对象存储到数组中
        animals[0] = new Dog();
        animals[1] = new Cat();
        animals[2] = new Dog();

        // 通过多态调用，遍历数组并调用子类的重写方法
        for (Animal animal : animals) {
            animal.makeSound();  // 动态绑定，实际调用子类的 makeSound() 方法
        }
    }
}
```

### 3. **运行结果**

在上面的例子中，`animals` 数组的编译时类型是 `Animal`，但数组中的元素是 `Dog` 和 `Cat` 对象。当遍历数组并调用 `makeSound()` 方法时，实际执行的是各个子类中的重写方法。输出结果为：

```
Dog barks
Cat meows
Dog barks
```

### 4. **多态数组的好处**

- **代码复用和扩展性**：多态数组允许通过父类或接口数组处理多种子类对象，使代码更通用，易于扩展。添加新的子类时，不需要修改现有代码。
- **增强灵活性**：多态数组可以用来存储和操作不同的子类对象，从而实现动态的行为变化。
- **统一操作**：通过父类或接口，统一操作数组中的不同类型对象，实现对不同子类的共同操作。

### 5. **多态数组的应用场景**

多态数组通常用于需要统一管理和操作不同子类对象的场景，例如：
- **图形处理**：可以通过 `Shape` 父类数组存储不同的几何图形对象，如 `Circle`、`Rectangle` 等，然后统一调用 `draw()` 方法。
- **事件处理**：通过父类数组管理不同类型的事件对象，进行统一处理。
- **游戏开发**：在游戏开发中，可以通过父类或接口数组存储和操作不同的游戏角色或敌人对象，统一调用其行为方法。

### 6. **总结**

- **多态数组**利用了 Java 的多态性，允许使用父类或接口类型的数组存储不同的子类或实现类对象。
- 在调用数组中对象的方法时，实际执行的是子类或实现类中的重写方法（动态绑定）。
- 多态数组提供了更强的灵活性和扩展性，能够有效减少代码冗余，适用于处理不同类型对象的场景。

通过多态数组，我们可以将不同类型的子类对象存储在一个数组中，并通过父类接口来统一调用这些对象的方法。 





## 多态参数

### Java 中的多态参数（Polymorphic Parameters）

**多态参数**指的是方法的参数类型是父类类型或接口类型，而在调用该方法时，可以传递它的子类对象或实现类对象。通过多态参数，Java 可以实现**多态性**，使得代码更加灵活、可扩展，能够处理不同类型的对象，而无需为每个子类或实现类编写不同的方法。

### 1. **多态参数的概念**

当一个方法的参数类型是某个**父类**或**接口**类型时，方法可以接受该父类或接口的任意子类或实现类对象作为参数。这就是所谓的**多态参数**。

- **父类类型或接口类型**：在方法声明时，参数使用父类或接口的类型。
- **子类对象或实现类对象**：在调用该方法时，参数可以是任何继承了该父类或实现了该接口的对象。
- **动态绑定**：在方法内部，实际调用的方法将基于传递对象的运行时类型（多态性）。

### 2. **多态参数的示例**

下面是一个使用多态参数的例子，展示如何通过使用父类 `Animal` 作为参数类型，接收不同的子类对象并进行处理。

```java
class Animal {
    public void makeSound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Dog barks");
    }
}

class Cat extends Animal {
    @Override
    public void makeSound() {
        System.out.println("Cat meows");
    }
}

public class Main {
    // 使用多态参数，参数类型是父类 Animal
    public static void handleAnimal(Animal animal) {
        // 动态绑定，调用的是实际对象的 makeSound() 方法
        animal.makeSound();
    }

    public static void main(String[] args) {
        // 创建子类对象
        Dog dog = new Dog();
        Cat cat = new Cat();

        // 调用 handleAnimal 方法，传递不同子类对象
        handleAnimal(dog);  // 输出: Dog barks
        handleAnimal(cat);  // 输出: Cat meows
    }
}
```

#### **解释**：
- `handleAnimal()` 方法的参数类型是 `Animal`，但它可以接收 `Dog` 和 `Cat` 等子类对象。
- 在调用 `animal.makeSound()` 时，实际执行的是子类 `Dog` 或 `Cat` 的 `makeSound()` 方法，这是由于**多态性**和**动态绑定**的作用。

### 3. **多态参数的优势**

**多态参数**的主要优点在于**代码复用**和**灵活性**，通过使用父类或接口类型作为方法参数，可以编写更通用的代码，处理多种子类或实现类对象。

#### a) **代码复用**
无需为每个子类编写独立的方法，通过一个方法即可处理多种不同类型的子类对象。

#### b) **灵活性**
多态参数提供了很大的灵活性。方法可以接收任意数量的子类对象，只要它们继承了同一个父类或实现了同一个接口。

#### c) **扩展性**
当添加新的子类时，无需修改现有方法，只需将新的子类对象作为参数传递即可，增强了代码的扩展性。

### 4. **多态参数的应用场景**

多态参数在实际开发中非常常见，尤其在需要处理不同类型的对象时。例如：

#### a) **处理图形对象**

在图形应用程序中，可以通过多态参数处理不同类型的图形对象，比如 `Circle`、`Rectangle` 等，它们都继承自 `Shape` 父类。可以编写一个 `draw()` 方法，接受 `Shape` 类型的参数，并处理不同的图形对象。

```java
class Shape {
    public void draw() {
        System.out.println("Drawing a shape");
    }
}

class Circle extends Shape {
    @Override
    public void draw() {
        System.out.println("Drawing a circle");
    }
}

class Rectangle extends Shape {
    @Override
    public void draw() {
        System.out.println("Drawing a rectangle");
    }
}

public class Main {
    public static void drawShape(Shape shape) {
        shape.draw();  // 动态调用子类的 draw 方法
    }

    public static void main(String[] args) {
        Circle circle = new Circle();
        Rectangle rectangle = new Rectangle();

        drawShape(circle);  // 输出: Drawing a circle
        drawShape(rectangle);  // 输出: Drawing a rectangle
    }
}
```

#### b) **事件处理**

在事件处理系统中，可以通过多态参数来处理不同类型的事件。所有事件类可以继承自 `Event` 父类，处理方法可以接收 `Event` 类型的参数。

#### c) **游戏开发**

在游戏开发中，可以通过多态参数处理不同的游戏角色或敌人对象，比如 `Player`、`Enemy` 等，统一调用其行为方法。

### 5. **多态参数的局限性**

尽管多态参数带来了灵活性，但它也有一定的局限性：
- **只能访问父类或接口中的成员**：在方法内部，只能访问参数的编译时类型（父类或接口）中定义的方法和属性，而无法访问子类中特有的方法和属性。
- **需要类型转换**：如果在方法内部需要调用子类特有的方法，必须进行向下转型，这增加了额外的类型检查和可能的运行时错误。

#### **示例：子类特有方法的访问**

```java
public static void handleAnimal(Animal animal) {
    animal.makeSound();
    // animal.fetch();  // 错误：Animal 类型中没有 fetch() 方法

    if (animal instanceof Dog) {
        Dog dog = (Dog) animal;  // 向下转型
        dog.fetch();  // 调用 Dog 特有的方法
    }
}
```





