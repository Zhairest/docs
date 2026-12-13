https://www.bilibili.com/video/BV1JyrLYWEj5

![image-20250304152912744](./Java_JVM_部分Java基础/image-20250304152912744.png)





# **JVM 运行时数据区 和 JMM（Java Memory Model）的关系**

JVM 运行时数据区（Runtime Data Area）和 JMM（Java Memory Model）都涉及 **Java 内存管理**，但它们的关注点不同：

- **JVM 运行时数据区**：描述的是 **JVM 内存的物理划分**，包括堆、方法区、虚拟机栈等。它是 **JVM 进程申请并管理的内存区域**，所有 Java 代码运行时的数据都存储在这里。
- **JMM（Java 内存模型）**：是一种 **内存访问规范**，约束 **多个线程如何访问 JVM 内存**，确保并发编程中的**可见性、原子性、有序性**。

它们的关系如下：
1. **JMM 依赖 JVM 运行时数据区**
   - JMM 规定了 **线程如何访问** 运行时数据区（主要是 **堆和方法区**）。
   - JMM **不关心内存如何分配**，而是**关心数据如何同步**（多线程情况下）。

2. **JMM 主要作用于 JVM 运行时数据区的 “主内存”**
   - **主内存（Main Memory）** 对应 **JVM 运行时数据区中的堆和方法区**，所有线程共享。
   - **工作内存（Working Memory）** 对应 **JVM 线程的栈（JVM Stack）**，每个线程有自己的私有副本。

3. **JMM 解决多线程访问 JVM 内存时的同步问题**
   - 线程不能直接操作**主内存**（堆中的数据）。
   - 线程从 **主内存** 复制变量到 **工作内存（线程栈）**，修改后再同步回去。
   - **JMM 规定了 volatile、synchronized、final 等关键字如何保证可见性、原子性、有序性**。

---

### **图解 JVM 运行时数据区 & JMM**
```
                   +---------------------------------+
                   |     JVM 运行时数据区（Runtime Data Area）   |
                   +---------------------------------+
                        |          |          |
                     【堆】  【方法区】  【虚拟机栈】
                      ↑       ↑       ↑
                     JMM 规定如何同步这些内存（多线程可见性）
```
- **运行时数据区是 JVM 物理上管理的内存**
- **JMM 规定了这些内存如何在多线程下正确同步**

---

### **总结**
- **JVM 运行时数据区** 是 **JVM 进程管理的物理内存分区**，决定 **数据存放位置**。
- **JMM（Java 内存模型）** 是 **一套访问规范**，决定 **数据如何在多线程之间同步**。
- **JMM 主要作用于堆和方法区，管理线程如何访问和更新共享数据**。

可以理解为：
- **JVM 运行时数据区 → 是内存的“地盘”**
- **JMM → 规定了多线程如何在这个“地盘”上合理访问数据**



# Java 内存模型（Java Memory Model, JMM）

#### 1. 什么是 Java 内存模型？
Java 内存模型（JMM）是 Java 语言规范中定义的一组规则，描述了 **多线程环境下，变量（包括实例字段、静态字段和数组元素）的读写操作如何在内存中进行**，以及 **线程之间如何可见这些变量的修改**。JMM 主要用于 **解决 CPU 缓存、编译器优化和指令重排序** 可能带来的并发可见性问题，确保 Java 程序的执行结果符合预期。

---

#### 2. 为什么需要 Java 内存模型？
在多线程环境下，Java 程序可能运行在不同 CPU 核心上，而现代 CPU 使用缓存来提高速度。如果没有统一的内存访问规则，可能会导致以下问题：
- **可见性问题**：一个线程对变量的修改，另一个线程可能看不到。
- **有序性问题**：编译器或 CPU 可能会对指令进行优化，导致程序执行顺序和代码编写顺序不一致。
- **原子性问题**：某些操作不是原子的，可能被多个线程同时访问而导致数据不一致。

JMM 通过 **happens-before 规则** 来定义哪些操作必须可见，从而解决这些问题。

---

#### 3. Java 内存模型的核心概念

##### 3.1 主内存与工作内存
JMM 规定了 **线程与主内存的交互方式**：
- **主内存（Main Memory）**：所有共享变量都存储在主内存（类似于物理 RAM）。
- **工作内存（Working Memory）**：每个线程都有自己的工作内存（类似于 CPU 缓存），线程会从主内存拷贝变量的副本到自己的工作内存中进行操作。

**线程对变量的读写必须遵循以下规则：**
1. 线程不能直接读写主内存中的变量，必须先从主内存拷贝到自己的工作内存。
2. 变量的修改必须先写回工作内存，再同步回主内存。

这种机制可能导致**线程 A 修改变量后，线程 B 仍然看到的是旧值**，从而产生**可见性问题**。

##### 3.2 8 种内存交互操作（Java 指令）
JMM 定义了 8 种基本的内存操作：
1. **lock**：作用于主内存变量，标记为独占状态。
2. **unlock**：释放 lock，使变量可被其他线程访问。
3. **read**：从主内存读取变量到线程工作内存。
4. **load**：将 read 读取的值装载到线程的本地变量。
5. **use**：使用 load 载入的变量值进行计算。
6. **assign**：给变量赋新值。
7. **store**：把 assign 的值写回主内存。
8. **write**：把 store 的值刷新到主内存。

**示例**（单线程情况下）：  
```java
int a = 10;  // 1. read a from main memory
             // 2. load a into working memory
             // 3. assign 10 to a
             // 4. store a back to main memory
             // 5. write a into main memory
```

##### 3.3 三大并发问题
1. **可见性问题**：
   - 线程 A 修改了变量，线程 B 可能无法立即看到。
   - 解决方案：使用 `volatile` 关键字、synchronized、Lock。

2. **有序性问题**：
   - 代码执行顺序可能与程序员预期不一致（指令重排序）。
   - 解决方案：使用 `volatile`、`synchronized`、`happens-before` 规则。

3. **原子性问题**：
   - 线程 A 和线程 B 同时操作一个变量，可能导致数据丢失或错误。
   - 解决方案：使用 `synchronized`、`Lock`、`Atomic` 类（如 `AtomicInteger`）。

---

#### 4. happens-before 规则（JMM 的同步规则）
**happens-before** 关系定义了 Java 内存操作的先后顺序，确保**前一个操作的结果对后一个操作可见**。常见规则：
1. **程序次序规则**：一个线程内，代码执行顺序按照书写顺序进行。
2. **锁定规则（Monitor Lock Rule）**：`synchronized` 代码块，解锁操作 `unlock` 必须在加锁 `lock` 之后执行。
3. **volatile 变量规则**：对 `volatile` 变量的写操作，对后续的读操作可见。
4. **线程启动规则（Thread Start Rule）**：线程 A 启动线程 B，B 看到 A 在 `start()` 之前的操作。
5. **线程终止规则（Thread Termination Rule）**：线程 A 结束后，线程 B 能看到 A 的所有操作结果。
6. **线程中断规则（Thread Interruption Rule）**：对 `Thread.interrupt()` 的调用先发生于被中断线程的检测操作 `isInterrupted()`。
7. **对象终结器规则（Finalizer Rule）**：对象的 `finalize()` 方法执行前，所有可见的修改必须完成。
8. **传递性规则（Transitivity Rule）**：如果 A happens-before B，B happens-before C，则 A happens-before C。

---

#### 5. Java 内存模型的实现方式
##### 5.1 `volatile` 关键字
`volatile` 确保：
- 变量对所有线程可见（**可见性保证**）。
- 禁止指令重排序（**有序性保证**）。

示例：
```java
class VolatileExample {
    private volatile boolean flag = false;

    public void writer() {
        flag = true;  // 这个写操作对其他线程可见
    }

    public void reader() {
        if (flag) {
            System.out.println("可见！");
        }
    }
}
```

##### 5.2 `synchronized`
`synchronized` 通过**加锁保证原子性和可见性**：
```java
class SyncExample {
    private int count = 0;

    public synchronized void increment() {
        count++;
    }

    public synchronized int getCount() {
        return count;
    }
}
```

##### 5.3 `Lock`
`Lock` 提供更灵活的加锁机制，适用于复杂场景：
```java
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

class LockExample {
    private int count = 0;
    private final Lock lock = new ReentrantLock();

    public void increment() {
        lock.lock();
        try {
            count++;
        } finally {
            lock.unlock();
        }
    }

    public int getCount() {
        return count;
    }
}
```

---

### 6. 总结
1. **JMM 主要用于解决多线程环境下的可见性、有序性和原子性问题。**
2. **主内存和工作内存**：线程操作变量时，必须先从主内存读入，修改后再写回主内存。
3. **happens-before 规则**：定义了线程间的内存可见性，确保操作的有序执行。
4. **关键技术**：
   - `volatile` 解决可见性和有序性问题，但不能保证原子性。
   - `synchronized` 和 `Lock` 保证可见性、原子性和有序性。

JMM 是 Java 并发编程的核心之一，掌握 JMM 及其实现方式（`volatile`、`synchronized`、`Lock`）是编写高效并发程序的关键！ 🚀







# -------------------------------------------------------



# **JVM 运行时内存（JVM内存模型）**

**JVM 运行时内存是针对单个 Java 进程（JVM 实例）** 而存在的。每个 Java 进程都会启动一个 **独立的 JVM 实例**，并拥有自己的 **运行时数据区（Runtime Data Areas）**，包括 **堆、栈、方法区等**。

**每个 Java 进程对应一个独立的 JVM 实例**，即每个 Java 应用程序（如一个 `java` 命令启动的程序）都会有自己的一套 JVM 运行时内存。

**JVM 运行时数据区是 JVM 进程内部的内存划分**，它不会与其他 JVM 进程共享。

**如果有多个 Java 进程运行，每个进程都有自己独立的 JVM 运行时数据区**，它们之间不会直接共享堆、栈或方法区的数据。



如果你想让多个 JVM 进程共享数据，通常需要借助 **进程间通信（IPC）** 机制，比如：

- **文件、数据库**（多个 JVM 进程通过存储介质共享数据）
- **网络通信（Socket、HTTP、RPC）**
- **消息队列（Kafka、RabbitMQ）**
- **共享内存（如 Java 的 MappedByteBuffer）**

**但 JVM 自身不会直接共享堆、栈等运行时数据区**，因为它们属于各自的进程。



根据 JDK8 规范，JVM 运行时内存共分为虚拟机栈、堆、元空间、程序计数器、本地方法栈五个部分。还有一部分内存叫直接内存，属于操作系统的本地内存，也是可以直接操作的。

<img src="./Java_JVM_部分Java基础/image-20250304151149950.png" alt="image-20250304151149950" style="zoom:50%;" />

---

## **1. JVM 运行时数据区**

JVM 在运行 Java 程序时，会将内存划分为不同的区域，主要包括：
### **（1）程序计数器（PC寄存器）**

- 每个线程私有，每个线程都有自己的 PC 寄存器。存储当前线程正在执行的字节码指令地址。
- 如果线程执行的是 Java 方法，PC 记录的是 Java 字节码指令地址；如果执行的是 **native 方法**，PC 值为 **undefined**为空。
- PC 速度快，执行引擎需要依赖它来取指令。

### **（2）Java 虚拟机栈**
- 每个线程私有，生命周期与线程相同。
- 每个线程运行 Java 方法时，都会创建一个 **栈帧（Stack Frame）**，用于存储局部变量表、操作数栈、方法返回地址等信息。方法执行完毕后，栈帧会被弹出。
- **局部变量表（Local Variable Table）**：存储基本数据类型、对象引用，但不存对象本身。
- **栈溢出（StackOverflowError）**：方法调用层级过深，栈空间不足。

### **（3）本地方法栈**
- 每个线程私有，为 **Native 方法**（C/C++ 代码）提供栈空间。
- 作用类似于 Java 虚拟机栈，主要用于存放**本地**方法执行的信息。
- 可能发生 **StackOverflowError** 或 **OutOfMemoryError**。

### **（4）堆（Heap）**
- **线程共享**，所有对象实例和数组存储在堆中。
- **Java 堆是垃圾回收（GC）管理的主要区域**。
- **堆的结构**
  - **新生代（Young Generation）**：包含 Eden、Survivor（S0、S1）区，用于存放新创建的对象。
  - **老年代（Old Generation）**：存放生命周期较长的对象。
  - **JDK 8 之前的永久代（Permanent Generation）** **JDK 8 之后：** 使用本地内存 **元空间（Metaspace）**，不受 JVM 堆限制，但仍可能 OOM。
- 可能发生 **OutOfMemoryError（OOM）**。

### **（5）**方法区、元空间（Metaspace，Method Area）**（JDK 8 以前叫**永久代（PermGen）**）**

- **线程共享**，用于存储：
  - 类的元数据（类信息、方法信息、字段信息）
  - 运行时常量池（Runtime Constant Pool）
  - 静态变量（static 变量）
  - JIT 编译后的代码
- **JDK 8 之前：** 方法区在 **堆内存** 中，叫 **永久代（PermGen）**，大小固定，可能 OOM。
- **JDK 8 之后：** 使用本地内存 **元空间（Metaspace）**，不受 JVM 堆限制，但仍可能 OOM。



还有外部的

<img src="./Java_JVM_部分Java基础/image-20250327211121262.png" alt="image-20250327211121262" style="zoom:50%;" />







# 栈与堆介绍

<img src="./Java_JVM_部分Java基础/image-20250304151149950.png" alt="image-20250304151149950" style="zoom:50%;" />

## **JVM 运行时内存中栈与堆的区别**

在 JVM 运行时数据区中，**栈（Java 虚拟机栈）** 和 **堆（Heap）** 是两个最重要的内存区域。它们在 **存储内容、访问方式、生命周期、线程共享性** 等方面有明显区别。

---

### **1. 栈（Java 虚拟机栈）**
#### **概念**
- 栈是 **线程私有** 的，每个线程都会拥有一个独立的栈。
- 用于存储 **方法调用信息**，包括**局部变量、操作数栈、方法返回地址等**。

#### **特点**
| 特点             | 说明                                                         |
| ---------------- | ------------------------------------------------------------ |
| **存储内容**     | 方法调用过程中创建的**局部变量**（基本类型、对象引用），操作数栈，返回地址等 |
| **访问方式**     | **LIFO（后进先出）**，每个方法调用都会创建一个**栈帧（Stack Frame）**，方法执行结束后，栈帧出栈 |
| **是否线程共享** | **线程私有**，每个线程有自己的虚拟机栈，互不干扰             |
| **存储区域**     | 在 JVM 内存结构中，属于**线程私有**的区域，不会受到其他线程影响 |
| **分配速度**     | **分配速度快**，因为只需要**栈顶指针上移或下移**             |
| **生命周期**     | **随线程的生命周期而生**，线程终止时，栈内存也会被回收       |

#### **示例**
```java
public class StackExample {
    public static void main(String[] args) {
        int a = 10; // 局部变量，存储在栈中
        int b = 20;
        int sum = add(a, b); // 方法调用时创建新的栈帧
        System.out.println(sum);
    }

    public static int add(int x, int y) {
        int result = x + y; // 局部变量，存储在栈中
        return result;
    }
}
```
**执行过程**：
1. `main()` 方法入栈，`a`、`b`、`sum` 变量存入 **main 方法的栈帧**。
2. 调用 `add(a, b)`，创建 **add 方法的栈帧**，`x`、`y`、`result` 变量存入。
3. `add()` 方法返回值后，`add` 方法的栈帧被销毁，控制权回到 `main()`。
4. `main()` 方法执行完毕，整个栈被销毁。

---

### **2. 堆（Heap）**
#### **概念**
- **所有线程共享**，存储**对象实例**和**数组**。
- **垃圾回收器（GC）** 主要作用于堆，对无用对象进行回收。

#### **特点**
| 特点             | 说明                                                         |
| ---------------- | ------------------------------------------------------------ |
| **存储内容**     | **所有对象实例和数组**，对象的成员变量存储在堆中             |
| **访问方式**     | **任意访问**，不像栈那样受限于 LIFO 规则                     |
| **是否线程共享** | **线程共享**，所有线程都可以访问堆中的对象                   |
| **存储区域**     | 在 JVM 内存结构中，属于**线程共享**的区域                    |
| **分配速度**     | **相对较慢**，因为需要**垃圾回收（GC）** 管理对象            |
| **生命周期**     | **与应用程序运行周期一致**，只有当对象不再被引用时，GC 才会回收 |

#### **示例**
```java
class HeapExample {
    int age; // 成员变量，存储在堆中

    public HeapExample(int age) {
        this.age = age;
    }

    public static void main(String[] args) {
        HeapExample obj1 = new HeapExample(25); // obj1 存储在堆中
        HeapExample obj2 = new HeapExample(30); // obj2 也存储在堆中
    }
}
```
**执行过程**：
1. `obj1` 和 `obj2` 是 `HeapExample` 类型的对象，**存储在堆中**。
2. `obj1` 和 `obj2` 的引用变量（指针）存储在 **栈** 中。
3. 当 `obj1` 和 `obj2` 不再被引用时，GC（垃圾回收器）会自动回收它们。

---

### **3. 栈与堆的区别**
| **对比项**       | **栈（Stack）**                              | **堆（Heap）**                          |
| ---------------- | -------------------------------------------- | --------------------------------------- |
| **存储内容**     | 局部变量（基本类型、对象引用）、方法调用信息 | 对象实例、数组                          |
| **访问方式**     | LIFO（后进先出），方法调用栈帧依次入栈、出栈 | 随机访问                                |
| **是否线程共享** | 线程私有                                     | 线程共享                                |
| **分配速度**     | 速度快，直接操作栈指针                       | 速度较慢，需要垃圾回收                  |
| **生命周期**     | 方法执行完毕后，局部变量被销毁               | 对象存在于堆，直到不被引用，GC 才会回收 |
| **内存管理**     | 由 JVM 自动管理                              | 依赖垃圾回收（GC）                      |

---

### **4. 栈与堆的关系**
- **堆中的对象需要通过栈中的引用变量访问**。
- **局部变量（栈）可以存储对象引用，但对象本身存储在堆中**。
- **栈内存小但速度快，堆内存大但管理复杂**，这也是 JVM 需要垃圾回收的原因。

---

### **5. 总结**
1. **栈（Stack）**
   - **存储局部变量、方法调用信息**，线程私有，生命周期短，访问速度快。
2. **堆（Heap）**
   - **存储所有对象实例**，线程共享，生命周期长，GC 负责回收。

**核心记忆点**：**栈管执行，堆管存储**。









## 栈中存的到底是指针还是对象？

<img src="./Java_JVM_部分Java基础/image-20250327213627963.png" alt="image-20250327213627963" style="zoom:50%;" />

在 JVM 内存模型中，**栈（Java 虚拟机栈）** 存储的主要是 **局部变量**，而**对象实例通常存储在堆（Heap）中**。所以，**栈中存储的是对象的引用（类似指针），而对象本身存储在堆中**。  

---

### **1. 栈中存储的是什么？**
**在 Java 方法执行过程中，栈中存储的是局部变量，包括：**  
1. **基本数据类型（`int`、`long`、`double`、`float`、`char`、`boolean`、`byte`、`short`）**：这些变量的**值**直接存储在栈帧中。  
2. **引用数据类型（对象、数组）**：栈中存储的是对象的**引用（地址）**，对象的实际数据存储在**堆中**。  

#### **示例 1：基本数据类型**
```java
public class StackExample {
    public static void main(String[] args) {
        int a = 10; // a 直接存储在栈中
        double b = 20.5; // b 直接存储在栈中
    }
}
```
✅ **存储情况：** `a` 和 `b` 直接存储在**栈**中，不涉及堆。  

#### **示例 2：引用数据类型**
```java
class Person {
    String name;
}

public class HeapExample {
    public static void main(String[] args) {
        Person p = new Person(); // p 是对象引用，存储在栈中
        p.name = "Alice"; // name 属性存储在堆中的 Person 对象里
    }
}
```
✅ **存储情况：**  
- **`p`（对象引用）存储在栈中**，它的值是 `Person` 对象在堆中的地址。  
- **`Person` 对象存储在堆中**，其中 `name` 变量（`String` 类型）也是引用，指向堆中的 `String` 对象 `"Alice"`。  

---

### **2. 为什么对象存储在堆，而不是栈？**
JVM 采用了**堆和栈分离**的内存管理策略，主要是因为：
1. **栈的生命周期短**：方法执行完后，栈帧被销毁，而堆中的对象可能仍然需要存在（例如返回值）。
2. **栈的大小受限**：栈的内存相对较小，不适合存储大对象。
3. **对象需要在多个方法之间共享**：如果对象存储在栈中，它在方法调用结束后就会被销毁，而堆上的对象可以长期存在，并被多个栈帧中的变量引用。

---

### **3. 是否所有对象都存储在堆中？**
并不完全是！有些**特殊情况**下，对象可能不会存储在堆中，而是被优化存储在栈上：
- **逃逸分析（Escape Analysis）+ 栈上分配（Stack Allocation）**  
  JVM **通过 JIT 编译器的优化**，如果确定对象不会逃逸出方法作用域，它可能会直接在**栈上分配**，而不是堆上，减少 GC 压力。  
  ```java
  public void test() {
      Point p = new Point(1, 2); // p 可能会被优化为栈上分配
  }
  ```
  **但是！栈上分配只适用于极端优化情况，默认对象仍然存储在堆中。**

---

### **4. 总结**
| **存储位置**         | **存储内容**                                       |
| -------------------- | -------------------------------------------------- |
| **栈（Stack）**      | 方法的局部变量、基本数据类型的值、对象引用（地址） |
| **堆（Heap）**       | 实际的对象实例、数组数据                           |
| **方法区（元空间）** | 类的元数据、静态变量、常量池                       |

👉 **大多数对象都会存储在堆中，而栈中仅存放对象的引用（指针）。**





















##  堆分为哪几部分呢？

新生代，老年代。

![image-20250114142250090](./Java_JVM_部分Java基础/image-20250114142250090.png)

针对 HotSpot VM 的实现，它里面的 GC 其实准确分类只有两大种：

部分收集 (Partial GC)：

- 新生代收集（Minor GC / Young GC）：只对新生代进行垃圾收集；
- 老年代收集（Major GC / Old GC）：只对老年代进行垃圾收集。需要注意的是 Major GC 在有的语境中也用于指代整堆收集；
- 混合收集（Mixed GC）：对整个新生代和部分老年代进行垃圾收集。

整堆收集 (Full GC)：收集整个 Java 堆和方法区。

### **JVM 堆内存的结构**
JVM 的 **堆（Heap）** 是所有对象实例存储的主要区域，也是 Java 内存管理（GC）的主要区域。为了优化垃圾回收（GC）的性能，JVM 将 **堆** 划分成不同区域，主要包括：  
1. **新生代（Young Generation）**
   - **伊甸园区（Eden）**
   - **幸存区（Survivor 0 & Survivor 1）**
2. **老年代（Old Generation / Tenured Generation）**
3. **（可选）元空间（Metaspace，存储类元信息，不算堆的一部分）**（java8之后就不存在堆里面了）

---

### **1. 新生代（Young Generation）**
新生代主要存储**新创建的对象**，绝大部分对象都会在这里分配内存。由于 Java 中大多数对象生命周期较短（如局部变量对象），所以新生代会**频繁发生 Minor GC**，以便回收短生命周期的对象。

#### **新生代结构**
- **Eden（伊甸园区）**
  - **所有新创建的对象最初都分配在 Eden 区**（除非是大对象，直接进入老年代）。
  - 当 Eden 区内存满时，会触发 **Minor GC**，回收未被引用的对象，并将存活对象移动到 Survivor 区。
  
- **Survivor 0（S0）、Survivor 1（S1）**
  - 存活对象从 **Eden** 复制到 **Survivor 0**（S0）。
  - 在下一次 GC 时，如果 S0 中的对象仍存活，它们会被复制到 **Survivor 1**（S1）。
  - 经过几次 Minor GC 后，仍存活的对象会被移动到 **老年代**。

> **比例**（默认情况下）：`Eden : Survivor0 : Survivor1 = 8:1:1`，即新生代占整个堆的 **1/3** 左右。

---

### **2. 老年代（Old Generation / Tenured Generation）**
- **长期存活的对象会被移动到老年代**（如多次经历 Minor GC 仍存活的对象）。
- **存储生命周期较长的对象**，例如：
  - 经过多次 GC 仍未被回收的对象
  - 大对象（超过一定大小的对象可能直接进入老年代）
- **当老年代空间不足时，会触发 Major GC（Full GC）**，这个 GC 过程通常会暂停整个 JVM（STW，Stop The World）。

---

### **3. 垃圾回收的触发**
#### **（1）Minor GC**
- 发生在 **新生代（Young Generation）**，当 Eden 区满时触发。
- **存活的对象会被复制到 Survivor 区，未存活的对象被回收**。
- 由于新生代 GC 采用 **复制算法**，所以 Minor GC **速度快**。

#### **（2）Major GC（Full GC）**
- 发生在 **老年代（Old Generation）**，当老年代空间不足时触发。
- **通常会伴随 Minor GC 进行**，回收整个堆（包括新生代 + 老年代）。
- **STW（Stop The World）时间长**，会影响应用程序的性能。

---

### **4. 堆中的大对象 & 直接进入老年代**
有些对象可能**直接进入老年代**，而不经过新生代，比如：
- **大对象（如超大数组）**
- **长期存活的对象（对象年龄达到某个阈值）**

在 **JVM 参数 `-XX:PretenureSizeThreshold`** 中，可以设定超过一定大小的对象**直接分配到老年代**，避免在新生代中发生复制。

---

### **5. 总结**
| **区域**                        | **作用**                         | **触发 GC**                    |
| ------------------------------- | -------------------------------- | ------------------------------ |
| **新生代（Young）**             | 存储新创建的对象                 | Minor GC                       |
| **Eden**                        | 新生对象的初始分配               | Eden 满时触发 GC               |
| **Survivor 0 / 1**              | 存活对象交换存储区               | 经过多次 GC 的对象移动到老年代 |
| **老年代（Old）**               | 存储生命周期长的对象             | Full GC（STW）                 |
| **（可选）元空间（Metaspace）** | 存储类的元数据（方法、常量池等） | Metaspace 满时可能触发 Full GC |

JVM 通过**分代垃圾回收机制**优化了不同生命周期对象的管理，从而提升 GC 效率。











# 程序计数器PC

## **JVM 运行时数据区中的 PC（程序计数器）**

#### **1. PC 程序计数器是什么？**

PC（Program Counter，程序计数器）是 JVM 运行时数据区中的一个**小型内存区域**，用于存储当前线程**正在执行的字节码指令的地址**。它相当于**指向下一条将要执行的指令的地址**。  

#### **2. PC 计数器的作用**
1. **存储当前线程正在执行的字节码指令地址**（下一条待执行的指令地址）。  
2. **控制程序流程**，如顺序执行、分支（if/else、循环）、方法调用和返回等。  
3. **支持多线程切换**：
   - Java 是多线程环境，每个线程都有自己独立的 **PC 计数器**。
   - 线程切换时，PC 计数器会保存当前线程的执行位置，等线程重新调度时，从该位置继续执行。  

#### **3. PC 计数器的特点**
- **线程私有**：每个线程都有自己的 PC 计数器，互不影响。  
- **存储的值**：
  - **当前线程正在执行的字节码指令地址**（如果当前线程正在执行 Java 方法）。  
  - **如果执行的是 Native 方法，则 PC 计数器的值为空（Undefined）**。  
- **占用内存极小**：PC 计数器只是一个**很小的内存空间**（一般是 4 字节或 8 字节）。  

#### **4. PC 计数器的示例**
```java
public class PCRegisterExample {
    public static void main(String[] args) {
        int a = 5;      // PC 计数器指向这一行的指令地址
        int b = 10;     // PC 计数器更新到这里
        int c = a + b;  // PC 计数器继续更新
        System.out.println(c); // 执行方法调用，PC 计数器更新到 println 方法入口
    }
}
```
在这个过程中，**PC 计数器不断更新，指向每条正在执行的指令地址**。

---

#### **5. PC 计数器与 CPU 指令计数器的区别**
| **对比项**          | **PC 计数器（JVM）**                | **CPU 指令计数器**              |
| ------------------- | ----------------------------------- | ------------------------------- |
| **作用**            | 指向当前正在执行的字节码指令地址    | 指向当前正在执行的 CPU 指令地址 |
| **作用范围**        | JVM 字节码（Java 虚拟机执行的指令） | 计算机底层指令（机器码）        |
| **多线程支持**      | 每个 Java 线程都有自己的 PC 计数器  | 物理 CPU 只能一次执行一个线程   |
| **是否受 JVM 影响** | 受 JVM 运行时环境管理               | 受 CPU 硬件控制                 |

---

### **6. PC 计数器的总结**
| **特点**     | **描述**                                                    |
| ------------ | ----------------------------------------------------------- |
| **作用**     | 记录当前线程正在执行的字节码指令地址                        |
| **线程独立** | 每个线程都有自己的 PC 计数器，线程切换时不会相互影响        |
| **存储值**   | Java 方法：当前执行的指令地址；Native 方法：PC 计数器值为空 |
| **大小**     | 占用极少内存，一般是 4 或 8 字节                            |
| **关系**     | PC 计数器是 JVM 运行时数据区的一部分                        |

PC 计数器虽然很小，但它是 **保证 Java 代码能够正确执行的关键**，尤其是在多线程环境下，它帮助 JVM 记录每个线程的执行位置，实现线程间的任务切换！ 🚀













# 方法区（元空间）

## **JVM 运行时数据区中的方法区（元空间）**

#### **1. 方法区（Method Area）是什么？**
方法区是 JVM 运行时数据区的一部分，**主要存储类的元数据（Metadata）、常量、静态变量、JIT 编译后的代码等信息**。方法区在 JDK 8 之前被称为 **永久代（PermGen）**，从 **JDK 8 开始被替换为元空间（Metaspace）**。

#### **2. 方法区存储哪些内容？**
方法区主要存储**类相关的数据**，包括：
1. **类的元数据（Class Metadata）**
   - 类的全限定名（如 `java.lang.String`）
   - 类的访问修饰符（public、private、abstract、final 等）
   - 父类、接口信息
   - 字段（成员变量）和方法信息
   - 方法的字节码（JIT 编译后的机器码）
2. **运行时常量池（Runtime Constant Pool）**
   - 字面量（如 `"Hello"`、整数 `100`）
   - 符号引用（类名、方法名、字段名）
   - 直接引用（JIT 编译后优化的指针）
3. **静态变量（Static Variables）**
   - 类的 `static` 变量存储在方法区中，属于 **类级别**，不会因实例化对象而重复创建。
4. **JIT 编译后的代码**
   - Java 代码经过即时编译（JIT）后，部分热点代码会被优化为**本地机器码**，这些优化后的指令存储在方法区中，以提升性能。

---

### **3. 方法区（永久代 vs. 元空间）**
| **版本**     | **JDK 7 及之前（永久代 PermGen）**            | **JDK 8 及之后（元空间 Metaspace）**             |
| ------------ | --------------------------------------------- | ------------------------------------------------ |
| **存储位置** | 堆内存（Heap）的一部分                        | 本地内存（Native Memory）                        |
| **大小**     | 由 `-XX:MaxPermSize` 控制，容易 OOM           | 由物理内存决定，可用 `-XX:MaxMetaspaceSize` 限制 |
| **回收**     | GC 只回收常量池中的无用常量，不会回收类元数据 | GC 可卸载无用类（减少内存占用）                  |
| **问题**     | 容量固定，类多时可能 OOM                      | 动态扩展，不易 OOM，但可能占用过多内存           |

在 **JDK 8 之后**，**方法区被移动到本地内存（Metaspace）**，避免了 `OutOfMemoryError: PermGen space`，但如果 `Metaspace` 占用过多本地内存，仍然可能导致 `OutOfMemoryError: Metaspace`。

---

### **4. 方法区的垃圾回收（GC）**
方法区的 GC 主要回收**运行时常量池的无用常量**和**无用的类元数据**：
1. **无用常量回收**
   - 如果一个常量（字符串、数字等）没有任何地方引用，则会被 GC 释放。
   - 例如：运行时动态生成的 `String` 放入常量池，但之后不再使用，GC 可能会回收它。

2. **无用类的回收**
   - 一个类满足以下三个条件时，可以被 GC：
     1. 该类的所有实例都被回收（堆中不存在该类的实例）。
     2. 该类的 `ClassLoader` 已经被回收（即类加载器已失效）。
     3. 该类的 `Class` 对象没有被任何地方引用（无法通过反射访问）。
   - 例如：一些动态生成的类（如 CGLib 代理类）在不再使用后，可能会被回收。

> 由于类的元数据通常不需要频繁回收，因此方法区的 GC 频率较低，主要依赖 **Full GC** 进行清理。

---

### **5. JVM 参数配置（JDK 8 及之后 Metaspace）**
- **`-XX:MetaspaceSize=<size>`**：设置初始 Metaspace 大小。
- **`-XX:MaxMetaspaceSize=<size>`**：设置最大 Metaspace 大小。
- **`-XX:+PrintGCDetails`**：打印 GC 详情，观察方法区的垃圾回收情况。

---

### **6. 方法区的总结**
| **特性**     | **描述**                                                     |
| ------------ | ------------------------------------------------------------ |
| **作用**     | 存储类的元数据、常量池、静态变量、JIT 编译后的代码           |
| **线程共享** | 方法区是 JVM 运行时数据区中**唯一一个**所有线程共享的区域    |
| **存储位置** | JDK 8 之后方法区被移到本地内存（Metaspace）                  |
| **GC 机制**  | 主要回收常量池中的无用常量和无用的类元数据                   |
| **常见异常** | JDK 7 及之前：`OutOfMemoryError: PermGen space` <br> JDK 8 及之后：`OutOfMemoryError: Metaspace` |

在现代 Java 版本中，方法区的存储方式（Metaspace）更加灵活，减少了 OOM 发生的可能性，但仍然需要合理管理 Metaspace 大小，避免过度占用本地内存。 🚀



## 方法区中的方法的执行过程？

<img src="./Java_JVM_部分Java基础/image-20250327214644966.png" alt="image-20250327214644966" style="zoom:50%;" />

### **方法区中的方法执行过程（方法调用与执行）**  

在 JVM 中，**方法区**（Metaspace）存储了类的方法信息，包括方法的字节码、JIT 编译后的本地代码、方法的访问修饰符等。当一个方法被调用时，JVM 需要经过多个步骤来执行它，包括**方法解析、方法调用、栈帧分配、执行字节码等**。  

---

### **1. 方法的基本存储结构**
在方法区中，每个方法的相关信息都会被存储：
- **方法的字节码**（Bytecode）：JVM 执行的方法指令集。
- **方法符号引用**（Symbolic References）：方法的名称、描述符（参数、返回值）。
- **方法运行时信息**：方法的访问权限、是否为静态方法等。
- **方法的 JIT 编译结果**（如果已编译）：热点方法会被即时编译为机器码，提高执行效率。

---

### **2. 方法的执行过程**
当一个方法被调用时，JVM 需要经过以下几个主要步骤：

#### **① 方法解析（Method Resolution）**
- 当类加载完成后，方法的符号引用需要解析成**直接引用**。
- 解析过程中，JVM 会根据方法名称和描述符在方法区中查找匹配的方法。
- 如果方法是**虚方法**（非 `static` 和 `private`），需要依赖**虚方法表（vtable）**进行动态绑定。

---

#### **② 方法调用（Method Invocation）**
JVM 方法调用分为以下几种情况：
1. **静态方法（Static Method）**
   - 直接使用方法区的符号引用找到方法地址。
   - 例如：
     ```java
     public static void staticMethod() {
         System.out.println("Static method called");
     }
     ```
   - **JVM 指令**：
     
     ```assembly
     invokestatic #method
     ```
   
2. **实例方法（非静态方法）**
   - 需要通过**虚方法表（Virtual Method Table, vtable）**进行动态分派。
   - 例如：
     ```java
     class A {
         void instanceMethod() {
             System.out.println("Instance method called");
         }
     }
     ```
   - **JVM 指令**：
     ```assembly
     invokevirtual #method
     ```

3. **构造方法（Constructor）**
   - 使用 `invokespecial` 指令直接调用。
   - 例如：
     ```java
     class A {
         A() { System.out.println("Constructor called"); }
     }
     ```
   - **JVM 指令**：
     ```assembly
     invokespecial #method
     ```

4. **接口方法（Interface Method）**
   - 需要通过**接口方法表（itable）**查找方法的实际实现。
   - 例如：
     ```java
     interface I {
         void interfaceMethod();
     }
     ```
   - **JVM 指令**：
     ```assembly
     invokeinterface #method
     ```

---

#### **③ 方法执行（Method Execution）**
- JVM 在**Java 虚拟机栈（栈帧）**中为该方法分配一个新的**栈帧（Stack Frame）**，用于存储：
  - **局部变量表（Local Variables）**：方法参数、局部变量。
  - **操作数栈（Operand Stack）**：执行计算所需的操作数。
  - **动态链接（Dynamic Linking）**：指向方法区的符号引用。
  - **返回地址（Return Address）**：记录方法返回后，应该跳转到的指令地址。

- **字节码解释执行**：
  - JVM 通过**字节码解释器**逐条执行方法的指令，或者如果是热点方法，则通过**JIT 编译**直接执行机器码。

---

#### **④ 方法返回（Method Return）**
- **正常返回**：
  - 方法执行完毕，返回值放入调用者的操作数栈。
  - 栈帧弹出，控制权返回调用方。
  - 使用 `ireturn`（返回 int）、`areturn`（返回对象）、`return`（void 方法）。

- **异常返回**：
  - 如果方法执行过程中抛出异常，JVM 需要在**异常表（Exception Table）**查找异常处理器，若找不到，则向上抛出异常，直到 `main` 方法仍未捕获，则 JVM 终止程序。

---

### **3. 方法执行示例**
#### **Java 代码**
```java
public class MethodExecutionExample {
    public static int add(int a, int b) {
        int sum = a + b;
        return sum;
    }

    public static void main(String[] args) {
        int result = add(10, 20);
        System.out.println(result);
    }
}
```

#### **JVM 字节码**
```assembly
// main 方法入口
0: bipush 10         // 压入 10
2: bipush 20         // 压入 20
4: invokestatic #2   // 调用 add 方法

// add 方法
0: iload_0           // 加载第一个参数 a
1: iload_1           // 加载第二个参数 b
2: iadd              // 计算 a + b
3: ireturn           // 返回计算结果
```

---

### **4. JIT 编译优化**
- 热点方法会被 **JIT 编译器**（Just-In-Time Compiler）优化为**机器码**，提高性能。
- 方法的 JIT 编译结果存储在**方法区（Metaspace）**中，后续执行时直接调用已优化的代码，而不是解释执行字节码。

---

### **5. 方法执行过程总结**
| **步骤**       | **描述**                                                     |
| -------------- | ------------------------------------------------------------ |
| **方法解析**   | 解析符号引用，确定方法在方法区中的地址                       |
| **方法调用**   | 通过 `invokestatic`、`invokevirtual`、`invokeinterface` 等指令调用方法 |
| **栈帧分配**   | 在栈中分配栈帧，存储局部变量、操作数栈、动态链接等           |
| **字节码执行** | 解释执行字节码，或者 JIT 直接执行优化后的机器码              |
| **方法返回**   | 通过 `ireturn`、`areturn`、`return` 返回结果，并释放栈帧     |

在 Java 代码运行过程中，**方法的执行涉及方法区、栈、堆等多个内存区域的交互**，理解这个流程对于优化 Java 程序的性能至关重要！ 🚀









## 方法区中还有哪些东西？

https://xiaolincoding.com/interview/jvm.html#方法区中还有哪些东西

<img src="./Java_JVM_部分Java基础/image-20250304152953782.png" alt="image-20250304152953782" style="zoom: 50%;" />









# String s = new String（“abc”）执行过程中分别对应哪些内存区域？

String 保存在字符串常量池中，不同于其他对象，它的值是不可变的，且可以被多个引用共享。

<img src="./Java_JVM_部分Java基础/image-20250304153038590.png" alt="image-20250304153038590" style="zoom:50%;" />

### **String 保存在哪里？**  
在 JVM 运行时内存中，`String` 类型的存储位置与其创建方式密切相关，主要涉及 **堆（Heap）、方法区（Method Area，包含运行时常量池）、栈（Stack）** 等不同内存区域。  

---

### **`String s = new String("abc")` 的执行过程与内存分配**
```java
String s = new String("abc");
```
该代码的执行过程涉及多个步骤，影响多个内存区域，我们一步步拆解：

#### **1. 解析 `new String("abc")`**
1. **"abc" 这个字符串字面量**：  
   - **检查**：JVM 先检查**运行时常量池（方法区）**中是否已经存在 `"abc"`。
   - **存储**：如果不存在，则 `"abc"` 这个字面量会被存入 **方法区的运行时常量池**，便于重用。  

2. **创建 `String` 对象**：
   - `new String("abc")` 在 **堆（Heap）** 中创建一个新的 `String` 对象，并将 `"abc"` 作为**值**存储在 `char[]` 数组（JDK 8 及以上为 `byte[]`）。
   - 该 `String` 对象的 **value 引用** 指向 **常量池中的 "abc"**，即 `"abc"` 并不会重新分配，只是被引用。

3. **栈（Stack）中存储引用变量**：
   - 在 **当前线程的 Java 虚拟机栈**（JVM Stack）中的 **局部变量表**（Local Variables Table）存储了**引用 `s`**，它指向堆中的 `String` 对象。

---

### **2. `String s = new String("abc")` 对应的内存区域**
| **内存区域**               | **存储内容**                                                 |
| -------------------------- | ------------------------------------------------------------ |
| **方法区（运行时常量池）** | `"abc"` 字面量（只存储一份）                                 |
| **堆（Heap）**             | `String` 对象（`new String("abc")`），它的 `value` 指向常量池的 `"abc"` |
| **栈（Stack）**            | `s` 变量，存储的是**指向堆中 `String` 对象的引用**           |

---

### **3. 内存示意图**
```plaintext
方法区（运行时常量池）
┌───────────────────────────────┐
│  "abc" （字符串字面量）       │
└───────────────────────────────┘
            ▲
            │
堆（Heap）
┌───────────────────────────────┐
│  String 对象 (new String("abc")) │
│  value 指向 -> "abc" (常量池)   │
└───────────────────────────────┘
            ▲
            │
栈（Stack）
┌───────────────────────────────┐
│  s → 指向堆中的 String 对象     │
└───────────────────────────────┘
```

---

### **4. `String s = "abc";` vs `String s = new String("abc");`**
```java
String s1 = "abc";                   // 方式 1
String s2 = new String("abc");        // 方式 2
```
| **代码**                         | **存储位置**                                 | **是否创建新对象**             |
| -------------------------------- | -------------------------------------------- | ------------------------------ |
| `String s1 = "abc";`             | **只存于常量池**                             | **不会创建新对象**（如果已有） |
| `String s2 = new String("abc");` | **堆中创建新对象**，value 指向常量池 `"abc"` | **总是创建新对象**             |

**区别：**
- **方式 1（字面量赋值）**：只在**常量池**中查找并引用，避免堆内存浪费，推荐使用。
- **方式 2（`new` 关键字）**：**额外创建一个 `String` 对象**，虽然 `value` 仍指向常量池 `"abc"`，但会多占用一次堆空间。

---

### **5. `intern()` 方法的作用**
如果希望将 `new String("abc")` 创建的对象指向**常量池**中的 `"abc"`，可以使用 `intern()` 方法：
```java
String s1 = "abc";
String s2 = new String("abc").intern();
System.out.println(s1 == s2);  // true
```
`intern()` 方法会让 `s2` 指向方法区中的 `"abc"`，避免重复存储。

---

### **6. 总结**
- **`"abc"` 是字符串字面量，存储在** **方法区（运行时常量池）**。
- **`new String("abc")` 在堆中创建一个新的 `String` 对象**，但它的 `value` 仍然指向常量池中的 `"abc"`。
- **栈中只存储引用**，实际的 `String` 对象存储在**堆**中。
- **直接赋值（`String s = "abc";`）比 `new String("abc")` 更节省内存**，因为它不会在堆上重复创建对象。







# -------------------------------------------------------

# Java四种引用类型

引用类型主要分为强软弱虚四种：

<img src="./Java_JVM_部分Java基础/image-20250304153202642.png" alt="image-20250304153202642" style="zoom:50%;" />



你说的是 **Java 的四种引用类型（强引用、软引用、弱引用、虚引用）**，这些是 **GC（垃圾回收）相关的引用类型**，用于控制对象的生命周期。  

---

### **1. 强引用（Strong Reference）**
**特点**：

- **最常见**，默认情况下所有对象都是强引用。
- **不会被 GC（垃圾回收）回收**，即使内存不足，也不会自动释放。
- 只有当对象**不再被引用**，GC 才会回收它。

**示例**：
```java
Object obj = new Object();  // 强引用，GC 不会回收
```
**什么时候会被回收？**
- 当 `obj = null;` 时，原对象变成垃圾对象，下次 GC 时可能被回收。

---

### **2. 软引用（Soft Reference）**
**特点**：
- **适用于缓存**，当内存**充足**时，不会被回收；当**内存不足**时，GC 会回收软引用对象，防止 OOM（OutOfMemoryError）。
- 适用于**缓存数据**（如图片、查询结果等）。

**示例**：
```java
import java.lang.ref.SoftReference;

public class SoftReferenceExample {
    public static void main(String[] args) {
        SoftReference<String> softRef = new SoftReference<>(new String("Soft Reference"));
        System.out.println(softRef.get());  // 可能存在

        // 触发 GC
        System.gc();

        System.out.println(softRef.get());  // 可能被回收（如果内存不足）
    }
}
```
**应用场景**：
- **缓存系统**（如 Web 缓存、数据库查询缓存）。

---

### **3. 弱引用（Weak Reference）**
**特点**：
- **比软引用更弱**，只要 GC 运行，无论内存是否足够，都会回收弱引用对象。
- 适用于**短生命周期的对象**，比如 **WeakHashMap**。

**示例**：
```java
import java.lang.ref.WeakReference;

public class WeakReferenceExample {
    public static void main(String[] args) {
        WeakReference<String> weakRef = new WeakReference<>(new String("Weak Reference"));
        System.out.println(weakRef.get());  // 可能存在

        System.gc();  // 强制 GC

        System.out.println(weakRef.get());  // 一定为 null
    }
}
```
**应用场景**：
- **WeakHashMap**：一个**键为弱引用**的 `HashMap`，当键没有强引用时，GC 会回收键值对。
```java
import java.util.WeakHashMap;

public class WeakHashMapExample {
    public static void main(String[] args) {
        WeakHashMap<Object, String> map = new WeakHashMap<>();
        Object key = new Object();
        map.put(key, "WeakHashMap Value");

        System.out.println(map);  // {java.lang.Object@xxxx=WeakHashMap Value}

        key = null;
        System.gc();  // 强制 GC
        System.out.println(map);  // 可能为空 {}
    }
}
```

---

### **4. 虚引用（Phantom Reference）**
**特点**：
- **最弱的引用**，对象**随时可能被 GC 回收**。
- **不能通过 `get()` 获取对象**，永远返回 `null`。
- **配合 `ReferenceQueue` 监控对象是否被回收**（用于**管理直接内存**，比如 `NIO`）。

**示例**：
```java
import java.lang.ref.PhantomReference;
import java.lang.ref.ReferenceQueue;

public class PhantomReferenceExample {
    public static void main(String[] args) {
        ReferenceQueue<String> queue = new ReferenceQueue<>();
        PhantomReference<String> phantomRef = new PhantomReference<>(new String("Phantom Reference"), queue);

        System.out.println(phantomRef.get());  // 永远为 null

        System.gc();  // 强制 GC
        System.out.println(queue.poll() != null ? "对象被回收" : "对象未被回收");
    }
}
```
**应用场景**：
- **监控对象回收**（如**NIO 直接内存释放**）。

---

### **总结**
| **引用类型**                   | **GC 规则**        | **存活时间**               | **常见用途**                |
| ------------------------------ | ------------------ | -------------------------- | --------------------------- |
| **强引用（StrongReference）**  | 永不回收           | 只要对象可达，就不会被回收 | 普通对象                    |
| **软引用（SoftReference）**    | 低内存时回收       | 仅在内存不足时被 GC        | 缓存（图片、查询结果）      |
| **弱引用（WeakReference）**    | 只要 GC 发生就回收 | GC 运行时一定会回收        | WeakHashMap（临时对象缓存） |
| **虚引用（PhantomReference）** | GC 运行时回收      | 仅用于 GC 监控             | 管理直接内存（如 NIO）      |

**结论**：
- **强引用**：普通对象，GC 不会主动回收。
- **软引用**：适用于**缓存**，内存不足时回收。
- **弱引用**：适用于**临时对象**，GC 运行时一定会回收。
- **虚引用**：用于**对象回收的监控**，需要配合 `ReferenceQueue`。

希望这个解释能帮助你理解四种引用的区别！如果有不懂的地方，欢迎继续问~ 😊

















## 弱引用了解吗?举例说明在哪里可以用?

<img src="./Java_JVM_部分Java基础/image-20250327215845957.png" alt="image-20250327215845957" style="zoom:50%;" />





# 内存泄漏和内存溢出

<img src="./Java_JVM_部分Java基础/image-20250327220036110.png" alt="image-20250327220036110" style="zoom:50%;" />

## **1. 内存泄漏（Memory Leak）**

**概念**：
- **内存泄漏**指的是**程序不再使用的对象**仍然**被引用**，导致 GC 不能回收它们，进而导致**内存长期占用**。
- **不会立即导致程序崩溃**，但会**逐渐增加内存使用**，最终可能导致**内存溢出（OutOfMemoryError）**。

**常见原因**：

### **1. 静态集合类（如 `Map`、`List`）存放大量对象**

```java
static List<Object> list = new ArrayList<>();
public static void main(String[] args) {
    while (true) {
        list.add(new Object());  // list 永远不会释放，导致内存泄漏
    }
}
```

那么如何优化呢？第一，尽量减少静态变量；第二，如果使用单例，尽量采用懒加载。



### **2. 未关闭的资源（流、数据库连接、Socket）**

```java
public void readFile() {
    FileInputStream fis = new FileInputStream("file.txt");
    // 忘记调用 fis.close(); 资源不会释放，可能造成泄漏
}
```
**修正：**
```java
try (FileInputStream fis = new FileInputStream("file.txt")) {
    // 正确使用 try-with-resources 自动释放资源
}
```

<img src="./Java_JVM_部分Java基础/image-20250327221412208.png" alt="image-20250327221412208" style="zoom:50%;" />



### **3. 监听器未正确移除**

```java
public class MyClass {
    public void registerListener() {
        someComponent.addListener(new EventListener() {
            @Override
            public void onEvent() {
                System.out.println("Event triggered");
            }
        });
    }
}
```
- **匿名内部类持有外部类引用**，但 `someComponent` 没有提供 `removeListener()`，导致 `MyClass` 不能被回收。





### **4. ThreadLocal 变量未清理**

ThreadLocal提供了线程本地变量，它可以保证访问到的变量属于当前线程，每个线程都保存有一个变量副本，每个线程的变量都不同。ThreadLocal相当于提供了一种线程隔离，将变量与线程相绑定，从而实现线程安全的特性。

```java
private static final ThreadLocal<byte[]> threadLocal = new ThreadLocal<>();
public static void main(String[] args) {
    threadLocal.set(new byte[1024 * 1024 * 10]);  // 10MB
    threadLocal.remove();  // 若不调用 remove()，对象会一直占用内存
}
```

<img src="./Java_JVM_部分Java基础/image-20250327221439885.png" alt="image-20250327221439885" style="zoom:50%;" />





<img src="./Java_JVM_部分Java基础/image-20250327221505472.png" alt="image-20250327221505472" style="zoom:50%;" />









---

## **2. 内存溢出（OutOfMemoryError, OOM）**

**概念**：
- **内存溢出**是指**程序需要的内存**超过了**JVM 的最大可用内存**，导致 `OutOfMemoryError`。
- 发生 OOM 时，**GC 也无法回收足够的内存**，程序会崩溃。

**常见 OOM 类型**：
1. **堆内存溢出（Java Heap Space）**
   - 触发条件：创建太多对象，导致**堆区内存**不足。
   ```java
   List<byte[]> list = new ArrayList<>();
   while (true) {
       list.add(new byte[1024 * 1024]);  // 每次申请 1MB 内存
   }
   ```
   - 解决方案：
     - **增加堆大小**：`-Xmx512m`（最大堆）
     - **检查是否存在缓存未清理**

2. **方法区溢出（Metaspace / PermGen Space）**
   - 触发条件：**大量动态创建类（如反射、CGLIB 代理）**导致方法区占满。
   ```java
   while (true) {
       Enhancer enhancer = new Enhancer();
       enhancer.setSuperclass(OOMTest.class);
       enhancer.setUseCache(false);
       enhancer.setCallback((MethodInterceptor) (obj, method, args1, proxy) -> proxy.invokeSuper(obj, args1));
       enhancer.create();  // 每次都会生成新类，占用 Metaspace
   }
   ```
   - 解决方案：
     - **增加 Metaspace 大小**：`-XX:MaxMetaspaceSize=256m`
     - **减少动态代理类的创建**

3. **栈溢出（StackOverflowError）**
   - 触发条件：**递归调用无终止条件**导致栈空间耗尽。
   ```java
   public void recursiveMethod() {
       recursiveMethod();  // 无限递归
   }
   ```
   - 解决方案：
     - **限制递归深度**
     - **增加栈大小**：`-Xss1m`

4. **直接内存溢出（Direct Buffer Memory）**
   - 触发条件：NIO 分配过多的**直接内存**（`ByteBuffer.allocateDirect`）。
   ```java
   ByteBuffer.allocateDirect(1024 * 1024 * 1024);  // 申请 1GB 直接内存
   ```
   - 解决方案：
     - **增加直接内存限制**：`-XX:MaxDirectMemorySize=512m`
     - **使用 `ByteBuffer.allocate()`（堆内存）替代 `allocateDirect()`**

---

## **3. 内存泄漏 vs. 内存溢出**

| 对比项       | **内存泄漏（Memory Leak）**                 | **内存溢出（OutOfMemoryError）** |
| ------------ | ------------------------------------------- | -------------------------------- |
| **定义**     | 无法回收的**无用对象**                      | 申请内存超出 JVM 限制            |
| **影响**     | **长期占用内存**，可能导致 OOM              | **程序直接崩溃**                 |
| **触发方式** | **引用未释放**（集合、监听器、ThreadLocal） | **创建过多对象**                 |
| **修复方式** | **确保对象可回收**                          | **优化代码，增加内存限制**       |

---

## **4. 如何避免内存泄漏和内存溢出？**

#### **避免内存泄漏**
- **使用 `WeakReference` 替代强引用**
- **静态集合**使用**定期清理**（如 `WeakHashMap`）
- **监听器、回调**在不需要时及时**移除**
- **数据库连接、文件流**使用 `try-with-resources`
- **ThreadLocal** 在使用后 **调用 `remove()`**

#### **避免内存溢出**
- **优化数据结构**，避免存储**大量对象**
- **避免递归调用**，增加**递归终止条件**
- **增加 JVM 内存参数**
  ```shell
  java -Xms512m -Xmx1024m -XX:MaxMetaspaceSize=256m
  ```
- **使用 `jconsole`、`VisualVM`、`MAT` 监控 JVM 内存**
  ```shell
  jmap -histo:live <pid>  # 查看堆中对象
  jmap -dump:format=b,file=heap.hprof <pid>  # 导出堆快照
  ```

---

## **总结**

1. **内存泄漏**是**长期占用无用对象**，不会立即崩溃，但会**逐步耗尽内存**，导致 **OOM**。
2. **内存溢出**是 **申请的内存超过 JVM 限制**，会**直接崩溃**，比如**堆满、栈溢出、方法区溢出等**。
3. **避免方法**：
   - **内存泄漏**：及时释放资源（流、监听器、缓存）。
   - **内存溢出**：优化对象使用，调整 JVM 参数，使用监控工具分析。

希望这个回答能帮到你！如果有不明白的地方，可以随时问 😊







# 对象、类初始化和类加载

## java创建对象的过程

<img src="./Java_JVM_部分Java基础/image-20250304154626643.png" alt="image-20250304154626643" style="zoom:50%;" />



### **Java 创建对象的过程**
在 Java 中，创建对象的过程大致可以分为 **五个步骤**：

1. **类加载检查**  
   - 当 `new` 关键字创建对象时，JVM 先检查该类是否已被加载（通过 **类加载器**）。
   - 若未加载，则会触发 **类加载（Class Loading）** 过程，执行静态代码块（`static {}`）。

2. **分配内存（堆）**  
   - JVM 在 **堆（Heap）** 中为对象 **分配内存**。
   - 若**开启 TLAB（线程本地分配缓存）**，会优先在 TLAB 中分配。

3. **初始化默认值**  
   - 为对象的实例变量赋默认值（如 `int -> 0, boolean -> false, object -> null`）。

4. **执行构造方法**  
   - 调用对象的 **构造方法（Constructor）**，进行初始化。
   - 如果类继承了父类，会**先调用父类的构造方法**。

5. **返回对象引用**  
   - `new` 关键字返回对象的**引用地址**，指向堆中的实例。

---

### **示例代码**
```java
class Person {
    String name;
    int age;

    // 构造方法
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
        System.out.println("Person 对象被创建！");
    }

    public void introduce() {
        System.out.println("你好，我叫 " + name + "，今年 " + age + " 岁。");
    }
}

public class ObjectCreationExample {
    public static void main(String[] args) {
        // 1. 创建对象
        Person p1 = new Person("张三", 25);

        // 2. 调用方法
        p1.introduce();
    }
}
```

---

### **执行流程**
假设 `Person p1 = new Person("张三", 25);` 执行：
1. **类检查**：检查 `Person` 是否已加载，若未加载，则执行类加载。
2. **分配内存**：在堆内存分配 `Person` 实例，并初始化 `name` 和 `age`（默认 `null/0`）。
3. **初始化默认值**：`name = null, age = 0`。
4. **调用构造方法**：赋值 `name = "张三"`, `age = 25`，打印 `"Person 对象被创建！"`。
5. **返回引用**：`p1` 变量存储的是**堆中的对象地址**。

---

### **补充：四种创建对象的方式**
1. **使用 `new` 关键字（最常见）**
   ```java
   Person p1 = new Person("张三", 25);
   ```
2. **使用反射**
   ```java
   Person p2 = Person.class.getConstructor(String.class, int.class).newInstance("李四", 30);
   ```
3. **使用 `clone()`**
   ```java
   Person p3 = (Person) p1.clone(); // 需实现 Cloneable 接口
   ```
4. **使用序列化**
   ```java
   ObjectInputStream ois = new ObjectInputStream(new FileInputStream("person.ser"));
   Person p4 = (Person) ois.readObject();
   ```

---

### **总结**
- `new` 创建对象时，JVM 会**检查类加载**、**分配堆内存**、**初始化默认值**、**执行构造方法**、**返回引用**。
- 还有 **反射、克隆、序列化** 方式可以创建对象。
- 了解对象创建过程，有助于理解 **内存管理、垃圾回收** 和 **性能优化**。



## 对象生命周期

### **Java 对象的生命周期**
在 Java 中，对象的生命周期指的是 **对象从创建到被回收的整个过程**。主要包括以下 **五个阶段**：

1. **对象创建（Born）**
2. **对象使用（In Use）**
3. **不可达（Invisible）**
4. **等待回收（Waiting for GC）**
5. **对象被回收（Collected）**

---

### **1. 对象创建（Born）**
当使用 `new` 关键字、反射、克隆、序列化等方式创建对象时，JVM 会在 **堆内存（Heap）** 中为对象分配空间，并初始化实例变量。

```java
Person p = new Person("张三", 25);
```
> **关键点：**
> - JVM 在**堆**上分配对象，并初始化其成员变量（默认值）。
> - `p` 存储的是**对象的引用地址**，实际数据存储在堆内存中。
> - 构造方法被调用，完成对象初始化。

---

### **2. 对象使用（In Use）**
对象被创建后，可以通过引用变量访问和操作其数据：
```java
p.introduce();  // 访问对象方法
p.name = "李四"; // 修改对象属性
```
> **关键点：**
> - 只要对象仍被一个或多个引用变量指向，它就不会被垃圾回收。
> - 对象可以参与运算、调用方法、被传递等。

---

### **3. 对象不可达（Invisible）**
当对象的引用变量**被赋值为 `null`**，或者**作用域结束**，对象就会变得**不可达**：
```java
p = null;  // p 不再指向原来的对象
```
或者：
```java
public void createObject() {
    Person p = new Person("张三", 25);
}  // 方法执行完毕后，p 变量被销毁，Person 对象失去引用
```
> **关键点：**
> - 这时对象仍然在 **堆内存** 中，但已无法被访问。
> - JVM **不会立即回收**，而是等待垃圾回收（GC）。

---

### **4. 等待垃圾回收（Waiting for GC）**
- 当对象变成不可达时，它会进入**垃圾回收（GC）候选列表**，等待 GC 进行回收。
- Java 使用 **可达性分析算法（Reachability Analysis）** 进行垃圾回收。

> **何时触发 GC？**
> 1. **内存不足**（Minor GC、Full GC）
> 2. **调用 `System.gc()`（建议但不保证立即执行）**
> 3. **对象的 `finalize()` 方法执行**

---

### **5. 对象被回收（Collected）**
当垃圾回收器（GC）运行时：
- **对象的 `finalize()` 方法（如果重写）会被执行一次**。
- **GC 释放对象的内存**，对象彻底消失。
```java
@Override
protected void finalize() throws Throwable {
    System.out.println("对象被回收：" + this.name);
}
```
**但 `finalize()` 方法不推荐使用**，JVM 可能不会立即回收对象。

---

### **对象生命周期示例**
```java
class Person {
    String name;

    public Person(String name) {
        this.name = name;
    }

    @Override
    protected void finalize() throws Throwable {
        System.out.println("对象 " + name + " 被 GC 回收");
    }
}

public class ObjectLifeCycle {
    public static void main(String[] args) {
        Person p1 = new Person("张三");  // 1. 创建对象
        p1 = null;  // 3. 变为不可达
        System.gc(); // 4. 触发垃圾回收
    }
}
```
**可能输出（不一定立即执行）：**
```
对象 张三 被 GC 回收
```

---

### **总结**
| **阶段**       | **描述**                                       |
| -------------- | ---------------------------------------------- |
| **对象创建**   | `new` 关键字创建对象，JVM 在堆上分配内存       |
| **对象使用**   | 变量指向对象，可调用方法、修改属性             |
| **对象不可达** | 对象失去所有引用，但仍存在于堆中               |
| **等待回收**   | JVM 标记对象等待 GC                            |
| **对象回收**   | GC 释放对象的内存，调用 `finalize()`（如果有） |

---

### **对象生命周期的优化**
1. **减少临时对象创建**（避免不必要的 `new`）
2. **手动管理对象引用**（如 `p = null;`，减少内存占用）
3. **使用对象池**（如 `ThreadPoolExecutor` 线程池，减少频繁创建和销毁）
4. **避免内存泄漏**（谨慎使用静态变量、匿名内部类）

**了解 Java 对象生命周期，有助于优化内存使用、减少 GC 压力，提高程序性能！** 🚀





## 类加载器有哪些？

<img src="./Java_JVM_部分Java基础/1719491243997-d62ceba6-2073-41a6-8320-dbe47ce9dbe4.png" alt="img" style="zoom: 40%;" />

<img src="./Java_JVM_部分Java基础/image-20250304154819736.png" alt="image-20250304154819736" style="zoom:50%;" />

### **Java 类加载器（ClassLoader）**
Java **类加载器（ClassLoader）** 是 JVM 负责 **加载 `.class` 文件** 到内存的组件。Java 采用 **双亲委派机制** 来确保类的安全性和避免重复加载。

---

### **1. 类加载器的分类**
Java 中主要有 **四种类加载器**：

| **类加载器**                              | **作用**                                        | **示例**                               |
| ----------------------------------------- | ----------------------------------------------- | -------------------------------------- |
| **启动类加载器（Bootstrap ClassLoader）** | 加载 **JDK 核心类库（rt.jar、java.base 模块）** | `java.lang.Object`、`java.lang.String` |
| **扩展类加载器（Extension ClassLoader）** | 加载 `lib/ext/` 目录下的扩展类                  | `javax.crypto.Cipher`                  |
| **应用类加载器（AppClassLoader）**        | 加载 **classpath** 下的应用类                   | 用户编写的 `com.example.MyClass`       |
| **自定义类加载器（Custom ClassLoader）**  | 通过 `ClassLoader` 子类手动加载类               | 需要自己实现                           |

---

### **2. 类加载的过程**
Java 类的加载大致分为 **5 个阶段**：
1. **加载（Loading）**：从 `.class` 文件中读取字节码，转换为 **JVM 运行时数据结构**。
2. **验证（Verification）**：确保 `.class` 文件格式、字节码指令合法。
3. **准备（Preparation）**：为 **类的静态变量分配内存**（默认值）。
4. **解析（Resolution）**：将 **符号引用（Symbolic Reference）** 转换为 **直接引用**。
5. **初始化（Initialization）**：执行 **`static` 代码块**，初始化静态变量。

---

### **3. Java 类加载器的双亲委派机制**
> **双亲委派机制（Parent Delegation Model）** 是 Java 类加载器的基本工作方式：
> - 当一个类加载器收到加载请求时，它会**优先让父加载器加载**。
> - 只有当父加载器找不到该类时，才会由当前加载器自己加载。

**类加载顺序（自上而下）：**
```
BootstrapClassLoader → ExtensionClassLoader → AppClassLoader → 自定义类加载器
```

**示例：**
```java
public class ClassLoaderTest {
    public static void main(String[] args) {
        System.out.println("Bootstrap: " + String.class.getClassLoader());
        System.out.println("Extension: " + javax.crypto.Cipher.class.getClassLoader());
        System.out.println("Application: " + ClassLoaderTest.class.getClassLoader());
    }
}
```
**输出（可能因 JDK 版本不同略有差异）：**
```
Bootstrap: null
Extension: sun.misc.Launcher$ExtClassLoader@<hash>
Application: sun.misc.Launcher$AppClassLoader@<hash>
```
> **为什么 `String.class.getClassLoader()` 是 `null`？**  
> 因为 Bootstrap ClassLoader 是 **C++ 代码实现**，并不属于 Java 对象，所以返回 `null`。

---

### **4. 自定义类加载器**
在某些场景下，我们可能需要**自定义类加载器**，例如：
- **加载网络上的类**（如 `URLClassLoader`）
- **加密类加载**（防止反编译）
- **模块化开发**（如 OSGi）

#### **示例：自定义类加载器**
```java
import java.io.*;

public class MyClassLoader extends ClassLoader {
    private String classPath;

    public MyClassLoader(String classPath) {
        this.classPath = classPath;
    }

    @Override
    protected Class<?> findClass(String name) throws ClassNotFoundException {
        byte[] classData = loadClassData(name);
        return defineClass(name, classData, 0, classData.length);
    }

    private byte[] loadClassData(String name) throws ClassNotFoundException {
        try {
            String fileName = classPath + name.replace(".", "/") + ".class";
            InputStream input = new FileInputStream(fileName);
            ByteArrayOutputStream output = new ByteArrayOutputStream();
            byte[] buffer = new byte[1024];
            int bytesRead;
            while ((bytesRead = input.read(buffer)) != -1) {
                output.write(buffer, 0, bytesRead);
            }
            input.close();
            return output.toByteArray();
        } catch (IOException e) {
            throw new ClassNotFoundException();
        }
    }

    public static void main(String[] args) throws Exception {
        MyClassLoader myLoader = new MyClassLoader("D:/classes/");
        Class<?> clazz = myLoader.loadClass("com.example.MyClass");
        System.out.println("自定义类加载器加载：" + clazz.getName());
    }
}
```
---

### **5. 总结**
| **类别**                    | **描述**                       |
| --------------------------- | ------------------------------ |
| **Bootstrap ClassLoader**   | 负责加载 **JDK 核心类库**      |
| **Extension ClassLoader**   | 负责加载 `lib/ext/` 目录中的类 |
| **Application ClassLoader** | 负责加载 `classpath` 下的类    |
| **Custom ClassLoader**      | 开发者可以自定义类加载器       |

> **重点：**
> - **双亲委派机制** 确保安全性和避免重复加载。
> - `ClassLoader` 允许 **动态加载** 类，支持热更新。
> - `defineClass()` 允许我们**手动加载类**，适用于自定义类加载器。

掌握类加载器可以帮助我们理解 Java 运行机制，优化内存管理，并实现**插件化开发**！ 🚀











## 双亲委派模型的作用

<img src="./Java_JVM_部分Java基础/image-20250327222153981.png" alt="image-20250327222153981" style="zoom:50%;" />











## 类加载过程

<img src="./Java_JVM_部分Java基础/1719491354969-a7c861d7-531e-45d3-a4aa-4696710ec297.webp" alt="img" style="zoom: 50%;" />

<img src="./Java_JVM_部分Java基础/image-20250304155022626.png" alt="image-20250304155022626" style="zoom:50%;" />

## 类的加载和双亲委派原则

<img src="./Java_JVM_部分Java基础/image-20250304155120539.png" alt="image-20250304155120539" style="zoom:50%;" />











# ------------------------------------------------------

# 什么是垃圾回收

### **Java 垃圾回收（Garbage Collection, GC）**
Java 的 **垃圾回收（GC）** 是 JVM **自动管理内存** 的机制，负责回收不再使用的对象，防止**内存泄漏**，提高应用程序的稳定性。

---

### **1. 什么是垃圾回收？**
在 Java 中，**对象存储在堆（Heap）内存**中，JVM 会**自动回收**不再被引用的对象，从而释放内存。

#### **为什么 Java 需要 GC？**
- **避免手动释放内存**（C 语言需要 `free()`，容易发生内存泄漏）。
- **自动管理对象的生命周期**，减少内存管理的复杂性。
- **防止“野指针”问题**（C/C++ 可能访问无效内存地址）。

---

### **2. 如何判断对象是否可以被回收？**
Java 采用 **可达性分析（Reachability Analysis）** 来判断对象是否存活：
- **GC Roots（垃圾回收根对象）**：
  - **JVM 栈**中的局部变量（方法中的变量）。
  - **方法区**中的静态变量、常量池中的引用。
  - **JNI（本地方法）引用**的对象。

当对象 **无法通过 GC Roots 访问时**，就认为它可以被回收。

---

### **3. Java 中的垃圾回收算法**
JVM **并不会直接释放对象的内存**，而是采用**GC 算法**来优化回收。

#### **3.1 引用计数法（Reference Counting）**
> **缺点**：无法处理 **循环引用**，因此 Java 没有采用。

#### **3.2 可达性分析（Reachability Analysis）**
> Java 主要采用 **可达性分析**，遍历 GC Roots 可达的对象，其他对象会被回收。

#### **3.3 垃圾回收算法**
| **算法**                      | **特点**               | **优缺点**                     |
| ----------------------------- | ---------------------- | ------------------------------ |
| **标记-清除（Mark-Sweep）**   | 先标记再清理           | 内存碎片多，效率低             |
| **复制（Copying）**           | 把对象复制到另一块区域 | **适合新生代**，但浪费一半空间 |
| **标记-整理（Mark-Compact）** | 标记存活对象后进行整理 | **适合老年代**，减少碎片       |

---

### **4. JVM 垃圾回收机制**
JVM 内存 **主要分为**：
- **新生代（Young Generation）**：存活时间短，回收频繁，采用 **复制算法**。
- **老年代（Old Generation）**：存活时间长，采用 **标记-整理算法**。
- **元空间（Metaspace）**：存储类信息（Java 8 以前是方法区）。

#### **4.1 新生代的 GC**
- **Minor GC**（轻量级 GC）：
  - 发生在 **新生代（Eden + Survivor）**。
  - **存活对象晋升老年代**（Survivor -> Old）。
  - 速度快，但频率高。

#### **4.2 老年代的 GC**
- **Major GC / Full GC**：
  - 发生在 **老年代**，影响整个 JVM。
  - **触发时机**：
    - 老年代空间不足。
    - **调用 `System.gc()`**（不一定立即触发）。
    - **Metaspace 溢出**（Java 8 以后）。
  - **慢，可能会引发 Stop-the-World（STW）**。

---

### **5. 如何触发垃圾回收？**
垃圾回收 **主要由 JVM 自动触发**，但可以手动提示：

#### **5.1 JVM 触发 GC 的情况**
- **新生代满了**（触发 Minor GC）。
- **老年代满了**（触发 Major GC）。
- **元空间（Metaspace）不足**（触发 Full GC）。
- **大对象直接进入老年代**（如 `new byte[10MB]`）。
- **调用 `System.gc()`（建议 GC，不保证立即执行）**。

#### **5.2 手动触发 GC**
```java
System.gc(); // 建议 JVM 进行垃圾回收
Runtime.getRuntime().gc(); // 另一种方式
```
> **注意**：`System.gc()` **不会强制 GC**，只是通知 JVM，可以 **根据 JVM 具体实现决定是否回收**。

---

### **6. GC 日志 & 监控**
可以使用 **GC 日志** 监控垃圾回收情况：
```sh
# 启动参数（适用于 Java 8）
java -XX:+PrintGCDetails -XX:+PrintGCDateStamps -Xloggc:gc.log
```
输出示例：
```
[GC (Allocation Failure) [PSYoungGen: 65536K->8192K(131072K)] 120000K->50000K(512000K), 0.0123456 secs]
```

---

### **7. JVM 常见 GC 垃圾回收器**
JVM 提供 **多种垃圾回收器**，根据需求选择：

| **GC 类型**                      | **算法**           | **特点**                     |
| -------------------------------- | ------------------ | ---------------------------- |
| **Serial GC**                    | 复制+标记整理      | **单线程**，适合 **小内存**  |
| **Parallel GC（默认）**          | 复制+标记整理      | **多线程**，高吞吐量         |
| **CMS（Concurrent Mark-Sweep）** | 标记清除           | **低停顿**，适合响应快的应用 |
| **G1（Garbage First）**          | 分区+复制+标记整理 | 适合 **大内存，低延迟**      |

**示例：指定 G1 GC**
```sh
java -XX:+UseG1GC -jar myapp.jar
```

---

### **8. 总结**
| **概念**           | **描述**                                         |
| ------------------ | ------------------------------------------------ |
| **垃圾回收（GC）** | 自动管理内存，释放不再使用的对象                 |
| **GC Roots**       | 确定存活对象的起点                               |
| **Minor GC**       | 发生在 **新生代**，速度快但频繁                  |
| **Major GC**       | 发生在 **老年代**，较慢，可能导致 STW            |
| **Full GC**        | 清理整个堆，**影响性能**                         |
| **JVM GC 选项**    | `Serial`、`Parallel`、`G1`、`ZGC`                |
| **如何触发 GC？**  | **对象不可达、空间不足、手动调用 `System.gc()`** |

---

### **9. 面试常见问题**
> **1. `System.gc()` 一定会触发 GC 吗？**
- 不一定，它只是**通知 JVM**，具体是否执行取决于 JVM 的 GC 策略。

> **2. Minor GC 和 Full GC 有什么区别？**
- **Minor GC** 只清理新生代，速度快、影响小。
- **Full GC** 清理整个堆，可能导致长时间的 **Stop-the-World（STW）**。

> **3. G1 GC 为什么比 CMS GC 好？**
- G1 **避免了碎片化**，并可以**指定最大暂停时间**，适合大规模内存。

> **4. Java 如何避免内存泄漏？**
- **手动释放无用对象**（如 `null`）。
- **使用 WeakReference 软引用**，让 GC 可以回收。
- **避免静态变量长期持有对象**，导致无法释放。

---

掌握 Java 垃圾回收机制，不仅能提高代码性能，还能优化内存使用！🚀







# 判断垃圾的方法

<img src="./Java_JVM_部分Java基础/image-20250304155631602.png" alt="image-20250304155631602" style="zoom:50%;" />

## 引用计数法

<img src="./Java_JVM_部分Java基础/image-20250304155719039.png" alt="image-20250304155719039" style="zoom:50%;" />

但是jvm不用这个。无法处理 **循环引用**，因此 Java 没有采用。

## [可达性分析算法](https://javaguide.cn/java/jvm/jvm-garbage-collection.html#可达性分析算法)

<img src="./Java_JVM_部分Java基础/image-20250304155738339.png" alt="image-20250304155738339" style="zoom:50%;" />



### **可达性分析（GC Root Tracing）示例**

**可达性分析算法（Reachability Analysis）** 是 Java 垃圾回收（GC）判断对象是否存活的核心方法。JVM 通过一组称为 **GC Roots（垃圾回收根对象）** 的特殊变量，从它们出发，查找 **可以通过引用链（Reference Chain）到达的对象**，这些对象被认为是 **存活的**，其余对象则被标记为 **不可达（可回收）**。

---

## **示例：可达性分析的对象存活判断**
### **1️⃣ Java 代码示例**
```java
public class ReachabilityAnalysisExample {
    private static Object staticVar;  // 静态变量（GC Root）
    private Object instanceVar;       // 成员变量（普通对象）

    public static void main(String[] args) {
        ReachabilityAnalysisExample obj1 = new ReachabilityAnalysisExample(); // obj1 是栈上变量
        ReachabilityAnalysisExample obj2 = new ReachabilityAnalysisExample(); // obj2 是栈上变量

        obj1.instanceVar = obj2; // obj1 -> obj2
        obj2.instanceVar = obj1; // obj2 -> obj1，形成循环引用

        staticVar = obj1;  // obj1 被静态变量 staticVar 持有（GC Root）

        obj1 = null;
        obj2 = null;  

        System.gc();  // 手动触发 GC
    }
}
```

---

### **2️⃣ 内存结构**
当 `main()` 方法执行时，JVM 会在堆（Heap）和栈（Stack）中分配对象，如下：

```plaintext
GC Roots:
┌──────────────────────────┐
│ 栈帧（main 方法栈）      │
│ obj1 -> NULL             │  (已置 null)
│ obj2 -> NULL             │  (已置 null)
└──────────────────────────┘

堆（Heap）:
┌──────────────────────────┐
│ ReachabilityAnalysisExample obj1  │──► obj2（instanceVar）──┐
│ ReachabilityAnalysisExample obj2  │◄── obj1（instanceVar）──┘
│ staticVar -> obj1 (存活)           │
└──────────────────────────┘
```

---

### **3️⃣ 可达性分析过程**
#### **🔹 第一步：确定 GC Roots**
JVM 认为以下对象是 GC Roots（根对象）：
1. **虚拟机栈（VM Stack）中的局部变量**（如 `main` 方法中的 `obj1`、`obj2`）。
2. **方法区（Method Area）中的静态变量**（如 `staticVar`）。
3. **方法区（Method Area）中的常量**（如 `String 常量池`）。
4. **JNI（本地方法）引用的对象**（如 `System.out`）。

#### **🔹 第二步：遍历引用链**
- `obj1` 和 `obj2` 被 `null` 赋值，**从 GC Roots 角度来看，它们已不可达**。
- 但 `staticVar` 仍然指向 `obj1`，**obj1 仍然存活**。
- `obj1` 通过 `instanceVar` 引用 `obj2`，所以 **obj2 也存活**。
- **最终，obj1 和 obj2 仍然存活，不会被 GC 回收**。

---

### **4️⃣ 什么时候会被回收？**
如果我们修改代码 **清除 staticVar**：
```java
staticVar = null; // 取消对 obj1 的静态引用
System.gc();
```
**此时 `obj1` 和 `obj2` 都无法通过 GC Roots 访问，JVM 认定它们是垃圾，进行回收！**

---

### **5️⃣ 关键点总结**
✅ **GC Roots 负责起点**：垃圾回收从 GC Roots 出发搜索引用链，确定对象是否存活。  
✅ **循环引用不是问题**：JVM **不会** 仅仅因为两个对象互相引用就判定它们存活（不像 C++ 的引用计数 GC）。  
✅ **需要手动断开强引用**：如果对象长时间占用内存，但不再需要（如 `staticVar`），应手动设置 `null`，避免 **内存泄漏**。

---

### **6️⃣ 扩展：如何让对象被 GC 回收？**
1. **取消引用**（赋 `null`）：
   ```java
   obj1 = null;
   obj2 = null;
   ```
2. **让变量超出作用域**（方法结束，局部变量会被回收）。
3. **显式调用 `System.gc()`**（JVM 可能不执行，取决于 GC 策略）。
4. **使用 `WeakReference` 代替 `Strong Reference`**：
   ```java
   WeakReference<Object> weakRef = new WeakReference<>(new Object());
   ```

🚀 **总结：可达性分析是 Java GC 的核心，通过 GC Roots 搜索引用链，决定对象是否存活！**





# 如何触发垃圾回收

Java 虚拟机（JVM）的垃圾回收（Garbage Collection, GC）是自动管理内存的机制，负责回收不再被使用的对象所占用的内存空间，从而避免内存泄漏并提升内存使用效率。垃圾回收机制的主要目标是**自动检测和回收**不再使用的对象，从而释放它们所占用的内存空间。

<img src="./Java_JVM_部分Java基础/image-20250304155537164.png" alt="image-20250304155537164" style="zoom:50%;" />







# **Java 垃圾回收算法**

（Garbage Collection Algorithms）

Java 的垃圾回收（GC）依赖 **JVM** 内部的 **GC 算法** 来清理不再使用的对象，从而释放内存，防止**内存泄漏**。JVM 主要采用 **可达性分析** 结合不同的 **GC 算法** 来管理堆内存。

---

## **1. 可达性分析（Reachability Analysis）**

Java **不使用** 传统的 **引用计数（Reference Counting）**，而是采用 **可达性分析** 来判断对象是否存活。

**步骤：**
1. **GC Roots** 作为起点，遍历所有可达对象。
2. **无法到达的对象** 视为**垃圾**，等待回收。

**GC Roots 包括：**
- **JVM 栈**中的局部变量（方法内变量）。
- **方法区**中的静态变量、常量池对象。
- **本地方法栈（Native 方法）**引用的对象。

如果一个对象**没有被 GC Roots 直接或间接引用**，它就会被判定为垃圾对象。

---

## **2. 常见的垃圾回收算法**
### **2.1 标记-清除（Mark-Sweep）**
**步骤：**
1. **标记（Mark）**：遍历所有对象，标记存活对象。
2. **清除（Sweep）**：回收未标记的对象。

**优点：**
✔ 简单直接，不需要额外空间。  

**缺点：**
❌ **内存碎片化**（清除后不整理，导致堆空间不连续）。  
❌ 速度较慢，回收时需要遍历所有对象。  
❌ 需要停止应用线程（Stop-The-World, STW）。 

**适用场景：**
- **老年代（Old Generation）** 中 **存活对象较多**，避免大范围复制。

---

### **2.2 复制（Copying）**
**步骤：**
1. **将对象分为两块区域**（如 Eden 和 Survivor）。
2. **新对象创建在 Eden 区**，Minor GC 触发时，**将存活对象复制到 Survivor**，再清空 Eden。

**优点：**
✔ **不会产生碎片化**（直接复制到新区域）。  
✔ 适合 **新生代（Young Generation）**，因为新生代**存活对象少，回收率高**。  

**缺点：**
❌ **浪费一半内存**，因为需要分区。  
❌ 如果对象存活率高，复制的**开销大**。  

**适用场景：**
- **新生代（Young Generation）**（存活率低，GC 频繁）。
- **默认垃圾回收器 Parallel GC 采用此算法**。

---

### **2.3 标记-整理（Mark-Compact）**
**步骤：**
1. **标记（Mark）**：遍历所有对象，标记存活对象。
2. **整理（Compact）**：将存活对象移动到一起，**清理内存碎片**。

**优点：**
✔ **不会产生碎片化**，适用于大对象分配。  

**缺点：**
❌ 需要移动存活对象，**效率较低**。  

**适用场景：**
- **老年代（Old Generation）**（存活对象较多，不能频繁复制）。
- **G1 GC（Garbage First）采用该算法**。

---

### **2.4 分代回收（Generational Garbage Collection）**
Java **堆内存** 被划分为：
- **新生代（Young Generation）**：对象生命周期短（**Minor GC**）。
- **老年代（Old Generation）**：对象生命周期长（**Major GC / Full GC**）。
- **永久代 / 元空间（Metaspace）**：存放**类的元信息**（Java 8 以后为 **Metaspace**）。

**分代 GC 结合了不同算法：**
| **区域**                | **回收算法**                  | **特点**            |
| ----------------------- | ----------------------------- | ------------------- |
| **新生代**              | **复制算法（Copying）**       | GC 频繁，存活率低   |
| **老年代**              | **标记-整理（Mark-Compact）** | GC 频率低，存活率高 |
| **元空间（Metaspace）** | **标记-清除（Mark-Sweep）**   | 存放类的元数据      |

---

### **2.5 分区回收（Region-Based GC）**
**代表：G1（Garbage First）**
- 把堆划分为 **多个区域（Region）**，每个区域可以是 Eden、Survivor、Old。
- **优先清理垃圾最多的区域**，减少 GC 停顿时间。

**适用场景：**
- **大内存应用（如 4GB+ 堆）**，GC 需要低停顿时间。

---

## **3. Java 常见 GC 垃圾回收器**
JVM 提供不同的 GC 回收器，结合了不同的 **GC 算法**。

| **GC 类型**                      | **算法**       | **特点**                  | **适用场景**        |
| -------------------------------- | -------------- | ------------------------- | ------------------- |
| **Serial GC**                    | 复制、标记整理 | 单线程，适用于 **小内存** | 低内存单线程应用    |
| **Parallel GC（默认）**          | 复制、标记整理 | **多线程**，高吞吐量      | 适合**高并发**      |
| **CMS（Concurrent Mark-Sweep）** | 标记清除       | 低停顿，响应快            | 适合 **交互型应用** |
| **G1（Garbage First）**          | 分区回收       | 低延迟，适合大内存        | **大数据系统**      |

> **如何指定 GC 回收器？**
```sh
java -XX:+UseG1GC -jar myapp.jar  # 使用 G1 GC
java -XX:+UseParallelGC -jar myapp.jar  # 使用 Parallel GC
```

---

## **4. 如何优化 GC？**
### **4.1 设置堆大小**
```sh
java -Xms512m -Xmx1024m -jar myapp.jar
```
- `-Xms`：最小堆内存
- `-Xmx`：最大堆内存

### **4.2 监控 GC**
```sh
java -XX:+PrintGCDetails -XX:+PrintGCDateStamps -Xloggc:gc.log
```
示例日志：
```
[GC (Allocation Failure) [PSYoungGen: 65536K->8192K(131072K)] 120000K->50000K(512000K), 0.0123456 secs]
```

---

## **5. 结论**
| **GC 算法**                     | **适用场景**                         |
| ------------------------------- | ------------------------------------ |
| **复制算法（Copying）**         | 新生代，速度快，适用于短生命周期对象 |
| **标记-清除（Mark-Sweep）**     | 老年代，可能有内存碎片               |
| **标记-整理（Mark-Compact）**   | 老年代，适用于长生命周期对象         |
| **分区回收（Region-Based GC）** | 大型应用，低停顿 GC                  |

### **常见问题**
> **1. Java 为什么不用引用计数法？**
- **无法处理循环引用**，会导致**内存泄漏**。

> **2. GC 为什么要分代？**
- **新生代对象生命周期短**，可以更快回收，提高效率。

> **3. G1 GC 为什么适合大内存？**
- **按 Region 清理**，减少 Full GC 影响，提高性能。

---

### **总结**
- **GC 通过可达性分析判断对象是否可回收**。
- **常见算法：复制、标记-清除、标记-整理、分代回收**。
- **不同 GC 适用于不同场景（Serial、Parallel、CMS、G1）**。
- **调优 GC 需要结合应用场景**，合理设置 `Xms/Xmx` 和 `GC 选项`。

掌握 GC 算法，有助于优化 Java 应用的**性能和稳定性**！🚀



---

# Java 垃圾回收器

<img src="./Java_JVM_部分Java基础/1712649527581-d6aee0bf-35ab-4406-8a26-270b35ae8771.png" alt="img" style="zoom:50%;" />

<img src="./Java_JVM_部分Java基础/image-20250304160203094.png" alt="image-20250304160203094" style="zoom:50%;" />

### **Java 垃圾回收器（Garbage Collector, GC）介绍**

JVM（Java 虚拟机）提供了不同的**垃圾回收器**（GC）来管理堆内存，不同的 GC 采用不同的**垃圾回收算法**，适用于不同的应用场景。JVM 主要使用**分代收集**机制，将堆分为 **新生代（Young Generation）** 和 **老年代（Old Generation）**，不同 GC 适用于不同区域的回收。

---

## **1. Java 常见垃圾回收器**
JVM 主要提供以下几种垃圾回收器：

| **GC 类型**                      | **适用 JVM 版本** | **适用场景**  | **是否并发** | **是否压缩整理** |
| -------------------------------- | ----------------- | ------------- | ------------ | ---------------- |
| **Serial GC**                    | JDK 8+            | 单线程应用    | ❌ 串行       | ✔ 标记-整理      |
| **Parallel GC**                  | JDK 8+（默认）    | 高吞吐量场景  | ❌ 并行       | ✔ 标记-整理      |
| **CMS（Concurrent Mark-Sweep）** | JDK 8（已废弃）   | 低延迟应用    | ✔ 并发       | ❌ 仅标记清除     |
| **G1（Garbage First）**          | JDK 9+（默认）    | 低延迟 & 大堆 | ✔ 并发       | ✔ 标记-整理      |
| **ZGC（Z Garbage Collector）**   | JDK 11+           | 超低延迟      | ✔ 并发       | ✔ 标记-整理      |
| **Shenandoah GC**                | JDK 12+           | 超低延迟      | ✔ 并发       | ✔ 标记-整理      |

---

## **2. 主要垃圾回收器介绍**
### **2.1 Serial GC（串行垃圾回收器）**
**特点：**
- **单线程 GC**，在垃圾回收时**暂停所有应用线程（Stop The World, STW）**。
- 采用 **标记-整理（Mark-Compact）** 算法。
- **适用于小型 Java 应用（单 CPU 机器）**。

**JVM 参数启用：**
```sh
java -XX:+UseSerialGC -jar myapp.jar
```

**适用场景：**
- 适用于 **小内存（<1GB）** 的桌面应用、单线程应用。
- **GC 时长较长，影响响应速度**，不适合服务器应用。

---

### **2.2 Parallel GC（并行垃圾回收器）**
**特点：**
- **多线程 GC**，**适用于多核 CPU 服务器**。
- 采用 **标记-整理（Mark-Compact）** 算法。
- **默认 GC（JDK 8）**，高吞吐量。

**JVM 参数启用：**
```sh
java -XX:+UseParallelGC -jar myapp.jar
```

**适用场景：**
- **吞吐量优先**（适用于批处理、数据处理等任务）。
- **GC 期间会 STW，但并行执行回收任务**。

---

### **2.3 CMS GC（Concurrent Mark-Sweep，已废弃）**
**特点：**
- **并发执行 GC，降低 STW 时间**，提高响应速度。
- **标记-清除（Mark-Sweep）算法**，不会整理碎片。
- **JDK 9 开始被 G1 取代**。

**JVM 参数启用：**
```sh
java -XX:+UseConcMarkSweepGC -jar myapp.jar
```

**适用场景：**
- **低延迟应用（Web 服务器、金融应用）**。
- 但由于不进行**整理（Compact），可能导致内存碎片化**。

---

### **2.4 G1 GC（Garbage First）**
**特点：**
- **JDK 9+ 默认 GC**。
- **分区（Region）回收，避免老年代 GC 影响新生代**。
- 采用 **标记-整理（Mark-Compact）**，**不会产生碎片化**。
- **STW 时间可控**（可设定最大 GC 停顿时间）。

**JVM 参数启用：**
```sh
java -XX:+UseG1GC -jar myapp.jar
```

**适用场景：**
- 适用于 **大内存（4GB 以上）、低延迟的应用**。
- **适用于 Web 服务器、大数据应用**。

---

### **2.5 ZGC（Z Garbage Collector，超低延迟 GC）**
**特点：**
- **JDK 11+ 引入**，支持 **低 STW（<10ms）**。
- **最大支持 16TB 堆内存**。
- **并发回收，应用无明显卡顿**。

**JVM 参数启用：**
```sh
java -XX:+UseZGC -jar myapp.jar
```

**适用场景：**
- **超低延迟应用（如高频交易、游戏服务器）**。
- **超大堆（16TB）** 应用。

---

### **2.6 Shenandoah GC（低延迟 GC）**
**特点：**
- **JDK 12+ 引入**，**低 STW（10ms 内）**。
- **并发回收，无需停止所有线程**。

**JVM 参数启用：**
```sh
java -XX:+UseShenandoahGC -jar myapp.jar
```

**适用场景：**
- **低延迟场景（如微服务、实时处理系统）**。
- **与 ZGC 类似，但更适用于中等规模的堆（<16TB）**。

---

## **3. 垃圾回收器对比**
| **GC**            | **优点**                   | **缺点**           | **适用场景**                 |
| ----------------- | -------------------------- | ------------------ | ---------------------------- |
| **Serial GC**     | 简单，适用于小应用         | STW 停顿时间长     | **小型桌面应用**             |
| **Parallel GC**   | 吞吐量高，多线程           | GC 停顿时间长      | **批处理任务，高吞吐量应用** |
| **CMS GC**        | 低延迟                     | 可能导致**碎片化** | **Web 服务器、金融系统**     |
| **G1 GC**         | 低 STW，避免老年代 GC 影响 | 配置复杂           | **大数据、高性能应用**       |
| **ZGC**           | 超低 STW，支持超大堆       | 仅支持新 JDK       | **超大堆、超低延迟应用**     |
| **Shenandoah GC** | 低延迟，适中堆             | 配置复杂           | **微服务、游戏、实时应用**   |

---

## **4. 如何选择垃圾回收器？**
**不同场景推荐不同 GC：**
1. **小型应用（单机、低内存）** → `Serial GC`
2. **高吞吐量应用（批量计算）** → `Parallel GC`
3. **低延迟应用（Web 服务器）** → `G1 GC`
4. **超低延迟应用（高频交易、游戏服务器）** → `ZGC` or `Shenandoah GC`

### **JVM 默认 GC**
- **JDK 8 及以前**：`Parallel GC`
- **JDK 9+**：`G1 GC`
- **JDK 11+**：`ZGC（可选）`
- **JDK 12+**：`Shenandoah GC（可选）`

---

## **总结**
- **Serial GC**：单线程，适用于小型应用。
- **Parallel GC**：吞吐量高，适用于批处理、大数据。
- **CMS GC（已废弃）**：低延迟，但易碎片化。
- **G1 GC（JDK 9+ 默认）**：适用于大内存、低停顿应用。
- **ZGC / Shenandoah GC（JDK 11+）**：超低延迟，适用于**实时应用**。

选择合适的 GC，能大幅提升 Java 应用的性能和稳定性！🚀







![image-20250114154720556](./Java_JVM_部分Java基础/image-20250114154720556.png)









# 垃圾回收算法哪些阶段会STW?

## 0. Stop-The-World是什么

**Stop-The-World** 事件可以简单理解为：

1. **所有 Java 线程暂停执行**：应用程序无法处理任何请求，也不能继续计算或更新数据；
2. **只有 GC 线程在运行**：JVM 为了安全地执行垃圾回收，需要确保内存结构（对象引用关系等）在回收时不再发生变化。

之所以需要 STW，是因为：

- GC 需要 **准确** 地知道哪些对象还存活、哪些对象可以回收；
- 如果此时应用线程还在继续运行、创建或更新对象，引用关系会不断变化，导致 GC 难以在**一致**的内存快照上完成回收。

不过，随着 Java GC 技术的发展，一些 **并发（Concurrent）** 或 **并行（Parallel）** 垃圾回收器（例如 CMS、G1、ZGC、Shenandoah 等）会尽量减少或缩短 STW 的时间，但在大多数算法中，仍不可避免地存在某些必须 STW 的阶段。

------

## **1. 常见垃圾回收算法的 STW 阶段**

### **1.1 标记-清除（Mark-Sweep）**

- **STW 阶段**：
  - **标记（Mark）**：需要 STW 以识别存活对象。
  - **清除（Sweep）**：不一定需要 STW，但可能会影响性能。

### **1.2 标记-整理（Mark-Compact）**

- **STW 阶段**：
  - **标记（Mark）**：需要 STW。
  - **整理（Compact）**：需要 STW，因为要移动对象并更新引用指针。

### **1.3 复制算法（Copying）**

- **STW 阶段**：
  - **整个 GC 过程都需要 STW**，因为所有存活对象要被复制到新区域。

### **1.4 分代回收（Generational GC）**

- **年轻代 GC（Minor GC）**：
  - **全部 STW**，采用 **复制算法（Copying）**，需要暂停所有线程。
- **老年代 GC（Major GC / Full GC）**：
  - **标记-清除 / 标记-整理**，STW 时间较长，取决于具体的 GC 算法。

------

## **2. 主要垃圾回收器的 STW 阶段**

不同的垃圾回收器（GC）实现 STW 的方式有所不同：

| **GC**                  | **STW 发生阶段**                                      | **STW 持续时间**               |
| ----------------------- | ----------------------------------------------------- | ------------------------------ |
| **Serial GC**           | **整个回收过程 STW**                                  | **最长**，因为是单线程执行     |
| **Parallel GC**         | **整个回收过程 STW**                                  | **较长**，但多线程执行         |
| **CMS GC**              | **初始标记（Initial Mark）** **重新标记（Remark）**   | **短暂 STW**，但有碎片化问题   |
| **G1 GC**               | **初始标记（Initial Mark）** **混合回收（Mixed GC）** | **可控 STW**，短暂且分区化回收 |
| **ZGC / Shenandoah GC** | **根扫描（Roots Processing）**                        | **极短 STW（<10ms）**          |

------

## **3. G1 GC 的 STW 详情**

G1 GC 是现代 JVM 默认的 GC，其 STW 主要发生在以下阶段：

1. **初始标记（Initial Mark）**：
   - **STW 发生**，但时间短暂。
   - 主要标记**存活对象的根集合**（GC Roots）。
2. **并发标记（Concurrent Marking）**：
   - **无 STW**，在应用运行时进行。
3. **最终标记（Remark）**：
   - **STW 发生**，确保存活对象不会被错误回收。
4. **复制和整理（Evacuation）**：
   - **STW 发生**，对象被迁移到新的内存区域。

------

## **4. ZGC / Shenandoah GC 的 STW 详情**

这两种 GC 采用**并发垃圾回收**，极大减少 STW：

- 主要 STW 发生在 **根扫描（Roots Processing）**，时间一般 <10ms。
- 采用**染色指针（Colored Pointer）**技术，支持无 STW 的对象迁移。

------

## **5. 结论**

- **STW 最严重**：Serial GC、Parallel GC（整个回收过程都 STW）。
- **STW 较短**：CMS（初始标记、重新标记）。
- **STW 最少**：G1 GC（初始标记、最终标记）。
- **几乎无 STW**：ZGC、Shenandoah（仅根扫描阶段）。

**选择合适的 GC，可以最大程度降低 STW 的影响，提高应用的响应速度！** 🚀







# CMS垃圾回收器

![image-20250114155641395](./Java_JVM_部分Java基础/image-20250114155641395.png)



## **CMS（Concurrent Mark-Sweep）垃圾回收器详解**

CMS（**Concurrent Mark-Sweep**）是一种**低延迟（Low Latency）**的垃圾回收器，主要用于**老年代**的垃圾回收，适用于**对响应时间要求高的应用（如 Web 服务器）**。它的核心目标是 **尽可能减少 STW（Stop-The-World）时间**，提高应用的并发性能。

---

### **1. CMS 垃圾回收器概述**
- **CMS 是一种并发 GC**，它允许垃圾回收线程与应用线程**并发执行**，从而减少 GC 造成的停顿时间。
- **基于“标记-清除”算法（Mark-Sweep）**，不进行整理（Compact），容易产生**内存碎片**。
- **适用于老年代 GC**，年轻代通常配合 `ParNew GC` 进行回收。

CMS 采用**并发标记**和**并发清除**，避免长时间暂停应用线程，使得 GC 过程中只有短暂的 STW 停顿。

---

### **2. CMS GC 执行流程**
CMS 垃圾回收的过程主要分为 **6 个阶段**：

| 阶段                                     | 是否 STW     | 说明                                                    |
| ---------------------------------------- | ------------ | ------------------------------------------------------- |
| **1. 初始标记（Initial Mark）**          | 🛑 **STW**    | 标记 GC Roots 直接可达的对象，停顿时间短                |
| **2. 并发标记（Concurrent Mark）**       | ✅ **无 STW** | 从 GC Roots 遍历对象图，标记可达对象                    |
| **3. 并发预清理（Concurrent Preclean）** | ✅ **无 STW** | 处理并发标记过程中新创建的对象，减少最终标记的 STW 时间 |
| **4. 最终标记（Final Remark）**          | 🛑 **STW**    | 处理在并发标记阶段遗漏的对象，时间较短                  |
| **5. 并发清理（Concurrent Sweep）**      | ✅ **无 STW** | 直接清除不可达对象，不会阻塞应用线程                    |
| **6. 并发重置（Concurrent Reset）**      | ✅ **无 STW** | 重置 GC 状态，为下一次回收做准备                        |

---

### **3. CMS 各阶段详细解析**
#### **1️⃣ 初始标记（Initial Mark）**
- **STW 停顿** 🛑（时间短）
- **标记所有 GC Roots 直接引用的对象**，确保所有可达对象都能被遍历到。
- 由于 GC Roots 数量有限，此阶段非常快。

#### **2️⃣ 并发标记（Concurrent Mark）**
- **无 STW** ✅（和应用线程同时执行）
- **从 GC Roots 开始，遍历对象图，标记所有可达对象**。
- 由于是并发执行，**不会阻塞应用线程**。

#### **3️⃣ 并发预清理（Concurrent Preclean）**
- **无 STW** ✅（和应用线程同时执行）
- 解决在并发标记阶段，应用线程**继续创建新对象**导致的标记遗漏问题。
- 目标是**减少最终标记阶段的 STW 时间**。

#### **4️⃣ 最终标记（Final Remark）**
- **STW 停顿** 🛑（时间较短）
- **处理在并发标记阶段遗漏的对象**，确保所有存活对象正确标记。
- **采用“增量更新”或“并发可达性分析”策略**：
  - **增量更新（Incremental Update）**：在并发标记期间，被引用的对象被记录下来，最终标记时处理它们。
  - **并发可达性分析（SATB）**：在标记过程中，保留老的引用关系，防止新对象丢失标记。

#### **5️⃣ 并发清理（Concurrent Sweep）**
- **无 STW** ✅（和应用线程同时执行）
- 直接清除不可达对象，**不会移动对象**，因此不会影响应用线程运行。

#### **6️⃣ 并发重置（Concurrent Reset）**
- **无 STW** ✅（和应用线程同时执行）
- 清理标记信息，为下一次 GC 做准备。

---

### **4. CMS 的优点**
✅ **低延迟（Low Latency）**
- **并发执行 GC 任务**，减少 STW 停顿时间，非常适合**对响应时间要求高的应用**（如 Web 服务器）。

✅ **高吞吐（High Throughput）**
- GC 过程中大部分时间**不会阻塞应用线程**，从而提高吞吐量。

✅ **适合大对象的老年代回收**
- **避免了 Full GC 频繁发生**（但可能由于碎片问题导致 Full GC）。

---

### **5. CMS 的缺点**
❌ **内存碎片问题**
- CMS **采用标记-清除（Mark-Sweep）算法**，不会整理内存，导致内存碎片增加。
- **如果没有足够的连续空间分配大对象，可能会触发 Full GC**，导致长时间 STW。

❌ **CPU 资源占用高**
- **CMS 需要额外的 CPU 线程执行 GC 任务**，在高负载情况下会影响应用性能。
- 可通过 `-XX:ParallelCMSThreads=N` 控制 CMS 线程数。

❌ **并发模式失败（Concurrent Mode Failure）**
- **CMS 在 GC 过程中仍然允许对象分配**，如果老年代空间不足，会触发 Full GC。
- 可调整 `-XX:CMSInitiatingOccupancyFraction`（默认 92%），提早触发 GC，避免 Full GC。

❌ **JDK 9 之后已被 G1 取代**
- **JDK 9 已标记 CMS 为废弃**，JDK 14 完全移除 CMS，推荐使用 **G1 GC**。

---

### **6. CMS 适用场景**
- **低延迟、高并发应用**
  - Web 服务器、电商系统、金融交易系统等
- **老年代回收压力大**
  - 如果对象存活时间长，老年代占用较多，CMS 是一个不错的选择
- **JDK 8 及以下版本**
  - JDK 9 及以上推荐 G1

---

### **7. CMS 相关 JVM 参数**
```sh
# 启用 CMS GC
-XX:+UseConcMarkSweepGC

# 设置 CMS 触发比例（默认 92%）
-XX:CMSInitiatingOccupancyFraction=75

# 允许在 CMS GC 时自动进行 Full GC
-XX:+UseCMSCompactAtFullCollection

# 并发 GC 线程数
-XX:ParallelCMSThreads=4
```

---

### **8. CMS VS G1**
| **特性**     | **CMS GC**                  | **G1 GC**                              |
| ------------ | --------------------------- | -------------------------------------- |
| **算法**     | 标记-清除                   | 标记-整理                              |
| **是否并发** | 是                          | 是                                     |
| **回收范围** | 仅老年代（年轻代用 ParNew） | 整个堆                                 |
| **STW 停顿** | 短                          | 可预测                                 |
| **内存碎片** | 有（不会整理）              | 无（有压缩整理）                       |
| **适用场景** | **低延迟应用（Web、游戏）** | **大堆（4GB 以上）、长时间运行的应用** |
| **是否废弃** | **JDK 9 之后废弃**          | **JDK 9+ 默认 GC**                     |

---

### **9. 总结**
- **CMS 是 Java 低延迟垃圾回收器，适用于高并发、低 STW 需求的应用**。
- **CMS 的主要缺点是内存碎片、CPU 资源占用高**，可能导致 **Full GC**。
- **JDK 9 之后 G1 取代 CMS**，如果使用 JDK 9+，推荐直接使用 **G1 GC**。

---

### **🚀 结论：如果你是 JDK 8 及以下，可以用 CMS；JDK 9+ 推荐使用 G1！**







# G1垃圾收集器

## G1 垃圾回收器 重新介绍 250812

https://mp.weixin.qq.com/s/Ywj3XMws0IIK-kiUllN87Q

G1 以**分区（Region）**为单位管理整个堆，用**预测暂停时间**的启发式算法，在每次停顿里优先回收“收益最高”的分区；其收集在“**年轻代收集（Young） → 并发标记（Concurrent Marking） → 若干次混合收集（Mixed）**”之间循环，必要时才退化为 **Full GC**。

### 堆布局与核心理念

- **分区化堆（Regions）**：将整个堆切成等大小的 Region（数量通常在千级数量级），每个 Region 在不同时间可扮演 Eden、Survivor 或 Old 的角色；年轻代不是一块连续内存，而是**一组 Eden/Survivor Region 的集合**。
- **复制/疏散（Evacuation）**：回收时把**存活对象复制**到新位置（S 区或老年代），原 Region 清空复用；复制使得**碎片自然消除**。
- **收益优先（Garbage-First）**：根据历史统计与预测，优先选择**垃圾比例更高、回收收益更大**且能满足暂停目标的 Region 组成**回收集合（Collection Set, CSet）**。
- **暂停时间目标**：通过 `MaxGCPauseMillis`（默认 200ms）设定“软目标”，G1 以预测模型控制每次停顿的工作量。

------

### 写屏障与可达性维护（RSet 与 SATB）

- **Remembered Set（RSet）**：记录“指向本 Region 的跨区引用”，避免老年代全堆扫描；由**写后屏障**维护（卡表打脏 → 维护 RSet）。
- **SATB（Snapshot-At-The-Beginning）**：并发标记采用“起始快照”思想，配合**写前屏障**确保并发期间不遗漏“起始时刻”的可达对象。

------

### 回收循环与阶段（严谨版）

1. **年轻代收集（Young/Minor, Evacuation Pause, STW）**
   - 回收 Eden/部分 Survivor，**复制存活对象**到 S 区或 Old。
   - 在某一次 Young 停顿上，G1会**搭载 Initial Mark（初始标记）**，从而**启动并发标记周期**。这次停顿的日志通常会标注 `Initial Mark`。
2. **并发标记周期（Concurrent Marking Cycle）**
   触发条件是达到或预测将达到 **IHOP（Initiating Heap Occupancy Percent）**，即“触发并发标记的堆占用比例”。周期包含：
   - **Initial Mark（STW）**：搭载在一次 Young 停顿上，标记从 GC Roots 直接可达的对象。
   - **Concurrent Mark（并发）**：与应用线程并发扫描老年代，依据 SATB 维护可达性。期间仍可能发生**普通 Young 停顿**。
   - **Remark（最终标记，STW）**：补齐并发期间的变更，确保标记闭包完整。
   - **Cleanup（清理，STW）**：计算各 Region 存活度与回收收益，建立后续 Mixed 的候选集合；可释放完全空的 Region。
3. **混合收集（Mixed GCs，0..N 次，STW）**
   - 在拿到老年代各 Region 的**存活度/收益统计**后，执行若干次“混合”停顿：每次都**必含年轻代**，并**挑选一批老年代 Region**一起疏散回收。
   - **次数不是固定为 1**：G1 会多次迭代，每次都受暂停目标与收益阈值约束，当没有足够“高收益”老年代 Region 时，Mixed 序列提前结束，系统回到 Young-only 的常态循环。
4. **退化/Full GC（少见）**
   - 当并发进度落后、晋升失败或极端碎片等情形发生时，可能出现**退化停顿或 Full GC**。这通常意味着需要**调优**或**容量不足**。

------

### 触发与阈值（IHOP 的角色）

- **IHOP** 决定何时启动并发标记：当老年代占用达到或预测即将达到该百分比时，G1 启动并发标记，务求**在进入 Mixed 前完成标记统计**。
- 现代 JDK 中 IHOP可**动态调整**（基于历史耗时/增长速率），减少“标记来不及完成”的风险。
- 期间系统照常运行，**Young GC 仍会发生**；Initial Mark 只是**附着在一次 Young 停顿**上，并不形成全新“类型”的 GC。

------

### 大对象（Humongous）处理

- **判定**：对象大小≥**单个 Region 大小的一定比例**（常见阈值为 ≥ 一个 Region 的 50%）即视为大对象，直接分配到**Humongous Region（H 区）**（可跨多个连续 Region）。
- **回收**：H 区不参与普通年轻代收集；在并发标记与随后的 Mixed/Full 中评估其存活并回收。大量/短命的大对象会造成**分配与回收压力**，应尽量避免或调高 Region 大小以降低 Humongous 频率。

### 日志与阶段映射（统一日志示例）

下面的序列展示了典型循环（仅示意）：

```csharp
[GC pause (G1 Evacuation Pause) ...]                // Young (Normal)
[GC pause (G1 Evacuation Pause) (Initial Mark) ...] // Young + 初始标记
[GC concurrent marking started]
[GC concurrent marking ...]                         // 并发标记进行中
[GC remark]                                         // 最终标记
[GC cleanup]                                        // 计算收益、整理候选
[GC pause (G1 Mixed) ...]                           // Mixed #1
[GC pause (G1 Mixed) ...]                           // Mixed #2 (可能有多次，也可能为 0 次)
...                                                 // 回到 Young (Normal) 循环
```

------

### 调优要点（按影响力由高到低）

- **暂停目标**：
  - `-XX:MaxGCPauseMillis=<N>`（软目标，越小越激进，Mixed 每次挑选的 Old Region 会更少，回收进度慢）。
- **内存与并发**：
  - **给足堆**是最有效的“优化”。
  - `-XX:ParallelGCThreads` / `-XX:ConcGCThreads` 控制 STW/并行与并发线程数量。
- **年轻代大小区间**：
  - `-XX:G1NewSizePercent` / `-XX:G1MaxNewSizePercent` 影响 Young 的最小/最大占比，Young 太小会导致**频繁 Minor**，太大则增加单次 STW 时间。
- **并发标记触发**：
  - `-XX:InitiatingHeapOccupancyPercent=<p>`（若关闭/不满动态 IHOP 可手工设定），让并发标记**更早/更晚**开启。
- **混合收集策略**（进阶）：
  - 如 `G1MixedGCLiveThresholdPercent`（跳过“太满”的 Old Region），`G1HeapWastePercent`（可接受的堆“浪费”比例）等会影响 Mixed 的挑选阈值与收敛速度。
- **Humongous 对象**：
  - 观察 H 区利用与分配频率；必要时考虑**调大 Region 大小**（`-XX:G1HeapRegionSize=`，为 1MB~数十 MB 的 2 的幂）或调整对象布局以避免超阈值。

------

### 常见误区与实践建议

- **“Minor GC + Concurrent Mark 是一种新 GC 类型”**：并非如此。Initial Mark 只是**搭载在某次 Young 停顿**上，随后标记在线程中并发进行；期间发生的其它 Young 仍是**普通 Young**。
- **“Mixed 就是一场大回收”**：Mixed 实际上是**0..N 次停顿**的序列，每次仅挑选一批“高收益”的 Old Region，与年轻代一起疏散。
- **RSet 开销**：跨区引用很多时，RSet 维护会增加 CPU；关注写放大与卡表脏化的热点对象/容器模式。
- **晋升失败/退化 Full**：高分配速率 + 老年代过满 + 并发进度滞后时可能发生；通常通过**增大堆、放宽暂停目标、提前并发标记**来缓解。
- **日志与可观测性**：开启统一日志（如 `-Xlog:gc*,safepoint:file=gc.log:tags,uptime,level`），将**具体停顿与阶段**对上文所述流程一一对应，才能定位问题与做针对性调优。

------

### 何时选择 G1？

- **适合**：中大堆（GB 级）、对**可控的停顿**有需求的在线服务，内存分配/回收模式较复杂（对象生命周期分布不均）。
- **不适合**：极低延迟（亚毫秒级）或 TB 级堆（可考虑 ZGC/Shenandoah）；对**吞吐**要求极致且暂停不敏感的批处理（Parallel GC 可能更好）。





## G1的region详解

### G1 中 Region 的基本形态

- **等大小切分的堆**：G1 将 Java 堆切成若干个等大小的 Region（1–32 MB，2 的幂次；默认让堆大致有 ~2048 个 Region）。可用 `-XX:G1HeapRegionSize` 固定大小。
- **角色是“标签”而非物理代际**：每个 Region 在任一时刻被标记为 **Eden / Survivor / Old / Humongous / Free**中的一种，GC 周期内可复用并改变角色。

```
[ Region i ]
+------------------------------------------------------+
| header/meta | 对象...           |  空闲区             |
| (见下)      |                   |  <- bump 指针分配   |
+--------------^------------------^--------------------+
               bottom            top                  end
```

------

### Region 的类型与流转

- **Eden**：新生对象的主要分配地（通过 TLAB/Bump 指针）。
- **Survivor**：Minor GC 存活对象的暂居区，随“年龄”达到阈值后**晋升到 Old**。
- **Old**：老年代对象所在区，可能与 Mixed GC 一起被选择回收。
- **Humongous**：当对象大小 ≥ **Region 大小的一半** 时即视为巨型对象；会占用**一段连续 Region**。首块标记为 *StartsHumongous*，后续为 *ContinuesHumongous*。Humongous 一般直接视作 Old，主要在并发标记后被回收。
- **Free**：空闲可分配的 Region。

------

### Region 内部的内存布局（运行时）

- **bottom / top / end 指针**：
  - `bottom`：Region 起始（第一个对象头）。
  - `top`：当前分配指针（Bump-pointer）。
  - `end`：Region 末端。
- **TLAB/PLAB**：
  - 线程在 Eden 内用 **TLAB** 批量分配。
  - 拷贝/晋升时在目标 Region 内用 **PLAB** 批量放置对象，减少锁争用。

------

### Region 的关键元数据（“结构”的核心）

> 这些元数据大多在 C-Heap/本地内存中维护，逻辑上隶属于某个 Region。

- **RSet（Remembered Set，跨区引用集）**
  - 语义：记录“**哪些别的 Region 的哪些卡页（card）** 有**指向本 Region** 的引用”。
  - 作用：在回收本 Region 时，只需扫描其 RSet 涵盖的**外来引用**，避免全堆扫描。
  - 维护：通过 **写屏障 + 卡表(card table)** 把更新写入队列，后台“refinement” 线程将其精炼进各 Region 的 RSet。
- **并发标记相关指针**
  - **TAMS（Top-At-Mark-Start）**：有 *PTAMS/NTAMS* 两个变体，用于区分“并发标记开始后新分配”的对象与“开始前已存在”的对象，帮助并发可达性判断与存活统计。
  - **标记位图（mark bitmap）**：G1 维护全堆标记位图；Region 保有指向自身相关切片及统计（如存活字节数）。
- **存活度与成本模型**
  - 统计**存活字节、垃圾比例、RSet 大小、上次回收收益/成本**等，用于构建回收候选集（CSet）时的**收益/暂停时间预测**。
- **状态标志**
  - 是否发生过**撤离失败（Evacuation Failure）**、是否为 Humongous 起始/延续块、年龄信息（影响晋升）等。
- **索引/链表指针**
  - 用于区域自由链表、角色分组、以及 G1 的各种维护队列。

------

### Humongous Region 的结构要点

- **阈值**：对象大小 ≥ 0.5×Region。
- **布局**：跨多个连续 Region；只在首块存放对象头的起始，后续块仅延续存储。
- **回收**：通常依赖一次完整的并发标记周期判断可达后**整体回收整段 Region**；碎片化更少，但可能放大外部碎片与 RSet 成本。

------

### Region 视角下的回收过程（简述）

1. **统计**：并发标记后，G1 拿到各 Region 的**精确存活度**。
2. **选集**：结合 **RSet 扫描成本** 与 **垃圾比例**，挑选一批性价比高的 Region 构成 **CSet（Collection Set）**。
3. **撤离/复制**：把 CSet 中的存活对象复制到新的 Eden/Survivor/Old Region（用 PLAB），原 Region 清空→变 Free。
4. **角色复用**：Free Region 迅速被重新标记为 Eden/Survivor/Old 等，进入下轮使用。

------

### 小结

- G1 的 **Region = 等大小可复用的堆切片 + 丰富的元数据**。
- **RSet + TAMS/位图 + 成本模型** 构成了 Region“结构”的关键三件套，使 G1 能以 **区域粒度** 做出**可控暂停时间**的增量回收决策。
- Humongous 通过“连续 Region 段”的结构特殊处理大对象，权衡了分配简单性与回收效率。





https://www.bilibili.com/video/BV1JyrLYWEj5

## G1（Garbage First）垃圾收集器详解

**G1（Garbage First）垃圾收集器**是 Java 虚拟机（JVM）中一个高效的垃圾回收器，设计目标是实现**高吞吐量**和**低延迟**的平衡，特别适合多核、大内存、低延迟的应用场景。G1 于 JDK 7 引入，并在 JDK 9 中成为默认的垃圾回收器。

<img src="./Java_JVM_部分Java基础/image-20250114162107866.png" alt="image-20250114162107866" style="zoom:33%;" />

---

### 一、G1 的核心设计理念

**G1 GC 的核心目标**：
✅ **可预测的低延迟**（目标是 STW 时间 ≤ `-XX:MaxGCPauseMillis`）
✅ **自动整理内存，避免碎片化**（基于 **标记-整理（Mark-Compact）** 算法）
✅ **适用于大堆（>4GB）和长时间运行的应用**

**G1 与传统 GC 的区别**：

- 传统 GC（如 CMS）按 **年轻代、老年代** 划分 **物理区块**，不同代回收策略不同。
- **G1 不区分物理代，而是将堆划分为多个大小相等的 Region（默认 1MB~32MB）**，每个 Region 在逻辑上归属于 **年轻代、老年代、Humongous（超大对象区）**。





1. **基于分区的堆结构**  
   - 将堆划分为多个固定大小的**Region**（区域），每个 Region 的大小是连续的内存块（通常 1MB~32MB，可配置）。
   - 每个 Region 动态扮演不同的角色，包括：
     - **Eden 区：** 存放新创建的对象。
     - **Survivor 区：** 存活的年轻代对象。
     - **Old 区：** 长期存活的老年代对象。
     - **Humongous 区：** 存储大对象（大于等于 Region 大小的一半）。

2. **垃圾优先（Garbage First）回收策略**  
   - G1 的名字来源于优先回收垃圾最多的 Region。
   - 根据每个 Region 的垃圾比例，优先回收那些回收收益最高的 Region，从而提高回收效率。

3. **分代回收**  
   - G1 虽然基于分区结构，但仍保持传统的**分代模型**：
     - 年轻代回收采用复制算法。
     - 老年代回收采用标记-整理算法。

4. **可预测的停顿时间**  
   - G1 支持用户通过 `-XX:MaxGCPauseMillis` 参数设定停顿时间目标（默认值为 200ms）。
   - G1 会通过动态调整回收的 Region 数量，尽量满足用户的停顿时间要求。

---

### 二、G1 的回收过程

<img src="./Java_JVM_部分Java基础/image-20250114163116504.png" alt="image-20250114163116504" style="zoom: 33%;" />

这张图的结构符合 G1 垃圾回收的流程，其中标注的阶段包括了 G1 的核心工作步骤：**初始标记**、**并发标记**、**最终标记**和**筛选回收**。这些步骤描述了 G1 收集器的垃圾回收过程，尤其是混合回收时的重要阶段。具体分析如下：

#### 🔁 G1 标记的四个阶段详解

| 阶段                          | 是否 STW？ | 主要做的事                                     |
| ----------------------------- | ---------- | ---------------------------------------------- |
| ① 初始标记（Initial Mark）    | ✅ 是       | 标记 GC Roots 引用的对象                       |
| ② 并发标记（Concurrent Mark） | ❌ 否       | 遍历整个堆中所有对象图，找出活着的对象         |
| ③ 重新标记（Remark）          | ✅ 是       | 解决并发过程中**新产生的引用变更**（确保准确） |
| ④ 清理阶段（Cleanup）         | 部分 STW   | 回收垃圾最多的 Region，做回收候选筛选          |

1. **初始标记（Initial Mark）：**
   - 作用：标记出 GC Roots 直接引用的对象（根节点）
   - 是 STW（Stop The World）的阶段，但时间很短。

2. **并发标记（Concurrent Mark）：**
   - 在程序运行的同时，从 GC Roots 开始扫描所有引用链，**找出活对象**

3. **最终标记（Final Mark）：**
   - 修正并发标记阶段的标记结果，处理 GC Roots 的变更。解决在并发标记时**对象引用发生了变化**的问题
   - 这一阶段需要短暂的 STW。

4. **筛选回收（Cleanup/Filter Collection）：**
   - 统计每个 Region 的“垃圾比例”，决定哪些区域进入回收。**“Garbage First” → 优先回收垃圾最多的 Region**
   
   - 包括回收垃圾、整理可用空间。
   
   - 又会STW，与CMS不同，这里不是直接清除垃圾，而是筛选。你可以设置一个GC暂停的时间，g1的这一部分会按照你指定的时间去进行垃圾回收。
   
     

图中蓝色箭头和橙色箭头区分了并发和 STW 阶段，符合 G1 的实际运行逻辑。如果需要进一步完善，可以补充每个阶段的细节描述。

<img src="./Java_JVM_部分Java基础/image-20250328130444079.png" alt="image-20250328130444079" style="zoom: 33%;" />

G1 的垃圾回收过程分为以下几种：

<img src="./Java_JVM_部分Java基础/image-20250114163448861.png" alt="image-20250114163448861" style="zoom:33%;" />

#### 1. **年轻代垃圾回收（Young GC）**

   - 触发条件：Eden 区空间不足时触发。
   - **过程：**
     - 将 Eden 区中的存活对象复制到 Survivor 区，或直接晋升到老年代。
     - 回收整个 Eden 区，清空其中的对象。
   - **特点：** 采用**复制算法**，STW 停顿时间较短。

#### 2. **混合回收（Mixed GC）**

   - 触发条件：老年代使用率达到一定阈值（默认 45%，可通过 `-XX:InitiatingHeapOccupancyPercent` 调整）。
   - **过程：**
     - 并发标记整个堆中存活对象（不 STW）
     
       初始标记 + 重新标记阶段会 STW（但很短）
     
       清理选中的 Old 区 Region（按“垃圾最多优先”原则）
     
       将对象压缩整理到一侧 → 避免碎片
   - **特点：** 是 G1 的主要回收模式，结合年轻代和老年代的回收。

#### 3. **并发标记（Concurrent Marking）**

   - 触发条件：老年代回收或堆内存使用率较高时触发。
   - **过程：**
     1. **初始标记（Initial Mark）：** 标记从 GC Roots 可直接到达的对象，STW。  
     2. **并发标记（Concurrent Mark）：** 跟踪所有存活对象，无需暂停应用线程。  
     3. **最终标记（Final Mark）：** 修正并发标记期间产生的引用变化，STW。  
     4. **清理（Cleanup）：** 确定可回收的 Region，并进行回收或重用。  
   - **特点：** 采用并发标记，减少应用线程停顿时间。

#### 4. **Full GC**

   - 触发条件：当 G1 无法满足内存分配需求时触发。
   - **特点：**
     - 使用单线程完成，STW 时间较长。
     - 表明需要调整堆大小或优化内存使用。

---

### 三、G1 的优点

<img src="./Java_JVM_部分Java基础/image-20250114163426807.png" alt="image-20250114163426807" style="zoom:33%;" />



1. **可预测的停顿时间**
   - 通过参数 `-XX:MaxGCPauseMillis` 控制停顿时间，适合低延迟应用。

2. **高效的空间回收**
   - 基于 Region 的设计，可以更灵活地选择回收区域。

3. **分代与全局回收结合**
   - 同时支持年轻代、老年代和全局的垃圾回收。

4. **减少内存碎片**
   - 老年代采用标记-整理算法，减少了内存碎片问题。

5. **支持并发回收**
   - 减少垃圾回收对应用线程的干扰。

---

### 四、G1 的缺点

1. **浮动垃圾**
   - 并发阶段产生的垃圾无法立即清理，只能等到下一次 GC。

2. **吞吐量略低**
   - 为了满足停顿时间目标，G1 的吞吐量可能低于 Parallel 收集器。

3. **内存占用**
   - G1 的分区和管理结构占用额外的内存空间。

---

### 五、G1 的常用配置参数

1. **基本参数**

   - 启用 G1 收集器：

     ```
     -XX:+UseG1GC
     ```

   - 设置最大停顿时间（毫秒）：

     ```
     -XX:MaxGCPauseMillis=200
     ```

2. **堆相关参数**

   - 设置堆初始大小：

     ```
     -Xms<size>
     ```

   - 设置堆最大大小：

     ```
     -Xmx<size>
     ```

3. **调整老年代阈值**

   - 启动混合回收的老年代占用比例：

     ```
     -XX:InitiatingHeapOccupancyPercent=45
     ```

4. **调整 Region 大小**

   - 默认自动调整，也可以通过以下参数手动设置：

     ```
     -XX:G1HeapRegionSize=<size>
     ```

5. **并发线程数**

   - 调整并发标记的线程数：

     ```
     -XX:ConcGCThreads=<N>
     ```

---

### 六、G1 的使用场景

G1 特别适合以下场景：

- **大内存场景**：堆内存较大（如 6GB 以上）。
- **低延迟应用**：需要在响应时间上有明确的保证（如金融系统、在线交易系统）。
- **多核 CPU 环境**：利用并发能力提升回收效率。

---

### 七、G1 的工作示例

假设堆大小为 8GB，Region 大小为 8MB，系统的运行过程可能如下：

1. Eden 区的对象快速分配，当 Eden 满时触发 Young GC，将存活对象移动到 Survivor 或老年代。
2. 老年代使用率达到 45% 时触发混合回收，回收 Eden、Survivor 和收益最高的老年代 Region。
3. 系统在后台进行并发标记，清理不可达的老年代对象。
4. 偶尔可能发生 Full GC，但应尽量避免。

---







# 垃圾回收器 CMS 和 G1的区别？

### **CMS 和 G1 垃圾回收器的区别及适用场景**  

Java 中的垃圾回收器（GC）有不同的策略和适用场景，其中 **CMS（Concurrent Mark-Sweep）** 和 **G1（Garbage First）** 是两种常见的 GC，它们各自有优缺点，并适用于不同的业务场景。

---

## **1. CMS（Concurrent Mark-Sweep）GC**
### **特点**
- **基于标记-清除算法（Mark-Sweep）**，不会进行压缩整理（容易产生内存碎片）。
- **并发执行**，减少 Stop-The-World（STW）时间，提高系统吞吐量。
- **低延迟 GC**，适用于对响应时间要求高的应用（如 Web 应用）。
- **老年代专用**，只对老年代进行 GC，年轻代仍使用 **Minor GC（默认使用 ParNew）**。

### **CMS GC 工作流程**
CMS 主要分为 **四个阶段**：
1. **初始标记（Initial Mark）** 🛑【STW】  
   - **标记 GC Roots 直接可达的对象**，速度很快。
   
2. **并发标记（Concurrent Mark）** ✅【无 STW】  
   - **从 GC Roots 遍历对象**，标记存活对象，和用户线程并行执行。
   
3. **并发预清理（Concurrent Preclean）** ✅【无 STW】  
   - 处理并发标记阶段新增的对象，减少最终标记的 STW 时间。
   
4. **最终标记（Final Remark）** 🛑【STW】  
   - **修正并发标记阶段遗漏的对象**，STW，但比 Full GC 影响小。

5. **并发清理（Concurrent Sweep）** ✅【无 STW】  
   - 清理不可达对象，回收内存，不会停止应用线程。

6. **并发重置（Concurrent Reset）** ✅【无 STW】  
   - 为下一次 GC 运行做准备。

### **CMS 的优点**
✅ 低延迟：并发执行，减少 STW 时间，适用于低延迟应用。  
✅ 高吞吐：GC 过程中大部分时间不影响应用线程，提高系统吞吐量。  

### **CMS 的缺点**
❌ **内存碎片问题**：CMS 采用“标记-清除”算法，不进行内存整理，容易产生碎片，导致大对象分配失败，触发 Full GC。  
❌ **占用更多 CPU 资源**：CMS GC 需要与应用线程同时运行，消耗额外的 CPU 资源。  
❌ **老年代回收失败时，会触发 Full GC，导致更严重的 STW**。  
❌ **JDK 9 及以后已被 G1 GC 取代**，不再默认使用 CMS。  

---

## **2. G1（Garbage First）GC**
### **特点**
- **基于区域化管理**，将堆划分为多个 **Region**，不区分固定的年轻代和老年代，而是通过动态划分不同的区域。
- **采用标记-整理算法（Mark-Compact）**，避免内存碎片问题。
- **可预测 STW 时间**，能设定 GC 停顿时间目标（如 `-XX:MaxGCPauseMillis=200`）。
- **自动调整回收策略**，优先回收收益最高的区域（Garbage First）。
- **默认 GC**：从 **JDK 9** 开始，G1 成为 Java 默认垃圾回收器，取代 CMS。

### **G1 GC 工作流程**
G1 GC 主要分为 **四个阶段**：
1. **初始标记（Initial Mark）** 🛑【STW】  
   - **标记 GC Roots 直接可达的对象**，和 Minor GC 一起进行，速度快。  

2. **并发标记（Concurrent Mark）** ✅【无 STW】  
   - **从 GC Roots 开始遍历对象，找出垃圾最多的区域**，和应用线程并发执行。  

3. **最终标记（Final Remark）** 🛑【STW】  
   - **修正并发标记阶段遗漏的对象**，标记即将清理的对象。  

4. **筛选回收（Cleanup）** ✅【部分 STW】  
   - **回收垃圾最多的 Region**，整理内存，避免碎片化。

### **G1 的优点**
✅ **避免内存碎片**：采用“标记-整理”算法，回收后进行压缩整理，不产生内存碎片。  
✅ **可控停顿时间**：可以设置 `-XX:MaxGCPauseMillis`，GC 尽量在目标时间内完成。  
✅ **全自动管理**：G1 自动选择回收区域，不需要手动调优年轻代和老年代大小。  

### **G1 的缺点**
❌ **单次 GC 可能比 CMS 慢**：但由于停顿时间可控，整体性能更稳定。  
❌ **需要更多内存**：G1 需要额外的内存来维护 Remembered Set 等数据结构，适合大堆内存（4GB 以上）。  
❌ **参数较复杂**：需要调优 `-XX:MaxGCPauseMillis` 等参数，以达到最优性能。  

---

## **3. CMS vs G1 对比**
| 特性         | CMS                                    | G1                                   |
| ------------ | -------------------------------------- | ------------------------------------ |
| **GC 算法**  | **标记-清除**（Mark-Sweep）            | **标记-整理**（Mark-Compact）        |
| **回收范围** | 仅老年代（年轻代使用 ParNew GC）       | 整个堆（年轻代+老年代）              |
| **是否并发** | 是，和应用线程并发执行                 | 是，但最终清理需要 STW               |
| **STW 停顿** | 低（并发回收）                         | 可预测（可设置 `MaxGCPauseMillis`）  |
| **内存碎片** | **容易产生碎片**                       | **无碎片（采用整理算法）**           |
| **吞吐量**   | 高（低延迟）                           | 适中（优先保证 STW 低）              |
| **适用场景** | **低延迟、响应快的应用（Web 服务器）** | **大内存应用（>4GB），可控停顿时间** |
| **是否废弃** | **JDK 9 之后已被淘汰**                 | **JDK 9+ 默认 GC**                   |

---

## **4. 什么时候使用 CMS，什么时候使用 G1？**
### **适合使用 CMS 的场景**
✔ **低延迟应用**，比如 Web 服务器、电商系统、游戏服务器等。  
✔ **不希望频繁 Full GC**，应用需要较高吞吐量，不希望 GC 影响性能。  
✔ **对老年代对象分配较多，但 GC 负担较小**，如用户请求处理类应用。  

**⚠ CMS 已在 JDK 9 被标记为废弃，JDK 14 及以上版本不推荐使用。**

---

### **适合使用 G1 的场景**
✔ **大内存应用（>4GB）**，如大型 Java 服务端应用、大数据处理、金融系统等。  
✔ **对 GC 停顿时间要求严格的应用**，比如 **实时交易系统、在线游戏、低延迟系统**。  
✔ **想要减少 STW 影响**，G1 提供可预测的 GC 停顿时间，适用于对响应时间有要求的应用。  
✔ **JDK 9 及以后版本**，默认使用 G1，推荐优先选择 G1。

---

## **5. 结论**
- **CMS 适用于低延迟应用，但已逐步淘汰。**
- **G1 是 JDK 9+ 默认 GC，更适合大堆内存应用，并提供可控的停顿时间。**
- **新项目建议直接使用 G1，CMS 适用于老项目，但未来需要迁移。**

🚀 **如果你在 JDK 9+，默认就用 G1，不用 CMS 了！**







# minorGC、majorGC、fullGC的区别

我们经常在各种场景听到以下几种 GC 名词：Young GC、Old GC、Mixed GC、Full GC、Major GC、Minor GC。修订后的解释如下：

首先，GC 可分两类：Partial GC（部分回收）与 Full GC（整堆回收）。

1. **Partial GC**：不回收整个堆的统称，以下都是其子集：
   （1）**Young GC**：只回收年轻代（young gen）。[Oracle 文档](https://docs.oracle.com/javase/8/docs/technotes/guides/vm/gctuning/generations.html)
   （2）**Old GC**：只回收老年代（old gen）。CMS 以并发方式回收老年代；Serial Old / Parallel Old 也有只回收老年代的 STW 回收。[Oracle 文档+1](https://docs.oracle.com/javase/8/docs/technotes/guides/vm/gctuning/cms.html?utm_source=chatgpt.com)[Oracle](https://www.oracle.com/webfolder/technetwork/tutorials/mooc/JVM_Troubleshooting/week1/lesson1.pdf?utm_source=chatgpt.com)
   （3）**Mixed GC（G1 专有）**：回收整个年轻代 + 一部分老年代分区。[Oracle 文档+1](https://docs.oracle.com/javase/8/docs/technotes/guides/vm/gctuning/g1_gc.html?utm_source=chatgpt.com)
   （4）**Minor GC**：只回收年轻代，适用于所有分代式收集器（如 Serial、Parallel、CMS、G1），并非 G1 专有。[Oracle 文档+1](https://docs.oracle.com/javase/8/docs/technotes/guides/vm/gctuning/generations.html)
2. **Full GC**：回收整个堆（年轻代 + 老年代；JDK 8 之前还涉及 PermGen，JDK 8 起改为 Metaspace 相关）。[Oracle 文档+1](https://docs.oracle.com/en/java/javase/21/gctuning/garbage-first-garbage-collector-tuning.html?utm_source=chatgpt.com)[openjdk.org](https://openjdk.org/jeps/122?utm_source=chatgpt.com)

**关于 “Major GC”**：该术语在资料里存在混用——在 Oracle 文档中常把 *major collection* 用于指整堆回收（等同 Full GC）；而在部分社区文章/工具中，它被用来指“老年代回收”。使用时应结合具体收集器/日志语境辨析。

## **Minor GC、Major GC、Full GC 的区别及 Full GC 的触发条件**

在 Java 的垃圾回收（GC）机制中，JVM 采用**分代回收（Generational Garbage Collection）**的策略，将内存划分为**年轻代（Young Generation）**和**老年代（Old Generation）**。基于此，GC 主要分为以下三种类型：

---

### **1. Minor GC（小型垃圾回收）**
#### **定义**
- **作用范围**：**只回收年轻代（Young Generation）**。
- **采用算法**：**复制算法（Copying Algorithm）**。
- **速度**：非常快，**但会触发 Stop-The-World (STW)**，暂停所有应用线程。

#### **触发条件**
- 当 **Eden 区满** 时触发 Minor GC。
- Minor GC 过程中，**Eden 中的存活对象被复制到 Survivor（S1 或 S2）**。
- Survivor 区放不下时，**部分对象晋升到老年代（Old Generation）**。

#### **特点**
- 由于年轻代的对象生命周期较短，大部分对象**在一次 GC 中被回收**。
- **不会影响老年代**，仅针对年轻代进行回收。

---

### **2. Major GC（老年代垃圾回收）**
#### **定义**
- **作用范围**：**只回收老年代（Old Generation）**。
- **采用算法**：**标记-清除（Mark-Sweep）或标记-整理（Mark-Compact）**。
- **速度**：比 Minor GC 慢很多，并且会 **STW**。

#### **触发条件**
- 当老年代**内存不足**时触发 Major GC。
- 如果年轻代的对象经过多次 Minor GC 仍然存活，就会晋升到老年代，当老年代满时，触发 Major GC。

#### **特点**
- Major GC **会导致较长时间的 STW**，应用线程会暂停。
- Major GC 发生频率较低，但如果老年代空间不足，可能会导致 **Full GC 或 OOM（OutOfMemoryError）**。

---

### **3. Full GC（完全垃圾回收）**
#### **定义**
- **作用范围**：回收整个 **堆（年轻代 + 老年代 + 可能包含方法区/元空间）**。
- **采用算法**：**标记-清除（Mark-Sweep）或标记-整理（Mark-Compact）**。
- **速度**：最慢，**STW 时间最长**，对性能影响最大。

#### **触发条件**
**Full GC 并不是 JVM 主动执行的，而是发生以下情况时触发：**
1. **调用 `System.gc()`**
   - **建议 JVM 进行 Full GC**，但 JVM **可能会忽略**（取决于 GC 策略）。
   
2. **老年代空间不足**
   - 老年代没有足够的空间存放新的对象时，触发 Full GC。
   
3. **方法区（元空间）空间不足**
   - 加载大量类、动态代理、反射等操作可能导致元空间（Metaspace）耗尽，触发 Full GC。
   
4. **GC 失败**
   - 当 Minor GC 发现年轻代对象需要晋升到老年代，但老年代空间不足时，JVM 会**先尝试执行 Full GC**，如果仍然无法释放足够空间，可能导致 OOM（OutOfMemoryError）。
   
5. **大对象直接进入老年代**
   - 例如 `-XX:PretenureSizeThreshold` 设定值较低时，大对象直接分配到老年代，可能导致空间不足，触发 Full GC。

---

### **4. 主要区别总结**
| GC 类型      | 作用范围                       | 触发条件                                  | 是否 Stop-The-World | 执行速度 |
| ------------ | ------------------------------ | ----------------------------------------- | ------------------- | -------- |
| **Minor GC** | 仅年轻代                       | Eden 区满                                 | 是                  | 快       |
| **Major GC** | 仅老年代                       | 老年代满                                  | 是                  | 慢       |
| **Full GC**  | 整个堆（年轻代+老年代+方法区） | 老年代满、方法区满、调用 `System.gc()` 等 | 是（最严重）        | 最慢     |

---

### **5. 如何减少 Full GC 影响**
1. **避免频繁调用 `System.gc()`**
   - 通过 `-XX:+DisableExplicitGC` 关闭 `System.gc()` 触发 Full GC 的能力。

2. **优化老年代使用**
   - 调整 `-XX:NewRatio` 参数，适当增加年轻代空间，减少对象进入老年代的可能性。

3. **调整晋升策略**
   - 适当增大 `-XX:MaxTenuringThreshold`，让对象在年轻代存活更久，减少老年代压力。

4. **使用 G1/ZGC 等低 STW 垃圾回收器**
   - 例如 G1 GC 可以拆分 Full GC 过程，减少一次性 STW 时间。

---

### **6. 结论**
- **Minor GC 发生最频繁，影响最小**，只针对年轻代对象，采用复制算法。
- **Major GC 只清理老年代**，影响比 Minor GC 大，可能会导致较长时间 STW。
- **Full GC 影响最大，应尽量避免**，因为它会暂停所有线程，并清理整个堆。

**优化 GC 策略时，应尽量减少 Full GC 的触发，以提高应用的吞吐量和响应时间！** 🚀











#  GC只会对堆进行GC吗？

<img src="./Java_JVM_部分Java基础/image-20250304192116668.png" alt="image-20250304192116668" style="zoom:50%;" />



# ------------------------------------------------------

------------------------------------------------------

# ZGC 美团文章

https://tech.meituan.com/2020/08/06/new-zgc-practice-in-meituan.html

https://mp.weixin.qq.com/s/Ywj3XMws0IIK-kiUllN87Q

[ZGC](https://wiki.openjdk.java.net/display/zgc/Main)（The Z Garbage Collector）是JDK 11中推出的一款低延迟垃圾回收器，它的设计目标包括：

- 停顿时间不超过10ms；
- 停顿时间不会随着堆的大小，或者活跃对象的大小而增加；
- 支持8MB~4TB级别的堆（未来支持16TB）。

从设计目标来看，我们知道ZGC适用于大内存低延迟服务的内存管理和回收。本文主要介绍ZGC在低延时场景中的应用和卓越表现，文章内容主要分为四部分：

- **GC之痛**：介绍实际业务中遇到的GC痛点，并分析CMS收集器和G1收集器停顿时间瓶颈；
- **ZGC原理**：分析ZGC停顿时间比G1或CMS更短的本质原因，以及背后的技术原理；
- **ZGC调优实践**：重点分享对ZGC调优的理解，并分析若干个实际调优案例；
- **升级ZGC效果**：展示在生产环境应用ZGC取得的效果。

## GC之痛

很多低延迟高可用Java服务的系统可用性经常受GC停顿的困扰。

GC停顿指垃圾回收期间STW（Stop The World），当STW时，所有应用线程停止活动，等待GC停顿结束。

以美团风控服务为例，部分上游业务要求风控服务65ms内返回结果，并且可用性要达到99.99%。但因为GC停顿，我们未能达到上述可用性目标。当时使用的是CMS垃圾回收器，单次Young GC 40ms，一分钟10次，接口平均响应时间30ms。通过计算可知，有（40ms + 30ms) * 10次 / 60000ms = 1.12%的请求的响应时间会增加0 ~ 40ms不等，其中30ms * 10次 / 60000ms = 0.5%的请求响应时间会增加40ms。可见，GC停顿对响应时间的影响较大。

为了降低GC停顿对系统可用性的影响，我们从降低单次GC时间和降低GC频率两个角度出发进行了调优，还测试过G1垃圾回收器，但这三项措施均未能降低GC对服务可用性的影响。

### CMS与G1停顿时间瓶颈

在介绍ZGC之前，首先回顾一下CMS和G1的GC过程以及停顿时间的瓶颈。CMS新生代的Young GC、G1和ZGC都基于标记-复制算法，但算法具体实现的不同就导致了巨大的性能差异。

标记-复制算法应用在CMS新生代（ParNew是CMS默认的新生代垃圾回收器）和G1垃圾回收器中。标记-复制算法可以分为三个阶段：

- 标记阶段，即从GC Roots集合开始，标记活跃对象；
- 转移阶段，即把活跃对象复制到新的内存地址上；
- 重定位阶段，因为转移导致对象的地址发生了变化，在重定位阶段，所有指向对象旧地址的指针都要调整到对象新的地址上。

下面以G1为例，通过G1中标记-复制算法过程（G1的Young GC和Mixed GC均采用该算法），分析G1停顿耗时的主要瓶颈。G1垃圾回收周期如下图所示：

![img](./Java_JVM_部分Java基础/2f56a9a249bc8d74f4f455782abce6be147997.png)

### G1的混合回收过程

G1的混合回收过程可以分为标记阶段、清理阶段和复制阶段。

**标记阶段停顿分析**

- 初始标记阶段：初始标记阶段是指从GC Roots出发标记全部直接子节点的过程，该阶段是STW的。由于GC Roots数量不多，通常该阶段耗时非常短。
- 并发标记阶段：并发标记阶段是指从GC Roots开始对堆中对象进行可达性分析，找出存活对象。该阶段是并发的，即应用线程和GC线程可以同时活动。并发标记耗时相对长很多，但因为不是STW，所以我们不太关心该阶段耗时的长短。
- 再标记阶段：重新标记那些在并发标记阶段发生变化的对象。该阶段是STW的。

**清理阶段停顿分析**

- 清理阶段清点出有存活对象的分区和没有存活对象的分区，该阶段不会清理垃圾对象，也不会执行存活对象的复制。该阶段是STW的。

**复制阶段停顿分析**

- 复制算法中的转移阶段需要分配新内存和复制对象的成员变量。转移阶段是STW的，其中内存分配通常耗时非常短，但对象成员变量的复制耗时有可能较长，这是因为复制耗时与存活对象数量与对象复杂度成正比。对象越复杂，复制耗时越长。

四个STW过程中，初始标记因为只标记GC Roots，耗时较短。再标记因为对象数少，耗时也较短。清理阶段因为内存分区数量少，耗时也较短。转移阶段要处理所有存活的对象，耗时会较长。因此，G1停顿时间的瓶颈主要是标记-复制中的转移阶段STW。为什么转移阶段不能和标记阶段一样并发执行呢？主要是G1未能解决转移过程中准确定位对象地址的问题。

G1的Young GC和CMS的Young GC，其标记-复制全过程STW，这里不再详细阐述。



## ZGC原理

### 全并发的ZGC

与CMS中的ParNew和G1类似，ZGC也采用标记-复制算法，不过ZGC对该算法做了重大改进：ZGC在标记、转移和重定位阶段几乎都是并发的，这是ZGC实现停顿时间小于10ms目标的最关键原因。

ZGC垃圾回收周期如下图所示：

![img](./Java_JVM_部分Java基础/40838f01e4c29cfe5423171f08771ef8156393.png)

ZGC只有三个STW阶段：**初始标记**，**再标记**，**初始转移**。其中，初始标记和初始转移分别都只需要扫描所有GC Roots，其处理时间和GC Roots的数量成正比，一般情况耗时非常短；再标记阶段STW时间很短，最多1ms，超过1ms则再次进入并发标记阶段。即，ZGC几乎所有暂停都只依赖于GC Roots集合大小，停顿时间不会随着堆的大小或者活跃对象的大小而增加。

与ZGC对比，G1的转移阶段完全STW的，且停顿时间随存活对象的大小增加而增加。



### ZGC关键技术

ZGC通过着色指针和读屏障技术，解决了转移过程中准确访问对象的问题，实现了并发转移。大致原理描述如下：并发转移中“并发”意味着GC线程在转移对象的过程中，应用线程也在不停地访问对象。假设对象发生转移，但对象地址未及时更新，那么应用线程可能访问到旧地址，从而造成错误。

而在ZGC中，应用线程访问对象将触发“读屏障”，如果发现对象被移动了，那么“读屏障”会把读出来的指针更新到对象的新地址上，这样应用线程始终访问的都是对象的新地址。那么，JVM是如何判断对象被移动过呢？就是利用对象引用的地址，即着色指针。下面介绍着色指针和读屏障技术细节。

#### **着色指针**

> 着色指针是一种将信息存储在指针中的技术。

ZGC仅支持64位系统，它把64位虚拟地址空间划分为多个子空间，如下图所示：

![进程的虚拟地址映射](./Java_JVM_部分Java基础/f620aa44eb0a756467889e64e13ee86338446.png)

> 图①把**64 位虚拟地址空间**划成几段（Java Heap / M0 / M1 / Remapped，各 4TB），这说的是**进程的虚拟地址映射**——非代际 ZGC 用“堆多映射（multi-mapping）”让同一块物理堆在虚拟空间里有三种“视图”。

其中，[0~4TB) 对应Java堆，[4TB ~ 8TB) 称为M0地址空间，[8TB ~ 12TB) 称为M1地址空间，[12TB ~ 16TB) 预留未使用，[16TB ~ 20TB) 称为Remapped空间。

> 4 TB = 2^42 位（bit）

当应用程序创建对象时，首先在堆空间申请一个虚拟地址，但该虚拟地址并不会映射到真正的物理地址。

ZGC同时会为该对象在M0、M1和Remapped地址空间分别申请一个虚拟地址，且这三个虚拟地址对应同一个物理地址，但这三个空间在同一时间有且只有一个空间有效。

ZGC之所以设置三个虚拟地址空间，是因为它使用“空间换时间”思想，去降低GC停顿时间。“空间换时间”中的空间是虚拟空间，而不是真正的物理空间。后续章节将详细介绍这三个空间的切换过程。

与上述地址空间划分相对应，ZGC实际仅使用64位地址空间的第0~41位，而第42 ~45位存储元数据，第47 ~63位固定为0。

![彩色指针的位布局](./Java_JVM_部分Java基础/507f599016eafffa0b98de7585a1c80b338346.png)

> 图②把**64 位指针本身**拆成**若干元数据位（颜色位）+ 低位地址**，这说的是**彩色指针（colored pointers）**的位布局。当前实际使用 4 个颜色位：Marked0、Marked1、Remapped、Finalizable。

展示 **“彩色指针（colored pointers）”**——在 64 位引用的高位塞了 4 个“颜色位”：`Marked0`、`Marked1`、`Remapped`、`Finalizable`；低 42 位是对象地址。

ZGC将对象存活信息存储在42~45位中，这与传统的垃圾回收并将对象存活信息放在对象头中完全不同。

> 上述“多映射 + 彩色指针位直接当地址高位用”的设计，指的是 **“非代际 ZGC”** 的实现方式。
>
> **“代际 ZGC”（JDK 21 起）**不再依赖多映射，而是在屏障里用显式代码来处理这些元数据位；所以你在新版本上看不到图 1 那样的虚拟地址分段，但**指针的元数据位与读/写屏障的总体思想仍在**。

#### **读屏障**

> 读屏障是JVM向应用代码插入一小段代码的技术。当应用线程从堆中读取对象引用时，就会执行这段代码。需要注意的是，仅“从堆中读取对象引用”才会触发这段代码。

读屏障示例：

```Java
Object o = obj.FieldA   // 从堆中读取引用，需要加入屏障
<Load barrier>
Object p = o  // 无需加入屏障，因为不是从堆中读取引用
o.dosomething() // 无需加入屏障，因为不是从堆中读取引用
int i =  obj.FieldB  //无需加入屏障，因为不是对象引用
```

ZGC中读屏障的代码作用：在对象标记和转移过程中，用于确定对象的引用地址是否满足条件，并作出相应动作。



### ZGC并发处理演示

接下来详细介绍ZGC一次垃圾回收周期中地址视图的切换过程：

- **初始化**：ZGC初始化之后，整个内存空间的地址视图被设置为Remapped。程序正常运行，在内存中分配对象，满足一定条件后垃圾回收启动，此时进入标记阶段。
- **并发标记阶段**：第一次进入标记阶段时视图为M0，如果对象被GC标记线程或者应用线程访问过，那么就将对象的地址视图从Remapped调整为M0。所以，在标记阶段结束之后，对象的地址要么是M0视图，要么是Remapped。如果对象的地址是M0视图，那么说明对象是活跃的；如果对象的地址是Remapped视图，说明对象是不活跃的。
- **并发转移阶段**：标记结束后就进入转移阶段，此时地址视图再次被设置为Remapped。如果对象被GC转移线程或者应用线程访问过，那么就将对象的地址视图从M0调整为Remapped。

其实，在标记阶段存在两个地址视图M0和M1，上面的过程显示只用了一个地址视图。之所以设计成两个，是为了区别前一次标记和当前标记。也即，第二次进入并发标记阶段后，地址视图调整为M1，而非M0。

着色指针和读屏障技术不仅应用在并发转移阶段，还应用在并发标记阶段：将对象设置为已标记，传统的垃圾回收器需要进行一次内存访问，并将对象存活信息放在对象头中；而在ZGC中，只需要设置指针地址的第42~45位即可，并且因为是寄存器访问，所以速度比访问内存更快。

![img](./Java_JVM_部分Java基础/a621733099b8fda2a0f38a8859e6a114213563.png)





## ZGC调优实践

ZGC不是“银弹”，需要根据服务的具体特点进行调优。网络上能搜索到实战经验较少，调优理论需自行摸索，我们在此阶段也耗费了不少时间，最终才达到理想的性能。本文的一个目的是列举一些使用ZGC时常见的问题，帮助大家使用ZGC提高服务可用性。

### 调优基础知识

#### **理解ZGC重要配置参数**

以我们服务在生产环境中ZGC参数配置为例，说明各个参数的作用：

重要参数配置样例：

```Shell
-Xms10G -Xmx10G 
-XX:ReservedCodeCacheSize=256m -XX:InitialCodeCacheSize=256m 
-XX:+UnlockExperimentalVMOptions -XX:+UseZGC 
-XX:ConcGCThreads=2 -XX:ParallelGCThreads=6 
-XX:ZCollectionInterval=120 -XX:ZAllocationSpikeTolerance=5 
-XX:+UnlockDiagnosticVMOptions -XX:-ZProactive 
-Xlog:safepoint,classhisto*=trace,age*,gc*=info:file=/opt/logs/logs/gc-%t.log:time,tid,tags:filecount=5,filesize=50m 
```

- **-Xms -Xmx**：堆的最大内存和最小内存，这里都设置为10G，程序的堆内存将保持10G不变。 
- **-XX:ReservedCodeCacheSize -XX:InitialCodeCacheSize**：设置CodeCache的大小， JIT编译的代码都放在CodeCache中，一般服务64m或128m就已经足够。我们的服务因为有一定特殊性，所以设置的较大，后面会详细介绍。 **-**
- **XX:+UnlockExperimentalVMOptions -XX:+UseZGC**：启用ZGC的配置。 
- **-XX:ConcGCThreads**：并发回收垃圾的线程。默认是总核数的12.5%，8核CPU默认是1。调大后GC变快，但会占用程序运行时的CPU资源，吞吐会受到影响。 **-XX:ParallelGCThreads**：STW阶段使用线程数，默认是总核数的60%。 
- **-XX:ZCollectionInterval**：ZGC发生的最小时间间隔，单位秒。 
- **-XX:ZAllocationSpikeTolerance**：ZGC触发自适应算法的修正系数，默认2，数值越大，越早的触发ZGC。 **-**
- **XX:+UnlockDiagnosticVMOptions -XX:-ZProactive**：是否启用主动回收，默认开启，这里的配置表示关闭。 
- **-Xlog**：设置GC日志中的内容、格式、位置以及每个日志的大小。



#### **理解ZGC触发时机**

相比于CMS和G1的GC触发机制，ZGC的GC触发机制有很大不同。ZGC的核心特点是并发，GC过程中一直有新的对象产生。如何保证在GC完成之前，新产生的对象不会将堆占满，是ZGC参数调优的第一大目标。因为在ZGC中，当垃圾来不及回收将堆占满时，会导致正在运行的线程停顿，持续时间可能长达秒级之久。

ZGC有多种GC触发机制，总结如下：

- 阻塞内存分配请求触发：当垃圾来不及回收，垃圾将堆占满时，会导致部分线程阻塞。我们应当避免出现这种触发方式。日志中关键字是**“Allocation Stall”**。
- 基于分配速率的自适应算法：最主要的GC触发方式，其算法原理可简单描述为”ZGC根据近期的对象分配速率以及GC时间，计算出当内存占用达到什么阈值时触发下一次GC”。自适应算法的详细理论可参考彭成寒《新一代垃圾回收器ZGC设计与实现》一书中的内容。通过ZAllocationSpikeTolerance参数控制阈值大小，该参数默认2，数值越大，越早的触发GC。我们通过调整此参数解决了一些问题。日志中关键字是**“Allocation Rate”**。
- 基于固定时间间隔：通过ZCollectionInterval控制，适合应对突增流量场景。流量平稳变化时，自适应算法可能在堆使用率达到95%以上才触发GC。流量突增时，自适应算法触发的时机可能会过晚，导致部分线程阻塞。我们通过调整此参数解决流量突增场景的问题，比如定时活动、秒杀等场景。日志中关键字是**“Timer”**。
- 主动触发规则：类似于固定间隔规则，但时间间隔不固定，是ZGC自行算出来的时机，我们的服务因为已经加了基于固定时间间隔的触发机制，所以通过-ZProactive参数将该功能关闭，以免GC频繁，影响服务可用性。 日志中关键字是**“Proactive”**。
- 预热规则：服务刚启动时出现，一般不需要关注。日志中关键字是**“Warmup”**。
- 外部触发：代码中显式调用System.gc()触发。 日志中关键字是**“System.gc()”**。
- 元数据分配触发：元数据区不足时导致，一般不需要关注。 日志中关键字是**“Metadata GC Threshold”**。

**理解ZGC日志**

一次完整的GC过程，需要注意的点已在图中标出。

![img](./Java_JVM_部分Java基础/33b1feaa5a9fdd44fa6c53a4704d2fc7362864.png)

注意：该日志过滤了进入安全点的信息。正常情况，在一次GC过程中还穿插着进入安全点的操作。

GC日志中每一行都注明了GC过程中的信息，关键信息如下：

- **Start**：开始GC，并标明的GC触发的原因。上图中触发原因是自适应算法。
- **Phase-Pause Mark Start**：初始标记，会STW。
- **Phase-Pause Mark End**：再次标记，会STW。
- **Phase-Pause Relocate Start**：初始转移，会STW。
- **Heap信息**：记录了GC过程中Mark、Relocate前后的堆大小变化状况。High和Low记录了其中的最大值和最小值，我们一般关注High中Used的值，如果达到100%，在GC过程中一定存在内存分配不足的情况，需要调整GC的触发时机，更早或者更快地进行GC。
- **GC信息统计**：可以定时的打印垃圾收集信息，观察10秒内、10分钟内、10个小时内，从启动到现在的所有统计信息。利用这些统计信息，可以排查定位一些异常点。

日志中内容较多，关键点已用红线标出，含义较好理解，更详细的解释大家可以自行在网上查阅资料。

![img](./Java_JVM_部分Java基础/af918165262afd59ee8331c014953f381190232.png)

**理解ZGC停顿原因**

我们在实战过程中共发现了6种使程序停顿的场景，分别如下：

- **GC时，初始标记**：日志中Pause Mark Start。
- **GC时，再标记**：日志中Pause Mark End。
- **GC时，初始转移**：日志中Pause Relocate Start。
- **内存分配阻塞**：当内存不足时线程会阻塞等待GC完成，关键字是”Allocation Stall”。

![img](./Java_JVM_部分Java基础/85c67c1ed8e8ab789760df164d62475181355.png)

- **安全点**：所有线程进入到安全点后才能进行GC，ZGC定期进入安全点判断是否需要GC。先进入安全点的线程需要等待后进入安全点的线程直到所有线程挂起。
- **dump线程、内存**：比如jstack、jmap命令。

![img](./Java_JVM_部分Java基础/b9ad0cb5bc55c3d5796f3bb347b3989166875.png)![img](./Java_JVM_部分Java基础/a837e745bb412074b550bfcd5d596fc020071.png)





## 升级ZGC效果

### 延迟降低

> TP(Top Percentile)是一项衡量系统延迟的指标：TP999表示99.9%请求都能被响应的最小耗时；TP99表示99%请求都能被响应的最小耗时。

在Zeus服务不同集群中，ZGC在低延迟（TP999 < 200ms）场景中收益较大：

- **TP999**：下降12~142ms，下降幅度18%~74%。
- **TP99**：下降5~28ms，下降幅度10%~47%。

超低延迟（TP999 < 20ms）和高延迟（TP999 > 200ms）服务收益不大，原因是这些服务的响应时间瓶颈不是GC，而是外部依赖的性能。

### 吞吐下降

对吞吐量优先的场景，ZGC可能并不适合。例如，Zeus某离线集群原先使用CMS，升级ZGC后，系统吞吐量明显降低。究其原因有二：第一，ZGC是单代垃圾回收器，而CMS是分代垃圾回收器。单代垃圾回收器每次处理的对象更多，更耗费CPU资源；第二，ZGC使用读屏障，读屏障操作需耗费额外的计算资源。

## 总结

ZGC作为下一代垃圾回收器，性能非常优秀。ZGC垃圾回收过程几乎全部是并发，实际STW停顿时间极短，不到10ms。这得益于其采用的着色指针和读屏障技术。

Zeus在升级JDK 11+ZGC中，通过将风险和问题分类，然后各个击破，最终顺利实现了升级目标，GC停顿也几乎不再影响系统可用性。

最后推荐大家升级ZGC，Zeus系统因为业务特点，遇到了较多问题，而风控其他团队在升级时都非常顺利。欢迎大家加入“ZGC使用交流”群。

## 参考文献

- [ZGC官网](https://wiki.openjdk.java.net/display/zgc/Main)
- 彭成寒.《新一代垃圾回收器ZGC设计与实现》. 机械工业出版社, 2019.
- [从实际案例聊聊Java应用的GC优化](https://tech.meituan.com/2017/12/29/jvm-optimize.html)
- [Java Hotspot G1 GC的一些关键技术](https://tech.meituan.com/2016/09/23/g1.html)

https://mp.weixin.qq.com/s/Ywj3XMws0IIK-kiUllN87Q



# 代际 ZGC/分代 ZGC（JDK 21+）

https://java.didispace.com/java-features/java21/jep439-generational-zgc.html

### 一句话版

**代际 ZGC（JDK 21+）= 把 ZGC 变成“分代回收”的低停顿收集器**：堆被划分为**新生代/老年代**，两代可**独立并发回收**；在保持毫秒级停顿的同时，用**彩色指针 + 读屏障 + 新增写屏障**来保证对象图一致性，并把很多开销从读屏障转移到写屏障上，整体更高效。

------

### 相比非代际 ZGC，有哪些关键改变

- **分代与并发**：堆分为年轻/老年两代，**各代可独立收集**；回收仍是并发进行、典型停顿低于 1 ms。
- **屏障分工调整**：
  - **读屏障**（load barrier）职责被**简化**为：遇到被搬迁的对象就**更新地址**；同时**剥离/更新**指针里的元数据位。
  - **写屏障**（store barrier）是新增主役：**维护 remembered set（老→新指针）**、**按 SATB 模型上报被覆盖的旧值用于标记存活**，并在“快路径失败”时进入慢路径一次性处理（所谓 **act-once**）。
- **不再使用“堆多重映射”**：非代际 ZGC 用多映射降低读屏障成本；代际版**取消多映射**，改为在屏障代码里显式处理，这也让**可用元数据位更多**、未来堆上限可超过旧版的 16 TB。
- **彩色指针布局变化**：**对象字段里存的是“带颜色”的指针**；而**栈/寄存器里是“无色指针”**，屏障在二者之间来回转换。元数据位被放到**低位**，对象地址在高位，x64 上**一次位移**即可检查并去除元数据。
- **双缓冲 Remembered Set**：不是用 card table，而是**位图精确到“字段地址”**；每个老年代 region 有**两张位图轮换**，应用线程填一张、GC 读另一张，减少栅栏与争用。
- **两段式收集与“密集 region”**：年轻代收集先标记再搬迁，GC 能**按 region 粒度**并行疏散；存活很多的“密集 region”可以**就地“变老”**，减少搬迁工作量。
- **大对象更友好**：可以先**分配在年轻代**，短命就地收回，长命则“便宜地”晋升到老年代。
- **老年代收集的配合**：老年代标记时需要知道“新→老”的根，做法是**并行跑一次年轻代收集**来发现这些指针，并把信息交给老年代标记使用。

------

### “屏障+彩色指针”在代际 ZGC 里是怎么协作的

- **读屏障（快路径极简）**：读到引用 → 看元数据位 → 若对象被搬迁则**更新为新地址**并把指针标成“已确认正确”，下次直过。
- **写屏障（承担更多活）**：每次把引用写进对象字段时，
  1. **把字段地址加入 remembered set**（只做一次，满足 act-once）；
  2. **按 SATB 上报将被覆盖的旧值**用于存活标记；
  3. **给新值染色**以便后续快路径判断。这些检查常被**融合成一次快路径**，没过就走慢路径或中间路径（写入缓冲区，满了再统一处理）。

------

### 迁移与使用要点（JDK 21+）

- **如何开启（JDK 21）**：使用 `-XX:+UseZGC -XX:+ZGenerational`。如果只加 `-XX:+UseZGC` 则是旧的“非代际”版本。
- **JDK 23/24 的变化**：JDK 23 起把**代际 ZGC 设为 ZGC 的默认形态**并弃用非代际版；JDK 24 **移除了非代际模式**。
- **最小可用配置**（官方建议）：例如 `-XX:+UseZGC -XX:+ZGenerational -Xmx<size> -Xlog:gc`；主旋钮基本就是**给足最大堆**。
- **调优常识**：
  - Heap 给得越宽裕，GC 越从容；但要在“内存占用 vs 触发频率”之间平衡。
  - 需要控制堆上限的弹性时，可用 `-XX:SoftMaxHeapSize`；以及关注超大页（Huge Pages）对吞吐及延迟的帮助。

------

### 什么时候该考虑代际 ZGC

- 如果你的应用**分配率高、对象“朝生暮死”明显**，希望把大部分 GC 工作集中在新生代，且**对停顿极敏感**（如在线交易、广告竞价、撮合、低延迟 API 等）。这正是**分代 + 并发**设计的优势所在。

------

### 小结（把关键点记成三句话）

1. **仍是并发、压缩型、低停顿的 ZGC**，只是**加了分代**。
2. **读屏障更轻**；**写屏障**负责 remembered set 和 SATB 标记等重活。
3. **不再靠多重映射**；彩色指针元数据放低位，屏障显式转换与修复引用。







# JDK升级 踩坑

https://tech.meituan.com/2025/06/20/jdk17-zgc.html

### 如何使用新技术

在生产环境升级JDK 11，使用ZGC，大家最关心的可能不是效果怎么样，而是这个新版本用的人少，网上实践也少，靠不靠谱，稳不稳定。其次是升级成本会不会很大，万一不成功岂不是白白浪费时间。所以，在使用新技术前，首先要做的是评估收益、成本和风险。

**评估收益**

对于JDK这种世界关注的程序，大版本升级所引入的新技术一般已经在理论上经过验证。我们要做的事情就是确定当前系统的瓶颈是否是新版本JDK可解决的问题，切忌问题未诊断清楚就采取措施。评估完收益之后再评估成本和风险，收益过大或者过小，其他两项影响权重就会小很多。

以本文开头提到的案例为例，假设GC次数不变（10次/分钟)，且单次GC时间从40ms降低10ms。通过计算，一分钟内有100/60000 = 0.17%的时间在进行GC，且期间所有请求仅停顿10ms，GC期间影响的请求数和因GC增加的延迟都有所减少。

**评估成本**

这里主要指升级所需要的人力成本。此项相对比较成熟，根据新技术的使用手册判断改动点。跟做其他项目区别不大，不再具体细说。

在我们的实践中，两周时间完成线上部署，达到安全稳定运行的状态。后续持续迭代3个月，根据业务场景对ZGC进行了更契合的优化适配。

**评估风险**

升级JDK的风险可以分为三类：

- **兼容性风险**：Java程序JAR包依赖很多，升级JDK版本后程序是否能运行起来。例如我们的服务是从JDK 7升级到JDK 11，需要解决较多JAR包不兼容的问题。
- **功能风险**：运行起来后，是否会有一些组件逻辑变更，影响现有功能的逻辑。
- **性能风险**：功能如果没有问题，性能是否稳定，能稳定的在线上运行。

经过分类后，每类风险的应对转化成了常见的测试问题，不再属于未知风险。风险是指不确定的事情，如果不确定的事情都能转化成可确定的事情，意味着风险已消除。

### 升级JDK 11

选择JDK 11，是因为在JDK 11中首次支持ZGC，而且JDK 11属于长期支持（Long Term Support，LTS）版本，至少会被维护三年，普通版本（如JDK 12、JDK 13和JDK 14）只有6个月的维护周期，不建议使用。

**本地测试环境安装**

从两个源[OpenJDK](https://jdk.java.net/archive/)和[OracleJDK](https://www.oracle.com/java/technologies/javase-jdk11-downloads.html) 下载JDK 11，二个版本的JDK主要区别是长时期的免费和付费，短期内都免费。注意JDK 11版本中的ZGC不支持Mac OS系统，在Mac OS系统上使用JDK 11只能用其他垃圾回收器，如G1。

**生产环境安装**

升级JDK 11不仅仅是升级自己项目的JDK版本，还需要编译、发布部署、运行、监控、性能内存分析工具等项目支持。美团内部的实践：

**编译打包**：美团发布系统支持选择JDK 11进行编译打包。 **线上运行 & 全量部署**：要求线上机器已安装JDK11，有3种方式：

1.新申请默认安装JDK 11的虚拟机：试用JDK 11时可用这种方式；全量部署时，如果新申请机器数量过多，可能没有足够机器资源。 2.通过手写脚本给存量虚拟机安装JDK 11：不推荐，业务同学过多参与到运维当中。 3.使用容器提供的镜像部署功能，在打包镜像时安装JDK 11：推荐方式，不需要新申请资源。

**监控指标**：主要是GC的时间和频率，我们通过美团的CAT监控系统支持ZGC数据的收集（[CAT已开源](https://tech.meituan.com/2018/11/01/cat-in-depth-java-application-monitoring.html)）。 **性能内存分析**：线上遇到性能问题时，还需要借助Profiling工具，美团的性能诊断优化平台Scalpel已支持JDK 11的性能内存分析。如果你的公司没有相关工具，推荐使用JProfier。

**解决组件兼容性**

我们的项目包含二十多万行代码，需要从JDK 7升级到JDK 11，依赖组件众多。虽然看起来升级会比较复杂，但实际只花了两天时间即解决了兼容性问题。具体过程如下：

1.编译，需要修改pom文件中的build配置，根据报错作修改，主要有两类：

a.一些类被删除：比如“sun.misc.BASE64Encoder”，找到替换类java.util.Base64即可。

b.组件依赖版本不兼容JDK 11问题：找到对应依赖组件，搜索最新版本，一般都支持JDK 11。

2.编译成功后，启动运行，此时仍有可能组件依赖版本问题，按照编译时的方式处理即可。

升级所修改的依赖：

```XML
<dependency>
    <groupId>javax.annotation</groupId>
    <artifactId>javax.annotation-api</artifactId>
    <version>1.3.2</version>
</dependency>
<dependency>
    <groupId>javax.validation</groupId>
    <artifactId>validation-api</artifactId>
    <version>2.0.1.Final</version>
</dependency>
<dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.4</version>
</dependency>
<dependency>
    <groupId>org.hibernate.validator</groupId>
    <artifactId>hibernate-validator-parent</artifactId>
    <version>6.0.16.Final</version>
</dependency>
<dependency>
    <groupId>com.sankuai.inf</groupId>
    <artifactId>patriot-sdk</artifactId>
    <version>1.2.1</version>
</dependency>
<dependency>
    <groupId>org.apache.commons</groupId>
    <artifactId>commons-lang3</artifactId>
    <version>3.9</version>
</dependency>
<dependency>
    <groupId>commons-lang</groupId>
    <artifactId>commons-lang</artifactId>
    <version>2.6</version>
</dependency>
<dependency>
    <groupId>io.netty</groupId>
    <artifactId>netty-all</artifactId>
    <version>4.1.39.Final</version>
</dependency>
<dependency>
    <groupId>junit</groupId>
    <artifactId>junit</artifactId>
    <version>4.12</version>
</dependency>
```

JDK 11已经出来两年，常见的依赖组件都有兼容性版本。但是，如果是公司内部提供的公司级组件，可能会不兼容JDK 11，需要推动相关组件进行升级。如果对方升级较为困难，可以考虑拆分功能，将依赖这些组件的功能单独部署，继续使用低版本JDK。随着JDK11的卓越性能被大家悉知，相信会有更多团队会用JDK 11解决GC问题，使用者越多，各个组件升级的动力也会越大。

**验证功能正确性**

通过完备的单测、集成和回归测试，保证功能正确性。

## 作者简介

- 王东，美团信息安全资深工程师。
- 王伟，美团信息安全技术专家。









# JDK新特性

## jdk8 新特性

### interface 更新

新 interface 的方法可以用`default` 或 `static`修饰，这样就可以有方法体，实现类也不必重写此方法。

一个 interface 中可以有多个方法被它们修饰，这 2 个修饰符的区别主要也是普通方法和静态方法的区别。

0. 默认的方法其实就是自带了 public abstract 修饰符，是抽象的，不能有方法体。

1. `default`修饰的方法，是普通实例方法，可以用`this`调用，可以被子类继承、重写。
2. `static`修饰的方法，使用上和一般类静态方法一样。但它不能被子类继承，只能用`Interface`调用。

```java
public interface InterfaceNew {
    static void sm() {
        System.out.println("interface提供的方式实现");
    }
    static void sm2() {
        System.out.println("interface提供的方式实现");
    }

    default void def() {
        System.out.println("interface default方法");
    }
    default void def2() {
        System.out.println("interface default2方法");
    }
    //须要实现类重写
    void f();
    //等于 public abstract void f();
  
    //变量是 public static final 修饰
}

public interface InterfaceNew1 {
    default void def() {
        System.out.println("InterfaceNew1 default方法");
    }
}
```



### Lambda 表达式

Lambda 表达式是一个匿名函数，java 8 允许把函数作为参数传递进方法中。

语法结构

```
(参数) -> { 代码块 }
```

📌 常见简化版本：

| 写法                             | 含义说明                        |
| -------------------------------- | ------------------------------- |
| `() -> System.out.println("hi")` | 无参、无返回值                  |
| `(a, b) -> a + b`                | 两个参数，有返回值，省略 return |
| `x -> System.out.println(x)`     | 一个参数可省略括号              |

#### 传统匿名类 vs Lambda 表达式

```java
//传统写法
Runnable r = new Runnable() {
    @Override
    public void run() {
        System.out.println("Hello from traditional thread!");
    }
};
new Thread(r).start();

//lambda 写法
Runnable r = () -> System.out.println("Hello from lambda thread!");
new Thread(r).start();

//更简化
new Thread(() -> System.out.println("Hello from inline lambda!")).start();

```

#### Lambda 的核心：**只能用于函数式接口！**

##### 什么是函数式接口？

- **只有一个抽象方法的接口**
- 用 `@FunctionalInterface` 标注更清晰（可选）

📌 典型例子：

```java
@FunctionalInterface
public interface MyFunction {
    void apply();
}
```

🔧 常见的函数式接口（JDK 自带）

| 接口名          | 参数 | 返回值  | 说明          |
| --------------- | ---- | ------- | ------------- |
| `Runnable`      | 无   | void    | 线程任务      |
| `Supplier<T>`   | 无   | T       | 提供一个结果  |
| `Consumer<T>`   | T    | void    | 消费一个参数  |
| `Function<T,R>` | T    | R       | 接收 T 返回 R |
| `Predicate<T>`  | T    | boolean | 判断真假      |



#### 举例：使用 `Function<T,R>`

```java
Function<String, Integer> strLength = str -> str.length();
System.out.println(strLength.apply("hello")); // 输出 5
```

#### Lambda 实际应用：集合处理（Stream）

```java
List<String> names = List.of("Alice", "Bob", "Charlie");

names.stream()
     .filter(name -> name.length() > 3)
     .map(String::toUpperCase)
     .forEach(System.out::println);
```

输出：

```
ALICE
CHARLIE
```





### Stream

Stream 是 Java 8 引入的一个**用于处理集合的函数式编程工具**，它允许你使用链式方式对数据进行**过滤、映射、聚合等操作**，代码更简洁、表达更直观！

java 新增了 `java.util.stream` 包，它和之前的流大同小异。之前接触最多的是资源流，比如`java.io.FileInputStream`，通过流把文件从一个地方输入到另一个地方，它只是内容搬运工，对文件内容不做任何*CRUD*。

`Stream`依然不存储数据，不同的是它可以检索(Retrieve)和逻辑处理集合数据、包括筛选、排序、统计、计数等。可以想象成是 Sql 语句。

它的源数据可以是 `Collection`、`Array` 等。由于它的方法参数都是函数式接口类型，所以一般和 Lambda 配合使用。

#### 常用操作流程（三步走）

1. **创建流**：从集合、数组等创建 Stream 对象
2. **中间操作**：对数据进行转换、过滤（map、filter 等）
3. **终止操作**：触发流执行并产生结果（forEach、collect、reduce 等）

#### 处理一个字符串列表

```java
import java.util.List;

public class StreamExample {
    public static void main(String[] args) {
        List<String> names = List.of("Alice", "Bob", "Charlie", "David", "Eve");

        names.stream()
             .filter(name -> name.length() > 3)         // 过滤长度大于 3 的名字
             .map(String::toUpperCase)                 // 转换成大写
             .sorted()                                 // 排序
             .forEach(System.out::println);            // 遍历输出
    }
}
```

------

#### 🔧 常用的中间操作（不会立刻执行）

| 方法         | 作用             |
| ------------ | ---------------- |
| `filter()`   | 过滤元素         |
| `map()`      | 映射（转换）元素 |
| `sorted()`   | 排序             |
| `distinct()` | 去重             |
| `limit(n)`   | 截取前 n 个      |
| `skip(n)`    | 跳过前 n 个      |

------

#### 常用的终止操作（真正执行）

| 方法          | 说明                       |
| ------------- | -------------------------- |
| `forEach()`   | 遍历元素                   |
| `collect()`   | 收集结果（转成 List/Map）  |
| `count()`     | 返回元素数量               |
| `anyMatch()`  | 是否存在某个匹配元素       |
| `findFirst()` | 返回第一个元素（Optional） |
| `reduce()`    | 聚合计算                   |

```java
@Test
public void test() {
  List<String> strings = Arrays.asList("abc", "def", "gkh", "abc");
    //返回符合条件的stream
    Stream<String> stringStream = strings.stream().filter(s -> "abc".equals(s));
    //计算流符合条件的流的数量
    long count = stringStream.count();

    //forEach遍历->打印元素
    strings.stream().forEach(System.out::println);

    //limit 获取到1个元素的stream
    Stream<String> limit = strings.stream().limit(1);
    //toArray 比如我们想看这个limitStream里面是什么，比如转换成String[],比如循环
    String[] array = limit.toArray(String[]::new);

    //map 对每个元素进行操作返回新流
    Stream<String> map = strings.stream().map(s -> s + "22");

    //sorted 排序并打印
    strings.stream().sorted().forEach(System.out::println);

    //Collectors collect 把abc放入容器中
    List<String> collect = strings.stream().filter(string -> "abc".equals(string)).collect(Collectors.toList());
    //把list转为string，各元素用，号隔开
    String mergedString = strings.stream().filter(string -> !string.isEmpty()).collect(Collectors.joining(","));

    //对数组的统计，比如用
    List<Integer> number = Arrays.asList(1, 2, 5, 4);

    IntSummaryStatistics statistics = number.stream().mapToInt((x) -> x).summaryStatistics();
    System.out.println("列表中最大的数 : "+statistics.getMax());
    System.out.println("列表中最小的数 : "+statistics.getMin());
    System.out.println("平均数 : "+statistics.getAverage());
    System.out.println("所有数之和 : "+statistics.getSum());

    //concat 合并流
    List<String> strings2 = Arrays.asList("xyz", "jqx");
    Stream.concat(strings2.stream(),strings.stream()).count();

    //注意 一个Stream只能操作一次，不能断开，否则会报错。
    Stream stream = strings.stream();
    //第一次使用
    stream.limit(2);
    //第二次使用
    stream.forEach(System.out::println);
    //报错 java.lang.IllegalStateException: stream has already been operated upon or closed

    //但是可以这样, 连续使用
    stream.limit(2).forEach(System.out::println);
}
```



### Java 常见集合上的 Stream 操作大全

Stream 是 Java 8 引入的一种 **流式数据处理方式**，可以对集合、数组、Map 等数据源进行链式处理，语法简洁、可读性强，适合用于数据的筛选、转换、聚合、分组等操作。

以下是 Java 中常见集合类型在 Stream API 中的使用示例。

------

#### List 上的 Stream 操作

```java
List<String> names = List.of("Alice", "Bob", "Charlie", "David", "Eve");
```

- **过滤出名字长度大于 3 的人名**

  ```java
  List<String> filtered = names.stream()
                               .filter(name -> name.length() > 3)
                               .collect(Collectors.toList());
  ```

- **将所有名字转换为大写**

  ```java
  List<String> upper = names.stream()
                            .map(String::toUpperCase)
                            .collect(Collectors.toList());
  ```

- **按字母排序并输出**

  ```java
  names.stream()
       .sorted()
       .forEach(System.out::println);
  ```

- **获取名字中包含字母 'a' 的数量**

  ```java
  long count = names.stream()
                    .filter(name -> name.contains("a") || name.contains("A"))
                    .count();
  ```

------

#### Set 上的 Stream 操作

```java
Set<Integer> numbers = Set.of(1, 2, 3, 4, 5);
```

- **求平方值并转为 List**

  ```java
  List<Integer> squares = numbers.stream()
                                 .map(n -> n * n)
                                 .collect(Collectors.toList());
  ```

- **过滤出偶数并转为 Set**

  ```java
  Set<Integer> evens = numbers.stream()
                              .filter(n -> n % 2 == 0)
                              .collect(Collectors.toSet());
  ```

------

#### 数组的 Stream 操作（使用 `Arrays.stream`）

```java
int[] nums = {1, 2, 3, 4, 5};
```

- **求和**

  ```java
  int sum = Arrays.stream(nums).sum();
  ```

- **求每个元素的平方**

  ```java
  int[] squares = Arrays.stream(nums)
                        .map(n -> n * n)
                        .toArray();
  ```

- **找最大值**

  ```java
  int max = Arrays.stream(nums).max().orElse(0);
  ```

------

#### Map 上的 Stream 操作（重点）

```java
Map<String, Integer> nameToAge = Map.of(
    "Alice", 25,
    "Bob", 30,
    "Charlie", 28
);
```

- **遍历键值对**

  ```java
  nameToAge.entrySet().stream()
           .forEach(entry -> System.out.println(entry.getKey() + " -> " + entry.getValue()));
  ```

- **过滤出年龄大于 26 的用户名**

  ```java
  List<String> filteredNames = nameToAge.entrySet().stream()
                                        .filter(e -> e.getValue() > 26)
                                        .map(Map.Entry::getKey)
                                        .collect(Collectors.toList());
  ```

- **键名转大写后收集成新 Map**

  ```java
  Map<String, Integer> upperKeyMap = nameToAge.entrySet().stream()
                                              .collect(Collectors.toMap(
                                                  e -> e.getKey().toUpperCase(),
                                                  Map.Entry::getValue
                                              ));
  ```

------

#### 分组与聚合操作（Collectors 的高级用法）

```java
List<String> names = List.of("Alice", "Bob", "Anna", "Brian", "Charlie");
```

- **按首字母分组**

  ```java
  Map<Character, List<String>> grouped = names.stream()
      .collect(Collectors.groupingBy(name -> name.charAt(0)));
  ```

- **统计每个名字的长度**

  ```java
  Map<String, Integer> nameLengths = names.stream()
      .collect(Collectors.toMap(name -> name, String::length));
  ```

------

#### 🧠 Stream 常用操作小结

| 操作     | 方法名                          | 示例                                |
| -------- | ------------------------------- | ----------------------------------- |
| 过滤     | `filter(Predicate)`             | `filter(n -> n > 3)`                |
| 转换     | `map(Function)`                 | `map(String::toUpperCase)`          |
| 排序     | `sorted()`                      | `sorted()`                          |
| 去重     | `distinct()`                    | `distinct()`                        |
| 限制数量 | `limit(n)`                      | `limit(5)`                          |
| 跳过元素 | `skip(n)`                       | `skip(2)`                           |
| 统计     | `count()`, `sum()`, `average()` | `count()` / `average()`             |
| 聚合     | `reduce()`                      | `reduce((a, b) -> a + b)`           |
| 收集结果 | `collect(...)`                  | `collect(Collectors.toList())`      |
| 分组     | `Collectors.groupingBy()`       | `groupingBy(name -> name.length())` |

------





## jdk17新特性

### 局部变量类型推断 var

使用var关键字来声明局部变量，而无需显式指定变量的类型。在Java 17中，可以使用局部变量类型推断的扩展来编写更简洁的代码。其他语言如Golang很早就支持了var变量。

```java
// JDK8
String str = "Hello world";

// JDK17
var str = "Hello world";
```

> 需要注意的是，var类型的局部变量仍然具有静态类型，一旦被推断出来，类型就会固定下来，并且不能重新赋值为不兼容的类型。



### **密封类（Sealed Classes）【正式特性】**

限制哪些类可以继承当前类 ➜ **用于控制继承结构的边界**，提供更强的类型安全。

```java
public sealed class Shape permits Circle, Rectangle {}

public final class Circle extends Shape {}
public final class Rectangle extends Shape {}

```



### 模式匹配 instanceof

**写法更简洁，无需强制转换**。**提升代码可读性，避免类型强转**

```java
//old
if (obj instanceof String) {
    String s = (String) obj;//instanceof 检查完还要手动强转。
    System.out.println(s.toUpperCase());
}


//new
if (obj instanceof String s) {
    System.out.println(s.toUpperCase());// 简洁：无需再写显式的 (String) 强制转换。
}
```



### **增强的 switch 模式匹配（预览）**

`switch` 支持类型判断，更清晰简洁。

在Java 17中使用switch表达式时，不必使用关键字break来跳出switch语句，或return在每个switch case上使用关键字来返回值；相反，我们可以返回整个switch表达式。这种增强的switch表达式使整体代码看起来更清晰，更易于阅读。switch打印一周中某一天的字母数量的语句。

传统的 `switch` 在处理复杂类型判断时非常笨重，只支持 `int`、`String`、`enum` 等基本类型。

```java
public enum Day { SUNDAY, MONDAY, TUESDAY,
    WEDNESDAY, THURSDAY, FRIDAY, SATURDAY; }

		// ...

    int numLetters = 0;
    Day day = Day.WEDNESDAY;
    switch (day) {
        case MONDAY:
        case FRIDAY:
        case SUNDAY:
            numLetters = 6;
            break;
        case TUESDAY:
            numLetters = 7;
            break;
        case THURSDAY:
        case SATURDAY:
            numLetters = 8;
            break;
        case WEDNESDAY:
            numLetters = 9;
            break;
        default:
            throw new IllegalStateException("Invalid day: " + day);
    }
    System.out.println(numLetters);
```

增强后的 `switch` 结合 **模式匹配**（Pattern Matching）和 `sealed class` 等特性，支持对对象进行类型判断并绑定变量，**写出更简洁、安全的分支逻辑**。

还支持 when 语句，进行条件判断！

```java
		Day day = Day.WEDNESDAY;    
    System.out.println(
        switch (day) {
            case MONDAY, FRIDAY, SUNDAY -> 6;
            case TUESDAY                -> 7;
            case THURSDAY, SATURDAY     -> 8;
            case WEDNESDAY              -> 9;
            default -> throw new IllegalStateException("Invalid day: " + day);
        }
    ); 
```



### Record类（Record）

**记录类（`record`）** 是 Java 为了解决**冗余样板代码**问题而引入的新特性，适用于表示**纯数据载体（DTO）**的场景。使用场景：数据封装类，如用户、坐标、配置等

Record 类的主要目的是提供一种更简洁、更安全的方式来定义不可变的数据载体类。它自动实现了常见的方法（如`equals()`、`hashCode()`、`toString()`和构造函数），从而减少了样板代码。

**特点**

1. **不可变性**：Record类的字段默认是`final`的，因此 Record 类是不可变的。
2. **简洁性**：Record类自动提供了构造函数、`equals()`、`hashCode()`和`toString()`方法，无需手动编写。
3. **组件访问**：Record类的字段可以通过`recordName.fieldName`的方式直接访问。
4. **模式匹配**：Record类支持模式匹配（Pattern Matching），可以与`instanceof`和`switch`表达式结合使用。

Record类的定义非常简单，只需要使用`record`关键字，并声明字段类型和名称即可。例如：

```java
// 这里有一个包含两个字段的记录类
record Rectangle(double length, double width) { }

// 这个简洁的矩形声明等同于以下普通类
public final class Rectangle {
    private final double length;
    private final double width;

    public Rectangle(double length, double width) {
        this.length = length;
        this.width = width;
    }

    double length() { return this.length; }
    double width()  { return this.width; }

    // ...
    public boolean equals...
    public int hashCode...

    // ...
    public String toString() {...}
}
//使用场景：DTO、VO、只读对象、返回数据结构等。
```

`record` 默认就是 `final`不能被继承，再写 `final` 会报语法错误。

所有字段默认是 `private final`



### **文本块（Text Blocks）**

**【正式特性，已在 JDK 15 引入，但仍值得提及】**

文本块是 Java 为了解决多行字符串书写麻烦而引入的特性。它使用三重双引号 `"""` 来界定，支持自动格式化和转义处理，使得书写 **JSON、XML、SQL、HTML 等结构化文本**更加直观优雅。

```java
//传统写法
//需要手动加 \n 换行符   字符串拼接杂乱，难读难维护
String json = "{\n" +
              "  \"name\": \"Alice\",\n" +
              "  \"age\": 30,\n" +
              "  \"city\": \"Beijing\"\n" +
              "}";


//文本块
//多行内容直接粘贴，无需换行符
//保留缩进：会自动去除共同的前导空格
//自动换行：每行后面默认添加换行符 \n
String json = """
    {
      "name": "Alice",
      "age": 30,
      "city": "Beijing"
    }
    """;
```



### **增强的伪随机数生成器 RandomGenerator**

JDK 17 之前，一般用Random来生成随机数。但是他算法固定，扩展性差；线程安全但性能差；不适合对随机质量要求高的场景；

Java 17 为伪随机数生成器增加了新的接口类型和实现，使得开发者更容易在应用程序中互换使用各种 PRNG 算法。

#### 📌 主要亮点

- 引入了统一的接口 `RandomGenerator`
- 支持多种高质量的随机数算法（如：L64X256MixRandom、Xoshiro256PlusPlus 等）
- 支持流式处理和种子管理，便于测试和重复实验
- 增强对并发和多线程场景的支持

```java
import java.util.Random;
import java.util.random.RandomGenerator;
import java.util.random.RandomGeneratorFactory;

public class RandomComparison {
  public static void main(String[] args) {
        // 传统 Random 实例（算法固定）
        Random legacyRandom = new Random(123);
        System.out.println("Random (legacy): " + legacyRandom.nextInt(100));

        // 新 RandomGenerator 实例，使用高质量算法
        RandomGenerator modernRandom = RandomGeneratorFactory.of("L64X256MixRandom").create(123L);
        System.out.println("RandomGenerator (modern): " + modernRandom.nextInt(100));
    }
}

```





















## jdk21新特性

### **模式匹配 for `switch`**

JDK 17 中是预览版，JDK 21 中终于正式发布！



### JEP444 虚拟线程

虚拟线程是一项重量级的更新，一定一定要重视！

虚拟线程（**Virtual Threads**）是 Java 引入的一种**轻量级线程实现**，它们运行在 JVM 上，**并由 Java 自身调度**，而不是依赖底层操作系统线程（平台线程）来执行。

虚拟线程是由 JVM 管理的轻量级线程，与操作系统线程（平台线程）不同，它们并不直接映射到操作系统的线程，而是由 JVM 使用少量的操作系统线程（称为“承载线程”）来调度和执行。

**工作原理：**

- 当虚拟线程执行阻塞操作（如 I/O）时，JVM 会将其挂起，并将承载线程分配给其他虚拟线程。
- 阻塞操作完成后，虚拟线程会被恢复，并在有可用的承载线程时重新执行。

这种多对一的映射方式使得在 JVM 中可以高效地管理成千上万的虚拟线程，而不会像传统线程那样消耗大量的内存和系统资源。

**适用于 I/O 密集型任务：** 虚拟线程特别适合用于处理大量的阻塞 I/O 操作，如数据库访问、文件读取和网络请求等。



```java
//创建一个虚拟线程运行任务
Thread.startVirtualThread(() -> {
    System.out.println("Hello from virtual thread!");
});

//使用虚拟线程的推荐写法（不需要线程池）
//每个任务一个线程，无需考虑“池大小”
try (var executor = Executors.newVirtualThreadPerTaskExecutor()) {
    for (int i = 0; i < 10; i++) {
        int taskId = i;
        executor.submit(() -> {
            System.out.println("Task " + taskId + " on " + Thread.currentThread());
            Thread.sleep(1000); // 模拟 I/O 阻塞
            return null;
        });
    }
}

```

| 对比项   | 平台线程（传统）         | 虚拟线程（JDK 21）         |
| -------- | ------------------------ | -------------------------- |
| 创建成本 | 高，涉及操作系统调用     | 极低，由 JVM 管理          |
| 数量限制 | 几千个会撑爆系统         | 可以创建几十万甚至更多     |
| 阻塞表现 | 阻塞会占用宝贵的线程资源 | 阻塞时可让出资源，自动挂起 |
| 适合场景 | 计算密集型任务           | I/O 密集型、高并发任务     |
| 编程模型 | 同步或手动异步（线程池） | 同步代码 + 高并发性能      |

#### 🚫 什么场景下**不再建议使用传统线程池**

- 高并发、I/O 密集任务（如 Web 请求、数据库查询）
- 批量处理任务（如日志、上传）
- 以前用 `CachedThreadPool`、`FixedThreadPool` 管并发的地方

#### 但线程池并未“废除”，适用场景仍存在：

| 场景类型             | 建议继续使用平台线程池       |
| -------------------- | ---------------------------- |
| **CPU 密集型任务**   | 是，例如图像处理、加密计算等 |
| **异步事件驱动框架** | 是，需要定制线程行为         |
| **外部库非协作阻塞** | 是，例如 JDBC 阻塞调用       |



### 为什么 CPU 密集型任务在 Java 中仍然需要线程池？

#### 1. **CPU 密集型任务 = 任务执行时间长 + 不依赖 I/O**

- **CPU 密集任务**（如加密计算、图像渲染、大规模数学计算）不会阻塞，基本会**持续占用 CPU**。
- 虚拟线程的优势在于能挂起让出平台线程（比如 I/O），但 CPU 密集任务**不会主动挂起**，虚拟线程就失去了优势。



#### 2. **平台线程才是真正在跑指令的实体**

- 虚拟线程 **最终还是运行在平台线程上**。
- 如果你启动 100 万个虚拟线程去跑 CPU 密集任务，实际上它们仍然只能竞争**有限的物理核心数的**平台线程。

> 🤯 **核心问题**：虚拟线程不会减少 CPU 压力，只是让线程“变轻”，**不能让 CPU 同时干更多事**。



### 3. **线程池的好处在于“限流”**

- 线程池可以限制同时执行的任务数量，比如根据 CPU 核心数只让 4 个线程并行：

  ```java
  ExecutorService cpuPool = Executors.newFixedThreadPool(Runtime.getRuntime().availableProcessors());
  ```

- 避免过多线程并发，造成：

  - 线程上下文切换频繁
  - CPU 频繁调度、缓存失效
  - 性能反而下降！









### **记录类的新能力：可以实现接口**

```java
interface Named {
    String name();
}
record User(String name) implements Named {}
```





# 协程（Coroutine）

协程（**Coroutine**）是一种**轻量级线程**实现，也可以理解为 **用户态线程**。它是一种比线程更小的单位，用来表示可以被挂起和恢复的任务。

协程是可以**在执行中挂起、之后从挂起位置恢复执行**的函数，它比线程更轻量，特别适合处理**高并发、I/O 密集型任务**。

⚠️ 在 Java 中，虽然没有原生协程语法，但 JDK 21 的虚拟线程本质上提供了协程级别的轻量并发能力，兼顾性能与编程友好性。

| 对比项     | 协程（Coroutine）                | 线程（Thread）                 |
| ---------- | -------------------------------- | ------------------------------ |
| 调度方式   | 用户态调度（由语言/框架控制）    | 操作系统调度                   |
| 开销       | 极低（一个线程可跑成千上万协程） | 高（线程数量有限，资源消耗大） |
| 创建速度   | 非常快                           | 慢，需要系统调用               |
| 上下文切换 | 快（无系统陷入）                 | 慢（涉及内核上下文切换）       |
| 阻塞操作   | 可挂起不阻塞线程                 | 阻塞会占用线程资源             |
| 编程模型   | 同步风格，易于维护               | 同步/异步均可，异步较复杂      |







# ------------------------------------------------------

# HotSpot虚拟机

HotSpot虚拟机（HotSpot JVM）是**Java虚拟机规范**的一个实现，由Sun Microsystems公司（现为Oracle）开发，是目前使用最广泛的Java虚拟机之一。它是Oracle JDK和OpenJDK中的默认JVM实现。

---

### **HotSpot虚拟机的特点**

1. **高性能和高效性**：
   - HotSpot JVM 是一个高性能的JVM实现，通过**即时编译（JIT, Just-In-Time Compilation）**和**自适应优化（Adaptive Optimization）**技术，能够动态将热点代码编译为机器码，以提高运行速度。

2. **分代垃圾回收（Generational GC）**：
   - HotSpot JVM将堆划分为**新生代**和**老年代**，并针对不同代采用不同的垃圾回收算法以提高效率。
   - 支持多种垃圾收集器，如：Serial、Parallel、CMS和G1等。

3. **多语言支持**：
   - HotSpot不仅支持Java语言，也支持其他基于JVM的语言（如Kotlin、Scala、Groovy等）。

4. **跨平台**：
   - HotSpot JVM是一个跨平台的虚拟机，可以在Windows、Linux、macOS等多种操作系统上运行。

5. **高效内存管理**：
   - 支持先进的**内存分配**和**回收机制**，包括TLAB（Thread Local Allocation Buffer）、分代回收、压缩指针（Compressed Oops）等。

---

### **HotSpot虚拟机的核心模块**

1. **类加载器子系统（Class Loader Subsystem）**：
   - 管理类的加载、连接和初始化。

2. **运行时数据区（Runtime Data Area）**：
   - 包括方法区、堆、栈、本地方法栈、程序计数器等，负责存储程序运行时的数据。

3. **执行引擎（Execution Engine）**：
   - 包括解释器（Interpreter）、即时编译器（C1和C2 JIT Compiler）和垃圾收集器。

4. **本地接口（Native Interface）**：
   - 用于与本地代码交互（如调用C/C++代码）。

---

### **HotSpot虚拟机的关键技术**

1. **即时编译（JIT）**：
   - 将热点代码从字节码编译为机器码，避免反复解释，提高运行效率。
   - 包括两种JIT编译器：
     - **C1编译器（Client Compiler）**：优化速度较快，适用于客户端程序。
     - **C2编译器（Server Compiler）**：优化更复杂，适用于服务器端程序。

2. **自适应优化**：
   - HotSpot会动态监测程序运行情况，识别热点代码并优化执行。
   - 同时会移除不常用的代码（如未被调用的分支）以提高效率。

3. **垃圾回收**：
   - 支持多种垃圾回收器（如CMS、G1），并提供低延迟和高吞吐量的选项。
   - 通过分代回收策略，大幅提高垃圾回收的效率。

4. **编译和解释的混合模式**：
   - HotSpot支持**解释执行**和**编译执行**相结合，根据代码特点选择合适的执行方式。

---

### **HotSpot的命名来源**

HotSpot的名字来源于它对“热点代码”的关注。热点代码是指在程序运行中被频繁执行的部分，HotSpot通过动态分析和优化，重点提高这些代码的执行效率。

---

### **总结**

HotSpot虚拟机是一个强大、高性能的Java虚拟机实现，凭借其分代垃圾回收、自适应优化和即时编译技术，成为Java生态中的核心组件。它是现代Java程序高效运行的基础，也是许多基于JVM语言的运行平台的选择。





