# 为什么可以 List<int[]> 却不能List< int> 

### 解释原因

在Java中，`List<int[]>` 和 `List<int>` 之间的差异主要来自于**泛型的使用**和**基本类型与包装类型的关系**。

1. **泛型类型要求是引用类型**：
   - Java的泛型机制要求集合中的类型参数必须是**引用类型**，也就是类类型（如`Integer`、`String`等）或数组类型，而**不能是基本数据类型**（如`int`、`char`、`double`等）。这是因为泛型机制是基于对象的，基本类型不是对象。
   
2. **`int[]` 是引用类型**：
   - `int[]` 是一个数组类型，数组是引用类型，因此可以作为泛型参数传递给 `List`，例如 `List<int[]>`。在这种情况下，`List` 存储的是`int[]`类型的对象（数组）。

3. **`int` 不是引用类型**：
   - `int` 是一个基本数据类型，不能直接作为泛型的参数。因此，`List<int>` 是不合法的。为了在集合中存储整数类型的值，你需要使用包装类 `Integer`，因为 `Integer` 是 `int` 的对象类型（即引用类型）。

### 正确的写法

- 如果你想存储基本类型 `int`，你应该使用 `Integer`（包装类型）来定义 `List`，例如：
  ```java
  List<Integer> merged = new ArrayList<>();
  ```

- 如果你想存储 `int[]` 类型（即整型数组），你可以使用 `List<int[]>`，例如：
  ```java
  List<int[]> merged = new ArrayList<>();
  ```

### 总结
- **`List<int>` 不合法**：因为 `int` 是基本数据类型，Java 泛型只能接受引用类型。
- **`List<int[]>` 合法**：因为 `int[]` 是引用类型，即使它是一个基本类型数组，也可以作为泛型参数使用。



# Collection和Collections

`Collection` 和 `Collections` 是 Java 中两个不同的概念，区别如下：

| **对比项**          | **Collection**                                               | **Collections**                                              |
| ------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **类型**            | 接口 (`interface`)                                           | 工具类 (`utility class`)                                     |
| **包**              | `java.util`                                                  | `java.util`                                                  |
| **作用**            | 定义了**集合框架的根接口**，提供集合的基本操作，如添加、删除、遍历等 | 提供**静态工具方法**，用于操作或增强 `Collection` 及其子类，如排序、查找、线程安全包装等 |
| **常见方法**        | `add()`, `remove()`, `size()`, `iterator()`                  | `sort()`, `shuffle()`, `reverse()`, `synchronizedList()`, `max()`, `min()` |
| **实现类/使用方式** | `ArrayList`, `HashSet`, `LinkedList` 等集合类实现此接口      | 直接调用静态方法，如 `Collections.sort(list)`                |

### 代码示例：

```java
import java.util.*;

public class Main {
    public static void main(String[] args) {
        // Collection 示例
        Collection<String> coll = new ArrayList<>();
        coll.add("Apple");
        coll.add("Banana");
        System.out.println("Collection: " + coll);

        // Collections 示例
        List<Integer> numbers = Arrays.asList(3, 1, 4, 1, 5);
        Collections.sort(numbers);  // 排序
        System.out.println("Sorted List: " + numbers);
    }
}
```

### 结论：
- **`Collection` 是接口，定义集合的行为**，如 `List`、`Set` 都实现了它。
- **`Collections` 是工具类，提供静态方法**，用于操作集合，如排序、同步包装等。





# 八股版本

Java 集合框架如下图所示：

![Java 集合框架概览](Java_集合/java-collection-hierarchy-0643566.png)

### [说说 List, Set, Queue, Map 四者的区别？](#说说-list-set-queue-map-四者的区别)

- `List`(对付顺序的好帮手): 存储的元素是有序的、可重复的。
- `Set`(注重独一无二的性质): 存储的元素不可重复的。
- `Queue`(实现排队功能的叫号机): 按特定的排队规则来确定先后顺序，存储的元素是有序的、可重复的。
- `Map`(用 key 来搜索的专家): 使用键值对（key-value）存储，类似于数学上的函数 y=f(x)，"x" 代表 key，"y" 代表 value，key 是无序的、不可重复的，value 是无序的、可重复的，每个键最多映射到一个值。

### [如何选用集合?](#如何选用集合)

我们主要根据集合的特点来选择合适的集合。比如：

- 我们需要根据键值获取到元素值时就选用 `Map` 接口下的集合，需要排序时选择 `TreeMap`,不需要排序时就选择 `HashMap`,需要保证线程安全就选用 `ConcurrentHashMap`。
- 我们只需要存放元素值时，就选择实现`Collection` 接口的集合，需要保证元素唯一时选择实现 `Set` 接口的集合比如 `TreeSet` 或 `HashSet`，不需要就选择实现 `List` 接口的比如 `ArrayList` 或 `LinkedList`，然后再根据实现这些接口的集合的特点来选用。

### [为什么要使用集合？](#为什么要使用集合)

当我们需要存储一组类型相同的数据时，数组是最常用且最基本的容器之一。但是，使用数组存储对象存在一些不足之处，因为在实际开发中，存储的数据类型多种多样且数量不确定。这时，Java 集合就派上用场了。与数组相比，Java 集合提供了更灵活、更有效的方法来存储多个数据对象。Java 集合框架中的各种集合类和接口可以存储不同类型和数量的对象，同时还具有多样化的操作方式。相较于数组，Java 集合的优势在于它们的大小可变、支持泛型、具有内建算法等。总的来说，Java 集合提高了数据的存储和处理灵活性，可以更好地适应现代软件开发中多样化的数据需求，并支持高质量的代码编写。

## List

### [ArrayList 和 Array（数组）的区别？](https://javaguide.cn/java/collection/java-collection-questions-01.html#arraylist-和-array-数组-的区别)

### [ArrayList 和 Vector 的区别?（了解即可）](https://javaguide.cn/java/collection/java-collection-questions-01.html#arraylist-和-vector-的区别-了解即可)

### [Vector 和 Stack 的区别?（了解即可）](https://javaguide.cn/java/collection/java-collection-questions-01.html#vector-和-stack-的区别-了解即可)





### [ArrayList 与 LinkedList 区别?](https://javaguide.cn/java/collection/java-collection-questions-01.html#arraylist-与-linkedlist-区别)

我们在项目中一般是不会使用到 `LinkedList` 的，需要用到 `LinkedList` 的场景几乎都可以使用 `ArrayList` 来代替，并且，性能通常会更好！就连 `LinkedList` 的作者约书亚 · 布洛克（Josh Bloch）自己都说从来不会使用 `LinkedList` 。另外，不要下意识地认为 `LinkedList` 作为链表就最适合元素增删的场景。我在上面也说了，`LinkedList` 仅仅在头尾插入或者删除元素的时候时间复杂度近似 O(1)，其他情况增删元素的平均时间复杂度都是 O(n) 。

#### 



## Set

### [比较 HashSet、LinkedHashSet 和 TreeSet 三者的异同](#比较-hashset、linkedhashset-和-treeset-三者的异同)

- `HashSet`、`LinkedHashSet` 和 `TreeSet` 都是 `Set` 接口的实现类，都能保证元素唯一，并且都不是线程安全的。
- `HashSet`、`LinkedHashSet` 和 `TreeSet` 的主要区别在于底层数据结构不同。`HashSet` 的底层数据结构是哈希表（基于 `HashMap` 实现）。`LinkedHashSet` 的底层数据结构是链表和哈希表，元素的插入和取出顺序满足 FIFO。`TreeSet` 底层数据结构是红黑树，元素是有序的，排序的方式有自然排序和定制排序。
- 底层数据结构不同又导致这三者的应用场景不同。`HashSet` 用于不需要保证元素插入和取出顺序的场景，`LinkedHashSet` 用于保证元素的插入和取出顺序满足 FIFO 的场景，`TreeSet` 用于支持对元素自定义排序规则的场景。







## [Queue](https://javaguide.cn/java/collection/java-collection-questions-01.html#queue-1)

### [Queue 与 Deque 的区别](#queue-与-deque-的区别)

`Queue` 是单端队列，只能从一端插入元素，另一端删除元素，实现上一般遵循 **先进先出（FIFO）** 规则。

`Queue` 扩展了 `Collection` 的接口，根据 **因为容量问题而导致操作失败后处理方式的不同** 可以分为两类方法: 一种在操作失败后会抛出异常，另一种则会返回特殊值。

`Deque` 是双端队列，在队列的两端均可以插入或删除元素。

`Deque` 扩展了 `Queue` 的接口, 增加了在队首和队尾进行插入和删除的方法，同样根据失败后处理方式的不同分为两类：



### [ArrayDeque 与 LinkedList 的区别](https://javaguide.cn/java/collection/java-collection-questions-01.html#arraydeque-与-linkedlist-的区别)

### [ArrayDeque 与 LinkedList 的区别](https://javaguide.cn/java/collection/java-collection-questions-01.html#arraydeque-与-linkedlist-的区别)

### [说一说 PriorityQueue](https://javaguide.cn/java/collection/java-collection-questions-01.html#说一说-priorityqueue)





## [Map（重要）](https://javaguide.cn/java/collection/java-collection-questions-02.html#map-重要)

### [HashMap 和 Hashtable 的区别](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-和-hashtable-的区别)

`HashMap` 是非线程安全的，`Hashtable` 是线程安全的。另外，`Hashtable` 基本被淘汰，不要在代码中使用它；



### [HashMap 和 HashSet 区别](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-和-hashset-区别)

如果你看过 `HashSet` 源码的话就应该知道：`HashSet` 底层就是基于 `HashMap` 实现的。（`HashSet` 的源码非常非常少，因为除了 `clone()`、`writeObject()`、`readObject()`是 `HashSet` 自己不得不实现之外，其他方法都是直接调用 `HashMap` 中的方法。



### [HashMap 的底层实现](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-的底层实现)

#### [JDK1.8 之后](#jdk1-8-之后)

相比于之前的版本， JDK1.8 之后在解决哈希冲突时有了较大的变化，当链表长度大于阈值（默认为 8）（将链表转换成红黑树前会判断，如果当前数组的长度小于 64，那么会选择先进行数组扩容，而不是转换为红黑树）时，将链表转化为红黑树，以减少搜索时间。![jdk1.8之后的内部结构-HashMap](Java_集合/jdk1.8_hashmap.png)

TreeMap、TreeSet 以及 JDK1.8 之后的 HashMap 底层都用到了红黑树。红黑树就是为了解决二叉查找树的缺陷，因为二叉查找树在某些情况下会退化成一个线性结构。

将链表转换成红黑树前会判断，如果当前数组的长度小于 64，那么会选择先进行数组扩容，而不是转换为红黑树。

### [HashMap 的长度为什么是 2 的幂次方](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-的长度为什么是-2-的幂次方)



### [HashMap 多线程操作导致死循环问题](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-多线程操作导致死循环问题)



### [HashMap 为什么线程不安全？](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-为什么线程不安全)



### [HashMap 常见的遍历方式?](https://javaguide.cn/java/collection/java-collection-questions-02.html#hashmap-常见的遍历方式)



### [ConcurrentHashMap 和 Hashtable 的区别](https://javaguide.cn/java/collection/java-collection-questions-02.html#concurrenthashmap-和-hashtable-的区别)











# Java集合（容器）概要

![java-collection-hierarchy](Java_集合/java-collection-hierarchy.png)

Java 的集合框架 (Java Collections Framework) 可以大致分为两大类：**Collection** 和 **Map**。这些类和接口提供了处理数据集合的多种方式，适用于不同的应用场景。接下来我会详细介绍这两类。

```
java.util.Collection（接口）
├── List         有序、可重复
│   ├── ArrayList       数组实现，查询快
│   ├── LinkedList      链表实现，增删快
│   └── Vector           线程安全（过时）
│       └── Stack        栈结构（继承自 Vector）
│
├── Set          无序、唯一
│   ├── HashSet         基于 HashMap，允许一个 null
│   ├── LinkedHashSet   有序 HashSet（按插入顺序）
│   └── TreeSet         基于红黑树，自动排序（需实现 Comparable）

└── Queue       队列/栈/双端队列
    ├── LinkedList      可作双端队列、栈、队列
    ├── PriorityQueue   优先级队列（小顶堆）
    └── ArrayDeque      双端队列（推荐代替 Stack）

Map（键值对集合）
├── HashMap             默认实现，允许 null key/value
│   └── LinkedHashMap   有序 Map
├── TreeMap             有序 Map，基于红黑树
└── Hashtable           线程安全（过时）
    └── Properties      配置文件读取用
```



### 一、Collection（集合）

**Collection** 是所有集合类的根接口，它代表了一个对象集合。所有的集合类都实现了这个接口，主要分为两大类：

1. **List（有序集合）**
    - **特点**：可以包含重复元素，元素按插入顺序排列，允许索引访问。
    - **常见实现**：
      - **ArrayList**：基于动态数组实现，支持随机访问，但在插入和删除操作时可能较慢（因为需要移动元素）。
      - **LinkedList**：基于双向链表实现，适合频繁插入和删除操作，但随机访问较慢。
      - **Vector**：类似于 ArrayList，但线程安全，现已不推荐使用。
2. **Set（无序集合）**
    - **特点**：不允许包含重复元素，元素的顺序不固定（与插入顺序无关）。
    - **常见实现**：
      - **HashSet**：基于哈希表实现，插入和查找速度快，不保证顺序。
      - **LinkedHashSet**：基于哈希表和链表实现，保持插入顺序。
      - **TreeSet**：基于红黑树实现，元素按自然顺序或提供的比较器排序，查找速度较慢，但支持排序操作。
3. **Queue（队列）**
    - **特点**：适用于排队和出队操作，常用于处理需要按顺序处理的任务。
    - **常见实现**：
      - **LinkedList**：既可以作为 List 使用，也可以作为 Queue 使用，支持 FIFO（先进先出）操作。
      - **PriorityQueue**：基于优先队列实现，元素按优先级顺序出队。
      - **ArrayDeque**：基于数组实现的高效的双端队列，支持从队列两端插入和移除元素，比 LinkedList 性能更好，适合用作栈或队列。

### 二、Map（映射）

**Map** 是一个键值对集合的接口，它不继承 Collection 接口。每个元素由一个键 (key) 和一个值 (value) 组成。Map 主要用于存储键值对，并能根据键快速查找对应的值。Map 不允许有重复的键，每个键只能映射到一个值。

1. **HashMap**
    - **特点**：基于哈希表实现，提供了常数时间复杂度的查找和插入操作。它不保证元素的顺序。
    - **应用场景**：适用于快速查找元素的场景，键和值都可以为 null。
2. **LinkedHashMap**
    - **特点**：继承自 HashMap，除了具有 HashMap 的所有功能外，还维护了元素的插入顺序。访问顺序也可以选择（比如按访问顺序排序）。
    - **应用场景**：适用于需要保持插入顺序的场景，常用于缓存等需要顺序控制的应用。
3. **TreeMap**
    - **特点**：基于红黑树实现，键值对按键的自然顺序或自定义顺序排序，查询操作的时间复杂度为 O(log N)。
    - **应用场景**：适用于需要排序的场景，比如范围查询、顺序输出等。
4. **Hashtable**
    - **特点**：早期的线程安全的哈希表实现，现在很少使用。它不允许键或值为 null。
    - **应用场景**：线程安全要求较高的场景，但在大多数情况下不推荐使用。
5. **ConcurrentHashMap**
    - **特点**：线程安全的哈希表，支持高并发操作，相较于 Hashtable，性能更优。
    - **应用场景**：多线程环境下，尤其是高并发的场景中，替代 Hashtable 使用。

### 四、常见操作

1. **Collection 接口操作**：
   - `add(E e)`：添加元素。
   - `remove(Object o)`：移除元素。
   - `size()`：获取集合的大小。
   - `contains(Object o)`：判断是否包含某元素。

2. **Map 接口操作**：
   - `put(K key, V value)`：添加或更新键值对。
   - `get(Object key)`：根据键获取对应的值。
   - `remove(Object key)`：移除键值对。
   - `containsKey(Object key)`：判断是否包含某键。
   - `containsValue(Object value)`：判断是否包含某值。

### 五、性能比较

- **List**：提供快速的索引访问，但在频繁插入和删除元素时，**LinkedList** 性能更好，尤其是操作头部和尾部元素时。
- **Set**：如果元素顺序不重要，**HashSet** 性能最好；如果需要按顺序访问，选择 **LinkedHashSet** 或 **TreeSet**。
- **Map**：**HashMap** 是默认的选择，因为其查找性能较好；如果需要有序的键，可以选择 **TreeMap** 或 **LinkedHashMap**。

总结来说，Java 的集合框架提供了灵活的数据结构，适应不同的需求，选择合适的实现可以大大提升程序的性能。



### 六、一张图总结

https://blog.csdn.net/baiyan3212/article/details/82779491

![JavaCollectionCheatSheet](Java_集合/JavaCollectionCheatSheet.PNG)

# -----------------------------------------------







# 集合详解

Java 的集合类很多，主要包括 Collection **接口**（以及它的子接口和实现类）和 Map **接口**。

- 集合主要是两组(单列集合, 双列集合)
  - Collection 接口有两个重要的子接口List Set , 他们的实现子类都是单列集合 （单列数据）
  - Map 接口的实现子类是双列集合，存放的K-V （双列数据）
  - 例外：Tree 都是有排序的

<img src="Java_集合/image-20240922154230135.png" alt="image-20240922154230135" style="zoom:50%;" />

<img src="Java_集合/image-20240922154412485.png" alt="image-20240922154412485" style="zoom:50%;" />



## Java 集合框架详解

Java 集合框架（Java Collections Framework, JCF）是 Java 提供的一套标准化的类和接口，用于存储和操作对象的集合。集合框架不仅提供了基本的数据结构（如列表、集、映射等），还提供了丰富的操作方法，如排序、查找、遍历、过滤等。Java 集合主要包括 **`Collection` 接口**（以及它的子接口和实现类）和 **`Map` 接口**，这两个接口覆盖了大部分集合操作需求。

### 1. `Collection` 接口

`Collection` 是所有集合类的根接口，用于表示一组对象（元素）。它定义了一些基本的方法，如添加、删除、遍历等，常见的子接口包括 **`List`**、**`Set`** 和 **`Queue`**。

#### 1.1 `Collection` 接口的常用方法

- **`add(E e)`**：向集合中添加一个元素，返回 `true` 表示成功添加。
  
  ```java
  collection.add("Element");
  ```

- **`remove(Object o)`**：从集合中移除指定的元素，返回 `true` 表示元素成功移除。
  
  ```java
  collection.remove("Element");
  ```

- **`size()`**：返回集合中的元素数量。

  ```java
  int size = collection.size();
  ```

- **`contains(Object o)`**：判断集合是否包含指定的元素，返回 `true` 表示包含。
  
  ```java
  boolean contains = collection.contains("Element");
  ```

- **`isEmpty()`**：判断集合是否为空。

  ```java
  boolean isEmpty = collection.isEmpty();
  ```

- **`clear()`**：清空集合中的所有元素。

  ```java
  collection.clear();
  ```

- **`iterator()`**：返回一个 `Iterator` 对象，用于遍历集合。

  ```java
  Iterator<String> iterator = collection.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```





### 2. `Map` 接口

`Map` 接口用于存储**键值对**（`key-value`）映射，不属于 `Collection` 接口体系。每个键只能映射一个值，键不能重复，但值可以重复。常见实现类有 **`HashMap`**、**`TreeMap`**、**`LinkedHashMap`**。

#### 2.1 `Map` 接口的常用方法

- **`put(K key, V value)`**：将键值对放入 `Map` 中。如果键已存在，则会替换对应的值。

  ```java
  map.put("Apple", 10);
  ```

- **`get(Object key)`**：根据键获取对应的值。如果键不存在，则返回 `null`。

  ```java
  Integer value = map.get("Apple");
  ```

- **`remove(Object key)`**：根据键移除对应的键值对，返回被移除的值。

  ```java
  map.remove("Apple");
  ```

- **`containsKey(Object key)`**：判断 `Map` 中是否包含指定的键。

  ```java
  boolean containsKey = map.containsKey("Apple");
  ```

- **`containsValue(Object value)`**：判断 `Map` 中是否包含指定的值。

  ```java
  boolean containsValue = map.containsValue(10);
  ```

- **`keySet()`**：返回 `Map` 中所有键的集合。

  ```java
  Set<String> keys = map.keySet();
  ```

- **`values()`**：返回 `Map` 中所有值的集合。

  ```java
  Collection<Integer> values = map.values();
  ```

- **`entrySet()`**：返回 `Map` 中所有键值对的集合（`Map.Entry` 对象）。

  ```java
  Set<Map.Entry<String, Integer>> entries = map.entrySet();
  ```

### 3. `Collections` 工具类

`Collections` 是一个工具类，提供了一些静态方法来操作集合对象，如排序、查找、同步化等。

#### 常用方法

- **`sort(List<T> list)`**：对 `List` 集合进行排序。

  ```java
  List<String> list = new ArrayList<>(Arrays.asList("Banana", "Apple", "Orange"));
  Collections.sort(list);
  System.out.println(list);  // 按字母顺序排序
  ```

- **`reverse(List<?> list)`**：反转 `List` 中的元素顺序。

  ```java
  Collections.reverse(list);
  System.out.println(list);  // 反转后的顺序
  ```

- **`max(Collection<T> coll)`**：返回集合中的最大元素。

  ```java
  int max = Collections.max(Arrays.asList(1, 2, 3, 4, 5));
  System.out.println("最大值: " + max);
  ```

- **`synchronizedList(List<T> list)`**：将 `List` 变为线程安全的集合。

  ```java
  List<String> syncList = Collections.synchronizedList(new ArrayList<>());
  ```









# Iterator接口

## Iterator 

Iterator 是 Java 集合框架中用于遍历集合元素的一种设计模式接口。它将集合内部的遍历细节封装起来，使得用户可以以统一的方式依次访问集合中的元素，而无需关心底层的实现细节。下面对 Iterator 进行深入全面的介绍。

---

### 1. Iterator 接口概述

- **定义与位置**  
  Iterator 接口定义在 `java.util` 包中，是 Java 集合框架的重要组成部分。它提供了一种标准的方式来遍历各种集合（如 List、Set、Queue 等）的元素，从而实现了集合内部数据结构和遍历算法的分离。

- **设计模式**  
  Iterator 是典型的迭代器设计模式（Iterator Pattern）的实现。该模式的核心思想是将遍历行为封装在一个独立的对象中，这样既可以提高代码的重用性，也能使集合类的内部实现对外部隐藏。

---

### 2. Iterator 与 Java 集合（容器）的关系

- **集合的遍历接口**  
  Java 中大多数集合类（如 `ArrayList`、`HashSet`、`LinkedList` 等）都实现了 `Iterable` 接口。`Iterable` 接口仅定义了一个方法：  
  
  ```java
  Iterator<T> iterator();
  ```
  该方法返回一个 Iterator 对象，用于对集合进行遍历。
  
- **内部实现**  
  每个集合根据其内部数据结构实现了自己的 Iterator。例如，ArrayList 的 Iterator 基于数组索引，而 LinkedList 的 Iterator 则利用链表节点进行遍历。尽管具体实现不同，但使用者都可以通过相同的 Iterator 接口方法进行遍历，这体现了多态性和接口隔离的思想。

- **增强 for 循环**  
  Java 的增强 for 循环（for-each 循环）在底层也是通过 Iterator 来实现的。这使得代码更加简洁，同时也说明了 Iterator 在集合遍历中的基础作用。

---

### 3. Iterator 的常用方法

Iterator 接口主要包含以下三个方法：

- **boolean hasNext()**  
  判断集合中是否还有未遍历的元素。如果返回 `true`，说明还有元素可以访问；否则返回 `false`。

- **T next()**  
  返回集合中的下一个元素。如果没有更多元素，再调用该方法会抛出 `NoSuchElementException`。因此，通常在调用 `next()` 之前应先使用 `hasNext()` 进行判断。

- **void remove()**  
  从底层集合中移除通过 `next()` 返回的最后一个元素。调用 `remove()` 后，该元素会从集合中删除，且该方法只能在每次调用 `next()` 后调用一次，否则可能会抛出 `IllegalStateException`。这种设计使得在遍历过程中对集合进行安全的删除操作成为可能，而不必担心并发修改的问题。

---

### 4. Iterator 的使用方法

#### 基本使用示例

假设有一个 `ArrayList`，我们可以通过 Iterator 遍历并删除满足条件的元素：

```java
List<String> list = new ArrayList<>();
list.add("apple");
list.add("banana");
list.add("cherry");

Iterator<String> iterator = list.iterator();
while (iterator.hasNext()) {
    String fruit = iterator.next();
    // 如果元素满足某个条件，则删除该元素
    if (fruit.startsWith("b")) {
        iterator.remove(); // 安全删除当前元素
    }
}
System.out.println(list); // 输出: [apple, cherry]
```

在上述代码中，我们先通过 `list.iterator()` 获取一个 Iterator 对象，然后在 while 循环中不断调用 `hasNext()` 和 `next()` 来遍历所有元素。使用 `iterator.remove()` 方法可以安全地从集合中删除当前遍历到的元素。

### Iterator 与增强 for 循环的对比

- **增强 for 循环**  
  增强 for 循环写法简洁，但不支持在循环过程中删除元素，因为它并没有直接暴露 Iterator 对象。例如：
  ```java
  for (String fruit : list) {
      // 不能直接调用 remove()，否则会报错
  }
  ```

- **Iterator 的优势**  
  使用 Iterator 时可以调用 `remove()` 方法，在遍历过程中动态修改集合，而不会引发 `ConcurrentModificationException`（前提是通过 Iterator 自身的方法进行删除）。

---

### 5. 注意事项

- **避免并发修改**  
  当在遍历过程中直接调用集合的 `remove()` 方法（而非使用 Iterator 的 `remove()`），容易引发 `ConcurrentModificationException`。这是因为集合在内部维护了一个修改计数器（modCount），如果检测到遍历过程中集合被结构性修改，则会触发异常。

- **迭代器的失效问题**  
  某些集合提供的 Iterator 是**快速失败（fail-fast）**的，即如果在遍历过程中集合发生了非预期的结构性修改，Iterator 会迅速抛出异常以提示潜在问题。

- **线程安全性**  
  Iterator 并不是线程安全的。如果多个线程同时访问同一个集合，并且至少一个线程对集合进行修改，那么需要对集合进行同步，或使用并发集合（如 `CopyOnWriteArrayList`）来避免问题。

- **重复调用 remove()**  
  调用 `next()` 后才能调用 `remove()`，且每次调用 `next()` 后只能调用一次 `remove()`，否则会导致 `IllegalStateException`。

---

### 6. 总结

Iterator 是 Java 集合框架中的关键接口，它提供了统一的遍历集合的方法，同时支持在遍历过程中对集合进行安全的删除操作。通过 Iterator，可以屏蔽集合内部的存储细节，增强代码的可读性和可维护性。理解 Iterator 的工作机制、常用方法及其在集合中的应用，对于掌握 Java 集合框架的使用和编写健壮的代码具有重要意义。

这样全面深入地理解 Iterator，不仅有助于在实际编程中正确、高效地遍历和修改集合，还能帮助开发者更好地理解集合框架的设计理念和底层实现。











## Java 中的 `Iterator`、`Collection` 

`Iterator` 是 Java 集合框架中用于遍历集合的接口。它提供了一种通用的、标准化的方式来遍历 `Collection` 或 `Map` 中的元素，避免了依赖特定集合的实现。`Iterator` 可以在遍历过程中安全地删除元素，因此在集合操作中非常常用。

### 1. `Iterator` 接口简介

`Iterator` 是一个位于 `java.util` 包中的接口，用于迭代集合中的元素。它通常与 `Collection`（如 `List`、`Set`）或 `Map` 集合一起使用，来实现遍历集合元素的功能。

#### 1.1 `Iterator` 接口的常用方法

- **`boolean hasNext()`**：检查集合中是否还有未迭代的元素。如果存在下一个元素，则返回 `true`。

  ```java
  while(iterator.hasNext()) {
      // 继续遍历
  }
  ```

- **`E next()`**：返回迭代器的下一个元素，并将迭代器向前移动。如果没有更多元素，将抛出 `NoSuchElementException`。

  ```java
  String element = iterator.next();
  ```

- **`void remove()`**：从集合中移除上一次调用 `next()` 方法返回的元素。注意，每次只能移除上一个被 `next()` 返回的元素。调用此方法会对集合进行修改。

  ```java
  iterator.remove();  // 删除当前元素
  ```

#### 1.2 `Iterator` 的使用示例

```java
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

public class IteratorExample {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>();
        list.add("Apple");
        list.add("Banana");
        list.add("Orange");

        // 获取集合的迭代器
        Iterator<String> iterator = list.iterator();
        
        // 遍历集合元素
        while (iterator.hasNext()) {
            String fruit = iterator.next();
            System.out.println(fruit);
            
            // 删除 "Banana"
            if ("Banana".equals(fruit)) {
                iterator.remove();  // 使用 Iterator 安全地移除元素
            }
        }
        
        System.out.println("遍历后的集合: " + list);
    }
}
```

#### 输出：
```
Apple
Banana
Orange
遍历后的集合: [Apple, Orange]
```

在上面的例子中，`Iterator` 用于遍历 `ArrayList` 中的元素，并在遍历过程中删除特定的元素（`"Banana"`）。

### 2. `Collection` 接口中的 `Iterator`

`Collection` 接口是 Java 集合框架中的顶级接口，`Iterator` 是 `Collection` 接口中定义的用于遍历集合元素的方式。`Collection` 的所有实现类（如 `List`、`Set`）都支持通过 `iterator()` 方法获取一个 `Iterator` 来遍历集合中的元素。

#### 2.1 使用 `Iterator` 遍历 `Collection`

所有 `Collection` 实现类都可以通过 `iterator()` 方法获取一个 `Iterator`。以下是如何通过 `Iterator` 遍历 `Collection` 的示例。

```java
import java.util.Collection;
import java.util.ArrayList;
import java.util.Iterator;

public class CollectionIteratorExample {
    public static void main(String[] args) {
        Collection<String> collection = new ArrayList<>();
        collection.add("Cat");
        collection.add("Dog");
        collection.add("Horse");

        // 使用 Iterator 遍历 Collection
        Iterator<String> iterator = collection.iterator();
        while (iterator.hasNext()) {
            String animal = iterator.next();
            System.out.println(animal);
        }
    }
}
```

#### 输出：
```
Cat
Dog
Horse
```

#### 2.2 `Iterator` 与 `for-each` 的关系

在 Java 中，`for-each` 语法（增强型 `for` 循环）是 `Iterator` 的简化形式。所有实现了 `Iterable` 接口的集合类都可以直接使用 `for-each` 循环遍历其元素。

```java
for (String element : collection) {
    System.out.println(element);
}
```

在底层，`for-each` 也是通过 `Iterator` 实现的。它隐式地调用了 `iterator()` 方法并使用 `hasNext()` 和 `next()` 来遍历集合。





## 3. `Map` 中的 `Iterator`

与 `Collection` 不同，`Map` 没有直接实现 `Iterable` 接口，因此不能直接获取 `Iterator`。然而，`Map` 提供了几种间接方式来使用 `Iterator` 遍历其元素：

- **`keySet()`**：返回 `Map` 中所有键的集合。可以使用 `Iterator` 遍历键。
- **`values()`**：返回 `Map` 中所有值的集合。可以使用 `Iterator` 遍历值。
- **`entrySet()`**：返回 `Map` 中所有键值对的集合（每个元素是 `Map.Entry<K, V>`），可以使用 `Iterator` 遍历键值对。

#### 3.1 通过 `keySet()` 遍历键

```java
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

public class MapKeyIteratorExample {
    public static void main(String[] args) {
        Map<String, Integer> map = new HashMap<>();
        map.put("Apple", 1);
        map.put("Banana", 2);
        map.put("Orange", 3);

        // 获取 Map 的键集合，并使用 Iterator 遍历
        Set<String> keys = map.keySet();
        Iterator<String> iterator = keys.iterator();
        while (iterator.hasNext()) {
            String key = iterator.next();
            System.out.println("Key: " + key);
        }
    }
}
```

#### 输出：
```
Key: Apple
Key: Banana
Key: Orange
```

#### 3.2 通过 `values()` 遍历值

```java
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

public class MapValueIteratorExample {
    public static void main(String[] args) {
        Map<String, Integer> map = new HashMap<>();
        map.put("Apple", 1);
        map.put("Banana", 2);
        map.put("Orange", 3);

        // 获取 Map 的值集合，并使用 Iterator 遍历
        Collection<Integer> values = map.values();
        Iterator<Integer> iterator = values.iterator();
        while (iterator.hasNext()) {
            Integer value = iterator.next();
            System.out.println("Value: " + value);
        }
    }
}
```

#### 输出：
```
Value: 1
Value: 2
Value: 3
```

#### 3.3 通过 `entrySet()` 遍历键值对

```java
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.Set;

public class MapEntryIteratorExample {
    public static void main(String[] args) {
        Map<String, Integer> map = new HashMap<>();
        map.put("Apple", 1);
        map.put("Banana", 2);
        map.put("Orange", 3);

        // 获取 Map 的键值对集合，并使用 Iterator 遍历
        Set<Map.Entry<String, Integer>> entries = map.entrySet();
        Iterator<Map.Entry<String, Integer>> iterator = entries.iterator();
        while (iterator.hasNext()) {
            Map.Entry<String, Integer> entry = iterator.next();
            System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
        }
    }
}
```

#### 输出：
```
Key: Apple, Value: 1
Key: Banana, Value: 2
Key: Orange, Value: 3
```

### 4. `Iterator` 的优缺点

#### 优点

- **简洁**：`Iterator` 提供了一种标准的方式来遍历集合，而不需要了解集合的内部实现。
- **安全性**：`Iterator` 的 `remove()` 方法允许在遍历时安全地删除元素，而不会引发 `ConcurrentModificationException`。
- **灵活性**：`Iterator` 可以用于任何实现了 `Iterable` 接口的集合类，包括自定义集合类。

#### 缺点

- **单向遍历**：`Iterator` 只能向前遍历集合元素，不能向后遍历。
- **功能有限**：`Iterator` 仅提供基本的遍历功能，不支持插入或替换元素（只有 `remove()` 方法）。

### 5. 总结

- **`Iterator` 是 Java 中用于遍历集合元素的标准接口**，可以在不暴露集合内部结构的情况下安全地遍历集合元素，并且可以在遍历过程中删除元素。
  
- **`Collection` 接口** 提供了 `iterator()` 方法，所有实现 `Collection` 的集合类（如 `List`、`Set` 等）都可以通过该方法获取 `Iterator`。

- **`Map` 接口** 没有直接实现 `Iterable`，但可以通过 `keySet()`、`values()`、`entrySet()` 获取集合，使用 `Iterator` 遍历键、值或键值对。

`Iterator` 提供了一种灵活且统一的方式来遍历集合元素，无论集合的内部结构如何。使用 `Iterator` 时，开发者不需要关心集合的具体实现，极大地提高了代码的可维护性和可扩展性。







# -----------------------------------------------





# Collection 中的 List 接口

## List 接口

<img src="Java_集合/image-20240922154230135.png" alt="image-20240922154230135" style="zoom:50%;" />

List 接口是 Collection接口的子接口

1. List集合类中元素有序(即添加顺序和取出顺序一致)、且可重复（既队列的特性）
2. List集合中的每个元素都有其对应的顺序索引，即支持索引。
3. List容器中的元素都对应一个整数型的序号记载其在容器中的位置，可以根据序号存取容器中的元素。
4. JDK API中List接口的实现类有很多：

### List 接口的常用方法

这部分方法是List独有的，set用不了。

- void add(int index, Object ele):在index位置插入ele元素
- boolean addAll(int index, Collection eles):从index位置开始将eles中的所有元素添加进来
- Object get(int index):获取指定index位置的元素
- int indexOf(Object obj):返回obj在集合中首次出现的位置
- int lastIndexOf(Object obj):返回obj在当前集合中末次出现的位置
- Object remove(int index):移除指定index位置的元素，并返回此元素
- Object set(int index, Object ele):设置指定index位置的元素为ele , 相当于是替换.
- List subList(int fromIndex, int toIndex):返回从fromIndex到toIndex位置的子集合。（fromIndex <= subList < toIndex）



### Java 中的 `List` 接口详解

`List` 接口是 Java 集合框架中的一个子接口，位于 `java.util` 包中，继承自 `Collection` 接口。`List` 表示一个**有序的集合**，允许元素重复，并且可以通过索引访问元素。与其他集合（如 `Set`）不同，`List` 保留元素的插入顺序，并且可以包含重复的元素。

### 1. `List` 接口的特点

- **有序性**：`List` 保留元素的插入顺序，元素在集合中的顺序不会改变，除非显式修改它们的顺序。
  
- **可重复性**：`List` 允许包含重复的元素，这意味着相同的元素可以出现在 `List` 的不同位置。

- **索引访问**：`List` 可以通过索引访问元素，支持基于下标的操作，如获取、设置、删除和插入元素。

- **继承自 `Collection`**：`List` 继承了 `Collection` 接口的所有方法，同时还增加了许多与索引相关的特有方法。

### 2. `List` 接口的常用方法

`List` 继承了 `Collection` 的基本方法（如 `add`、`remove`、`contains`、`size` 等），并且增加了一些独特的方法，以支持基于索引的操作。

#### 2.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到 `List` 的末尾，返回 `true` 表示添加成功。

  ```java
  list.add("Apple");
  ```

- **`void add(int index, E element)`**：将元素 `element` 插入到指定位置 `index`，后续元素顺序后移。

  ```java
  list.add(1, "Banana");  // 将 "Banana" 插入到索引 1 处
  ```

#### 2.2 获取和设置元素

- **`E get(int index)`**：返回指定位置 `index` 处的元素。

  ```java
  String fruit = list.get(1);  // 获取索引 1 处的元素
  ```

- **`E set(int index, E element)`**：将指定位置 `index` 处的元素替换为 `element`，并返回被替换的元素。

  ```java
  String oldFruit = list.set(1, "Orange");  // 将索引 1 处的元素替换为 "Orange"
  ```

#### 2.3 删除元素

- **`E remove(int index)`**：移除并返回指定位置 `index` 处的元素。

  ```java
  String removedFruit = list.remove(1);  // 移除索引 1 处的元素
  ```

- **`boolean remove(Object o)`**：从列表中移除第一次出现的指定元素 `o`，如果成功移除返回 `true`，否则返回 `false`。

  ```java
  boolean isRemoved = list.remove("Banana");  // 移除 "Banana"
  ```

#### 2.4 查找元素

- **`int indexOf(Object o)`**：返回指定元素在列表中第一次出现的索引位置，如果不存在返回 `-1`。

  ```java
  int index = list.indexOf("Apple");
  ```

- **`int lastIndexOf(Object o)`**：返回指定元素在列表中最后一次出现的索引位置，如果不存在返回 `-1`。

  ```java
  int lastIndex = list.lastIndexOf("Apple");
  ```

#### 2.5 获取子列表

- **`List<E> subList(int fromIndex, int toIndex)`**：返回列表中从 `fromIndex`（包含）到 `toIndex`（不包含）之间的子列表。

  ```java
  List<String> subList = list.subList(1, 3);  // 获取索引 1 到 2 的子列表
  ```

#### 2.6 遍历列表

- **`Iterator<E> iterator()`**：返回一个迭代器，遍历列表中的元素。

  ```java
  Iterator<String> iterator = list.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```

- **`ListIterator<E> listIterator()`**：返回一个 `ListIterator`，可以在任意方向（前向或后向）遍历列表，并允许元素的修改。

  ```java
  ListIterator<String> listIterator = list.listIterator();
  while (listIterator.hasNext()) {
      System.out.println(listIterator.next());
  }
  ```

### 3. `List` 的常见实现类

`List` 是一个接口，不能直接实例化，必须通过其实现类创建对象。常见的 `List` 实现类包括：

#### 3.1 `ArrayList`

- **`ArrayList`** 是 `List` 的常见实现类，底层基于动态数组实现。它支持快速的随机访问（通过索引访问），但插入和删除操作（尤其是非末尾的操作）性能较低，因为需要移动数组中的元素。

  ```java
  List<String> arrayList = new ArrayList<>();
  arrayList.add("Apple");
  arrayList.add("Banana");
  ```

#### 3.2 `LinkedList`

- **`LinkedList`** 是 `List` 的另一种实现类，底层基于双向链表实现。它适合频繁的插入和删除操作，尤其是列表中间的操作，但随机访问的效率较低。

  ```java
  List<String> linkedList = new LinkedList<>();
  linkedList.add("Carrot");
  linkedList.add("Potato");
  ```

#### 3.3 `Vector`

- **`Vector`** 是一种线程安全的 `List` 实现类，类似于 `ArrayList`，但所有的方法都是同步的，因此它在多线程环境下更安全，但性能比 `ArrayList` 略低。

  ```java
  List<String> vector = new Vector<>();
  vector.add("Dog");
  vector.add("Cat");
  ```

#### 3.4 `CopyOnWriteArrayList`

- **`CopyOnWriteArrayList`** 是一种线程安全的 `List` 实现类，适合并发场景中频繁读少量写的情况。每次修改时，它都会创建数组的副本，因此在遍历期间修改列表不会抛出 `ConcurrentModificationException`。

  ```java
  List<String> cowList = new CopyOnWriteArrayList<>();
  cowList.add("A");
  cowList.add("B");
  ```

### 4. `List` 的使用示例

```java
import java.util.ArrayList;
import java.util.List;

public class ListExample {
    public static void main(String[] args) {
        // 创建一个 ArrayList 实例
        List<String> list = new ArrayList<>();
        
        // 添加元素
        list.add("Apple");
        list.add("Banana");
        list.add("Orange");
        System.out.println("初始列表: " + list);

        // 通过索引访问元素
        String fruit = list.get(1);  // 获取索引 1 处的元素
        System.out.println("索引 1 处的元素: " + fruit);

        // 修改索引 1 处的元素
        list.set(1, "Grapes");
        System.out.println("修改后的列表: " + list);

        // 删除元素
        list.remove(2);  // 移除索引 2 处的元素
        System.out.println("删除后的列表: " + list);

        // 遍历列表
        for (String item : list) {
            System.out.println("遍历元素: " + item);
        }
    }
}
```

#### 输出：
```
初始列表: [Apple, Banana, Orange]
索引 1 处的元素: Banana
修改后的列表: [Apple, Grapes, Orange]
删除后的列表: [Apple, Grapes]
遍历元素: Apple
遍历元素: Grapes
```

### 5. `List` 的操作性能分析

不同的 `List` 实现类具有不同的性能特点，应根据需求选择合适的实现类。

#### 5.1 `ArrayList` 和 `LinkedList` 的性能对比

| 操作                  | `ArrayList`                            | `LinkedList`                             |
| --------------------- | -------------------------------------- | ---------------------------------------- |
| **随机访问**          | O(1)，因为可以直接通过索引访问元素     | O(n)，需要从头或尾部遍历链表             |
| **插入/删除（末尾）** | O(1)，在末尾插入或删除元素很快         | O(1)，在末尾插入或删除元素很快           |
| **插入/删除（中间）** | O(n)，因为需要移动数组中的元素         | O(1)，只需调整链表的指针                 |
| **内存使用**          | 内存占用较少，元素存储在连续的内存块中 | 内存占用较大，链表需要存储额外的指针信息 |

#### 5.2 使用建议

- **`ArrayList`**：适合**频繁读取**的场景，因为随机访问效率较高（O(1)）。如果插入和删除操作只发生在列表末尾，`ArrayList` 也是一个合适的选择。
  
- **`LinkedList`**：适合**频繁插入和删除**的场景，特别是当这些操作发生在列表的头部或中间时。因为链表的插入和删除操作只需调整指针，效率较高。

- **`CopyOnWriteArrayList`**：适合在**并发读多写少**的场景下使用，如缓存数据读取或状态读取等，因为它在每次写入时会复制整个列表，写入操作的开销较大。

### 6. `List` 和 `Set` 的区别

| 特性             | `List`                                   | `Set`                                 |
| ---------------- | ---------------------------------------- | ------------------------------------- |
| **有序性**       | 元素有顺序，保留插入顺序                 | 元素无序，`HashSet` 不保证顺序        |
| **是否允许重复** | 允许重复的元素                           | 不允许重复的元素                      |
| **典型实现类**   | `ArrayList`, `LinkedList`, `Vector`      | `HashSet`, `TreeSet`, `LinkedHashSet` |
| **适用场景**     | 需要保留插入顺序，并且允许重复元素的场景 | 不允许重复元素，且不关心顺序的场景    |

### 7. 总结

- **`List` 接口是 Java 集合框架中表示有序集合的接口**，允许重复元素，并且支持通过索引进行元素的操作。
  
- 常见的 `List` 实现类包括 `ArrayList`、`LinkedList`、`Vector` 和 `CopyOnWriteArrayList`，其中 `ArrayList` 是最常用的实现类，适合频繁读取和末尾插入的场景。

- `List` 提供了一些独特的方法，如 `get(int index)`、`set(int index, E element)`、`add(int index, E element)` 和 `remove(int index)`，用于索引访问和操作元素。

- 根据不同的使用场景，应选择合适的 `List` 实现类，以提高程序的性能和效率。例如，`ArrayList` 适合频繁随机访问的场景，而 `LinkedList` 适合频繁插入和删除的场景。

Java 集合框架的设计使得 `List` 接口非常灵活，可以满足不同的应用需求。在实际开发中，合理选择 `List` 实现类对于提高程序性能至关重要。





# List 接口：ArrayList

<img src="Java_集合/image-20240922154230135.png" alt="image-20240922154230135" style="zoom:50%;" />

### `ArrayList` 详解

`ArrayList` 是 Java 集合框架中的一个非常常用的类，位于 `java.util` 包中。它是 `List` 接口的动态数组实现。`ArrayList` 提供了基于数组的灵活数据存储结构，支持快速随机访问，自动调整大小，适合频繁读取、插入、删除操作的场景。

### 1. `ArrayList` 的特点

- **动态数组**：`ArrayList` 底层是基于数组实现的。当元素数量超过数组的容量时，它会自动扩容，不需要手动管理数组大小。
  
- **有序性**：`ArrayList` 保留插入顺序，元素按照插入顺序存储，可以通过索引访问。

- **可重复性**：`ArrayList` 允许存储重复元素。

- **随机访问效率高**：由于底层是数组，`ArrayList` 支持快速随机访问（通过索引），时间复杂度为 O(1)。

- **线程不安全**：`ArrayList` 不是线程安全的，在多线程环境中，如果多个线程同时访问 `ArrayList`，需要使用外部同步措施或者使用线程安全的 `Vector` 或 `CopyOnWriteArrayList`。

### 2. `ArrayList` 的底层实现

`ArrayList` 底层基于一个数组来存储元素。当数组容量不足时，会自动扩容，通常每次扩容为当前容量的 1.5 倍（具体的扩容策略在不同的 JDK 版本中可能有所不同）。

- **默认初始容量**：当创建 `ArrayList` 时，如果没有指定初始容量，默认会创建一个容量为 10 的数组。
  
- **扩容机制**：当数组容量不足以存储新增的元素时，会创建一个更大的新数组，并将旧数组中的元素复制到新数组中。因此，`ArrayList` 的插入操作在最坏情况下时间复杂度为 O(n)，平均情况是 O(1)。

### 3. `ArrayList` 的构造方法

- **`ArrayList()`**：创建一个初始容量为 10 的空 `ArrayList`。

  ```java
  ArrayList<String> list = new ArrayList<>();
  ```

- **`ArrayList(int initialCapacity)`**：创建一个具有指定初始容量的 `ArrayList`。

  ```java
  ArrayList<String> list = new ArrayList<>(20);  // 初始容量为 20
  ```

- **`ArrayList(Collection<? extends E> c)`**：用一个现有的集合 `c` 初始化 `ArrayList`，将集合中的元素加入到新创建的 `ArrayList` 中。

  ```java
  List<String> existingList = Arrays.asList("Apple", "Banana");
  ArrayList<String> list = new ArrayList<>(existingList);
  ```

### 4. `ArrayList` 的常用方法

#### 4.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到列表的末尾，返回 `true`。

  ```java
  list.add("Apple");
  ```

- **`void add(int index, E element)`**：将元素 `element` 插入到指定位置 `index`，后续元素后移。

  ```java
  list.add(1, "Banana");  // 插入到索引 1
  ```

#### 4.2 获取和修改元素

- **`E get(int index)`**：返回列表中指定索引位置的元素。

  ```java
  String fruit = list.get(0);  // 获取索引 0 处的元素
  ```

- **`E set(int index, E element)`**：将列表中指定索引位置的元素替换为 `element`，并返回被替换的元素。

  ```java
  String oldFruit = list.set(1, "Orange");  // 替换索引 1 处的元素为 "Orange"
  ```

#### 4.3 删除元素

- **`E remove(int index)`**：移除并返回列表中指定索引位置的元素。

  ```java
  String removedFruit = list.remove(1);  // 移除索引 1 处的元素
  ```

- **`boolean remove(Object o)`**：移除列表中首次出现的指定元素 `o`，如果成功移除返回 `true`。

  ```java
  boolean isRemoved = list.remove("Banana");
  ```

#### 4.4 查询元素

- **`boolean contains(Object o)`**：判断列表中是否包含指定元素。

  ```java
  boolean containsApple = list.contains("Apple");
  ```

- **`int indexOf(Object o)`**：返回列表中指定元素第一次出现的索引位置，如果不存在返回 `-1`。

  ```java
  int index = list.indexOf("Orange");
  ```

- **`int lastIndexOf(Object o)`**：返回列表中指定元素最后一次出现的索引位置。

  ```java
  int lastIndex = list.lastIndexOf("Orange");
  ```

#### 4.5 获取大小和检查状态

- **`int size()`**：返回列表中的元素数量。

  ```java
  int size = list.size();
  ```

- **`boolean isEmpty()`**：判断列表是否为空。

  ```java
  boolean isEmpty = list.isEmpty();
  ```

#### 4.6 遍历列表

- **`Iterator<E> iterator()`**：返回一个迭代器，逐个遍历列表中的元素。

  ```java
  Iterator<String> iterator = list.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```

- **`forEach(Consumer<? super E> action)`**：对列表中的每个元素执行给定操作。

  ```java
  list.forEach(System.out::println);
  ```

#### 4.7 清空列表

- **`void clear()`**：清空列表中的所有元素。

  ```java
  list.clear();
  ```

### 5. `ArrayList` 示例代码

以下是一个简单的 `ArrayList` 示例，展示了如何使用 `ArrayList` 添加、修改、删除和遍历元素。

```java
import java.util.ArrayList;
import java.util.Iterator;

public class ArrayListExample {
    public static void main(String[] args) {
        // 创建一个 ArrayList
        ArrayList<String> list = new ArrayList<>();
        
        // 添加元素
        list.add("Apple");
        list.add("Banana");
        list.add("Orange");
        System.out.println("初始列表: " + list);

        // 获取元素
        String fruit = list.get(1);  // 获取索引 1 处的元素
        System.out.println("索引 1 处的元素: " + fruit);

        // 修改元素
        list.set(1, "Grapes");  // 修改索引 1 处的元素
        System.out.println("修改后的列表: " + list);

        // 删除元素
        list.remove(2);  // 移除索引 2 处的元素
        System.out.println("删除后的列表: " + list);

        // 遍历列表
        for (String item : list) {
            System.out.println("遍历元素: " + item);
        }

        // 使用 Iterator 遍历并删除元素
        Iterator<String> iterator = list.iterator();
        while (iterator.hasNext()) {
            String item = iterator.next();
            if ("Apple".equals(item)) {
                iterator.remove();  // 安全地删除 "Apple"
            }
        }
        System.out.println("删除后的列表: " + list);
    }
}
```

#### 输出：
```
初始列表: [Apple, Banana, Orange]
索引 1 处的元素: Banana
修改后的列表: [Apple, Grapes, Orange]
删除后的列表: [Apple, Grapes]
遍历元素: Apple
遍历元素: Grapes
删除后的列表: [Grapes]
```

### 6. `ArrayList` 与 `LinkedList` 的对比

- **底层实现**：
  - `ArrayList` 基于动态数组实现，支持快速随机访问。
  - `LinkedList` 基于双向链表实现，适合频繁的插入和删除操作。

- **时间复杂度**：
  - **随机访问**：`ArrayList` 的时间复杂度为 O(1)，`LinkedList` 的时间复杂度为 O(n)。
  - **插入/删除**：`ArrayList` 在末尾插入/删除元素的时间复杂度为 O(1)，但在中间插入或删除元素时时间复杂度为 O(n)，因为需要移动元素；`LinkedList` 的插入/删除操作时间复杂度为 O(1)（不包括通过索引找到元素的时间）。

### 7. `ArrayList` 的优缺点

#### 优点：
1. **快速随机访问**：`ArrayList` 通过索引访问元素，时间复杂度为 O(1)，非常适合频繁的读取操作。
2. **自动扩容**：`ArrayList` 的容量会随着元素数量的增加自动扩展，开发者不需要担心数组容量不足。
3. **有序性**：`ArrayList` 保留元素的插入顺序。

#### 缺点：
1. **插入和删除操作效率低**：在中间插入或删除元素时，所有后续元素需要移动，时间复杂度为 O(n)。
2. **扩容代价高**：当 `ArrayList` 需要扩容时，会分配一个更大的数组并将旧数组的元素复制到新数组中，这个过程的时间复杂度为 O(n)。
3. **线程不安全**：`ArrayList` 不是线程安全的，在多线程环境下需要额外的同步机制。

### 8. `ArrayList` 的常见使用场景

- **快速随机访问**：`ArrayList` 适合需要频繁读取元素、通过索引访问元素的场景，如缓存、列表展示等。
- **末尾添加操作**：如果添加操作主要发生在末尾，`ArrayList` 也是一个不错的选择，因为在末尾插入的效率较高。
- **有序存储且允许重复**：如果需要存储一组有序的数据，并且允许重复，`ArrayList` 是合适的选择。

### 9. `ArrayList` 的替代选择

- **`LinkedList`**：如果插入和删除操作频繁发生在列表中间，或者需要双向遍历，`LinkedList` 是比 `ArrayList` 更好的选择。
- **`CopyOnWriteArrayList`**：如果需要线程安全且频繁读操作，`CopyOnWriteArrayList` 是一个合适的选择，它会在每次写操作时复制整个数组。
- **`Vector`**：如果需要线程安全的列表操作，可以使用 `Vector`，但它的性能不如 `ArrayList`，并且同步是通过单独的方法进行的。

### 10. 总结

- **`ArrayList` 是 Java 集合框架中最常用的实现类之一**，它提供了动态数组结构，支持快速的随机访问和自动扩容。
  
- **优缺点**：`ArrayList` 在读取操作中表现优异，但在频繁插入和删除操作时表现不佳。

- **使用场景**：适合需要频繁访问数据、顺序存储的场景，不适合频繁插入和删除的操作。

通过合理地选择 `ArrayList` 或其他集合类，可以提高程序的性能和可维护性。













# List 接口：Vector

<img src="Java_集合/image-20240922154230135.png" alt="image-20240922154230135" style="zoom:50%;" />

1. Vector底层也是一个对象数组, `protected Object[] elementData;`
2. Vector是线程同步的，即线程安全。

![image-20240923162316901](Java_集合/image-20240923162316901.png)

### `Vector` 详解

`Vector` 是 Java 集合框架中的一个类，位于 `java.util` 包中，继承自 `AbstractList`，实现了 `List` 接口。

它是一个动态数组类，功能与 `ArrayList` 类似，但不同之处在于，`Vector` 是**线程安全的**。

`Vector` 提供了同步方法，因此在多线程环境下可以保证线程安全，避免并发修改问题。`Vector` 是 Java 1.0 版本中的类，在 `ArrayList` 引入之前广泛使用，后来由于其同步带来的性能损耗，逐渐被 `ArrayList` 取代。

### 1. `Vector` 的特点

- **线程安全**：`Vector` 中的所有方法都是同步的，因此它是线程安全的，可以在多线程环境下安全使用。不过，由于同步机制会带来性能开销，单线程环境下通常推荐使用 `ArrayList`。
  
- **动态数组**：与 `ArrayList` 一样，`Vector` 的底层是动态数组。它会根据需要自动扩容，支持元素的动态增长。

- **有序性**：`Vector` 保留元素的插入顺序，元素按照插入的顺序存储和访问。

- **可重复性**：`Vector` 允许存储重复的元素。

- **扩容策略**：与 `ArrayList` 不同的是，`Vector` 的扩容倍数可以指定。默认情况下，`Vector` 的容量每次增加为当前容量的 2 倍。

### 2. `Vector` 的底层实现

`Vector` 底层使用**数组**实现，它的核心就是一个 `Object[]` 数组，用来存储所有元素。`Vector` 会根据需求自动扩展容量，当元素数量超过容量时，它会将数组扩展为当前容量的两倍或指定的增量。

#### 2.1 `Vector` 的数据结构

```java
protected Object[] elementData;  // 底层存储元素的数组
protected int elementCount;      // 当前存储的元素数量
protected int capacityIncrement; // 容量扩展的增量
```

- `elementData`：实际存储元素的数组。
- `elementCount`：当前 `Vector` 中存储的元素个数。
- `capacityIncrement`：当 `Vector` 需要扩容时，如果 `capacityIncrement` 为正数，扩容时容量增加 `capacityIncrement`；如果为 0，容量翻倍。

#### 2.2 `Vector` 的扩容机制

每当 `Vector` 中元素数量超过当前容量时，`Vector` 就会进行扩容。扩容的策略可以通过 `capacityIncrement` 控制：

- **当 `capacityIncrement` 为 0**（默认情况）：每次扩容时，容量翻倍，即当前容量的两倍。
- **当 `capacityIncrement` 为正数**：每次扩容时，容量增加 `capacityIncrement`。

扩容的代码实现如下：

```java
private void grow(int minCapacity) {
    // 旧容量
    int oldCapacity = elementData.length;
    int newCapacity = oldCapacity + ((capacityIncrement > 0) ? capacityIncrement : oldCapacity);
    if (newCapacity - minCapacity < 0) {
        newCapacity = minCapacity;
    }
    elementData = Arrays.copyOf(elementData, newCapacity);  // 扩容并复制旧数组
}
```

在默认情况下，`Vector` 的扩容策略是容量翻倍，但可以通过设置 `capacityIncrement` 来指定不同的扩容步长。

### 3. `Vector` 的常用构造方法

- **`Vector()`**：创建一个默认容量为 10 的空向量。

  ```java
  Vector<String> vector = new Vector<>();
  ```

- **`Vector(int initialCapacity)`**：创建一个具有指定初始容量的空向量。

  ```java
  Vector<String> vector = new Vector<>(20);  // 初始容量为 20
  ```

- **`Vector(int initialCapacity, int capacityIncrement)`**：创建一个具有指定初始容量和容量增量的空向量。每次扩容时，容量增加 `capacityIncrement`。

  ```java
  Vector<String> vector = new Vector<>(20, 5);  // 初始容量 20，每次扩容增加 5
  ```

- **`Vector(Collection<? extends E> c)`**：根据给定的集合 `c` 创建一个向量，所有集合元素将被添加到新创建的 `Vector` 中。

  ```java
  List<String> list = Arrays.asList("Apple", "Banana", "Orange");
  Vector<String> vector = new Vector<>(list);
  ```

### 4. `Vector` 的常用方法

#### 4.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到向量末尾，返回 `true` 表示成功。

  ```java
  vector.add("Apple");
  ```

- **`void add(int index, E element)`**：将元素 `element` 插入到指定位置 `index`，后续元素顺序后移。

  ```java
  vector.add(1, "Banana");  // 插入到索引 1
  ```

#### 4.2 获取和设置元素

- **`E get(int index)`**：返回列表中指定索引位置的元素。

  ```java
  String fruit = vector.get(0);  // 获取索引 0 处的元素
  ```

- **`E set(int index, E element)`**：将列表中指定索引位置的元素替换为 `element`，并返回被替换的元素。

  ```java
  String oldFruit = vector.set(1, "Orange");  // 替换索引 1 处的元素为 "Orange"
  ```

#### 4.3 删除元素

- **`E remove(int index)`**：移除并返回列表中指定索引位置的元素。

  ```java
  String removedFruit = vector.remove(1);  // 移除索引 1 处的元素
  ```

- **`boolean remove(Object o)`**：移除列表中首次出现的指定元素 `o`，如果成功移除返回 `true`。

  ```java
  vector.remove("Banana");
  ```

#### 4.4 查询元素

- **`boolean contains(Object o)`**：判断列表中是否包含指定元素。

  ```java
  boolean containsApple = vector.contains("Apple");
  ```

- **`int indexOf(Object o)`**：返回列表中指定元素第一次出现的索引位置，如果不存在返回 `-1`。

  ```java
  int index = vector.indexOf("Orange");
  ```

#### 4.5 获取大小和检查状态

- **`int size()`**：返回列表中的元素数量。

  ```java
  int size = vector.size();
  ```

- **`boolean isEmpty()`**：判断列表是否为空。

  ```java
  boolean isEmpty = vector.isEmpty();
  ```

#### 4.6 遍历列表

- **`Iterator<E> iterator()`**：返回一个迭代器，逐个遍历列表中的元素。

  ```java
  Iterator<String> iterator = vector.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```

- **`forEach(Consumer<? super E> action)`**：对列表中的每个元素执行给定操作。

  ```java
  vector.forEach(System.out::println);
  ```

#### 4.7 清空列表

- **`void clear()`**：清空列表中的所有元素。

  ```java
  vector.clear();
  ```

### 5. `Vector` 的性能分析

#### 5.1 时间复杂度

| 操作          | 时间复杂度 | 说明                                                         |
| ------------- | ---------- | ------------------------------------------------------------ |
| **随机访问**  | O(1)       | `Vector` 通过索引访问元素，时间复杂度为 O(1)。               |
| **插入/删除** | O(n)       | 插入和删除操作需要移动元素，尤其是在中间插入或删除时，时间复杂度为 O(n)。 |
| **扩容**      | O(n)       | 当 `Vector` 扩容时，旧数组的所有元素需要复制到新数组中，时间复杂度为 O(n)。 |
| **迭代**      | O(n)       | 遍历整个列表的时间复杂度为 O(n)。                            |

#### 5.2 性能优缺点

**优点**：
1. **线程安全**：`Vector` 的所有方法都是同步的，因此适合在多线程环境下使用。
2. **动态数组**：`Vector` 支持动态扩展，开发者不需要担心数组的大小。

**缺点**：
1. **性能较低**：由于同步机制的存在，`Vector` 的性能通常低于 `ArrayList`，尤其是在单线程场景下，推荐使用 `ArrayList`。
2. **扩容代价高**：`Vector` 在扩容时需要复制数组中的所有元素，因此扩容操作的时间复杂度为 O(n)，频繁扩容会降低性能。

### 6. `Vector` 的应用场景

`Vector` 适用于在多线程环境中需要线程安全的动态数组操作。例如，当多个线程同时访问和修改同一个集合时，可以考虑使用 `Vector`，以确保线程安全。

常见的应用场景包括：
- 多线程环境下需要存储有序数据的场景。
- 需要动态扩容并且确保线程安全的场景。
- 不介意同步机制带来的性能开销的场景。

### 7. `Vector` 与 `ArrayList` 的对比

| 特性         | `Vector`                          | `ArrayList`                |
| ------------ | --------------------------------- | -------------------------- |
| **线程安全** | 是                                | 否                         |
| **扩容策略** | 容量扩展为原容量的 2 倍或指定增量 | 容量扩展为原容量的 1.5 倍  |
| **性能**     | 较低，由于同步机制开销            | 较高，但不支持线程安全     |
| **使用场景** | 适用于多线程环境                  | 适用于单线程环境，性能更好 |

### 8. `Vector` 示例代码

下面是一个使用 `Vector` 的示例，展示了如何添加、删除和遍历元素。

```java
import java.util.Vector;
import java.util.Iterator;

public class VectorExample {
    public static void main(String[] args) {
        // 创建一个 Vector
        Vector<String> vector = new Vector<>();
        
        // 添加元素
        vector.add("Apple");
        vector.add("Banana");
        vector.add("Orange");
        System.out.println("初始 Vector: " + vector);

        // 获取元素
        String fruit = vector.get(1);  // 获取索引 1 处的元素
        System.out.println("索引 1 处的元素: " + fruit);

        // 修改元素
        vector.set(1, "Grapes");  // 修改索引 1 处的元素
        System.out.println("修改后的 Vector: " + vector);

        // 删除元素
        vector.remove(2);  // 移除索引 2 处的元素
        System.out.println("删除元素后的 Vector: " + vector);

        // 遍历 Vector
        for (String item : vector) {
            System.out.println("遍历元素: " + item);
        }

        // 使用 Iterator 遍历并删除元素
        Iterator<String> iterator = vector.iterator();
        while (iterator.hasNext()) {
            String item = iterator.next();
            if ("Apple".equals(item)) {
                iterator.remove();  // 安全地删除 "Apple"
            }
        }
        System.out.println("删除后的 Vector: " + vector);
    }
}
```

#### 输出：
```
初始 Vector: [Apple, Banana, Orange]
索引 1 处的元素: Banana
修改后的 Vector: [Apple, Grapes, Orange]
删除元素后的 Vector: [Apple, Grapes]
遍历元素: Apple
遍历元素: Grapes
删除后的 Vector: [Grapes]
```

### 9. 总结

- **`Vector` 是一个线程安全的动态数组类**，适用于多线程环境。它的所有方法都是同步的，因此在并发环境中可以保证数据一致性。

- **扩容机制**：`Vector` 支持动态扩容，默认情况下容量会翻倍，或者可以指定扩容的增量。扩容操作的代价较高，尤其在大量数据时，建议提前设置合适的初始容量。

- **替代选择**：在多线程环境中，如果需要更好的性能，可以使用 `CopyOnWriteArrayList`。在单线程环境中，`ArrayList` 是更好的选择，因为它的性能通常比 `Vector` 高。

虽然 `Vector` 是 Java 早期版本中常用的集合类，但随着 `ArrayList` 的引入和更多集合类的出现，`Vector` 的使用逐渐减少。除非需要线程安全，否则通常推荐使用 `ArrayList` 来替代 `Vector`。





# List接口：LinkedList

### `LinkedList` 详解

`LinkedList` 是 Java 集合框架中 `List` 接口和 `Deque` 接口的实现类，位于 `java.util` 包中。与 `ArrayList` 不同，`LinkedList` 是基于**双向链表**实现的，因此在插入和删除操作方面具有较高的性能优势，特别是当插入或删除发生在列表的中间位置时。

### 1. `LinkedList` 的特点

- **双向链表**：`LinkedList` 底层是双向链表，链表的每个节点包含三个部分：前驱节点的引用、当前元素、后继节点的引用。正因为这种结构，`LinkedList` 具有高效的插入和删除操作。

- **有序性**：`LinkedList` 保留元素的插入顺序，元素按插入的顺序存储。

- **可重复性**：`LinkedList` 允许存储重复的元素。

- **随机访问效率低**：由于 `LinkedList` 是链表结构，随机访问某个位置的元素需要遍历链表，效率较低（O(n)）。

- **双向操作**：`LinkedList` 既可以作为 `List` 来操作，也可以作为 `Deque`（双端队列）来操作，提供了 `Queue` 和 `Stack` 的功能，如 `addFirst()`、`addLast()`、`poll()` 等方法。

### 2. `LinkedList` 的底层实现

`LinkedList` 是基于**双向链表**实现的，每个节点包含对前后节点的引用。

#### 2.1 节点结构

在 `LinkedList` 中，每个节点由 `Node` 类表示。每个 `Node` 对象包含三个部分：

- `E item`：存储的实际数据。
- `Node<E> next`：指向后继节点的引用。
- `Node<E> prev`：指向前驱节点的引用。

节点的定义如下：

```java
private static class Node<E> {
    E item;         // 存储的数据
    Node<E> next;   // 后继节点
    Node<E> prev;   // 前驱节点

    Node(Node<E> prev, E element, Node<E> next) {
        this.item = element;
        this.next = next;
        this.prev = prev;
    }
}
```

`LinkedList` 通过双向链表的结构来管理元素，因此插入、删除元素时只需调整节点的引用，不需要像 `ArrayList` 那样移动大量的元素。

### 3. `LinkedList` 的构造方法

- **`LinkedList()`**：创建一个空的链表。

  ```java
  LinkedList<String> list = new LinkedList<>();
  ```

- **`LinkedList(Collection<? extends E> c)`**：使用一个集合 `c` 创建链表，所有集合中的元素都会加入到新链表中。

  ```java
  List<String> existingList = Arrays.asList("Apple", "Banana", "Orange");
  LinkedList<String> list = new LinkedList<>(existingList);
  ```

### 4. `LinkedList` 的常用方法

`LinkedList` 继承了 `List` 接口中的所有方法，同时还实现了 `Deque` 接口，因此既可以作为列表，也可以作为队列或栈来使用。

#### 4.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到链表末尾。

  ```java
  list.add("Apple");
  ```

- **`void add(int index, E element)`**：将元素 `element` 插入到指定位置 `index`。

  ```java
  list.add(1, "Banana");
  ```

- **`void addFirst(E e)`**：将元素 `e` 添加到链表的头部。

  ```java
  list.addFirst("First");
  ```

- **`void addLast(E e)`**：将元素 `e` 添加到链表的末尾。等同于 `add(E e)`。

  ```java
  list.addLast("Last");
  ```

#### 4.2 获取和设置元素

- **`E get(int index)`**：返回链表中指定索引位置的元素。

  ```java
  String fruit = list.get(0);
  ```

- **`E getFirst()`**：返回链表中的第一个元素。

  ```java
  String first = list.getFirst();
  ```

- **`E getLast()`**：返回链表中的最后一个元素。

  ```java
  String last = list.getLast();
  ```

- **`E set(int index, E element)`**：将链表中指定索引位置的元素替换为 `element`，并返回被替换的元素。

  ```java
  String oldFruit = list.set(1, "Orange");
  ```

#### 4.3 删除元素

- **`E remove(int index)`**：移除链表中指定索引位置的元素。

  ```java
  String removedFruit = list.remove(1);
  ```

- **`boolean remove(Object o)`**：移除链表中首次出现的指定元素 `o`。

  ```java
  list.remove("Banana");
  ```

- **`E removeFirst()`**：移除并返回链表中的第一个元素。

  ```java
  String first = list.removeFirst();
  ```

- **`E removeLast()`**：移除并返回链表中的最后一个元素。

  ```java
  String last = list.removeLast();
  ```

#### 4.4 查询元素

- **`boolean contains(Object o)`**：判断链表中是否包含指定元素 `o`。

  ```java
  boolean containsApple = list.contains("Apple");
  ```

- **`int indexOf(Object o)`**：返回链表中第一次出现的指定元素的索引位置。

  ```java
  int index = list.indexOf("Orange");
  ```

- **`int lastIndexOf(Object o)`**：返回链表中最后一次出现的指定元素的索引位置。

  ```java
  int lastIndex = list.lastIndexOf("Orange");
  ```

#### 4.5 队列相关操作

- **`E poll()`**：检索并删除链表中的头元素，如果链表为空，则返回 `null`。

  ```java
  String head = list.poll();
  ```

- **`E pollFirst()`**：检索并删除链表的第一个元素。

  ```java
  String first = list.pollFirst();
  ```

- **`E pollLast()`**：检索并删除链表的最后一个元素。

  ```java
  String last = list.pollLast();
  ```

- **`E peek()`**：检索但不删除链表的头元素，如果链表为空，则返回 `null`。

  ```java
  String head = list.peek();
  ```

- **`E peekFirst()`**：检索但不删除链表的第一个元素。

  ```java
  String first = list.peekFirst();
  ```

- **`E peekLast()`**：检索但不删除链表的最后一个元素。

  ```java
  String last = list.peekLast();
  ```

#### 4.6 清空链表

- **`void clear()`**：清空链表中的所有元素。

  ```java
  list.clear();
  ```

### 5. `LinkedList` 的性能分析

#### 5.1 时间复杂度

| 操作          | 时间复杂度 | 说明                                                         |
| ------------- | ---------- | ------------------------------------------------------------ |
| **随机访问**  | O(n)       | 由于链表不支持随机访问，需要遍历链表，访问指定元素的时间复杂度为 O(n)。 |
| **插入/删除** | O(1)       | 插入或删除操作只需要调整节点的引用，因此时间复杂度为 O(1)。  |
| **扩容**      | 不需要扩容 | `LinkedList` 不需要像 `ArrayList` 那样扩容，因为它基于链表。 |
| **迭代**      | O(n)       | 遍历整个链表的时间复杂度为 O(n)。                            |

#### 5.2 性能优缺点

**优点**：
1. **插入和删除效率高**：由于双向链表的结构，`LinkedList` 在插入和删除操作上效率较高，尤其是在中间位置插入和删除时，只需要调整节点的引用即可。
2. **双端操作**：`LinkedList` 可以作为双端队列（`Deque`）来使用，支持在头部和尾部快速插入和删除操作。

**缺点**：
1. **随机访问效率低**：由于链表不支持随机访问，访问某个位置的元素需要从头或尾开始遍历链表，访问效率低，时间复杂度为 O(n)。
2. **额外的存储空间**：链表中的每个节点都需要额外的存储空间来保存前驱节点和后继节点的引用，相比 `ArrayList` 这种数组结构，`LinkedList` 的空间开销更大。

### 6. `LinkedList` 的应用场景

`LinkedList` 适用于以下场景：
- **频繁插入和删除操作**：特别是当插入和删除操作发生在中间位置时，`LinkedList` 可以比 `ArrayList` 提供更高的性能。
  
- **双端队列操作**：如果需要在队列的两端都进行操作，`LinkedList` 是很好的选择，它提供了 `Deque` 的功能，可以作为栈和队列使用。

- **不需要频繁随机访问**：如果场景中不需要频繁通过索引访问元素，而是更多地在首尾插入和删除，`LinkedList` 是比 `ArrayList` 更好的选择。

### 7. `LinkedList` 与 `ArrayList` 的对比

| 特性                      | `LinkedList`                                 | `ArrayList`                        |
| ------------------------- | -------------------------------------------- | ---------------------------------- |
| **底层数据结构**          | 双向链表                                     | 动态数组                           |
| **随机访问**              | O(n)，需要遍历链表                           | O(1)，通过索引访问                 |
| **插入/删除（中间位置）** | O(1)，只需调整引用                           | O(n)，需要移动数组中的元素         |
| **插入/删除（末尾）**     | O(1)，在链表末尾插入和删除效率较高           | O(1)，在数组末尾插入和删除效率较高 |
| **内存开销**              | 占用更多内存，因为每个节点都需要存储前后指针 | 内存占用较少                       |
| **适用场景**              | 适合频繁的插入和删除操作                     | 适合频繁的随机访问操作             |

### 8. `LinkedList` 示例代码

以下是一个使用 `LinkedList` 的示例，展示了如何添加、删除和遍历元素。

```java
import java.util.LinkedList;

public class LinkedListExample {
    public static void main(String[] args) {
        // 创建一个 LinkedList
        LinkedList<String> list = new LinkedList<>();
        
        // 添加元素
        list.add("Apple");
        list.add("Banana");
        list.add("Orange");
        System.out.println("初始 LinkedList: " + list);

        // 获取元素
        String fruit = list.get(1);  // 获取索引 1 处的元素
        System.out.println("索引 1 处的元素: " + fruit);

        // 修改元素
        list.set(1, "Grapes");  // 修改索引 1 处的元素
        System.out.println("修改后的 LinkedList: " + list);

        // 删除元素
        list.remove(2);  // 移除索引 2 处的元素
        System.out.println("删除元素后的 LinkedList: " + list);

        // 遍历 LinkedList
        for (String item : list) {
            System.out.println("遍历元素: " + item);
        }

        // 使用队列操作
        list.addFirst("First");
        list.addLast("Last");
        System.out.println("使用队列操作后的 LinkedList: " + list);
    }
}
```

#### 输出：
```
初始 LinkedList: [Apple, Banana, Orange]
索引 1 处的元素: Banana
修改后的 LinkedList: [Apple, Grapes, Orange]
删除元素后的 LinkedList: [Apple, Grapes]
遍历元素: Apple
遍历元素: Grapes
使用队列操作后的 LinkedList: [First, Apple, Grapes, Last]
```

### 9. 总结

- **`LinkedList` 是一个基于双向链表实现的集合类**，适用于需要频繁插入和删除操作的场景。
  
- **优缺点**：`LinkedList` 在插入和删除操作上比 `ArrayList` 效率更高，尤其是在中间位置插入和删除时。然而，由于链表不支持随机访问，遍历链表或者访问某个位置的元素时，效率比 `ArrayList` 低。

- **适用场景**：`LinkedList` 适合在不需要频繁随机访问的场景下使用，特别是需要高效插入和删除操作时。它还可以作为队列或栈使用，支持双端操作。

通过合理选择 `ArrayList` 或 `LinkedList`，可以显著提升程序的性能和内存使用效率。





# List接口：Stack

`List` 接口本身**并不**提供 `Stack` 容器，但 `Stack` 是 Java 早期 `List` 体系中的一种 **栈（LIFO - 后进先出）** 数据结构的实现。

---

### **1. `Stack<E>` 类简介**
- **`Stack<E>` 继承自 `Vector<E>`**，而 `Vector` 实现了 `List<E>` 接口。
- `Stack` 主要用于 **后进先出（LIFO）** 的数据存取。
- `Stack` 是 **同步（synchronized）** 的，不适合高并发环境（推荐用 `Deque` 代替）。
  
#### **`Stack` 继承关系**

```java
java.lang.Object
  ↳ java.util.AbstractCollection<E>
    ↳ java.util.AbstractList<E>
      ↳ java.util.Vector<E>
        ↳ java.util.Stack<E>
```

#### **`Stack<E>` 常用方法**

| 方法               | 作用                                  |
| ------------------ | ------------------------------------- |
| `push(E item)`     | 将元素压入栈顶                        |
| `pop()`            | 移除并返回栈顶元素                    |
| `peek()`           | 查看栈顶元素（不删除）                |
| `empty()`          | 判断栈是否为空                        |
| `search(Object o)` | 返回元素在栈中的**位置**（从 1 开始） |

---

### **2. `Stack<E>` 使用示例**

```java
import java.util.Stack;

public class StackExample {
    public static void main(String[] args) {
        Stack<Integer> stack = new Stack<>();
        
        stack.push(10);
        stack.push(20);
        stack.push(30);
        
        System.out.println(stack.peek()); // 30 （查看栈顶元素）
        System.out.println(stack.pop());  // 30 （弹出栈顶元素）
        System.out.println(stack.pop());  // 20
        System.out.println(stack.empty()); // false （栈非空）
        System.out.println(stack.search(10)); // 1（元素 10 在栈中的位置，从 1 开始）
    }
}
```

**输出**
```
30
30
20
false
1
```

---

### **3. `Stack<E>` 的缺点**

1. **继承自 `Vector<E>`，性能较低**
   - `Vector` 是 **同步（synchronized）** 的，`Stack` 也继承了这个特性，但在大多数情况下不需要。
   - `Stack` **效率较低**，在多线程场景下更推荐 `ConcurrentLinkedDeque` 或 `BlockingDeque`。

2. **推荐使用 `Deque` 代替**
   ```java
   Deque<Integer> stack = new ArrayDeque<>();
   stack.push(10);
   stack.push(20);
   System.out.println(stack.pop()); // 20
   ```
   `ArrayDeque` **性能更优**，因为它不需要额外的同步开销。

---

### **4. 结论**

✅ **适合的情况**：
- 在 **单线程** 应用中，需要使用 **栈（LIFO）** 结构。

❌ **不推荐的情况**：
- **多线程环境**（`Stack` 自带同步，但效率低）
- **大数据量栈操作**（建议用 `Deque` 代替）

👉 **最佳替代方案**：
- **单线程**：使用 `ArrayDeque<E>` 作为栈 (`Deque<E>` 结构)。
- **多线程**：使用 `ConcurrentLinkedDeque<E>`（无锁并发队列）。









# List接口进行排序

在 Java 中，可以使用 `Collections.sort()` 或 `List.sort()` 方法对 `ArrayList` 进行排序，具体方法如下：

---

### **方法 1：使用 `Collections.sort()`**
适用于 **基本数据类型包装类（如 Integer, String）** 或实现了 `Comparable` 接口的类。

```java
import java.util.*;

public class Main {
    public static void main(String[] args) {
        List<Integer> list = new ArrayList<>(Arrays.asList(5, 2, 8, 1, 3));

        Collections.sort(list); // 默认升序排序
        System.out.println(list); // 输出: [1, 2, 3, 5, 8]

        Collections.sort(list, Collections.reverseOrder()); // 降序排序
        System.out.println(list); // 输出: [8, 5, 3, 2, 1]
    }
}
```

---

### **方法 2：使用 `List.sort()`**
Java 8 引入的新方法，**推荐使用**，可以自定义排序规则。

```java
import java.util.*;

public class Main {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>(Arrays.asList("banana", "apple", "cherry"));

        list.sort(Comparator.naturalOrder()); // 默认升序
        System.out.println(list); // 输出: [apple, banana, cherry]

        list.sort(Comparator.reverseOrder()); // 降序
        System.out.println(list); // 输出: [cherry, banana, apple]
    }
}
```

---

### **方法 3：使用 `Comparator` 自定义排序**
如果 `ArrayList` 存储的是 **自定义对象**，可以使用 `Comparator` 进行排序。例如：

```java
import java.util.*;

class Person {
    String name;
    int age;

    Person(String name, int age) {
        this.name = name;
        this.age = age;
    }

    @Override
    public String toString() {
        return name + " (" + age + ")";
    }
}

public class Main {
    public static void main(String[] args) {
        List<Person> people = new ArrayList<>();
        people.add(new Person("Alice", 30));
        people.add(new Person("Bob", 25));
        people.add(new Person("Charlie", 35));

        // 按年龄升序排序
        people.sort(Comparator.comparingInt(p -> p.age));
        System.out.println(people); // 输出: [Bob (25), Alice (30), Charlie (35)]

        // 按姓名降序排序
        people.sort((p1, p2) -> p2.name.compareTo(p1.name));
        System.out.println(people); // 输出: [Charlie (35), Bob (25), Alice (30)]
    }
}
```

---

### **总结**
| 方法                                       | 适用情况                           | 备注                               |
| ------------------------------------------ | ---------------------------------- | ---------------------------------- |
| `Collections.sort(List<T>)`                | 基本类型包装类 & `Comparable` 对象 | 经典方法，默认升序                 |
| `Collections.sort(List<T>, Comparator<T>)` | 自定义排序                         | 需要传入 `Comparator`              |
| `List.sort(Comparator<T>)`                 | Java 8+ 推荐                       | 直接作用于 `List`                  |
| `Comparator.comparing()`                   | 对象排序                           | 可链式操作，例如 `.comparingInt()` |

如果 `ArrayList` 存储的是**基本类型的包装类**（如 `Integer`、`String`），直接用 `Collections.sort()` 或 `List.sort()` ；如果是**自定义对象**，用 `Comparator` 进行排序。



# -----------------------------------------------



# Collection 中的 Set 接口

## Set 接口

<img src="Java_集合/image-20240922154230135.png" alt="image-20240922154230135" style="zoom:50%;" />

 ### `Set` 接口详解

`Set` 是 Java 集合框架中的一个接口，位于 `java.util` 包中，继承自 `Collection` 接口。`Set` 用于存储**不重复**的元素，且元素的顺序可以是无序的或按照某种规则排序。`Set` 在数学上类似于集合的概念，表示一组独特的对象。`Set` 的常见实现类有 `HashSet`、`LinkedHashSet`、`TreeSet` 等。

### 1. `Set` 接口的特点

- **不允许重复元素**：`Set` 集合不允许存储重复的元素。如果试图将重复元素添加到 `Set` 中，添加操作将失败，且不会抛出异常。
  
- **无序或有序**：`Set` 中的元素通常没有明确的顺序（例如 `HashSet`），但某些 `Set` 实现类可以保证元素的顺序，如 `LinkedHashSet`（插入顺序）和 `TreeSet`（自然顺序或自定义排序顺序）。

- **允许 `null` 值**：部分 `Set` 实现类（如 `HashSet` 和 `LinkedHashSet`）允许存储 `null` 值，而 `TreeSet` 不允许 `null` 值。

### 2. `Set` 接口的常用实现类

#### 2.1 `HashSet`

- **`HashSet`** 是 `Set` 接口的常用实现类，基于**哈希表**实现，元素无序存储，依赖元素的 `hashCode()` 方法来确定元素的存储位置。

- **特点**：
  - 不保证元素的顺序。
  - 允许存储 `null` 值。
  - 插入、删除、查找元素的时间复杂度通常为 O(1)。

  ```java
  Set<String> hashSet = new HashSet<>();
  hashSet.add("Apple");
  hashSet.add("Banana");
  ```

#### 2.2 `LinkedHashSet`

- **`LinkedHashSet`** 是 `HashSet` 的子类，除了具有 `HashSet` 的所有特性外，它还通过**链表**维护了元素的插入顺序。

- **特点**：
  - 保留元素的插入顺序。
  - 允许存储 `null` 值。
  - 时间复杂度与 `HashSet` 类似，通常为 O(1)。

  ```java
  Set<String> linkedHashSet = new LinkedHashSet<>();
  linkedHashSet.add("Apple");
  linkedHashSet.add("Banana");
  ```

#### 2.3 `TreeSet`

- **`TreeSet`** 是基于**红黑树**（平衡二叉搜索树）实现的 `Set`，能够保证元素按**自然顺序**或**自定义比较器**排序。

- **特点**：
  - 元素按自然顺序排序（例如数字按大小，字符串按字典顺序）。
  - 不允许存储 `null` 值。
  - 插入、删除、查找操作的时间复杂度为 O(log n)。

  ```java
  Set<String> treeSet = new TreeSet<>();
  treeSet.add("Apple");
  treeSet.add("Banana");
  ```

### 3. `Set` 接口的常用方法

`Set` 接口继承了 `Collection` 接口的所有方法，因此它具有与 `Collection` 相同的基础操作方法。由于 `Set` 的特性，它在添加和查询元素时会进行重复性检查，并确保元素的唯一性。以下是一些常用的 `Set` 方法：

#### 3.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到 `Set` 中。如果集合中不包含此元素，则添加并返回 `true`；如果已存在相同元素，则不添加并返回 `false`。

  ```java
  set.add("Apple");
  ```

#### 3.2 删除元素

- **`boolean remove(Object o)`**：从 `Set` 中移除指定元素 `o`。如果该元素存在，移除并返回 `true`；否则返回 `false`。

  ```java
  set.remove("Banana");
  ```

#### 3.3 查询元素

- **`boolean contains(Object o)`**：判断 `Set` 中是否包含指定元素 `o`。

  ```java
  boolean containsApple = set.contains("Apple");
  ```

#### 3.4 获取大小和检查空集合

- **`int size()`**：返回 `Set` 中的元素数量。

  ```java
  int size = set.size();
  ```

- **`boolean isEmpty()`**：判断 `Set` 是否为空。

  ```java
  boolean isEmpty = set.isEmpty();
  ```

#### 3.5 清空集合

- **`void clear()`**：清空 `Set` 中的所有元素。

  ```java
  set.clear();
  ```

#### 3.6 遍历集合

- **`Iterator<E> iterator()`**：返回一个迭代器，遍历 `Set` 中的元素。

  ```java
  Iterator<String> iterator = set.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```

- **`forEach(Consumer<? super E> action)`**：对 `Set` 中的每个元素执行给定的操作。

  ```java
  set.forEach(System.out::println);
  ```

### 4. `Set` 的应用场景

`Set` 适用于需要确保元素唯一性的场景，并且可以根据具体的实现类选择是否需要保持元素顺序或自定义排序规则。

常见的应用场景包括：
- **去重功能**：当需要存储一组不重复的元素时，可以使用 `Set` 来自动处理重复元素的去除。例如，统计不重复的访客 IP 地址、去重的用户 ID 集合等。
  
- **集合运算**：`Set` 在数学上的集合运算场景中非常有用，适用于集合的**交集**、**并集**和**差集**操作。例如，可以使用 `retainAll()`、`addAll()` 和 `removeAll()` 方法来计算集合的交并差。

- **有序存储**：当需要按特定顺序存储集合元素时，`TreeSet` 可以提供有序存储，而 `LinkedHashSet` 可以确保插入顺序不变。

### 5. `Set` 示例代码

以下是一个使用 `Set` 的简单示例，展示了如何添加、删除和遍历元素：

```java
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.Set;
import java.util.TreeSet;

public class SetExample {
    public static void main(String[] args) {
        // 使用 HashSet
        Set<String> hashSet = new HashSet<>();
        hashSet.add("Apple");
        hashSet.add("Banana");
        hashSet.add("Orange");
        hashSet.add("Apple");  // 重复元素不会添加
        System.out.println("HashSet: " + hashSet);

        // 使用 LinkedHashSet
        Set<String> linkedHashSet = new LinkedHashSet<>();
        linkedHashSet.add("Apple");
        linkedHashSet.add("Banana");
        linkedHashSet.add("Orange");
        System.out.println("LinkedHashSet: " + linkedHashSet);

        // 使用 TreeSet
        Set<String> treeSet = new TreeSet<>();
        treeSet.add("Banana");
        treeSet.add("Apple");
        treeSet.add("Orange");
        System.out.println("TreeSet: " + treeSet);  // 元素按字典顺序排序
    }
}
```

#### 输出：
```
HashSet: [Banana, Apple, Orange]
LinkedHashSet: [Apple, Banana, Orange]
TreeSet: [Apple, Banana, Orange]
```

在上面的示例中：
- **`HashSet`** 输出的元素是无序的，因为 `HashSet` 不保证元素的顺序。
- **`LinkedHashSet`** 保留了元素的插入顺序。
- **`TreeSet`** 按照字典顺序对元素进行了排序。

### 6. `Set` 的性能分析

不同的 `Set` 实现类在性能上有所差异，选择合适的 `Set` 实现类可以提高程序的效率。

#### 6.1 `HashSet` 的性能

- **插入、删除、查找**：由于基于哈希表实现，`HashSet` 的插入、删除和查找操作的时间复杂度为 O(1)。
- **内存开销**：`HashSet` 需要为哈希表分配额外的内存空间，因此内存开销较大。
- **适用场景**：适合需要高效查找和去重的场景，且不关心元素顺序。

#### 6.2 `LinkedHashSet` 的性能

- **插入、删除、查找**：`LinkedHashSet` 的时间复杂度与 `HashSet` 相同，通常为 O(1)。
- **额外开销**：`LinkedHashSet` 通过链表维护插入顺序，因此相对于 `HashSet` 需要更多的内存开销。
- **适用场景**：适合在需要保持元素插入顺序的同时确保不重复的场景。

#### 6.3 `TreeSet` 的性能

- **插入、删除、查找**：`TreeSet` 基于红黑树实现，插入、删除和查找操作的时间复杂度为 O(log n)。
- **排序**：`TreeSet` 保证元素按照自然顺序或自定义排序器排序。
- **适用场景**：适合需要按顺序存储元素且保证不重复的场景。

### 7. 总结

- **`Set` 接口表示一组不重复的元素**，其主要特点是元素的唯一性，适合用于去重操作和集合运算。

- **常见实现类**：`HashSet` 是最常用的 `Set` 实现类，适合高效查找和插入操作；`LinkedHashSet` 保留了插入顺序；`TreeSet` 提供了有序存储。

- **适用场景**：`Set` 适合需要确保元素唯一性的场景，特别是集合操作、去重以及需要保证顺序或排序时，可以选择适当的 `Set` 实现类。

通过合理选择 `Set` 的实现类，可以有效提高集合操作的效率，并确保满足特定的业务需求。









# Set 接口：HashSet

1. HashSet实现了Set接口

2. HashSet实际上是HashMap,看下源码

   ```java
   public Hashset() {
   	map = new HashMap<>();
   }
   ```

3. 可以存放null值，但是只能有一个null

4. HashSet不保证元素是有序的,取决于hash后，再确定索引的结果。(即，不保证存放元素的顺序和取出顺序一致)

5. 不能有重复元素/对象，在前面Set 接口使用已经讲过。

### `HashSet` 详解

`HashSet` 是 Java 集合框架中常用的类，位于 `java.util` 包中，它实现了 `Set` 接口，并且基于**哈希表**（`HashMap`）实现。`HashSet` 是一个**无序**、**不允许重复**的集合类，提供了高效的插入、删除和查找操作，时间复杂度通常为 O(1)。由于其基于哈希表实现，因此对元素的存储顺序不作任何保证。

### 1. `HashSet` 的特点

- **不允许重复元素**：`HashSet` 只允许存储唯一的元素。它通过元素的 `hashCode()` 方法和 `equals()` 方法来判断元素是否重复。
  
- **无序性**：`HashSet` 中的元素是无序的，插入顺序不能保证。同样，元素遍历的顺序也不一定与插入顺序一致。

- **允许 `null` 值**：`HashSet` 允许存储一个 `null` 值，但只能有一个 `null` 值，因为 `null` 值在集合中也需要保证唯一性。

- **基于哈希表**：`HashSet` 是通过哈希表来存储元素的，因此其操作效率非常高，通常情况下，插入、删除、查找操作的时间复杂度为 O(1)。

### 2. `HashSet` 的底层实现

`HashSet` 底层是基于 `HashMap` 实现的，实际上，`HashSet` 使用了 `HashMap` 来存储所有元素，其中 `HashSet` 中的每个元素作为 `HashMap` 的键值存储，`HashMap` 的值则是一个固定的常量。

`HashSet` 的底层代码（部分）如下：

```java
public class HashSet<E> extends AbstractSet<E> implements Set<E>, Cloneable, java.io.Serializable {
    // 使用 HashMap 来存储元素
    private transient HashMap<E,Object> map;

    // 定义一个占位符作为 HashMap 的值
    private static final Object PRESENT = new Object();

    // 无参构造器，初始化 HashMap
    public HashSet() {
        map = new HashMap<>();
    }

    // 将元素添加到 HashSet 中，实际上是向 HashMap 中添加键
    public boolean add(E e) {
        return map.put(e, PRESENT) == null;
    }
}
```

如上所示，`HashSet` 的元素存储在 `HashMap` 的键（`key`）中，`HashMap` 的值（`value`）则是一个固定的常量 `PRESENT`。这样，通过 `HashMap` 的键值特性，`HashSet` 实现了不重复元素的存储。

### 3. `HashSet` 的构造方法

- **`HashSet()`**：创建一个默认容量（16）和负载因子（0.75）的空 `HashSet`。

  ```java
  HashSet<String> hashSet = new HashSet<>();
  ```

- **`HashSet(Collection<? extends E> c)`**：用指定的集合创建 `HashSet`，并将集合中的所有元素添加到 `HashSet` 中。

  ```java
  List<String> list = Arrays.asList("Apple", "Banana", "Orange");
  HashSet<String> hashSet = new HashSet<>(list);
  ```

- **`HashSet(int initialCapacity)`**：创建具有指定初始容量的 `HashSet`。

  ```java
  HashSet<String> hashSet = new HashSet<>(50);  // 初始容量为 50
  ```

- **`HashSet(int initialCapacity, float loadFactor)`**：创建具有指定初始容量和负载因子的 `HashSet`。

  ```java
  HashSet<String> hashSet = new HashSet<>(50, 0.75f);
  ```

### 4. `HashSet` 的常用方法

`HashSet` 继承了 `Set` 接口的所有方法，以下是常用的一些方法：

#### 4.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到 `HashSet` 中。如果元素不存在，添加成功返回 `true`；如果元素已经存在，返回 `false`。

  ```java
  hashSet.add("Apple");
  ```

#### 4.2 删除元素

- **`boolean remove(Object o)`**：从 `HashSet` 中移除指定元素 `o`。如果存在该元素，移除成功返回 `true`；否则返回 `false`。

  ```java
  hashSet.remove("Banana");
  ```

#### 4.3 查询元素

- **`boolean contains(Object o)`**：检查 `HashSet` 中是否包含指定的元素 `o`，返回 `true` 表示包含。

  ```java
  boolean containsApple = hashSet.contains("Apple");
  ```

#### 4.4 获取大小和检查空集合

- **`int size()`**：返回 `HashSet` 中的元素数量。

  ```java
  int size = hashSet.size();
  ```

- **`boolean isEmpty()`**：判断 `HashSet` 是否为空。

  ```java
  boolean isEmpty = hashSet.isEmpty();
  ```

#### 4.5 清空集合

- **`void clear()`**：清空 `HashSet` 中的所有元素。

  ```java
  hashSet.clear();
  ```

#### 4.6 遍历集合

- **`Iterator<E> iterator()`**：返回一个迭代器，遍历 `HashSet` 中的元素。

  ```java
  Iterator<String> iterator = hashSet.iterator();
  while (iterator.hasNext()) {
      System.out.println(iterator.next());
  }
  ```

- **`forEach(Consumer<? super E> action)`**：对 `HashSet` 中的每个元素执行给定的操作。

  ```java
  hashSet.forEach(System.out::println);
  ```

### 5. `HashSet` 的应用场景

由于 `HashSet` 的元素不允许重复，并且通过哈希表实现高效的查找、插入和删除操作，因此适合以下场景：

- **去重功能**：`HashSet` 是一个非常好的工具，用于从数据集中去除重复元素。例如，统计一组数据中的唯一元素、收集不重复的用户名等。

- **快速查找**：如果需要对一组元素进行快速查找，`HashSet` 提供了接近 O(1) 的查找效率。例如，检查某个元素是否存在于集合中。

- **无序存储**：如果不关心元素的顺序，可以使用 `HashSet` 进行存储。

### 6. `HashSet` 示例代码

以下是一个使用 `HashSet` 的简单示例，展示了如何添加、删除和遍历元素。

```java
import java.util.HashSet;
import java.util.Iterator;

public class HashSetExample {
    public static void main(String[] args) {
        // 创建一个 HashSet
        HashSet<String> hashSet = new HashSet<>();
        
        // 添加元素
        hashSet.add("Apple");
        hashSet.add("Banana");
        hashSet.add("Orange");
        hashSet.add("Apple");  // 重复元素不会被添加
        System.out.println("HashSet: " + hashSet);

        // 查询元素
        boolean containsApple = hashSet.contains("Apple");
        System.out.println("HashSet 是否包含 Apple: " + containsApple);

        // 删除元素
        hashSet.remove("Banana");
        System.out.println("删除 Banana 后的 HashSet: " + hashSet);

        // 遍历 HashSet
        for (String item : hashSet) {
            System.out.println("遍历元素: " + item);
        }
    }
}
```

#### 输出：
```
HashSet: [Banana, Apple, Orange]
HashSet 是否包含 Apple: true
删除 Banana 后的 HashSet: [Apple, Orange]
遍历元素: Apple
遍历元素: Orange
```

在这个示例中，我们展示了如何使用 `HashSet` 添加、删除、查询和遍历元素。特别要注意，重复的元素不会被添加到 `HashSet` 中。

### 7. `HashSet` 的性能分析

#### 7.1 时间复杂度

`HashSet` 的主要操作时间复杂度为：

- **插入**：O(1)，基于哈希表的实现，插入时需要计算元素的哈希值，并找到对应的存储位置。
- **删除**：O(1)，删除时同样需要通过哈希值找到元素的位置。
- **查找**：O(1)，通过元素的哈希值进行查找，效率很高。

#### 7.2 内存开销

由于 `HashSet` 基于哈希表实现，因此需要分配额外的内存空间来维护哈希表结构。`HashSet` 会随着元素的增加动态扩容，以保持较低的冲突率，因此占用的内存可能较多。

#### 7.3 扩容机制

`HashSet` 的底层是 `HashMap`，默认初始容量为 16，默认负载因子为 0.75。当 `HashSet` 中的元素数量超过负载因子与容量的乘积时，它会进行扩容，将容量扩大为原来的两倍，并重新计算哈希值分配元素的位置。扩容会降低性能，因此在创建 `HashSet` 时可以根据预期元素数量指定初始容量，以减少扩容操作的频率。

### 8. `HashSet` 与其他集合类的对比

#### 8.1 与 `ArrayList` 对比

| 特性               | `HashSet`  | `ArrayList`                        |
| ------------------ | ---------- | ---------------------------------- |
| **存储结构**       | 基于哈希表 | 基于动态数组                       |
| **允许重复元素**   | 否         | 是                                 |
| **元素顺序**       | 无序       | 按插入顺序                         |
| **查找时间复杂度** | O(1)       | O(n)                               |
| **插入时间复杂度** | O(1)       | O(1)（末尾插入），O(n)（中间插入） |

#### 8.2 与 `TreeSet` 对比

| 特性               | `HashSet`              | `TreeSet`                      |
| ------------------ | ---------------------- | ------------------------------ |
| **存储结构**       | 基于哈希表             | 基于红黑树                     |
| **元素顺序**       | 无序                   | 元素按自然顺序或自定义顺序排序 |
| **查找时间复杂度** | O(1)                   | O(log n)                       |
| **允许存储 null**  | 允许存储一个 `null` 值 | 不允许存储 `null` 值           |
| **适用场景**       | 快速查找和去重         | 保持元素有序的场景             |

#### 8.3 与 `LinkedHashSet` 对比

| 特性               | `HashSet`              | `LinkedHashSet`        |
| ------------------ | ---------------------- | ---------------------- |
| **存储结构**       | 基于哈希表             | 基于哈希表和链表       |
| **元素顺序**       | 无序                   | 按插入顺序存储元素     |
| **查找时间复杂度** | O(1)                   | O(1)                   |
| **允许存储 null**  | 允许存储一个 `null` 值 | 允许存储一个 `null` 值 |

### 9. 总结

- **`HashSet` 是一个基于哈希表实现的集合类**，用于存储不重复的元素。它的主要特点是无序存储和高效的插入、删除和查找操作。

- **性能特点**：`HashSet` 通过哈希表实现，能够提供 O(1) 的插入、删除和查找效率，适合在需要高效查找和去重的场景下使用。

- **适用场景**：`HashSet` 适合需要去重、不关心元素顺序以及需要快速查找的场景。例如，统计不重复的用户ID、处理唯一性要求的数据等。

- **与其他集合类的对比**：在有序性、是否允许重复元素以及性能方面，`HashSet` 与 `ArrayList`、`TreeSet` 和 `LinkedHashSet` 各有优缺点。选择集合类时需要根据具体的业务需求进行权衡。

`HashSet` 是 Java 集合框架中最常用的去重工具之一，在确保元素唯一性、提高查找性能的同时，提供了简洁且高效的 API，使其在各种场景下得以广泛应用。





### 10.例外，为什么不能加入俩个相同的对象

```java
    set.add(new Dog("tom"));//OK 不同的对象
    set.add(new Dog("tom"));//Ok
    
    HashSet set = new HashSet();
    set.add(new String("abc"));//ok
    set.add(new String("abc"));//加入不了
    System.out.println("set=" + set);
```

在你的代码中，`Dog` 类的两个对象都能成功添加到 `HashSet` 中，原因与 `Dog` 类的 `hashCode()` 和 `equals()` 方法有关。我们详细分析一下：

```java
HashSet set = new HashSet();
set.add(new Dog("tom"));// OK
set.add(new Dog("tom"));// OK
```

#### 为什么两个 `Dog("tom")` 对象都能被添加到 `HashSet` 中？

- 默认情况下，**Java 中的每个类都继承了 `Object` 类**，而 `Object` 类提供了默认的 `hashCode()` 和 `equals()` 方法。
  
- `Object` 的默认实现是：
  - `hashCode()` 方法基于对象的内存地址来生成哈希码，所以每个对象实例的哈希码通常不同。
  - `equals()` 方法比较的是两个对象的引用，也就是说，默认情况下，只有当两个引用指向同一个对象实例时，`equals()` 才会返回 `true`。

#### 应用到你的代码：

1. 当你执行 `set.add(new Dog("tom"))` 时：
   - `HashSet` 会调用 `Dog("tom")` 对象的 `hashCode()` 和 `equals()` 方法。
   - 因为你没有在 `Dog` 类中重写 `hashCode()` 和 `equals()` 方法，所以它会使用 `Object` 类的默认实现，即基于内存地址生成的 `hashCode()`。
   - 由于这是第一个 `Dog` 对象，它会被添加到 `HashSet` 中。

2. 当你执行第二个 `set.add(new Dog("tom"))` 时：
   - 再次调用 `Dog("tom")` 对象的 `hashCode()` 和 `equals()` 方法。因为这是一个新的对象实例，默认的 `hashCode()` 基于内存地址，所以第二个对象的哈希码与第一个对象不同。
   - `equals()` 方法也会返回 `false`，因为它们是两个不同的对象。
   - 因此，`HashSet` 会认为这是一个不同的对象，并将其添加到集合中。

#### 如何防止重复添加相同内容的 `Dog` 对象？
如果你希望基于 `Dog` 对象的属性（例如 `name`）来避免重复添加相同内容的对象，那么你需要在 `Dog` 类中**重写 `hashCode()` 和 `equals()`** 方法，使得两个 `Dog("tom")` 对象被认为是相等的。

#### 示例：重写 `hashCode()` 和 `equals()` 方法

```java
class Dog {
    String name;

    public Dog(String name) {
        this.name = name;
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Dog dog = (Dog) obj;
        return name != null ? name.equals(dog.name) : dog.name == null;
    }

    @Override
    public int hashCode() {
        return name != null ? name.hashCode() : 0;
    }
}
```

在这个实现中，`equals()` 方法检查 `name` 是否相同，而 `hashCode()` 方法返回 `name` 的哈希码。这样，两个 `Dog("tom")` 对象就会被认为是相等的，不能重复添加到 `HashSet` 中。

在 `HashSet` 中，元素的存储是基于**哈希表**的，因此元素不能重复。`HashSet` 使用 `hashCode()` 和 `equals()` 方法来确定元素的唯一性。

在你的代码中：

```java
HashSet set = new HashSet();
set.add(new String("abc"));//ok
set.add(new String("abc"));//加入不了
System.out.println("set=" + set);
```

1. 第一行 `set.add(new String("abc"))` 成功地将一个新的 `String("abc")` 对象加入到 `HashSet` 中。`HashSet` 会基于该字符串对象的 `hashCode()` 和 `equals()` 方法来检查它是否是唯一的。
   
2. 第二行 `set.add(new String("abc"))` 尝试再次加入另一个 `String("abc")` 对象。尽管这个对象是一个新的 `String` 实例，但其内容相同，并且 `String` 类已经重写了 `hashCode()` 和 `equals()` 方法。对于字符串 `"abc"` 来说，无论是哪个实例，只要内容相同，它们的 `hashCode()` 相同，并且 `equals()` 方法也会返回 `true`。

由于 `HashSet` 判断元素是否相同是通过 `hashCode()` 和 `equals()` 的结果来判断的，而第二个 `String("abc")` 的 `hashCode()` 和第一个一样，并且 `equals()` 方法也返回 `true`，因此 `HashSet` 会认为它已经存在，无法再添加。

所以，第二个 `String("abc")` 无法被加入 `HashSet`，因为 `HashSet` 不允许相同的元素。

**总结**：`HashSet` 不允许存储重复的元素，两个 `String("abc")` 对象被认为是相同的，因为它们的 `hashCode()` 和 `equals()` 结果一致。













# Set 接口：LinkedHashSet

![image-20240924095827643](Java_集合/image-20240924095827643.png)

- ### `LinkedHashSet` 详解

  `LinkedHashSet` 是 Java 集合框架中的一个类，位于 `java.util` 包中。它继承自 `HashSet`，并且实现了 `Set` 接口。与 `HashSet` 相比，`LinkedHashSet` 不仅保持了 `HashSet` 的所有特性，还通过一个**双向链表**维护了元素的插入顺序。因此，`LinkedHashSet` 是一个既保证元素唯一性，又保留插入顺序的集合类。

  ### 1. `LinkedHashSet` 的特点

  - **不允许重复元素**：`LinkedHashSet` 和 `HashSet` 一样，不允许存储重复的元素，基于元素的 `hashCode()` 和 `equals()` 方法来检查元素是否重复。

  - **保持插入顺序**：`LinkedHashSet` 与 `HashSet` 的主要区别在于，`LinkedHashSet` 通过链表维护了元素的插入顺序。遍历 `LinkedHashSet` 时，元素会按照其插入顺序返回。

  - **允许 `null` 值**：`LinkedHashSet` 允许存储一个 `null` 值，但不能存储多个 `null` 值，因为 `null` 也被视为唯一的元素。

  - **基于哈希表和双向链表实现**：`LinkedHashSet` 底层使用了**哈希表**来保证元素的唯一性，并使用**双向链表**来维护插入顺序。由于哈希表的存在，`LinkedHashSet` 的插入、删除和查找操作的时间复杂度通常为 O(1)。

  ### 2. `LinkedHashSet` 的底层实现

  `LinkedHashSet` 继承自 `HashSet`，因此它的底层数据结构仍然基于哈希表，但不同的是，`LinkedHashSet` 在哈希表的基础上增加了一个**双向链表**。这个双向链表用于记录每个元素的插入顺序，从而保证元素在遍历时按照插入的顺序返回。

  #### 2.1 `LinkedHashSet` 的内部结构

  `LinkedHashSet` 通过 `HashMap` 来实现，但使用了 `LinkedHashMap` 来替代普通的 `HashMap`，因此能够在维护哈希表的同时保证插入顺序。每个元素不仅存储在 `HashMap` 中，还存储在一个链表中。

  `LinkedHashSet` 的底层代码片段如下：

  ```java
  public class LinkedHashSet<E> extends HashSet<E> implements Set<E>, Cloneable, java.io.Serializable {
      // 使用 LinkedHashMap 来存储元素，保证插入顺序
      public LinkedHashSet() {
          super(new LinkedHashMap<>());
      }
  }
  ```

  `LinkedHashSet` 通过 `LinkedHashMap` 来存储元素，其中每个元素的插入顺序都由 `LinkedHashMap` 维护。因此，`LinkedHashSet` 的遍历顺序与元素的插入顺序一致。

  ### 3. `LinkedHashSet` 的构造方法

  - **`LinkedHashSet()`**：创建一个具有默认初始容量（16）和默认加载因子（0.75）的空 `LinkedHashSet`。

    ```java
    LinkedHashSet<String> linkedHashSet = new LinkedHashSet<>();
    ```

  - **`LinkedHashSet(Collection<? extends E> c)`**：使用指定集合 `c` 创建 `LinkedHashSet`，将集合中的所有元素添加到新创建的 `LinkedHashSet` 中。

    ```java
    List<String> list = Arrays.asList("Apple", "Banana", "Orange");
    LinkedHashSet<String> linkedHashSet = new LinkedHashSet<>(list);
    ```

  - **`LinkedHashSet(int initialCapacity)`**：创建具有指定初始容量的 `LinkedHashSet`。

    ```java
    LinkedHashSet<String> linkedHashSet = new LinkedHashSet<>(50);
    ```

  - **`LinkedHashSet(int initialCapacity, float loadFactor)`**：创建具有指定初始容量和负载因子的 `LinkedHashSet`。

    ```java
    LinkedHashSet<String> linkedHashSet = new LinkedHashSet<>(50, 0.75f);
    ```

  ### 4. `LinkedHashSet` 的常用方法

  `LinkedHashSet` 继承了 `Set` 接口的所有方法，以下是常用的一些方法：

  #### 4.1 添加元素

  - **`boolean add(E e)`**：将元素 `e` 添加到 `LinkedHashSet` 中。如果元素已经存在，则不进行添加操作并返回 `false`；如果元素不存在，则添加并返回 `true`。

    ```java
    linkedHashSet.add("Apple");
    ```

  #### 4.2 删除元素

  - **`boolean remove(Object o)`**：从 `LinkedHashSet` 中移除指定的元素 `o`。如果移除成功返回 `true`，否则返回 `false`。

    ```java
    linkedHashSet.remove("Banana");
    ```

  #### 4.3 查询元素

  - **`boolean contains(Object o)`**：检查 `LinkedHashSet` 中是否包含指定的元素 `o`，如果包含返回 `true`，否则返回 `false`。

    ```java
    boolean containsApple = linkedHashSet.contains("Apple");
    ```

  #### 4.4 获取大小和检查空集合

  - **`int size()`**：返回 `LinkedHashSet` 中的元素数量。

    ```java
    int size = linkedHashSet.size();
    ```

  - **`boolean isEmpty()`**：判断 `LinkedHashSet` 是否为空。

    ```java
    boolean isEmpty = linkedHashSet.isEmpty();
    ```

  #### 4.5 清空集合

  - **`void clear()`**：清空 `LinkedHashSet` 中的所有元素。

    ```java
    linkedHashSet.clear();
    ```

  #### 4.6 遍历集合

  - **`Iterator<E> iterator()`**：返回一个迭代器，用于遍历 `LinkedHashSet` 中的元素，遍历顺序与插入顺序一致。

    ```java
    Iterator<String> iterator = linkedHashSet.iterator();
    while (iterator.hasNext()) {
        System.out.println(iterator.next());
    }
    ```

  - **`forEach(Consumer<? super E> action)`**：对 `LinkedHashSet` 中的每个元素执行给定的操作。

    ```java
    linkedHashSet.forEach(System.out::println);
    ```

  ### 5. `LinkedHashSet` 的应用场景

  由于 `LinkedHashSet` 保证了插入顺序和唯一性，它适用于以下场景：

  - **去重且保留顺序**：如果需要去除重复元素，同时需要保留元素的插入顺序，那么 `LinkedHashSet` 是一个理想的选择。例如，统计一组数据中的唯一元素并保持顺序。

  - **快速查找且有序存储**：在需要高效查找某个元素的同时，保持元素的插入顺序。与 `HashSet` 类似，`LinkedHashSet` 具有 O(1) 的查找效率。

  - **缓存实现**：`LinkedHashSet` 可以用于实现某些简单的缓存机制，其中插入顺序很重要，例如可以使用 `LinkedHashSet` 来实现 LRU（最近最少使用）缓存。

  ### 6. `LinkedHashSet` 示例代码

  以下是一个使用 `LinkedHashSet` 的简单示例，展示了如何添加、删除和遍历元素，并保持插入顺序。

  ```java
  import java.util.LinkedHashSet;
  import java.util.Iterator;
  
  public class LinkedHashSetExample {
      public static void main(String[] args) {
          // 创建一个 LinkedHashSet
          LinkedHashSet<String> linkedHashSet = new LinkedHashSet<>();
          
          // 添加元素
          linkedHashSet.add("Apple");
          linkedHashSet.add("Banana");
          linkedHashSet.add("Orange");
          linkedHashSet.add("Apple");  // 重复元素不会被添加
          System.out.println("LinkedHashSet: " + linkedHashSet);
  
          // 查询元素
          boolean containsApple = linkedHashSet.contains("Apple");
          System.out.println("LinkedHashSet 是否包含 Apple: " + containsApple);
  
          // 删除元素
          linkedHashSet.remove("Banana");
          System.out.println("删除 Banana 后的 LinkedHashSet: " + linkedHashSet);
  
          // 遍历 LinkedHashSet
          for (String item : linkedHashSet) {
              System.out.println("遍历元素: " + item);
          }
      }
  }
  ```

  #### 输出：
  ```
  LinkedHashSet: [Apple, Banana, Orange]
  LinkedHashSet 是否包含 Apple: true
  删除 Banana 后的 LinkedHashSet: [Apple, Orange]
  遍历元素: Apple
  遍历元素: Orange
  ```

  在这个示例中，我们展示了 `LinkedHashSet` 如何保持插入顺序，并确保元素唯一。注意，重复的元素（如第二次添加的 "Apple"）不会被加入到集合中。

  ### 7. `LinkedHashSet` 的性能分析

  #### 7.1 时间复杂度

  - **插入**：O(1)，因为 `LinkedHashSet` 使用哈希表来存储元素，并且链表维护顺序。
  - **删除**：O(1)，删除操作同样依赖哈希表的高效查找。
  - **查找**：O(1)，通过哈希表进行查找，效率非常高。

  #### 7.2 内存开销

  由于 `LinkedHashSet` 需要同时维护哈希表和链表结构，因此它比 `HashSet` 占用更多的内存资源。链表用于维护插入顺序，因此每个节点都需要存储前后节点的引用。

  #### 7.3 扩容机制

  `LinkedHashSet` 的底层是基于 `LinkedHashMap` 实现的，因此它的扩容机制与 `HashMap` 类似。默认情况下，初始容量为 16，负载因子为 0.75。当元素数量超过负载因子的限制时，`LinkedHashSet` 会进行扩容，容量增加为原来的两倍，并重新计算哈希值分配元素的位置。

  ### 8. `LinkedHashSet` 与其他集合类的对比

  #### 8.1 与 `HashSet` 对比

  | 特性               | `LinkedHashSet`      | `HashSet`  |
  | ------------------ | -------------------- | ---------- |
  | **存储结构**       | 基于哈希表和双向链表 | 基于哈希表 |
  | **元素顺序**       | 保持插入顺序         | 无序存储   |
  | **查找时间复杂度** | O(1)                 | O(1)       |
  | **内存开销**       | 较高，维护链表结构   | 较低       |

  #### 8.2 与 `TreeSet` 对比

  | 特性               | `LinkedHashSet`        | `TreeSet`                  |
  | ------------------ | ---------------------- | -------------------------- |
  | **存储结构**       | 基于哈希表和双向链表   | 基于红黑树                 |
  | **元素顺序**       | 按照插入顺序存储       | 按自然顺序或自定义顺序排序 |
  | **查找时间复杂度** | O(1)                   | O(log n)                   |
  | **内存开销**       | 较高，维护链表和哈希表 | 较高，维护树结构           |
  | **适用场景**       | 去重且保持插入顺序     | 保持元素按顺序排列且不重复 |

  ### 9. 总结

  - **`LinkedHashSet` 是一个基于哈希表和双向链表的集合类**，它在保证元素唯一性的同时，还能保持元素的插入顺序。`LinkedHashSet` 是 `HashSet` 的一个改进版本，适用于需要去重且需要保持插入顺序的场景。

  - **性能特点**：`LinkedHashSet` 具有与 `HashSet` 类似的高效查找、插入和删除操作（时间复杂度为 O(1)），但由于维护了链表结构，内存开销相对较大。

  - **适用场景**：`LinkedHashSet` 适用于需要同时保证唯一性和插入顺序的场景。例如，用于有序存储唯一用户访问记录、确保顺序的去重操作等。

  - **与其他集合类的对比**：相比 `HashSet`，`LinkedHashSet` 增加了插入顺序的维护；相比 `TreeSet`，它的查找效率更高，但不支持自定义顺序。

  通过合理选择 `LinkedHashSet`，可以确保在去重操作中维持元素的插入顺序，同时还能享受高效的查找和删除性能。





# Set 接口：TreeSet

### `TreeSet` 详解

`TreeSet` 是 Java 集合框架中的一个类，位于 `java.util` 包中。它实现了 `NavigableSet` 接口，继承自 `AbstractSet`，并且基于**红黑树（Red-Black Tree）**的数据结构实现。因此，`TreeSet` 是一个**有序**的集合，能够保证元素按**自然顺序**或**自定义比较器顺序**排序，并且不允许存储重复的元素。

### 1. `TreeSet` 的特点

- **有序性**：`TreeSet` 中的元素按照自然顺序（如数字大小、字母顺序）或自定义的比较器顺序进行排序。即遍历 `TreeSet` 时，元素总是按顺序返回。

- **不允许重复元素**：与其他 `Set` 实现类相同，`TreeSet` 不允许存储重复的元素。

- **基于红黑树实现**：`TreeSet` 使用红黑树（一种自平衡的二叉搜索树）来存储元素，确保元素按顺序排列，并保证插入、删除、查找等操作的时间复杂度为 O(log n)。

- **不允许 `null` 元素**：`TreeSet` 不允许存储 `null` 元素，因为红黑树需要通过比较操作来确定元素的顺序，而 `null` 无法与其他元素比较。

### 2. `TreeSet` 的底层实现

`TreeSet` 的底层实现基于**`TreeMap`**。它使用 `TreeMap` 来存储元素，其中 `TreeMap` 的键（key）对应 `TreeSet` 中的元素，而值（value）在 `TreeSet` 中不起作用，只是用作占位符。

#### `TreeSet` 的内部结构：

```java
public class TreeSet<E> extends AbstractSet<E> implements NavigableSet<E>, Cloneable, java.io.Serializable {
    private transient NavigableMap<E,Object> m;  // 基于 TreeMap 实现
    private static final Object PRESENT = new Object();  // 占位符，用于 TreeMap 的值

    // 默认构造器，使用 TreeMap 实现
    public TreeSet() {
        this(new TreeMap<E,Object>());
    }

    public TreeSet(Comparator<? super E> comparator) {
        this(new TreeMap<>(comparator));
    }
}
```

### 3. `TreeSet` 的主要特性

#### 3.1 元素排序

`TreeSet` 中的元素可以按照两种方式排序：

- **自然顺序**：即元素本身的自然顺序（例如，数字按大小排列，字符串按字典顺序排列），要求元素实现 `Comparable` 接口。

  ```java
  TreeSet<Integer> set = new TreeSet<>();
  set.add(3);
  set.add(1);
  set.add(2);
  System.out.println(set);  // 输出 [1, 2, 3]
  ```

- **自定义顺序**：通过传入自定义的 `Comparator` 对象，允许开发者按照自定义的顺序对元素进行排序。

  ```java
  TreeSet<String> set = new TreeSet<>((a, b) -> b.compareTo(a));  // 逆序排列
  set.add("Apple");
  set.add("Banana");
  set.add("Orange");
  System.out.println(set);  // 输出 [Orange, Banana, Apple]
  ```

#### 3.2 不允许 `null`

`TreeSet` 不允许存储 `null` 元素，因为它需要对元素进行排序，而 `null` 无法进行比较操作。如果试图向 `TreeSet` 中添加 `null`，会抛出 `NullPointerException`。

#### 3.3 基于红黑树的性能

- **插入、删除、查找**：由于红黑树是自平衡的二叉搜索树，这些操作的时间复杂度为 O(log n)，即使在最坏情况下，`TreeSet` 的性能也相对稳定。
  
### 4. `TreeSet` 的构造方法

- **`TreeSet()`**：创建一个空的 `TreeSet`，元素将按自然顺序排序。

  ```java
  TreeSet<Integer> set = new TreeSet<>();
  ```

- **`TreeSet(Comparator<? super E> comparator)`**：创建一个空的 `TreeSet`，元素将按指定的比较器排序。

  ```java
  TreeSet<String> set = new TreeSet<>((a, b) -> b.compareTo(a));  // 逆序排列
  ```

- **`TreeSet(Collection<? extends E> c)`**：根据指定集合 `c` 创建 `TreeSet`，并将集合中的所有元素添加到 `TreeSet` 中。

  ```java
  List<Integer> list = Arrays.asList(3, 1, 2);
  TreeSet<Integer> set = new TreeSet<>(list);
  ```

- **`TreeSet(SortedSet<E> s)`**：创建一个包含指定 `SortedSet` 的所有元素的 `TreeSet`，并将这些元素按照 `SortedSet` 的顺序排列。

  ```java
  TreeSet<Integer> sortedSet = new TreeSet<>(Arrays.asList(1, 2, 3));
  TreeSet<Integer> set = new TreeSet<>(sortedSet);
  ```

### 5. `TreeSet` 的常用方法

#### 5.1 添加元素

- **`boolean add(E e)`**：将元素 `e` 添加到 `TreeSet` 中。如果元素已存在，添加失败并返回 `false`。

  ```java
  set.add(1);
  ```

#### 5.2 删除元素

- **`boolean remove(Object o)`**：从 `TreeSet` 中删除指定元素 `o`。如果删除成功，返回 `true`；否则返回 `false`。

  ```java
  set.remove(2);
  ```

#### 5.3 查询元素

- **`boolean contains(Object o)`**：检查 `TreeSet` 中是否包含指定元素 `o`。

  ```java
  boolean hasElement = set.contains(1);
  ```

#### 5.4 获取大小和检查空集合

- **`int size()`**：返回 `TreeSet` 中的元素数量。

  ```java
  int size = set.size();
  ```

- **`boolean isEmpty()`**：检查 `TreeSet` 是否为空。

  ```java
  boolean empty = set.isEmpty();
  ```

#### 5.5 遍历 `TreeSet`

- **`Iterator<E> iterator()`**：返回一个按升序排列的迭代器。

  ```java
  for (Integer num : set) {
      System.out.println(num);
  }
  ```

#### 5.6 取元素范围操作

`TreeSet` 提供了一些操作用于获取特定范围内的元素：

- **`E first()`**：返回集合中的第一个（最小）元素。

  ```java
  Integer firstElement = set.first();
  ```

- **`E last()`**：返回集合中的最后一个（最大）元素。

  ```java
  Integer lastElement = set.last();
  ```

- **`SortedSet<E> subSet(E fromElement, E toElement)`**：返回一个子集，包含从 `fromElement`（包含）到 `toElement`（不包含）的所有元素。

  ```java
  SortedSet<Integer> subset = set.subSet(1, 3);
  ```

- **`SortedSet<E> headSet(E toElement)`**：返回一个子集，包含小于 `toElement` 的所有元素。

  ```java
  SortedSet<Integer> headSet = set.headSet(3);
  ```

- **`SortedSet<E> tailSet(E fromElement)`**：返回一个子集，包含大于或等于 `fromElement` 的所有元素。

  ```java
  SortedSet<Integer> tailSet = set.tailSet(2);
  ```

### 6. `TreeSet` 的性能分析

#### 6.1 时间复杂度

由于 `TreeSet` 基于红黑树实现，其插入、删除、查找等操作的时间复杂度均为 O(log n)。与 `HashSet` 相比，`TreeSet` 的操作速度稍慢，但它提供了有序性，并支持范围操作。

| 操作     | 时间复杂度 |
| -------- | ---------- |
| **插入** | O(log n)   |
| **删除** | O(log n)   |
| **查找** | O(log n)   |
| **迭代** | O(n)       |

#### 6.2 内存开销

`TreeSet` 的内存开销比 `HashSet` 略高，因为它需要维护红黑树的数据结构，存储额外的平衡信息（如父节点、左右子节点等）。

### 7. `TreeSet` 与其他集合类的对比

| 特性                    | `TreeSet`              | `HashSet`       | `LinkedHashSet` |
| ----------------------- | ---------------------- | --------------- | --------------- |
| **底层数据结构**        | 红黑树                 | 哈希表          | 哈希表 + 链表   |
| **元素顺序**            | 按自然顺序或自定义顺序 | 无序            | 插入顺序        |
| **是否允许 `null`**     | 否                     | 允许一个 `null` | 允许一个 `null` |
| **查找时间复杂度**      | O(log n)               | O(1)            | O(1)            |
| **插入/删除时间复杂度** | O(log n)               | O(1)            | O(1)            |

- **`TreeSet`**：适合需要有序集合的场景，时间复杂度为 O(log n)，不允许 `null` 元素。
- **`HashSet`**：适合快速查找的场景，时间复杂度为 O(1)，不保证顺序。
- **`LinkedHashSet`**：适合在需要保持插入顺序的同时进行去重操作，时间复杂度为 O(1)。

### 8. `TreeSet` 示例代码

以下是一个简单的 `TreeSet` 示例，展示了如何添加、删除和遍历元素。

```java
import java.util.TreeSet;

public class TreeSetExample {
    public static void main(String[] args) {
        // 创建一个 TreeSet
        TreeSet<Integer> set = new TreeSet<>();
        
        // 添加元素
        set.add(5);
        set.add(1);
        set.add(3);
        set.add(2);
        set.add(4);
        
        // 遍历元素（按升序）
        System.out.println("TreeSet: " + set);
        
        // 获取第一个和最后一个元素
        System.out.println("First: " + set.first());
        System.out.println("Last: " + set.last());
        
        // 获取子集
        System.out.println("SubSet (2 to 4): " + set.subSet(2, 4));
    }
}
```

#### 输出：
```
TreeSet: [1, 2, 3, 4, 5]
First: 1
Last: 5
SubSet (2 to 4): [2, 3]
```

### 9. 总结

- **`TreeSet` 是一个基于红黑树实现的有序集合类**，它可以确保元素按自然顺序或自定义顺序排序，并且不允许重复元素。
  
- **优缺点**：
  - 优点：`TreeSet` 提供了有序性，并支持范围操作，适合用于需要对集合进行排序和范围查询的场景。
  - 缺点：与 `HashSet` 相比，`TreeSet` 的插入和查找效率较低（O(log n)），且不允许存储 `null` 元素。

- **适用场景**：`TreeSet` 适合用于需要存储有序数据、进行排序和范围查询的场景，如排名、时间序列数据等。

`TreeSet` 在有序性和性能之间取得了良好的平衡，适合处理需要按顺序存储的场景，特别是在需要高效查找和有序输出时。





# -----------------------------------------------



# Collection 中的 Queue 接口

在Java中，`Queue`接口是集合框架的一部分，主要用于表示一个队列数据结构。`Queue`遵循先进先出（FIFO, First-In-First-Out）的原则，即最先插入的元素最先被移除。以下是对`Queue`接口的详细介绍，包括其主要特点、常用实现类、基本操作、应用场景等。

### 1. `Queue`接口概述
- **定义**：`Queue`是一个用于存储元素的线性数据结构，允许在一端插入元素，并从另一端删除元素。
- **包**：`java.util.Queue`
- **继承关系**：`Queue`接口继承自`Collection`接口，表示它是Java集合框架的一部分。

### 2. 主要特点
- **FIFO原则**：`Queue`遵循先进先出（FIFO）的原则，最先插入的元素最先被移除。
- **可重复元素**：与其他集合类型（如`Set`）不同，`Queue`允许重复的元素。
- **容量限制**：某些`Queue`实现可能会限制队列的容量。当队列满时，尝试添加新元素的操作可能会失败。
- **不同的实现**：Java提供了多种`Queue`的实现，适用于不同的需求，如链表、优先级等。

### 3. 常用实现类

Java中的`Queue`接口有多个常用实现，主要包括：

1. **`LinkedList`**
   - **描述**：`LinkedList`类实现了`Queue`接口，并且是基于双向链表的。它可以作为队列使用，支持高效的插入和删除操作。
   - **示例用法**：
     ```java
     Queue<Integer> queue = new LinkedList<>();
     queue.offer(1);
     queue.offer(2);
     int firstElement = queue.poll(); // 获取并移除队首元素
     ```

2. **`ArrayDeque`**
   - **描述**：`ArrayDeque`是基于动态数组实现的双端队列，提供更高的性能和灵活性。它支持在队列两端的插入和删除操作。
   - **示例用法**：
     ```java
     Queue<Integer> deque = new ArrayDeque<>();
     deque.offer(1);
     deque.offer(2);
     int firstElement = deque.poll(); // 获取并移除队首元素
     ```

3. **`PriorityQueue`**
   - **描述**：`PriorityQueue`是一个优先级队列，元素按照自然顺序或提供的比较器的顺序进行排列。可以根据优先级快速访问和移除最高优先级的元素。
   - **示例用法**：
     ```java
     Queue<Integer> priorityQueue = new PriorityQueue<>();
     priorityQueue.offer(5);
     priorityQueue.offer(1);
     int highestPriority = priorityQueue.poll(); // 获取并移除优先级最高的元素
     ```

4. **`BlockingQueue`**
   - **描述**：`BlockingQueue`接口是一个扩展的`Queue`，用于在多线程环境中提供阻塞的操作。这类队列在队列为空时阻塞获取操作，或者在队列满时阻塞插入操作。
   - **实现类**：如`ArrayBlockingQueue`、`LinkedBlockingQueue`等。
   - **示例用法**：
     ```java
     BlockingQueue<Integer> blockingQueue = new ArrayBlockingQueue<>(10);
     blockingQueue.put(1); // 如果队列已满，会阻塞
     int value = blockingQueue.take(); // 如果队列为空，会阻塞
     ```

### 4. 常用方法
`Queue`接口提供了一些常用方法：

- **添加元素**：
  - `boolean offer(E e)`：在队列尾部插入元素，如果队列满则返回`false`。
  - `void add(E e)`：在队列尾部插入元素，如果队列满会抛出异常。

- **获取元素**：
  - `E peek()`：获取但不移除队首元素，如果队列为空返回`null`。
  - `E poll()`：获取并移除队首元素，如果队列为空返回`null`。
  - `E remove()`：获取并移除队首元素，如果队列为空会抛出异常。

- **检查队列状态**：
  - `boolean isEmpty()`：检查队列是否为空。
  - `int size()`：返回队列中的元素数量。

### 5. 应用场景
- **任务调度**：`Queue`常用于任务调度和处理，在多线程编程中，任务被加入队列中，然后由工作线程从队列中提取并执行。
- **缓冲区**：在流处理（如IO操作）中，`Queue`可以作为缓冲区来存储数据流。
- **图遍历**：在图的广度优先搜索（BFS）中，`Queue`用于管理待访问的节点。
- **优先级处理**：`PriorityQueue`可用于实现优先级处理，如任务调度系统中的高优先级任务优先执行。

### 总结
`Queue`接口是Java集合框架中一个非常重要的组成部分，它提供了灵活的队列操作和多种实现，可以满足不同的应用需求。通过合适的`Queue`实现，开发者可以高效地处理数据、任务和资源调度等场景。









#  `Collection` 中的 `Queue` 接口

`Queue` 是 Java 集合框架中一个非常重要的接口，它继承自 `Collection` 接口，并提供了一些方法用于表示和操作队列数据结构。队列遵循先进先出（FIFO，First In First Out）原则，也就是说，第一个进入队列的元素会是第一个被取出的元素。`Queue` 接口可以用于很多应用场景，如任务调度、事件处理、消息队列等。

#### 1. **Queue 接口的基本概述**

`Queue` 接口位于 `java.util` 包中，定义了队列数据结构的一些常见操作。以下是 `Queue` 接口的主要特征：

- **先进先出（FIFO）**：队列中的元素按顺序插入和删除。
- **支持队列操作**：`Queue` 提供了一些方法来实现对队列元素的操作。

#### 2. **Queue 接口的常用方法**

`Queue` 接口定义了一些核心方法，主要包括插入、删除和检查元素的方法。

##### 插入元素：

- **`add(E e)`**：
  - 将指定元素添加到队列中。
  - 如果队列已经满（例如，在有界队列中），则会抛出 `IllegalStateException`。
  
- **`offer(E e)`**：
  - 尝试将指定元素添加到队列中。
  - 如果队列已满（例如在有界队列中），它会返回 `false`，而不是抛出异常。

##### 删除元素：

- **`remove()`**：
  - 删除并返回队列头部的元素。
  - 如果队列为空，抛出 `NoSuchElementException`。
  
- **`poll()`**：
  - 删除并返回队列头部的元素。
  - 如果队列为空，返回 `null`。

##### 检查元素：

- **`element()`**：
  - 返回队列头部的元素，但不删除它。
  - 如果队列为空，抛出 `NoSuchElementException`。
  
- **`peek()`**：
  - 返回队列头部的元素，但不删除它。
  - 如果队列为空，返回 `null`。

#### 3. **Queue 接口的实现类**

Java 提供了多个实现类来实现 `Queue` 接口，根据使用场景可以选择不同的实现。常见的实现类包括：

##### 1. **LinkedList**

- `LinkedList` 是 `Queue` 接口的一个常见实现，提供了对队列操作的支持。它使用双向链表来实现，插入和删除元素时效率较高（时间复杂度为 O(1)）。
  
  **示例**：
  ```java
  Queue<Integer> queue = new LinkedList<>();
  queue.offer(1);
  queue.offer(2);
  queue.offer(3);
  
  System.out.println(queue.poll()); // 输出 1
  System.out.println(queue.peek()); // 输出 2
  ```

##### 2. **PriorityQueue**

- `PriorityQueue` 是一个基于优先级的队列，它不一定按照先进先出的顺序来删除元素，而是按照元素的优先级顺序（通过 `Comparable` 或 `Comparator` 实现）来进行排序。
  
  **示例**：
  ```java
  Queue<Integer> queue = new PriorityQueue<>();
  queue.offer(3);
  queue.offer(1);
  queue.offer(2);
  
  System.out.println(queue.poll()); // 输出 1（最小元素）
  System.out.println(queue.peek()); // 输出 2
  ```

##### 3. **ArrayDeque**

- `ArrayDeque` 是一个基于动态数组的双端队列实现。它提供了对队列操作的支持，且相较于 `LinkedList`，它在时间和空间效率上通常更高。`ArrayDeque` 是 `Deque` 接口的实现，因此它也支持在队列两端插入和删除元素。
  
  **示例**：
  ```java
  Queue<Integer> queue = new ArrayDeque<>();
  queue.offer(1);
  queue.offer(2);
  queue.offer(3);
  
  System.out.println(queue.poll()); // 输出 1
  System.out.println(queue.peek()); // 输出 2
  ```

##### 4. **DelayQueue**

- `DelayQueue` 是一个支持延迟获取元素的队列。队列中的元素是有过期时间的，只有当元素的延迟时间到达时，才会被取出。常用于任务调度场景中。

  **示例**：
  ```java
  DelayQueue<Delayed> queue = new DelayQueue<>();
  // 插入具有延迟的元素
  ```

#### 4. **Queue 接口的常见应用场景**

- **任务调度系统**：`Queue` 可以用于任务调度系统，将待执行的任务按顺序排入队列，逐个执行。
- **事件处理**：事件驱动的程序可以使用队列来管理事件的处理顺序，保证事件按照特定的顺序被处理。
- **消息队列**：在分布式系统中，消息队列用于不同系统或模块之间的异步通信。

#### 5. **Queue 接口的线程安全实现**

- **ConcurrentLinkedQueue**：一个线程安全的队列实现，采用无锁算法（基于 CAS 操作），非常适合多线程环境下的并发操作。
- **BlockingQueue**：如 `ArrayBlockingQueue`、`LinkedBlockingQueue` 等，它们为队列提供了线程安全的操作，并且支持阻塞队列操作（例如，当队列为空时调用 `take()` 会阻塞，直到有元素可取出）。

### 小结

`Queue` 接口是 Java 集合框架中重要的接口之一，提供了标准化的队列操作方法。常用的实现类如 `LinkedList`、`PriorityQueue`、`ArrayDeque` 等各自有不同的特性，适用于不同的使用场景。`Queue` 接口的实现使得我们能够灵活地进行队列的操作，特别是在需要先进先出的场景中。





#  `Deque`接口（双端队列）

`Deque`（Double Ended Queue，双端队列）是一种允许在队列的两端插入和删除元素的数据结构。与传统的队列（Queue）只允许在一端插入，另一端删除不同，`Deque` 既允许从队列的头部插入和删除元素，也允许从尾部插入和删除元素。`Deque` 支持更加灵活的操作，因此可以作为栈（LIFO）和队列（FIFO）的实现。

### `Deque` 的常见操作：

- **在头部插入元素**：`addFirst(E e)`、`offerFirst(E e)`。
- **在尾部插入元素**：`addLast(E e)`、`offerLast(E e)`。
- **从头部删除元素**：`removeFirst()`、`pollFirst()`。
- **从尾部删除元素**：`removeLast()`、`pollLast()`。
- **获取头部元素**：`getFirst()`、`peekFirst()`。
- **获取尾部元素**：`getLast()`、`peekLast()`。

由于 `Deque` 可以在两端进行操作，它比普通的队列（Queue）具有更多的灵活性，适用于需要同时操作队列两端的场景，比如双端队列、任务调度、缓存管理等。



### **`Deque` 的常见操作总结**
`Deque`（双端队列）支持**在队列的头部和尾部进行插入、删除、访问**，相比 `Queue` 更灵活。

---

#### **1. 插入元素**

| 方法              | 作用               | 特点                       |
| ----------------- | ------------------ | -------------------------- |
| `addFirst(E e)`   | 在**头部**插入元素 | 若队列已满，则抛出异常     |
| `offerFirst(E e)` | 在**头部**插入元素 | 若队列已满，则返回 `false` |
| `addLast(E e)`    | 在**尾部**插入元素 | 若队列已满，则抛出异常     |
| `offerLast(E e)`  | 在**尾部**插入元素 | 若队列已满，则返回 `false` |

---

#### **2. 删除元素**

| 方法            | 作用             | 特点                      |
| --------------- | ---------------- | ------------------------- |
| `removeFirst()` | 移除**头部**元素 | 若队列为空，则抛出异常    |
| `pollFirst()`   | 移除**头部**元素 | 若队列为空，则返回 `null` |
| `removeLast()`  | 移除**尾部**元素 | 若队列为空，则抛出异常    |
| `pollLast()`    | 移除**尾部**元素 | 若队列为空，则返回 `null` |

---

#### **3. 获取元素（不删除）**

| 方法          | 作用             | 特点                      |
| ------------- | ---------------- | ------------------------- |
| `getFirst()`  | 获取**头部**元素 | 若队列为空，则抛出异常    |
| `peekFirst()` | 获取**头部**元素 | 若队列为空，则返回 `null` |
| `getLast()`   | 获取**尾部**元素 | 若队列为空，则抛出异常    |
| `peekLast()`  | 获取**尾部**元素 | 若队列为空，则返回 `null` |

---

#### **4. 代码示例**

```java
import java.util.Deque;
import java.util.ArrayDeque;

public class DequeExample {
    public static void main(String[] args) {
        Deque<Integer> deque = new ArrayDeque<>();

        // 插入元素
        deque.addFirst(1);
        deque.offerFirst(2);
        deque.addLast(3);
        deque.offerLast(4);

        System.out.println(deque); // 输出: [2, 1, 3, 4]

        // 获取元素
        System.out.println(deque.getFirst()); // 2
        System.out.println(deque.peekLast()); // 4

        // 删除元素
        System.out.println(deque.removeFirst()); // 2
        System.out.println(deque.pollLast());   // 4

        System.out.println(deque); // 输出: [1, 3]
    }
}
```

---

#### **5. 方法区别总结**

| 操作 | `addX()` / `removeX()` / `getX()` | `offerX()` / `pollX()` / `peekX()` |
| ---- | --------------------------------- | ---------------------------------- |
| 插入 | **失败时抛异常**                  | **失败时返回 `false`**             |
| 删除 | **队列空时抛异常**                | **队列空时返回 `null`**            |
| 获取 | **队列空时抛异常**                | **队列空时返回 `null`**            |

#### **推荐使用**

- **如果希望程序更加健壮**，避免 `NullPointerException`，建议使用 `offerX()` / `pollX()` / `peekX()` 。
- **如果确定不会有异常情况**（例如队列不可能为空），可以使用 `addX()` / `removeX()` / `getX()`。

---
**总结**

- `Deque` 既可以作为**栈**（`push()` / `pop()`）也可以作为**队列**（`addFirst()` / `addLast()`）。
- 方法成对出现，`add` / `remove` / `get` 抛异常，`offer` / `poll` / `peek` 返回 `null` 或 `false`。



### `Deque` 可以使用哪些实现？

Java 中，`Deque` 接口有多种实现，常见的有 `LinkedList` 和 `ArrayDeque`，它们都实现了 `Deque` 接口，并且各有不同的特点和适用场景。

#### 1. **LinkedList**

- `LinkedList` 是 `Deque` 接口的一个常见实现，它使用双向链表来实现队列。每个元素都有两个指针，分别指向前一个和后一个元素，因此可以高效地在队列的两端进行插入和删除操作。
  
  **特点**：
  - **时间复杂度**：插入和删除操作的时间复杂度为 O(1)，无论是在队列的头部还是尾部。
  - **内存占用**：每个节点需要额外的存储空间来维护前后节点的指针，导致内存占用较高。
  - **随机访问效率**：由于是链表结构，访问指定索引的元素需要遍历，因此在随机访问时效率较低（时间复杂度为 O(n)）。

  **使用示例**：
  ```java
  Deque<Integer> deque = new LinkedList<>();
  deque.addFirst(1);
  deque.addLast(2);
  deque.removeFirst();  // 删除并返回头部元素
  deque.removeLast();   // 删除并返回尾部元素
  ```

#### 2. **ArrayDeque**

- `ArrayDeque` 是基于动态数组实现的双端队列，通常比 `LinkedList` 更加高效，尤其是在内存管理和遍历方面。`ArrayDeque` 是一种环形数组实现，能够高效地在队列两端进行插入和删除操作。

  **特点**：
  
  - **时间复杂度**：插入和删除操作的时间复杂度为 O(1)，但是当数组扩容时（需要重新分配内存）会发生 O(n) 的操作。
  - **内存占用**：`ArrayDeque` 使用的是数组，因此没有链表那样的额外内存开销。其内存管理比 `LinkedList` 更高效。
  - **随机访问效率**：与链表不同，数组可以高效地进行随机访问（时间复杂度为 O(1)）。
  - **没有线程安全性**：`ArrayDeque` 不是线程安全的。如果需要线程安全的实现，通常会使用 `ConcurrentLinkedDeque` 或者加锁。
  
  **使用示例**：
  ```java
  Deque<Integer> deque = new ArrayDeque<>();
  deque.addFirst(1);
  deque.addLast(2);
  deque.removeFirst();  // 删除并返回头部元素
  deque.removeLast();   // 删除并返回尾部元素
  ```

#### 3. **其他实现类**

除了 `LinkedList` 和 `ArrayDeque`，Java 还提供了一些其他实现类，比如 `ConcurrentLinkedDeque`，它是线程安全的 `Deque` 实现，适用于并发环境。

### `LinkedList` 和 `ArrayDeque` 的区别

`LinkedList` 和 `ArrayDeque` 都可以作为 `Deque` 接口的实现，但它们的内部实现机制不同，因此有一些显著的区别：

| 特性              | `LinkedList`                                                 | `ArrayDeque`                                                |
| ----------------- | ------------------------------------------------------------ | ----------------------------------------------------------- |
| **实现方式**      | 双向链表                                                     | 动态数组（环形数组）                                        |
| **内存占用**      | 每个节点需要存储两个指针（前后节点指针）                     | 没有额外指针，内存占用较少                                  |
| **访问效率**      | 随机访问效率较低（O(n)）                                     | 随机访问效率高（O(1)）                                      |
| **插入/删除效率** | 插入和删除操作时间复杂度为 O(1)                              | 插入和删除操作时间复杂度为 O(1)，但可能有扩容时的 O(n) 操作 |
| **扩容/调整操作** | 不涉及扩容（只需要修改指针）                                 | 需要动态扩容，可能导致性能下降                              |
| **适用场景**      | 适用于元素频繁插入和删除的场景，尤其是在不需要频繁访问特定索引的场景 | 适用于元素频繁插入和删除，并且需要更高内存和访问效率的场景  |
| **线程安全**      | 不是线程安全的                                               | 不是线程安全的                                              |

### 总结

- **`LinkedList`**：适合插入和删除操作频繁的场景，尤其在内存和访问效率不敏感时。由于采用链表结构，它的插入删除操作非常高效，但访问效率较低。
  
- **`ArrayDeque`**：适合需要高效访问和较低内存占用的场景。它采用动态数组的方式来实现队列，插入和删除操作通常非常高效，且在内存上相较于 `LinkedList` 更加高效，但在扩容时可能会有性能波动。

根据实际需求选择适合的实现，若你需要频繁的插入和删除操作，可以考虑 `LinkedList`；如果你需要高效的访问和内存占用较小，`ArrayDeque` 是更好的选择。







# Java中的PriorityQueue全面详解

## 1. PriorityQueue概述

PriorityQueue是Java集合框架中的一个类，位于`java.util`包中。它是一个基于优先级堆的无界优先级队列。PriorityQueue中的元素可以按照自然顺序排序，也可以通过构造时提供的Comparator来排序。

### 主要特点：
- 无界队列，但有一个初始容量(默认为11)
- 不允许null元素
- 非线程安全
- 插入操作O(log n)时间
- 移除操作O(log n)时间
- 检索操作O(1)时间(只查看队首元素)

## 2. 内部实现

PriorityQueue内部实现为一个平衡的二叉堆。对于堆中的任意节点n，n的键值小于或等于其子节点的键值(小顶堆)。PriorityQueue默认是小顶堆实现。

### 底层数据结构：
使用数组来存储元素：
```java
transient Object[] queue; // 非私有以简化嵌套类访问
```

## 3. 核心方法

### 添加元素
- `add(E e)` / `offer(E e)`：将指定元素插入队列
  - 如果队列已满，`add`会抛出IllegalStateException，而`offer`会返回false
  - 时间复杂度：O(log n)

### 移除元素
- `remove()` / `poll()`：检索并移除队首元素
  - 队列为空时，`remove`抛出NoSuchElementException，`poll`返回null
  - 时间复杂度：O(log n)

### 查看元素
- `element()` / `peek()`：检索但不移除队首元素
  - 队列为空时，`element`抛出NoSuchElementException，`peek`返回null
  - 时间复杂度：O(1)

### 其他方法
- `size()`：返回元素个数
- `isEmpty()`：判断队列是否为空
- `clear()`：移除所有元素
- `contains(Object o)`：判断是否包含某元素
- `remove(Object o)`：移除指定元素
- `toArray()`：转换为数组

## 4. 排序方式

PriorityQueue有两种排序方式：

1. **自然顺序**：元素必须实现Comparable接口
   ```java
   PriorityQueue<Integer> pq = new PriorityQueue<>();
   ```

2. **自定义Comparator**：构造时传入Comparator
   ```java
   PriorityQueue<Integer> pq = new PriorityQueue<>(Comparator.reverseOrder());
   ```

## 5. 使用示例

### 基本使用
```java
PriorityQueue<Integer> pq = new PriorityQueue<>();
pq.add(5);
pq.add(1);
pq.add(3);
pq.add(2);

while (!pq.isEmpty()) {
    System.out.println(pq.poll()); // 输出1,2,3,5
}
```

### 自定义Comparator
```java
PriorityQueue<String> pq = new PriorityQueue<>(
    (a, b) -> b.length() - a.length() // 按字符串长度从大到小
);

pq.add("apple");
pq.add("banana");
pq.add("cherry");
pq.add("date");

while (!pq.isEmpty()) {
    System.out.println(pq.poll()); // banana, cherry, apple, date
}
```

## 6. 实现小顶堆

虽然PriorityQueue默认就是小顶堆实现，但为了清晰展示，这里给出一个明确的小顶堆实现示例：

```java
import java.util.PriorityQueue;

public class MinHeapExample {
    public static void main(String[] args) {
        // 创建一个小顶堆
        PriorityQueue<Integer> minHeap = new PriorityQueue<>();
        
        // 添加元素
        minHeap.add(10);
        minHeap.add(30);
        minHeap.add(20);
        minHeap.add(5);
        minHeap.add(15);
        
        // 输出堆顶元素
        System.out.println("堆顶元素(最小值): " + minHeap.peek()); // 5
        
        // 依次取出所有元素(按从小到大顺序)
        System.out.println("从小到大的顺序:");
        while (!minHeap.isEmpty()) {
            System.out.print(minHeap.poll() + " "); // 5 10 15 20 30
        }
    }
}
```

### 自定义对象的小顶堆示例

```java
import java.util.PriorityQueue;

class Task {
    int priority;
    String name;
    
    public Task(int priority, String name) {
        this.priority = priority;
        this.name = name;
    }
    
    @Override
    public String toString() {
        return name + " (优先级:" + priority + ")";
    }
}

public class CustomMinHeap {
    public static void main(String[] args) {
        // 创建按priority属性排序的小顶堆
        PriorityQueue<Task> minHeap = new PriorityQueue<>(
            (a, b) -> a.priority - b.priority
        );
        
        minHeap.add(new Task(3, "低优先级任务"));
        minHeap.add(new Task(1, "高优先级任务"));
        minHeap.add(new Task(2, "中优先级任务"));
        
        System.out.println("按优先级处理任务:");
        while (!minHeap.isEmpty()) {
            System.out.println(minHeap.poll());
        }
        // 输出:
        // 高优先级任务 (优先级:1)
        // 中优先级任务 (优先级:2)
        // 低优先级任务 (优先级:3)
    }
}
```

## 7. 注意事项

1. **迭代顺序**：PriorityQueue的迭代器不保证以任何特定顺序遍历元素。如果需要有序遍历，应该使用`poll()`方法。

2. **线程安全**：PriorityQueue不是线程安全的。多线程环境下应该使用`PriorityBlockingQueue`。

3. **性能**：虽然PriorityQueue提供了高效的插入和删除操作，但如果频繁修改非队首元素，性能会下降。

4. **初始容量**：如果知道队列的大致大小，可以在构造时指定初始容量以避免频繁扩容：
   ```java
   PriorityQueue<Integer> pq = new PriorityQueue<>(100);
   ```

5. **元素变化**：如果队列中的元素是可变的，并且修改影响了排序，队列的顺序不会自动调整。需要先移除再重新插入元素。

PriorityQueue是实现优先级调度、Dijkstra算法等场景的理想选择，合理使用可以大大提高程序效率。



# 使用PriorityQueue实现大顶堆

在Java中，`PriorityQueue`默认实现的是小顶堆（最小堆），但我们可以通过以下几种方式轻松地将其转换为大顶堆（最大堆）实现。

## 1. 使用Comparator.reverseOrder()

最简单的方法是使用Java内置的`Comparator.reverseOrder()`：

```java
PriorityQueue<Integer> maxHeap = new PriorityQueue<>(Comparator.reverseOrder());

maxHeap.add(5);
maxHeap.add(1);
maxHeap.add(3);
maxHeap.add(8);

while (!maxHeap.isEmpty()) {
    System.out.println(maxHeap.poll()); // 输出8,5,3,1
}
```

## 2. 自定义Comparator

你也可以自定义Comparator来实现大顶堆：

```java
PriorityQueue<Integer> maxHeap = new PriorityQueue<>((a, b) -> b - a);

// 或者更安全的写法（避免整数溢出）
PriorityQueue<Integer> maxHeap = new PriorityQueue<>((a, b) -> b.compareTo(a));
```

## 3. 对于自定义对象的大顶堆实现

假设我们有一个自定义类，想基于某个属性实现大顶堆：

```java
class Person {
    String name;
    int age;
    
    public Person(String name, int age) {
        this.name = name;
        this.age = age;
    }
    
    @Override
    public String toString() {
        return name + "(" + age + ")";
    }
}

public class MaxHeapExample {
    public static void main(String[] args) {
        // 按年龄降序排列的大顶堆
        PriorityQueue<Person> maxHeap = new PriorityQueue<>(
            (p1, p2) -> p2.age - p1.age
        );
        
        maxHeap.add(new Person("Alice", 25));
        maxHeap.add(new Person("Bob", 30));
        maxHeap.add(new Person("Charlie", 20));
        maxHeap.add(new Person("David", 35));
        
        System.out.println("按年龄从大到小:");
        while (!maxHeap.isEmpty()) {
            System.out.println(maxHeap.poll());
        }
        // 输出:
        // David(35)
        // Bob(30)
        // Alice(25)
        // Charlie(20)
    }
}
```

## 4. 使用Collections.reverseOrder()

另一种方式是使用`Collections.reverseOrder()`：

```java
PriorityQueue<Integer> maxHeap = new PriorityQueue<>(Collections.reverseOrder());
```

## 注意事项

1. **整数溢出问题**：在使用自定义Comparator时，直接使用`b - a`可能会导致整数溢出。更安全的写法是使用`Integer.compare(b, a)`或`b.compareTo(a)`。

   ```java
   // 不安全的写法（可能溢出）
   PriorityQueue<Integer> unsafe = new PriorityQueue<>((a, b) -> b - a);
   
   // 安全的写法
   PriorityQueue<Integer> safe1 = new PriorityQueue<>((a, b) -> Integer.compare(b, a));
   PriorityQueue<Integer> safe2 = new PriorityQueue<>((a, b) -> b.compareTo(a));
   ```

2. **自然顺序反转**：如果元素实现了Comparable接口，可以直接反转自然顺序：

   ```java
   PriorityQueue<String> maxHeap = new PriorityQueue<>(Collections.reverseOrder());
   ```

3. **性能考虑**：所有大顶堆实现方式的性能与小顶堆相同，都是O(log n)的插入和删除操作，O(1)的查看操作。

## 完整大顶堆示例

```java
import java.util.PriorityQueue;
import java.util.Collections;

public class MaxHeapImplementation {
    public static void main(String[] args) {
        // 方法1: 使用Collections.reverseOrder()
        PriorityQueue<Integer> maxHeap1 = new PriorityQueue<>(Collections.reverseOrder());
        
        // 方法2: 自定义Comparator
        PriorityQueue<Integer> maxHeap2 = new PriorityQueue<>((a, b) -> b - a);
        
        // 添加元素
        for (int num : new int[]{3, 1, 4, 1, 5, 9, 2, 6}) {
            maxHeap1.add(num);
            maxHeap2.add(num);
        }
        
        System.out.println("方法1结果:");
        while (!maxHeap1.isEmpty()) {
            System.out.print(maxHeap1.poll() + " "); // 9 6 5 4 3 2 1 1
        }
        
        System.out.println("\n方法2结果:");
        while (!maxHeap2.isEmpty()) {
            System.out.print(maxHeap2.poll() + " "); // 9 6 5 4 3 2 1 1
        }
    }
}
```

通过以上方法，你可以轻松地将Java的PriorityQueue转换为大顶堆实现，适用于需要获取最大元素的场景，如Top K问题、滑动窗口最大值等算法问题。



#  ArrayDeque的Deque和Queue有什么区别

`Deque<Integer> stack = new ArrayDeque<>();` 和 `Queue<Integer> queue = new ArrayDeque<>();` 主要的区别在于它们的 **使用方式** 和 **API 限制**，尽管底层都是 `ArrayDeque`。

### 1. **`Deque<Integer> stack = new ArrayDeque<>();`**
- **`Deque`（双端队列）作为栈（Stack）使用**：
- `Deque` 是 **双端队列**，可以在 **两端** 进行插入和删除操作。
- 这里 `stack` 是 `Deque` 类型，因此可以使用 `push()` 和 `pop()` 方法，使其行为类似于 **栈（LIFO - 后进先出）**。

#### **常用操作**
```java
Deque<Integer> stack = new ArrayDeque<>();

stack.push(1); // 压栈（等价于 addFirst(1)）
stack.push(2);
stack.push(3);

System.out.println(stack.pop()); // 3（弹出栈顶元素）
System.out.println(stack.pop()); // 2
System.out.println(stack.peek()); // 1（查看栈顶元素，不弹出）
```
**等价于**
```java
stack.addFirst(1);
stack.addFirst(2);
stack.addFirst(3);

stack.removeFirst(); // 3
stack.removeFirst(); // 2
stack.getFirst();    // 1
```

---

### 2. **`Queue<Integer> queue = new ArrayDeque<>();`**
- **`Queue`（队列）作为普通队列使用**：
- `Queue` 只能使用 **队列的操作**，即 **FIFO（先进先出）** 规则。
- 这里 `queue` 是 `Queue` 类型，因此只能使用 `offer()`、`poll()`、`peek()`，不能使用 `push()`、`pop()`。

#### **常用操作**

```java
Queue<Integer> queue = new ArrayDeque<>();

queue.offer(1); // 入队（等价于 addLast(1)）
queue.offer(2);
queue.offer(3);

System.out.println(queue.poll()); // 1（出队）
System.out.println(queue.poll()); // 2
System.out.println(queue.peek()); // 3（查看队头元素）
```
**等价于**
```java
queue.addLast(1);
queue.addLast(2);
queue.addLast(3);

queue.removeFirst(); // 1
queue.removeFirst(); // 2
queue.getFirst();    // 3
```

---

### 3. **核心区别**
| 类型         | `Deque<Integer> stack`                                     | `Queue<Integer> queue`                                      |
| ------------ | ---------------------------------------------------------- | ----------------------------------------------------------- |
| **用途**     | 作为 **栈**（LIFO）使用                                    | 作为 **队列**（FIFO）使用                                   |
| **插入方法** | `push(E e)`（等价于 `addFirst`）                           | `offer(E e)`（等价于 `addLast`）                            |
| **删除方法** | `pop()`（等价于 `removeFirst`）                            | `poll()`（等价于 `removeFirst`）                            |
| **获取元素** | `peek()`（等价于 `getFirst`）                              | `peek()`（等价于 `getFirst`）                               |
| **元素顺序** | **后进先出**（LIFO）                                       | **先进先出**（FIFO）                                        |
| **可用API**  | `push()`、`pop()`、`peek()`、`addFirst()`、`removeFirst()` | `offer()`、`poll()`、`peek()`、`addLast()`、`removeFirst()` |

---

### 4. **为什么 `ArrayDeque` 既可以当栈，又可以当队列？**
- `ArrayDeque` **本质上是一个双端队列**，既可以从 **队头** 进行操作（像栈），也可以从 **队尾** 进行操作（像队列）。
- `Deque` 继承了 `Queue`，但也提供了 `push()` 和 `pop()` 方法，使其行为类似于 `Stack`。
- `Queue` 只是 `Deque` 的 **子集**，只能使用队列相关的方法，而 `Deque` 可以使用 **栈** 和 **队列** 的所有操作。

---

### 5. **总结**
- **如果你想要一个栈（LIFO，后进先出）**，用 `Deque<Integer> stack = new ArrayDeque<>();`，并使用 `push()` 和 `pop()` 方法。
- **如果你想要一个队列（FIFO，先进先出）**，用 `Queue<Integer> queue = new ArrayDeque<>();`，并使用 `offer()` 和 `poll()` 方法。
- **如果你需要双端操作（既可以像栈，又可以像队列）**，直接使用 `Deque<Integer>`，它同时支持 `push/pop`（栈）和 `offer/poll`（队列）。



























# -----------------------------------------------

# Map接口的关系：

在Java集合框架中，`Collection`接口和`Map`接口并不是同级的，它们属于不同的层次结构。以下是它们的关系和主要区别：

### 1. `Collection`接口
- **定义**：`Collection`是Java集合框架中最基本的接口，代表一组对象的集合。
- **位置**：`Collection`接口位于`java.util`包中，是集合类的根接口。
- **主要实现类**：
  - `List`（如`ArrayList`、`LinkedList`）
  - `Set`（如`HashSet`、`TreeSet`）
  - `Queue`（如`LinkedList`、`PriorityQueue`）

### 2. `Map`接口
- **定义**：`Map`接口用于存储键值对（key-value pairs），是一个不重复的键集合与一个值集合的映射关系。
- **位置**：`Map`接口也位于`java.util`包中，但它并不直接继承自`Collection`接口。
- **主要实现类**：
  - `HashMap`
  - `TreeMap`
  - `LinkedHashMap`

### 3. 关系与区别
- **层次结构**：
  - `Collection`接口是集合框架的根接口，它的主要实现类（如`List`、`Set`、`Queue`）直接管理一组元素。
  - `Map`接口是一个独立的接口，用于处理键值对的集合。它与`Collection`接口是平行的关系，但不在同一个继承体系中。

- **元素访问**：
  - `Collection`主要处理集合中的元素，允许通过迭代器遍历元素。
  - `Map`通过键来访问对应的值，提供方法来获取、插入和删除键值对。

### 总结
`Collection`接口和`Map`接口是Java集合框架中的两个不同部分，`Collection`是用于管理元素集合的基础接口，而`Map`用于处理键值对的映射关系。它们并不在同一继承体系中，因此可以视为平行的接口结构。





# Map 接口系列（K-V)

## Map的遍历

```java
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.stream.Collectors;

public class MapTemp1 {
    public static void main(String[] args) {
        Map<String, Integer> map = new HashMap<>();
        map.put("key1", 1);
        map.put("key2", 2);
        map.put("key3", 3);

        //如何对map进行快速遍历？
        //1.使用for-each循环和entrySet()方法
        for (Map.Entry<String, Integer> entry : map.entrySet()) {
            System.out.println(entry.getKey() + entry.getValue());
        }

        //2.使用for-each循环和keySet()方法
        for (String key : map.keySet()) {
            System.out.println(key + map.get(key));
        }

        //3.使用迭代器：通过获取Map的entrySet()或keySet()的迭代器,删除元素有用
        Iterator<Map.Entry<String, Integer>> iterator = map.entrySet().iterator();
        while (iterator.hasNext()) {
            Map.Entry<String, Integer> entry = iterator.next();
            System.out.println(entry.getKey() + entry.getValue());
        }

        //4.使用 Lambda 表达式和forEach()方法
        map.forEach((key, value) -> System.out.println(key + value));

        //5.使用Stream API
        map.entrySet().stream().forEach(entry -> System.out.printf(entry.getKey(), entry.getValue()));
        // 还可以用Stream API进行其他操作，如过滤、映射等
        Map<String, Integer> filteredMap = map.entrySet().stream().filter(entry -> entry.getValue() > 1).collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue));
        System.out.println(filteredMap);
    }
}
```



## `Map.Entry` 详解

`Map.Entry` 是 `Map` 接口的一个**嵌套静态接口**，用于表示 `Map` 中的**键值对（key-value pair）**，并提供了一些操作键值对的方法。它主要用于**遍历 `Map`** 及操作 `Map` 中的键值对。

---

### 1. `Map.Entry` 的基本概念

- `Map.Entry<K, V>` 是 `Map` 接口中的一个 **嵌套静态接口**，定义如下：
  ```java
  interface Map<K,V> {
      interface Entry<K,V> {
          K getKey();
          V getValue();
          V setValue(V value);
      }
  }
  ```
- 它用于表示 `Map` 中的一个键值对（`key-value`）。
- 主要用于**遍历 `Map` 时获取键值对**，可以通过 `Map.entrySet()` 方法获取 `Set<Map.Entry<K, V>>` 进行遍历。

---

### 2. `Map.Entry` 的常用方法

| 方法                  | 说明                 |
| --------------------- | -------------------- |
| `K getKey()`          | 获取键（Key）        |
| `V getValue()`        | 获取值（Value）      |
| `V setValue(V value)` | 设置新值，并返回旧值 |

---

### 3. `Map.Entry` 的使用场景

#### 3.1 **遍历 `Map`（推荐使用 `entrySet()` 遍历方式）**

`Map.Entry` 最常见的用途是用于遍历 `Map`，推荐使用 `entrySet()` 获取 `Set<Map.Entry<K, V>>` 进行遍历：
```java
import java.util.*;

public class MapEntryExample {
    public static void main(String[] args) {
        Map<String, Integer> map = new HashMap<>();
        map.put("Apple", 10);
        map.put("Banana", 20);
        map.put("Cherry", 30);

        // 使用 entrySet() 遍历 Map
        for (Map.Entry<String, Integer> entry : map.entrySet()) {
            System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
        }
    }
}
```
**为什么推荐 `entrySet()` 遍历？**
- **效率更高**：相比 `keySet()` 遍历后 `get(key)` 获取值的方式，`entrySet()` 直接获取 `Entry`，减少了额外的 `get()` 操作，提高了效率。
- **代码更清晰**：通过 `entry.getKey()` 和 `entry.getValue()` 可以直接访问键值对，而 `keySet()` 需要额外调用 `map.get(key)`。

#### 3.2 **修改 `Map` 中的值**

在遍历 `entrySet()` 时，可以直接修改 `Entry` 中的值：
```java
for (Map.Entry<String, Integer> entry : map.entrySet()) {
    if (entry.getKey().equals("Apple")) {
        entry.setValue(50); // 修改 "Apple" 的值
    }
}
System.out.println(map); // {Apple=50, Banana=20, Cherry=30}
```
**注意**：
- `entry.setValue(newValue)` 仅影响 `map` 本身，不影响 `Entry` 变量的其他副本。

#### 3.3 **获取最大值或最小值的键值对**

使用 `Collections.max()` 或 `Collections.min()` 可以通过 `Map.Entry` 轻松获取 `Map` 中**最大值或最小值**的键值对：
```java
Map<String, Integer> scores = new HashMap<>();
scores.put("Alice", 85);
scores.put("Bob", 92);
scores.put("Charlie", 78);

// 获取最高分的学生
Map.Entry<String, Integer> maxEntry = Collections.max(scores.entrySet(), Map.Entry.comparingByValue());
System.out.println("最高分: " + maxEntry.getKey() + " -> " + maxEntry.getValue()); // Bob -> 92
```
**解释**：
- `Collections.max(scores.entrySet(), Map.Entry.comparingByValue())`  
  使用 `Map.Entry.comparingByValue()` 作为比较器，获取 `Map` 中值最大的 `Entry`。

#### 3.4 **按值排序 `Map`**

默认情况下，`Map` 是**无序的**（如 `HashMap`）。如果要按照值进行排序，可以使用 `List<Map.Entry<K, V>>` 进行排序：
```java
List<Map.Entry<String, Integer>> list = new ArrayList<>(scores.entrySet());
list.sort(Map.Entry.comparingByValue()); // 升序
// list.sort(Map.Entry.comparingByValue(Comparator.reverseOrder())); // 降序

for (Map.Entry<String, Integer> entry : list) {
    System.out.println(entry.getKey() + " -> " + entry.getValue());
}
```
**解释**：
- `Map.Entry.comparingByValue()` 按照值进行排序。
- `Comparator.reverseOrder()` 让排序变成降序。

---

### 4. `Map.Entry` 的特性与注意事项

1. **`Entry` 是 `Map` 的**视图（View），修改 `Entry` 会影响原 `Map`**：
   ```java
   for (Map.Entry<String, Integer> entry : map.entrySet()) {
       entry.setValue(entry.getValue() + 10); // 修改值
   }
   ```
   这个操作会直接影响 `map` 的值。

2. **`Map.Entry` 不能独立存在**：
   - `Map.Entry<K, V>` **只能**从 `Map.entrySet()` 获取，不能直接创建 `Entry` 对象。
   - 若要创建键值对，可使用 `AbstractMap.SimpleEntry<K, V>`：
     ```java
     Map.Entry<String, Integer> entry = new AbstractMap.SimpleEntry<>("Key", 100);
     System.out.println(entry.getKey() + " -> " + entry.getValue());
     ```

3. **在 `ConcurrentHashMap` 遍历时，不允许 `entry.setValue()`**：
   - `ConcurrentHashMap` 的 `Entry` 不能修改 `Value`，否则会抛出 `UnsupportedOperationException`。
   - 解决方案：可以使用 `map.replace(key, newValue)` 进行更新。

4. **与 `Map.forEach()` 方法的对比**：
   从 Java 8 开始，`Map` 可以使用 `forEach()` 遍历，而不需要 `Map.Entry`：
   ```java
   map.forEach((key, value) -> System.out.println(key + " -> " + value));
   ```
   **区别**：
   - `entrySet()` 可以修改 `Value`（可变）。
   - `forEach()` 是**只读遍历**，不能修改 `Value`。

---

### 5. 总结

| **知识点**                      | **说明**                                     |
| ------------------------------- | -------------------------------------------- |
| `Map.Entry<K, V>`               | `Map` 的嵌套接口，表示键值对                 |
| 获取 `Entry`                    | `map.entrySet()` 返回 `Set<Map.Entry<K, V>>` |
| 遍历方式                        | 推荐使用 `entrySet()` 进行遍历               |
| `getKey()`                      | 获取 `Map` 的键                              |
| `getValue()`                    | 获取 `Map` 的值                              |
| `setValue(V value)`             | 修改 `Entry` 的值，影响 `Map`                |
| `Map.Entry.comparingByValue()`  | 按值排序 `Map`                               |
| `AbstractMap.SimpleEntry<K, V>` | 用于创建 `Entry` 对象                        |
| `ConcurrentHashMap` 限制        | 不允许 `entry.setValue()`                    |

---

### **最终结论**

- `Map.Entry` 主要用于**遍历 `Map` 并操作键值对**。
- `entrySet()` 是**高效的遍历方式**，避免 `keySet()` 的二次查找。
- `Map.Entry` 可以**直接修改 `Map` 的值**，但在 `ConcurrentHashMap` 中受限。
- Java 8 之后，也可以使用 `Map.forEach()` 遍历，但不可修改值。

这就是 `Map.Entry` 的完整介绍，理解这些就能掌握 `Map` 的键值对操作！ 🚀









## Map 接口

<img src="Java_集合/image-20240922154412485.png" alt="image-20240922154412485" style="zoom:50%;" />

### `Map` 接口详解

`Map` 接口是 Java 集合框架中的重要接口，位于 `java.util` 包中。与 `Collection` 接口不同，`Map` 不是继承自 `Collection`，它用于存储**键值对**（key-value pair）。`Map` 中的每个元素都包含一个键和一个值，其中**键必须是唯一的**，但**值可以重复**。常用的 `Map` 实现类包括 `HashMap`、`LinkedHashMap`、`TreeMap` 等。

### 1. `Map` 接口的特点

- **键值对存储**：`Map` 用于存储键值对，键是唯一的，值可以重复。通过键可以快速查找对应的值。

- **键的唯一性**：`Map` 保证键的唯一性。如果试图向 `Map` 中插入具有相同键的元素，新的键值对将覆盖旧的键值对。

- **允许 `null` 键和值**：大多数 `Map` 实现（如 `HashMap`、`LinkedHashMap`）允许一个 `null` 键和多个 `null` 值；但 `TreeMap` 不允许 `null` 键，因为它依赖键的排序。

### 2. `Map` 接口的常用实现类

#### 2.1 `HashMap`

- **`HashMap`** 是 `Map` 接口的常用实现类，基于哈希表实现，提供快速的插入、删除和查找操作，时间复杂度通常为 O(1)。
  
- **特点**：
  
  - 键值对存储无序。
  - 允许一个 `null` 键和多个 `null` 值。
  
  ```java
  Map<String, String> hashMap = new HashMap<>();
  hashMap.put("name", "Alice");
  hashMap.put("city", "New York");
  ```

#### 2.2 `LinkedHashMap`

- **`LinkedHashMap`** 是 `HashMap` 的子类，除了具有 `HashMap` 的所有特性外，还通过链表维护了元素的插入顺序。

- **特点**：
  - 保留键值对的插入顺序。
  - 允许一个 `null` 键和多个 `null` 值。

  ```java
  Map<String, String> linkedHashMap = new LinkedHashMap<>();
  linkedHashMap.put("name", "Alice");
  linkedHashMap.put("city", "New York");
  ```

#### 2.3 `TreeMap`

- **`TreeMap`** 是基于红黑树（平衡二叉搜索树）实现的 `Map`，能够保证键按**自然顺序**或**自定义比较器顺序**排序。

- **特点**：
  - 键按顺序存储（自然顺序或自定义顺序）。
  - 不允许 `null` 键，允许 `null` 值。
  - 插入、删除和查找操作的时间复杂度为 O(log n)。

  ```java
  Map<String, String> treeMap = new TreeMap<>();
  treeMap.put("name", "Alice");
  treeMap.put("city", "New York");
  ```

### 3. `Map` 的常用方法

`Map` 接口定义了一些常用的方法，用于管理键值对。下面列出了 `Map` 的常用方法：

#### 3.1 添加和修改元素

- **`V put(K key, V value)`**：将键 `key` 和值 `value` 添加到 `Map` 中。如果 `Map` 中已经包含此键，则旧值会被新值替换，返回旧值；如果没有此键，返回 `null`。

  ```java
  map.put("name", "Alice");
  map.put("city", "New York");
  ```

#### 3.2 获取元素

- **`V get(Object key)`**：根据键 `key` 获取对应的值。如果 `Map` 中不包含此键，返回 `null`。

  ```java
  String name = map.get("name");
  ```

#### 3.3 删除元素

- **`V remove(Object key)`**：根据键 `key` 移除对应的键值对，并返回被移除的值。如果 `Map` 中不包含此键，返回 `null`。

  ```java
  String removedValue = map.remove("name");
  ```

#### 3.4 查询元素

- **`boolean containsKey(Object key)`**：判断 `Map` 中是否包含指定的键。

  ```java
  boolean hasName = map.containsKey("name");
  ```

- **`boolean containsValue(Object value)`**：判断 `Map` 中是否包含指定的值。

  ```java
  boolean hasCity = map.containsValue("New York");
  ```

#### 3.5 获取大小和检查空集合

- **`int size()`**：返回 `Map` 中的键值对数量。

  ```java
  int size = map.size();
  ```

- **`boolean isEmpty()`**：判断 `Map` 是否为空。

  ```java
  boolean isEmpty = map.isEmpty();
  ```

#### 3.6 遍历 `Map`

![image-20240924102818088](Java_集合/image-20240924102818088.png)

```java

public class MapFor {
    public static void main(String[] args) {

        Map map = new HashMap();
        map.put("邓超", "孙俪");
        map.put("王宝强", "马蓉");
        map.put("宋喆", "马蓉");
        map.put("刘令博", null);
        map.put(null, "刘亦菲");
        map.put("鹿晗", "关晓彤");

        //第一组: 先取出 所有的Key , 通过Key 取出对应的Value
        Set keyset = map.keySet();
        //(1) 增强for
        System.out.println("-----第一种方式-------");
        for (Object key : keyset) {
            System.out.println(key + "-" + map.get(key));
        }
        //(2) 迭代器
        System.out.println("----第二种方式--------");
        Iterator iterator = keyset.iterator();
        while (iterator.hasNext()) {
            Object key = iterator.next();
            System.out.println(key + "-" + map.get(key));
        }

        //第二组: 把所有的values取出
        Collection values = map.values();
        //这里可以使用所有的Collections使用的遍历方法
        //(1) 增强for
        System.out.println("---取出所有的value 增强for----");
        for (Object value : values) {
            System.out.println(value);
        }
        //(2) 迭代器
        System.out.println("---取出所有的value 迭代器----");
        Iterator iterator2 = values.iterator();
        while (iterator2.hasNext()) {
            Object value = iterator2.next();
            System.out.println(value);

        }

        //第三组: 通过EntrySet 来获取 k-v
        Set entrySet = map.entrySet();// EntrySet<Map.Entry<K,V>>
        //(1) 增强for
        System.out.println("----使用EntrySet 的 for增强(第3种)----");
        for (Object entry : entrySet) {
            //将entry 转成 Map.Entry
            Map.Entry m = (Map.Entry) entry;
            System.out.println(m.getKey() + "-" + m.getValue());
        }
        //(2) 迭代器
        System.out.println("----使用EntrySet 的 迭代器(第4种)----");
        Iterator iterator3 = entrySet.iterator();
        while (iterator3.hasNext()) {
            Object entry = iterator3.next();
            //System.out.println(next.getClass());//HashMap$Node -实现-> Map.Entry (getKey,getValue)
            //向下转型 Map.Entry
            Map.Entry m = (Map.Entry) entry;
            System.out.println(m.getKey() + "-" + m.getValue());
        }
    }
}
```

遍历 `Map` 时，可以通过键、值或键值对进行遍历。`Map` 的遍历主要通过 `keySet()`、`values()` 和 `entrySet()` 方法进行。

- **`Set<K> keySet()`**：返回 `Map` 中所有键的集合。

  ```java
  for (String key : map.keySet()) {
      System.out.println("Key: " + key);
  }
  ```

- **`Collection<V> values()`**：返回 `Map` 中所有值的集合。

  ```java
  for (String value : map.values()) {
      System.out.println("Value: " + value);
  }
  ```

- **`Set<Map.Entry<K,V>> entrySet()`**：返回 `Map` 中所有键值对的集合。

  ```java
  for (Map.Entry<String, String> entry : map.entrySet()) {
      System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
  }
  ```

#### 3.7 批量操作

- **`void putAll(Map<? extends K, ? extends V> m)`**：将另一个 `Map` 中的所有键值对添加到当前 `Map` 中。

  ```java
  Map<String, String> anotherMap = new HashMap<>();
  anotherMap.putAll(map);
  ```

- **`void clear()`**：清空 `Map` 中的所有键值对。

  ```java
  map.clear();
  ```

### 4. `Map` 的应用场景

`Map` 是一个非常灵活和常用的数据结构，适用于以下应用场景：

- **键值对存储**：当需要存储一组键值对（例如，用户名和密码、商品名称和价格）时，`Map` 是非常理想的选择。
  
- **快速查找**：`Map` 通过键来查找对应的值，查找效率非常高，特别是在 `HashMap` 中，查找操作的时间复杂度通常为 O(1)。

- **关联数据**：`Map` 可以用于关联数据。例如，存储城市和对应国家的映射、存储商品 ID 和商品信息的映射等。

- **缓存实现**：`Map` 可以用于实现简单的缓存机制，例如可以使用 `LinkedHashMap` 来实现 LRU（最近最少使用）缓存。

### 5. `Map` 示例代码

以下是一个使用 `Map` 的简单示例，展示了如何添加、修改、删除和遍历键值对。

```java
import java.util.HashMap;
import java.util.Map;

public class MapExample {
    public static void main(String[] args) {
        // 创建一个 HashMap
        Map<String, String> map = new HashMap<>();
        
        // 添加键值对
        map.put("name", "Alice");
        map.put("city", "New York");
        System.out.println("Map: " + map);

        // 获取值
        String name = map.get("name");
        System.out.println("Name: " + name);

        // 修改值
        map.put("name", "Bob");
        System.out.println("修改后的 Map: " + map);

        // 删除键值对
        String removedValue = map.remove("city");
        System.out.println("删除后的 Map: " + map);

        // 遍历 Map
        for (Map.Entry<String, String> entry : map.entrySet()) {
            System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
        }
    }
}
```

#### 输出：
```
Map: {name=Alice, city=New York}
Name: Alice
修改后的 Map: {name=Bob, city=New York}
删除后的 Map: {name=Bob}
Key: name, Value: Bob
```

### 6. `Map` 的性能分析

不同的 `Map` 实现类在性能上有所差异，选择合适的 `Map` 实现类可以提高程序的效率。

#### 6.1 `HashMap` 的性能

- **插入、删除、查找**：基于哈希表的 `HashMap`，这些操作的时间复杂度通常为 O(1)。
- **内存开销**：`HashMap` 需要为哈希表分配额外的内存空间，因此内存开销较大。

#### 6.2 `LinkedHashMap` 的性能

- **插入、删除、查找**：时间复杂度与 `HashMap` 相同，通常为 O(1)。
- **额外开销**：由于维护了插入顺序，`LinkedHashMap` 需要比 `HashMap` 额外的内存空间。

#### 6.3 `TreeMap` 的性能

- **插入、删除、查找**：基于红黑树的实现，时间复杂度为 O(log n)。
- **排序开销**：由于 `TreeMap` 保证键的顺序，因此它的操作效率比 `HashMap` 和 `LinkedHashMap` 稍差，但在需要排序的场景下，`TreeMap` 是更好的选择。

### 7. `Map` 与其他集合类的对比

- **`Map` 与 `Set` 的对比**：`Map` 是键值对的集合，`Set` 只存储单个元素。`Map` 的键集合是唯一的，类似于 `Set`，但 `Map` 允许为每个键关联一个值。
  
- **`Map` 与 `List` 的对比**：`List` 是存储单个元素的集合，元素可以重复且有序。`Map` 存储的是键值对，键必须唯一，且可以通过键快速查找对应的值。

### 8. 总结

- **`Map` 是 Java 集合框架中用于存储键值对的接口**，其实现类能够提供高效的查找、插入和删除操作。`Map` 中的键是唯一的，但值可以重复。

- **常用实现类**：`HashMap` 是最常用的 `Map` 实现类，适合在不需要顺序的场景下使用；`LinkedHashMap` 保留了键值对的插入顺序；`TreeMap` 能够按键的自然顺序或自定义顺序进行排序。

- **适用场景**：`Map` 适合用于存储键值对、需要快速查找的场景。例如，可以用 `Map` 来存储用户 ID 和用户信息、配置文件中的键值对、关联数据等。

通过合理选择 `Map` 的实现类，可以提高程序的性能和可维护性。在需要高效查找或存储顺序的场景中，`Map` 提供了很好的解决方案。





## HashMap$Node 详解

![image-20240924101502780](Java_集合/image-20240924101502780.png)

### `HashMap$Node` 详解

`HashMap$Node` 是 `HashMap` 的内部静态类，用于存储 `HashMap` 中的每个键值对。`Node` 是 `HashMap` 的核心数据结构，它是一个**单向链表的节点**，每个节点存储了一个键值对、该键值对的哈希值、以及指向下一个节点的引用。

`HashMap` 的底层结构基于**数组+链表**实现（Java 8 之后引入红黑树来优化性能，特别是链表过长时）。当多个键的哈希值冲突时（即它们映射到同一个桶中），`HashMap` 将通过链表或树结构来存储这些冲突的元素，而 `HashMap$Node` 则是这些链表节点中的基本单位。

### 1. `Node` 的定义

`Node` 是 `HashMap` 中用于存储键值对的内部静态类，定义如下：

```java
static class Node<K,V> implements Map.Entry<K,V> {
    final int hash;       // 哈希值，用于确定在哈希表中的位置
    final K key;          // 键
    V value;              // 值
    Node<K,V> next;       // 链表中下一个节点的引用（处理哈希冲突时使用）

    // 构造器，创建 Node 对象
    Node(int hash, K key, V value, Node<K,V> next) {
        this.hash = hash;
        this.key = key;
        this.value = value;
        this.next = next;
    }

    public final K getKey()        { return key; }
    public final V getValue()      { return value; }
    public final String toString() { return key + "=" + value; }

    public final int hashCode() {
        return Objects.hashCode(key) ^ Objects.hashCode(value);
    }

    public final V setValue(V newValue) {
        V oldValue = value;
        value = newValue;
        return oldValue;
    }

    public final boolean equals(Object o) {
        if (o == this)
            return true;
        if (o instanceof Map.Entry) {
            Map.Entry<?,?> e = (Map.Entry<?,?>)o;
            if (Objects.equals(key, e.getKey()) &&
                Objects.equals(value, e.getValue()))
                return true;
        }
        return false;
    }
}
```

### 2. `Node` 的主要字段

- **`int hash`**：这是键的哈希值，通过调用键的 `hashCode()` 方法计算得到。这个哈希值用于决定键值对在 `HashMap` 数组中的存储位置。

- **`K key`**：表示存储的键。键是 `HashMap` 中每个键值对的重要部分，它必须是唯一的。

- **`V value`**：表示与键对应的值。键和值通过 `Map.Entry` 存储在 `Node` 中。

- **`Node<K,V> next`**：指向下一个节点的引用，用于解决哈希冲突时形成链表。当多个键的哈希值相同时，它们会被放在同一个桶中，以链表的形式进行链接。

### 3. `Node` 的构造器

`Node` 的构造器用于创建新的节点，它接受四个参数：键的哈希值、键、值以及指向下一个节点的引用。

```java
Node(int hash, K key, V value, Node<K,V> next) {
    this.hash = hash;
    this.key = key;
    this.value = value;
    this.next = next;
}
```

- **`hash`**：表示键的哈希值，用于快速查找和定位。
- **`key`**：表示节点中存储的键。
- **`value`**：表示与键相关联的值。
- **`next`**：指向链表中的下一个节点，用于解决哈希冲突。

### 4. `Node` 实现了 `Map.Entry` 接口

`Node` 实现了 `Map.Entry` 接口，`Map.Entry` 表示 `Map` 中的一个键值对。这意味着 `Node` 类不仅仅是 `HashMap` 中的内部数据结构，它还符合 Java `Map` 的 API 规范，并能通过 `Map.Entry` 的方式与外部进行交互。

- **`getKey()`**：返回节点中的键。
- **`getValue()`**：返回节点中的值。
- **`setValue(V newValue)`**：设置节点的值，并返回旧值。
- **`hashCode()`**：返回此节点（即键值对）的哈希值，通常通过键和值的 `hashCode()` 异或计算得出。
- **`equals()`**：比较当前节点和另一个 `Map.Entry` 对象是否相等，通常是比较键和值是否都相等。

### 5. `Node` 在 `HashMap` 中的作用

`Node` 是 `HashMap` 中用于存储键值对的基础单元。在 `HashMap` 的实现中，它扮演以下几个重要角色：

- **存储键值对**：`Node` 是 `HashMap` 中存储每个键值对的容器。每个键值对都存储在 `Node` 中，键、值以及键的哈希值都保存在其中。

- **解决哈希冲突**：当多个键的哈希值相同时，它们被映射到同一个桶中，这时就会发生哈希冲突。为了处理哈希冲突，`HashMap` 使用了链表法，将冲突的键值对通过链表串联起来。`Node` 中的 `next` 字段指向链表中的下一个节点，形成了一个单向链表。

- **红黑树转换（Java 8 引入）**：在 Java 8 之后，当链表过长（超过 8 个节点）时，`HashMap` 会将链表结构转换为红黑树，以提高查找效率。`Node` 在此情况下会转换为 `TreeNode`，这是 `HashMap` 的优化机制之一。

### 6. `Node` 的哈希冲突解决方案

当两个或多个键的哈希值相同时，它们会被存储在 `HashMap` 的同一个桶中。此时，`HashMap` 通过链表来解决冲突，具体过程如下：

1. **计算哈希值**：`HashMap` 首先通过键的 `hashCode()` 方法计算键的哈希值，并通过哈希函数确定该哈希值对应的桶（数组索引）。

2. **冲突解决**：如果该桶中已经有其他键值对，则会使用链表来存储这些冲突的键值对。新的键值对会作为链表的新节点，并链接到现有链表的末尾。

3. **查找元素**：在查找键时，如果多个键值对存储在同一个桶中，`HashMap` 会遍历链表（通过 `Node` 的 `next` 字段）来查找与指定键匹配的键值对。

### 7. `Node` 示例

以下是一个简化的 `Node` 示例代码，展示了如何存储键值对并解决哈希冲突：

```java
public class HashMapNodeExample {
    static class Node<K, V> {
        final int hash;
        final K key;
        V value;
        Node<K, V> next;

        Node(int hash, K key, V value, Node<K, V> next) {
            this.hash = hash;
            this.key = key;
            this.value = value;
            this.next = next;
        }

        public K getKey() {
            return key;
        }

        public V getValue() {
            return value;
        }

        public void setValue(V value) {
            this.value = value;
        }
    }

    public static void main(String[] args) {
        // 创建两个Node节点，模拟哈希冲突的解决
        Node<String, Integer> node1 = new Node<>(1, "apple", 100, null);
        Node<String, Integer> node2 = new Node<>(1, "banana", 200, node1);

        // node2指向node1，形成链表
        System.out.println("node1 key: " + node1.getKey() + ", value: " + node1.getValue());
        System.out.println("node2 key: " + node2.getKey() + ", value: " + node2.getValue());
        System.out.println("node2 next points to node1: " + node2.next.getKey());
    }
}
```

#### 输出：
```
node1 key: apple, value: 100
node2 key: banana, value: 200
node2 next points to node1: apple
```

在这个示例中，`node2` 的 `next` 字段指向 `node1`，模拟了哈希冲突的场景。

### 8. `HashMap$Node` 在 Java 8 之后的优化

Java 8 对 `HashMap` 进行了性能优化，当某个桶中的链表长度超过 8 时，会将链表转换为**红黑树**，以提高查找效率。这种设计的主要目的是解决链表过长导致的性能退化问题。

- **链表转红黑树**：当链表长度超过阈值（默认 8）时，`HashMap` 会将链表转换为红黑树。此时，`Node` 也会转化为 `TreeNode`，从而提高查找效率，查找时间复杂度从 O(n) 优化为 O(log n)。

- **红黑树退化为链表**：当链表长度降到阈值以下时（默认 6），红黑树会再次退化为链表。

这种设计使得 `HashMap` 能在各种情况下保持较高的性能。

### 9. 总结

- **`HashMap$Node` 是 `HashMap` 中用于存储键值对的基本单位**。每个 `Node` 包含键、值、哈希值，以及指向下一个节点的引用，用于处理哈希冲突。

- **哈希冲突的解决**：当多个键映射到同一个桶中时，`Node` 通过 `next` 字段形成链表来解决冲突。Java 8 之后引入了红黑树结构来优化长链表的性能。

- **`Node` 实现了 `Map.Entry` 接口**，因此符合 `Map` 的键值对模型，可以通过标准的 API 与外部进行交互。

通过 `Node` 的设计，`HashMap` 实现了快速高效的查找、插入和删除操作，同时也通过链表和红黑树的组合结构解决了哈希冲突的问题。











## Map接口-keySet()、entrySet() 和 values() 

在 Java 中，`keySet()`、`entrySet()` 和 `values()` 是 `Map` 接口提供的三种方法，用于分别获取 `Map` 中的键集合、键值对集合和值集合。这些方法允许开发者以不同的方式遍历和操作 `Map` 中的数据。下面详细介绍它们的作用和使用方法。

| 对比维度       | `keySet()`              | `entrySet()`                | `values()`              |
| -------------- | ----------------------- | --------------------------- | ----------------------- |
| **返回类型**   | `Set<K>`                | `Set<Map.Entry<K, V>>`      | `Collection<V>`         |
| **返回内容**   | `Map` 中所有键的集合    | `Map` 中所有键值对集合      | `Map` 中所有值的集合    |
| **用途**       | 遍历或操作 `Map` 中的键 | 遍历或操作 `Map` 中的键和值 | 遍历或操作 `Map` 中的值 |
| **是否包含键** | 是                      | 是                          | 否                      |
| **是否包含值** | 否                      | 是                          | 是                      |
| **是否唯一**   | 是（键唯一）            | 键唯一                      | 否（值可重复）          |

### 1. `keySet()`

#### 作用：
`keySet()` 方法用于返回 `Map` 中所有键（`key`）的集合，类型为 `Set<K>`。由于 `Map` 中的键是唯一的，因此返回的集合是一个 `Set`，不会包含重复的键。

#### 返回值：
- 返回 `Set<K>`，即 `Map` 中所有键的集合。

#### 用途：
- 可以使用 `keySet()` 来遍历 `Map` 中所有的键。
- 可以通过获取键集合来判断某个键是否存在于 `Map` 中。

#### 示例代码：

```java
import java.util.HashMap;
import java.util.Map;
import java.util.Set;

public class KeySetExample {
    public static void main(String[] args) {
        // 创建一个 HashMap
        Map<String, String> map = new HashMap<>();
        map.put("name", "Alice");
        map.put("city", "New York");
        map.put("language", "Java");

        // 获取所有键的集合
        Set<String> keys = map.keySet();

        // 遍历并输出键
        for (String key : keys) {
            System.out.println("Key: " + key);
        }
    }
}
```

#### 输出：
```
Key: name
Key: city
Key: language
```

### 2. `entrySet()`

#### 作用：
`entrySet()` 方法用于返回 `Map` 中所有键值对（`key-value`）的集合，每个键值对被封装为一个 `Map.Entry<K, V>` 对象。返回的集合类型为 `Set<Map.Entry<K, V>>`。这使得我们能够遍历 `Map` 的键和值，并且允许在遍历时同时操作键和值。

#### 返回值：
- 返回 `Set<Map.Entry<K, V>>`，即 `Map` 中所有键值对的集合。

#### 用途：
- 可以使用 `entrySet()` 来遍历 `Map` 中的每个键值对。
- 通过 `Map.Entry` 可以同时访问键和值，甚至可以修改对应的值。

#### 示例代码：

```java
import java.util.HashMap;
import java.util.Map;

public class EntrySetExample {
    public static void main(String[] args) {
        // 创建一个 HashMap
        Map<String, String> map = new HashMap<>();
        map.put("name", "Alice");
        map.put("city", "New York");
        map.put("language", "Java");

        // 获取键值对的集合
        for (Map.Entry<String, String> entry : map.entrySet()) {
            // 输出键和值
            System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
        }
    }
}
```

#### 输出：
```
Key: name, Value: Alice
Key: city, Value: New York
Key: language, Value: Java
```

### 3. `values()`

#### 作用：
`values()` 方法用于返回 `Map` 中所有值（`value`）的集合，类型为 `Collection<V>`。与 `keySet()` 方法返回的是键的集合不同，`values()` 只返回所有的值，且值可以重复。

#### 返回值：
- 返回 `Collection<V>`，即 `Map` 中所有值的集合。

#### 用途：
- 可以使用 `values()` 来遍历 `Map` 中的所有值。
- 可以通过值的集合来统计、筛选等。

#### 示例代码：

```java
import java.util.HashMap;
import java.util.Map;
import java.util.Collection;

public class ValuesExample {
    public static void main(String[] args) {
        // 创建一个 HashMap
        Map<String, String> map = new HashMap<>();
        map.put("name", "Alice");
        map.put("city", "New York");
        map.put("language", "Java");

        // 获取所有值的集合
        Collection<String> values = map.values();

        // 遍历并输出值
        for (String value : values) {
            System.out.println("Value: " + value);
        }
    }
}
```

#### 输出：
```
Value: Alice
Value: New York
Value: Java
```

### 4. 总结

- **`keySet()`**：返回 `Map` 中所有**键**的集合，类型为 `Set<K>`。可用于遍历键，或判断键是否存在。
  
- **`entrySet()`**：返回 `Map` 中所有**键值对**的集合，类型为 `Set<Map.Entry<K, V>>`。可用于遍历和操作键值对。

- **`values()`**：返回 `Map` 中所有**值**的集合，类型为 `Collection<V>`。可用于遍历所有值。

通过这三个方法，我们可以从不同的角度对 `Map` 进行遍历、查询和操作，灵活地处理键、值以及键值对。









# HashMap

![image-20240924104704273](Java_集合/image-20240924104704273.png)

## `HashMap` 详解

`HashMap` 是 Java 集合框架中的一个常用类，位于 `java.util` 包中。它实现了 `Map` 接口，用于存储键值对（key-value pairs），通过**哈希表**来实现快速的查找、插入和删除操作。`HashMap` 是**无序的**，即存储的键值对并不会按插入顺序排列。

### ✅ 基本操作列表

| 操作                  | 方法                          | 示例                                             |
| --------------------- | ----------------------------- | ------------------------------------------------ |
| 添加 / 修改           | `put(K key, V value)`         | `map.put("a", 1);`                               |
| 获取                  | `get(Object key)`             | `map.get("a"); // 返回 1`                        |
| 删除                  | `remove(Object key)`          | `map.remove("a");`                               |
| 判断 key 是否存在     | `containsKey(Object key)`     | `map.containsKey("a");`                          |
| 判断 value 是否存在   | `containsValue(Object value)` | `map.containsValue(1);`                          |
| 大小                  | `size()`                      | `map.size();`                                    |
| 清空                  | `clear()`                     | `map.clear();`                                   |
| 是否为空              | `isEmpty()`                   | `map.isEmpty();`                                 |
| 获取所有 key          | `keySet()`                    | `Set<K> keys = map.keySet();`                    |
| 获取所有 value        | `values()`                    | `Collection<V> values = map.values();`           |
| 获取所有 key-value 对 | `entrySet()`                  | `for (Map.Entry<K, V> e : map.entrySet()) {...}` |

### 1. `HashMap` 的特点

- **基于哈希表**：`HashMap` 采用哈希表来存储键值对，通过键的 `hashCode()` 方法计算键的哈希值，将键值对映射到数组中的位置，从而实现快速查找。
  
- **键唯一**：`HashMap` 中的键必须唯一。对于重复的键，后添加的键值对会覆盖之前的键值对。

- **无序性**：`HashMap` 不保证键值对的存储顺序。遍历 `HashMap` 时，键值对的顺序可能与插入顺序不同。

- **允许 `null` 键和值**：`HashMap` 允许一个 `null` 键和多个 `null` 值。

- **非线程安全**：`HashMap` 不是线程安全的。在多线程环境中，多个线程同时访问和修改 `HashMap` 可能导致数据不一致。对于线程安全的需求，可以使用 `Collections.synchronizedMap()` 或使用 `ConcurrentHashMap`。

### 2. `HashMap` 的底层实现

<img src="Java_集合/1720684054342-1e3cb2a9-532e-40b8-b5cf-0043811391dc.png" alt="img" style="zoom: 67%;" />

`HashMap` 的底层实现是基于**数组 + 链表 + 红黑树**的混合结构（Java 8 之后）。它主要通过数组来存储键值对，哈希冲突通过链表或红黑树来解决。

#### 2.1 哈希表结构

`HashMap` 的核心是一个数组，数组中的每个位置（桶位）存储链表或红黑树的头节点。哈希表的大小（即数组的大小）通常是 2 的幂次方，便于快速计算存储位置。

```java
transient Node<K,V>[] table;  // 存储键值对的哈希表数组
```

#### 2.2 哈希冲突解决机制

当两个键的哈希值相同（或者它们经过哈希函数后映射到同一个桶位时），`HashMap` 使用以下两种方式解决冲突：

1. **链表法**：早期版本（Java 8 之前）中，`HashMap` 使用链表来存储所有发生哈希冲突的键值对。每个桶位可能存储多个节点，通过链表链接。

2. **链表转红黑树**：从 Java 8 开始，当某个桶位中的链表长度超过阈值（默认 8）时，`HashMap` 会将链表转换为红黑树，降低查找的时间复杂度，避免链表过长导致的性能下降。当节点数量少于阈值时，红黑树可能退化回链表。

#### 2.3 哈希值计算和桶位确定

`HashMap` 根据键的 `hashCode()` 方法计算哈希值，并通过哈希函数将哈希值映射到桶位。哈希值和桶位的确定方式如下：

```java
static final int hash(Object key) {
    int h;
    // 使用 key 的 hashCode() 方法计算哈希值，并对高位进行混合以降低冲突
    return (key == null) ? 0 : (h = key.hashCode()) ^ (h >>> 16);
}
```

桶位的确定使用哈希值对数组长度取模：

```java
int bucketIndex = (n - 1) & hash;  // n 为数组长度
```

### 3. `HashMap` 的主要字段

- **`table`**：这是 `HashMap` 的核心数据结构，是存储键值对的哈希表数组。
  
- **`size`**：当前 `HashMap` 中存储的键值对数量。

- **`threshold`**：扩容阈值，表示当前数组达到多少大小时需要扩容，计算公式为 `initialCapacity * loadFactor`。

- **`loadFactor`**：负载因子，默认值为 0.75。它表示 `HashMap` 的装载率，即哈希表填满多少时需要扩容。负载因子越小，扩容的频率越高。

- **`modCount`**：用于记录 `HashMap` 结构发生变化的次数（例如插入、删除操作），在迭代器中用于检测并发修改。

### 4. `HashMap` 的构造方法

- **`HashMap()`**：创建一个初始容量为 16，负载因子为 0.75 的空 `HashMap`。

  ```java
  HashMap<String, String> map = new HashMap<>();
  ```

- **`HashMap(int initialCapacity)`**：指定初始容量，负载因子仍为 0.75。

  ```java
  HashMap<String, String> map = new HashMap<>(50);  // 初始容量 50
  ```

- **`HashMap(int initialCapacity, float loadFactor)`**：指定初始容量和负载因子。

  ```java
  HashMap<String, String> map = new HashMap<>(50, 0.5f);  // 初始容量 50，负载因子 0.5
  ```

- **`HashMap(Map<? extends K, ? extends V> m)`**：将另一个 `Map` 中的所有键值对添加到 `HashMap` 中。

  ```java
  Map<String, String> anotherMap = new HashMap<>();
  anotherMap.putAll(map);
  ```

### 5. `HashMap` 的常用方法

#### 5.1 插入元素

- **`V put(K key, V value)`**：将键 `key` 和值 `value` 添加到 `HashMap` 中。如果键已存在，则替换原值，返回旧值；如果键不存在，返回 `null`。

  ```java
  map.put("name", "Alice");
  ```

#### 5.2 获取元素

- **`V get(Object key)`**：根据键 `key` 获取对应的值。如果 `HashMap` 中不存在该键，返回 `null`。

  ```java
  String name = map.get("name");
  ```

#### 5.3 删除元素

- **`V remove(Object key)`**：根据键 `key` 删除键值对，并返回被删除的值。如果键不存在，返回 `null`。

  ```java
  String removedValue = map.remove("name");
  ```

#### 5.4 查询元素

- **`boolean containsKey(Object key)`**：判断 `HashMap` 是否包含指定的键。

  ```java
  boolean hasName = map.containsKey("name");
  ```

- **`boolean containsValue(Object value)`**：判断 `HashMap` 是否包含指定的值。

  ```java
  boolean hasAlice = map.containsValue("Alice");
  ```

#### 5.5 获取大小和检查空集合

- **`int size()`**：返回 `HashMap` 中的键值对数量。

  ```java
  int size = map.size();
  ```

- **`boolean isEmpty()`**：判断 `HashMap` 是否为空。

  ```java
  boolean isEmpty = map.isEmpty();
  ```

#### 5.6 遍历 `HashMap`

遍历 `HashMap` 时可以遍历键、值、或键值对：

- **遍历键集合**：

  ```java
  for (String key : map.keySet()) {
      System.out.println("Key: " + key);
  }
  ```

- **遍历值集合**：

  ```java
  for (String value : map.values()) {
      System.out.println("Value: " + value);
  }
  ```

- **遍历键值对**：

  ```java
  for (Map.Entry<String, String> entry : map.entrySet()) {
      System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
  }
  ```

### 6. `HashMap` 的扩容机制

#### 6.1 扩容条件

当 `HashMap` 中存储的键值对数量超过扩容阈值（`threshold`，计算公式为 `initialCapacity * loadFactor`）时，`HashMap` 会自动扩容，数组大小通常会扩展为原来的两倍。

扩容的原因是为了减少哈希冲突，保持 `HashMap` 中桶位的分布更加均匀，避免过多的键值对落在同一个桶中。

#### 6.2 扩容过程

扩容时，`HashMap` 会创建一个新的数组，容量为原数组的两倍，并将原数组中的键值对重新分布到新的数组中。重新分布时，`HashMap` 会根据键的哈希值重新计算其在新数组中的位置。

### 7. `HashMap` 的性能分析

#### 7.1 时间复杂度

| 操作     | 平均时间复杂度 | 最坏时间复杂度（链表） | 最坏时间复杂度（红黑树） |
| -------- | -------------- | ---------------------- | ------------------------ |
| **插入** | O(1)           | O(n)                   | O(log n)                 |
| **删除** | O(1)           | O(n)                   | O(log n)                 |
| **查找** | O(1)           | O(n)                   | O(log n)                 |

- 平均情况下，`HashMap` 的查找、插入、删除操作时间复杂度为 O(1)，因为通过哈希函数可以直接定位到数组中的位置。
- 最坏情况下，如果哈希表中某个桶的链表长度非常长，操作时间复杂度可能退化为 O(n)。从 Java 8 开始，当链表长度超过 8 时，会转化为红黑树，最坏情况下的时间复杂度降为 O(log n)。

#### 7.2 内存开销

`HashMap` 的内存开销主要来源于哈希表数组和链表（或红黑树）。较大的负载因子会减少内存占用，但会增加哈希冲突的几率，因此在内存与性能之间需要进行权衡。

### 8. `HashMap` 的适用场景

- **快速查找**：`HashMap` 提供了 O(1) 的查找效率，适合用于快速查找的场景。
  
- **键值对存储**：适合存储具有唯一键的键值对，例如配置文件、用户信息、缓存等。
  
- **无序存储**：如果不关心元素的顺序，`HashMap` 是一个理想的选择。

### 9. `HashMap` 示例代码

```java
import java.util.HashMap;
import java.util.Map;

public class HashMapExample {
    public static void main(String[] args) {
        // 创建一个 HashMap
        Map<String, String> map = new HashMap<>();
        
        // 添加键值对
        map.put("name", "Alice");
        map.put("city", "New York");
        map.put("language", "Java");

        // 获取值
        String name = map.get("name");
        System.out.println("Name: " + name);

        // 删除键值对
        map.remove("city");

        // 遍历 HashMap
        for (Map.Entry<String, String> entry : map.entrySet()) {
            System.out.println("Key: " + entry.getKey() + ", Value: " + entry.getValue());
        }
    }
}
```

#### 输出：
```
Name: Alice
Key: name, Value: Alice
Key: language, Value: Java
```

### 10. 总结

- **`HashMap` 是 Java 集合框架中的一个重要类**，它基于哈希表实现，提供了 O(1) 的查找、插入和删除操作。`HashMap` 适合用于存储键值对的场景，尤其是需要快速查找的场合。

- **优缺点**：`HashMap` 提供了高效的查找性能，但它是无序的，遍历顺序不固定。由于它使用链表和红黑树解决哈希冲突，性能在较高负载时依然良好。

- **使用场景**：适用于不关心顺序的键值对存储场景，如缓存、配置文件、快速查找等。

`HashMap` 是 Java 集合框架中最常用的实现之一，其设计在性能和内存消耗之间取得了很好的平衡。





## HashMap 的最大容量

在 Java 中，`HashMap` 的最大容量受 **数组大小的限制** 影响。它的底层数据结构是 **数组 + 链表（JDK 1.8 及以后是数组 + 链表 + 红黑树）**，数组的最大长度受 `Integer.MAX_VALUE` 限制。

在 `HashMap` 的实现中，最大容量被定义为：
```java
static final int MAXIMUM_CAPACITY = 1 << 30; // 2^30 = 1073741824
```
即 **最大容量为 `2^30 = 1073741824`**（10.7 亿个桶）。

---

### 1. **HashMap 的容量计算**
HashMap 的容量是 **2 的幂**，默认初始容量为 `16`，扩容时容量会 **翻倍**。当 `HashMap` 需要扩容时：
- 容量必须是 `2^n`。
- 最大容量不会超过 `1 << 30`。

在 `tableSizeFor(int cap)` 方法中，`HashMap` 会将用户指定的容量 `cap` 向上调整为最近的 **2 的幂**：
```java
static final int tableSizeFor(int cap) {
    int n = cap - 1;
    n |= n >>> 1;
    n |= n >>> 2;
    n |= n >>> 4;
    n |= n >>> 8;
    n |= n >>> 16;
    return (n < 0) ? 1 : (n >= MAXIMUM_CAPACITY) ? MAXIMUM_CAPACITY : n + 1;
}
```
当 `cap > 2^30` 时，最终返回的容量是 `MAXIMUM_CAPACITY`（即 `2^30`）。

---

### 2. **为什么最大容量是 `2^30` 而不是 `Integer.MAX_VALUE`？**
数组的最大长度理论上是 `Integer.MAX_VALUE`（`2^31 - 1`），但：
1. **避免内存溢出（OutOfMemoryError）**：  
   - `HashMap` 内部需要维护 **负载因子（load factor）`0.75`**，如果数组过大，扩容时需要消耗大量内存。
   - 例如，`Integer.MAX_VALUE` 大小的数组，光是 `new Object[Integer.MAX_VALUE]` 就可能导致 **OOM**。

2. **Hash 冲突和索引计算的限制**：  
   - `HashMap` 使用 `(hash & (length - 1))` 计算索引，`length` 必须是 `2^n`，不能使用 `Integer.MAX_VALUE` 这样的非 `2^n` 数值。

3. **扩容机制**：  
   - `HashMap` 采用 **翻倍扩容** 方式，如果允许 `2^31` 以上的容量，扩容会超出 `Integer.MAX_VALUE`。

---

### 3. **最大存储的键值对数量**
**HashMap 不是只能存 `2^30` 个键值对！**  
它的最大存储数量受 **负载因子（load factor）** 影响：
- 负载因子默认为 `0.75`，即当 `size > capacity × 0.75` 时触发扩容。
- 最大存储键值对的理论值：
  \[
  2^{30} \times 0.75 = 805,306,368 \quad (\text{约 8 亿个键值对})
  \]
- 但这只是理论值，实际情况受 **内存大小** 和 **哈希冲突** 影响。

---

### 4. **示例：验证最大容量**
如果尝试创建更大的 `HashMap`：
```java
import java.util.HashMap;

public class HashMapTest {
    public static void main(String[] args) {
        HashMap<Integer, Integer> map = new HashMap<>(1 << 30);
        System.out.println("HashMap 容量：" + (1 << 30));
    }
}
```
输出：
```
HashMap 容量：1073741824
```
但是，如果你尝试 `new HashMap<>(1 << 31)`，会抛出：
```
Exception in thread "main" java.lang.IllegalArgumentException: Illegal initial capacity: 2147483648
```
说明 HashMap 无法支持大于 `2^30` 的初始容量。

---

### 5. **总结**
- `HashMap` 的最大容量是 **`2^30 = 1073741824`**。
- 受 **负载因子（默认 0.75）** 影响，最大键值对存储量 **约为 8 亿**。
- `HashMap` 采用 **2 倍扩容**，最大不会超过 `2^30`，否则会报 `IllegalArgumentException`。
- 超大 `HashMap` 可能导致 **内存溢出（OOM）**，建议使用 **数据库或其他分布式存储** 方案。

如果你需要更大规模的键值存储，应该考虑 **ConcurrentHashMap + 分片** 或者 **NoSQL（如 Redis、HBase）**。





## putMapEntries方法

### `putMapEntries(Map<? extends K, ? extends V> m, boolean evict)` 源码解析

该方法用于 **批量插入** `Map` 的所有键值对到当前 `HashMap` 中，通常在构造 `HashMap` 时使用，如：
```java
Map<Integer, String> source = new HashMap<>();
source.put(1, "one");
source.put(2, "two");

Map<Integer, String> target = new HashMap<>(source);
```
在 `HashMap` 的构造函数中：
```java
public HashMap(Map<? extends K, ? extends V> m) {
    this.loadFactor = DEFAULT_LOAD_FACTOR;
    putMapEntries(m, false);
}
```
会调用 `putMapEntries(m, false)`，将 `source` 的键值对复制到 `target`。

---

### **源码解析**
```java
final void putMapEntries(Map<? extends K, ? extends V> m, boolean evict) {
```
- `m`：要复制的 `Map`。
- `evict`：是否触发 **LRU 相关的逐出逻辑**（`LinkedHashMap` 用到，`HashMap` 这里无影响）。

#### **1. 计算需要的容量**
```java
int s = m.size();
if (s > 0) {
```
获取 `m` 的大小 `s`，如果 `s == 0`，则直接返回，不进行操作。

```java
if (table == null) { // pre-size
    float ft = ((float)s / loadFactor) + 1.0F;
    int t = ((ft < (float)MAXIMUM_CAPACITY) ? (int)ft : MAXIMUM_CAPACITY);
    if (t > threshold)
        threshold = tableSizeFor(t);
}
```
**如果 `table == null`（即 `HashMap` 还未初始化）**，则根据 `m.size()` 计算初始容量：
- `ft = (s / loadFactor) + 1.0F`：  
  计算预计的容量 `t`，加 `1.0F` 避免浮点数截断误差。
- `t = (ft < MAXIMUM_CAPACITY) ? (int)ft : MAXIMUM_CAPACITY`：
  - 若 `t < 2^30`，则使用 `t`；
  - 若 `t > 2^30`，则设为 `2^30`（最大容量）。
- `tableSizeFor(t)`：  
  `HashMap` 采用 **2 的幂** 作为容量，`tableSizeFor` 会将 `t` 向上调整为最近的 `2^n`。

⚠️ 这里并不会立刻创建 `table`，只是计算 `threshold`（阈值），真正初始化 `table` 的时机是 **第一次 `put()` 时**。

---

#### **2. 检查是否需要扩容**
```java
else {
    while (s > threshold && table.length < MAXIMUM_CAPACITY)
        resize();
}
```
如果 `table` 已初始化：
- `s > threshold`，说明当前 `HashMap` **容量不足**。
- `resize()`：  
  **逐步扩容**，而不是一次性扩到目标大小，避免扩容带来的性能开销。

---

#### **3. 逐个插入键值对**
```java
for (Map.Entry<? extends K, ? extends V> e : m.entrySet()) {
    K key = e.getKey();
    V value = e.getValue();
    putVal(hash(key), key, value, false, evict);
}
```
遍历 `m` 的所有 `Entry`，对每个键值对：
- 计算 `key` 的 `hash`。
- 调用 `putVal(hash, key, value, false, evict)`，插入 `HashMap`。

---

### **总结**
- **目的**：批量插入 `Map` 中的所有键值对，通常用于 `HashMap` 的构造方法。
- **主要逻辑**：
  1. **计算所需容量**（如果 `table` 为空）。
  2. **检查是否需要扩容**（如果 `table` 已初始化）。
  3. **逐个插入键值对**。
- **优化点**：
  - 只计算 `threshold`，等到 `put()` 时才真正分配 `table`。
  - **避免一次性扩容**，减少 `resize()` 触发次数，提高性能。

这个方法相比普通 `put()` **减少了多次扩容的开销**，提高了构造 `HashMap` 的效率。





## put()方法解析

### **`put(K key, V value)` 和 `putVal` 源码解析**

`put(K key, V value)` 方法是 `HashMap` **插入元素** 的入口方法，而 `putVal` 是其核心实现。

---

### **1. `put(K key, V value)`**
```java
public V put(K key, V value) {
    return putVal(hash(key), key, value, false, true);
}
```
- 计算 `key` 的哈希值 `hash(key)`。
- 调用 `putVal` 方法，参数解释：
  - `hash(key)`：计算出的哈希值。
  - `key`：要插入的键。
  - `value`：要插入的值。
  - `onlyIfAbsent = false`：如果 `key` 已存在，允许覆盖旧值。
  - `evict = true`：表示 `HashMap` 不是在创建模式（适用于 `LinkedHashMap`）。

---

### **2. `putVal(int hash, K key, V value, boolean onlyIfAbsent, boolean evict)`**

这是 `put()` 的具体实现，插入流程如下：

### **2.1 变量初始化**

```java
Node<K,V>[] tab; Node<K,V> p; int n, i;
```
- `tab`：哈希桶数组（`Node<K,V>[]`）。
- `p`：目标桶位的第一个 `Node`。
- `n`：哈希桶数组的长度。
- `i`：键的哈希值对应的桶索引。

#### **2.2 初始化哈希桶**

```java
if ((tab = table) == null || (n = tab.length) == 0)
    n = (tab = resize()).length;
```
- **如果 `table` 为空**（`HashMap` 尚未初始化），调用 `resize()` 进行初始化。
- **如果 `table` 长度为 0**，也调用 `resize()` 进行扩容。

#### **2.3 计算桶索引，并尝试插入**

```java
if ((p = tab[i = (n - 1) & hash]) == null)
    tab[i] = newNode(hash, key, value, null);
```
- `i = (n - 1) & hash` 计算哈希值对应的桶索引。
- **如果该桶为空**，直接创建一个 `Node` 作为 `tab[i]`。
- **如果该桶不为空**，进入 **冲突处理逻辑**。

---

### **3. 处理哈希冲突**

如果目标桶位 `tab[i]` **已有元素**，说明发生哈希冲突，需要进行处理。

```java
Node<K,V> e; K k;
if (p.hash == hash &&
    ((k = p.key) == key || (key != null && key.equals(k))))
    e = p;
```
- **第一种情况**：`p` 的 `key` 与新 `key` 相同（`hash` 和 `equals` 都匹配）。
  - 说明 `key` 已存在，直接更新值。

---

#### **3.1 处理红黑树节点**

```java
else if (p instanceof TreeNode)
    e = ((TreeNode<K,V>)p).putTreeVal(this, tab, hash, key, value);
```
- **第二种情况**：如果 `p` 是 `TreeNode`（即该桶已转换为红黑树）。
  - 调用 `putTreeVal()` 处理树节点的插入。

---

#### **3.2 处理链表节点**

```java
else {
    for (int binCount = 0; ; ++binCount) {
        if ((e = p.next) == null) {
            p.next = newNode(hash, key, value, null);
            if (binCount >= TREEIFY_THRESHOLD - 1) // -1 for 1st
                treeifyBin(tab, hash);
            break;
        }
        if (e.hash == hash &&
            ((k = e.key) == key || (key != null && key.equals(k))))
            break;
        p = e;
    }
}
```
- **第三种情况**：如果 `p` 是链表：
  - 遍历链表，检查 `key` 是否已存在：
    - **如果找到相同 `key`**，直接 `break`，后面更新值。
    - **如果 `key` 不存在**，在链表尾部创建新节点。
  - **链表长度超过 `TREEIFY_THRESHOLD`（默认8）**：
    - 调用 `treeifyBin()` 将链表转换为红黑树，提高查找效率。

---

### **4. 处理已存在的 `key`**

如果 `key` 已存在：
```java
if (e != null) { // existing mapping for key
    V oldValue = e.value;
    if (!onlyIfAbsent || oldValue == null)
        e.value = value;
    afterNodeAccess(e);
    return oldValue;
}
```
- `onlyIfAbsent = false`，允许更新值，直接 `e.value = value`。
- 返回旧值。

---

### **5. 维护 `HashMap` 状态**

如果是新插入：
```java
++modCount;
if (++size > threshold)
    resize();
afterNodeInsertion(evict);
```
- **增加 `modCount`**（结构性修改次数）。
- **检查是否超过扩容阈值**，如果 `size > threshold`，则扩容。
- **触发 `afterNodeInsertion(evict)`**，`LinkedHashMap` 会用到。

---

### **总结**

#### **插入流程**

1. **计算哈希值**，确定桶索引 `i = (n - 1) & hash`。
2. **如果桶为空**，直接插入新节点。
3. **如果桶不为空（哈希冲突）**：
   - 如果是相同 `key`，更新 `value`。
   - 如果是红黑树，调用 `putTreeVal()`。
   - 如果是链表，遍历链表插入：
     - 若 `key` 存在，更新 `value`。
     - 若 `key` 不存在，插入新节点，并判断是否转换为红黑树。
4. **如果 `size > threshold`，则扩容**。

#### **优化点**

- **懒初始化**：首次插入时才创建 `table`。
- **链表转红黑树**：提升大数量级情况下的查找效率（`O(n) → O(log n)`）。
- **负载因子 + 扩容**：保持 `HashMap` 效率。

这样，`HashMap` 既保证了 **插入的高效性**，又在 **哈希冲突** 时采用 **链表 + 红黑树** 提升查询效率。



话说hashmap的链表转化为红黑树不是要整个map长度大于64才会执行吗，否则先扩容，但是代码里为什么没有？

## `treeifyBin()` 方法

你问得很好，`HashMap` 在 **链表转红黑树** (`treeifyBin()`) 时，确实有一个 **前置条件**：  
如果 `table.length < MIN_TREEIFY_CAPACITY (64)`，**不会直接转换为红黑树，而是先扩容**。  
但在 `putVal()` 代码里，确实没有明确看到这个逻辑，这是因为 **这个检查被封装在 `treeifyBin()` 方法里**。

---

### **1. `treeifyBin()` 方法**

在 `putVal()` 代码里，当链表长度达到 `TREEIFY_THRESHOLD - 1` 时，会调用：
```java
treeifyBin(tab, hash);
```
让我们看看 `treeifyBin()` 方法的源码：
```java
final void treeifyBin(Node<K,V>[] tab, int hash) {
    int n, index; Node<K,V> e;
    if (tab == null || (n = tab.length) < MIN_TREEIFY_CAPACITY)
        resize();  // *** 先扩容，而不是直接转红黑树 ***
    else {
        // 进行红黑树转换
        index = (n - 1) & hash;
        e = tab[index];
        if (e != null) {
            TreeNode<K,V> hd = null, tl = null;
            do {
                TreeNode<K,V> p = replacementTreeNode(e, null);
                if (tl == null)
                    hd = p;
                else {
                    p.prev = tl;
                    tl.next = p;
                }
                tl = p;
            } while ((e = e.next) != null);
            if ((tab[index] = hd) != null)
                hd.treeify(tab);
        }
    }
}
```
#### **关键点**

1. **`if (tab.length < MIN_TREEIFY_CAPACITY (64))`**  
   - 先 `resize()`，即 **扩容，而不是转红黑树**。
   - 这是 **优先扩容，而不是立即转换红黑树** 的关键逻辑！
   
2. **否则，才真正执行链表转红黑树**
   - 遍历链表，构建 `TreeNode`（双向链表）。
   - 调用 `treeify(tab)` 转换成红黑树。

---

### **2. `putVal()` 里为什么没有 `table.length < 64` 的检查？**

这是因为：
- `putVal()` 只是在 **链表长度达到阈值** (`TREEIFY_THRESHOLD = 8`) 时调用 `treeifyBin()`。
- **是否真的转换红黑树，取决于 `treeifyBin()`**：
  - **如果 `table.length < 64`，调用 `resize()` 先扩容。**
  - **如果 `table.length >= 64`，才进行红黑树转换。**

所以，在 `putVal()` 里，你不会看到 `table.length < 64` 这个检查，它被隐藏在 `treeifyBin()` 里面。

---

### **3. `resize()` 是否一定会让 table 变大？**

`resize()` 并不一定会扩大 `table.length`，因为：
- 如果 `size` **没有超过 `threshold`**，则 `resize()` 可能不会触发扩容。
- 但如果 `size > threshold`，那么 `resize()` **会将 `table.length` 扩大到当前的 2 倍**。

当 `table.length` **达到 64** 之后，链表长度仍然超标 (`>= 8`)，**才会真正转换为红黑树**。

---

### **4. 代码逻辑总结**

1. **当链表长度达到 8** (`TREEIFY_THRESHOLD`)：
   - `putVal()` 调用 `treeifyBin()`。
2. **在 `treeifyBin()` 里检查 `table.length`**：
   - **如果 `table.length < 64`** → 先 `resize()` 扩容。
   - **如果 `table.length >= 64`** → 进行红黑树转换。

---

### **5. 例子**

假设 `table.length = 32`，某个桶的链表长度达到 8：
- `putVal()` 调用 `treeifyBin()`。
- `treeifyBin()` 发现 `table.length = 32 < 64`，调用 `resize()` **先扩容到 64**。
- **扩容完成后，链表可能被重新分布到不同的桶**，长度可能变短，不再需要转换红黑树。
- 如果扩容后 **链表仍然达到 8**，再 `treeifyBin()`，**这次会真正转换为红黑树**。

---

### **6. 结论**

- **`putVal()` 里没有 `table.length < 64` 的检查**，因为这个逻辑在 `treeifyBin()` 里处理了。
- **先扩容 (`resize()`)，再决定是否转红黑树**，避免不必要的红黑树转换，减少性能开销。
- **只有 `table.length >= 64` 且链表长度仍然超标**，才会真正转换为红黑树。

希望这个解析能帮到你！💡

我发现扩容之后并没有进行重新的插入啊，怎么回事？还有你说resize()不一定变化table.length，这又是怎么回事？

## resize()方法解析

你的观察很细致，**扩容后确实需要重新插入**，但这部分逻辑是隐藏在 `resize()` 里的，并不是显式地在 `putVal()` 里看到的。同时，`resize()` 不一定总是增加 `table.length`，这取决于 `size` 和 `threshold` 的关系。我们一个个来看。  

---

### **1. `resize()` 之后有没有重新插入？**

有的！我们来看 `resize()` 方法的核心逻辑：
```java
final Node<K,V>[] resize() {
    Node<K,V>[] oldTab = table;
    int oldCap = (oldTab == null) ? 0 : oldTab.length;
    int oldThr = threshold;
    int newCap, newThr = 0;

    if (oldCap > 0) {
        if (oldCap >= MAXIMUM_CAPACITY) {
            threshold = Integer.MAX_VALUE;
            return oldTab;
        }
        newCap = oldCap << 1;  // **容量翻倍**
        if (newCap < MAXIMUM_CAPACITY && oldCap >= DEFAULT_INITIAL_CAPACITY)
            newThr = oldThr << 1; // **阈值也翻倍**
    } else if (oldThr > 0) { 
        newCap = oldThr;
    } else { 
        newCap = DEFAULT_INITIAL_CAPACITY;
        newThr = (int)(DEFAULT_LOAD_FACTOR * DEFAULT_INITIAL_CAPACITY);
    }

    if (newThr == 0) {
        float ft = (float)newCap * loadFactor;
        newThr = (newCap < MAXIMUM_CAPACITY && ft < (float)MAXIMUM_CAPACITY ?
                  (int)ft : Integer.MAX_VALUE);
    }
    threshold = newThr;
    
    @SuppressWarnings({"rawtypes","unchecked"})
    Node<K,V>[] newTab = (Node<K,V>[])new Node[newCap];
    table = newTab;

    if (oldTab != null) {  // **迁移旧数据**
        for (int j = 0; j < oldCap; ++j) {
            Node<K,V> e;
            if ((e = oldTab[j]) != null) {
                oldTab[j] = null;
                if (e.next == null)
                    newTab[e.hash & (newCap - 1)] = e;  // **只有一个节点，直接放入新表**
                else if (e instanceof TreeNode)
                    ((TreeNode<K,V>)e).split(this, newTab, j, oldCap);
                else { 
                    Node<K,V> loHead = null, loTail = null;
                    Node<K,V> hiHead = null, hiTail = null;
                    Node<K,V> next;
                    do {
                        next = e.next;
                        if ((e.hash & oldCap) == 0) {
                            if (loTail == null)
                                loHead = e;
                            else
                                loTail.next = e;
                            loTail = e;
                        } else {
                            if (hiTail == null)
                                hiHead = e;
                            else
                                hiTail.next = e;
                            hiTail = e;
                        }
                    } while ((e = next) != null);
                    
                    if (loTail != null) {
                        loTail.next = null;
                        newTab[j] = loHead;
                    }
                    if (hiTail != null) {
                        hiTail.next = null;
                        newTab[j + oldCap] = hiHead;  
                    }
                }
            }
        }
    }
    return newTab;
}
```

#### **数据迁移的逻辑**

- **扩容（`newCap = oldCap << 1`）**：
  - `table.length` **翻倍**。
  - `threshold` **也翻倍**。
- **重新分配数据到 `newTab`**：
  - **如果某个桶只有一个元素，直接放入新表。**
  - **如果是红黑树，调用 `split()` 处理。**
  - **如果是链表，采用**「高低位拆分」**策略（见下面解析）。**

---

### **2. 旧数据如何分布到新表？**

看这个逻辑：
```java
if ((e.hash & oldCap) == 0) {  
    if (loTail == null) loHead = e;
    else loTail.next = e;
    loTail = e;
} else {
    if (hiTail == null) hiHead = e;
    else hiTail.next = e;
    hiTail = e;
}
```
- 这个 `if ((e.hash & oldCap) == 0)` **用来判断是否需要换桶**：
  - 如果 `hash & oldCap == 0`，元素 **保留原位置**（低位桶）。
  - 否则，元素 **移动到 `oldCap + index` 位置**（高位桶）。

#### **举个例子**

假设 `oldCap = 16`，那么：
- **元素的 `hash & 16` 结果**：
  - 如果是 `0`，则还是在 **原索引位置**。
  - 如果是 `1`，则被放到 **新的索引位置 `原索引 + 16`**。

这样扩容的 **时间复杂度是 O(n)**，而不是 O(n²)。

---

### **3. `resize()` 真的会改变 `table.length` 吗？**

不一定。主要取决于 `oldCap` 和 `threshold`：
- **如果 `table.length == 0`，那么会初始化 `table.length = 16`。**
- **如果 `table.length >= 64` 并且没有达到 `threshold`，可能不会扩容**。
- **如果 `table.length >= MAXIMUM_CAPACITY (1<<30)`，不会再扩容**，`threshold` 设为 `Integer.MAX_VALUE`。

所以：
- 绝大多数情况下，`resize()` **会** 扩容（`table.length *= 2`）。
- 但某些情况下 **不会变大**，比如 `table.length` 已经足够大，或者 `threshold` 还没超。

---

### **4. 总结**

✅ **扩容后数据会重新插入新表**，只是这个逻辑在 `resize()` 里，而不是 `putVal()` 里。  
✅ **数据重新分配** 采用 **低高位拆分法**，避免 O(n²) 复制开销。  
✅ **`resize()` 不一定总会扩容**，`table.length` 可能保持不变，具体取决于 `size` 和 `threshold`。  

希望这些能帮到你！💡



## resize()方法解析代码篇

`resize()` 方法是 **`HashMap` 扩容**的核心逻辑，它会在 **元素数量超过阈值 (`threshold`) 时触发**。它的作用是：
1. **确定新的容量 (`newCap`) 和新的阈值 (`newThr`)**。
2. **创建新的 `table` 数组**。
3. **重新分配旧数据到新表**。

我们从**逻辑**和**代码**两方面详细解析。

---

### **1. 变量解释**

```java
Node<K,V>[] oldTab = table;       // 旧的哈希表
int oldCap = (oldTab == null) ? 0 : oldTab.length;  // 旧表容量
int oldThr = threshold;           // 旧的扩容阈值
int newCap, newThr = 0;           // 新的容量和新的扩容阈值
```
- `oldTab`：当前的哈希桶数组。
- `oldCap`：当前 `table` 的大小（桶的个数）。
- `oldThr`：当前扩容阈值 (`threshold`)，即触发扩容的元素个数。
- `newCap` & `newThr`：新哈希表的容量和新的扩容阈值（稍后计算）。

---

### **2. 计算新容量和新阈值**

```java
if (oldCap > 0) {
    if (oldCap >= MAXIMUM_CAPACITY) {  // 超过最大容量，直接不再扩容
        threshold = Integer.MAX_VALUE;
        return oldTab;
    }
    else if ((newCap = oldCap << 1) < MAXIMUM_CAPACITY &&
             oldCap >= DEFAULT_INITIAL_CAPACITY)
        newThr = oldThr << 1; // 阈值翻倍
}
```
- **如果 `oldCap > 0`（已有哈希桶）**
  - **超过 `MAXIMUM_CAPACITY (1<<30)`，不再扩容**，防止 `OutOfMemoryError`。
  - **否则容量翻倍** (`newCap = oldCap * 2`)，并且 **如果 `oldCap >= 16`，则 `threshold` 也翻倍** (`newThr = oldThr * 2`)。

---

#### **如果 `table` 为空怎么办？**

```java
else if (oldThr > 0) // 之前的容量信息存储在 threshold 里
    newCap = oldThr;
else { // 既没有 oldCap 也没有 oldThr，说明是第一次初始化
    newCap = DEFAULT_INITIAL_CAPACITY;  // 默认16
    newThr = (int)(DEFAULT_LOAD_FACTOR * DEFAULT_INITIAL_CAPACITY);  // 16 * 0.75 = 12
}
```
- 如果 `table` 还未初始化：
  - `newCap = DEFAULT_INITIAL_CAPACITY (16)`
  - `newThr = 16 * 0.75 = 12`（默认负载因子是 0.75）

---

#### **计算新的阈值**

```java
if (newThr == 0) {
    float ft = (float)newCap * loadFactor;
    newThr = (newCap < MAXIMUM_CAPACITY && ft < (float)MAXIMUM_CAPACITY ?
              (int)ft : Integer.MAX_VALUE);
}
threshold = newThr;
```
- 计算新的 `threshold`：
  - `newThr = newCap * loadFactor`。
  - **如果 `newCap` 过大（> `MAXIMUM_CAPACITY`），直接设为 `Integer.MAX_VALUE`**。

---

### **3. 创建新表**

```java
@SuppressWarnings({"rawtypes","unchecked"})
Node<K,V>[] newTab = (Node<K,V>[])new Node[newCap];
table = newTab;
```
- 创建新的哈希桶数组 `newTab`，大小为 `newCap`。
- 更新 `table` 指向 `newTab`。

---

### **4. 迁移旧数据到新表**

```java
if (oldTab != null) {  // 旧表非空，需要迁移数据
    for (int j = 0; j < oldCap; ++j) {
        Node<K,V> e;
        if ((e = oldTab[j]) != null) { // 该桶有元素
            oldTab[j] = null;
```
- 遍历 `oldTab`，将每个桶的元素搬到 `newTab`。

---

#### **4.1 直接搬迁的情况**

```java
if (e.next == null)
    newTab[e.hash & (newCap - 1)] = e;
```
- **如果该桶里只有一个节点，直接放入 `newTab` 对应索引**。

---

#### **4.2 处理红黑树**

```java
else if (e instanceof TreeNode)
    ((TreeNode<K,V>)e).split(this, newTab, j, oldCap);
```
- **如果是红黑树，调用 `split()` 进行拆分**（`TreeNode` 有单独的处理逻辑）。

---

#### **4.3 处理链表：高低位拆分**

```java
else { // 处理链表
    Node<K,V> loHead = null, loTail = null;
    Node<K,V> hiHead = null, hiTail = null;
    Node<K,V> next;
    do {
        next = e.next;
        if ((e.hash & oldCap) == 0) {  // 低位分支
            if (loTail == null)
                loHead = e;
            else
                loTail.next = e;
            loTail = e;
        }
        else {  // 高位分支
            if (hiTail == null)
                hiHead = e;
            else
                hiTail.next = e;
            hiTail = e;
        }
    } while ((e = next) != null);
```
**拆分策略**：
- **`e.hash & oldCap == 0` → 低位桶，保留原索引**。
- **否则 → 高位桶，移动到 `j + oldCap` 位置**。

---

#### **4.4 重新连接拆分后的链表**

```java
if (loTail != null) {
    loTail.next = null;
    newTab[j] = loHead;
}
if (hiTail != null) {
    hiTail.next = null;
    newTab[j + oldCap] = hiHead;
}
```
- **低位链表** 继续放在 `newTab[j]`。
- **高位链表** 移到 `newTab[j + oldCap]`。

---

### **5. `resize()` 返回新表**

```java
return newTab;
```
- **扩容完成，返回新的哈希桶数组 `newTab`**。

---

### **总结**

| 步骤                | 主要逻辑                                                     |
| ------------------- | ------------------------------------------------------------ |
| 1. 计算新容量和阈值 | 容量翻倍 (`newCap = oldCap * 2`)，阈值翻倍 (`newThr = oldThr * 2`) |
| 2. 创建新哈希桶数组 | `newTab = new Node[newCap]`                                  |
| 3. 遍历旧桶数组     | 处理每个 `oldTab[j]`                                         |
| 4. 迁移数据         | ① 单节点直接放入 ② 红黑树调用 `split()` ③ 链表拆分高低位     |
| 5. 返回新表         | `return newTab;`                                             |

#### **优化点**

- **低高位拆分法**：避免重新计算 `hash`，提高效率。
- **容量翻倍**：减少频繁 `rehash`，降低 `resize()` 触发频率。

---

### **Q&A**

#### ❶ `resize()` 为什么不一定改变 `table.length`？

- **如果 `oldCap = 0`（未初始化），则 `newCap = oldThr`**。
- **如果 `table.length >= MAXIMUM_CAPACITY`，不会扩容**。

#### ❷ `resize()` 为什么扩容后不重新插入？

- **其实是重新分配了，只是没有重新计算 `hash`**。
- **高低位拆分法** 让元素只需要**在原索引或 `j + oldCap` 之间移动**，无需重新 `hash`，提高性能。

---

这就是 `resize()` 方法的详细解析，希望对你有所帮助！🚀





## 为什么逐步扩容而不是一次性resize

### **为什么 `resize()` 可能会被多次调用，而不是一次扩容到合适大小？**

在 `HashMap` 中，`resize()` 主要是在 `putVal()` 方法中触发的，每次扩容都会 **容量翻倍**，而不会一次性扩容到 "最终合适的大小"。这背后的原因可以从以下几个方面来理解：

---

### **1. `resize()` 的触发条件**
`resize()` 主要在以下情况下触发：
- **元素数量超过 `threshold`**（即 `size > threshold`）。
- **`putVal()` 检测到需要扩容**（例如 `TREEIFY_THRESHOLD` 影响）。
- **初次使用 `HashMap` 时**（`table` 为空，需要初始化）。

但是，`resize()` 只是 **单次调用会扩容 2 倍**，不会自动计算 "最终合适的大小"。

---

### **2. 逐步扩容 vs. 一次性扩容**
你可能会疑惑，为什么 `HashMap` 不在第一次扩容时直接 **计算需要的最终大小**，而是采用 **按需逐步扩容** 的方式？

#### **原因 1：减少内存浪费**
如果一次性扩容到 **最终可能需要的大小**，会出现以下问题：
- 可能 **短时间内不需要那么大的空间**，导致内存浪费。
- 过大的 `table` 会增加 **CPU 缓存未命中（Cache Miss）** 的概率，影响性能。

而 **逐步扩容（翻倍）** 能保证 `HashMap` 的 **空间利用率更高**，避免浪费。

#### **原因 2：降低 `rehash` 成本**
扩容时，`HashMap` 需要 **重新分配数组，并重新计算所有元素的位置**（即 `rehash` 过程）。如果一次性扩容到一个很大的值：
- `rehash` 的计算量会非常大，导致 `CPU` 开销上升。
- 会导致 GC（垃圾回收）压力变大，特别是 **老年代（Old Generation）** 分配内存时容易触发 Full GC。

因此，**逐步扩容，每次扩容 2 倍，可以减少 `rehash` 操作的压力**，提升 **整体吞吐量**。

#### **原因 3：与负载因子 (`loadFactor`) 结合优化性能**
`HashMap` 采用 **负载因子（默认 0.75）** 控制扩容，即：
\[
\text{threshold} = \text{capacity} \times \text{loadFactor}
\]
- 负载因子设为 0.75，是为了 **在空间和性能之间取得平衡**。
- 逐步扩容的方式可以让 `HashMap` 在 **大部分时间内保持合适的负载**，减少无意义的 `rehash`。

---

### **3. `while` 循环可能多次触发 `resize()`**
在 `putVal()` 方法中，我们可以看到：
```java
if (++size > threshold)
    resize();
```
如果一次 `put()` 操作导致 **元素数量远超 `threshold`**（比如一次性 `put()` 大量元素），就可能 **触发 `resize()` 多次**。

#### **示例：批量插入数据**
假设我们初始化了一个 `HashMap`：
```java
Map<Integer, String> map = new HashMap<>(4);
```
然后，我们插入 20 个元素：
```java
for (int i = 0; i < 20; i++) {
    map.put(i, "value" + i);
}
```
此时 `resize()` 过程如下：
1. 初始 `capacity = 4`，`threshold = 4 × 0.75 = 3`。
2. **插入第 4 个元素** 时，`size = 4 > threshold(3)`，触发 `resize()`：
   - **扩容为 `8`**，`threshold = 8 × 0.75 = 6`。
3. **插入第 7 个元素** 时，`size = 7 > threshold(6)`，再次 `resize()`：
   - **扩容为 `16`**，`threshold = 16 × 0.75 = 12`。
4. **插入第 13 个元素** 时，`size = 13 > threshold(12)`，再次 `resize()`：
   - **扩容为 `32`**，`threshold = 32 × 0.75 = 24`。

这样，`resize()` 触发了 **3 次**。

---

### **4. 为什么不一次性扩容到 20？**
你可能会问，既然最终需要存 20 个元素，为什么不直接扩容到 **大于 20 的大小**（比如 32），而是逐步扩容？

主要有以下几点原因：
1. **初始时并不知道未来会插入多少数据**，如果 `HashMap` 一次性扩容到 **过大的大小**，会造成 **内存浪费**。
2. **逐步扩容降低 `rehash` 带来的计算压力**，避免大规模 `rehash` 造成应用卡顿（特别是大数据量时）。
3. **与负载因子 (`loadFactor`) 保持一致**，避免不必要的 `resize()`，保证 `HashMap` 高效运行。

---

### **总结**
1. `resize()` 采用 **逐步扩容（翻倍策略）**，不会一次性扩容到 "最终合适的大小"，因为：
   - **减少内存浪费**，避免提前分配过大的 `table`。
   - **降低 `rehash` 的计算成本**，避免 `CPU` 计算过载。
   - **结合负载因子优化性能**，避免 `HashMap` 过早或过晚扩容。
2. `resize()` 可能会 **在短时间内被多次触发**，特别是在大量元素插入时。
3. 通过 **逐步扩容，每次翻倍**，`HashMap` 在 **时间复杂度和空间复杂度之间取得了一个平衡**。





## get()方法

### `get(Object key)` 方法解析

```java
public V get(Object key) {
    Node<K,V> e;
    return (e = getNode(key)) == null ? null : e.value;
}
```

这个方法用于从 `HashMap` 中获取指定 `key` 对应的 `value`。它的逻辑很简单：
1. 通过调用 `getNode(key)` 获取 `Node<K, V>`。
2. 如果返回的 `Node` 为空，则返回 `null`。
3. 否则，返回该 `Node` 中存储的 `value`。

---

### `getNode(Object key)` 方法解析

```java
final Node<K,V> getNode(Object key) {
    Node<K,V>[] tab; Node<K,V> first, e; int n, hash; K k;
    if ((tab = table) != null && (n = tab.length) > 0 &&
        (first = tab[(n - 1) & (hash = hash(key))]) != null) {
        if (first.hash == hash && // always check first node
            ((k = first.key) == key || (key != null && key.equals(k))))
            return first;
        if ((e = first.next) != null) {
            if (first instanceof TreeNode)
                return ((TreeNode<K,V>)first).getTreeNode(hash, key);
            do {
                if (e.hash == hash &&
                    ((k = e.key) == key || (key != null && key.equals(k))))
                    return e;
            } while ((e = e.next) != null);
        }
    }
    return null;
}
```

#### **步骤解析**
1. **计算哈希值**
   ```java
   hash = hash(key);
   ```
   这里 `hash(key)` 是对 `key` 计算哈希值的方法，它的具体实现可以在 `HashMap` 类中找到。

2. **确定数组索引**
   ```java
   first = tab[(n - 1) & hash];
   ```
   这里 `(n - 1) & hash` 通过 `hash` 计算出 `key` 在 `table` 数组中的索引（取模操作），然后找到该索引处的第一个 `Node`。

3. **检查索引位置上的第一个 `Node` 是否匹配**
   ```java
   if (first.hash == hash && ((k = first.key) == key || (key != null && key.equals(k))))
       return first;
   ```
   - 先检查 `first` 的哈希值是否和 `key` 的哈希值相等。
   - 然后检查 `first` 的 `key` 是否与查询的 `key` 相等（`==` 或 `equals()`）。

4. **如果第一个 `Node` 不是目标 `Node`，继续遍历链表**
   ```java
   if ((e = first.next) != null) {
   ```
   - 如果 `first.next != null`，说明发生了哈希冲突，`key` 可能存储在链表或红黑树中。

5. **如果是 `TreeNode`（红黑树），使用 `getTreeNode()` 查找**
   ```java
   if (first instanceof TreeNode)
       return ((TreeNode<K,V>)first).getTreeNode(hash, key);
   ```
   - `TreeNode` 是 `HashMap` 在链表长度超过 `TREEIFY_THRESHOLD`（默认 8）时转换的红黑树结构。
   - 如果当前 `first` 是 `TreeNode`，就用红黑树的 `getTreeNode()` 方法查找。

6. **遍历链表查找**
   ```java
   do {
       if (e.hash == hash &&
           ((k = e.key) == key || (key != null && key.equals(k))))
           return e;
   } while ((e = e.next) != null);
   ```
   - 继续遍历该索引处的链表。
   - 依次检查 `e.hash` 和 `e.key` 是否匹配。
   - 如果找到了，就返回 `Node<K, V>`。

7. **找不到，返回 `null`**
   ```java
   return null;
   ```

---

### **总结**
- `get(key)` 只是 `getNode(key)` 的一个包装，最终调用 `getNode(key)` 来找到 `Node<K,V>` 并返回 `value`。
- `getNode(key)` 通过 **哈希寻址** 找到 `table` 数组中的槽位：
  - **如果槽位上的第一个节点匹配**，直接返回。
  - **如果发生哈希冲突（链表或红黑树）**：
    - 如果是 **红黑树**，调用 `getTreeNode()`。
    - 如果是 **链表**，遍历查找匹配的 `Node`。
- **时间复杂度**：
  - **O(1)**：如果 `table` 结构良好，哈希冲突少，通常可以直接访问。
  - **O(logN)**：如果使用了 **红黑树**，查找效率为 `logN`。
  - **O(N)**：如果存在严重的哈希冲突，链表长度很长，查找效率最坏可达 `N`。

整体上，这段代码体现了 `HashMap` 在 **查找数据** 时的高效性，同时也展现了其 **如何处理哈希冲突** 的逻辑。



# HashTable**线程安全**

### **Java 中的 `Hashtable` 详解**

`Hashtable` 是 Java 早期提供的**线程安全**的键值映射（哈希表）实现，它和 `HashMap` 类似，但有一些重要的不同点。本文将详细介绍 `Hashtable` 的特性、数据结构、常用方法、与 `HashMap` 的对比以及适用场景。



| 关键点         | 说明                                            |
| -------------- | ----------------------------------------------- |
| **线程安全**   | `Hashtable` 使用 `synchronized`，但同步方式低效 |
| **数据结构**   | 数组 + 链表（JDK 1.8 及之前没有红黑树优化）     |
| **适用场景**   | 早期 Java 代码或少量线程竞争的环境              |
| **不推荐使用** | 现代 Java 多使用 `ConcurrentHashMap` 替代       |

在大多数情况下，`Hashtable` 早已被 `ConcurrentHashMap` 取代，后者采用 **分段锁（JDK 1.7）或 CAS（JDK 1.8）**，在多线程环境下有更好的性能。如果你仍然在使用 `Hashtable`，建议考虑迁移到 `ConcurrentHashMap`！ 🚀

---

### **1. `Hashtable` 的基本概述**
| 特性                 | 说明                                                         |
| -------------------- | ------------------------------------------------------------ |
| **线程安全**         | 内部使用 `synchronized` 进行同步，适用于多线程环境。         |
| **无 `null` 键和值** | `Hashtable` 不允许 `null` 作为键或值。                       |
| **底层数据结构**     | JDK 1.8 及以前使用**数组 + 链表**，没有红黑树优化（不像 `HashMap`）。 |
| **默认初始容量**     | 默认 **11**（`HashMap` 是 16），扩容时变为 `2 * n + 1`（奇数）。 |
| **遍历方式**         | `Enumeration<K>` 或 `Iterator<K>`，但 `Iterator<K>` 不是 **fail-fast**。 |
| **实现接口**         | `Map<K,V>`、`Cloneable`、`Serializable`。                    |

---

### **2. `Hashtable` 的数据结构**
`Hashtable` 使用 **数组 + 链表** 作为底层存储结构，每个数组元素是一个 `Entry`（键值对），`Entry` 之间用链表连接来处理哈希冲突。

```java
class Entry<K,V> {
    final int hash;   // 哈希值
    final K key;      // 键
    V value;          // 值
    Entry<K,V> next;  // 指向下一个Entry（链表）
}
```

当发生哈希冲突时，新的 `Entry` 会被**插入到链表头部**（不同于 `HashMap` 的尾插法），从而保持 `Hashtable` 的行为一致。

---

### **3. `Hashtable` 的重要方法**
#### **（1）构造方法**
| 构造方法                                           | 说明                            |
| -------------------------------------------------- | ------------------------------- |
| `Hashtable()`                                      | 默认容量 `11`，负载因子 `0.75`  |
| `Hashtable(int initialCapacity)`                   | 指定初始容量                    |
| `Hashtable(int initialCapacity, float loadFactor)` | 指定初始容量和负载因子          |
| `Hashtable(Map<? extends K, ? extends V> m)`       | 通过已有 `Map` 构造 `Hashtable` |

---

#### **（2）增删改查**
| 方法                          | 说明                                      |
| ----------------------------- | ----------------------------------------- |
| `put(K key, V value)`         | **添加/更新键值对**，不允许 `null` 键和值 |
| `get(Object key)`             | 获取指定 `key` 对应的值                   |
| `remove(Object key)`          | 删除 `key`                                |
| `containsKey(Object key)`     | 是否包含 `key`                            |
| `containsValue(Object value)` | 是否包含 `value`                          |
| `size()`                      | 返回键值对数量                            |
| `isEmpty()`                   | 判断是否为空                              |

**示例**：
```java
Hashtable<Integer, String> table = new Hashtable<>();
table.put(1, "Java");
table.put(2, "Python");
System.out.println(table.get(1)); // 输出 Java
table.remove(2);
```

---

#### **（3）遍历**
`Hashtable` 允许两种遍历方式：
##### **① 使用 `Enumeration`（老方法）**
```java
Enumeration<Integer> keys = table.keys();
while (keys.hasMoreElements()) {
    Integer key = keys.nextElement();
    System.out.println(key + " -> " + table.get(key));
}
```

##### **② 使用 `entrySet()` 迭代**
```java
for (Map.Entry<Integer, String> entry : table.entrySet()) {
    System.out.println(entry.getKey() + " -> " + entry.getValue());
}
```

---

#### **（4）线程安全**
由于 `Hashtable` 的方法都使用 `synchronized` 修饰，因此**多个线程访问时不会发生数据不一致**。  
但 `Hashtable` 的同步是**方法级别的**，并发性能较低。

**示例（线程安全）**：
```java
Hashtable<Integer, String> table = new Hashtable<>();
ExecutorService executor = Executors.newFixedThreadPool(3);

for (int i = 0; i < 3; i++) {
    executor.submit(() -> {
        for (int j = 0; j < 10; j++) {
            table.put(j, Thread.currentThread().getName());
        }
    });
}
executor.shutdown();
```

> 由于 `synchronized` 是方法级别的锁，在高并发情况下，`ConcurrentHashMap` 更合适！

---

### **4. `Hashtable` vs `HashMap`**
| 对比项                | `Hashtable`                | `HashMap`                  |
| --------------------- | -------------------------- | -------------------------- |
| **线程安全**          | 是，使用 `synchronized`    | 否，非线程安全             |
| **允许 `null` 键/值** | 不允许 `null`              | 允许 `null` 键和 `null` 值 |
| **默认初始容量**      | `11`                       | `16`                       |
| **扩容方式**          | `capacity * 2 + 1`         | `capacity * 2`             |
| **遍历方式**          | `Enumeration` / `Iterator` | `Iterator`（fail-fast）    |
| **性能**              | 低（方法级同步）           | 高（非同步）               |
| **适用于**            | 多线程环境（低并发）       | 单线程环境                 |

**结论**：
- **单线程场景**：优先使用 `HashMap`。
- **多线程场景**：
  - 低并发：`Hashtable`（但是不推荐）。
  - 高并发：`ConcurrentHashMap`（分段锁，性能更好）。

---

### **5. `Hashtable` 在 Java 代码中的应用**
#### **（1）简单缓存**
```java
class Cache {
    private Hashtable<String, String> cache = new Hashtable<>();

    public void put(String key, String value) {
        cache.put(key, value);
    }

    public String get(String key) {
        return cache.get(key);
    }
}
```

#### **（2）线程安全的 `Properties` 继承自 `Hashtable`**
Java 中的 `Properties` 类（用于存储配置文件）**继承自 `Hashtable`**，因此也是线程安全的：
```java
Properties properties = new Properties();
properties.setProperty("username", "admin");
properties.setProperty("password", "123456");

System.out.println(properties.getProperty("username")); // 输出 admin
```

---

### **6. `Hashtable` 的缺点**
1. **同步方式低效**：方法级 `synchronized`，影响性能。
2. **不能存 `null`**：使用时需额外判断 `null` 值，可能不够灵活。
3. **数据结构老旧**：没有红黑树优化，查询性能不如 `HashMap`。

---

### **7. 总结**
| 关键点         | 说明                                            |
| -------------- | ----------------------------------------------- |
| **线程安全**   | `Hashtable` 使用 `synchronized`，但同步方式低效 |
| **数据结构**   | 数组 + 链表（JDK 1.8 及之前没有红黑树优化）     |
| **适用场景**   | 早期 Java 代码或少量线程竞争的环境              |
| **不推荐使用** | 现代 Java 多使用 `ConcurrentHashMap` 替代       |

在大多数情况下，`Hashtable` 早已被 `ConcurrentHashMap` 取代，后者采用 **分段锁（JDK 1.7）或 CAS（JDK 1.8）**，在多线程环境下有更好的性能。如果你仍然在使用 `Hashtable`，建议考虑迁移到 `ConcurrentHashMap`！ 🚀





# ConcurrentHashMap

我自己用的是1.8之后的CHM。



## 构造方法

### **解读 `ConcurrentHashMap` 构造方法**

`ConcurrentHashMap` 的构造方法如下所示：

```java
public ConcurrentHashMap(int initialCapacity,
                         float loadFactor, int concurrencyLevel) {
    if (!(loadFactor > 0.0f) || initialCapacity < 0 || concurrencyLevel <= 0)
        throw new IllegalArgumentException();
    if (initialCapacity < concurrencyLevel)   // Use at least as many bins
        initialCapacity = concurrencyLevel;   // as estimated threads
    long size = (long)(1.0 + (long)initialCapacity / loadFactor);
    int cap = (size >= (long)MAXIMUM_CAPACITY) ?
        MAXIMUM_CAPACITY : tableSizeFor((int)size);
    this.sizeCtl = cap;
}
```

这个构造方法用于初始化一个并发哈希表，接受三个参数：
- `initialCapacity`: 初始容量（期望的桶数）。
- `loadFactor`: 加载因子，用于控制哈希表的扩容阈值。
- `concurrencyLevel`: 并发级别，即预计的并发线程数。

### **详细解读**

#### **1. 参数检查**
```java
if (!(loadFactor > 0.0f) || initialCapacity < 0 || concurrencyLevel <= 0)
    throw new IllegalArgumentException();
```
首先，构造方法检查了传入参数是否符合要求：
- `loadFactor` 必须大于 0。
- `initialCapacity` 必须大于或等于 0。
- `concurrencyLevel` 必须大于 0。

如果不满足这些条件，抛出 `IllegalArgumentException`。

#### **2. 计算初始容量**
```java
if (initialCapacity < concurrencyLevel)   // Use at least as many bins
    initialCapacity = concurrencyLevel;   // as estimated threads
```
接下来，构造方法检查了初始容量与并发级别的关系。因为在并发环境中，每个线程都会访问 `ConcurrentHashMap` 的不同部分，**需要至少和线程数一样的桶**。如果 `initialCapacity` 小于 `concurrencyLevel`，那么将 `initialCapacity` 调整为 `concurrencyLevel`。这样保证哈希表有足够的桶来处理并发的线程数。

#### **3. 计算哈希表的容量**
```java
long size = (long)(1.0 + (long)initialCapacity / loadFactor);
```
`ConcurrentHashMap` 的容量计算公式：
\[
\text{size} = 1.0 + \frac{\text{initialCapacity}}{\text{loadFactor}}
\]
这个公式的目的是计算出在给定 `initialCapacity` 和 `loadFactor` 的情况下，哈希表的**理想容量**。`loadFactor` 定义了哈希表的扩容阈值。此时的 `size` 值实际上表示哈希表将会达到的**容量阈值**。

例如，如果初始容量是 16，加载因子是 0.75，那么：
\[
size = 1.0 + \frac{16}{0.75} \approx 22.33
\]
为了确保容量不会过小，最终计算结果会被用来确定哈希表的实际容量。

#### **4. 调整为合适的容量**
```java
int cap = (size >= (long)MAXIMUM_CAPACITY) ?
    MAXIMUM_CAPACITY : tableSizeFor((int)size);
```
计算得出的容量 `size` 可能会超出最大容量。`MAXIMUM_CAPACITY` 是 `ConcurrentHashMap` 的最大容量限制（通常是 2^30）。如果 `size` 大于 `MAXIMUM_CAPACITY`，那么容量将被限制为 `MAXIMUM_CAPACITY`，否则会通过 `tableSizeFor()` 方法调整为 **最接近的 2 的幂次方**。

`tableSizeFor()` 是一个辅助方法，它根据给定的 `size` 调整为 **2 的幂次方**，因为哈希表的容量通常是 2 的幂次方，这样可以使哈希操作更高效。

#### **5. 设置 `sizeCtl`**
```java
this.sizeCtl = cap;
```
`sizeCtl` 是 `ConcurrentHashMap` 内部用于控制扩容的一个变量，它在初始化时设置为计算出的 `cap`。这个值在 `ConcurrentHashMap` 中非常重要，用于指示当前哈希表的容量阈值。

`sizeCtl` 实际上控制了哈希表的初始容量、扩容时机以及并发度，它决定了哈希表的行为和性能。

---

### **总结**
- `ConcurrentHashMap` 构造方法首先检查了传入参数的有效性，确保它们符合预期。
- 如果 `initialCapacity` 小于 `concurrencyLevel`，会将 `initialCapacity` 调整为并发级别，以确保每个线程有足够的桶来处理。
- 根据 `initialCapacity` 和 `loadFactor` 计算出期望的哈希表容量 `size`，然后通过 `tableSizeFor()` 方法调整为最接近的 2 的幂次方，以便更高效地进行哈希。
- 最后，初始化 `sizeCtl` 以控制哈希表的容量阈值，影响后续的扩容逻辑。

通过这些操作，`ConcurrentHashMap` 能够在并发环境下合理地分配容量并确保高效的性能。



## **`put` 方法与 `putVal` 方法解析**

#### **`put(K key, V value)` 方法**

```java
public V put(K key, V value) {
    return putVal(key, value, false);
}
```

`put` 方法是 `ConcurrentHashMap` 中用于插入或更新键值对的一个高层封装方法。它调用了 `putVal` 方法，并将 `onlyIfAbsent` 参数设为 `false`，意味着它允许更新已存在的键的值。

#### **`putVal(K key, V value, boolean onlyIfAbsent)` 方法**

```java
final V putVal(K key, V value, boolean onlyIfAbsent) {
    if (key == null || value == null) throw new NullPointerException();
    int hash = spread(key.hashCode());
    int binCount = 0;
    for (Node<K,V>[] tab = table;;) {
        Node<K,V> f; int n, i, fh; K fk; V fv;
        if (tab == null || (n = tab.length) == 0)
            tab = initTable();
        else if ((f = tabAt(tab, i = (n - 1) & hash)) == null) {
            if (casTabAt(tab, i, null, new Node<K,V>(hash, key, value)))
                break;                   // no lock when adding to empty bin
        }
        else if ((fh = f.hash) == MOVED)
            tab = helpTransfer(tab, f);
        else if (onlyIfAbsent // check first node without acquiring lock
                 && fh == hash
                 && ((fk = f.key) == key || (fk != null && key.equals(fk)))
                 && (fv = f.val) != null)
            return fv;
        else {
            V oldVal = null;
            synchronized (f) {
                if (tabAt(tab, i) == f) {
                    if (fh >= 0) {
                        binCount = 1;
                        for (Node<K,V> e = f;; ++binCount) {
                            K ek;
                            if (e.hash == hash &&
                                ((ek = e.key) == key ||
                                 (ek != null && key.equals(ek)))) {
                                oldVal = e.val;
                                if (!onlyIfAbsent)
                                    e.val = value;
                                break;
                            }
                            Node<K,V> pred = e;
                            if ((e = e.next) == null) {
                                pred.next = new Node<K,V>(hash, key, value);
                                break;
                            }
                        }
                    }
                    else if (f instanceof TreeBin) {
                        Node<K,V> p;
                        binCount = 2;
                        if ((p = ((TreeBin<K,V>)f).putTreeVal(hash, key,
                                                               value)) != null) {
                            oldVal = p.val;
                            if (!onlyIfAbsent)
                                p.val = value;
                        }
                    }
                    else if (f instanceof ReservationNode)
                        throw new IllegalStateException("Recursive update");
                }
            }
            if (binCount != 0) {
                if (binCount >= TREEIFY_THRESHOLD)
                    treeifyBin(tab, i);
                if (oldVal != null)
                    return oldVal;
                break;
            }
        }
    }
    addCount(1L, binCount);
    return null;
}
```

`putVal` 方法是 `ConcurrentHashMap` 的实际实现，它完成了在哈希表中插入或更新元素的任务。具体的实现细节如下：

### **详细解读**

#### **1. 参数检查**
```java
if (key == null || value == null) throw new NullPointerException();
```
首先检查传入的键和值是否为 `null`，如果是 `null`，则抛出 `NullPointerException`。这保证了 `ConcurrentHashMap` 中的键值对不会有 `null` 键或值。

#### **2. 哈希计算**
```java
int hash = spread(key.hashCode());
```
调用 `key.hashCode()` 获取键的哈希值，并通过 `spread()` 方法进行处理。`spread()` 方法的目的是为了减少哈希冲突并优化哈希分布。

#### **3. 遍历哈希表**
```java
for (Node<K,V>[] tab = table;;) {
    Node<K,V> f; int n, i, fh; K fk; V fv;
```
通过 `for` 循环不断尝试插入或更新元素，直到操作成功为止。`tab` 是哈希表的一个桶数组，`f` 是当前桶中的第一个节点。

#### **4. 初始化哈希表**
```java
if (tab == null || (n = tab.length) == 0)
    tab = initTable();
```
如果哈希表为空或长度为 0，则调用 `initTable()` 方法初始化哈希表。

#### **5. 插入到空桶**
```java
else if ((f = tabAt(tab, i = (n - 1) & hash)) == null) {
    if (casTabAt(tab, i, null, new Node<K,V>(hash, key, value)))
        break;
}
```
如果当前桶为空，则通过 `casTabAt` 方法尝试将当前桶的值从 `null` 更新为一个新的节点 `Node<K, V>(hash, key, value)`。此操作是原子的（即使用 CAS 操作）。如果成功插入，则跳出循环。

#### **6. 哈希表迁移**
```java
else if ((fh = f.hash) == MOVED)
    tab = helpTransfer(tab, f);
```
如果桶中的节点正在迁移（即哈希表正在扩容），则调用 `helpTransfer()` 方法帮助迁移。

#### **7. 仅当值为空时插入（`onlyIfAbsent`）**
```java
else if (onlyIfAbsent
         && fh == hash
         && ((fk = f.key) == key || (fk != null && key.equals(fk)))
         && (fv = f.val) != null)
    return fv;
```
如果 `onlyIfAbsent` 为 `true`，表示如果该键已经存在且其值不为空，则不进行任何操作，直接返回原值。

#### **8. 插入或更新节点**
如果没有匹配的节点，或者需要更新值，则进入 `synchronized` 块来加锁当前节点（桶中的第一个节点）。这样确保了在并发访问的情况下，只有一个线程能修改该桶中的内容。

```java
synchronized (f) {
    // 判断桶中节点的类型
}
```

- 如果当前节点是一个普通的链表节点（`Node`），遍历该链表，找到匹配的键并更新其值；如果没有找到，继续插入新的节点。
- 如果当前节点是一个树形结构（`TreeBin`），则调用 `putTreeVal()` 方法将键值对插入到树中。
- 如果当前节点是 `ReservationNode`（占位符），则抛出异常。

#### **9. 判断是否需要树化**
```java
if (binCount >= TREEIFY_THRESHOLD)
    treeifyBin(tab, i);
```
如果该桶中节点的数量超过了 `TREEIFY_THRESHOLD`（树化阈值），则调用 `treeifyBin()` 方法将桶中的链表转换成红黑树，以优化性能。

#### **10. 返回值**
```java
if (oldVal != null)
    return oldVal;
```
如果更新成功且返回旧值，返回原有的值；否则插入新的键值对。

#### **11. 更新计数**
```java
addCount(1L, binCount);
```
调用 `addCount()` 方法更新哈希表的大小。

#### **12. 返回 `null`**
```java
return null;
```
如果是插入操作并没有返回旧值，最终返回 `null`。

---

### **总结**

- `put` 方法是 `ConcurrentHashMap` 中的一个高层封装，调用了 `putVal` 方法，允许插入或更新一个键值对。
- `putVal` 方法实现了详细的逻辑，首先进行空桶插入、处理哈希表迁移、支持 `onlyIfAbsent` 的插入逻辑，并通过 `synchronized` 进行锁定确保并发安全。
- 该方法通过链表和树形结构的方式存储和更新键值对，当桶中的节点数量过多时会进行树化，以提高性能。





## initTable

<img src="Java_集合/image-20250319205658265.png" alt="image-20250319205658265" style="zoom:50%;" />

`initTable()` 方法是 `ConcurrentHashMap` 中的一个重要方法，它用于初始化哈希表（即 `table` 字段），并确保线程安全的初始化过程。该方法主要用于当 `ConcurrentHashMap` 被首次创建或需要扩容时，初始化内部的哈希表。以下是对该方法的详细解读：

### 代码分析

```java
private final Node<K,V>[] initTable() {
    Node<K,V>[] tab; int sc;
    while ((tab = table) == null || tab.length == 0) {
        if ((sc = sizeCtl) < 0)
            Thread.yield(); // lost initialization race; just spin
        else if (U.compareAndSetInt(this, SIZECTL, sc, -1)) {
            try {
                if ((tab = table) == null || tab.length == 0) {
                    int n = (sc > 0) ? sc : DEFAULT_CAPACITY;
                    @SuppressWarnings("unchecked")
                    Node<K,V>[] nt = (Node<K,V>[])new Node<?,?>[n];
                    table = tab = nt;
                    sc = n - (n >>> 2);
                }
            } finally {
                sizeCtl = sc;
            }
            break;
        }
    }
    return tab;
}
```

### 1. **方法签名**

```java
private final Node<K,V>[] initTable()
```
`initTable` 方法返回一个 `Node<K,V>[]` 类型的数组，这个数组就是 `ConcurrentHashMap` 的哈希表（`table`），用来存储键值对。

- `Node<K, V>` 是 `ConcurrentHashMap` 中存储键值对的基础单元，每个 `Node` 对象包含一个 `key` 和一个 `value`，以及一个指向下一个节点的指针。
- 方法是 `private`，说明它只在 `ConcurrentHashMap` 内部被调用。

### 2. **初始化检查循环**

```java
while ((tab = table) == null || tab.length == 0) {
```
这部分代码会检查当前的哈希表 `table` 是否为 `null` 或者其长度为 `0`。如果是，则需要初始化哈希表。这里使用了一个 `while` 循环来确保在表未初始化或长度为 0 时重复执行初始化过程。

- `tab = table` 将当前哈希表引用赋给 `tab`，并在条件判断中使用。
- 如果 `table` 为 `null` 或其长度为 0，则继续初始化。

### 3. **初始化竞争时的自旋**

```java
if ((sc = sizeCtl) < 0)
    Thread.yield(); // lost initialization race; just spin
```
这里检查 `sizeCtl` 字段。如果 `sizeCtl` 小于 0，则表示初始化竞争失败。`Thread.yield()` 让当前线程自愿放弃 CPU 使用，稍后重新尝试。自旋是为了在多个线程尝试初始化时避免重复初始化的竞争。

### 4. **成功获取初始化锁**

```java
else if (U.compareAndSetInt(this, SIZECTL, sc, -1)) {
```
- `U.compareAndSetInt(this, SIZECTL, sc, -1)` 通过原子操作确保只有一个线程能进入初始化逻辑。`compareAndSetInt` 是一种 CAS（Compare And Swap）操作，只有当 `sizeCtl` 的值是 `sc` 时，才会将 `sizeCtl` 的值更新为 `-1`，表示当前线程已经获得了初始化的锁。
- `SIZECTL` 是 `sizeCtl` 字段的偏移量，`U` 是 `Unsafe` 工具类，用于执行低级别的原子操作。

### 5. **实际初始化哈希表**

```java
try {
    if ((tab = table) == null || tab.length == 0) {
        int n = (sc > 0) ? sc : DEFAULT_CAPACITY;
        @SuppressWarnings("unchecked")
        Node<K,V>[] nt = (Node<K,V>[])new Node<?,?>[n];
        table = tab = nt;
        sc = n - (n >>> 2);
    }
} finally {
    sizeCtl = sc;
}
```
这段代码实际上执行了哈希表的初始化操作。具体步骤如下：
- 检查 `table` 是否仍然为 `null` 或其长度是否为 0。
- 如果是，则计算新的表容量 `n`。如果 `sc > 0`，则 `n` 取 `sc` 的值；否则使用默认容量 `DEFAULT_CAPACITY`。`sc` 的值通常是配置的初始容量或期望的容量大小。
- 创建一个新的 `Node<K, V>[]` 数组，并将其赋给 `table` 和 `tab`，初始化哈希表。
- 更新 `sc` 为 `n - (n >>> 2)`，这是一个与容量相关的计算，目的是为扩容设置阈值（`sc` 的新值是当前容量的 75%）。
- 最后，恢复 `sizeCtl` 的值，确保哈希表的初始化过程已经完成。

### 6. **退出循环**

```java
break;
```
当表成功初始化后，跳出 `while` 循环。

### 7. **返回初始化后的哈希表**

```java
return tab;
```
方法最后返回初始化后的哈希表 `tab`，并赋值给 `table` 字段。

### 8. **总结**
- `initTable()` 是 `ConcurrentHashMap` 中用于初始化哈希表的方法。
- 该方法使用了自旋锁（`Thread.yield()`）和原子操作（`compareAndSetInt`）来确保哈希表的初始化只有一个线程进行，避免多个线程竞争初始化的情况。
- 初始化时，首先会根据给定的大小 `sizeCtl` 计算表的容量，并创建一个新的哈希表。
- 该方法会在表还未初始化时进行多次尝试，直到哈希表成功初始化。

这样，`initTable()` 方法能够确保 `ConcurrentHashMap` 在多线程环境下正确并且线程安全地完成哈希表的初始化过程。



## initTable()方法的锁

`ConcurrentHashMap` 使用了高效的锁机制来确保在多线程环境下操作的线程安全性。这段代码中的锁机制主要体现在 `initTable()` 方法的初始化过程。具体来说，它使用了 **自旋锁** 和 **CAS (Compare-And-Swap)** 操作来控制多个线程之间的竞争。以下是对锁机制的详细解读：

### 1. **自旋锁 (Spin Lock)**

```java
if ((sc = sizeCtl) < 0)
    Thread.yield(); // lost initialization race; just spin
```

- **自旋锁**（`Thread.yield()`）的机制用于处理多个线程同时初始化 `table` 时的竞争情况。当多个线程并发执行并试图初始化 `ConcurrentHashMap` 时，如果 `sizeCtl` 小于 `0`，表示初始化失败，当前线程会通过 `Thread.yield()` 让出 CPU 时间片，稍后重新尝试初始化。这是一种简单的自旋方式，不涉及阻塞。

- **`Thread.yield()`** 让当前线程放弃 CPU 使用权，但并不将其挂起。它仅仅表示“我已经运行了一段时间，其他线程有可能也应该运行”。虽然这种做法很简单，但当多个线程进行竞争时，它会使得当前线程“退让”一段时间，让其他线程有机会执行，从而避免无谓的竞争和浪费。

### 2. **CAS（Compare-And-Swap）操作**

```java
else if (U.compareAndSetInt(this, SIZECTL, sc, -1)) {
```

- 这里使用了 **CAS（Compare-And-Swap）** 操作来确保只有一个线程能够成功地初始化 `table`。CAS 是一种原子操作，它的作用是比较当前值与预期值是否相等，如果相等，就将当前值修改为新值，否则不做任何操作。这样，可以避免多个线程在竞争资源时相互干扰。

- **CAS 的过程**：
  - `U.compareAndSetInt(this, SIZECTL, sc, -1)` 表示当 `sizeCtl` 的值是 `sc` 时，将其原子地更新为 `-1`。
  - 这个操作会确保只有一个线程能成功进入初始化的代码块，从而避免多个线程同时进行表的初始化。

- CAS 操作通常用来保证线程安全地修改共享变量，并且避免使用传统的锁（如 `synchronized`）。它具有很高的性能，因为它避免了线程的阻塞，直接通过 CPU 的原子操作来保证安全性。

### 3. **锁定操作：synchronized**

```java
synchronized (f) {
    // 处理桶中的元素
}
```

- 在执行桶（bin）中的插入、更新等操作时，使用了 `synchronized` 来进行加锁，确保对于同一个桶中的操作是互斥的，防止多个线程同时修改同一个桶中的元素。

- **具体用法**：
  - `synchronized (f)` 是对桶 `f` 的加锁。`f` 是 `table[i]` 中的元素（即桶的头结点）。如果有多个线程尝试修改同一个桶，`synchronized` 保证每次只有一个线程能进入修改逻辑。
  - 在锁住桶的同时，线程可以对桶内的链表进行修改（比如插入、删除、更新元素等）。

### 4. **帮助转移 (Help Transfer)**

```java
else if ((fh = f.hash) == MOVED)
    tab = helpTransfer(tab, f);
```

- 如果当前桶的元素标识为 `MOVED`（表示该桶的元素正在被迁移），则当前线程会通过调用 `helpTransfer()` 来“帮助”正在迁移的元素。迁移操作通常在扩容或哈希表大小调整时触发，因此多个线程可能同时参与迁移。
- **`helpTransfer()`** 方法通常用于在迁移过程中对其他线程的操作进行协调，确保迁移过程能够顺利完成，同时其他线程可以继续插入或访问元素。

### 5. **更新大小阈值**

```java
sizeCtl = sc;
```

- 在初始化结束后，`sizeCtl` 会被设置为新的大小阈值 `sc`。这个阈值用于控制何时扩容。通过原子操作和锁机制保证在并发环境下 `sizeCtl` 更新的安全性。

### 总结：锁机制

1. **自旋锁**：用于在初始化过程的竞争情况下，线程会自旋地等待直到初始化成功。通过 `Thread.yield()` 放弃 CPU 使用权，使得竞争中的线程可以更公平地调度。

2. **CAS (Compare-And-Swap)**：通过原子操作来确保只有一个线程能成功地进行初始化，避免了线程间的冲突。CAS 是 `ConcurrentHashMap` 高效且线程安全操作的核心。

3. **`synchronized`**：用于锁定每个桶（bin）中的元素，确保每次只有一个线程能对桶中的元素进行修改操作，防止并发修改同一桶导致不一致的问题。

4. **迁移帮助 (Help Transfer)**：当表的某些桶正在迁移时，其他线程会通过调用 `helpTransfer()` 来协助迁移操作，确保迁移过程的安全和顺利。

这些机制结合起来，使得 `ConcurrentHashMap` 在高并发环境下能够高效地处理数据存储和修改，同时最大限度地减少了锁的使用和竞争，提高了整体性能。





# LinkedHashMap

https://javaguide.cn/java/collection/linkedhashmap-source-code.html

就是加了一个双向链表。

<img src="Java_集合/image-20250319210143620.png" alt="image-20250319210143620" style="zoom:50%;" />

<img src="Java_集合/image-20250319210520024.png" alt="image-20250319210520024" style="zoom:50%;" />

## [LRU 缓存](https://javaguide.cn/java/collection/linkedhashmap-source-code.html#lru-缓存)

<img src="Java_集合/image-20250319210641533.png" alt="image-20250319210641533" style="zoom:50%;" />

<img src="Java_集合/image-20250319210812200.png" alt="image-20250319210812200" style="zoom:50%;" />

### **什么是钩子方法（Hook Method）？**
**钩子方法（Hook Method）**是一种**设计模式**中的概念，指的是：
- **一个在父类中定义，但通常不包含完整实现**的方法；
- **子类可以重写该方法，改变父类的默认行为**；
- **通常用于框架或模板模式**，让子类能够定制某些逻辑。

🔹 **在 Java 中，钩子方法通常是受保护的（`protected`），由框架/父类在适当的时机调用，而不是由用户手动调用。**

---

### **`removeEldestEntry` 是 `LinkedHashMap` 提供的钩子方法**
在 `LinkedHashMap` 中，`removeEldestEntry` 方法的作用是**控制何时移除最老的（最久未使用的）元素**：
```java
protected boolean removeEldestEntry(Map.Entry<K,V> eldest)
```
- **默认实现：** 返回 `false`，表示永不删除元素。
- **重写后：** 允许我们定义 **“当缓存达到容量上限时，移除最老的元素”** 的逻辑。

---

### **为什么一定要重写 `removeEldestEntry`？**
如果不重写 `removeEldestEntry`，默认的 `LinkedHashMap` **不会自动删除元素**，当缓存超出 `capacity` 时，元素会无限增长，导致**内存泄漏**。

**我们需要重写它，让 `LinkedHashMap` 在超出容量时自动删除最久未使用的元素：**
```java
@Override
protected boolean removeEldestEntry(Map.Entry<Integer, Integer> eldest) {
    return size() > capacity; // 当缓存超过容量时，删除最久未使用的元素
}
```
**解释：**

1. `size()` 获取当前缓存大小。
2. `capacity` 是设定的最大容量。
3. **当 `size() > capacity`，返回 `true`，自动删除最老的元素**。

---

### **`removeEldestEntry` 何时被调用？**
`LinkedHashMap` 在 `put()` 方法被调用后，会**自动**检查 `removeEldestEntry`：
1. **插入新元素** → 触发 `put()` 方法。
2. **put() 调用 `removeEldestEntry`** 检查是否需要删除元素。
3. **如果 `removeEldestEntry` 返回 `true`，最老的元素会被移除。**

---

### **完整示例**
```java
import java.util.LinkedHashMap;
import java.util.Map;

class LRUCache extends LinkedHashMap<Integer, Integer> {
    private int capacity;

    public LRUCache(int capacity) {
        super(capacity, 0.75f, true); // accessOrder = true，按访问顺序排序
        this.capacity = capacity;
    }

    @Override
    protected boolean removeEldestEntry(Map.Entry<Integer, Integer> eldest) {
        return size() > capacity; // 超过容量时删除最久未使用的元素
    }

    public int get(int key) {
        return super.getOrDefault(key, -1); // 访问 key 时，LinkedHashMap 会自动调整顺序
    }

    public void put(int key, int value) {
        super.put(key, value); // 插入时，LinkedHashMap 会自动维护顺序并调用 removeEldestEntry
    }
}
```

---

### **总结**
- **钩子方法**：用于在父类提供的基础逻辑上，允许子类定制行为。
- **`removeEldestEntry` 是 `LinkedHashMap` 提供的钩子方法**：
  - 作用：决定何时删除最老的元素。
  - 默认返回 `false`，不会自动删除元素。
  - 需要重写它，使 `size() > capacity` 时删除最久未使用的元素。
- **调用时机**：`put()` 操作后，`LinkedHashMap` **自动调用** `removeEldestEntry`。

这个机制使得 `LinkedHashMap` 可以高效地实现 LRU（最近最少使用）缓存！ 🚀



## treenode设计

<img src="Java_集合/image-20250319212208322.png" alt="image-20250319212208322" style="zoom:50%;" />

你提到的 `LinkedHashMap` 的设计和 `HashMap` 的树节点 `TreeNode` 继承自 `LinkedHashMap.Entry` 的特性，背后的设计意图是出于对 **高效遍历** 和 **链表操作** 的需求，尤其是在哈希表的基础上增加了维护元素顺序的功能。

### 1. **`LinkedHashMap.Entry` 设计中的双向链表特性**

`LinkedHashMap` 是 `HashMap` 的一个特殊实现，它不仅提供了基于哈希表的存储，还维护了元素的插入顺序或访问顺序。这是通过增加双向链表的指针来实现的，具体来说，`LinkedHashMap` 中的每个节点（`Entry`）包含两个额外的指针：`before` 和 `after`。

- **`before` 和 `after` 指针**：这些指针使得 `LinkedHashMap` 中的节点具有双向链表的特性，允许在保持哈希表性能的同时，也能够高效地维护元素的顺序（比如插入顺序或访问顺序）。这种设计特别适用于需要频繁遍历元素或者根据访问顺序对元素进行排序的场景。

### 2. **为什么 `TreeNode` 继承 `LinkedHashMap.Entry`**

在 `HashMap` 中，碰撞后的链表元素或链表桶通常是一个单向链表。然而，当哈希冲突较为严重时（例如链表过长），它会变成一个树（`TreeNode`）。在 `ConcurrentHashMap` 中，树的实现（例如 `TreeNode`）可能继承了 `LinkedHashMap.Entry`，这是一种为了兼容 `LinkedHashMap` 中双向链表特性而进行的设计。

这里的设计意图可能是：

- **高效的树结构**：通过继承 `LinkedHashMap.Entry`，`TreeNode` 不仅继承了树的特性，还具备了双向链表的特性。这样，在进行树形遍历时，可以同时拥有元素的顺序（例如插入顺序）信息，方便对元素进行高效的访问和操作。
  
- **减少额外的存储**：继承 `LinkedHashMap.Entry` 使得 `TreeNode` 可以利用 `LinkedHashMap.Entry` 中的 `before` 和 `after` 指针，避免在树的实现中重复存储这些指针，从而节省存储空间。树节点通过继承 `LinkedHashMap.Entry` 来共用这些指针，而不需要在树节点中单独设计一套双向链表结构。

- **顺序维护与排序操作**：`TreeNode` 继承 `LinkedHashMap.Entry` 使得即使在哈希表变成树的情况下，也能够保留元素的顺序信息。这样，在需要根据顺序或访问顺序进行某些操作时（例如 `LinkedHashMap` 的 `accessOrder`），树节点可以通过双向链表指针更高效地完成这些操作，而不需要单独维护一个额外的链表。

### 3. **总结**

`LinkedHashMap.Entry` 中的双向链表设计与 `TreeNode` 继承它的设计目的主要是为了在哈希冲突时，树形结构可以继承链表的顺序性特性。通过继承 `LinkedHashMap.Entry`，`TreeNode` 既能保留哈希表的快速查找特性，又能在树形结构中维护顺序信息，方便实现高效的遍历和顺序操作。

这是一种对 **性能和功能的平衡**，利用双向链表来维护元素的顺序，同时使得树的实现更加简洁和高效。





















# TreeMap

### `TreeMap` 详解

`TreeMap` 是 Java 集合框架中的一个类，位于 `java.util` 包中。它实现了 `NavigableMap` 接口，并继承自 `AbstractMap`。`TreeMap` 是一种基于**红黑树（Red-Black Tree）**的数据结构，因此它可以确保键值对按照**键的顺序**进行存储。`TreeMap` 是一种有序的 `Map`，所有的键值对都会自动按照键的**自然顺序**或者**自定义顺序**排序。

### 1. `TreeMap` 的特点

- **有序性**：`TreeMap` 保证键值对按照键的自然顺序或自定义顺序存储，遍历 `TreeMap` 时，键值对会按照排序后的顺序返回。

- **基于红黑树实现**：`TreeMap` 使用红黑树（一种自平衡的二叉搜索树）来存储键值对，插入、删除、查找的时间复杂度为 O(log n)。

- **键必须实现 `Comparable` 接口或传入 `Comparator`**：键的排序需要通过实现 `Comparable` 接口或者通过传递 `Comparator` 来定义顺序。如果插入的键没有实现 `Comparable`，且未提供 `Comparator`，将抛出 `ClassCastException`。

- **不允许 `null` 键**：由于 `TreeMap` 需要对键进行排序，因此不允许 `null` 键，因为 `null` 无法参与排序比较。尝试将 `null` 键放入 `TreeMap` 会抛出 `NullPointerException`。但是，`TreeMap` 允许 `null` 值。

- **有序视图操作**：`TreeMap` 提供了丰富的有序视图操作，支持范围查询和子集操作，如 `subMap()`、`headMap()`、`tailMap()` 等。

### 2. `TreeMap` 的底层实现

`TreeMap` 的底层实现基于**红黑树**，红黑树是一种自平衡的二叉搜索树，它通过**旋转和重新着色**来保持树的高度平衡，从而保证了插入、删除、查找操作的时间复杂度为 O(log n)。

#### 2.1 `TreeMap` 的内部结构

```java
public class TreeMap<K,V> extends AbstractMap<K,V>
    implements NavigableMap<K,V>, Cloneable, java.io.Serializable {
    private final Comparator<? super K> comparator;  // 用于比较键的比较器
    private transient Entry<K,V> root;               // 红黑树的根节点
    private transient int size = 0;                  // Map 中的键值对数量
    private transient int modCount = 0;              // 修改次数，用于迭代器的快速失败

    // TreeMap 的内部类 Entry 表示红黑树中的节点
    static final class Entry<K,V> implements Map.Entry<K,V> {
        K key;
        V value;
        Entry<K,V> left;
        Entry<K,V> right;
        Entry<K,V> parent;
        boolean color = BLACK;  // 红黑树的颜色（红或黑）

        Entry(K key, V value, Entry<K,V> parent) {
            this.key = key;
            this.value = value;
            this.parent = parent;
        }

        public K getKey() { return key; }
        public V getValue() { return value; }
        public V setValue(V value) {
            V oldValue = this.value;
            this.value = value;
            return oldValue;
        }
    }
}
```

#### 2.2 红黑树的特性

- **节点颜色**：红黑树的节点有两种颜色：红色或黑色。
- **平衡性**：红黑树通过旋转和重新着色来保持树的平衡，确保插入、删除操作后，树的高度依然为 O(log n)，从而保证操作的效率。
- **排序性**：红黑树的节点按照键的顺序排列，左子树的键小于根节点的键，右子树的键大于根节点的键。

### 3. `TreeMap` 的构造方法

- **`TreeMap()`**：创建一个空的 `TreeMap`，按照键的自然顺序排序。

  ```java
  TreeMap<Integer, String> map = new TreeMap<>();
  ```

- **`TreeMap(Comparator<? super K> comparator)`**：创建一个空的 `TreeMap`，并按照指定的比较器 `comparator` 排序键。

  ```java
  TreeMap<String, String> map = new TreeMap<>((a, b) -> b.compareTo(a));  // 按照键的逆序排列
  ```

- **`TreeMap(Map<? extends K, ? extends V> m)`**：将另一个 `Map` 中的所有键值对添加到新创建的 `TreeMap` 中，并按键的自然顺序进行排序。

  ```java
  Map<Integer, String> anotherMap = new HashMap<>();
  TreeMap<Integer, String> map = new TreeMap<>(anotherMap);
  ```

- **`TreeMap(SortedMap<K, ? extends V> m)`**：根据指定的 `SortedMap` 创建 `TreeMap`，并按照 `SortedMap` 的键顺序进行排序。

  ```java
  SortedMap<Integer, String> sortedMap = new TreeMap<>();
  TreeMap<Integer, String> map = new TreeMap<>(sortedMap);
  ```

### 4. `TreeMap` 的常用方法

#### 4.1 插入和修改元素

- **`V put(K key, V value)`**：将键 `key` 和值 `value` 添加到 `TreeMap` 中。如果键已经存在，则替换旧值并返回旧值；如果键不存在，返回 `null`。

  ```java
  map.put(1, "Alice");
  ```

#### 4.2 获取元素

- **`V get(Object key)`**：根据键 `key` 获取对应的值。如果键不存在，返回 `null`。

  ```java
  String value = map.get(1);
  ```

#### 4.3 删除元素

- **`V remove(Object key)`**：根据键 `key` 删除对应的键值对，并返回被删除的值。如果键不存在，返回 `null`。

  ```java
  String removedValue = map.remove(1);
  ```

#### 4.4 查询元素

- **`boolean containsKey(Object key)`**：检查 `TreeMap` 中是否包含指定的键。

  ```java
  boolean hasKey = map.containsKey(1);
  ```

- **`boolean containsValue(Object value)`**：检查 `TreeMap` 中是否包含指定的值。

  ```java
  boolean hasValue = map.containsValue("Alice");
  ```

#### 4.5 获取大小和检查空集合

- **`int size()`**：返回 `TreeMap` 中键值对的数量。

  ```java
  int size = map.size();
  ```

- **`boolean isEmpty()`**：检查 `TreeMap` 是否为空。

  ```java
  boolean empty = map.isEmpty();
  ```

#### 4.6 获取键的有序视图

- **`K firstKey()`**：返回 `TreeMap` 中最小的键。

  ```java
  Integer firstKey = map.firstKey();
  ```

- **`K lastKey()`**：返回 `TreeMap` 中最大的键。

  ```java
  Integer lastKey = map.lastKey();
  ```

#### 4.7 子集操作

- **`NavigableMap<K,V> subMap(K fromKey, boolean fromInclusive, K toKey, boolean toInclusive)`**：返回一个视图，包含从 `fromKey` 到 `toKey` 之间的键值对。

  ```java
  NavigableMap<Integer, String> subMap = map.subMap(1, true, 3, true);
  ```

- **`NavigableMap<K,V> headMap(K toKey, boolean inclusive)`**：返回一个视图，包含小于 `toKey` 的所有键值对。

  ```java
  NavigableMap<Integer, String> headMap = map.headMap(3, true);
  ```

- **`NavigableMap<K,V> tailMap(K fromKey, boolean inclusive)`**：返回一个视图，包含大于或等于 `fromKey` 的所有键值对。

  ```java
  NavigableMap<Integer, String> tailMap = map.tailMap(2, true);
  ```

### 5. `TreeMap` 的性能分析

#### 5.1 时间复杂度

由于 `TreeMap` 使用红黑树来存储数据，插入、删除、查找的时间复杂度为 O(log n)。与 `HashMap` 相比，`TreeMap` 的性能略低，因为 `HashMap` 的平均时间复杂度是 O(1)。

| 操作     | 时间复杂度 |
| -------- | ---------- |
| **插入** | O(log n)   |
| **删除** | O(log n)   |
| **查找** | O(log n)   |
| **迭代** | O(n)       |

#### 5.2 内存开销

`TreeMap` 的内存开销比 `HashMap` 稍大，因为它需要存储红黑树的结构信息，如节点的父子关系、颜色等。

### 6. `TreeMap` 与其他 `Map` 类的对比

| 特性                    | `TreeMap`                        | `HashMap`                          | `LinkedHashMap`                    |
| ----------------------- | -------------------------------- | ---------------------------------- | ---------------------------------- |
| **底层数据结构**        | 红黑树                           | 哈希表                             | 哈希表 + 链表                      |
| **键的顺序**            | 按自然顺序或自定义顺序           | 无序                               | 插入顺序                           |
| **是否允许 `null`**     | 不允许 `null` 键，允许 `null` 值 | 允许一个 `null` 键和多个 `null` 值 | 允许一个 `null` 键和多个 `null` 值 |
| **查找时间复杂度**      | O(log n)                         | O(1)                               | O(1)                               |
| **插入/删除时间复杂度** | O(log n)                         | O(1)                               | O(1)                               |

- **`TreeMap`**：适合需要按照键的顺序存储键值对的场景，支持范围查询操作，时间复杂度为 O(log n)。
- **`HashMap`**：适合快速查找键值对的场景，时间复杂度为 O(1)，不保证键的顺序。
- **`LinkedHashMap`**：适合在需要保持键值对插入顺序的同时进行查找操作，时间复杂度为 O(1)。

### 7. `TreeMap` 示例代码

以下是一个 `TreeMap` 的简单示例，展示了如何插入、删除、查询和遍历键值对。

```java
import java.util.TreeMap;

public class TreeMapExample {
    public static void main(String[] args) {
        // 创建一个 TreeMap
        TreeMap<Integer, String> map = new TreeMap<>();
        
        // 插入键值对
        map.put(3, "C");
        map.put(1, "A");
        map.put(2, "B");
        
        // 获取键值对
        System.out.println("TreeMap: " + map);
        
        // 获取第一个和最后一个键
        System.out.println("First Key: " + map.firstKey());
        System.out.println("Last Key: " + map.lastKey());
        
        // 获取子集
        System.out.println("SubMap (1 to 2): " + map.subMap(1, true, 2, true));
        
        // 删除键值对
        map.remove(2);
        System.out.println("After removing key 2: " + map);
    }
}
```

#### 输出：
```
TreeMap: {1=A, 2=B, 3=C}
First Key: 1
Last Key: 3
SubMap (1 to 2): {1=A, 2=B}
After removing key 2: {1=A, 3=C}
```

### 8. 总结

- **`TreeMap` 是一个基于红黑树实现的有序 `Map` 类**，可以保证键值对按照键的自然顺序或自定义顺序存储。它支持范围查询、子集操作等高级功能。

- **性能特点**：`TreeMap` 提供 O(log n) 的插入、删除和查找操作，适合需要有序存储和范围操作的场景，但相比 `HashMap`，性能稍低。

- **适用场景**：`TreeMap` 适合用于需要按顺序存储键值对、进行范围查询、以及需要从排序视角处理数据的场景，如排名系统、时间序列数据等。

`TreeMap` 提供了有序性和高效的查找操作，在需要排序和范围查询的场景下，是 `HashMap` 和 `LinkedHashMap` 的理想替代选择。









# -----------------------------------------------



# 集合总结

在开发中，选择什么集合实现类，主要取决于业务操作特点，然后根据集合实现类特性进行选择,分析如下:

1. 先判断存储的类型(一组对象[单列]或一组键值对[双列])

2. 一组对象[单列]:**Collection接口** 

   1. 允许重复:List

      1. 增删多:LinkedList[底层维护了一个双向链表]
      2. 改查多: ArrayList[底层维护Object类型的可变数组]

   2. 不允许重复:Set

      - 无序:HashSet[底层是HashMap，维护了一个哈希表即(数组+链表+红黑树)

      - 排序:TreeSet

      - 插入和取出顺序一致:LinkedHashSet .维护数组+双向链表

3. 一组键值对[双列]:**Map**

   - 键无序;HashMap [底层是;哈希表 jdk7:数组+链表,jdk8:数组+链表+红黑
   - 键排序: TreeMap
   - 键插入和取出顺序一致:LinkedHashMap
   - 读取文件Properties

![image-20240924105313686](Java_集合/image-20240924105313686.png)

加入了 Tree 的都能排序。









# Arrays类

`Arrays` 是 Java `java.util` 包下的一个工具类，提供了对数组进行操作的静态方法，如排序、搜索、填充、复制、比较等。其中 `Arrays.sort()` 是最常用的方法之一，用于对数组进行排序。

---

## **1. `Arrays` 类简介**
`java.util.Arrays` 是一个 final 类，主要用于对 Java 数组（`int[]`、`double[]`、`String[]` 等）进行操作。它的方法都是静态的，可以直接调用。

常见功能：
- **排序（Sorting）**：`sort()`
- **搜索（Searching）**：`binarySearch()`
- **填充（Filling）**：`fill()`
- **复制（Copying）**：`copyOf()` 和 `copyOfRange()`
- **比较（Comparing）**：`equals()` 和 `compare()`
- **转换（Converting）**：`toString()`

---

## **2. `Arrays.sort()` 详解**
`Arrays.sort()` 用于对数组进行排序，支持基本数据类型数组（如 `int[]`、`double[]`）和对象数组（如 `String[]`、`Integer[]`）。

### **(1) 基本数据类型数组排序**
```java
import java.util.Arrays;

public class Main {
    public static void main(String[] args) {
        int[] arr = {5, 3, 8, 1, 2};
        Arrays.sort(arr);  // 升序排序
        System.out.println(Arrays.toString(arr));  // 输出: [1, 2, 3, 5, 8]
    }
}
```
- `Arrays.sort(arr)` 默认按照 **升序** 排列。
- 该方法使用 **Dual-Pivot QuickSort**（双轴快速排序）算法，时间复杂度平均为 **O(n log n)**。

### **(2) 指定排序范围**
```java
int[] arr = {5, 3, 8, 1, 2, 9, 7};
Arrays.sort(arr, 1, 5);  // 只排序索引 1 到 4（不包括 5）
System.out.println(Arrays.toString(arr));  // 输出: [5, 1, 2, 3, 8, 9, 7]
```
- `Arrays.sort(arr, fromIndex, toIndex)` 只会对 `[fromIndex, toIndex-1]` 之间的元素进行排序。
- `fromIndex` 不能小于 0，`toIndex` 不能超过数组长度，否则会抛 `ArrayIndexOutOfBoundsException`。

### **(3) 对象数组排序**
```java
String[] names = {"Tom", "Alice", "Bob"};
Arrays.sort(names);
System.out.println(Arrays.toString(names));  // 输出: [Alice, Bob, Tom]
```
- **对象数组的排序依赖于 `Comparable` 接口**，`String` 默认按字典序排序（A-Z）。

### **(4) 使用 `Comparator` 自定义排序**
`Arrays.sort()` 可用于对象数组，并且可以传入 `Comparator` 进行自定义排序：

```java
import java.util.Arrays;
import java.util.Comparator;

public class Main {
    public static void main(String[] args) {
        Integer[] numbers = {5, 3, 8, 1, 2};
        Arrays.sort(numbers, Comparator.reverseOrder());  // 降序排序
        System.out.println(Arrays.toString(numbers));  // 输出: [8, 5, 3, 2, 1]
    }
}
```
- `Comparator.reverseOrder()` 使排序从 **降序排列**。
- `Arrays.sort()` 在对象数组上使用的是 **TimSort**（归并排序 + 插入排序），时间复杂度平均也是 **O(n log n)**。

---

## **3. 其他常用方法**
### **(1) `binarySearch()`：二分查找**
用于在已排序数组中查找元素，返回索引值（**需要数组已排序，否则结果不正确！**）。
```java
int[] arr = {1, 2, 3, 5, 8};
int index = Arrays.binarySearch(arr, 3);  // 返回 2
System.out.println(index);
```
- **若找到元素**，返回索引值。
- **若找不到元素**，返回 `-(插入点+1)`，例如查找 `4` 返回 `-4`（因为 `4` 应该插入在索引 `3`）。

---

### **(2) `fill()`：填充数组**
将数组的所有元素赋值为指定值：
```java
int[] arr = new int[5];
Arrays.fill(arr, 7);
System.out.println(Arrays.toString(arr));  // [7, 7, 7, 7, 7]
```
- 也可以指定填充范围：
```java
int[] arr = {1, 2, 3, 4, 5};
Arrays.fill(arr, 1, 4, 9);  // 只填充索引 1-3
System.out.println(Arrays.toString(arr));  // [1, 9, 9, 9, 5]
```

---

### **(3) `copyOf()` & `copyOfRange()`：复制数组**
创建新数组并复制内容：
```java
int[] arr = {1, 2, 3};
int[] newArr = Arrays.copyOf(arr, 5);
System.out.println(Arrays.toString(newArr));  // [1, 2, 3, 0, 0]
```
- 长度大于原数组时，多余部分用默认值填充（`int` 默认是 `0`）。

复制数组部分：
```java
int[] arr = {1, 2, 3, 4, 5};
int[] subArr = Arrays.copyOfRange(arr, 1, 4);
System.out.println(Arrays.toString(subArr));  // [2, 3, 4]
```

---

### **(4) `equals()`：数组比较**
判断两个数组是否完全相等（所有元素相同且顺序一致）：
```java
int[] arr1 = {1, 2, 3};
int[] arr2 = {1, 2, 3};
System.out.println(Arrays.equals(arr1, arr2));  // true
```

---

### **(5) `toString()`：数组转字符串**
用于打印数组内容：
```java
int[] arr = {1, 2, 3};
System.out.println(Arrays.toString(arr));  // [1, 2, 3]
```

---

### **(6) `deepEquals()` 和 `deepToString()`**
对于多维数组：
```java
int[][] matrix = {{1, 2}, {3, 4}};
System.out.println(Arrays.deepToString(matrix));  // [[1, 2], [3, 4]]
```
普通 `toString()` 只会打印引用值，而 `deepToString()` 能打印多维数组的内容。

---

## **4. 总结**
| 方法                    | 作用                                    |
| ----------------------- | --------------------------------------- |
| `Arrays.sort()`         | 排序（基本类型 = 快排，对象 = TimSort） |
| `Arrays.binarySearch()` | 二分查找（需排序后使用）                |
| `Arrays.fill()`         | 填充数组                                |
| `Arrays.copyOf()`       | 复制数组                                |
| `Arrays.copyOfRange()`  | 复制部分数组                            |
| `Arrays.equals()`       | 比较数组是否相等                        |
| `Arrays.toString()`     | 数组转字符串                            |
| `Arrays.deepToString()` | 多维数组转字符串                        |

`Arrays` 类是 Java 处理数组的强大工具，掌握它可以大幅提高编程效率！







确实，`Arrays` 类不仅仅用于处理数组，还可以与 Java 集合（`Collection`）进行互操作，最常见的方法就是 `Arrays.asList()`，它可以将数组转换为 `List`，使数组的数据更容易操作。  

---

## **5. `asList()` 方法：数组转 `List`**
`Arrays.asList(T... a)` 可以将一个**对象数组**转换为 `List<T>`。

### **(1) 基本用法**
```java
import java.util.Arrays;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        String[] arr = {"Apple", "Banana", "Cherry"};
        List<String> list = Arrays.asList(arr);
        System.out.println(list);  // [Apple, Banana, Cherry]
    }
}
```
- 这里的 `list` 仍然是基于原数组 `arr` 的**视图**，它不是一个真正的 `ArrayList`，只是 `Arrays` 提供的一个**固定大小的列表**。
- **如果修改原数组，`list` 也会随之改变**：
```java
arr[0] = "Orange";
System.out.println(list);  // [Orange, Banana, Cherry]
```

### **(2) 不能修改 `asList()` 生成的 `List` 大小**
```java
List<String> list = Arrays.asList("Apple", "Banana", "Cherry");
list.add("Grape");  // UnsupportedOperationException
```
- `asList()` 生成的 `List` 不能增删元素，因为它是**固定大小的**，底层仍然是数组，只能修改已有元素。

### **(3) 如果要获取一个可变的 `List`**
如果想要一个真正的 `ArrayList`，可以这样：
```java
List<String> list = new ArrayList<>(Arrays.asList("Apple", "Banana", "Cherry"));
list.add("Grape");  // 成功
System.out.println(list);  // [Apple, Banana, Cherry, Grape]
```
这里，`new ArrayList<>(...)` 复制了一份数据，不再受原数组限制。

---

## **6. `asList()` 的限制**
### **(1) 只能用于对象数组，不能用于基本数据类型数组**
```java
int[] arr = {1, 2, 3};
List<int[]> list = Arrays.asList(arr);
System.out.println(list.size());  // 1 (错误，list 只有一个元素，即整个 int[] 数组)
```
- **问题**：`asList(arr)` 把整个 `int[]` 作为**一个对象**放入 `List<int[]>` 中，而不是 `List<Integer>`。
- **解决方案**：
```java
List<Integer> list = Arrays.asList(1, 2, 3);  // 正确，使用包装类
```
或者：
```java
Integer[] arr = {1, 2, 3};
List<Integer> list = Arrays.asList(arr);  // 正确
```
**如果一定要转换 `int[]`，可以用 `stream()` 方式：**
```java
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

public class Main {
    public static void main(String[] args) {
        int[] arr = {1, 2, 3};
        List<Integer> list = Arrays.stream(arr).boxed().collect(Collectors.toList());
        System.out.println(list);  // [1, 2, 3]
    }
}
```
- `Arrays.stream(arr).boxed()` 将 `int` 转换为 `Integer`。

---

## **7. `asList()` 的底层实现**
`Arrays.asList()` 返回的是 `java.util.Arrays.ArrayList`，它是 `Arrays` 内部的一个静态类，并不是 `java.util.ArrayList`：
```java
public static <T> List<T> asList(T... a) {
    return new Arrays.ArrayList<>(a);
}
```
- 这个 `ArrayList` 是 `Arrays` 的内部类，它继承 `AbstractList`，但**不允许增删元素**，`add()` 和 `remove()` 方法都会抛 `UnsupportedOperationException`。

---

## **8. 总结**
| 方法                                                      | 作用                                                  |
| --------------------------------------------------------- | ----------------------------------------------------- |
| `Arrays.asList(T... a)`                                   | 把**对象数组**转换为固定大小的 `List`（不能增删元素） |
| `new ArrayList<>(Arrays.asList(...))`                     | 复制 `List` 以支持增删                                |
| `Arrays.asList(int[])`                                    | 需要 `Integer[]`，否则会变成 `List<int[]>`            |
| `Arrays.stream(arr).boxed().collect(Collectors.toList())` | 适用于基本类型数组（`int[] -> List<Integer>`）        |

---

如果你平时经常用 `Arrays.sort()`，但也需要处理 `List`，那么 `asList()` 是一个很好的工具，但一定要注意它的**不可变特性**！







`Arrays` 类本身**没有**提供 `asSet()` 和 `asMap()` 方法，只有 `asList()`，但我们可以使用 `Set` 和 `Map` 相关的工具来实现类似的功能。

---

## **1. 数组转换为 `Set`**
`Arrays` 没有 `asSet()` 方法，但可以用 `new HashSet<>(Arrays.asList(...))` 轻松实现：
```java
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

public class Main {
    public static void main(String[] args) {
        String[] arr = {"Apple", "Banana", "Cherry", "Apple"};
        Set<String> set = new HashSet<>(Arrays.asList(arr));
        System.out.println(set);  // [Apple, Banana, Cherry]（自动去重）
    }
}
```
**特点：**
- **去重**：`Set` 本身不允许重复元素，所以 `Apple` 只会出现一次。
- **顺序无关**：`HashSet` 的元素顺序不固定，取决于哈希值。

### **如果需要有序的 `Set`**
如果想保留插入顺序，可以用 `LinkedHashSet`：
```java
Set<String> linkedSet = new LinkedHashSet<>(Arrays.asList(arr));
System.out.println(linkedSet);  // [Apple, Banana, Cherry]
```
如果要**排序**，可以用 `TreeSet`：
```java
Set<String> treeSet = new TreeSet<>(Arrays.asList(arr));
System.out.println(treeSet);  // [Apple, Banana, Cherry]（按字母排序）
```

---

## **2. 数组转换为 `Map`**
`Arrays` 也没有 `asMap()` 方法，但我们可以用 `Stream` 或 `Map` 手动转换。

### **(1) 用 `Stream` 转换**
如果有**键值对数组**，可以这样：
```java
import java.util.Arrays;
import java.util.Map;
import java.util.stream.Collectors;

public class Main {
    public static void main(String[] args) {
        String[][] data = {{"A", "Apple"}, {"B", "Banana"}, {"C", "Cherry"}};
        
        Map<String, String> map = Arrays.stream(data)
            .collect(Collectors.toMap(entry -> entry[0], entry -> entry[1]));
        
        System.out.println(map);  // {A=Apple, B=Banana, C=Cherry}
    }
}
```
**原理：**
- `Arrays.stream(data)` 将数组转换为 `Stream<String[]>`
- `collect(Collectors.toMap(...))` 把数组映射成 `Map<K, V>`

### **(2) 直接转换 `两个数组`**
如果有两个数组（一个是键，一个是值）：
```java
import java.util.Arrays;
import java.util.Map;
import java.util.stream.Collectors;

public class Main {
    public static void main(String[] args) {
        String[] keys = {"A", "B", "C"};
        String[] values = {"Apple", "Banana", "Cherry"};

        Map<String, String> map = 
            IntStream.range(0, keys.length)
                .boxed()
                .collect(Collectors.toMap(i -> keys[i], i -> values[i]));

        System.out.println(map);  // {A=Apple, B=Banana, C=Cherry}
    }
}
```
- `IntStream.range(0, keys.length)` 生成索引
- `collect(Collectors.toMap(...))` 组合键值对

### **(3) 用 `HashMap` 手动转换**
```java
import java.util.HashMap;
import java.util.Map;

public class Main {
    public static void main(String[] args) {
        String[] keys = {"A", "B", "C"};
        String[] values = {"Apple", "Banana", "Cherry"};

        Map<String, String> map = new HashMap<>();
        for (int i = 0; i < keys.length; i++) {
            map.put(keys[i], values[i]);
        }

        System.out.println(map);  // {A=Apple, B=Banana, C=Cherry}
    }
}
```
---

## **3. 为什么 `Arrays` 没有 `asSet()` 和 `asMap()`？**
- `List` 和数组的结构相似，所以 `asList()` 直接返回**固定大小**的 `List` 是可行的。
- `Set` 和 `Map` 需要去重或处理键值对，而数组本身**没有提供这些功能**，所以 `Arrays` 没有提供 `asSet()` 和 `asMap()`，但可以用 `HashSet`、`TreeSet`、`Map` 这些集合类来转换。

---

## **4. 总结**
| 目标类型              | 代码                                                         |
| --------------------- | ------------------------------------------------------------ |
| 数组转 `List`         | `List<T> list = Arrays.asList(arr);`（不可变）               |
| 数组转 `Set`          | `Set<T> set = new HashSet<>(Arrays.asList(arr));`            |
| 数组转 `Map`          | `Map<K, V> map = Arrays.stream(arr).collect(Collectors.toMap(...));` |
| 键数组+值数组 → `Map` | `IntStream.range(0, keys.length).collect(Collectors.toMap(i -> keys[i], i -> values[i]));` |

虽然 `Arrays` 没有 `asSet()` 和 `asMap()`，但可以使用 `Set` 和 `Map` 工具类来实现转换。



# -----------------------------------------------



# 栈

在 Java 中，栈（Stack）通常有以下几种实现方式：

---

### 1. **使用 `Stack` 类（推荐）**
Java 提供了 **`java.util.Stack`** 类，它继承自 `Vector`，是一个同步（线程安全）的栈实现。  
常用方法：
- `push(E item)`: 将元素压入栈顶
- `pop()`: 弹出栈顶元素
- `peek()`: 查看栈顶元素但不弹出
- `isEmpty()`: 判断栈是否为空
- `size()`: 获取栈中元素个数

#### **示例**
```java
import java.util.Stack;

public class StackExample {
    public static void main(String[] args) {
        Stack<Integer> stack = new Stack<>();
        
        stack.push(10); // 入栈
        stack.push(20);
        stack.push(30);
        
        System.out.println(stack.peek()); // 查看栈顶：30
        System.out.println(stack.pop());  // 出栈：30
        System.out.println(stack.isEmpty()); // 判断是否为空：false
    }
}
```
**缺点**：`Stack` 继承自 `Vector`，方法是**同步的（线程安全）**，但同步的开销可能不必要，所以在单线程环境下可以考虑 `Deque` 实现。

---

### 2. **使用 `Deque`（推荐，`ArrayDeque`）**
Java 还提供了 `Deque`（双端队列）接口，可以用 `ArrayDeque` 来实现栈。  
- `Deque` 提供 `push(E e)`（入栈）和 `pop()`（出栈）方法，与 `Stack` 类似，但 **性能更好**，**不需要同步**，适合单线程使用。

#### **示例**
```java
import java.util.Deque;
import java.util.ArrayDeque;

public class StackWithDeque {
    public static void main(String[] args) {
        Deque<Integer> stack = new ArrayDeque<>();
        
        stack.push(10);
        stack.push(20);
        stack.push(30);
        
        System.out.println(stack.peek()); // 30
        System.out.println(stack.pop());  // 30
        System.out.println(stack.isEmpty()); // false
    }
}
```
**优点**：
- **性能更好**：比 `Stack` 快，因为 `Stack` 是基于 `Vector`，而 `ArrayDeque` 直接基于数组，操作更快。
- **非线程安全**，但对于大多数单线程场景更优。

**注意**：不要用 `offerFirst()` 或 `pollFirst()`，因为它们是 `Queue` 的方法，而 `Deque` 既可以作为栈，也可以作为队列。

---

### 3. **使用 `LinkedList`（实现 `Deque`）**
`LinkedList` 也是 `Deque` 的实现，可以用作栈，但它的性能不如 `ArrayDeque`，因为它是链表存储，会有更多的对象引用和内存占用。

#### **示例**
```java
import java.util.Deque;
import java.util.LinkedList;

public class StackWithLinkedList {
    public static void main(String[] args) {
        Deque<Integer> stack = new LinkedList<>();
        
        stack.push(10);
        stack.push(20);
        stack.push(30);
        
        System.out.println(stack.peek()); // 30
        System.out.println(stack.pop());  // 30
        System.out.println(stack.isEmpty()); // false
    }
}
```
**缺点**：
- `LinkedList` 需要额外的存储空间（节点指针）。
- 相比 `ArrayDeque`，链表的缓存效率低，导致访问速度稍慢。

---

### 4. **使用数组手动实现栈**
如果想自己实现栈结构，可以使用数组或 `ArrayList` 来存储数据。

#### **示例**
```java
class MyStack {
    private int[] data;
    private int top;
    
    public MyStack(int size) {
        data = new int[size];
        top = -1; // 栈为空时，top 指向 -1
    }

    public void push(int value) {
        if (top == data.length - 1) {
            throw new StackOverflowError("栈满了");
        }
        data[++top] = value;
    }

    public int pop() {
        if (isEmpty()) {
            throw new RuntimeException("栈为空");
        }
        return data[top--];
    }

    public int peek() {
        if (isEmpty()) {
            throw new RuntimeException("栈为空");
        }
        return data[top];
    }

    public boolean isEmpty() {
        return top == -1;
    }
}

public class CustomStackExample {
    public static void main(String[] args) {
        MyStack stack = new MyStack(5);
        stack.push(10);
        stack.push(20);
        stack.push(30);

        System.out.println(stack.peek()); // 30
        System.out.println(stack.pop());  // 30
        System.out.println(stack.isEmpty()); // false
    }
}
```
**优点**：
- 可以自己控制栈的行为。

**缺点**：
- 需要手动扩容。
- 不如 `ArrayDeque` 方便。

---

### **总结**
| 方法         | 线程安全             | 推荐场景                       | 主要 API                    |
| ------------ | -------------------- | ------------------------------ | --------------------------- |
| `Stack`      | **是**（同步）       | **不推荐**（除非需要线程安全） | `push()`, `pop()`, `peek()` |
| `ArrayDeque` | **否**（单线程更快） | **推荐**（大多数情况）         | `push()`, `pop()`, `peek()` |
| `LinkedList` | **否**               | **可选**（如果需要链表结构）   | `push()`, `pop()`, `peek()` |
| 数组手写栈   | **否**               | **学习用途**                   | `push()`, `pop()`, `peek()` |

**最佳选择**：
- **单线程环境：`ArrayDeque`（最快）**
- **多线程环境：`Stack`（线程安全，但性能较低）**
- **如果需要链表结构：`LinkedList`（但一般不推荐）**
- **自己实现：数组模拟栈（用于理解栈的原理）**

如果没有特殊需求，推荐 **`ArrayDeque`** 作为 Java 的栈实现。





# **为什么 `Deque` 还能像 `Stack` 一样用？**



你问得很好！虽然 `Deque<Integer>` 是 **双端队列**，但在实现 **单调栈** 时，我们**仍然可以只用 `push()`、`pop()` 和 `peek()`，而不需要 `peekLast()`**。  

---

## **为什么 `Deque` 还能像 `Stack` 一样用？**
- `Deque` 既可以当 **队列**（FIFO）用，也可以当 **栈**（LIFO）用。
- **我们只使用 `Deque` 的栈功能**，**即操作栈顶元素**，所有的操作都基于 **队列的一端（栈顶）**。

---

## **Deque 作为栈的常用方法**
| 方法        | 作用                       | 传统 `Stack` 对应方法 |
| ----------- | -------------------------- | --------------------- |
| `push(E e)` | **入栈**（压入栈顶）       | `stack.push(e)`       |
| `pop()`     | **出栈**（移除栈顶元素）   | `stack.pop()`         |
| `peek()`    | **获取栈顶元素（不移除）** | `stack.peek()`        |

所以，使用 `Deque` 作为 **单调栈** 时，我们仍然可以写：
```java
Deque<Integer> stack = new ArrayDeque<>();
stack.push(10);   // 压入 10
stack.push(20);   // 压入 20
int top = stack.peek();  // 获取栈顶元素（20），但不弹出
int popped = stack.pop(); // 弹出 20
```
这和 `Stack<Integer>` 的行为完全一致！  

---

## **为什么不需要 `peekLast()`？**
`Deque` 是 **双端队列**，所以它有：
- `peekFirst()` **（查看队列头部元素）**
- `peekLast()` **（查看队列尾部元素）**

但在**单调栈**的应用场景下：
- **我们只关心栈顶元素**，即 `push()`、`pop()` 操作的一端。
- **在 `Deque` 中，栈顶对应的是 `peek()`，而不是 `peekLast()`**。

所以，这里的代码：
```java
while (!stack.isEmpty() && temperatures[i] > temperatures[stack.peek()]) {
    result[stack.pop()] = i - stack.pop();
}
stack.push(i);
```
完全可以正常工作，而不需要 `peekLast()`。

---

## **什么时候用 `peekLast()`？**
如果你是**从双端队列的队尾（最后一个元素）读取**，才需要 `peekLast()`，例如：
```java
Deque<Integer> queue = new ArrayDeque<>();
queue.addLast(10);   // 添加到队尾
queue.addLast(20);   // 添加到队尾
int last = queue.peekLast(); // 获取队尾元素（20）
```
但 **在单调栈中，我们永远只操作一端，所以 `peek()` 够用了！**

---

## **总结**
- **单调栈** 仍然可以用 `Deque<Integer>` 实现，不需要 `peekLast()`。
- **在 `Deque` 里，`peek()` 就相当于 `peekLast()`，因为我们只用 `push()`/`pop()` 操作一端**。
- **这样做的好处**：`Deque` 比 `Stack` 更高效，因为 `Stack` 继承自 `Vector`，会有额外的同步开销，而 `Deque` 是 `ArrayDeque`，性能更好。

你这样思考很棒！继续加油 💪🚀







# Deque方法总结

当然可以！`Deque`（双端队列）提供了比 `Stack` 和 `Queue` 更丰富的操作方法，适用于不同的场景。我会把它的**所有方法**按照 **功能分类**，并总结它们的**使用场景**、**返回值**和**可能的异常**。

---

## **Deque 的所有方法分类**
`Deque` 主要有 4 类操作：
1. **栈操作（LIFO，后进先出）**
2. **队列操作（FIFO，先进先出）**
3. **获取元素（不删除）**
4. **删除元素**

---

## **1. 栈操作（LIFO，后进先出）**
| 方法        | 作用                     | 返回值          | 失败时返回 | 失败时是否抛异常                                      |
| ----------- | ------------------------ | --------------- | ---------- | ----------------------------------------------------- |
| `push(E e)` | **入栈**（压入栈顶）     | `void`          | -          | `IllegalStateException`（如果队列已满，通常不会发生） |
| `pop()`     | **出栈**（移除栈顶元素） | `E`（栈顶元素） | -          | `NoSuchElementException`（栈为空时抛异常）            |

🔹 **使用场景**：和 `Stack` 一样，可以用于 **深度优先搜索（DFS）、括号匹配、单调栈等**。

```java
Deque<Integer> stack = new ArrayDeque<>();
stack.push(10);  // 栈顶压入 10
stack.push(20);  // 栈顶压入 20
System.out.println(stack.pop());  // 弹出 20
```

---

## **2. 队列操作（FIFO，先进先出）**
| 方法              | 作用                   | 返回值          | 失败时返回          | 失败时是否抛异常                                      |
| ----------------- | ---------------------- | --------------- | ------------------- | ----------------------------------------------------- |
| `addFirst(E e)`   | **从头部添加**（入队） | `void`          | -                   | `IllegalStateException`（如果队列已满，通常不会发生） |
| `addLast(E e)`    | **从尾部添加**（入队） | `void`          | -                   | `IllegalStateException`（如果队列已满，通常不会发生） |
| `removeFirst()`   | **从头部移除**（出队） | `E`（头部元素） | -                   | `NoSuchElementException`（队列为空时抛异常）          |
| `removeLast()`    | **从尾部移除**         | `E`（尾部元素） | -                   | `NoSuchElementException`（队列为空时抛异常）          |
| `offerFirst(E e)` | **从头部添加**（入队） | `boolean`       | `false`（添加失败） | **不会抛异常**                                        |
| `offerLast(E e)`  | **从尾部添加**（入队） | `boolean`       | `false`（添加失败） | **不会抛异常**                                        |
| `pollFirst()`     | **从头部移除**（出队） | `E`（头部元素） | `null`（队列为空）  | **不会抛异常**                                        |
| `pollLast()`      | **从尾部移除**         | `E`（尾部元素） | `null`（队列为空）  | **不会抛异常**                                        |

🔹 **使用场景**：
- `addLast()` + `removeFirst()` 用作 **普通队列（FIFO）**。
- `addFirst()` + `removeFirst()` 用作 **双端队列**，可以在**队头和队尾都进行操作**。
- `pollFirst()` / `pollLast()` 在队列为空时 **不会抛异常**，更安全。

```java
Deque<Integer> queue = new ArrayDeque<>();
queue.addLast(1);
queue.addLast(2);
System.out.println(queue.removeFirst()); // 输出 1
System.out.println(queue.pollFirst());   // 输出 2
System.out.println(queue.pollFirst());   // 输出 null（队列已空）
```

---

## **3. 获取元素（不删除）**
| 方法          | 作用                       | 返回值          | 失败时返回         | 失败时是否抛异常                             |
| ------------- | -------------------------- | --------------- | ------------------ | -------------------------------------------- |
| `getFirst()`  | **获取头部元素**（不删除） | `E`（头部元素） | -                  | `NoSuchElementException`（队列为空时抛异常） |
| `getLast()`   | **获取尾部元素**（不删除） | `E`（尾部元素） | -                  | `NoSuchElementException`（队列为空时抛异常） |
| `peekFirst()` | **获取头部元素**（不删除） | `E`（头部元素） | `null`（队列为空） | **不会抛异常**                               |
| `peekLast()`  | **获取尾部元素**（不删除） | `E`（尾部元素） | `null`（队列为空） | **不会抛异常**                               |
| `peek()`      | **获取栈顶元素**（不删除） | `E`（栈顶元素） | `null`（栈为空）   | **不会抛异常**                               |

🔹 **使用场景**：
- `peekFirst()` / `peekLast()` 用于队列，**不会抛异常**，推荐使用！
- `getFirst()` / `getLast()` 用于队列，**队列为空时会抛异常**。
- `peek()` **用于栈**（等价于 `peekFirst()`）。

```java
Deque<Integer> deque = new ArrayDeque<>();
deque.addLast(5);
deque.addLast(10);
System.out.println(deque.peekFirst()); // 5
System.out.println(deque.peekLast());  // 10
```

---

## **4. 删除元素**
| 方法                              | 作用                       | 返回值    | 失败时返回        | 失败时是否抛异常 |
| --------------------------------- | -------------------------- | --------- | ----------------- | ---------------- |
| `removeFirstOccurrence(Object o)` | **删除第一个匹配的元素**   | `boolean` | `false`（没找到） | **不会抛异常**   |
| `removeLastOccurrence(Object o)`  | **删除最后一个匹配的元素** | `boolean` | `false`（没找到） | **不会抛异常**   |

🔹 **使用场景**：如果 `Deque` 里存了多个相同的元素，但你**只想删除第一个或最后一个**，可以使用这两个方法：
```java
Deque<Integer> deque = new ArrayDeque<>();
deque.addLast(1);
deque.addLast(2);
deque.addLast(1);
deque.removeFirstOccurrence(1);  // 删除第一个 1
System.out.println(deque); // 输出 [2, 1]
```

---

## **总结**
| 目的                   | 需要的方法                                           |
| ---------------------- | ---------------------------------------------------- |
| **作为栈（LIFO）**     | `push()`、`pop()`、`peek()`                          |
| **作为队列（FIFO）**   | `addLast()`、`removeFirst()`、`peekFirst()`          |
| **获取元素（不删除）** | `peekFirst()` / `peekLast()`（推荐，不抛异常）       |
| **删除特定元素**       | `removeFirstOccurrence()` / `removeLastOccurrence()` |

`Deque` 提供了更灵活的操作，可以**同时支持栈和队列的功能**，在**单调栈、滑动窗口、双端队列**等场景中都很常用！

你可以记住：
- **只操作一端，用 `push()` / `pop()` / `peek()`**（栈）。
- **操作两端，用 `addFirst()` / `addLast()` / `removeFirst()` / `removeLast()`**（双端队列）。

希望这份表格和示例能帮助你更好地理解 `Deque`！🚀









是的，一般情况下，**推荐使用 `offer`、`poll`、`peek` 这一类方法**，因为它们在操作失败时不会抛出异常，而是返回一个特殊值（如 `false` 或 `null`），这样可以**避免额外的异常处理逻辑，提高代码的健壮性**。

---

## **为什么更推荐 `offer`、`poll`、`peek`？**
- **不会抛异常**：即使队列为空或已满，也不会抛 `NoSuchElementException` 或 `IllegalStateException`。
- **更安全**：避免因为队列为空而导致程序崩溃。
- **更高效**：减少 try-catch 代码，提高可读性。

---

## **对比 `add` / `remove` / `element` 与 `offer` / `poll` / `peek`**
| 操作类型 | 抛异常方法（❌ 不推荐）    | 不抛异常方法（✅ 推荐）           |
| -------- | ------------------------- | -------------------------------- |
| **插入** | `add(E e)`（满时抛异常）  | `offer(E e)`（满时返回 `false`） |
| **移除** | `remove()`（空时抛异常）  | `poll()`（空时返回 `null`）      |
| **获取** | `element()`（空时抛异常） | `peek()`（空时返回 `null`）      |

---

## **推荐使用 `offer`、`poll`、`peek` 的场景**
1. **作为普通队列（FIFO）使用**
   ```java
   Deque<Integer> queue = new ArrayDeque<>();
   queue.offer(10);
   queue.offer(20);
   System.out.println(queue.poll()); // 10
   System.out.println(queue.poll()); // 20
   System.out.println(queue.poll()); // null （不会抛异常）
   ```
2. **作为栈（LIFO）使用**
   ```java
   Deque<Integer> stack = new ArrayDeque<>();
   stack.offerLast(10);
   stack.offerLast(20);
   System.out.println(stack.pollLast()); // 20
   System.out.println(stack.pollLast()); // 10
   System.out.println(stack.pollLast()); // null （不会抛异常）
   ```
3. **判断队列是否为空**
   ```java
   if (queue.peek() != null) {
       System.out.println("队列不为空");
   }
   ```
   - **避免 `if (!queue.isEmpty())` 之后 `queue.remove()` 抛异常的问题！**

---

## **什么时候使用 `add`、`remove`、`element`？**
- **当你希望在操作失败时立即抛出异常，而不是返回默认值**，可以使用 `add` / `remove` / `element`。
- 适用于 **必须保证队列操作成功** 的场景，比如：
  ```java
  Deque<Integer> queue = new ArrayDeque<>();
  queue.add(1);  // 必须成功
  queue.remove(); // 必须成功，否则抛异常
  ```

---

## **结论**
✅ **如果不想处理异常，推荐使用 `offer`、`poll`、`peek`，这样代码更安全、更健壮！**





# ArrayDeque底层

### ArrayDeque 的底层实现

`ArrayDeque` 是 Java 中 `Deque`（双端队列）的一个实现，它基于 **循环数组** 进行存储，提供了 **双端队列** 的特性，可以在头部和尾部进行高效的插入和删除操作。它位于 `java.util` 包中，继承自 `AbstractCollection` 并实现了 `Deque` 接口。

---

### 1. **底层数据结构**
`ArrayDeque` 的底层使用了一个 **动态扩容的循环数组** 来存储元素。其核心字段如下：
```java
transient Object[] elements; // 存储元素的数组
transient int head;          // 头部索引（指向第一个元素）
transient int tail;          // 尾部索引（指向最后一个元素的下一个位置）
```
- `elements` 是存储数据的数组，容量固定，但可以动态扩容。
- `head` 记录当前队列的头部索引。
- `tail` 记录当前队列的尾部索引（指向下一个插入位置）。
- 由于 `ArrayDeque` 是循环数组，因此 `head` 和 `tail` 可能在数组的不同位置，形成环状结构。

---

### 2. **插入与删除**
`ArrayDeque` 支持 **双端插入和删除**，并且这些操作的时间复杂度为 **O(1)**（均摊）。

#### **(1) 从队列头部插入 (`addFirst(E e)`)**
```java
public void addFirst(E e) {
    if (e == null)
        throw new NullPointerException();
    elements[head = (head - 1) & (elements.length - 1)] = e;
    if (head == tail) // 说明数组已满，需要扩容
        doubleCapacity();
}
```
- `head = (head - 1) & (elements.length - 1)` 计算新的头部索引，并存入元素。
- 这里使用了 **位运算**，本质是 **`head - 1` 取模 `elements.length`**，用于实现 **循环数组** 的索引计算。
- 如果 `head` 和 `tail` 相遇，说明数组已满，触发扩容。

#### **(2) 从队列尾部插入 (`addLast(E e)`)**
```java
public void addLast(E e) {
    if (e == null)
        throw new NullPointerException();
    elements[tail] = e;
    tail = (tail + 1) & (elements.length - 1);
    if (head == tail)
        doubleCapacity();
}
```
- 直接在 `tail` 位置存入元素，然后 `tail` 前进一个位置。
- 仍然使用 **位运算** 进行取模计算，确保循环数组的索引正确。

#### **(3) 从队列头部删除 (`removeFirst()`)**
```java
public E removeFirst() {
    int h = head;
    E result = (E) elements[h];
    if (result == null)
        throw new NoSuchElementException();
    elements[h] = null; // 释放对象，避免内存泄漏
    head = (h + 1) & (elements.length - 1);
    return result;
}
```
- 取出 `head` 位置的元素，将其置空，并将 `head` 指针向前移动。
- `head = (h + 1) & (elements.length - 1)` 也是循环数组的索引计算。

#### **(4) 从队列尾部删除 (`removeLast()`)**
```java
public E removeLast() {
    int t = (tail - 1) & (elements.length - 1);
    E result = (E) elements[t];
    if (result == null)
        throw new NoSuchElementException();
    elements[t] = null;
    tail = t;
    return result;
}
```
- `tail` 先回退一格，然后取出元素并删除。

---

### 3. **扩容机制**
`ArrayDeque` 采用 **双倍扩容** 机制，即当队列满时，数组的大小会变为原来的 **两倍**，并将元素重新排列。

```java
private void doubleCapacity() {
    assert head == tail;
    int p = head;
    int n = elements.length;
    int r = n - p; // 右半部分的元素数量
    int newCapacity = n << 1; // 扩容为原来的两倍
    if (newCapacity < 0) // 超出 Integer.MAX_VALUE
        throw new IllegalStateException("Deque too big");

    Object[] newElements = new Object[newCapacity];
    System.arraycopy(elements, p, newElements, 0, r);
    System.arraycopy(elements, 0, newElements, r, p);
    elements = newElements;
    head = 0;
    tail = n;
}
```
- `r = n - p` 计算右半部分元素的数量（即从 `head` 到 `数组末尾`）。
- `System.arraycopy()` 先拷贝 `head` 右边的部分，再拷贝 `head` 左边的部分，实现数据的重排列。
- `head` 复位为 `0`，`tail` 复位为 `n`（新数组的一半）。

---

### 4. **与 `LinkedList` 的对比**
| 特性              | `ArrayDeque`   | `LinkedList`       |
| ----------------- | -------------- | ------------------ |
| 底层实现          | 循环数组       | 双向链表           |
| 随机访问          | O(1)           | O(n)               |
| 插入/删除（头尾） | O(1)           | O(1)               |
| 中间插入/删除     | O(n)           | O(n)               |
| 内存开销          | 低（数组存储） | 高（节点指针存储） |

---

### 5. **适用场景**
- **栈（LIFO）**：使用 `push(E e)` 和 `pop()` 代替 `Stack`。
- **队列（FIFO）**：使用 `addLast(E e)` 和 `removeFirst()` 代替 `Queue`。
- **双端队列（Deque）**：支持双端插入删除，适用于 **滑动窗口**、**缓存** 之类的场景。

---

### 6. **总结**
1. **`ArrayDeque` 底层是一个循环数组**，通过 `head` 和 `tail` 进行管理。
2. **插入、删除的时间复杂度均摊为 O(1)**，但中间插入和删除的时间复杂度是 O(n)。
3. **使用按位与运算 `(index & (length - 1))` 进行索引计算**，确保循环数组的高效性。
4. **满了会进行 2 倍扩容**，但不会进行缩容，所以如果数据量减少过多，需要手动 trim。
5. **比 `LinkedList` 更节省内存**，因为 `LinkedList` 需要存储额外的指针。

---

这就是 `ArrayDeque` 的底层原理，它结合了 **数组的高效随机访问** 和 **链表的高效插入删除**，是 Java 中非常常用的 **双端队列** 实现。













# BLockingQueue

### 🟦 Java 阻塞队列详解：`ArrayBlockingQueue` vs `LinkedBlockingQueue`

Java 中的阻塞队列（BlockingQueue）是多线程场景下的重要数据结构，`ArrayBlockingQueue` 和 `LinkedBlockingQueue` 是最常用的两个实现。它们都在 `java.util.concurrent` 包中，并实现了 `BlockingQueue<E>` 接口。

------

### ✅ 一、共同点

| 特性                  | 说明                                                  |
| --------------------- | ----------------------------------------------------- |
| 支持阻塞读写          | 若队列为空，`take()` 会阻塞；若队列满，`put()` 会阻塞 |
| 支持线程安全          | 内部都使用了加锁机制，确保线程安全                    |
| 用于生产者-消费者模型 | 非常适合多线程任务队列                                |

------

### 🟨 二、`ArrayBlockingQueue` 简介

- **基于数组**的有界队列（固定长度）
- FIFO 先进先出顺序
- 内部使用 **一个 ReentrantLock + 两个 Condition**（分别控制 put 和 take）
- 需要预先指定容量

```java
BlockingQueue<String> queue = new ArrayBlockingQueue<>(10);
```

------

### 🟩 三、`LinkedBlockingQueue` 简介

- **基于链表**的有界或无界队列
- 默认容量为 `Integer.MAX_VALUE`（几乎相当于无限大）
- 内部使用 **两个独立的锁**：putLock 和 takeLock，实现更高并发性能
- 每个操作分别锁定头或尾，提高吞吐量

```java
BlockingQueue<String> queue = new LinkedBlockingQueue<>(1000); // 指定容量
```

------

### 🧠 四、核心区别对比

| 特性     | `ArrayBlockingQueue`    | `LinkedBlockingQueue`       |
| -------- | ----------------------- | --------------------------- |
| 数据结构 | 数组                    | 链表                        |
| 是否有界 | 有界（必须设定容量）    | 可有界，默认无界            |
| 内部锁   | 单一锁（ReentrantLock） | 双锁（putLock 和 takeLock） |
| 并发性能 | 相对较低                | 更高（因为读写可并发）      |
| 内存开销 | 较低（数组固定）        | 较高（链表动态创建节点）    |
| 适用场景 | 内存敏感、并发压力不大  | 高并发场景下的任务队列      |

------

### 🔒 加锁机制区别详解

#### ✅ `ArrayBlockingQueue`

```java
final ReentrantLock lock = new ReentrantLock();
final Condition notEmpty = lock.newCondition();
final Condition notFull = lock.newCondition();
```

- 所有操作都使用 **同一个锁**
- 每次 `put()` 和 `take()` 都需要完整加锁，**读写不能并发**

#### ✅ `LinkedBlockingQueue`

```java
final ReentrantLock putLock = new ReentrantLock();
final ReentrantLock takeLock = new ReentrantLock();
```

- `put()` 和 `take()` 使用不同的锁，**允许同时读写**
- 更适合高吞吐量的任务处理队列

- 内部使用 **两个 `ReentrantLock`**：`putLock` 和 `takeLock`
- `put()` 和 `take()` 可以**并发进行**，提升吞吐
- 配合两个 `Condition`（notFull, notEmpty）控制阻塞等待

这种双锁机制优于 `ArrayBlockingQueue` 的单锁，实现了更好的并发性能。

------

### 🧪 简单示例代码

```java
BlockingQueue<String> queue1 = new ArrayBlockingQueue<>(10);
BlockingQueue<String> queue2 = new LinkedBlockingQueue<>(1000);

queue1.put("task");  // 若满，阻塞
String task = queue1.take(); // 若空，阻塞
```

------

### 🧩 总结建议

| 需求场景                           | 推荐队列                     |
| ---------------------------------- | ---------------------------- |
| 内存固定，容量有限制（如硬件队列） | `ArrayBlockingQueue`         |
| 高并发任务处理、线程池任务队列     | `LinkedBlockingQueue`        |
| 需要阻塞队列但又要高吞吐           | `LinkedBlockingQueue` 更适合 |

------

是否需要我画一张它们加锁机制的结构图帮助你更直观地理解？

# ---------------------

# String

## 例题：

https://leetcode.cn/problems/reverse-words-in-a-string/description/?envType=study-plan-v2&envId=top-interview-150



很好！你给的这两道题（最长公共前缀 和 反转字符串中的单词）涵盖了 Java 中 `String` 类常用的很多方法。下面我将结合它们**详细整理并讲解 Java 中 `String` 的常用方法**，包括：

------

## 🧩 一、查找和判断类方法

### `startsWith(String prefix)`

- 判断字符串是否以某个前缀开头。

- 示例（用于“最长公共前缀”）：

  ```java
  str.startsWith("pre"); // true or false
  ```

### `contains(CharSequence s)`

- 判断字符串中是否包含某个子串。

  ```java
  str.contains("abc");
  ```

### `indexOf(String str)`

- 返回子串第一次出现的位置，找不到返回 -1。

  ```java
  str.indexOf("a");
  ```

### `lastIndexOf(String str)`

- 返回子串最后一次出现的位置。

  ```java
  str.lastIndexOf("a");
  ```

------

## ✂️ 二、截取和裁剪类方法

### `substring(int beginIndex)`

- 从指定索引处开始截取到结尾。

  ```java
  String s = "hello";
  s.substring(2); // "llo"
  ```

### `substring(int beginIndex, int endIndex)`

- 截取 `beginIndex` 到 `endIndex - 1` 的部分。

  ```java
  "abcdef".substring(1, 4); // "bcd"
  ```

### `trim()`

- 去除字符串前后多余的空格。

- 示例（用于“反转字符串中的单词”）：

  ```java
  "   hello world   ".trim(); // "hello world"
  ```

------

## 🧪 三、分割和拼接类方法

### `split(String regex)`

- 用正则表达式拆分字符串，返回字符串数组。

- 示例（用于“反转字符串中的单词”）：

  ```java
  "a  b c".split("\\s+"); // {"a", "b", "c"}
  ```

### `join(CharSequence delimiter, CharSequence... elements)`

- 用分隔符拼接字符串数组。

  ```java
  String.join(" ", "a", "b", "c"); // "a b c"
  ```

------

## 🔁 四、替换与正则处理

### `replace(String old, String new)`

- 替换所有匹配子串（不使用正则）。

  ```java
  "a_b_c".replace("_", "-"); // "a-b-c"
  ```

### `replaceAll(String regex, String replacement)`

- 正则匹配替换。

  ```java
  "a   b c".replaceAll("\\s+", " "); // "a b c"
  ```

------

## 🔤 五、大小写转换和比较

### `equals(String another)`

- 精确比较两个字符串是否相同（区分大小写）。

### `equalsIgnoreCase(String another)`

- 不区分大小写比较两个字符串是否相同。

### `toLowerCase()` / `toUpperCase()`

- 字符大小写转换。

------

## 🧰 六、构造与辅助类（StringBuilder）

虽然 `String` 是不可变对象，但对于大量拼接操作（如反转字符串中的单词），我们通常使用：

### `StringBuilder` 类（可变字符串容器）

```java
StringBuilder sb = new StringBuilder();
sb.append("hello");
sb.append(" ");
sb.append("world");
String result = sb.toString(); // "hello world"
```

相比 `+` 拼接效率更高，特别是循环拼接中。

------

## 🧮 七、字符串数组与集合常用结合用法

```java
String[] arr = {"a", "b", "c"};
List<String> list = Arrays.asList(arr);  // String数组转List

String joined = String.join(",", list); // "a,b,c"
```

------

## 🧵 总结：结合题目

| 方法            | 应用场景                     | 用在哪题           |
| --------------- | ---------------------------- | ------------------ |
| `startsWith()`  | 判断是否为公共前缀           | 最长公共前缀       |
| `substring()`   | 缩短前缀或提取子串           | 最长公共前缀       |
| `trim()`        | 去除首尾空格                 | 反转字符串中的单词 |
| `split()`       | 将字符串按空格切分为单词数组 | 反转字符串中的单词 |
| `StringBuilder` | 逆序拼接单词                 | 反转字符串中的单词 |



------

# `String.split(String regex)` 方法详解

### 📌 定义：

```java
public String[] split(String regex)
```

这个方法使用正则表达式（**regex**）作为分隔符，把原字符串拆分成一个字符串数组。

------

## 🔍 重点在这个参数是「正则表达式」而不是普通字符串！

------

## ✅ 常用示例（基础）

| 原字符串  | regex    | 结果                  | 说明                         |
| --------- | -------- | --------------------- | ---------------------------- |
| `"a,b,c"` | `","`    | `["a", "b", "c"]`     | 逗号分隔                     |
| `"a b c"` | `" "`    | `["a", "b", "", "c"]` | 单个空格分隔，连续空格变空串 |
| `"a b c"` | `"\\s+"` | `["a", "b", "c"]`     | 任意多个空格分隔             |
| `"1.2.3"` | `"\\."`  | `["1", "2", "3"]`     | 特殊字符需要转义             |
| `"abc"`   | `""`     | `["a", "b", "c"]`     | 拆成单个字符                 |

------

## ⚠️ 注意事项（极易犯错）：

### 1. 分隔符是正则表达式，不是纯文本

例如 `split(".")` 是错误的。`.` 在正则中表示「任意字符」！

```java
"a.b.c".split(".");      // 错误！结果是空数组
"a.b.c".split("\\.");    // 正确，结果是 ["a", "b", "c"]
```

### 2. 空格是 `\\s`，多个空格是 `\\s+`

```java
String s = "  a  b  c  ";
s.trim().split("\\s+"); // 去除首尾空格后，再用多个空格分隔 => ["a", "b", "c"]
```

------

## ✨ 常用正则表达式（regex）参数总结

| 表达式   | 含义                     | 示例                          |
| -------- | ------------------------ | ----------------------------- |
| `" "`    | 一个空格                 | 会产生空字符串（如 `"a b"`）  |
| `"\\s+"` | 任意数量的空白符（推荐） | `"a b"` → `["a", "b"]`        |
| `"\\."`  | 字符“.”，需转义          | `"1.2.3"` → `["1","2","3"]`   |
| `"\\d"`  | 单个数字                 | `"a1b2c"` → `["a", "b", "c"]` |
| `""`     | 每个字符                 | `"abc"` → `["a", "b", "c"]`   |

------

## 🧠 示例代码对比：

```java
public class SplitDemo {
    public static void main(String[] args) {
        String s = "a   b c";
        String[] parts = s.trim().split("\\s+"); // 推荐用法
        for (String word : parts) {
            System.out.println(word);
        }
    }
}
```

输出：

```
a
b
c
```

------

## 🧵 结语

- `split()` 的参数是**正则表达式**，所以 `.`、`|`、`*` 等特殊字符都需要加 `\\` 转义。
- 若处理空格、符号、多个分隔符等情况，推荐使用 `\\s+`、`\\.`、`\\d+` 等表达式。

------

是否需要我再讲讲如何**不使用 split() 手动解析字符串**，或者你对正则表达式还想更深入了解？
