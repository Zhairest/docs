# Java 集合体系

## 分为 Collection 和 Map

Java Collections Framework（JCF）以两大根接口为中心：

- **Collection**：单列容器（元素序列），再细分为 **List**、**Set**、**Queue/Deque**。
- **Map**：键值对容器（key→value 映射），有 **SortedMap/NavigableMap**、**ConcurrentMap** 等扩展。

这两条线都支持迭代、算法（排序、搜索、聚合）以及 Java 8+ 的 Stream 与函数式 API。



### Collection 家族（详细补充）

#### List（有序，可重复）

**ArrayList（动态数组）**

- **实现**：基于 `Object[]` 的可增长数组；默认初始容量 10（JDK 8），扩容通常按 **1.5×**。
- **复杂度**：随机访问 `get/set` O(1)；尾部 `add` 摊还 O(1)；中间插删需要搬迁元素 O(n)。
- **特性**：允许 `null`；**fail-fast** 迭代器（并发结构修改抛 `ConcurrentModificationException`）。
- **技巧**：
  - 已知规模时用 `new ArrayList<>(expected)` 或 `ensureCapacity` 减少扩容。
  - `subList` 返回**视图**（结构共享），修改会反映到原列表。
  - 排序用 `list.sort(Comparator)`（TimSort，稳定排序）。
  - 迭代删除用 `Iterator.remove()` 或 `removeIf`，避免边遍历边 `list.remove(i)` 造成错位。

**LinkedList（双向链表，同时实现 Deque）**

- **实现**：双向链表节点，适合首尾操作。
- **复杂度**：`addFirst/addLast/removeFirst/removeLast` O(1)；按索引 `get` O(n)。
- **特性**：允许 `null`；内存开销相对较大（每节点额外两个指针）。
- **提示**：作为队列/栈一般用 `ArrayDeque` 更快（更好的 CPU 缓存局部性）。

**CopyOnWriteArrayList（读多写少并发）**

- **实现**：写操作会复制底层数组；读操作无锁，迭代遍历**快照**，不会抛 CME。
- **代价**：写入 O(n) 且占用额外内存；不适合大集合或高写入场景。
- **适用**：监听器列表、白名单/黑名单等“读远大于写”。

------

#### Set（无重复）

**HashSet（哈希集合）**

- **实现**：内部用 `HashMap<E,Object>` 存储（哨兵值占位）。
- **复杂度**：增删查平均 O(1)；允许 1 个 `null`。
- **JDK 8 优化**：桶内元素过多时会**树化**（红黑树）以抵御碰撞（典型阈值：链长 ≥ 8 且容量 ≥ 64 时树化，回落阈值约 6）。
- **要点**：元素需稳定且正确地覆写 `equals`/`hashCode`；放入后不要修改参与哈希的字段。

**LinkedHashSet（保持插入顺序）**

- **实现**：`HashSet` + 双向链表；遍历顺序为插入顺序。
- **开销**：略高于 `HashSet` 的内存与常数因子；允许 `null`。

**TreeSet（有序/可排序）**

- **实现**：基于 `TreeMap`（红黑树）。
- **复杂度**：增删查 O(log n)；**不允许 `null`**。
- **能力**：`first/last/floor/ceiling/higher/lower`、`subSet/headSet/tailSet` 均为**视图**且范围约束实时生效。
- **比较**：使用元素的 `Comparable` 或构造时提供的 `Comparator`；比较器“返回 0”即视为重复元素。

**EnumSet（枚举专用，高效）**

- **实现**：用位图表示，单个枚举类型可极高效（`long` 或 `long[]`）。
- **特性**：不允许 `null`；只接受**同一枚举类型**；遍历顺序为枚举声明顺序。
- **工厂方法**：`EnumSet.of(...)`、`allOf(E.class)`、`range(A,B)`、`noneOf(E.class)`。

------

#### Queue / Deque（队列 / 双端队列）

**ArrayDeque（推荐做栈/队列）**

- **实现**：可扩容环形数组，容量保持 2 的幂。
- **复杂度**：两端 `offer/poll/peek` 均摊 O(1)；`push/pop/peek` 可替代过时的 `Stack`。
- **特性**：**不允许 `null`**；非线程安全；迭代从头到尾。
- **提示**：比 `LinkedList` 更适合实现队列/栈。

**PriorityQueue（优先队列 / 堆）**

- **实现**：二叉堆（最小堆为默认）
- **复杂度**：`offer/poll` O(log n)，`peek` O(1)；`remove(Object)` 查找线性。
- **特性**：允许重复元素；**不允许 `null`**；**迭代顺序不保证有序**，只有反复 `poll` 才按优先级输出。
- **用法**：最大堆可用 `new PriorityQueue<>(Comparator.reverseOrder())`；常用于 Top-K、合并有序流等。

> 备注：并发/阻塞队列在 `java.util.concurrent` 中（如 `ConcurrentLinkedQueue`、`ArrayBlockingQueue`、`LinkedBlockingQueue`、`PriorityBlockingQueue`、`DelayQueue`、`SynchronousQueue`、`LinkedTransferQueue`、`ConcurrentLinkedDeque`），需要时可再展开。

------

### Map 家族（详细补充）

#### Map（键唯一）

**HashMap（通用首选）**

- **实现**：数组 + 链表/红黑树；容量为 2 的幂；默认负载因子 0.75。
- **复杂度**：平均 `put/get/remove` O(1)；碰撞极端时 JDK 8 起可退化为树内 O(log n)。
- **特性**：允许**一个** `null` 键和多个 `null` 值；非线程安全；迭代顺序**不稳定**（随扩容/哈希变化）。
- **技巧**：
  - 已知元素数 `n`：容量可粗估 `ceil(n/0.75)` 以减少扩容。
  - JDK 8 提供 `computeIfAbsent/merge/replaceAll` 简化复合操作。
  - 视图 `keySet()/values()/entrySet()` 均为**活视图**，修改会影响原 Map。

**LinkedHashMap（保持插入或访问顺序，可做 LRU）**

- **实现**：`HashMap` + 双向链表。构造时 `accessOrder=true` 可按访问顺序维护。

- **LRU 模板**：覆写 `removeEldestEntry` 实现固定容量逐出：

  ```java
  Map<K,V> lru = new LinkedHashMap<>(16, 0.75f, true) {
    protected boolean removeEldestEntry(Map.Entry<K,V> e) { return size() > 1000; }
  };
  ```

**TreeMap（有序/可排序）**

- **实现**：红黑树，`NavigableMap`。
- **复杂度**：`put/get/remove` O(log n)；范围视图 `subMap/headMap/tailMap` 为活视图。
- **特性**：**不允许 `null` 键**；值可为 `null`；迭代按自然顺序或提供的比较器。
- **能力**：`firstKey/lastKey/floorEntry/ceilingEntry/higher/lower` 等。

**Hashtable（遗留同步 Map）**

- **特性**：方法全部 `synchronized`；**不允许 `null` 键/值**；遍历用 `Enumeration`。
- **建议**：新代码不再使用；用 `ConcurrentHashMap` 或 `Collections.synchronizedMap` 替代。

------

#### 并发 & 特化

**ConcurrentHashMap（高并发）**

- **实现**：JDK 8 起基于分段桶 + CAS + 节点级锁 + 桶树化，读多操作无锁。
- **特性**：**不允许 `null` 键/值**；迭代为**弱一致**（不会抛 CME，能看到部分最新值）。
- **API 亮点**：`putIfAbsent`、`compute/computeIfAbsent/computeIfPresent`、`merge`、分治遍历 `forEach/reduce`。
- **注意**：映射函数内不要再对同一 Map 做结构性修改以免死锁/递归问题。

**ConcurrentSkipListMap（并发有序）**

- **实现**：跳表；天然有序且支持并发。
- **复杂度**：近似 O(log n)；`subMap` 等范围操作线程安全。
- **特性**：**不允许 `null` 键/值**；适合需要**并发 + 排序/范围查询**的场景。

**WeakHashMap（键弱引用）**

- **实现**：键用 `WeakReference`；键仅被 Map 引用且发生 GC 时，条目会被自动移除（清理在访问时触发）。
- **用途**：缓存、对象元数据附着（不影响对象生命周期）。
- **特性**：允许 `null` 键/值；非线程安全。

**IdentityHashMap（按 `==` 比较键）**

- **实现**：开放寻址；键比较用**引用相等**而非 `equals`。
- **用途**：对象图遍历、序列化框架内部、需要区分“同值不同对象”的场景。
- **特性**：允许 `null` 键/值；迭代顺序不可预期；不适合作为通用 Map。

**EnumMap（枚举键高效 Map）**

- **实现**：数组按 `enum.ordinal()` 索引；空间/时间开销极低。
- **特性**：**不允许 `null` 键**（值可 `null`）；迭代按枚举声明顺序；同一实例只能使用**同一枚举类型**的键。
- **适用**：状态机、配置开关、统计计数等枚举键场景。

------

### 选型与小贴士

- **通用最快**：`HashMap` / `HashSet` / `ArrayList` / `ArrayDeque`。
- **要顺序**：插入顺序用 `LinkedHashMap/LinkedHashSet/List`；排序/范围用 `TreeMap/TreeSet`。
- **高并发**：无序用 `ConcurrentHashMap`；有序用 `ConcurrentSkipListMap`。
- **枚举键/值**：`EnumMap` / `EnumSet`。
- **读多写少**：`CopyOnWriteArrayList`。
- **null 规则速记**：
  - 允许 `null`：`ArrayList`、`LinkedList`、`CopyOnWriteArrayList`、`HashSet`、`LinkedHashSet`、`HashMap`（1 个 `null` 键，值可多 `null`）、`LinkedHashMap`、`TreeMap`（仅值可 `null`）、`WeakHashMap`、`IdentityHashMap`。
  - 不允许 `null`：`TreeSet`、`ArrayDeque`、`PriorityQueue`、`ConcurrentHashMap`、`ConcurrentSkipListMap`、`Hashtable`、`EnumSet`、`EnumMap`（键）。

需要的话，我可以根据你的具体场景（数据规模、是否要排序、并发读写比例、内存敏感度）给出更精确的选型与参数（如初始容量、负载因子、堆比较器、并发度等）。







# List

## List 方法合集

### List 常用方法清单（按层次）

**Iterable（所有集合共有）**

- `iterator()` — 获取迭代器（多为 fail-fast）。
- `forEach(action)` — 逐个元素执行操作。
- `spliterator()` — 支持并行流拆分。

**Collection 通用**

- `size()` / `isEmpty()` — 大小与是否为空。
- `add(e)` / `addAll(c)` — 追加元素/集合。
- `contains(o)` / `containsAll(c)` — 是否包含。
- `remove(o)` / `removeAll(c)` / `retainAll(c)` — 删除/保留。
- `clear()` — 清空。
- `removeIf(filter)` — 按条件删除（JDK 8+）。
- `toArray()` / `toArray(T[] a)` — 转数组。
- `equals(o)` / `hashCode()` — 按顺序逐元素比较。
- `stream()` / `parallelStream()` — 生成（并行）流。

**List 专有（按位置访问）**

- `get(index)` — 取指定位置元素。
- `set(index, e)` — 替换指定位置元素。
- `add(index, e)` / `addAll(index, c)` — 在指定位置插入。
- `remove(index)` — 按位置删除。
- `indexOf(o)` / `lastIndexOf(o)` — 首次/最后索引。
- `subList(from, to)` — 子视图（与原表联动）。
- `listIterator()` / `listIterator(index)` — 双向迭代器。
- `replaceAll(op)` — 批量替换（JDK 8+）。
- `sort(comparator)` — 原地排序（JDK 8+）。
- `of(...)` / `copyOf(c)` — 构造不可变列表（JDK 9+）。

**ListIterator（双向迭代）**

- `hasNext()/next()` / `nextIndex()` — 向前遍历与索引。
- `hasPrevious()/previous()` / `previousIndex()` — 向后遍历与索引。
- `set(e)` — 替换最近返回的元素。
- `add(e)` — 在游标处插入。
- `remove()` — 删除最近返回的元素。

### 常见实现的补充方法

**ArrayList**

- `ensureCapacity(min)` — 预扩容，减少重分配。
- `trimToSize()` — 收缩到实际大小。
- `clone()` — 浅拷贝副本。

**LinkedList（也实现 Deque）**

- `addFirst(e)` / `addLast(e)` — 首尾插入。
- `offerFirst(e)` / `offerLast(e)` — 首尾插入（失败返回 false）。
- `removeFirst()` / `removeLast()` — 首尾删除（无则抛异常）。
- `pollFirst()` / `pollLast()` — 首尾删除（无则返回 null）。
- `getFirst()` / `getLast()` — 首尾访问。
- `peekFirst()` / `peekLast()` — 首尾窥视（无则返回 null）。
- `push(e)` / `pop()` — 作为栈使用。
- `removeFirstOccurrence(o)` / `removeLastOccurrence(o)` — 删除首/末次出现。
- `descendingIterator()` — 逆序迭代器。

**CopyOnWriteArrayList**

- `addIfAbsent(e)` — 不存在才添加。
- `addAllAbsent(c)` — 批量添加缺失元素（返回添加数）。
- （说明）迭代为快照：遍历不受并发写影响，但看不到后续写入。

### 小贴士（简要）

- `ArrayList` 的 `get/set` O(1)，中间插删 O(n)；`LinkedList` 随机访问 O(n)。
- `subList` 为“活视图”，与原列表结构修改会互相影响。
- 遍历时修改请用迭代器的 `remove()` 或 `removeIf`，避免 `ConcurrentModificationException`。







# Set

## Set 方法合集

### Set 常用方法清单（按层次）

**Iterable（所有集合共有）**

- `iterator()` — 获取迭代器（多数为 fail-fast）。
- `forEach(action)` — 逐个执行操作。
- `spliterator()` — 支持并行流拆分。

**Collection 通用（Set 全继承）**

- `size()` / `isEmpty()` — 大小与判空。
- `add(e)` / `addAll(c)` — 添加元素/并集；已存在则 `add` 返回 `false`。
- `contains(o)` / `containsAll(c)` — 成员/子集判断。
- `remove(o)` / `removeAll(c)` — 删除元素/差集。
- `retainAll(c)` — 交集保留。
- `clear()` — 清空。
- `removeIf(filter)` — 条件删除（JDK 8+）。
- `toArray()` / `toArray(T[] a)` — 转数组。
- `equals(o)` / `hashCode()` — **按元素集合相等（与顺序无关）**；哈希通常为元素哈希之和。
- `stream()` / `parallelStream()` — 生成（并行）流。

**Set 自身约定（接口不新增方法，重申语义）**

- **无重复**：基于 `equals` 判等；放入后不要修改参与 `equals/hashCode` 的字段。
- **顺序**：通常不保证迭代顺序（具体实现见下）。
- **null**：是否允许取决于实现（见下）。

**SortedSet 额外（有序子接口，`TreeSet` 等实现）**

- `comparator()` — 获取比较器（`null` 表示自然顺序）。
- `first()` / `last()` — 最小/最大元素。
- `headSet(to)` / `tailSet(from)` / `subSet(from, to)` — 半开区间视图（活视图）。

**NavigableSet 额外（可导航，`TreeSet`/`ConcurrentSkipListSet`）**

- `lower(e)` / `floor(e)` — 严格小于/小于等于 e 的最大元素。
- `ceiling(e)` / `higher(e)` — 大于等于/严格大于 e 的最小元素。
- `pollFirst()` / `pollLast()` — 取出并删除最小/最大元素。
- `descendingSet()` / `descendingIterator()` — 逆序视图与迭代。

------

### 常见实现与特性

**HashSet（哈希集合）**

- **特点**：增删查平均 O(1)；**允许 1 个 `null`**；迭代顺序不保证。
- **细节**：JDK 8 起桶过长会树化（抗碰撞）；`clone()` 浅拷贝。

**LinkedHashSet（插入顺序）**

- **特点**：维持**插入顺序**；性能略低于 `HashSet`；允许 `null`。
- **适用**：既要去重又要稳定遍历顺序的场景。

**TreeSet（有序红黑树，Sorted/NavigableSet）**

- **特点**：有序；范围/导航操作 O(log n)；**不允许 `null`**。
- **比较**：按元素 `Comparable` 或构造时提供的 `Comparator`；“比较结果为 0”视为重复。
- **视图**：`headSet/tailSet/subSet` 为**活视图**，受原集变动影响。

**EnumSet（枚举专用，位图实现）**

- **特点**：极快、极省内存；不允许 `null`；仅单一枚举类型。
- **工厂**：`EnumSet.of(...)`、`allOf(E.class)`、`noneOf(E.class)`、`range(A,B)`、`complementOf(s)`。
- **顺序**：按**枚举声明顺序**遍历。

**CopyOnWriteArraySet（读多写少并发）**

- **特点**：写时复制，读无锁；迭代为**快照**（不抛 CME，遍历看不到后续写入）。
- **代价**：写入 O(n) 且内存开销较大；适合小集合、读远大于写。

**ConcurrentSkipListSet（并发有序集合）**

- **特点**：跳表结构，支持并发与排序/范围查询；**不允许 `null`**。
- **迭代**：弱一致（可见部分最新元素，不抛 CME）；支持 `NavigableSet` 全部导航方法。

**其他常见方式**

- `Collections.synchronizedSet(set)` — 简单同步包装（遍历需手动同步）。
- `ConcurrentHashMap.newKeySet()` — 基于 CHM 的高并发无序 Set（键视图）。

------

### 小贴士（速记要点）

- **等价与哈希**：`equals/hashCode` 要匹配元素判等；作为元素放入 Set 的对象，其等价性相关字段不要变。
- **批操作语义**：`addAll`=并集，`retainAll`=交集，`removeAll`=差集。
- **顺序诉求**：要稳定顺序选 `LinkedHashSet`；要排序/范围查询选 `TreeSet`/`ConcurrentSkipListSet`。
- **null 规则**：`HashSet/LinkedHashSet` 可含 `null`；`TreeSet/EnumSet/ConcurrentSkipListSet` **不可**。





# Queue/Deque

## Queue方法合集

### Queue 常用方法清单（按层次）

**语义速记（成对方法的差别）**

- `add(e)` / `offer(e)` — 入队；**容量满时**：`add` 抛异常，`offer` 返回 `false`。
- `remove()` / `poll()` — 出队；**空队列时**：`remove` 抛异常，`poll` 返回 `null`。
- `element()` / `peek()` — 仅查看队首；**空队列时**：`element` 抛异常，`peek` 返回 `null`。

> 绝大多数队列**不允许 `null`**（以免和“空值”语义冲突）。

------

**Queue 接口（核心）**

- `offer(e)` — 尝试入队（失败返回 `false`）。
- `add(e)` — 入队（失败抛异常）。
- `poll()` — 出队并返回队首（空返回 `null`）。
- `remove()` — 出队（空抛异常）。
- `peek()` — 查看队首（空返回 `null`）。
- `element()` — 查看队首（空抛异常）。

------

**Deque 接口（双端队列，继承 Queue）**

- `addFirst(e)` / `addLast(e)` — 首/尾插入（失败抛异常）。
- `offerFirst(e)` / `offerLast(e)` — 首/尾插入（失败返回 `false`）。
- `removeFirst()` / `removeLast()` — 首/尾出队（空抛异常）。
- `pollFirst()` / `pollLast()` — 首/尾出队（空返回 `null`）。
- `getFirst()` / `getLast()` — 查看首/尾（空抛异常）。
- `peekFirst()` / `peekLast()` — 查看首/尾（空返回 `null`）。
- `push(e)` / `pop()` — 作为**栈**使用（相当于 `addFirst` / `removeFirst`）。
- `removeFirstOccurrence(o)` / `removeLastOccurrence(o)` — 删首/末次出现的元素。
- `descendingIterator()` — 逆序迭代器。

------

**BlockingQueue（阻塞队列）**

- `put(e)` — **满则阻塞**直到可入队。
- `take()` — **空则阻塞**直到有元素。
- `offer(e, timeout, unit)` — 指定超时的入队尝试。
- `poll(timeout, unit)` — 指定超时的出队等待。
- `remainingCapacity()` — 剩余容量（无界队列通常返回 `Integer.MAX_VALUE`）。
- `drainTo(c)` / `drainTo(c, max)` — 批量转移到集合并清空相应元素。

> 规则：**不允许 `null`**；`add` 在满时抛异常，`offer` 在满时返回 `false`。

**BlockingDeque（阻塞双端队列）**

- `putFirst(e)` / `putLast(e)` — 阻塞首/尾插入。
- `takeFirst()` / `takeLast()` — 阻塞首/尾获取。
- `offerFirst/offerLast(e, t, u)`、`pollFirst/pollLast(t, u)` — 带超时的首/尾操作。

**TransferQueue（可“直达”消费者）**

- `transfer(e)` — 若有等待消费者，**立刻交付**；否则阻塞直到被消费。
- `tryTransfer(e)` / `tryTransfer(e, t, u)` — 非阻塞/带超时的交付尝试。
- `hasWaitingConsumer()` / `getWaitingConsumerCount()` — 消费者等待检查。

------

### 常见实现与要点（简短提示）

**ArrayDeque（非并发、推荐的队列/栈）**

- 环形数组；两端操作摊还 O(1)；**不允许 `null`**；通常比 `LinkedList` 快。

**LinkedList（实现 Deque）**

- 双向链表；首尾操作 O(1)；随机访问 O(n)；允许 `null`。

**PriorityQueue（最小堆为默认）**

- `offer/poll` O(log n)，`peek` O(1)；**迭代不保证有序**；**不允许 `null`**。

**ConcurrentLinkedQueue / ConcurrentLinkedDeque（无界、非阻塞）**

- 基于 CAS 的无锁队列/双端队列；弱一致迭代，不抛 CME；**不允许 `null`**。

**ArrayBlockingQueue（有界，数组）**

- 需指定容量；可选**公平性**参数；`put/take` 阻塞；适合限流与背压。

**LinkedBlockingQueue / LinkedBlockingDeque（可有界/近似无界，链表）**

- 可指定容量；吞吐高于 `ArrayBlockingQueue`（但 GC 压力可能更大）。

**PriorityBlockingQueue（无界优先队列）**

- 基于堆；排序规则同 `PriorityQueue`；由于“无界”，`put` 实际不会阻塞。

**DelayQueue（按到期时间出队）**

- 元素需实现 `Delayed`；`take()` 只有在**到期**时返回；常用于定时任务。

**SynchronousQueue（容量 0，直接交换）**

- 没有存储空间；`put` 必须与 `take` 配对；常用于交接工作线程。

**LinkedTransferQueue（并发可转移）**

- 实现 `TransferQueue`；在生产者/消费者速率不匹配时减少中间排队。

------

### 小贴士（速记）

- 选择**阻塞**或**非阻塞**取决于是否需要协调生产者与消费者。

- 需要有序优先级时用 `PriorityQueue/PriorityBlockingQueue`（但遍历不保证排序）。

- 批量搬运用 `drainTo`；限流用**有界**队列（如 `ArrayBlockingQueue` 或设置 LBQ 容量）。

- 并发队列迭代通常为**弱一致**；并发场景更倾向 `offer/poll/peek` 风格以避免异常分支。

  





# Map

## Map方法合集

### Map 常用方法清单（按层次与语义）

**基础（Map 接口核心）**

- `int size()` / `boolean isEmpty()` — 元素数 / 判空。
- `boolean containsKey(Object key)` / `boolean containsValue(Object value)` — 是否含某键/值。
- `V get(Object key)` — 按键取值（无则 `null`）。
- `V put(K key, V value)` — 放入键值（返回旧值或 `null`）。
- `V remove(Object key)` — 按键删除（返回被删的旧值或 `null`）。
- `void putAll(Map<? extends K, ? extends V> m)` — 批量放入。
- `void clear()` — 清空。
- `Set<K> keySet()` — **键视图**（活视图）。
- `Collection<V> values()` — **值视图**（活视图）。
- `Set<Map.Entry<K,V>> entrySet()` — **Entry 视图**（活视图，推荐遍历修改）。

**默认方法（Java 8+，写法更简洁）**

- `V getOrDefault(Object key, V defaultValue)` — 取值或默认值。
- `void forEach(BiConsumer<? super K, ? super V> action)` — 遍历键值对。
- `void replaceAll(BiFunction<? super K, ? super V, ? extends V> f)` — 批量按函数替换值。
- `V putIfAbsent(K key, V value)` — **不存在才放入**。
- `boolean remove(Object key, Object value)` — 仅当键映射到给定值时删除。
- `boolean replace(K key, V oldValue, V newValue)` — 条件替换。
- `V replace(K key, V value)` — 简单替换（存在时）。
- `V computeIfAbsent(K key, Function<? super K, ? extends V> mf)` — 缺失则**计算并放入**。
- `V computeIfPresent(K key, BiFunction<? super K, ? super V, ? extends V> rf)` — 存在则**重新计算**。
- `V compute(K key, BiFunction<? super K, ? super V, ? extends V> rf)` — 无论是否存在都按函数计算（`null` 结果会删除映射）。
- `V merge(K key, V value, BiFunction<? super V, ? super V, ? extends V> rf)` — 合并：不存在放入，存在按函数合并。

**Entry 相关（遍历与比较）**

- `Map.Entry<K,V>`：`getKey()` / `getValue()` / `setValue(V v)`。
- `Map.Entry.comparingByKey()` / `comparingByValue()`（JDK 8+）— 生成比较器，便于按键/值排序 `entrySet()`。
- 静态工厂（JDK 9+）：`Map.of(...)`、`Map.ofEntries(...)`、`Map.entry(k,v)`、`Map.copyOf(m)`（**不可变**；不允许 `null`）。

------

### 视图与语义（很重要）

- **活视图**：`keySet()/values()/entrySet()` 与原 Map **联动**；对视图增删会影响原 Map，反之亦然。
- **遍历修改**：优先 `for (Entry e : map.entrySet())` 再配合 `e.setValue(...)` 或 `iterator.remove()`，避免结构修改导致异常。

------

### SortedMap 额外（有序映射，如 `TreeMap`）

- `Comparator<? super K> comparator()` — 比较器（`null` 表示自然顺序）。
- `K firstKey()` / `K lastKey()` — 最小/最大键。
- `SortedMap<K,V> headMap(K toKey)` — 头部视图（`toKey` **开区间**）。
- `SortedMap<K,V> tailMap(K fromKey)` — 尾部视图（`fromKey` **闭区间**）。
- `SortedMap<K,V> subMap(K fromKey, K toKey)` — 区间视图（`[fromKey, toKey)`）。

### NavigableMap 额外（可导航有序，如 `TreeMap`/`ConcurrentSkipListMap`）

- 定位：`lowerKey(k)` / `floorKey(k)` / `ceilingKey(k)` / `higherKey(k)` — 严小/小等/大等/严大。
- Entry 版：`lowerEntry(k)` / `floorEntry(k)` / `ceilingEntry(k)` / `higherEntry(k)`。
- 端点：`firstEntry()` / `lastEntry()`；`pollFirstEntry()` / `pollLastEntry()`（取出并删除）。
- 视图：`NavigableMap<K,V> descendingMap()`；`NavigableSet<K> navigableKeySet()`；`descendingKeySet()`。
- 范围（含边界控制）：
  - `subMap(from, fromInclusive, to, toInclusive)`
  - `headMap(to, inclusive)` / `tailMap(from, inclusive)`

------

### ConcurrentMap 额外（并发语义，如 `ConcurrentHashMap`）

- `V putIfAbsent(K,V)` / `boolean remove(K,V)` / `boolean replace(K, oldV, newV)` / `V replace(K,V)` — **原子**复合操作。
- 还重写 `compute* / merge / forEach / replaceAll` 以提供**线程安全**的原子语义。
- 其他（实现特有）：`mappingCount()`（`ConcurrentHashMap`，返回 `long` 规模估计）、`newKeySet()`（静态工厂，创建并发 Set 视图）。

------

### 常见实现的小补充（与方法使用相关）

**HashMap / LinkedHashMap**

- 允许 1 个 `null` 键、多个 `null` 值；`LinkedHashMap` 维持**插入/访问顺序**，可通过覆写 `removeEldestEntry` 实现 LRU。

**TreeMap**

- **不允许 `null` 键**；完全实现 `NavigableMap`，适合范围/有序操作。

**Hashtable**（遗留）

- 所有方法同步；**不允许 `null` 键/值**；新项目不推荐。

**WeakHashMap**

- 键为弱引用；键被回收后条目会在访问时清理，常用于缓存。

**IdentityHashMap**

- 用 `==` 判等键；语义特殊，不用于常规业务键值映射。

**EnumMap**

- 键为单一枚举类型；数组实现，速度/内存极优；键**不允许 `null`**。

------

### 易错点速记

- **复合操作需原子**：`if (!map.containsKey(k)) map.put(k,v);` 在并发下不安全，用 `putIfAbsent/computeIfAbsent`。
- **迭代时修改**：优先在 `entrySet()` 上用迭代器的 `remove()`，或用 `removeIf`/`replaceAll`/`compute*` 类方法。
- **比较器与等价**：有序 Map（`TreeMap`）的比较器应与业务等价性一致，否则会出现“看似不同但被覆盖”的键。
- **不可变 Map**：`Map.of/copyOf` 返回不可变对象，**不允许 `null`**，修改会抛 `UnsupportedOperationException`。

需要的话，我可以基于你的使用场景（比如本地缓存、计数统计、LRU、并发读写）给出一套**方法组合范式**与简短代码模板。







## Map方法 表格

### Map 常用方法（表格版）

**核心方法（Map 接口）**

| 方法                                    | 作用              | 返回值/异常         | 备注                               |
| --------------------------------------- | ----------------- | ------------------- | ---------------------------------- |
| `size()` / `isEmpty()`                  | 获取元素数/判空   | `int` / `boolean`   | —                                  |
| `containsKey(key)` / `containsValue(v)` | 判断是否包含键/值 | `boolean`           | 值查找通常为线性                   |
| `get(key)`                              | 取值              | `V` 或 `null`       | `null` 也可能表示“存在但值为 null” |
| `put(key, value)`                       | 新增/覆盖         | 旧值或 `null`       | 覆盖会返回旧值                     |
| `remove(key)`                           | 删除键            | 被删的旧值或 `null` | —                                  |
| `putAll(m)`                             | 批量放入          | `void`              | 相当于多次 `put`                   |
| `clear()`                               | 清空              | `void`              | —                                  |
| `keySet()`                              | 键视图            | `Set<K>`            | **活视图**，与原 Map 联动          |
| `values()`                              | 值视图            | `Collection<V>`     | **活视图**                         |
| `entrySet()`                            | Entry 视图        | `Set<Entry<K,V>>`   | **活视图**，遍历/改值首选          |

**Java 8+ 默认方法**

| 方法                     | 作用                 | 返回值/异常   | 典型用途      |
| ------------------------ | -------------------- | ------------- | ------------- |
| `getOrDefault(k, def)`   | 取值或默认值         | `V`           | 读时兜底      |
| `forEach((k,v)->...)`    | 遍历键值对           | `void`        | 简洁遍历      |
| `replaceAll((k,v)->nv)`  | 批量替换值           | `void`        | 映射整体变换  |
| `putIfAbsent(k,v)`       | 缺失才放入           | 旧值或 `null` | 初始化映射    |
| `remove(k,v)`            | 仅当映射为该值时删除 | `boolean`     | 条件删除      |
| `replace(k,ov,nv)`       | 仅当旧值匹配时替换   | `boolean`     | CAS 风格      |
| `replace(k,v)`           | 存在则替换           | 旧值或 `null` | 覆盖更新      |
| `computeIfAbsent(k, f)`  | 缺失则计算并放入     | 新值或现值    | 懒加载/索引   |
| `computeIfPresent(k, f)` | 存在则重算           | 新值或 `null` | 原位更新/删除 |
| `compute(k, f)`          | 无论是否存在都重算   | 新值或 `null` | 统一入口      |
| `merge(k, v, remap)`     | 合并值或新建         | 合并后值      | 计数/聚合     |

**Entry 与排序辅助**

| 方法/类型                                                    | 作用              | 备注                                       |
| ------------------------------------------------------------ | ----------------- | ------------------------------------------ |
| `Map.Entry<K,V>`                                             | 单个键值对抽象    | `getKey()/getValue()/setValue()`           |
| `Entry.comparingByKey()` / `comparingByValue()`              | 生成比较器        | 可与 `entrySet().stream().sorted(...)`配合 |
| `Map.of(...)` / `ofEntries(...)` / `entry(k,v)` / `copyOf(m)` | 构造**不可变**Map | JDK 9+；**不允许 `null`**                  |

------

### 有序子接口

**SortedMap**

| 方法                       | 作用        | 边界                |
| -------------------------- | ----------- | ------------------- |
| `comparator()`             | 获取比较器  | `null` 表示自然顺序 |
| `firstKey()` / `lastKey()` | 最小/最大键 | —                   |
| `headMap(toKey)`           | 头部视图    | `[min, toKey)`      |
| `tailMap(fromKey)`         | 尾部视图    | `[fromKey, +∞)`     |
| `subMap(from, to)`         | 区间视图    | `[from, to)`        |

**NavigableMap**

| 方法                                   | 作用                  | 说明                                        |
| -------------------------------------- | --------------------- | ------------------------------------------- |
| `lowerKey(k)` / `floorKey(k)`          | `<k` 最大 / `≤k` 最大 | “下界”                                      |
| `ceilingKey(k)` / `higherKey(k)`       | `≥k` 最小 / `>k` 最小 | “上界”                                      |
| `firstEntry()` / `lastEntry()`         | 最小/最大 Entry       | —                                           |
| `pollFirstEntry()` / `pollLastEntry()` | 取出并删除端点        | —                                           |
| `descendingMap()`                      | 逆序视图              | 还有 `navigableKeySet()/descendingKeySet()` |
| `subMap(from, incFrom, to, incTo)`     | 带闭开控制的区间      | 边界可选闭/开                               |

------

### 并发子接口

**ConcurrentMap**

| 方法                                | 作用             | 特点             |
| ----------------------------------- | ---------------- | ---------------- |
| `putIfAbsent(k,v)`                  | 原子“若无则放”   | 避免竞态         |
| `remove(k,v)`                       | 原子条件删除     | 仅当映射为该值时 |
| `replace(k,ov,nv)` / `replace(k,v)` | 原子替换         | CAS 语义         |
| `forEach/replaceAll/compute*/merge` | 线程安全默认方法 | 由实现保证原子性 |

> `ConcurrentHashMap` 还提供：`mappingCount()`（返回 `long` 规模）、`newKeySet()`（创建并发 Set 视图）。

------

### 常见实现差异（与方法语义相关）

| 实现                    | 迭代顺序              | `null` 支持                     | 其他要点                          |
| ----------------------- | --------------------- | ------------------------------- | --------------------------------- |
| `HashMap`               | 无保证                | **1 个** `null` 键，值可 `null` | 平均 O(1)；桶长大时树化           |
| `LinkedHashMap`         | 插入/访问顺序         | 同上                            | 可覆写 `removeEldestEntry` 做 LRU |
| `TreeMap`               | 有序（比较器/自然序） | **键不允许 `null`**             | 完整 `NavigableMap`               |
| `Hashtable`             | 无保证                | 都不允许 `null`                 | 遗留类，方法同步                  |
| `WeakHashMap`           | 无保证                | 允许                            | 键为弱引用，适合缓存              |
| `IdentityHashMap`       | 无保证                | 允许                            | 用 `==` 比较键                    |
| `EnumMap`               | 按枚举声明顺序        | **键不允许 `null`**             | 单一枚举键，数组实现，极快        |
| `ConcurrentHashMap`     | 无保证                | 都不允许 `null`                 | 并发友好，弱一致遍历              |
| `ConcurrentSkipListMap` | 有序                  | 都不允许 `null`                 | 并发 + 有序（跳表）               |

------

### 易错点与对照写法

| 场景             | 易错写法                            | 推荐写法                                                     |
| ---------------- | ----------------------------------- | ------------------------------------------------------------ |
| 并发“检查再插入” | `if(!m.containsKey(k)) m.put(k,v);` | `m.putIfAbsent(k,v)` 或 `m.computeIfAbsent(k, f)`            |
| 统计计数         | `m.put(k, m.get(k)+1)`              | `m.merge(k, 1, Integer::sum)`                                |
| 懒加载列表       | 手动判空再建表                      | `m.computeIfAbsent(k, kk -> new ArrayList<>()).add(x)`       |
| 遍历时删除       | `for(k: m.keySet()) m.remove(k)`    | 用 `Iterator` 的 `remove()` 或先收集后删除；或 `entrySet()` 上改 |
| 有序范围         | 手动过滤键                          | `NavigableMap.subMap(...)` / `headMap(...)` / `tailMap(...)` |
| 不可变需求       | `Collections.unmodifiableMap(...)`  | `Map.of(...)` / `Map.copyOf(...)`（更轻量，且不允许 `null`） |

需要我把你的某段**无序列表**（比如你之前的笔记）直接“转换成表格”吗？把那段内容贴过来，我可以就地改造成上面这种表格格式。