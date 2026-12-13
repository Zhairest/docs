# Java并发大纲

下面提供一个关于 Java 并发的**全面知识点导图与大纲**，帮助你系统地复习和整理面试重点。大纲分为基础概念、核心机制、工具类、原子类、高级框架以及最佳实践六大部分，每一部分都包含了关键知识点和注意事项，便于你针对性复习。

---

## Java 并发知识点导图与大纲

### 1. 并发基础与概念
- **并发与并行**  
  - 区别：并发（多个任务交替执行）与并行（多个任务同时执行）
  - 多线程 vs. 多进程
- **Java 线程模型**  
  - 线程的创建与销毁  
  - 线程生命周期（新建、就绪、运行、阻塞、终止）
- **Java 内存模型（JMM）**  
  - 内存可见性与有序性  
  - Happens-before 原则  
  - 指令重排与内存屏障

---

### 2. 线程基础

- **线程创建与启动**
  - 继承 `Thread` 类  
  - 实现 `Runnable` 接口  
  - 使用 `Callable` 与 `Future` 获取返回值
- **线程状态管理**
  - 状态转换：NEW → RUNNABLE → BLOCKED/WAITING/TIMED_WAITING → TERMINATED
  - 线程调度与优先级

---

### 3. 同步与互斥机制
- **synchronized 关键字**
  - 修饰实例方法、静态方法、代码块  
  - 隐式锁（对象锁）与类锁  
  - 注意死锁问题与性能开销
- **volatile 关键字**
  - 保证内存可见性  
  - 禁止指令重排，但不能保证原子性
- **显式锁机制（Lock）**
  - `java.util.concurrent.locks.Lock` 接口  
  - `ReentrantLock`：可重入锁、支持公平性与条件变量（Condition）
  - `ReadWriteLock`：读写分离锁，提高并发读取性能
- **AbstractQueuedSynchronizer（AQS）**
  - 同步器框架的核心原理  
  - 用于实现锁和其他同步器（如 CountDownLatch、Semaphore 等）

---

### 4. 线程间通信
- **Object 的 wait/notify/notifyAll**
  - 用于线程协作，必须在同步代码块中调用  
  - 典型场景：生产者-消费者模式
- **Condition 接口**
  - 与 Lock 配合使用，可实现更精细的线程等待和唤醒机制

---

### 5. 并发工具类（java.util.concurrent 包）
- **Executor 框架**
  - 核心接口：`Executor`、`ExecutorService`  
  - 常见实现：`ThreadPoolExecutor`、`ScheduledThreadPoolExecutor`  
  - 工具类：`Executors` 提供便捷方法创建线程池
- **Future 与 Callable**
  - 异步任务的提交与结果获取
- **并发集合**
  - `ConcurrentHashMap`、`CopyOnWriteArrayList`、`BlockingQueue`（如 ArrayBlockingQueue、LinkedBlockingQueue、PriorityBlockingQueue、DelayQueue）
- **同步辅助类**
  - `CountDownLatch`：等待多个线程完成任务  
  - `CyclicBarrier`：多线程互相等待至某个共同点  
  - `Semaphore`：信号量，控制同时访问资源的线程数  
  - `Exchanger`：用于线程之间交换数据  
  - `Phaser`：比 CountDownLatch 和 CyclicBarrier 更灵活的同步器

---

### 6. 原子类与无锁编程
- **原子变量**
  - 类似 `AtomicInteger`、`AtomicLong`、`AtomicReference` 等  
  - 基于 CAS（Compare-And-Swap）机制实现无锁操作
- **CAS 原理**
  - 通过硬件级别的原子操作实现高效并发控制  
  - ABA 问题及解决方案（如使用 AtomicStampedReference）

---

### 7. 高级并发框架与异步编程
- **Fork/Join 框架**
  - 基于分治思想：`ForkJoinPool`、`RecursiveTask`、`RecursiveAction`
  - 适用于大规模数据并行处理任务
- **CompletableFuture（Java 8）**
  - 异步编程模型，支持链式调用、组合任务、异常处理  
  - 与 Lambda 表达式结合，写出简洁的异步代码

---

### 8. 并发设计模式与最佳实践
- **常见并发设计模式**
  - 生产者-消费者模式  
  - 读写分离模式  
  - 线程安全的单例模式（双重检查锁定、枚举方式）
- **最佳实践**
  - 尽量使用 JDK 提供的并发工具类  
  - 避免过度同步，保持锁粒度小  
  - 注意死锁、饥饿、活锁等问题  
  - 合理选择线程池参数，避免资源浪费
- **调优与故障排查**
  - 监控线程状态和资源使用  
  - 使用 Profiler 工具排查并发性能瓶颈

---

## 总结

- **全面了解 Java 并发**：从基础的线程创建、状态管理，到同步机制（synchronized、Lock、volatile）以及线程间通信，再到 JMM、CAS 与原子类。
- **掌握并发工具**：充分利用 java.util.concurrent 提供的线程池、并发集合和同步辅助类，提升代码的健壮性和性能。
- **关注高级框架与设计模式**：Fork/Join、CompletableFuture 及常见的并发设计模式为你提供了更灵活和高效的并发编程思路。
- **最佳实践与调优**：在实际开发中，多关注锁的粒度、死锁问题及线程池参数设置，合理利用工具类和设计模式进行调优和排查。

这个大纲既可以作为面试复习提纲，也能作为日常深入学习 Java 并发的参考资料。希望能帮助你全面系统地回顾 Java 并发的各个关键点，并在面试中应对自如！







# java里面的锁 

太棒了！你现在已经从 JUC 走到了 Java 全锁体系的深水区了。我们来一波 **Java 中所有锁的全景式总结**，覆盖从 `synchronized` 到 JUC、从 JVM 到源码底层，**完整 + 分类清晰 + 面试一口讲清楚** 👇

------

## 🧠 一句话总纲：

> Java 中的锁分为两大类：
> **内置锁（JVM 层，synchronized）** 和
> **显示锁（JUC 层，Lock 接口及其实现）**。

------

## 🔐 Java 锁机制分类全景图：

| 分类              | 名称                     | 特点 / 用途                             |
| ----------------- | ------------------------ | --------------------------------------- |
| 🔵 内置锁（JVM层） | `synchronized`           | 基于对象监视器（monitor），JVM 原生支持 |
| 🟢 显式锁（JUC层） | `ReentrantLock`          | 可重入、灵活、支持中断/超时             |
| 🟡 读写锁          | `ReentrantReadWriteLock` | 支持读写分离                            |
| 🔴 高级读写锁      | `StampedLock`            | 支持乐观读                              |
| 🔵 信号量          | `Semaphore`              | 控制并发线程数量                        |
| 🟣 倒计时器        | `CountDownLatch`         | 等待多个线程完成                        |
| 🟠 栅栏同步器      | `CyclicBarrier`          | 线程组同步执行                          |
| 🟡 数据交换锁      | `Exchanger`              | 两线程数据交换                          |
| 🧠 原子变量锁      | `AtomicInteger` 等       | 使用 CAS 实现无锁并发控制               |

------

## 🔵 1. 内置锁（`synchronized`）

### ✅ 特点：

- JVM 语言级支持
- 作用范围：代码块、方法、对象、类
- 编译后是 **`monitorenter` / `monitorexit` 指令**
- 本质上是 **Monitor（监视器锁）**

### 🧠 优化机制（锁升级）：

| 锁类型   | 含义                             |
| -------- | -------------------------------- |
| 无锁     | 没有竞争                         |
| 偏向锁   | 只有一个线程访问，加速执行       |
| 轻量级锁 | 多线程竞争时使用 CAS 加锁        |
| 重量级锁 | 多线程高竞争时，系统阻塞线程队列 |

------

## 🟢 2. 显式锁（`Lock` 接口及实现）

### ReentrantLock（可重入锁）

- 可中断 `lockInterruptibly()`
- 可定时 `tryLock(timeout)`
- 支持多个条件队列 `newCondition()`
- 支持公平锁（先来先得）

------

## 🟡 3. 读写锁：`ReentrantReadWriteLock`

- 支持 **读读并发**
- 写锁排他（写写、读写互斥）
- 用于缓存、配置读取、读多写少业务

------

## 🔴 4. 高级锁：`StampedLock`

- 提供乐观读（无锁，后验验证）
- 写锁/悲观读锁和 `ReentrantReadWriteLock` 类似
- 不支持可重入，使用复杂但性能好

------

## 🔵 5. 信号量：`Semaphore`

- 控制资源的并发访问数量，如：
  - 限流器
  - 数据库连接池

------

## 🟣 6. 线程协作锁

| 类型             | 用途                         |
| ---------------- | ---------------------------- |
| `CountDownLatch` | 主线程等多个子线程完成       |
| `CyclicBarrier`  | 多线程到达屏障点后再统一前进 |
| `Exchanger`      | 两个线程数据交换             |

------

## 🧠 7. 原子类（轻量级“锁”）

虽然不是锁，但原子类是**基于 CAS 的无锁并发控制机制**，例如：

- `AtomicInteger`
- `AtomicReference`
- `LongAdder`（高并发下比 Atomic 更高效）

------

## 🧠 面试总结版一句话：

> Java 提供了从语言级的 `synchronized` 到 JUC 高性能的显式锁（如 `ReentrantLock`、`ReadWriteLock`、`StampedLock`），
> 并辅以各种线程协作工具（如 `CountDownLatch`、`CyclicBarrier`），
> 同时提供无锁化原子类（如 `AtomicInteger`），满足各种并发控制需求，
> 是一个功能完备、机制先进的多层锁体系。

------

如果你想，我还可以给你画一张 **“Java 锁体系全图”** 或做一个“背题口诀”帮助记忆这些锁，要不要？🎯





# 初始

## java线程六状态

<img src="Java_并发/image-20250326163040767.png" alt="image-20250326163040767" style="zoom:50%;" />

<img src="Java_并发/image-20250326192704592.png" alt="image-20250326192704592" style="zoom:50%;" />

<img src="Java_并发/image-20250326204438979.png" alt="image-20250326204438979" style="zoom: 67%;" />

## sleep 和 wait的区别是什么？

<img src="Java_并发/image-20250326163447907.png" alt="image-20250326163447907" style="zoom:50%;" />

### **sleep() 和 wait() 的区别**
`Thread.sleep()` 和 `Object.wait()` 都可以让线程暂停一段时间，但它们的作用和使用方式完全不同。

---

### **1. `sleep()` 方法**
- **属于 `Thread` 类**。
- **不会释放锁**，即使线程在 `sleep()`，其他线程仍然无法获取该线程持有的锁。
- **用于让当前线程进入“休眠”状态**，但休眠结束后线程会自动恢复执行，不需要额外的通知。
- **常用于控制执行节奏**，例如定时任务、间隔执行等。

#### **示例**
```java
class SleepExample {
    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            System.out.println("线程开始执行...");
            try {
                Thread.sleep(3000); // 休眠 3 秒
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            System.out.println("线程醒来继续执行...");
        });

        t1.start();
    }
}
```
#### **执行结果**
```
线程开始执行...
（3 秒后）
线程醒来继续执行...
```
---
### **2. `wait()` 方法**
- **属于 `Object` 类**，用于线程间通信。
- **必须在同步代码块（`synchronized`）中使用**，否则会抛 `IllegalMonitorStateException` 异常。
- **会释放锁**，使其他线程可以获取该锁，避免死锁问题。
- **需要 `notify()` 或 `notifyAll()` 唤醒线程**，否则线程会一直等待。

#### **示例**
```java
class WaitExample {
    private static final Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("线程等待...");
                try {
                    lock.wait();  // 释放锁并等待被唤醒
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                System.out.println("线程被唤醒，继续执行...");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("线程通知...");
                lock.notify(); // 唤醒等待的线程
            }
        });

        t1.start();
        try {
            Thread.sleep(1000); // 确保 t1 先进入等待状态
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        t2.start();
    }
}
```
#### **执行结果**
```
线程等待...
（1 秒后）
线程通知...
线程被唤醒，继续执行...
```

---

### **3. `sleep()` 和 `wait()` 的核心区别**
| **特性**     | **`sleep()`**        | **`wait()`**                          |
| ------------ | -------------------- | ------------------------------------- |
| **所属类**   | `Thread`             | `Object`                              |
| **锁释放**   | **不会释放锁**       | **会释放锁**                          |
| **使用范围** | 任何地方             | **必须在 `synchronized` 代码块中**    |
| **唤醒方式** | **时间到自动恢复**   | 需要 `notify()` 或 `notifyAll()` 唤醒 |
| **常见用途** | **控制线程暂停时间** | **线程间通信（生产者-消费者模型）**   |

---

### **4. 什么时候使用 `sleep()`，什么时候使用 `wait()`？**
- **如果只是让线程暂停一段时间**（比如定时任务、模拟延迟），用 **`sleep()`**。
- **如果需要线程间通信**（如生产者-消费者模式），用 **`wait()`** 搭配 `notify()`。

---
### **5. 经典面试题：sleep() + synchronized 和 wait() 的区别**
#### **示例：`sleep()` 不会释放锁**
```java
class SleepLockExample {
    private static final Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t1 获取锁，执行 sleep...");
                try {
                    Thread.sleep(3000); // 休眠期间不会释放锁
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                System.out.println("t1 释放锁");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t2 获取锁");
            }
        });

        t1.start();
        try {
            Thread.sleep(500); // 确保 t1 先执行
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        t2.start();
    }
}
```
#### **执行结果**
```
t1 获取锁，执行 sleep...
（3 秒后）
t1 释放锁
t2 获取锁
```
> **解释**：`t1` 在 `sleep()` 时仍然持有锁，导致 `t2` 只能等它执行完。

---
#### **示例：`wait()` 释放锁**
```java
class WaitLockExample {
    private static final Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t1 获取锁，执行 wait...");
                try {
                    lock.wait(); // 释放锁
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                System.out.println("t1 被唤醒");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t2 获取锁，通知 t1");
                lock.notify(); // 唤醒 t1
            }
        });

        t1.start();
        try {
            Thread.sleep(500); // 确保 t1 先执行
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        t2.start();
    }
}
```
#### **执行结果**
```
t1 获取锁，执行 wait...
t2 获取锁，通知 t1
t1 被唤醒
```
> **解释**：`t1.wait()` 释放锁，`t2` 立即获取锁并执行 `notify()`，唤醒 `t1`。

---
### **6. 总结**
- `sleep()` 用于 **让线程暂停一段时间**，但**不会释放锁**。
- `wait()` 用于 **线程间通信**，**会释放锁**，直到被 `notify()` 唤醒。

> **面试技巧**：
> - **如果问 `sleep()` 和 `wait()` 的区别？**
>   - 着重强调 **是否释放锁** 和 **使用场景**。
> - **如果问 `sleep()` 为什么不能用于线程同步？**
>   - 说明 `sleep()` 不释放锁，其他线程无法继续执行，可能导致死锁。



<img src="Java_并发/image-20250326204545144.png" alt="image-20250326204545144" style="zoom:50%;" />





## sleep会释放cpu吗？

<img src="Java_并发/image-20250326192347741.png" alt="image-20250326192347741" style="zoom:50%;" />









## `BLOCKED`（阻塞）和 `WAITING`（等待）



在 Java 线程状态中，`BLOCKED`（阻塞）和 `WAITING`（等待）都是线程无法继续执行的状态，但它们的触发条件和恢复方式不同。  

---

### **1. `BLOCKED`（阻塞状态）**
- **触发条件**：当一个线程尝试获取一个 **被其他线程占有的锁**（`synchronized` 关键字），但没有成功时，它就进入 `BLOCKED` 状态。
- **特点**：
  - **只能在同步代码块（`synchronized`）中发生**。
  - **不会释放 CPU 资源**，但线程处于暂停状态，直到能获取到锁。
  - **不会因为时间而自动恢复**，只能等锁被释放后才能继续执行。
- **恢复方式**：**等锁被释放**（当前持有锁的线程执行完 `synchronized` 代码块后）。

#### **示例**
```java
class BlockedExample {
    private static final Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t1 获取锁，执行任务...");
                try {
                    Thread.sleep(5000); // t1 持有锁 5 秒
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                System.out.println("t1 释放锁");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t2 获取锁，执行任务...");
            }
        });

        t1.start();
        try {
            Thread.sleep(100); // 确保 t1 先执行
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        t2.start();

        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        // 打印 t2 线程的状态
        System.out.println("t2 线程状态: " + t2.getState()); // 预期输出 BLOCKED
    }
}
```
#### **预期输出**
```
t1 获取锁，执行任务...
t2 线程状态: BLOCKED
（5 秒后）
t1 释放锁
t2 获取锁，执行任务...
```
> **解释**：
> - `t1` 先获取锁并 `sleep(5000)`，此时 `t2` 尝试获取锁，但锁被 `t1` 占用，所以 `t2` 进入 `BLOCKED`。
> - `t1` 释放锁后，`t2` 才能继续执行。

---

### **2. `WAITING`（等待状态）**
- **触发条件**：当一个线程 **主动调用 `wait()`、`join()` 或 `park()` 方法**，它就进入 `WAITING` 状态。
- **特点**：
  - **线程会释放锁**，允许其他线程执行。
  - **需要其他线程显式唤醒**，否则线程会一直等待。
  - **不会因为时间而自动恢复**，必须由 `notify()`、`notifyAll()` 或 `interrupt()` 唤醒。
- **恢复方式**：
  - `wait()` 需要 `notify()` 或 `notifyAll()` 唤醒。
  - `join()` 需要目标线程执行完毕。
  - `park()` 需要 `unpark()` 唤醒。

#### **示例**
```java
class WaitingExample {
    private static final Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t1 获取锁，进入 wait...");
                try {
                    lock.wait(); // t1 进入 WAITING 状态
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                System.out.println("t1 被唤醒，继续执行...");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println("t2 获取锁，通知 t1...");
                lock.notify(); // 唤醒 t1
            }
        });

        t1.start();
        try {
            Thread.sleep(100); // 确保 t1 先执行
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        t2.start();

        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        // 打印 t1 线程的状态
        System.out.println("t1 线程状态: " + t1.getState()); // 预期输出 TERMINATED
    }
}
```
#### **预期输出**
```
t1 获取锁，进入 wait...
t2 获取锁，通知 t1...
t1 被唤醒，继续执行...
t1 线程状态: TERMINATED
```
> **解释**：
> - `t1` 进入 `wait()`，释放锁并进入 `WAITING`。
> - `t2` 获取锁并调用 `notify()`，唤醒 `t1`，然后 `t1` 继续执行。

---

### **3. `BLOCKED` vs `WAITING` 核心区别**
| **特性**                                 | **BLOCKED（阻塞状态）**                  | **WAITING（等待状态）**                            |
| ---------------------------------------- | ---------------------------------------- | -------------------------------------------------- |
| **触发条件**                             | **线程尝试获取锁，但锁被其他线程占用**   | **线程主动调用 `wait()`、`join()` 或 `park()`**    |
| **锁是否释放**                           | **不会释放锁**                           | **会释放锁**                                       |
| **是否需要手动唤醒**                     | **不需要，等锁释放即可**                 | **需要 `notify()` 或 `interrupt()` 唤醒**          |
| **是否可发生在 `synchronized` 代码块外** | **不行，必须在 `synchronized` 代码块内** | **可以在 `synchronized` 外（`join()`、`park()`）** |
| **等待时间**                             | **一直等待，直到锁释放**                 | **一直等待，直到被显式唤醒**                       |
| **示例场景**                             | **多个线程竞争同一把锁**                 | **线程间通信（生产者-消费者模型）**                |

---

### **4. 相关的 `TIMED_WAITING`（超时等待）**
除了 `WAITING`，Java 还有一个 `TIMED_WAITING`（超时等待），它与 `WAITING` 类似，但可以 **自动恢复**：
- **触发条件**：
  - `wait(timeout)`
  - `join(timeout)`
  - `Thread.sleep(timeout)`
- **特点**：
  - 线程在 **指定时间后自动恢复**。
  - **`sleep()` 不释放锁**，但 `wait(timeout)` 释放锁。

#### **示例**
```java
Thread t1 = new Thread(() -> {
    try {
        System.out.println("t1 进入 TIMED_WAITING 状态...");
        Thread.sleep(5000); // 进入 TIMED_WAITING
    } catch (InterruptedException e) {
        e.printStackTrace();
    }
    System.out.println("t1 恢复执行...");
});

t1.start();
try {
    Thread.sleep(1000);
} catch (InterruptedException e) {
    e.printStackTrace();
}
System.out.println("t1 线程状态: " + t1.getState()); // 预期输出 TIMED_WAITING
```

---

### **5. 什么时候会遇到 `BLOCKED` 和 `WAITING`？**
- **`BLOCKED` 典型场景**
  - 多个线程竞争 **同一个 `synchronized` 代码块**（锁被占用）。
- **`WAITING` 典型场景**
  - 生产者-消费者模型（`wait()` + `notify()`）。
  - 使用 `join()` 等待线程完成。

---
### **6. 总结**
| **状态**          | **触发方式**                                              | **是否释放锁**                           | **恢复方式**                            |
| ----------------- | --------------------------------------------------------- | ---------------------------------------- | --------------------------------------- |
| **BLOCKED**       | 线程 **尝试获取锁但失败**                                 | ❌ 不释放                                 | **等待锁释放**                          |
| **WAITING**       | 线程 **调用 `wait()`、`join()`、`park()`**                | ✅ 释放锁                                 | **需要 `notify()`、`interrupt()` 唤醒** |
| **TIMED_WAITING** | 线程 **调用 `wait(timeout)`、`sleep()`、`join(timeout)`** | ✅ `wait(timeout)` 释放，`sleep()` 不释放 | **时间到自动恢复**                      |

**面试技巧**：
- **`BLOCKED` 发生在锁竞争**，线程在等待获取锁。
- **`WAITING` 发生在线程通信**，线程主动等待被唤醒。
- **如果涉及超时**，就是 `TIMED_WAITING`。







# 不同的线程如何通讯

## 线程通讯

Java 中不同线程间的通信主要有以下几种方式，适用于不同的并发场景：



### **0. `volatile` 进行线程间通信**

<img src="Java_并发/image-20250326195252400.png" alt="image-20250326195252400" style="zoom:50%;" />

**适用于**：**线程共享简单标志位，保证变量可见性**

#### **示例**

```java
class VolatileExample {
    private static volatile boolean flag = false;

    public static void main(String[] args) {
        Thread writer = new Thread(() -> {
            try {
                Thread.sleep(1000);
                flag = true;
                System.out.println("Flag set to true");
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        });

        Thread reader = new Thread(() -> {
            while (!flag) {
                // 等待 flag 变为 true
            }
            System.out.println("Flag detected as true");
        });

        writer.start();
        reader.start();
    }
}
```

#### **关键点**

- `volatile` 确保所有线程都能 **立即看到变量的最新值**，避免 CPU 缓存问题。

---

### **1. `wait()` / `notify()` 进行线程通信**

<img src="Java_并发/image-20250326195312158.png" alt="image-20250326195312158" style="zoom:50%;" />

**适用于**：**生产者-消费者模型**（一个线程等待，另一个线程唤醒）

Java 提供了 `wait()` 和 `notify()` 方法，让线程在 **共享对象** 上等待和唤醒。

#### **示例**
```java
class SharedResource {
    private int data;
    private boolean hasData = false;

    public synchronized void produce(int value) throws InterruptedException {
        while (hasData) { // 生产者等待消费者消费
            wait();
        }
        this.data = value;
        hasData = true;
        System.out.println("Produced: " + value);
        notify(); // 唤醒消费者线程
    }

    public synchronized int consume() throws InterruptedException {
        while (!hasData) { // 消费者等待生产者生产
            wait();
        }
        hasData = false;
        System.out.println("Consumed: " + data);
        notify(); // 唤醒生产者线程
        return data;
    }
}

public class WaitNotifyExample {
    public static void main(String[] args) {
        SharedResource resource = new SharedResource();

        Thread producer = new Thread(() -> {
            try {
                for (int i = 0; i < 5; i++) {
                    resource.produce(i);
                    Thread.sleep(500); // 模拟生产时间
                }
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        });

        Thread consumer = new Thread(() -> {
            try {
                for (int i = 0; i < 5; i++) {
                    resource.consume();
                    Thread.sleep(1000); // 模拟消费时间
                }
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        });

        producer.start();
        consumer.start();
    }
}
```
#### **输出**
```
Produced: 0
Consumed: 0
Produced: 1
Consumed: 1
Produced: 2
Consumed: 2
...
```
#### **关键点**
- `wait()` 让当前线程释放锁并进入等待状态，直到 `notify()` 唤醒。
- `notify()` 唤醒 **一个** 等待的线程，`notifyAll()` 唤醒 **所有** 线程。

---

### **2. `Lock` + `Condition` 进行线程通信**

<img src="Java_并发/image-20250326195346096.png" alt="image-20250326195346096" style="zoom:50%;" />

**适用于**：需要多个 `Condition` 控制更复杂的线程同步

相比 `wait()` / `notify()`，`Condition` 提供更灵活的等待和唤醒机制。

详细看下面的一小节！

---

### **3. `BlockingQueue` 进行线程通信**

<img src="Java_并发/image-20250326195357176.png" alt="image-20250326195357176" style="zoom:50%;" />

**适用于**：**高效的生产者-消费者模式**，避免 `wait/notify` 的复杂性

同

---

### **4. `FutureTask` / `CompletableFuture` 进行异步通信**

**适用于**：**主线程等待子线程执行结果**

#### **示例**
```java
import java.util.concurrent.*;

public class FutureExample {
    public static void main(String[] args) throws Exception {
        ExecutorService executor = Executors.newSingleThreadExecutor();

        Future<Integer> future = executor.submit(() -> {
            Thread.sleep(2000);
            return 42;
        });

        System.out.println("等待计算结果...");
        int result = future.get(); // 阻塞直到获取结果
        System.out.println("计算结果: " + result);

        executor.shutdown();
    }
}
```
#### **关键点**
- `Future.get()` 阻塞等待结果，`isDone()` 可以检查是否完成。

---

### **5. 线程间通信的对比**

| 方法                               | 适用场景          | 是否阻塞 | 适合并发       |
| ---------------------------------- | ----------------- | -------- | -------------- |
| `wait()` / `notify()`              | 生产者-消费者     | ✅ 是     | ❌ 不推荐       |
| `Lock` + `Condition`               | 复杂同步场景      | ✅ 是     | ✅ 推荐         |
| `BlockingQueue`                    | 高效生产者-消费者 | ✅ 是     | ✅ 推荐         |
| `volatile`                         | 标志位控制        | ❌ 否     | ❌ 仅限简单场景 |
| `FutureTask` / `CompletableFuture` | 异步任务          | ✅ 是     | ✅ 推荐         |

---

### **总结**
- **简单通信**：使用 `volatile`。
- **生产者-消费者**：
  - **简单**：用 `BlockingQueue`。
  - **复杂**：用 `Lock + Condition`。
- **异步任务**：用 `FutureTask` 或 `CompletableFuture`。

在面试中，如果考察线程间通信，推荐优先讲 **`BlockingQueue`** 和 **`CompletableFuture`**，因为它们最符合现代 Java 线程开发的最佳实践。









## 用Lock+Condition实现线程通讯

### **`Lock` + `Condition` 进行线程通信**
Java 提供了 `Lock` 和 `Condition` 作为 `synchronized` 和 `wait/notify` 的替代方案。相比于 `synchronized`，`Lock` 更灵活，`Condition` 则比 `wait/notify` 提供了更细粒度的控制。

---

### **1. 代码示例**
我们通过 **生产者-消费者模型** 来理解 `Lock` 和 `Condition` 的使用。

```java
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

class SharedBuffer {
    private int data; // 共享数据
    private boolean hasData = false; // 标志是否有数据
    private final Lock lock = new ReentrantLock(); // 可重入锁
    private final Condition condition = lock.newCondition(); // 线程通信条件

    // 生产数据
    public void produce(int value) throws InterruptedException {
        lock.lock(); // 获取锁
        try {
            while (hasData) { // 当有数据时，等待消费者消费
                condition.await(); // 释放锁，进入等待
            }
            this.data = value;
            hasData = true;
            System.out.println("Produced: " + value);
            condition.signal(); // 唤醒等待的消费者线程
        } finally {
            lock.unlock(); // 释放锁
        }
    }

    // 消费数据
    public int consume() throws InterruptedException {
        lock.lock(); // 获取锁
        try {
            while (!hasData) { // 当没有数据时，等待生产者生产
                condition.await(); // 释放锁，进入等待
            }
            hasData = false;
            System.out.println("Consumed: " + data);
            condition.signal(); // 唤醒等待的生产者线程
            return data;
        } finally {
            lock.unlock(); // 释放锁
        }
    }
}

public class LockConditionExample {
    public static void main(String[] args) {
        SharedBuffer buffer = new SharedBuffer();

        // 生产者线程
        Thread producer = new Thread(() -> {
            try {
                for (int i = 0; i < 5; i++) {
                    buffer.produce(i);
                    Thread.sleep(500); // 模拟生产时间
                }
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        });

        // 消费者线程
        Thread consumer = new Thread(() -> {
            try {
                for (int i = 0; i < 5; i++) {
                    buffer.consume();
                    Thread.sleep(1000); // 模拟消费时间
                }
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        });

        producer.start();
        consumer.start();
    }
}
```

---

### **2. 代码解析**
在这个例子中，我们模拟了一个 **生产者-消费者模型**，其中：
- **生产者** 生产数据后 **通知消费者** 来消费数据。
- **消费者** 只有在生产者 **生产完数据后** 才能消费。

---

### **3. `Lock` + `Condition` 的作用**
#### **🔹 `Lock.lock()` / `Lock.unlock()`**
- `lock.lock();` 获取锁，确保线程安全。
- `lock.unlock();` 释放锁，否则可能会导致死锁。

#### **🔹 `condition.await()`**
- **作用**：让当前线程等待，并释放锁。
- **触发条件**：
  - `condition.await();` 在 `while` 循环里，确保线程 **被唤醒后再次检查条件**，防止虚假唤醒（spurious wakeup）。

#### **🔹 `condition.signal()`**
- **作用**：通知等待的线程继续运行。
- **生产者调用** `condition.signal();` **唤醒消费者**。
- **消费者调用** `condition.signal();` **唤醒生产者**。

---

### **4. 运行输出**
```
Produced: 0
Consumed: 0
Produced: 1
Consumed: 1
Produced: 2
Consumed: 2
Produced: 3
Consumed: 3
Produced: 4
Consumed: 4
```
> **注意**
> - 生产者和消费者交替执行。
> - `condition.await()` 让线程进入等待状态，直到 `condition.signal()` 让其继续执行。

---

### **5. `Lock` + `Condition` vs `synchronized` + `wait/notify`**
| **特性**     | **`Lock` + `Condition`**               | **`synchronized` + `wait/notify`**  |
| ------------ | -------------------------------------- | ----------------------------------- |
| **锁类型**   | 可重入 `Lock`，更灵活                  | 内置 `synchronized`，相对简单       |
| **等待方法** | `condition.await()`                    | `wait()`                            |
| **通知方法** | `condition.signal()` / `signalAll()`   | `notify()` / `notifyAll()`          |
| **灵活性**   | 可以有多个 `Condition`（多个等待队列） | 只能有一个等待队列                  |
| **锁的释放** | `lock.unlock()`（必须手动释放）        | `wait()` 自动释放 `synchronized` 锁 |
| **性能**     | 高并发场景更好                         | 适合简单同步场景                    |

---

### **6. `Lock` + `Condition` 的优势**
✅ **支持多个条件队列**：
- `Condition` 可以创建多个 **等待队列**，`wait/notify` 只能有一个。
- 例如，我们可以分别用 `notFull` 和 `notEmpty` 控制 **生产者和消费者的等待队列**：
  ```java
  private final Condition notFull = lock.newCondition();
  private final Condition notEmpty = lock.newCondition();
  ```

✅ **可中断等待**：
- `await()` 方法支持 **响应中断**，而 `synchronized` 的 `wait()` 不支持。

✅ **公平锁支持**：
- `ReentrantLock` 可以选择 **公平锁**，避免线程饥饿。

---

### **7. `Lock` + `Condition` 的适用场景**
**👉 适用于复杂并发场景，例如：**
- 生产者-消费者模型
- 资源池（如数据库连接池）
- 限制某些线程执行（如多个等待队列）

---

### **8. 什么时候用 `Lock` + `Condition`？**
- **简单的并发同步**：用 `synchronized + wait/notify`（代码更简洁）。
- **需要多个等待队列**：用 `Lock + Condition`。
- **需要超时等待**：用 `Lock + Condition`（如 `condition.await(timeout)`）。
- **高并发下性能要求更高**：用 `Lock + Condition`。

---

### **9. 总结**
| **问题**                                        | **解决方案**                                                 |
| ----------------------------------------------- | ------------------------------------------------------------ |
| **为什么用 `Lock` 而不用 `synchronized`？**     | `Lock` 更灵活，支持多个 `Condition`，并能手动释放锁。        |
| **为什么用 `Condition` 而不用 `wait/notify`？** | `Condition` 允许多个等待队列，避免通知所有线程造成的性能浪费。 |
| **什么时候用 `Condition`？**                    | 需要更复杂的线程通信控制，如 `notFull` / `notEmpty` 等多个队列。 |

---

如果你在面试中被问到 **线程间通信方式**，可以这样回答：
1. **简单的线程同步**：`synchronized + wait/notify`
2. **高效的生产者-消费者**：`BlockingQueue`
3. **复杂的线程通信**：`Lock + Condition`

**面试官追问：为什么用 `Lock`？**
👉 `Lock` 提供更细粒度的控制，支持多个 `Condition`，高并发下性能更优。

**面试官追问：怎么用 `Condition`？**
👉 通过 `lock.newCondition()` 创建多个等待队列，`await()` 让线程等待，`signal()` 唤醒线程。

---

你现在对 `Lock + Condition` 进行线程通信理解了吗？😃



### **Condition 是什么？**

`Condition` 是 Java `java.util.concurrent.locks` 包中的一个接口，**用于实现更精细的线程同步**，它配合 `Lock` 使用，可以替代 `synchronized` 关键字中的 `wait()` 和 `notify()` 机制。

在 `synchronized` 机制中，`wait()` 让线程进入等待，`notify()` 让线程唤醒。但 `wait()` 和 `notify()` 都绑定在 **对象监视器** 上，使用上有局限。而 `Condition` 提供了多个 **等待队列** 的能力，让线程可以更灵活地进行等待和唤醒。









## BlockingQueue进行线程通信

### `BlockingQueue` 进行线程通信

在 Java 并发编程中，`BlockingQueue` 是 **一个线程安全的队列**，用于在多线程环境下高效地进行**生产者-消费者**模型。  
它提供了 **阻塞的 put() 和 take() 方法**，当队列满/空时，线程会自动等待，而不是忙等待（轮询消耗 CPU）。

---

### 1️⃣ `BlockingQueue` 的核心特性

1. **线程安全**：内部实现了锁（`ReentrantLock`）+ 条件变量（`Condition`）。
2. **阻塞特性**：
   - 当 **队列为空**，`take()` 方法会阻塞，直到有数据可取。
   - 当 **队列满了**，`put()` 方法会阻塞，直到有空间可插入数据。
3. **无需手动 `wait()/notify()`**：
   - `BlockingQueue` **内置了线程通信机制**，不需要显式使用 `synchronized` 或 `Lock` + `Condition`。

---

### 2️⃣ `BlockingQueue` 的主要方法

| **方法**                                  | **作用**                                    | **是否阻塞** |
| ----------------------------------------- | ------------------------------------------- | ------------ |
| `put(E e)`                                | 向队列插入元素，如果队列满，则阻塞          | ✅            |
| `take()`                                  | 从队列取出元素，如果队列为空，则阻塞        | ✅            |
| `offer(E e)`                              | 向队列插入元素，如果队列满，则返回 `false`  | ❌            |
| `poll()`                                  | 从队列取出元素，如果队列为空，则返回 `null` | ❌            |
| `offer(E e, long timeout, TimeUnit unit)` | 尝试插入元素，若队列满，则等待一段时间      | ⏳            |
| `poll(long timeout, TimeUnit unit)`       | 尝试取出元素，若队列空，则等待一段时间      | ⏳            |

---

### 3️⃣ `BlockingQueue` 的常见实现

| **实现类**              | **特性**                                                     |
| ----------------------- | ------------------------------------------------------------ |
| `ArrayBlockingQueue`    | 基于数组，**有界队列**（固定大小），FIFO 顺序                |
| `LinkedBlockingQueue`   | 基于链表，**默认无界（`Integer.MAX_VALUE`）**，但可以指定大小，FIFO 顺序 |
| `PriorityBlockingQueue` | **优先级队列**，元素按 **Comparator** 规则排序               |
| `DelayQueue`            | **延迟队列**，元素要等待一段时间后才能取出                   |
| `SynchronousQueue`      | **容量为 0**，生产者插入数据后，必须等消费者拿走，否则无法继续插入 |

---

### 4️⃣ 使用 `BlockingQueue` 实现生产者-消费者

#### 🚀 代码示例

```java
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.BlockingQueue;

class Producer implements Runnable {
    private BlockingQueue<Integer> queue;

    public Producer(BlockingQueue<Integer> queue) {
        this.queue = queue;
    }

    @Override
    public void run() {
        try {
            for (int i = 1; i <= 5; i++) {
                System.out.println("🛠️ 生产：" + i);
                queue.put(i);  // 队列满时会阻塞
                Thread.sleep(500);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}

class Consumer implements Runnable {
    private BlockingQueue<Integer> queue;

    public Consumer(BlockingQueue<Integer> queue) {
        this.queue = queue;
    }

    @Override
    public void run() {
        try {
            while (true) {
                Integer value = queue.take();  // 队列为空时会阻塞
                System.out.println("✅ 消费：" + value);
                Thread.sleep(1000);
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }
}

public class BlockingQueueExample {
    public static void main(String[] args) {
        BlockingQueue<Integer> queue = new ArrayBlockingQueue<>(3); // 容量 3

        Thread producer = new Thread(new Producer(queue));
        Thread consumer = new Thread(new Consumer(queue));

        producer.start();
        consumer.start();
    }
}
```

---

### 5️⃣ 代码解析

1. **创建 `ArrayBlockingQueue<Integer>(3)`，队列最大容量 3**。
2. **生产者 (`Producer`)**：
   - 使用 `put(i)` 插入数据，队列满时自动阻塞。
3. **消费者 (`Consumer`)**：
   - 使用 `take()` 取出数据，队列为空时自动阻塞。
4. **线程自动同步**：
   - **不需要手写 `wait()/notify()`**，所有同步机制都由 `BlockingQueue` 内部实现。

---

### 6️⃣ `BlockingQueue` vs `synchronized + wait/notify`

| **特性**     | **`BlockingQueue`**      | **手写 `synchronized + wait/notify`** |
| ------------ | ------------------------ | ------------------------------------- |
| **线程安全** | ✅ 内置锁                 | ❌ 需手动加锁                          |
| **阻塞等待** | ✅ 内部封装               | ❌ 需手写 `wait()/notify()`            |
| **代码简洁** | ✅ 简单易用               | ❌ 复杂，易出错                        |
| **超时控制** | ✅ `offer(e, time, unit)` | ❌ 需手动实现                          |
| **适用场景** | 生产者-消费者、任务队列  | 特殊同步需求                          |

---

### 7️⃣ `BlockingQueue` 适用于哪些场景？

✅ **生产者-消费者模型**：  
   - 任务队列（如 `ThreadPoolExecutor` 内部就使用了 `BlockingQueue`）。
   - 消息队列（如 Kafka、RabbitMQ 里的消息缓冲区）。

✅ **限流控制**：  
   - 使用 `SynchronousQueue` 实现 **任务提交者和执行者** 一一对应。
   - 使用 `ArrayBlockingQueue` 作为 **线程池的工作队列**。

✅ **定时任务调度**：  
   - 使用 `DelayQueue` 存储 **定时执行的任务**。

---

### 8️⃣ `BlockingQueue` 小结

- **`BlockingQueue` 是线程安全的阻塞队列**，用于**线程间通信**。
- **自动阻塞/唤醒**，不需要手写 `wait/notify`。
- **提供了不同实现**：
  - `ArrayBlockingQueue`：有界队列，FIFO。
  - `LinkedBlockingQueue`：默认无界（`Integer.MAX_VALUE`）。
  - `PriorityBlockingQueue`：按优先级排序。
  - `SynchronousQueue`：容量 0，必须一取一放。
  - `DelayQueue`：定时任务队列。
- **常见用法**：
  - **生产者-消费者** 模型
  - **任务队列**（如线程池 `ThreadPoolExecutor`）
  - **限流控制**

---

### 💡 你现在理解 `BlockingQueue` 了吗？😃  
如果还有不明白的地方，欢迎提问！





## FutureTask和CompletableFuture进行异步通信

### `FutureTask` 和 `CompletableFuture` 进行异步通信

在 Java 并发编程中，`FutureTask` 和 `CompletableFuture` 是两种常用的**异步任务执行**和**线程间通信**的方式。  

- `FutureTask`：适用于**单个任务的异步执行**，但 `get()` 方法会阻塞线程。  
- `CompletableFuture`：支持**非阻塞异步编程**，可链式调用、自动回调，并提供异常处理机制。  

---

### 1. `FutureTask` 进行异步通信

#### 1.1 `FutureTask` 介绍

`FutureTask<V>` 是 `Future` 的一个实现，它包装了 `Callable<V>` 任务，并可以在线程中执行。

- **异步执行任务**，避免主线程阻塞。
- **支持获取返回值**，但 `get()` 方法会阻塞，直到任务完成。
- **不支持回调**，必须主动调用 `get()` 获取结果。

---

#### 1.2 `FutureTask` 示例

```java
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.FutureTask;

public class FutureTaskExample {
    public static void main(String[] args) throws ExecutionException, InterruptedException {
        // 创建一个异步任务
        Callable<Integer> task = () -> {
            System.out.println("🔄 任务执行中...");
            Thread.sleep(2000);
            return 42;
        };

        // 用 FutureTask 包装 Callable
        FutureTask<Integer> futureTask = new FutureTask<>(task);

        // 启动任务
        new Thread(futureTask).start();

        System.out.println("🚀 主线程继续执行...");

        // 获取异步任务的结果（阻塞）
        Integer result = futureTask.get();
        System.out.println("✅ 任务完成，结果：" + result);
    }
}
```

---

#### 1.3 `FutureTask` 存在的问题

- `get()` 方法会**阻塞主线程**，直到任务完成。
- **不支持回调**，任务完成后不能自动触发其他操作。
- **不支持多个异步任务组合**，只能单独运行任务。

---

### 2. `CompletableFuture` 进行异步通信

#### 2.1 `CompletableFuture` 介绍

`CompletableFuture` 是 Java 8 引入的增强版 `Future`，支持**非阻塞**异步任务、回调函数和任务组合。

| 特性               | `FutureTask`     | `CompletableFuture`  |
| ------------------ | ---------------- | -------------------- |
| **异步执行**       | ✅                | ✅                    |
| **阻塞获取结果**   | ✅ `get()`        | ❌ 支持回调           |
| **任务完成后回调** | ❌                | ✅ `thenApply()` 等   |
| **多个任务组合**   | ❌                | ✅ `thenCombine()` 等 |
| **异常处理**       | ❌ 需 `try-catch` | ✅ `exceptionally()`  |

---

#### 2.2 `CompletableFuture` 示例（非阻塞）

```java
import java.util.concurrent.CompletableFuture;

public class CompletableFutureExample {
    public static void main(String[] args) {
        System.out.println("🚀 主线程继续执行...");

        // 启动异步任务
        CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> {
            System.out.println("🔄 任务执行中...");
            try {
                Thread.sleep(2000);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            return 42;
        });

        // 任务完成后回调
        future.thenAccept(result -> System.out.println("✅ 任务完成，结果：" + result));

        System.out.println("🎯 主线程不会阻塞");

        // 确保主线程等待异步任务完成（仅测试用）
        try {
            Thread.sleep(3000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }
}
```

---

#### 2.3 `CompletableFuture` 进阶用法

##### **(1) `thenApply()` 数据转换**
```java
CompletableFuture.supplyAsync(() -> 10)
    .thenApply(n -> n * 2)
    .thenApply(n -> "结果: " + n)
    .thenAccept(System.out::println);
```
✅ 输出：
```
结果: 20
```

---

##### **(2) `thenCombine()` 组合多个任务**
```java
CompletableFuture<Integer> future1 = CompletableFuture.supplyAsync(() -> 10);
CompletableFuture<Integer> future2 = CompletableFuture.supplyAsync(() -> 20);

future1.thenCombine(future2, Integer::sum)
       .thenAccept(result -> System.out.println("最终结果: " + result));
```
✅ 输出：
```
最终结果: 30
```

---

##### **(3) `exceptionally()` 处理异常**
```java
CompletableFuture.supplyAsync(() -> {
    if (Math.random() > 0.5) throw new RuntimeException("任务失败");
    return 42;
}).exceptionally(ex -> {
    System.out.println("⚠️ 发生异常：" + ex.getMessage());
    return -1;
}).thenAccept(System.out::println);
```
✅ 可能的输出：
```
⚠️ 发生异常：任务失败
-1
```

---

### 3. 什么时候用 `FutureTask`？什么时候用 `CompletableFuture`？

- **`FutureTask` 适用场景**
  - 需要获取 `Callable` 任务返回值，且 Java 版本较低（低于 Java 8）。
  - 只需要执行一个独立任务，`get()` 方法可以接受阻塞。

- **`CompletableFuture` 适用场景**
  - 任务完成后需要自动执行**回调**，避免 `get()` 阻塞。
  - 需要**多个任务组合**（如 `thenCombine()`）。
  - 需要**异常处理**（如 `exceptionally()`）。
  - Java 8 及以上版本，推荐使用。

---

### 4. 总结

✅ `FutureTask` 适用于**单个任务的异步执行**，但 `get()` 会阻塞。  
✅ `CompletableFuture` 适用于**非阻塞异步编程**，并提供**回调**、**任务组合**、**异常处理**等功能。  

🎯 **建议**：在 **Java 8 及以上版本**，**优先使用 `CompletableFuture`！** 🚀







# Atomic

### Java 原子类的底层是怎么实现的？（深入底层原理）

------

Java 中的原子类（如 `AtomicInteger`）底层是通过：

> **CAS（Compare-And-Swap）指令 + `Unsafe` 类 + volatile 内存语义** 实现的线程安全、无锁、高性能的原子操作。

------

### ✅ 1. 核心组件：`Unsafe` 类

- `sun.misc.Unsafe` 是 JDK 提供的一个**低层级的、直接操作内存的工具类**；
- 它提供了 `compareAndSwapInt()`、`compareAndSwapLong()` 等原子方法；
- 原子类内部直接调用 `Unsafe` 方法，来完成底层的 CAS 操作。

------

### ✅ 2. 关键字段源码解析（以 `AtomicInteger` 为例）

```java
public class AtomicInteger extends Number implements java.io.Serializable {
    
    private static final Unsafe unsafe = Unsafe.getUnsafe();
    private static final long valueOffset;

    // 被 volatile 修饰，确保可见性
    private volatile int value;

    static {
        try {
            valueOffset = unsafe.objectFieldOffset(
                AtomicInteger.class.getDeclaredField("value")); // 获取 value 的偏移地址
        } catch (Exception ex) { throw new Error(ex); }
    }

    public final boolean compareAndSet(int expect, int update) {
        return unsafe.compareAndSwapInt(this, valueOffset, expect, update);
    }

    public final int incrementAndGet() {
        for (;;) {
            int current = get();
            int next = current + 1;
            if (compareAndSet(current, next)) return next;
        }
    }

    public final int get() {
        return value;
    }
}
```

------

### ✅ 3. 执行流程图（逻辑层面）

```text
Thread 1:       get() -> value = 10
                next = 11
                CAS(10, 11) -> success!

Thread 2:       get() -> value = 10
                next = 11
                CAS(10, 11) -> fail! -> retry...
```

多个线程抢占执行 `CAS`，失败的线程会**在循环中自旋重试**，直到成功。

------

### ✅ 4. 底层原理解构（按关键技术）

| 技术                | 作用说明                                             |
| ------------------- | ---------------------------------------------------- |
| **CAS**（比较交换） | 保证原子性，核心操作由 CPU 提供（如 `CMPXCHG` 指令） |
| **`Unsafe` 类**     | 提供直接调用底层 CAS 操作的方法（绕过 JVM 安全限制） |
| **volatile**        | 保证值的读写对所有线程可见，防止缓存不可见问题       |
| **自旋重试**        | CAS 失败时采用循环重试，不进入阻塞态，性能更高       |

------

### ✅ 5. 与锁的对比

| 特性       | 原子类（CAS）        | synchronized / Lock |
| ---------- | -------------------- | ------------------- |
| 性能       | 高，非阻塞           | 低，阻塞线程        |
| 死锁风险   | 无                   | 有可能              |
| 实现复杂度 | 高（需硬件指令支持） | 低                  |
| 粒度控制   | 粗（变量级）         | 细（代码块/对象级） |

------

### ✅ 总结一句话（面试简答）

> Java 原子类底层通过 `Unsafe` 类调用底层 CPU 的 CAS 指令，在不加锁的情况下实现线程安全，同时配合 `volatile` 保证内存可见性，实现了高性能的原子操作。

------

需要我画一张「AtomicInteger 内部工作流程图」帮助记忆吗？





# 上篇



## 进程与线程区别

### 进程 vs 线程  

#### 1. **进程（Process）**  
- 进程是 **操作系统分配资源的基本单位**，每个进程都有 **独立的内存空间**。  
- 进程间不能直接共享数据，需要通过 **IPC（进程间通信，如管道、消息队列、共享内存等）** 进行通信。  
- 进程开销大（创建、销毁需要申请/释放资源），但稳定性高，一个进程崩溃不会影响其他进程。  

#### 2. **线程（Thread）**  
- 线程是 **CPU 调度的基本单位**，一个进程可以包含多个线程，共享 **进程的内存、文件句柄** 等资源。  
- 线程间数据共享更方便，但也容易出现 **数据竞争（Race Condition）** 和 **死锁（Deadlock）**。  
- 线程切换比进程更快，但一个线程崩溃可能影响整个进程。  

| 比较项   | 进程                                   | 线程                              |
| -------- | -------------------------------------- | --------------------------------- |
| 内存     | **独立**，进程间不能直接共享           | **共享** 进程的内存               |
| 资源开销 | **高**（创建/销毁较慢）                | **低**（切换成本小）              |
| 通信方式 | IPC（管道、消息队列、共享内存）        | 直接共享数据                      |
| 崩溃影响 | **独立**，一个进程崩溃不会影响其他进程 | **线程崩溃可能影响整个进程**      |
| 适用场景 | 多进程适用于高隔离需求，如微服务       | 多线程适用于高并发，如 Web 服务器 |

---

### **线程如何访问同一个变量（共享变量问题）**  
多个线程可以通过 **共享内存** 访问同一个变量，但要注意 **线程安全** 问题。  

#### **1. 直接访问共享变量（有并发问题）**
```java
class Counter {
    static int count = 0;

    public static void main(String[] args) {
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                count++; // 非线程安全
            }
        };

        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();
        
        try {
            t1.join();
            t2.join();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        System.out.println("Final count: " + count); // 可能不是 20000
    }
}
```
**问题：**
- `count++` 不是原子操作，多个线程同时读取 `count` 后再写入，可能丢失更新（Race Condition）。
- 需要**线程同步**机制保证数据安全。

---

### **2. 线程安全的方式**
#### **方法 1：使用 `synchronized` 关键字**
```java
class Counter {
    private static int count = 0;

    public static synchronized void increment() {
        count++;
    }

    public static void main(String[] args) {
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                increment();
            }
        };

        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();

        try {
            t1.join();
            t2.join();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        System.out.println("Final count: " + count); // 保证是 20000
    }
}
```
- `synchronized` 保证同一时刻只有一个线程可以执行 `increment()` 方法，避免并发问题。

---

#### **方法 2：使用 `ReentrantLock`**
```java
import java.util.concurrent.locks.ReentrantLock;

class Counter {
    private static int count = 0;
    private static final ReentrantLock lock = new ReentrantLock();

    public static void increment() {
        lock.lock();
        try {
            count++;
        } finally {
            lock.unlock();
        }
    }

    public static void main(String[] args) {
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                increment();
            }
        };

        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();

        try {
            t1.join();
            t2.join();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        System.out.println("Final count: " + count);
    }
}
```
- `ReentrantLock` 提供更灵活的锁控制，比如支持 **可重入**、**公平锁** 和 **尝试获取锁（tryLock()）**。

---

#### **方法 3：使用 `AtomicInteger`（推荐）**

```java
import java.util.concurrent.atomic.AtomicInteger;

class Counter {
    private static AtomicInteger count = new AtomicInteger(0);

    public static void main(String[] args) {
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                count.incrementAndGet(); // 原子操作
            }
        };

        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();

        try {
            t1.join();
            t2.join();
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        System.out.println("Final count: " + count);
    }
}
```
- `AtomicInteger` 使用 **CAS（Compare-And-Swap）** 机制，避免了锁的开销，提高性能。

---

### **总结**
| 方式            | 适用场景               | 开销                 | 线程安全 |
| --------------- | ---------------------- | -------------------- | -------- |
| 直接访问变量    | **非并发环境**         | **无**               | ❌        |
| `synchronized`  | **简单的同步场景**     | **较高**（阻塞线程） | ✅        |
| `ReentrantLock` | **需要更灵活的锁控制** | **较高**             | ✅        |
| `AtomicInteger` | **高并发计数**         | **低**（无锁）       | ✅        |

如果面试官问你更深入的问题，比如：
- `synchronized` 和 `ReentrantLock` 的区别？  
- `AtomicInteger` 为什么比 `synchronized` 快？  
你可以再深入讲解 CAS 机制和 Java 内存模型（JMM）。  

如果贵公司有特定的并发问题场景，我也可以结合实际案例分析优化 😃。















## [如何创建线程？](#如何创建线程)

一般来说，创建线程有很多种方式，例如继承`Thread`类、实现`Runnable`接口、实现`Callable`接口、使用线程池、使用`CompletableFuture`类等等。

不过，这些方式其实并没有真正创建出线程。准确点来说，这些都属于是在 Java 代码中使用多线程的方法。

严格来说，Java 就只有一种方式可以创建线程，那就是通过`new Thread().start()`创建。不管是哪种方式，最终还是依赖于`new Thread().start()`。

关于这个问题的详细分析可以查看这篇文章：[大家都说 Java 有三种创建线程的方式！并发编程中的惊天骗局！](https://mp.weixin.qq.com/s/NspUsyhEmKnJ-4OprRFp9g)。





## 如何停止线程

### 在 Java 中正确地停止线程

在 Java 中，线程的停止需要遵循**安全、可控、可恢复**的原则。直接使用 `Thread.stop()` 方法是**不推荐的**，因为它会强制终止线程，可能导致资源未释放、锁未释放、数据不一致等问题。

Java 提供了几种**优雅地终止线程**的方法：

1. **使用中断（推荐）**
2. **使用标志变量**
3. **使用 `ExecutorService`**
4. **使用 `Future` 取消任务**
5. **守护线程自动终止**





### 1. 使用 `interrupt()` 进行线程停止（推荐）

**原理**：  
- `Thread.interrupt()` **不会直接终止线程**，而是**设置中断标志**。  
- 线程运行过程中可以**检查中断标志**，主动决定是否退出。  
- 如果线程**阻塞在 `sleep()`、`wait()` 或 `join()`**，会抛出 `InterruptedException`，可以在 `catch` 里处理并终止线程。

#### 示例：安全地终止线程

```java
class MyTask implements Runnable {
    @Override
    public void run() {
        while (!Thread.currentThread().isInterrupted()) {
            System.out.println("🔄 线程运行中...");
            try {
                Thread.sleep(1000); // 模拟任务
            } catch (InterruptedException e) {
                System.out.println("⚠️ 线程被中断，退出...");
                break; // 退出循环
            }
        }
        System.out.println("✅ 线程已终止");
    }
}

public class InterruptExample {
    public static void main(String[] args) throws InterruptedException {
        Thread thread = new Thread(new MyTask());
        thread.start();

        Thread.sleep(3000); // 让线程运行一会儿

        thread.interrupt(); // 发送中断信号
    }
}
```
✅ **运行结果**
```
🔄 线程运行中...
🔄 线程运行中...
🔄 线程运行中...
⚠️ 线程被中断，退出...
✅ 线程已终止
```

---

### 2. 使用标志变量停止线程（适用于 `while` 循环）
**原理**：
- 定义一个 `volatile` 变量 `stop`，在 `while` 循环中检查它的值来决定是否退出。

#### 示例：使用 `volatile` 变量终止线程
```java
class MyTask implements Runnable {
    private volatile boolean stop = false; // 共享变量，保证可见性

    @Override
    public void run() {
        while (!stop) {
            System.out.println("🔄 线程运行中...");
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                System.out.println("⚠️ 线程被中断");
            }
        }
        System.out.println("✅ 线程已终止");
    }

    public void stopThread() {
        stop = true; // 修改变量，线程会自动结束
    }
}

public class VolatileExample {
    public static void main(String[] args) throws InterruptedException {
        MyTask task = new MyTask();
        Thread thread = new Thread(task);
        thread.start();

        Thread.sleep(3000);
        task.stopThread(); // 通过变量控制线程结束
    }
}
```
✅ **运行结果**
```
🔄 线程运行中...
🔄 线程运行中...
🔄 线程运行中...
✅ 线程已终止
```

**🔹 适用场景**：
- 适用于不需要 `sleep()` 或 `wait()` 阻塞的情况。
- 适用于**长时间运行的计算任务**，可以在循环中定期检查 `stop` 变量。

---

### 3. 使用 `ExecutorService.shutdown()`
在 Java 线程池 (`ExecutorService`) 中，可以使用 `shutdown()` 和 `shutdownNow()` 停止线程。

- `shutdown()`：**等待所有任务执行完**后再关闭线程池，不会中断正在执行的任务。
- `shutdownNow()`：**尝试中断正在执行的任务**，但不会强制终止。

#### 示例：
```java
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class ExecutorShutdownExample {
    public static void main(String[] args) throws InterruptedException {
        ExecutorService executor = Executors.newFixedThreadPool(2);

        executor.submit(() -> {
            try {
                while (true) {
                    System.out.println("🔄 任务运行中...");
                    Thread.sleep(1000);
                }
            } catch (InterruptedException e) {
                System.out.println("⚠️ 任务被中断");
            }
        });

        Thread.sleep(3000);
        executor.shutdownNow(); // 发送中断信号
    }
}
```

**✅ 适用场景**：
- 适用于管理多个线程的情况。
- 适用于**线程池任务管理**，避免手动创建和管理线程。

---

### 4. 使用 `Future.cancel(true)`
当任务是**通过 `FutureTask` 或 `ExecutorService.submit()` 提交的**，可以用 `future.cancel(true)` 取消任务。

```java
import java.util.concurrent.*;

public class FutureCancelExample {
    public static void main(String[] args) throws InterruptedException {
        ExecutorService executor = Executors.newSingleThreadExecutor();

        Future<?> future = executor.submit(() -> {
            try {
                while (true) {
                    System.out.println("🔄 任务运行中...");
                    Thread.sleep(1000);
                }
            } catch (InterruptedException e) {
                System.out.println("⚠️ 任务被中断");
            }
        });

        Thread.sleep(3000);
        future.cancel(true); // 取消任务
        executor.shutdown();
    }
}
```

---

### 5. 使用守护线程 (`Daemon Thread`)
守护线程是**随着主线程结束而自动终止**的线程。例如，`GC` 线程就是守护线程。

```java
public class DaemonThreadExample {
    public static void main(String[] args) throws InterruptedException {
        Thread daemonThread = new Thread(() -> {
            while (true) {
                System.out.println("🔄 守护线程运行中...");
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException e) {
                    System.out.println("⚠️ 线程被中断");
                }
            }
        });

        daemonThread.setDaemon(true); // 设置为守护线程
        daemonThread.start();

        Thread.sleep(3000);
        System.out.println("🚀 主线程结束，守护线程自动终止");
    }
}
```
**✅ 适用场景**：
- 适用于后台服务任务，如日志记录、监控等。
- **注意**：守护线程不能执行重要任务，因为它可能在未完成时被终止。

---

### 6. 线程停止方式对比

| 方法                         | 是否安全       | 是否阻塞       | 适用场景                          |
| ---------------------------- | -------------- | -------------- | --------------------------------- |
| `interrupt()`                | ✅ 安全         | ❌ 非阻塞       | 推荐方式，适用于 `while` 循环任务 |
| `volatile` 变量              | ✅ 安全         | ❌ 非阻塞       | 适用于 `while` 计算任务           |
| `ExecutorService.shutdown()` | ✅ 安全         | ✅ 等待任务完成 | 适用于线程池管理                  |
| `Future.cancel(true)`        | ✅ 安全         | ❌ 非阻塞       | 适用于 `Callable` 任务            |
| `守护线程`                   | ❌ 可能丢失数据 | ❌ 非阻塞       | 适用于后台服务，如日志            |

---

### 7. 结论
- **推荐使用 `interrupt()` 方法** 来优雅终止线程，适用于大多数情况。
- **对于 `while` 循环计算任务**，可以使用 `volatile` 变量。
- **使用线程池** 时，应使用 `shutdown()` 或 `shutdownNow()`。
- **避免 `Thread.stop()`，因为它可能导致数据不一致。** 🚀



## Thread类有什么方法

### Thread 类常用方法总结  

| 方法名                         | 作用                                  | 参数                          | 返回值        | 备注                                          |
| ------------------------------ | ------------------------------------- | ----------------------------- | ------------- | --------------------------------------------- |
| `start()`                      | 启动线程，调用 `run()` 方法           | 无                            | 无            | 不能重复调用                                  |
| `run()`                        | 线程执行的任务                        | 无                            | 无            | 直接调用不会启动新线程                        |
| `join()`                       | 等待当前线程执行完再执行其他线程      | 无                            | 无            | 让主线程等待该线程执行完                      |
| `join(long millis)`            | 最多等待 `millis` 毫秒后继续          | `millis`：等待时间（毫秒）    | 无            | 超时后主线程继续执行                          |
| `join(long millis, int nanos)` | 最多等待 `millis` 毫秒 + `nanos` 纳秒 | `millis`：毫秒，`nanos`：纳秒 | 无            | 更精确控制等待时间                            |
| `sleep(long millis)`           | 让当前线程休眠 `millis` 毫秒          | `millis`：休眠时间            | 无            | 可能抛 `InterruptedException`                 |
| `yield()`                      | 让当前线程让步，重新竞争 CPU 时间片   | 无                            | 无            | 只是让步，不一定生效                          |
| `interrupt()`                  | 终端线程（仅设置中断标志位）          | 无                            | 无            | 线程需自己检测并响应中断                      |
| `isInterrupted()`              | 检查线程是否被中断                    | 无                            | `true/false`  | 不会清除中断状态                              |
| `currentThread()`              | 获取当前正在执行的线程                | 无                            | `Thread` 对象 | 静态方法                                      |
| `setDaemon(boolean on)`        | 设置线程是否为守护线程                | `on`：`true` 为守护线程       | 无            | 必须在 `start()` 之前调用                     |
| `getName()`                    | 获取线程名                            | 无                            | `String`      | 线程默认名如 `Thread-0`                       |
| `setName(String name)`         | 设置线程名                            | `name`：线程名                | 无            | 方便调试                                      |
| `getPriority()`                | 获取线程优先级                        | 无                            | `int`         | 默认 `5`，范围 `1-10`                         |
| `setPriority(int newPriority)` | 设置线程优先级                        | `newPriority`：`1-10`         | 无            | 优先级高不代表一定先执行                      |
| `isAlive()`                    | 检测线程是否还在运行                  | 无                            | `true/false`  | `start()` 之后返回 `true`，结束后返回 `false` |





## join方法

美的笔试。。。

确实，`t.join()` 的语义容易让人误解，像是 `t` 线程在等待别人，但其实 **是调用 `join()` 的线程在等待 `t` 线程执行完毕**。

### **如何理解 `t.join()`？**

- **正确的思维方式：**
  **“当前线程等待 `t` 线程执行完毕后，才能继续执行。”**

### **更直观的解释**

假设有两个线程：

1. `主线程（main 线程）`
2. `子线程（t 线程）`

当 `main` 线程执行 `t.join();` 时，它的含义是：

> **"主线程（main）必须等 `t` 线程执行完毕后，才能继续运行。"**

这意味着，**`t` 线程照常执行，而 `main` 线程会被阻塞，直到 `t` 线程执行完毕**。

### `join()` 方法详细示例

#### **示例 1：基本使用**
让主线程等待子线程执行完毕再继续。

```java
class MyThread extends Thread {
    public void run() {
        System.out.println("子线程开始执行...");
        try {
            Thread.sleep(3000); // 模拟耗时任务，线程休眠 3 秒
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        System.out.println("子线程执行完毕！");
    }
}

public class Main {
    public static void main(String[] args) throws InterruptedException {
        MyThread t = new MyThread();
        t.start(); // 启动子线程
        t.join();  // 主线程等待子线程执行完毕
        System.out.println("主线程继续执行...");
    }
}
```

#### **输出结果（大约 3 秒后）：**
```
子线程开始执行...
子线程执行完毕！
主线程继续执行...
```
**解释：**
1. `t.start();` 启动子线程 `t`
2. `t.join();` 让主线程等待 `t` 线程执行完
3. `t` 线程执行完后，主线程才会继续执行

---

#### **示例 2：`join(long millis)` 限时等待**
让主线程最多等待子线程 2 秒，不管子线程是否完成，2 秒后主线程都会继续执行。

```java
class MyThread extends Thread {
    public void run() {
        System.out.println("子线程开始执行...");
        try {
            Thread.sleep(5000); // 让子线程运行 5 秒
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        System.out.println("子线程执行完毕！");
    }
}

public class Main {
    public static void main(String[] args) throws InterruptedException {
        MyThread t = new MyThread();
        t.start(); 
        t.join(2000); // 主线程最多等待 2 秒
        System.out.println("主线程继续执行...");
    }
}
```

#### **可能的输出（约 2 秒后）：**
```
子线程开始执行...
主线程继续执行...
子线程执行完毕！
```
**解释：**
1. `t.join(2000);` 让主线程最多等待 2 秒
2. 子线程实际需要 5 秒完成，但主线程只等 2 秒，之后就继续执行

---

#### **示例 3：多个线程使用 `join()`**
等待多个子线程执行完毕后，主线程才执行。

```java
class MyThread extends Thread {
    private String name;

    public MyThread(String name) {
        this.name = name;
    }

    public void run() {
        System.out.println(name + " 线程开始执行...");
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        System.out.println(name + " 线程执行完毕！");
    }
}

public class Main {
    public static void main(String[] args) throws InterruptedException {
        MyThread t1 = new MyThread("线程1");
        MyThread t2 = new MyThread("线程2");
        MyThread t3 = new MyThread("线程3");

        t1.start();
        t2.start();
        t3.start();

        t1.join();  // 等待 t1 线程执行完
        t2.join();  // 等待 t2 线程执行完
        t3.join();  // 等待 t3 线程执行完

        System.out.println("所有子线程执行完毕，主线程继续...");
    }
}
```

#### **输出（约 2 秒后）：**
```
线程1 线程开始执行...
线程2 线程开始执行...
线程3 线程开始执行...
线程1 线程执行完毕！
线程2 线程执行完毕！
线程3 线程执行完毕！
所有子线程执行完毕，主线程继续...
```
**解释：**
1. `t1.start();`、`t2.start();`、`t3.start();` 让 3 个线程并行执行
2. `t1.join();` 等待 `t1` 结束，`t2.join();` 等待 `t2` 结束，`t3.join();` 等待 `t3` 结束
3. 所有线程结束后，主线程才继续执行

---

#### **示例 4：线程间的执行顺序控制**
确保 `t1` -> `t2` -> `t3` 顺序执行。

```java
class MyThread extends Thread {
    private String name;

    public MyThread(String name) {
        this.name = name;
    }

    public void run() {
        System.out.println(name + " 开始执行...");
        try {
            Thread.sleep(1000); // 模拟执行时间
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        System.out.println(name + " 执行完毕！");
    }
}

public class Main {
    public static void main(String[] args) throws InterruptedException {
        MyThread t1 = new MyThread("线程1");
        MyThread t2 = new MyThread("线程2");
        MyThread t3 = new MyThread("线程3");

        t1.start();
        t1.join();  // 先等待 t1 执行完

        t2.start();
        t2.join();  // 等待 t2 执行完

        t3.start();
        t3.join();  // 等待 t3 执行完

        System.out.println("所有子线程按顺序执行完毕！");
    }
}
```

#### **输出（大约 3 秒后）：**
```
线程1 开始执行...
线程1 执行完毕！
线程2 开始执行...
线程2 执行完毕！
线程3 开始执行...
线程3 执行完毕！
所有子线程按顺序执行完毕！
```
**解释：**
1. `t1.join();` 先等待 `t1` 执行完  
2. `t2.join();` 再等待 `t2` 执行完  
3. `t3.join();` 最后等待 `t3` 执行完  
4. 最终线程严格按顺序执行

---

### `join()` 方法小结
| 用法                    | 作用                      | 适用场景                   |
| ----------------------- | ------------------------- | -------------------------- |
| `t.join()`              | 等待 `t` 线程执行完再继续 | 确保某个线程执行完后才继续 |
| `t.join(2000)`          | 最多等待 `t` 线程 2 秒    | 需要设置超时等待           |
| `多个 t.join()`         | 按顺序等待多个线程        | 需要确保多个线程全部执行完 |
| `t1.join(); t2.join();` | 串行执行多个线程          | 线程必须按顺序执行         |

---

**总结：**
1. `join()` 用于等待线程执行完再继续主线程
2. `join(long millis)` 允许设置最大等待时间
3. 可以用于多个线程的顺序执行
4. `join()` 是一个同步方法，会阻塞当前线程，直到目标线程执行完毕



## [可以直接调用 Thread 类的 run 方法吗？](https://javaguide.cn/java/concurrent/java-concurrent-questions-01.html#可以直接调用-thread-类的-run-方法吗)

<img src="Java_并发/image-20250326204603313.png" alt="image-20250326204603313" style="zoom:50%;" />

**总结：调用 `start()` 方法方可启动线程并使线程进入就绪状态，直接执行 `run()` 方法的话不会以多线程的方式执行。**





## JMM

一般来说，编程语言也可以直接复用操作系统层面的内存模型。不过，不同的操作系统内存模型不同。如果直接复用操作系统层面的内存模型，就可能会导致同样一套代码换了一个操作系统就无法执行了。Java 语言是跨平台的，它需要自己提供一套内存模型以屏蔽系统差异。

这只是 JMM 存在的其中一个原因。实际上，对于 Java 来说，你可以把 JMM 看作是 Java 定义的并发编程相关的一组规范，除了抽象了线程和主内存之间的关系之外，其还规定了从 Java 源代码到 CPU 可执行指令的这个转化过程要遵守哪些和并发相关的原则和规范，其主要目的是为了简化多线程编程，增强程序可移植性的。

**为什么要遵守这些并发相关的原则和规范呢？** 这是因为并发编程下，像 CPU 多级缓存和指令重排这类设计可能会导致程序运行出现一些问题。就比如说我们上面提到的指令重排序就可能会让多线程程序的执行出现问题，为此，JMM 抽象了 happens-before 原则（后文会详细介绍到）来解决这个指令重排序问题。

JMM 说白了就是定义了一些规范来解决这些问题，开发者可以利用这些规范更方便地开发多线程程序。对于 Java 开发者说，你不需要了解底层原理，直接使用并发相关的一些关键字和类（比如 `volatile`、`synchronized`、各种 `Lock`）即可开发出并发安全的程序。





## [Java 内存区域和 JMM 有何区别？](https://javaguide.cn/java/concurrent/jmm.html#java-内存区域和-jmm-有何区别)

<img src="Java_并发/image-20250311103635085.png" alt="image-20250311103635085" style="zoom:50%;" />

### Java 内存区域与 JMM（Java Memory Model）的区别
**Java 内存区域**（Java Memory Areas）和 **JMM（Java Memory Model，Java 内存模型）** 都与内存管理相关，但关注点不同，区别如下：

| **对比维度**                  | **Java 内存区域**                                            | **JMM（Java 内存模型）**                                     |
| ----------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **关注点**                    | 主要关注 **JVM 内存管理**，包括类的加载、对象的分配、垃圾回收等 | 主要关注 **多线程环境下的可见性、原子性、有序性**，确保线程安全 |
| **作用**                      | 管理 Java 进程的内存划分，确保 JVM 能高效运行                | 规范多线程对共享变量的访问，防止竞态条件、指令重排序等问题   |
| **核心概念**                  | 运行时数据区（堆、方法区、虚拟机栈、本地方法栈、程序计数器等） | 主内存（Main Memory）、线程工作内存（Working Memory）、happens-before 规则 |
| **适用范围**                  | 适用于 **单线程和多线程**，侧重 JVM 内存结构和 GC（垃圾回收） | 适用于 **多线程并发编程**，侧重共享变量的同步与一致性        |
| **是否属于 JVM 规范的一部分** | 是 JVM 规范的一部分，影响 Java 代码的执行和运行时行为        | 不是 JVM 规范的一部分，而是 **Java 语言规范**（JLS）的一部分，适用于所有 Java 运行环境 |

---

### **1. Java 内存区域（Java Memory Areas）**
Java 内存区域是 JVM 运行时对内存的划分，主要包括：

1. **堆（Heap）**
   - 存储**所有对象实例**和**数组**，是 GC（垃圾回收器）管理的主要区域。
   - Java 线程共享。
   - 分为 **新生代（Eden、Survivor）** 和 **老年代（Old Generation）**。

2. **方法区（Method Area，或元空间 Metaspace）**
   - 存储**类的元信息（Class Metadata）**、运行时常量池、静态变量等。
   - 线程共享。
   - JDK 8 以前叫 **永久代（PermGen）**，JDK 8 及以后改为 **元空间（Metaspace）**，使用**本地内存**。

3. **虚拟机栈（JVM Stack）**
   - 每个线程都有自己的 **栈**，存储 **方法调用的局部变量、操作数栈、方法返回地址** 等。
   - **线程私有**，生命周期随线程创建和销毁。

4. **本地方法栈（Native Method Stack）**
   - 用于支持 **JNI（Java Native Interface）**，调用本地（C/C++）方法。
   - **线程私有**。

5. **程序计数器（PC Register）**
   - 记录当前线程正在执行的 **字节码指令地址**。
   - **线程私有**，用于线程切换时恢复执行状态。

🔹 **总结**：Java 内存区域主要是**JVM 运行时的内存管理机制**，影响 Java 代码如何执行和内存分配。

---

### **2. Java 内存模型（JMM）**
JMM 主要用于 **多线程环境**，规定线程如何**共享变量**，并解决以下问题：
- **可见性**：一个线程修改变量，其他线程能否立即看到？
- **有序性**：代码执行顺序是否与编写顺序一致？
- **原子性**：多个线程是否能安全地更新共享变量？

#### **JMM 主要概念**
1. **主内存（Main Memory）**
   - **所有共享变量存储的地方**（类似于 CPU 的主存）。
   - 所有线程都能访问主内存。

2. **线程工作内存（Thread Working Memory）**
   - **每个线程的本地缓存区**（类似于 CPU 的寄存器或缓存）。
   - 线程会从 **主内存** 读取变量到 **工作内存**，然后再执行操作。
   - 线程修改变量后，**不会立即写回主内存**，导致其他线程可能看不到最新值（可见性问题）。

3. **happens-before 规则**
   - 确保线程间的**有序性**和**可见性**，避免指令重排序带来的问题。
   - 常见的 happens-before 规则：
     - **锁（synchronized）**：解锁前，对变量的修改对后续加锁可见。
     - **volatile**：保证变量的 **可见性** 和 **一定程度的有序性**。
     - **线程启动（Thread.start()）** 先发生于线程执行体。
     - **线程终止（Thread.join()）** 先发生于线程结束后的操作。

4. **指令重排序**
   - 现代 CPU 和编译器会优化指令执行顺序（不影响单线程逻辑）。
   - JMM 通过 **volatile、synchronized、Lock** 控制 **指令重排序**，保证多线程可见性。

🔹 **总结**：JMM 主要**规范 Java 多线程访问共享变量的规则**，确保可见性、原子性和有序性。

---

### **3. Java 内存区域 vs. JMM 总结**

| **特性**            | **Java 内存区域（JVM 运行时内存）**                          | **JMM（Java 内存模型）**                                     |
| ------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **作用**            | 管理 JVM 运行时内存，影响对象存储、GC                        | 解决多线程共享变量的并发问题                                 |
| **是否受 JVM 约束** | 是 JVM 规范的一部分                                          | 不是 JVM 规范的一部分，而是 Java 语言规范                    |
| **适用范围**        | 适用于单线程和多线程                                         | 仅适用于多线程环境                                           |
| **关注点**          | 堆、方法区、栈、程序计数器等内存管理                         | 主内存、工作内存、可见性、有序性、原子性                     |
| **问题解决**        | - 如何分配对象？<br>- 如何回收垃圾？<br>- 线程栈如何存储方法调用？ | - 线程如何共享变量？<br>- 线程如何保证可见性？<br>- 线程如何防止指令重排？ |
| **关键技术**        | 堆、GC、方法区、JVM Stack                                    | volatile、synchronized、happens-before 规则                  |

### **4. 总结**
1. **Java 内存区域**（JVM 运行时内存）主要负责 **Java 进程内存管理**，影响对象存储、栈帧管理、垃圾回收等。
2. **JMM（Java 内存模型）** 主要负责 **多线程并发控制**，解决可见性、有序性和原子性问题，避免竞态条件。
3. **两者关系**：
   - Java 内存区域是 **JVM 的运行时管理机制**，适用于 **单线程和多线程**。
   - JMM 主要是 **Java 语言级的规范**，适用于 **多线程环境**，不属于 JVM 规范的一部分。
   - JMM 通过 **线程工作内存+主内存** 机制控制共享变量，避免 CPU 缓存一致性和指令重排问题。

🚀 **通俗理解**：
- **Java 内存区域** 关注 **“程序的内存怎么分配？”**（JVM 内存管理）。
- **JMM** 关注 **“多线程如何安全地共享变量？”**（并发编程的同步机制）。

希望这个对比能帮助你理解 Java 内存区域和 JMM 的区别！🚀



## [happens-before 原则是什么？](https://javaguide.cn/java/concurrent/jmm.html#happens-before-原则是什么)

![happens-before 与 JMM 的关系](Java_并发/image-20220731084604667.png)

<img src="Java_并发/image-20250311103855976.png" alt="image-20250311103855976" style="zoom:50%;" />



<img src="Java_并发/image-20250311103946819.png" alt="image-20250311103946819" style="zoom:50%;" />

### **Happens-Before 原则**
**Happens-Before（先行发生）** 是 **Java 内存模型（JMM）** 提供的一组规则，确保多线程环境下的**可见性**和**有序性**。如果操作 A **happens-before** 操作 B，那么 A 的结果对 B 可见，并且 A 的执行顺序在 B 之前。

JMM 通过 happens-before 规则 **约束指令重排序**，确保正确的并发行为。

---

### **1. Happens-Before 的核心作用**
在多线程环境下，可能会发生 **指令重排序** 或 **缓存不一致**，导致线程无法正确读取共享变量。例如：

```java
int a = 0, b = 0;
boolean flag = false;

void thread1() {
    a = 1;         // (1)
    flag = true;   // (2)
}

void thread2() {
    if (flag) {     // (3)
        int x = a;  // (4)
        System.out.println(x);
    }
}
```
如果没有 happens-before 规则，`(1)` 和 `(2)` 的顺序可能被 CPU 或编译器重排，导致 `thread2` 读取 `flag == true` 但 `a == 0`，违反了我们的预期。

JMM 通过 **happens-before 关系** 约束这些指令的执行顺序，确保正确的可见性和有序性。

---

### **2. Happens-Before 规则**

JMM 规定了 **8 条 happens-before 规则**，确保多线程的正确执行顺序：

#### **(1) 程序次序规则（Program Order Rule）**

**单线程** 内，代码按照**程序的顺序**执行，即：
> **同一个线程中的每个操作，前面的操作 happens-before 后面的操作。**

✅ **示例**
```java
int a = 1;   // (1)
int b = 2;   // (2)
```
这里 `(1) happens-before (2)`，但只适用于**单线程**，多线程情况需要其他规则。

---

#### **(2) 监视器锁规则（Monitor Lock Rule）**

> **对同一个锁的 unlock（释放锁） happens-before 之后对这个锁的 lock（加锁）。**

✅ **示例**
```java
synchronized (lock) {
    // 线程 A：执行代码
}
// 线程 B：
synchronized (lock) {
    // 线程 A 的代码 happens-before 线程 B 进入同步块
}
```
**保证：**
- **锁释放** 之前的修改，对后续加锁的线程**可见**。
- 适用于 **synchronized** 关键字。

---

#### **(3) volatile 变量规则（Volatile Variable Rule）**

> **对一个 volatile 变量的写操作 happens-before 任何线程后续对该变量的读操作。**

✅ **示例**
```java
volatile boolean flag = false;

// 线程 A
flag = true;  // (1)

// 线程 B
if (flag) {   // (2)
    System.out.println("可见");
}
```
**保证：**
- `(1) happens-before (2)`，线程 B **一定能看到** 线程 A 修改的值。
- **可见性**，但 **不保证** 原子性（可用 `AtomicInteger` 或 `synchronized` 解决）。

---

#### **(4) 线程启动规则（Thread Start Rule）**

> **主线程调用子线程的 `start()` 方法，happens-before 该子线程的执行。**

✅ **示例**
```java
Thread t = new Thread(() -> System.out.println("子线程执行"));
t.start();  // (1)
```
**保证：**
- `(1) happens-before` 线程 `t` 执行 `run()` 方法。
- **主线程修改的共享变量，对子线程可见**。

---

#### **(5) 线程终止规则（Thread Termination Rule）**

> **线程的所有操作 happens-before 其他线程检测到该线程终止（`join()` 返回）。**

✅ **示例**
```java
Thread t = new Thread(() -> {
    a = 10;  // (1)
});
t.start();
t.join();    // (2)

// 线程 t 结束后，主线程读取 a
System.out.println(a);  // (3)
```
**保证：**
- `(1) happens-before (2)`，主线程 `join()` 后一定能看到 `a = 10`。

---

#### **(6) 线程中断规则（Thread Interruption Rule）**

> **对 `Thread.interrupt()` 的调用 happens-before 线程检测 `isInterrupted()` 或 `interrupted()`。**

✅ **示例**
```java
t.interrupt();  // (1)

if (t.isInterrupted()) {  // (2)
    System.out.println("线程被中断");
}
```
**保证：**
- `(1) happens-before (2)`，`isInterrupted()` **一定能检测到** `interrupt()` 调用。

---

#### **(7) 对象终结规则（Finalizer Rule）**

> **一个对象的构造函数执行完毕，happens-before 该对象的 `finalize()` 方法。**

✅ **示例**
```java
class MyClass {
    @Override
    protected void finalize() {
        System.out.println("对象被回收");
    }
}
```
**保证：**
- **构造函数** 完成后，`finalize()` 之前的修改可见。

---

#### **(8) 传递性规则（Transitivity Rule）**

> **如果 A happens-before B，且 B happens-before C，则 A happens-before C。**

✅ **示例**
```java
volatile int a = 0;

// 线程 1
a = 1;  // (1)

// 线程 2
int x = a;  // (2)
```
如果 `(1) happens-before (2)`，并且 `(2) happens-before (3)`，那么 `(1) happens-before (3)`。

---

### **3. Happens-Before vs. 指令重排序**

JMM **不阻止** **单线程指令重排序**，但 **happens-before 规则会约束多线程下的重排序**。

```java
int a = 0, b = 0;

void thread1() {
    a = 1;      // (1)
    b = 2;      // (2)
}

void thread2() {
    if (b == 2) {  // (3)
        System.out.println(a);
    }
}
```
- **可能的执行顺序（单线程优化）**：
  - **b = 2 可能先执行**
  - 但如果 `(2) happens-before (3)`，就不会发生错误。

JMM 通过 **happens-before 规则** **确保并发安全**，避免 CPU 优化带来的竞态条件。

---

### **4. 总结**

1. **Happens-before 规则是 Java 内存模型（JMM）的核心**，确保**多线程并发正确性**。
2. 主要解决 **可见性** 和 **有序性** 问题：
   - **可见性**：一个线程修改的变量，其他线程是否能看到？
   - **有序性**：避免指令重排序影响多线程执行结果。
3. **常见的 happens-before 关系**：
   - **程序次序规则**：单线程按代码顺序执行。
   - **锁规则**：unlock happens-before lock。
   - **volatile 规则**：写 happens-before 读。
   - **线程 start、join 规则**：start happens-before 线程执行，join happens-before 线程终止。

🚀 **掌握 happens-before 规则，才能正确编写并发代码！**







# 中篇

## java中提供了哪些锁

<img src="Java_并发/image-20250326205103058.png" alt="image-20250326205103058" style="zoom:50%;" />



在 Java 中，锁（Lock）是一种用于**控制并发访问共享资源**的机制。Java 提供了多种锁，从最基础的 `synchronized` 到更高级的 `Lock` 和 `StampedLock`，适用于不同的并发场景。

---

### 1. `synchronized`（最基础的内置锁）
**适用场景**：  
- 适用于**简单的线程同步**，如同步方法、同步代码块。
- 可以用来锁对象（引用变量），但**不能直接锁住基本类型变量**。它的锁定作用是基于**对象头（Mark Word）**的，因此只能锁住**引用类型**的变量。包装类型（如 `Integer`、`Long`）虽然是对象，但**由于自动装箱和常量池的特性，可能会导致锁失效或产生错误**。`Integer` 变量可能**每次赋值都会创建新的对象**（因为 `Integer` 是**不可变对象**），导致锁的对象不同，锁形同虚设。`Integer` 在 `-128` 到 `127` 之间时，会被缓存到**常量池**，可能多个线程使用的是同一个对象，导致**错误的共享锁**。
- 适合**小规模并发**，因为 `synchronized` 依赖 JVM 内置锁，性能一般。
- <img src="Java_并发/image-20250326210604497.png" alt="image-20250326210604497" style="zoom:50%;" />

**示例**：

```java
public class SynchronizedExample {
    private int count = 0;

    public synchronized void increment() { // 同步方法
        count++;
    }

    public void safeIncrement() {
        synchronized (this) { // 同步代码块
            count++;
        }
    }
}
```
**特点**：
- **可重入锁**（同一线程可多次获取同一把锁）。
- **自动释放**，不需要手动解锁。
- **性能较低**，容易引发线程阻塞。

---

### 2. `ReentrantLock`（可重入锁）
**适用场景**：
- 适用于**需要显式锁定和解锁**的场景。
- **可中断**，比 `synchronized` 更灵活。
- **支持公平锁**（FIFO 方式分配锁）。

**示例**：
```java
import java.util.concurrent.locks.ReentrantLock;

public class ReentrantLockExample {
    private final ReentrantLock lock = new ReentrantLock();
    private int count = 0;

    public void increment() {
        lock.lock(); // 加锁
        try {
            count++;
        } finally {
            lock.unlock(); // 解锁
        }
    }
}
```
**特点**：

<img src="Java_并发/image-20250326210813605.png" alt="image-20250326210813605" style="zoom:50%;" />

<img src="Java_并发/image-20250326210824592.png" alt="image-20250326210824592" style="zoom:50%;" />

- **显式加锁/解锁**（需要 `lock()` 和 `unlock()`）。
- **可重入**，同一线程可以多次获取同一把锁。
- **支持公平/非公平锁**：
  - **非公平锁（默认）**：性能更高，但可能导致线程饥饿。
  - **公平锁**（FIFO 方式）：防止线程饥饿，但性能稍差。
- **支持 `tryLock()` 尝试获取锁**，避免长时间阻塞。

**示例（支持 `tryLock()`）：**
```java
if (lock.tryLock()) {
    try {
        // 执行业务逻辑
    } finally {
        lock.unlock();
    }
}
```







<img src="Java_并发/image-20250326210921614.png" alt="image-20250326210921614" style="zoom:50%;" />







---

### 3. `ReentrantReadWriteLock`（读写锁）

**适用场景**：
- 适用于**读多写少**的场景，如缓存、数据库访问。
- **读线程可以并发执行**，但**写线程需要独占锁**。

**示例**：
```java
import java.util.concurrent.locks.ReentrantReadWriteLock;

public class ReadWriteLockExample {
    private final ReentrantReadWriteLock lock = new ReentrantReadWriteLock();
    private final ReentrantReadWriteLock.ReadLock readLock = lock.readLock();
    private final ReentrantReadWriteLock.WriteLock writeLock = lock.writeLock();
    private int count = 0;

    public int read() {
        readLock.lock();
        try {
            return count;
        } finally {
            readLock.unlock();
        }
    }

    public void write(int value) {
        writeLock.lock();
        try {
            count = value;
        } finally {
            writeLock.unlock();
        }
    }
}
```
**特点**：
- **多个线程可以同时获取读锁**，提高并发性能。
- **写锁是独占的**，防止数据不一致。

---

### 4. `StampedLock`（乐观锁+悲观锁）

**适用场景**：

- 适用于**读多写少**的高并发场景，性能优于 `ReentrantReadWriteLock`。
- **支持乐观读锁**，读线程不会阻塞，提高性能。

**示例**：
```java
import java.util.concurrent.locks.StampedLock;

public class StampedLockExample {
    private final StampedLock lock = new StampedLock();
    private int count = 0;

    public int read() {
        long stamp = lock.tryOptimisticRead(); // 乐观读
        int currentCount = count;
        if (!lock.validate(stamp)) { // 检查数据是否被修改
            stamp = lock.readLock(); // 获取悲观读锁
            try {
                currentCount = count;
            } finally {
                lock.unlockRead(stamp);
            }
        }
        return currentCount;
    }

    public void write(int value) {
        long stamp = lock.writeLock(); // 写锁
        try {
            count = value;
        } finally {
            lock.unlockWrite(stamp);
        }
    }
}
```
**特点**：
- **乐观读**：不会阻塞写线程，提高性能。
- **悲观读**：如果数据可能被修改，则升级为悲观锁。
- **性能更高**，适用于**高并发读**的场景。

---

### 5. `Semaphore`（信号量）
**适用场景**：
- 适用于**限流**、**控制资源访问数量**。
- 适合**多线程访问有限资源**（如连接池）。

**示例**：
```java
import java.util.concurrent.Semaphore;

public class SemaphoreExample {
    private final Semaphore semaphore = new Semaphore(3); // 最多允许3个线程访问

    public void access() {
        try {
            semaphore.acquire(); // 获取许可
            System.out.println(Thread.currentThread().getName() + " 访问资源");
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        } finally {
            semaphore.release(); // 释放许可
        }
    }
}
```
**特点**：
- **控制最大并发线程数**，适用于限流场景。
- **`acquire()` 获取许可，`release()` 释放许可**。

---

### 6. `CountDownLatch`（倒计时锁）
**适用场景**：
- **等待多个线程完成任务**，再执行后续任务（如并行计算）。

**示例**：
```java
import java.util.concurrent.CountDownLatch;

public class CountDownLatchExample {
    private static final CountDownLatch latch = new CountDownLatch(3);

    public static void main(String[] args) throws InterruptedException {
        for (int i = 0; i < 3; i++) {
            new Thread(() -> {
                System.out.println(Thread.currentThread().getName() + " 执行任务");
                latch.countDown();
            }).start();
        }
        latch.await(); // 等待所有线程执行完
        System.out.println("所有任务执行完毕，继续主线程");
    }
}
```
**特点**：
- **等待多个线程执行完毕**，然后继续执行主线程。
- 适用于**并行计算、批量任务执行**。

---

### 7. `CyclicBarrier`（循环屏障）
**适用场景**：
- 让**多个线程同时到达屏障点**，然后继续执行。
- **区别于 `CountDownLatch`，它可以重复使用**。

**示例**：
```java
import java.util.concurrent.CyclicBarrier;

public class CyclicBarrierExample {
    private static final CyclicBarrier barrier = new CyclicBarrier(3, () -> {
        System.out.println("所有线程已到达屏障点，执行任务");
    });

    public static void main(String[] args) {
        for (int i = 0; i < 3; i++) {
            new Thread(() -> {
                System.out.println(Thread.currentThread().getName() + " 到达屏障点");
                try {
                    barrier.await();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            }).start();
        }
    }
}
```
**特点**：
- **所有线程到达后才继续执行**，适用于**并发任务同步**。

---

### 总结

| 锁                       | 适用场景             |
| ------------------------ | -------------------- |
| `synchronized`           | 简单同步             |
| `ReentrantLock`          | 需要显式控制锁       |
| `ReentrantReadWriteLock` | 读多写少             |
| `StampedLock`            | 读多写少，高性能     |
| `Semaphore`              | 控制并发访问         |
| `CountDownLatch`         | 等待多个线程完成     |
| `CyclicBarrier`          | 多线程同步，支持复用 |









## 如何去锁包装类型

### **如何正确锁定包装类型变量？**

Java **包装类型（如 `Integer`、`Long`）**虽然是对象，但由于**不可变性**和**常量池**的特性，直接对其使用 `synchronized` 可能会导致锁失效。要正确锁定包装类型变量，应该使用**单独的对象作为锁**。

---

### **1. 错误做法：直接对包装类型变量加锁**
```java
public class WrongIntegerLockExample {
    private Integer count = 0; // Integer 是不可变对象

    public void method() {
        synchronized (count) { // ❌ 可能导致锁失效
            count++; // count 重新赋值后，锁的对象就变了
        }
    }
}
```
🚨 **错误原因**：
- **`Integer` 是不可变对象**：`count++` 实际上是 `count = new Integer(count + 1)`，会创建新的 `Integer` 对象，导致**锁的对象发生变化**，锁失效。
- **常量池问题**：小范围整数（`-128` 到 `127`）会被缓存，可能导致多个线程使用相同的 `Integer` 对象，出现**意外的共享锁**。

---

### **2. 正确做法：使用单独的 `Object` 作为锁**
```java
public class CorrectIntegerLockExample {
    private Integer count = 0;
    private final Object lock = new Object(); // 单独的锁对象

    public void method() {
        synchronized (lock) { // 🔒 锁住固定的对象
            count++;
        }
    }
}
```
✅ **可行性**：
- `lock` **不会被重新赋值**，始终是同一个对象，锁不会失效。
- `count++` **不会影响锁的对象**，线程安全。

---

### **3. 使用 `AtomicInteger`（更推荐）**
Java 提供了 `AtomicInteger`，可以原子地更新数值，避免 `synchronized` 带来的性能开销：
```java
import java.util.concurrent.atomic.AtomicInteger;

public class AtomicIntegerExample {
    private final AtomicInteger count = new AtomicInteger(0);

    public void method() {
        count.incrementAndGet(); // 线程安全
    }
}
```
✅ **更推荐**：
- `AtomicInteger` **内部使用 CAS（Compare-And-Swap）** 实现线程安全，性能更优。
- **避免了锁的开销**，更高效。

---

### **总结**
| 方式                         | 可行性   | 说明                                                      |
| ---------------------------- | -------- | --------------------------------------------------------- |
| `synchronized (Integer变量)` | ❌ 不可行 | `Integer` 是不可变对象，`++` 操作会创建新对象，导致锁失效 |
| `synchronized (固定 Object)` | ✅ 可行   | `Object` 作为锁，不会被改变，推荐                         |
| `AtomicInteger`              | ✅ 更推荐 | **无锁并发**，性能更优                                    |

如果可以，**使用 `AtomicInteger` 替代 `synchronized`，避免锁的开销**！



















## [synchronized 关键字](https://javaguide.cn/java/concurrent/java-concurrent-questions-02.html#synchronized-关键字)

synchronized在之前的 【java中提供了哪些锁】部分讲的很明白了

### 除了用synchronized，还有什么方法可以实现线程同步？

<img src="Java_并发/image-20250326211055808.png" alt="image-20250326211055808" style="zoom:50%;" />



### synchronized锁静态方法和普通方法区别？



<img src="Java_并发/image-20250326211119055.png" alt="image-20250326211119055" style="zoom:50%;" />

### synchronized和reentrantlock的区别

<img src="Java_并发/image-20250326211259472.png" alt="image-20250326211259472" style="zoom:50%;" />



## 可重入锁？

<img src="Java_并发/image-20250326211350192.png" alt="image-20250326211350192" style="zoom:50%;" />

### synchronized 支持重入吗？如何实现的?

<img src="Java_并发/image-20250326211448993.png" alt="image-20250326211448993" style="zoom:50%;" />

## syncronized锁升级的过程讲一下

### JVM对Synchornized的优化？

### **Synchronized 锁的升级过程及 JVM 优化**  

`Synchronized` 在 Java 1.6 之后进行了大量优化，引入了**偏向锁、轻量级锁和重量级锁**，以减少不必要的同步开销，提高性能。JVM 会根据**竞争情况**，逐步提升锁的级别，称为**锁升级**过程。

---

### **1. 锁的四种状态（从低到高）**
`Synchronized` 的锁状态一共有 4 种，锁的升级路径如下：  
- **无锁（No Lock） → 偏向锁（Biased Locking） → 轻量级锁（Lightweight Locking） → 重量级锁（Heavyweight Locking）**

#### **（1）无锁（No Lock）**
- 线程没有竞争时，代码可以直接执行，不加锁。
- 适用于**单线程**或**线程不会竞争的情况**。

#### **（2）偏向锁（Biased Locking）**
- **原理**：当一个线程获取锁后，会在对象头的**Mark Word** 中**记录线程 ID**，以后这个线程再进入同步块时，不需要进行 CAS 操作，直接使用锁。
- **优点**：适用于**线程不会频繁竞争的情况**，加锁和解锁几乎**无开销**。
- **撤销**：如果另一个线程尝试获取锁，则会撤销偏向锁，升级为轻量级锁。

##### **示例代码**
```java
public class BiasedLockingExample {
    private static Object lock = new Object();

    public static void main(String[] args) throws InterruptedException {
        Thread t1 = new Thread(() -> {
            synchronized (lock) { // 第一次加锁
                System.out.println(Thread.currentThread().getName() + " 获取偏向锁");
            }
        });

        t1.start();
        t1.join(); // 等待 t1 结束

        // t2 线程会撤销偏向锁，升级为轻量级锁
        Thread t2 = new Thread(() -> {
            synchronized (lock) {
                System.out.println(Thread.currentThread().getName() + " 获取锁");
            }
        });

        t2.start();
    }
}
```
🚨 **注意**
- **偏向锁默认开启**，但可以通过 `-XX:-UseBiasedLocking` 关闭。
- **撤销偏向锁会带来额外的开销**，所以**不要在多线程竞争频繁的场景下使用**。

---

#### **（3）轻量级锁（Lightweight Locking）**
- **原理**：
  - 线程进入同步块时，会在**当前线程的栈帧中创建 Lock Record（锁记录）**。
  - JVM 会尝试**使用 CAS（Compare-And-Swap）操作，将对象头的 Mark Word 替换为当前线程的 Lock Record 地址**。
  - 如果 CAS 成功，表示加锁成功，线程进入同步块。
  - 如果 CAS 失败，表示有**多个线程竞争**，锁升级为重量级锁。
- **适用场景**：多个线程交替执行，但**不会发生竞争**。

##### **示例代码**
```java
public class LightweightLockExample {
    private static Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) { // 轻量级锁
                System.out.println(Thread.currentThread().getName() + " 获取轻量级锁");
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) { // 另一个线程尝试获取
                System.out.println(Thread.currentThread().getName() + " 获取轻量级锁");
            }
        });

        t1.start();
        t2.start();
    }
}
```
✅ **优势**
- 轻量级锁**不会阻塞线程**，如果没有竞争，CAS 操作代价较低。

🚨 **缺点**
- 如果多个线程竞争锁，CAS 失败，轻量级锁会**膨胀为重量级锁**，加重性能开销。

---

#### **（4）重量级锁（Heavyweight Locking）**
- **原理**：
  - 如果轻量级锁的 CAS 失败，JVM 会使用**操作系统的互斥锁（Mutex）**，阻塞线程。
  - 线程进入 **Wait Queue（等待队列）**，需要等待 **OS 唤醒**，这导致上下文切换成本很高。
- **适用场景**：多线程**高度竞争**的情况。

##### **示例代码**
```java
public class HeavyweightLockExample {
    private static Object lock = new Object();

    public static void main(String[] args) {
        Thread t1 = new Thread(() -> {
            synchronized (lock) {
                System.out.println(Thread.currentThread().getName() + " 获取重量级锁");
                try {
                    Thread.sleep(3000); // 持有锁一段时间
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
        });

        Thread t2 = new Thread(() -> {
            synchronized (lock) { // 由于 t1 持有锁，t2 被阻塞
                System.out.println(Thread.currentThread().getName() + " 获取锁");
            }
        });

        t1.start();
        t2.start();
    }
}
```
🚨 **缺点**
- 线程被阻塞，导致上下文切换，性能较差。

✅ **适用场景**
- 适用于**高并发竞争**，比如数据库连接池、文件 I/O 操作等。

---

### **2. JVM 对 `synchronized` 的优化**
- **锁消除（Lock Elimination）**：JIT 编译时，如果发现锁对象**不会被多个线程共享**，会自动移除 `synchronized` 关键字，减少锁的开销。
- **锁粗化（Lock Coarsening）**：如果一段代码**连续对同一个对象反复加锁和释放锁**，JVM 会**自动合并多个 `synchronized` 代码块**，减少锁的开销。
- **自适应自旋（Adaptive Spinning）**：对于**短时间的锁竞争**，线程不会立刻阻塞，而是**先自旋等待**，提高吞吐量。
- **锁膨胀（Lock Inflation）**：如果轻量级锁发生**大量 CAS 失败**，JVM 会**自动升级为重量级锁**，避免 CPU 资源浪费。

---

### **3. `synchronized` 的锁升级路径总结**
| 锁状态                              | 触发条件             | 优势                 | 适用场景                 |
| ----------------------------------- | -------------------- | -------------------- | ------------------------ |
| **无锁（No Lock）**                 | 单线程               | 无同步开销           | 变量只在**单线程**使用   |
| **偏向锁（Biased Locking）**        | 只有一个线程使用     | 加锁、解锁**无开销** | 线程几乎**无竞争**的情况 |
| **轻量级锁（Lightweight Locking）** | 多线程交替竞争       | 无阻塞，性能较好     | 线程**偶尔竞争**的情况   |
| **重量级锁（Heavyweight Locking）** | 线程高竞争，CAS 失败 | 线程阻塞，代价高     | 线程**高度竞争**的情况   |

---

### **4. 结论**
- `synchronized` 在**低竞争时**性能较高（偏向锁、轻量级锁）。
- 在**高并发竞争下**，会自动**升级到重量级锁**，降低 CAS 失败带来的 CPU 开销，但会导致线程阻塞。
- **建议：**
  - **无竞争时**，可以放心使用 `synchronized`（JVM 会优化）。
  - **高竞争场景**，推荐使用 **`Lock`（如 `ReentrantLock`）** 或 **无锁方案（`Atomic` 变量、`Concurrent` 包）。**













## volatile关键字

### Java 中的 `volatile` 关键字

`volatile` 关键字是 Java 并发编程中用于保证**变量的可见性**和**有序性**的重要工具。它可以用于修饰实例变量或类变量（成员变量），但不能用于修饰局部变量。

---

#### 1. `volatile` 的作用

##### 1.1 **保证可见性（Visibility）**

在 Java 的多线程环境下，每个线程都有自己的**工作内存（线程缓存）**，变量的更新可能不会立即同步回**主内存**，导致其他线程读取到的变量值是旧的。  
使用 `volatile` 修饰的变量具有**可见性**，即当一个线程修改了 `volatile` 变量的值时，其他线程能够立即看到最新的值，而不会读取到旧的缓存值。

**示例：**
```java
class VolatileExample {
    private volatile boolean flag = true;

    public void stop() {
        flag = false;
    }

    public void run() {
        while (flag) {
            // 这里可能会执行其他操作
        }
        System.out.println("线程终止");
    }
}
```
**分析：**
- 如果 `flag` **没有** `volatile` 修饰，线程可能会一直读取**缓存**中的 `true`，导致 `while(flag)` 无限循环。
- 由于 `volatile` 保证可见性，当 `stop()` 修改 `flag` 为 `false` 后，`run()` 线程能够立即感知到，跳出循环。

##### 1.2 **禁止指令重排序（Ordering）**
`volatile` 关键字通过**内存屏障（Memory Barrier）**机制，**禁止 CPU 进行指令重排序**，从而保证代码执行的顺序符合逻辑预期。

**示例（指令重排序导致的问题）：**
```java
class Singleton {
    private static volatile Singleton instance;

    private Singleton() {}

    public static Singleton getInstance() {
        if (instance == null) { // 第一次检查
            synchronized (Singleton.class) {
                if (instance == null) { // 第二次检查
                    instance = new Singleton();
                }
            }
        }
        return instance;
    }
}
```
**分析：**
- **为什么要使用 `volatile`？**
  - `instance = new Singleton();` 实际上分为 **3 步操作**：
    1. 分配内存（memory = allocate()）
    2. 调用构造器（init(memory)）
    3. 赋值 `instance = memory`
  - **指令重排序可能导致**：
    - 线程 A 先执行 `instance = memory`，但 `init(memory)` 还未执行完成；
    - 线程 B 可能会在 `instance != null` 时直接返回未初始化的 `instance`，导致程序异常。
  - `volatile` 可以**防止重排序**，确保 **初始化完成后** 才赋值。

---

#### 2. `volatile` **与 `synchronized` 的对比**

| 特性           | `volatile` | `synchronized`     |
| -------------- | ---------- | ------------------ |
| **保证可见性** | ✅ 是       | ✅ 是               |
| **保证原子性** | ❌ 否       | ✅ 是               |
| **防止重排序** | ✅ 是       | ✅ 是               |
| **使用范围**   | 变量       | 代码块、方法       |
| **性能开销**   | 低         | 高（涉及线程阻塞） |

**总结：**
- `volatile` 适用于**状态标志变量**（如 `boolean flag`），或者 **单例模式的双重检查锁**。
- `synchronized` 适用于需要**保证原子性**的场景，如计数器递增 `count++` 之类的操作。

---

#### 3. `volatile` **无法保证原子性**
尽管 `volatile` 解决了可见性问题，但它**无法保证原子性**。

**示例（`volatile` 不能保证原子性）：**
```java
class Counter {
    private volatile int count = 0;

    public void increment() {
        count++;
    }
}
```
**问题分析：**
- `count++` 实际上由 **三步操作** 组成：
  1. 读取 `count`
  2. `count + 1`
  3. 赋值回 `count`
- 由于 `volatile` **无法保证原子性**，多个线程可能会同时读取 `count`，导致 **丢失更新**（Lost Update）问题。

**解决方案：**
1. 使用 `synchronized`
2. 使用 `AtomicInteger`
```java
import java.util.concurrent.atomic.AtomicInteger;

class AtomicCounter {
    private AtomicInteger count = new AtomicInteger(0);

    public void increment() {
        count.incrementAndGet();
    }
}
```
`AtomicInteger` 通过 **CAS（Compare-And-Swap）** 操作保证**原子性**，避免了 `volatile` 的不足。

---

#### 4. `volatile` 的实现原理

##### 4.1 **内存可见性依赖 CPU 的缓存一致性协议（MESI）**

- CPU 采用 **缓存一致性协议**（MESI 协议）来保持多核 CPU **共享变量的可见性**。
- `volatile` 变量的修改会触发 `lock` 指令，强制让 **CPU 缓存同步到主存**。

##### 4.2 **防止指令重排序**
`volatile` 在 **编译阶段** 会插入**内存屏障（Memory Barrier）**：
- **写屏障（StoreStore、StoreLoad）**：保证前面的写操作不会被重排序到 `volatile` 变量的**后面**。
- **读屏障（LoadLoad、LoadStore）**：保证 `volatile` 变量的读取不会被重排序到**前面**。

---

#### 5. 适用场景

- **状态标志变量**
  ```java
  class Task {
      private volatile boolean running = true;
  
      public void stop() {
          running = false;
      }
  
      public void execute() {
          while (running) {
              // 执行任务
          }
      }
  }
  ```
- **单例模式的双重检查**
  ```java
  class Singleton {
      private static volatile Singleton instance;
      private Singleton() {}
  
      public static Singleton getInstance() {
          if (instance == null) {
              synchronized (Singleton.class) {
                  if (instance == null) {
                      instance = new Singleton();
                  }
              }
          }
          return instance;
      }
  }
  ```
- **轻量级的读多写少的场景**
  - 如配置更新、日志级别动态修改等。

---

#### 6. `volatile` **的注意事项**
- **不能替代 `synchronized`**，因为它**不能保证原子性**（如 `count++`）。
- **仅适用于写入值不依赖当前值的情况**，如 `boolean flag`，而 `count++` 这种就不适合。
- **可能会影响性能**，因为 `volatile` 变量需要频繁同步 CPU 缓存和主存，在多核 CPU 下会有性能开销。

---

#### 7. 总结
| 特性               | 作用                                                         |
| ------------------ | ------------------------------------------------------------ |
| **保证可见性**     | 确保一个线程修改 `volatile` 变量后，其他线程立即可见         |
| **防止指令重排序** | 通过内存屏障（Memory Barrier）机制，避免 CPU 乱序优化带来的问题 |
| **不能保证原子性** | `volatile` 不能用于 `count++` 等多步操作                     |
| **适用场景**       | 适用于**状态标志变量**、**单例模式**、**配置更新**等场景     |

对于大多数需要**线程安全**的情况，`volatile` 不是最优选择，通常需要配合 `synchronized` 或 `Atomic` 类来保证**原子性**。

<img src="Java_并发/image-20250310174914536.png" alt="image-20250310174914536" style="zoom:50%;" />







---

## `synchronized` 和 `volatile` 的区别

在 Java 并发编程中，`synchronized` 和 `volatile` 是两种不同的机制，它们的作用和适用场景各不相同。下面是它们的核心区别。

---

#### 1. **基本概念**
| 关键字             | `volatile`                                                   | `synchronized`                                               |
| ------------------ | ------------------------------------------------------------ | ------------------------------------------------------------ |
| **作用**           | 保障变量的**可见性**和**有序性**                             | 保障代码块或方法的**原子性**、**可见性**和**有序性**         |
| **适用范围**       | 只能用于**变量**                                             | 可以用于**方法**或**代码块**                                 |
| **可见性**         | **保证可见性**：一个线程修改 `volatile` 变量，其他线程能立刻看见 | **保证可见性**：同步块内的变量在释放锁后，所有线程都能看到最新值 |
| **原子性**         | **不保证原子性**：`volatile` 变量的复合操作（如 `count++`）仍然是线程不安全的 | **保证原子性**：`synchronized` 确保同一时刻只有一个线程执行同步代码块 |
| **防止指令重排序** | **可以**防止指令重排序                                       | **可以**防止指令重排序                                       |
| **加锁**           | **不使用锁**，不会导致线程阻塞                               | **使用锁**，可能导致线程阻塞和上下文切换                     |
| **性能**           | **性能高**，适用于轻量级的多线程变量访问                     | **性能较低**，适用于需要严格同步的场景                       |

---

#### 2. **示例对比**
##### **2.1 `volatile` 示例（保证可见性但不保证原子性）**
```java
class VolatileExample {
    private volatile boolean running = true;

    public void stop() {
        running = false;
    }

    public void run() {
        while (running) {
            // 执行任务
        }
        System.out.println("线程终止");
    }
}
```
**分析：**
- `volatile` 关键字确保 `running` 变量的变更对所有线程**可见**，防止 `while(running)` 进入死循环。
- 但如果是 `count++` 这种操作，它不能保证原子性，会出现线程安全问题。

##### **2.2 `synchronized` 示例（保证原子性）**
```java
class SynchronizedExample {
    private int count = 0;

    public synchronized void increment() {
        count++;
    }
}
```
**分析：**
- `synchronized` 关键字确保 `increment()` 方法的执行是**原子性**的，不会出现多个线程同时修改 `count` 变量导致的错误。

---

#### 3. **适用场景**
| 关键字         | 适用场景                                                     |
| -------------- | ------------------------------------------------------------ |
| `volatile`     | 适用于**状态标志变量**（如 `boolean flag`）、**单例模式的双重检查** |
| `synchronized` | 适用于**线程安全的计数器**、**共享资源的访问**、**需要保证原子性的操作** |

**选择建议：**
- **如果只需要保证可见性，`volatile` 更合适**（如 `boolean` 变量）。
- **如果涉及原子操作，`synchronized` 更合适**（如 `count++`）。

---

#### 4. **性能对比**
- `volatile` **不使用锁**，**不会阻塞线程**，适用于轻量级的多线程变量访问，**性能较高**。
- `synchronized` **涉及锁机制**，可能会导致**线程阻塞和上下文切换**，但能保证更严格的同步控制，**性能较低**。

---

#### 5. **总结**
| 维度           | `volatile`       | `synchronized`       |
| -------------- | ---------------- | -------------------- |
| **保证可见性** | ✅ 是             | ✅ 是                 |
| **保证原子性** | ❌ 否             | ✅ 是                 |
| **防止重排序** | ✅ 是             | ✅ 是                 |
| **是否加锁**   | ❌ 否             | ✅ 是                 |
| **适用场景**   | 轻量级的状态变量 | 共享资源、临界区同步 |
| **性能**       | 高               | 低                   |

**最终建议：**
- **如果变量是简单的状态标志（`boolean`），优先使用 `volatile`**。
- **如果涉及多个线程对变量的复合操作（`count++`），使用 `synchronized` 或 `AtomicInteger`**。









## [ReentrantLock](https://javaguide.cn/java/concurrent/java-concurrent-questions-02.html#reentrantlock)

<img src="https://oss.javaguide.cn/github/javaguide/java/concurrent/reentrantlock-class-diagram.png" alt="img" style="zoom:50%;" />

### ReentrantLock 和 Lock 接口的全面介绍

在 Java 并发编程中，`Lock` 接口和 `ReentrantLock` 是 `java.util.concurrent.locks` 包下的重要同步工具，它们提供了比 `synchronized` 关键字更灵活的锁机制，支持可重入、可中断、公平锁等功能。本文将详细介绍 `Lock` 接口及其常见实现 `ReentrantLock`，并分析它们的特性、用法及对比。

---

### 1. Lock 接口概述
`Lock` 是 Java 并发包 (`java.util.concurrent.locks`) 中定义的接口，它提供了一种比 `synchronized` 更灵活的同步机制。

#### **1.1 `Lock` 接口的核心方法**
```java
public interface Lock {
    void lock();                 // 获取锁（可能会阻塞）
    void lockInterruptibly() throws InterruptedException; // 响应中断地获取锁
    boolean tryLock();           // 尝试获取锁（立即返回）
    boolean tryLock(long time, TimeUnit unit) throws InterruptedException; // 在超时时间内尝试获取锁
    void unlock();               // 释放锁
    Condition newCondition();    // 返回 Condition 变量用于线程通信
}
```
#### **1.2 `Lock` 接口的特性**
- **可重入**：同一个线程可以多次获取同一把锁（类似于 `synchronized`）。
- **支持 `tryLock()`**：可尝试获取锁，如果无法获取则立即返回，不会阻塞。
- **支持 `lockInterruptibly()`**：允许获取锁时被中断（`synchronized` 不支持）。
- **支持 `Condition` 变量**：用于线程间通信（类似 `Object.wait()` 和 `Object.notify()`）。
- **支持公平锁和非公平锁**：可以选择公平策略，避免线程长期等待。

---

### 2. ReentrantLock 概述
`ReentrantLock` 是 `Lock` 接口的一个具体实现，它是 **可重入的互斥锁**，功能比 `synchronized` 更加强大。

#### **2.1 ReentrantLock 的特性**
| 特性                           | 说明                                                 |
| ------------------------------ | ---------------------------------------------------- |
| **可重入**                     | 同一线程可以多次获取同一把锁，不会发生死锁           |
| **公平锁/非公平锁**            | 默认非公平锁（性能更好），可设置为公平锁（先到先得） |
| **支持 `tryLock()`**           | 尝试获取锁，如果失败不会阻塞线程                     |
| **支持 `lockInterruptibly()`** | 获取锁时可以被中断，防止线程长时间阻塞               |
| **支持 `Condition` 变量**      | 允许多个 `Condition` 变量实现更加灵活的线程通信      |
| **性能更优**                   | 在高并发场景下比 `synchronized` 更灵活、性能更好     |

#### **2.2 `ReentrantLock` 的使用**
```java
import java.util.concurrent.locks.ReentrantLock;

class Counter {
    private final ReentrantLock lock = new ReentrantLock();
    private int count = 0;

    public void increment() {
        lock.lock();  // 获取锁
        try {
            count++;
            System.out.println(Thread.currentThread().getName() + " 计数: " + count);
        } finally {
            lock.unlock();  // 释放锁
        }
    }
}

public class ReentrantLockExample {
    public static void main(String[] args) {
        Counter counter = new Counter();
        Runnable task = counter::increment;

        Thread t1 = new Thread(task, "线程1");
        Thread t2 = new Thread(task, "线程2");

        t1.start();
        t2.start();
    }
}
```
##### **代码解析**
- `lock.lock()`：获取锁，如果锁已被占用，则等待。
- `try { ... } finally { lock.unlock(); }`：确保锁的释放，防止死锁。
- `lock.unlock()`：释放锁，否则可能导致死锁。

---

### 3. ReentrantLock 的高级用法
#### **3.1 `tryLock()`：避免死锁**
```java
if (lock.tryLock()) {  // 立即尝试获取锁
    try {
        // 业务逻辑
    } finally {
        lock.unlock();
    }
} else {
    System.out.println("未获取到锁，执行其他逻辑");
}
```
- `tryLock()` **不会阻塞**，如果无法获取锁，立即返回 `false`。
- 适用于尝试执行任务但不想等待锁的情况。

#### **3.2 `lockInterruptibly()`：响应中断**
```java
lock.lockInterruptibly(); // 可被中断的锁
```
- 当线程等待锁时，**可以响应 `interrupt()` 方法**，避免长时间阻塞。

#### **3.3 `Condition`：线程间通信**
`ReentrantLock` 允许创建多个 `Condition` 变量，提供比 `Object.wait()` 和 `Object.notify()` 更灵活的线程通信方式：
```java
import java.util.concurrent.locks.Condition;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

class SharedResource {
    private Lock lock = new ReentrantLock();
    private Condition condition = lock.newCondition();
    private boolean ready = false;

    public void produce() throws InterruptedException {
        lock.lock();
        try {
            while (ready) {
                condition.await();  // 等待
            }
            System.out.println("生产者生产了数据");
            ready = true;
            condition.signal();  // 通知消费者
        } finally {
            lock.unlock();
        }
    }

    public void consume() throws InterruptedException {
        lock.lock();
        try {
            while (!ready) {
                condition.await();  // 等待
            }
            System.out.println("消费者消费了数据");
            ready = false;
            condition.signal();  // 通知生产者
        } finally {
            lock.unlock();
        }
    }
}
```
##### **代码解析**
- `condition.await()`：让当前线程进入等待状态，释放锁。
- `condition.signal()`：唤醒等待中的线程。
- `Condition` 提供比 `wait()` 和 `notify()` 更精确的线程控制。

---

### 4. `synchronized` vs `ReentrantLock` 对比
| 特性             | `synchronized` | `ReentrantLock`      |
| ---------------- | -------------- | -------------------- |
| **可重入**       | ✅ 是           | ✅ 是                 |
| **公平锁**       | ❌ 否           | ✅ 可选（默认非公平） |
| **可中断**       | ❌ 否           | ✅ 是                 |
| **尝试获取锁**   | ❌ 否           | ✅ `tryLock()`        |
| **多个条件变量** | ❌ 否           | ✅ `Condition`        |
| **性能**         | 一般           | 更优                 |

**选择建议**
- 低并发、简单锁机制 → **`synchronized`**
- 需要高性能、灵活控制锁 → **`ReentrantLock`**

---

### 5. 总结
- **`Lock` 接口** 提供更灵活的锁机制，支持 `tryLock()`、`lockInterruptibly()` 和 `Condition` 变量。
- **`ReentrantLock` 是 `Lock` 的实现**，支持**可重入**、**公平锁**、**非公平锁**、**可中断**，适用于高并发场景。
- **相比 `synchronized`，`ReentrantLock` 更灵活，适合需要复杂锁控制的情况**，如超时锁定、响应中断、线程间通信等。

---
#### **最终建议**
| 需求                           | 选择                                |
| ------------------------------ | ----------------------------------- |
| 低并发，代码简单               | `synchronized`                      |
| 高并发，需尝试获取锁           | `ReentrantLock.tryLock()`           |
| 线程间通信（多个 `Condition`） | `ReentrantLock.newCondition()`      |
| 需支持锁的中断                 | `ReentrantLock.lockInterruptibly()` |

如果你的应用涉及 **高性能并发控制**，`ReentrantLock` 是一个非常好的选择！

### [⭐️synchronized 和 ReentrantLock 有什么区别？](https://javaguide.cn/java/concurrent/java-concurrent-questions-02.html#⭐️synchronized-和-reentrantlock-有什么区别)

<img src="Java_并发/image-20250310200006089.png" alt="image-20250310200006089" style="zoom:50%;" />



<img src="Java_并发/image-20250310200040680.png" alt="image-20250310200040680" style="zoom:50%;" />

<img src="Java_并发/image-20250310200057646.png" alt="image-20250310200057646" style="zoom:50%;" />

<img src="Java_并发/image-20250310202015370.png" alt="image-20250310202015370" style="zoom:50%;" />

## 读写锁

`StampedLock` 是 JDK 1.8 引入的性能更好的读写锁，不可重入且不支持条件变量 `Condition`。

<img src="Java_并发/image-20250310202411893.png" alt="image-20250310202411893" style="zoom:50%;" />

<img src="Java_并发/image-20250310202526085.png" alt="image-20250310202526085" style="zoom:50%;" />

### 读写锁 StampedLock 详解

在 Java 并发编程中，`ReadWriteLock` 和 `StampedLock` 提供了不同的读写锁机制。本文将详细介绍它们的概念、用法及对比。

---

### 1. 读写锁（ReadWriteLock）

#### 1.1 ReadWriteLock 介绍
`ReadWriteLock` 是 Java 并发库中的接口，提供**读锁（Read Lock）**和**写锁（Write Lock）**，用于优化**读多写少**的场景。

#### 1.2 ReadWriteLock 接口
```java
public interface ReadWriteLock {
    Lock readLock();  // 获取读锁
    Lock writeLock(); // 获取写锁
}
```
- **`readLock()`**：多个线程可同时获取**读锁**（前提是没有线程持有**写锁**）。
- **`writeLock()`**：**独占锁**，当一个线程持有**写锁**时，其他线程不能获取**读锁或写锁**。

#### 1.3 `ReentrantReadWriteLock` 示例
```java
import java.util.concurrent.locks.ReentrantReadWriteLock;

class SharedResource {
    private final ReentrantReadWriteLock lock = new ReentrantReadWriteLock();
    private int data = 0;

    public void read() {
        lock.readLock().lock();
        try {
            System.out.println(Thread.currentThread().getName() + " 读取数据: " + data);
        } finally {
            lock.readLock().unlock();
        }
    }

    public void write(int value) {
        lock.writeLock().lock();
        try {
            System.out.println(Thread.currentThread().getName() + " 写入数据: " + value);
            this.data = value;
        } finally {
            lock.writeLock().unlock();
        }
    }
}
```

#### 1.4 ReentrantReadWriteLock 特性
| 特性                | 说明                         |
| ------------------- | ---------------------------- |
| **可重入**          | ✅ 支持                       |
| **读共享**          | ✅ 允许多个线程同时读         |
| **写独占**          | ✅ 只有一个线程可以写         |
| **读写互斥**        | ✅ 读锁和写锁互斥             |
| **支持公平/非公平** | ✅ 默认非公平，可选择公平模式 |

---

### 2. `StampedLock` 介绍

#### 2.1 StampedLock 介绍
`StampedLock` 是 Java 8 引入的**改进版读写锁**，相比 `ReentrantReadWriteLock`，增加了**乐观读（Optimistic Read）**机制，提高并发性能。

#### 2.2 `StampedLock` 特性
| 特性         | 说明                     |
| ------------ | ------------------------ |
| **可重入**   | ❌ 不支持                 |
| **读共享**   | ✅ 允许多个线程同时读     |
| **写独占**   | ✅ 只有一个线程可以写     |
| **读写互斥** | ✅ 读锁和写锁互斥         |
| **乐观读**   | ✅ 允许无锁读取，提高性能 |

#### 2.3 `StampedLock` 示例
```java
import java.util.concurrent.locks.StampedLock;

class SharedResourceStamped {
    private final StampedLock lock = new StampedLock();
    private int data = 0;

    public void optimisticRead() {
        long stamp = lock.tryOptimisticRead();  
        int readData = data;  
        if (!lock.validate(stamp)) {  
            stamp = lock.readLock();
            try {
                readData = data;
            } finally {
                lock.unlockRead(stamp);
            }
        }
        System.out.println(Thread.currentThread().getName() + " 读取数据: " + readData);
    }

    public void write(int value) {
        long stamp = lock.writeLock();
        try {
            System.out.println(Thread.currentThread().getName() + " 写入数据: " + value);
            data = value;
        } finally {
            lock.unlockWrite(stamp);
        }
    }
}
```

#### 2.4 `StampedLock` 使用方式
- **乐观读 (`tryOptimisticRead()`)**：无锁读取数据，需用 `validate(stamp)` 验证锁是否有效。
- **悲观读 (`readLock()`)**：类似 `ReentrantReadWriteLock`，防止写操作修改数据。
- **写 (`writeLock()`)**：独占锁，防止并发修改数据。

---

### 3. `ReentrantReadWriteLock` vs `StampedLock`

| 特性         | `ReentrantReadWriteLock` | `StampedLock`                   |
| ------------ | ------------------------ | ------------------------------- |
| **可重入**   | ✅ 支持                   | ❌ 不支持                        |
| **读共享**   | ✅ 允许多个线程同时读     | ✅ 允许多个线程同时读            |
| **写独占**   | ✅ 只有一个线程可以写     | ✅ 只有一个线程可以写            |
| **读写互斥** | ✅ 是                     | ✅ 是                            |
| **乐观读**   | ❌ 不支持                 | ✅ 支持（`tryOptimisticRead()`） |
| **性能**     | 较低（加锁开销）         | 较高（乐观读优化）              |

---

### 4. 选择建议

| 需求                               | 选择                        |
| ---------------------------------- | --------------------------- |
| **读多写少，追求性能**             | `StampedLock`（使用乐观读） |
| **高并发且可重入**                 | `ReentrantReadWriteLock`    |
| **读写竞争激烈，数据一致性要求高** | `ReentrantReadWriteLock`    |

---

### 5. 总结
- `ReadWriteLock` 适用于**读多写少**场景，`ReentrantReadWriteLock` 提供了**可重入锁**。
- `StampedLock` **性能更高**，支持**乐观读**，但**不可重入**。
- 选择合适的锁机制，权衡**性能**和**数据安全性**。

















# 乐观锁和悲观锁

<img src="Java_并发/image-20250326212157669.png" alt="image-20250326212157669" style="zoom:50%;" />

## Java中想实现一个乐观锁，都有哪些方式？

<img src="Java_并发/image-20250326212218673.png" alt="image-20250326212218673" style="zoom:50%;" />

## **Java 中的乐观锁与悲观锁**  

在并发编程中，为了保证数据的**一致性**和**正确性**，通常需要使用**锁**来进行同步控制。锁的设计可以分为**悲观锁（Pessimistic Locking）**和**乐观锁（Optimistic Locking）**两种策略。

---

严格来说，**Java 中使用锁的机制一般都属于悲观锁**，如 `synchronized` 和 `ReentrantLock`，因为它们的设计思想是**“先锁住资源，确保安全，再进行操作”**。  

不过，Java 也提供了一些**乐观锁**的实现，例如：  
- **`AtomicInteger` / `AtomicReference` / `AtomicLong`**（基于 CAS）
- **`StampedLock` 的乐观读 (`tryOptimisticRead()`)**
- **`ConcurrentHashMap`**（分段锁 + CAS）

### **为什么 synchronized 和 ReentrantLock 属于悲观锁？**
- **`synchronized`**：线程进入 `synchronized` 代码块或方法时，必须先获得锁，其他线程必须等待。  
- **`ReentrantLock`**：显式加锁 `lock.lock()`，解锁 `lock.unlock()`，保证同一时间只有一个线程能执行。  
- **它们的设计逻辑是“假设数据会被修改，所以先锁住”，这正是悲观锁的特征。**

### **Java 里的乐观锁例子**
#### **1. `CAS（Compare-And-Swap）`**
`AtomicInteger` 采用 CAS 方式，在不加锁的情况下实现变量更新：
```java
import java.util.concurrent.atomic.AtomicInteger;

public class OptimisticLockExample {
    private AtomicInteger count = new AtomicInteger(0);

    public void increment() {
        int oldValue, newValue;
        do {
            oldValue = count.get();
            newValue = oldValue + 1;
        } while (!count.compareAndSet(oldValue, newValue)); // CAS 失败则重试
    }
}
```
- **没有加锁，多个线程可以同时执行**。
- **如果 CAS 失败（值被其他线程修改），则重新获取最新值并尝试更新**。

#### **2. `StampedLock` 的乐观读**

Java 8 提供 `StampedLock`，它支持**乐观读（Optimistic Read）**：
```java
import java.util.concurrent.locks.StampedLock;

public class StampedLockExample {
    private int count = 0;
    private final StampedLock lock = new StampedLock();

    public void read() {
        long stamp = lock.tryOptimisticRead(); // 获取乐观读锁
        int current = count;
        if (!lock.validate(stamp)) { // 其他线程修改了数据，获取读锁
            stamp = lock.readLock();
            try {
                current = count;
            } finally {
                lock.unlockRead(stamp);
            }
        }
        System.out.println("读到数据: " + current);
    }
}
```
- **如果 `validate()` 检测到数据没变，则直接使用，无需加锁**，提高性能。
- **如果数据被其他线程修改，则自动退化为普通的悲观读锁**。

---

### **总结**
| 方式           | 悲观锁                                                       | 乐观锁                                                      |
| -------------- | ------------------------------------------------------------ | ----------------------------------------------------------- |
| **设计理念**   | 假设数据会被修改，先加锁                                     | 假设数据不会被修改，尝试更新，不行就重试                    |
| **代表方式**   | `synchronized`、`ReentrantLock`、`数据库 SELECT ... FOR UPDATE` | `CAS`（`AtomicInteger`）、`StampedLock.tryOptimisticRead()` |
| **适用场景**   | **写多读少**（如数据库事务、文件操作）                       | **读多写少**（如缓存、配置更新）                            |
| **并发性能**   | 低（可能导致阻塞）                                           | 高（但可能有重试成本）                                      |
| **线程安全性** | 高（所有线程必须等待锁）                                     | 低（需要额外检测并重试）                                    |

**所以结论是：**
✅ **Java 中 `synchronized` 和 `ReentrantLock` 是悲观锁**  
✅ **Java 通过 `CAS` 和 `StampedLock` 实现了乐观锁**  
✅ **选择时要看场景：写多用悲观锁，读多用乐观锁**  

如果你有更具体的问题，可以随时问我！🚀



## cas简介

### **CAS（Compare-And-Swap） 在 Java 中的应用**  

#### **1. 什么是 CAS？**
CAS（Compare-And-Swap，比较并交换）是一种**无锁并发**（Lock-Free）算法，常用于**多线程环境下的变量更新**，能够**避免传统的锁机制**（如 `synchronized` 或 `ReentrantLock`）带来的线程阻塞问题。

**CAS 的核心思想：**
- CAS 需要**三个值**：
  1. **V**：变量的当前值
  2. **E**：期望值（Expected Value）
  3. **N**：新值（New Value）
- 当 `V == E` 时，说明变量 `V` 仍然是我们期望的值，则将 `V` **更新为 `N`**（原子操作）。
- 如果 `V ≠ E`，说明变量已经被其他线程修改，**本次操作失败，不更新 `V`**，通常需要重新获取最新值并重试。

**示意代码（伪代码）：**
```java
if (V == E) { // 只有当当前值等于期望值时，才进行更新
    V = N;  // 更新成功
} else {
    // 更新失败，可能需要重试
}
```

---

#### **2. CAS 在 Java 中的实现**
CAS 在 Java 中主要由 `Unsafe` 类提供，常见的 CAS 应用包括：
- `AtomicInteger`
- `AtomicLong`
- `AtomicReference`
- `ConcurrentHashMap`
- `LongAdder`（优化计数器）

这些类都**基于 CAS** 实现了**无锁的线程安全操作**，避免了 `synchronized` 带来的性能损耗。

##### **（1）AtomicInteger 源码解析**
```java
import java.util.concurrent.atomic.AtomicInteger;

public class CASExample {
    public static void main(String[] args) {
        AtomicInteger atomicInt = new AtomicInteger(0);

        // 自增操作（等价于 atomicInt = atomicInt + 1）
        int newValue = atomicInt.incrementAndGet();
        System.out.println("自增后的值: " + newValue);

        // CAS 操作
        boolean isUpdated = atomicInt.compareAndSet(1, 10);
        System.out.println("CAS 是否成功: " + isUpdated + ", 当前值: " + atomicInt.get());
    }
}
```
在 `compareAndSet(1, 10)` 这一步：
- 如果 `atomicInt == 1`，则更新为 `10`。
- 如果 `atomicInt ≠ 1`，则**更新失败**，返回 `false`。

##### **（2）CAS 在 `AtomicInteger` 中的底层实现**
查看 `AtomicInteger` 源码：
```java
public final boolean compareAndSet(int expect, int update) {
    return unsafe.compareAndSwapInt(this, valueOffset, expect, update);
}
```
它调用了 `Unsafe` 类的 `compareAndSwapInt` 方法：
```java
public final native boolean compareAndSwapInt(Object obj, long offset, int expect, int update);
```
这个 `compareAndSwapInt` 方法是**调用 CPU 指令**（如 x86 的 `cmpxchg` 指令），实现**原子性更新**，避免了加锁的开销。

---

#### **3. CAS 的优缺点**
##### **✅ 优点**
1. **无锁并发，性能高**
   - 传统的 `synchronized` 会导致线程阻塞，而 CAS 只会**在失败时重试**，因此性能更优。
   - CAS 适用于**高并发环境**，如 `ConcurrentHashMap`、`LongAdder` 等。
   
2. **避免线程切换，减少上下文切换的开销**
   - `synchronized` 可能会导致线程从**用户态**切换到**内核态**（加锁/解锁），而 CAS 是**用户态操作**，效率更高。

3. **CPU 原子指令支持**
   - CAS 操作是由底层 CPU **原子指令**实现的，无需借助 `synchronized` 或 `volatile`，保证了线程安全。

##### **❌ 缺点**
1. **ABA 问题**
   - 假设变量 `V=1`，线程 `T1` 读取 `V`，这时 `T2` 把 `V` **从 1 改成 2，又改回 1**，当 `T1` 进行 CAS 时，发现 `V=1`，认为它没变，其实已经发生了变化！
   - **解决方案**：
     - **加版本号（如 `AtomicStampedReference`）**
     - **使用 `LongAdder` 避免频繁 CAS**
   
2. **自旋开销**
   - **CAS 失败时会不断重试**，如果竞争激烈（多个线程不断修改同一变量），CAS 可能一直失败，造成**CPU 资源浪费**。
   - **解决方案**：
     - **限制重试次数**，如果 CAS 多次失败，就降级为锁。

3. **只能保证单个变量的原子性**
   - CAS **只能保证一个变量的原子性**，无法保证多个变量的原子更新。
   - **解决方案**：
     - 使用 `AtomicReference` 或 `AtomicReferenceFieldUpdater` 处理**多个变量**的 CAS。
     - 或者使用 `synchronized` 解决。

---

#### **4. CAS 的典型应用**
##### **（1）AtomicStampedReference（解决 ABA 问题）**
```java
import java.util.concurrent.atomic.AtomicStampedReference;

public class ABAExample {
    public static void main(String[] args) {
        AtomicStampedReference<Integer> atomicRef = new AtomicStampedReference<>(1, 0);
        int[] stampHolder = new int[1];

        // 获取当前值和版本号
        int value = atomicRef.get(stampHolder);
        int currentStamp = stampHolder[0];

        // CAS 操作
        boolean success = atomicRef.compareAndSet(value, 2, currentStamp, currentStamp + 1);
        System.out.println("CAS 是否成功: " + success);
    }
}
```
- 这里 **CAS 操作不仅比较变量值，还比较版本号**，从而避免 ABA 问题。

##### **（2）ConcurrentHashMap**
`ConcurrentHashMap` 通过 **CAS + 分段锁** 实现高效的并发 HashMap：
```java
ConcurrentHashMap<String, Integer> map = new ConcurrentHashMap<>();
map.put("key", 1);
map.computeIfAbsent("key", k -> 2);  // 并发安全的 put
```
- `computeIfAbsent()` 方法内部使用 **CAS** 确保线程安全。

##### **（3）LongAdder（高并发计数器）**
`LongAdder` 通过 **分散热点，减少 CAS 失败**，提高高并发场景下的计数性能：
```java
import java.util.concurrent.atomic.LongAdder;

public class LongAdderExample {
    public static void main(String[] args) {
        LongAdder adder = new LongAdder();
        adder.increment(); // 计数+1
        System.out.println("当前计数: " + adder.sum());
    }
}
```
- **相比 `AtomicLong`，`LongAdder` 更适合高并发环境**，因为它减少了 CAS 失败的可能性。

---

### **5. 结论**
| 方式         | CAS                                    | synchronized             |
| ------------ | -------------------------------------- | ------------------------ |
| **是否加锁** | ❌ 无锁                                 | ✅ 需要加锁               |
| **是否阻塞** | ❌ 非阻塞                               | ✅ 可能阻塞               |
| **开销**     | 低（但 CAS 失败时会自旋）              | 高（线程可能需要等待）   |
| **适用场景** | 读多写少、计数器（如 `AtomicInteger`） | 线程竞争激烈、写多的场景 |
| **局限性**   | 可能有 ABA 问题、只能保证单变量原子性  | 线程安全，但性能开销大   |

---

如果你还有疑问，或者想看更具体的场景，可以随时问我！🚀







## [CAS 算法](https://javaguide.cn/java/concurrent/java-concurrent-questions-02.html#cas-算法)

### **CAS（Compare-And-Swap，比较并交换）**

#### **1. 什么是 CAS？**

CAS 是一种基于硬件的原子操作，广泛用于多线程编程中，尤其是在无锁编程（Lock-Free Programming）中。它允许多个线程在不使用锁的情况下安全地更新共享变量。

#### **2. CAS 的基本原理**

CAS 通过硬件指令完成以下操作：

1. 比较内存中的值（`V`）是否与预期值（`E`）相等。
2. 如果相等，则将内存中的值更新为新值（`N`）。
3. 如果不相等，则操作失败，不更新内存中的值。

**伪代码表示**：

```java
boolean compareAndSwap(int* V, int E, int N) {
    if (*V == E) {
        *V = N;
        return true;
    }
    return false;
}
```

#### **3. CAS 的应用场景**

1. **原子变量更新**：
   - Java 提供了基于 CAS 的原子类，如 `AtomicInteger`、`AtomicLong` 等。
2. **无锁队列**：
   - 实现高效的线程安全队列（如 `ConcurrentLinkedQueue`）。
3. **线程池**：
   - 在管理线程状态时使用 CAS 更新任务数、工作线程等。
4. **计数器**：
   - 在高并发场景中，使用 CAS 实现无锁计数器。

---

#### **4. CAS 在 Java 中的实现**

CAS 是通过 `sun.misc.Unsafe` 类调用底层硬件指令实现的。

##### **4.1 `Unsafe` 类中的方法**

```java
public final native boolean compareAndSwapInt(Object obj, long offset, int expect, int update);
public final native boolean compareAndSwapLong(Object obj, long offset, long expect, long update);
public final native boolean compareAndSwapObject(Object obj, long offset, Object expect, Object update);
```

- `obj`：需要操作的对象。
- `offset`：对象中变量的内存偏移地址。
- `expect`：期望值。
- `update`：更新值。

##### **4.2 示例：AtomicInteger 的实现**

`AtomicInteger` 使用 CAS 实现线程安全的自增操作：

```java
public final int incrementAndGet() {
    for (;;) {
        int current = get();
        int next = current + 1;
        if (compareAndSet(current, next))
            return next;
    }
}
```

- **循环**：CAS 操作可能失败，因此需要重试，直到成功为止。
- **compareAndSet**：核心方法，底层通过 CAS 指令更新值。

---

#### **5. CAS 的优势**

1. **高效**：
   - 不需要线程阻塞，避免了锁带来的上下文切换开销。
2. **实现简单**：
   - 直接操作硬件，减少了锁的复杂性。
3. **无锁编程**：
   - 在高并发场景中更具有扩展性。

---

#### **6. CAS 的问题与优化**

##### **6.1 问题**

1. **ABA 问题**：
   - 如果变量的值从 `A` 变为 `B`，然后又变回 `A`，CAS 无法检测到这种变化。
   - **解决方案**：引入版本号（如 `AtomicStampedReference`）来跟踪值的变化。

2. **自旋导致的性能问题**：
   - CAS 操作在失败时会反复重试，消耗 CPU 资源。
   - **优化**：使用有限次数的自旋，或者与其他同步机制结合。

3. **只能保证单个变量的原子性**：
   - 如果需要操作多个变量，CAS 无法直接保证它们之间的原子性。
   - **解决方案**：使用锁或者高级工具类（如 `AtomicReferenceArray`）。

##### **6.2 优化方案**

1. **多线程友好的设计**：
   - 减少 CAS 操作的冲突概率，如减少热点变量的访问。
2. **改进算法**：
   - 使用分段锁或哈希分区分散线程竞争。
3. **JDK 提供的扩展**：
   - 使用 `LongAdder` 替代 `AtomicLong`，在高并发场景下性能更好。

---

#### **7. 总结**

CAS 是一种高效的无锁原子操作，在 Java 并发编程中占有重要地位。虽然它在性能上优于锁，但也有一定的局限性，如 ABA 问题和多变量操作难以保证原子性。结合其他工具和设计模式，可以充分发挥 CAS 的优势，用于构建高性能的并发程序。

如果你希望具体解析某个场景或案例，我可以详细讲解！























# 下篇 ThreadLocal 线程池

## Executor框架

<img src="Java_并发/executor-class-diagram.png" alt="img" style="zoom:67%;" />

<img src="Java_并发/image-20250311104901952.png" alt="image-20250311104901952" style="zoom:50%;" />

### Executor 框架详解  

在 Java 中，`Executor` 框架是 Java 并发 API 提供的一套 **线程池管理机制**，用于更高效地管理线程。它抽象了线程的创建、调度和管理，使开发者可以更加高效地使用线程，而无需手动创建和管理线程对象。  

---

### Executor 框架与线程池的关系  

`Executor` 框架的核心组件是 **线程池（Thread Pool）**，其主要作用包括：  

- **复用线程**，避免频繁创建和销毁线程的开销。  
- **控制并发线程数**，防止过多线程导致资源耗尽。  
- **任务调度**，提供灵活的任务管理策略，如定时执行、固定线程数执行等。  

#### 关系概述  

- `Executor` 是 **线程池的顶层接口**，定义了任务提交的规范。  
- `ExecutorService` **扩展了 `Executor`**，提供了更丰富的功能，如任务提交、获取执行结果、关闭线程池等。  
- `ThreadPoolExecutor` 是 `ExecutorService` 的 **核心实现类**，提供线程池的具体实现。  

---

### Executor 主要接口及实现  

#### Executor  

```java
public interface Executor {
    void execute(Runnable command);
}
```

- **最基础的接口**，只提供一个 `execute(Runnable command)` 方法。  
- **作用**：用于提交任务，由线程池执行。  
- **缺点**：不支持返回任务执行结果。  

**示例**  

```java
Executor executor = Runnable::run;  
executor.execute(() -> System.out.println("任务执行"));
```

---

#### ExecutorService  

```java
public interface ExecutorService extends Executor {
    void shutdown();  
    List<Runnable> shutdownNow();  
    boolean isShutdown();  
    boolean isTerminated();  
    <T> Future<T> submit(Callable<T> task);
}
```

- **扩展 `Executor`，提供更丰富的线程管理能力**：  
  - `shutdown()`：**优雅关闭线程池**，执行完已提交任务后关闭。  
  - `shutdownNow()`：**立即终止线程池**，尝试中断正在执行的任务。  
  - `submit(Callable<T> task)`：提交任务并 **获取返回值**。  

**示例**  

```java
ExecutorService executorService = Executors.newFixedThreadPool(2);
executorService.submit(() -> System.out.println("任务执行"));
executorService.shutdown();
```

---

#### ScheduledExecutorService  

```java
public interface ScheduledExecutorService extends ExecutorService {
    ScheduledFuture<?> schedule(Runnable command, long delay, TimeUnit unit);
    ScheduledFuture<?> scheduleAtFixedRate(Runnable command, long initialDelay, long period, TimeUnit unit);
    ScheduledFuture<?> scheduleWithFixedDelay(Runnable command, long initialDelay, long delay, TimeUnit unit);
}
```

- **支持定时任务**：  
  - `schedule()`：**延迟执行一次任务**。  
  - `scheduleAtFixedRate()`：**按照固定频率执行任务**。  
  - `scheduleWithFixedDelay()`：**任务执行完成后延迟指定时间再执行**。  

**示例**  

```java
ScheduledExecutorService scheduler = Executors.newScheduledThreadPool(1);
scheduler.schedule(() -> System.out.println("延迟执行"), 2, TimeUnit.SECONDS);
scheduler.scheduleAtFixedRate(() -> System.out.println("周期执行"), 1, 3, TimeUnit.SECONDS);
```

---

### 线程池的核心实现  

#### ThreadPoolExecutor

```java
public class ThreadPoolExecutor extends AbstractExecutorService {
    public ThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime,
                              TimeUnit unit, BlockingQueue<Runnable> workQueue,
                              ThreadFactory threadFactory, RejectedExecutionHandler handler)
}
```

- **核心参数解析**：  
  - `corePoolSize`：**核心线程数**，线程池始终保留的线程数。  
  - `maximumPoolSize`：**最大线程数**，线程池可创建的最大线程数。  
  - `keepAliveTime`：**非核心线程的存活时间**，超时后销毁。  
  - `workQueue`：**任务队列**，存放等待执行的任务（如 `LinkedBlockingQueue`）。  
  - `threadFactory`：**线程工厂**，可自定义线程创建方式。  
  - `handler`：**拒绝策略**，线程池满时如何处理新任务（如 `AbortPolicy`）。  

**自定义线程池示例**  

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
        2, 4, 60, TimeUnit.SECONDS,
        new LinkedBlockingQueue<>(10),
        Executors.defaultThreadFactory(),
        new ThreadPoolExecutor.AbortPolicy());

executor.execute(() -> System.out.println("执行任务"));
executor.shutdown();
```

---

#### Executors 工具类  

Java 提供了 `Executors` 工具类来简化线程池创建：  

```java
public class Executors {
    public static ExecutorService newFixedThreadPool(int nThreads);
    public static ExecutorService newCachedThreadPool();
    public static ScheduledExecutorService newScheduledThreadPool(int corePoolSize);
    public static ExecutorService newSingleThreadExecutor();
}
```

**常见线程池**  

| 线程池类型                  | 说明                                                       |
| --------------------------- | ---------------------------------------------------------- |
| `newFixedThreadPool(n)`     | **固定大小线程池**，适用于长期任务。                       |
| `newCachedThreadPool()`     | **动态线程池**，任务多时创建新线程，适用于短生命周期任务。 |
| `newSingleThreadExecutor()` | **单线程池**，保证任务顺序执行。                           |
| `newScheduledThreadPool(n)` | **定时任务线程池**，用于周期性任务。                       |

**示例**  

```java
ExecutorService fixedPool = Executors.newFixedThreadPool(5);
fixedPool.execute(() -> System.out.println("任务执行"));
fixedPool.shutdown();
```

---

### 线程池工作流程  

1. **任务提交**（`execute()` / `submit()`）。  
2. **判断当前运行的线程数**：  
   - **小于 `corePoolSize`**：创建新线程执行任务。  
   - **等于 `corePoolSize`**：任务进入 `workQueue` 队列等待。  
   - **队列满且线程数小于 `maximumPoolSize`**：创建新线程执行任务。  
   - **线程数达到 `maximumPoolSize` 且队列满**：执行拒绝策略。  
3. **任务执行**：  
   - 线程池从 `workQueue` 取出任务执行。  
   - **非核心线程闲置超过 `keepAliveTime` 时销毁**。  
4. **关闭线程池**：  
   - `shutdown()`：执行完已有任务后关闭。  
   - `shutdownNow()`：立即终止线程。  

---

### 线程池拒绝策略  

当任务无法被线程池接受时，会触发**拒绝策略**（`RejectedExecutionHandler`）：  

| 拒绝策略              | 说明                                         |
| --------------------- | -------------------------------------------- |
| `AbortPolicy`（默认） | 直接抛出 `RejectedExecutionException`。      |
| `CallerRunsPolicy`    | 由**调用线程**执行任务，减少新任务提交速率。 |
| `DiscardPolicy`       | **直接丢弃任务**，无异常。                   |
| `DiscardOldestPolicy` | **丢弃最老的任务**，然后尝试执行新任务。     |

**示例**  

```java
executor.setRejectedExecutionHandler(new ThreadPoolExecutor.CallerRunsPolicy());
```

---

### 总结  

1. **Executor 框架是 Java 线程池的核心**，提供 `ExecutorService`、`ScheduledExecutorService` 等接口。  
2. **`ThreadPoolExecutor` 是核心线程池实现**，`Executors` 提供便捷方法创建线程池。  
3. **合理使用线程池可提高系统性能，避免资源浪费**。  
4. **推荐使用 `ThreadPoolExecutor` 自定义线程池，避免 `Executors` 默认策略导致 OOM！**











## [ThreadLocal](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#threadlocal)

<img src="Java_并发/image-20250310202854251.png" alt="image-20250310202854251" style="zoom:50%;" />

### **ThreadLocal 详解**

#### **1. 什么是 ThreadLocal？**

`ThreadLocal` 是 Java 提供的一种工具类，用于在同一个线程中保存和访问线程独有的变量。它为每个线程分配独立的变量副本，线程之间的副本相互独立。

`ThreadLocal` 的主要作用是**线程隔离**，常用于解决多线程环境下的共享变量问题。

---

#### **2. ThreadLocal 的工作原理**

每个线程内部都有一个 `ThreadLocalMap`，存储以 `ThreadLocal` 对象为键、线程独有的变量值为值的键值对。当线程访问 `ThreadLocal` 的值时，会从自己的 `ThreadLocalMap` 中获取，而不是全局共享。

简单来说：

- `ThreadLocal` 为每个线程创建了独立的存储区域。
- 线程通过 `ThreadLocal` 操作它自己的副本，而不影响其他线程。
- <img src="Java_并发/image-20250310203109480.png" alt="image-20250310203109480" style="zoom:50%;" />

---

#### **3. ThreadLocal 的常用方法**

1. **`set(T value)`**：
   - 将当前线程的本地变量设置为指定值。
2. **`get()`**：
   - 获取当前线程对应的本地变量值。
3. **`remove()`**：
   - 移除当前线程的本地变量，防止内存泄漏。
4. **`initialValue()`**：
   - 用于设置初始值（默认返回 `null`，可以通过继承重写）。

##### **示例代码**

```java
public class ThreadLocalExample {

    // 创建一个 ThreadLocal 变量
    private static ThreadLocal<Integer> threadLocal = ThreadLocal.withInitial(() -> 0);

    public static void main(String[] args) {
        Thread thread1 = new Thread(() -> {
            threadLocal.set(1);
            System.out.println("Thread1: " + threadLocal.get());
        });

        Thread thread2 = new Thread(() -> {
            threadLocal.set(2);
            System.out.println("Thread2: " + threadLocal.get());
        });

        thread1.start();
        thread2.start();
    }
}
```

**输出示例**：

```
Thread1: 1
Thread2: 2
```

- 每个线程获取的值是独立的。

---

#### **4. ThreadLocal 的实现原理**

##### **4.1 内部数据结构**

`ThreadLocal` 的核心依赖于每个线程的 `ThreadLocalMap`，它是一个 `Map`，以 `ThreadLocal` 实例为键，以线程的本地变量为值。

```java
// Thread 类中的 ThreadLocalMap 定义
class Thread {
    ThreadLocal.ThreadLocalMap threadLocals = null;
}
```

##### **4.2 `get` 方法流程**

1. 获取当前线程。
2. 从当前线程的 `ThreadLocalMap` 中查找对应的值。
3. 如果没有找到，则调用 `initialValue()` 方法设置初始值。

```java
public T get() {
    Thread t = Thread.currentThread();           // 获取当前线程
    ThreadLocalMap map = t.threadLocals;         // 获取线程的 ThreadLocalMap
    if (map != null) {
        ThreadLocalMap.Entry entry = map.getEntry(this);
        if (entry != null) {
            return (T) entry.value;
        }
    }
    return initialValue();
}
```

##### **4.3 `set` 方法流程**

1. 获取当前线程。
2. 将键值对（`ThreadLocal` 和变量值）存储到当前线程的 `ThreadLocalMap` 中。

```java
public void set(T value) {
    Thread t = Thread.currentThread();
    ThreadLocalMap map = t.threadLocals;
    if (map != null) {
        map.set(this, value); // 存入当前线程的 Map 中
    } else {
        createMap(t, value);
    }
}
```

---

#### **5. 使用场景**

1. **数据库连接管理**：
   - 为每个线程创建独立的数据库连接，避免线程间共享连接导致的冲突。
2. **用户信息存储**：
   - 在一个请求的线程中保存当前登录用户的信息。
3. **事务管理**：
   - 在同一个线程中传递事务上下文。
4. **格式化工具**：
   - 解决 `SimpleDateFormat` 等工具类线程不安全的问题。

##### **示例：用户信息存储**

```java
public class UserContext {

    private static ThreadLocal<String> userThreadLocal = new ThreadLocal<>();

    public static void setCurrentUser(String user) {
        userThreadLocal.set(user);
    }

    public static String getCurrentUser() {
        return userThreadLocal.get();
    }

    public static void remove() {
        userThreadLocal.remove();
    }
}
```

---

#### **6. ThreadLocal 的优缺点**

##### **6.1 优点**

1. **线程隔离**：
   - 每个线程拥有独立的副本，解决了共享变量的线程安全问题。
2. **使用简单**：
   - 不需要手动管理锁机制。
3. **高性能**：
   - 无需线程间同步，性能优于锁。

##### **6.2 缺点**

1. **内存泄漏问题**：
   - `ThreadLocalMap` 的键是弱引用，但值是强引用。如果线程长期不结束，未显式调用 `remove` 方法，可能导致内存泄漏。
2. **不适用于线程共享数据**：
   - 只能在线程内部使用，无法跨线程共享数据。

---

#### **7. 内存泄漏问题及解决**

**内存泄漏原因**：

- `ThreadLocalMap` 使用 `ThreadLocal` 作为键，键是弱引用。若 `ThreadLocal` 被回收，而值未被清理，会导致内存泄漏。

<img src="Java_并发/image-20250310203223330.png" alt="image-20250310203223330" style="zoom:50%;" />

##### **示例：内存泄漏问题**

```java
ThreadLocal<String> threadLocal = new ThreadLocal<>();
threadLocal.set("Data");
// 如果没有调用 remove()，数据可能会一直存在，造成内存泄漏。
```

##### **解决方法**：

<img src="Java_并发/image-20250310203359995.png" alt="image-20250310203359995" style="zoom:50%;" />

1. **手动清理**：

   - 在使用完 `ThreadLocal` 后，调用 `remove()` 清理数据。

   ```java
   threadLocal.remove();
   ```

2. **使用工具类封装**：

   - 确保使用完后自动清理。

   ```java
   public class SafeThreadLocal<T> {
       private ThreadLocal<T> threadLocal = new ThreadLocal<>();
   
       public void set(T value) {
           threadLocal.set(value);
       }
   
       public T get() {
           return threadLocal.get();
       }
   
       public void remove() {
           threadLocal.remove();
       }
   }
   ```

---

#### **8. ThreadLocal 与线程池**

`ThreadLocal` 在配合线程池时需要特别注意：

1. **线程复用问题**：
   - 线程池中的线程是复用的，如果线程中的 `ThreadLocal` 数据未清理，可能会被后续任务使用。
2. **解决方法**：
   - 在任务完成后显式调用 `remove()` 清理线程本地变量。

---

#### **9. 总结**

1. **核心作用**：
   - 提供线程隔离，避免多线程共享数据问题。
2. **适用场景**：
   - 数据库连接、用户信息存储、工具类等线程安全需求。
3. **注意事项**：
   - 避免内存泄漏，使用后要清理数据。
4. **扩展**：
   - 可以结合 `InheritableThreadLocal` 实现子线程继承父线程的数据。





## [如何跨线程传递 ThreadLocal 的值？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#如何跨线程传递-threadlocal-的值)

### 跨线程传递 `ThreadLocal` 的值

`ThreadLocal` 变量默认**不能跨线程**传递数据，因为每个线程都有自己独立的 `ThreadLocal` 副本。  
但是，在某些场景下，我们确实需要**从一个线程传递 `ThreadLocal` 的值到另一个线程**，例如：

- 线程池中的任务执行
- 主线程创建子线程，子线程需要继承主线程的上下文

为了解决这个问题，Java 提供了 **`InheritableThreadLocal`** 和 **`TransmittableThreadLocal`（阿里巴巴开源）**。

---

### 1. `InheritableThreadLocal`（可继承 `ThreadLocal`）
#### 1.1 `InheritableThreadLocal` 简介

`InheritableThreadLocal` 允许 **子线程** 继承 **父线程** 的 `ThreadLocal` 值。  
但是：

- 只能在**子线程创建时**继承，线程池中的**复用线程不会继承**新值！
- 不能解决线程池中的 `ThreadLocal` 传递问题。

#### 1.2 `InheritableThreadLocal` 示例
```java
public class InheritableThreadLocalDemo {
    private static final InheritableThreadLocal<String> threadLocal = new InheritableThreadLocal<>();

    public static void main(String[] args) {
        threadLocal.set("主线程的值");

        Thread childThread = new Thread(() -> {
            System.out.println("子线程读取的值: " + threadLocal.get());
        });

        childThread.start();
    }
}
```
**输出**
```
子线程读取的值: 主线程的值
```
🚨 **问题**：如果使用**线程池**，线程可能被复用，导致 `ThreadLocal` 值无法正确传递。

---

### 2. `TransmittableThreadLocal`（推荐，解决线程池问题）
#### 2.1 `TransmittableThreadLocal` 介绍
`TransmittableThreadLocal`（简称 **TTL**）是 **阿里巴巴开源的增强版 `ThreadLocal`**，解决了**线程池复用导致 `InheritableThreadLocal` 失效**的问题。

#### 2.2 引入 `TransmittableThreadLocal`
**Maven 依赖**
```xml
<dependency>
    <groupId>com.alibaba</groupId>
    <artifactId>transmittable-thread-local</artifactId>
    <version>2.14.2</version>
</dependency>
```

#### 2.3 `TransmittableThreadLocal` 示例（支持线程池）
```java
import com.alibaba.ttl.TransmittableThreadLocal;
import com.alibaba.ttl.TtlRunnable;

import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class TransmittableThreadLocalDemo {
    private static final TransmittableThreadLocal<String> threadLocal = new TransmittableThreadLocal<>();

    public static void main(String[] args) {
        ExecutorService executor = Executors.newFixedThreadPool(2);

        threadLocal.set("主线程的值");

        Runnable task = TtlRunnable.get(() -> {
            System.out.println("子线程读取的值: " + threadLocal.get());
        });

        executor.submit(task);

        executor.shutdown();
    }
}
```

**输出**
```
子线程读取的值: 主线程的值
```

🚀 **优势**
- `TransmittableThreadLocal` 解决了**线程池复用导致 `ThreadLocal` 变量丢失**的问题。
- **适用于多线程环境**，尤其是**线程池中的任务上下文传递**。

---

### 3. `InheritableThreadLocal` vs. `TransmittableThreadLocal`
| 方式                       | 适用场景             | 线程池支持     | 额外开销 |
| -------------------------- | -------------------- | -------------- | -------- |
| `InheritableThreadLocal`   | 子线程继承主线程变量 | ❌ 不支持线程池 | 低       |
| `TransmittableThreadLocal` | 线程池任务传递变量   | ✅ 完美支持     | 略高     |

---

### 4. 结论
✅ **普通场景**：使用 `InheritableThreadLocal` 传递 `ThreadLocal` 变量到子线程。  
✅ **线程池场景**：推荐使用 **`TransmittableThreadLocal`**，确保 `ThreadLocal` 变量在线程池任务中正确传递。





## [线程池](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#线程池)

### Java 线程池（ThreadPool）全面解析

Java 的 **线程池（Thread Pool）** 是 `java.util.concurrent` 包中的核心组件之一，用于**管理多个线程的创建、复用和销毁**，以提高性能、减少资源消耗，并优化并发程序的执行效率。

---

### 1. 线程池的作用和优势

#### 1.1 为什么需要线程池？

- **减少线程创建和销毁的开销**：每次创建和销毁线程都需要系统资源，而线程池可以**复用线程**。
- **控制并发量**：限制最大并发线程数，避免系统资源被耗尽。
- **管理线程生命周期**：提供统一的管理方式，支持任务排队、超时处理等功能。
- **提高响应速度**：线程池中的**空闲线程**可立即执行任务，无需等待创建线程。

---

### 2. Java 线程池的核心组件

Java 的线程池由 **`ThreadPoolExecutor`** 类实现，其核心参数如下：

| 参数              | 作用                                                         |
| ----------------- | ------------------------------------------------------------ |
| `corePoolSize`    | **核心线程数**（线程池中始终保留的线程数，即使它们处于空闲状态） |
| `maximumPoolSize` | **最大线程数**（线程池能创建的最大线程数）                   |
| `keepAliveTime`   | **线程空闲存活时间**（非核心线程的存活时间，超过时间后被销毁） |
| `unit`            | `keepAliveTime` 的时间单位                                   |
| `workQueue`       | **任务队列**（用于存放等待执行的任务）                       |
| `threadFactory`   | **线程工厂**（用于创建线程，可自定义线程命名等）             |
| `handler`         | **拒绝策略**（当线程池无法执行新任务时的处理方式）           |

```java
    /**
     * 用给定的初始参数创建一个新的ThreadPoolExecutor。
     */
    public ThreadPoolExecutor(int corePoolSize,//线程池的核心线程数量
                              int maximumPoolSize,//线程池的最大线程数
                              long keepAliveTime,//当线程数大于核心线程数时，多余的空闲线程存活的最长时间
                              TimeUnit unit,//时间单位
                              BlockingQueue<Runnable> workQueue,//任务队列，用来储存等待执行任务的队列
                              ThreadFactory threadFactory,//线程工厂，用来创建线程，一般默认即可
                              RejectedExecutionHandler handler//拒绝策略，当提交的任务过多而不能及时处理时，我们可以定制策略来处理任务
                               ) {
        if (corePoolSize < 0 ||
            maximumPoolSize <= 0 ||
            maximumPoolSize < corePoolSize ||
            keepAliveTime < 0)
            throw new IllegalArgumentException();
        if (workQueue == null || threadFactory == null || handler == null)
            throw new NullPointerException();
        this.corePoolSize = corePoolSize;
        this.maximumPoolSize = maximumPoolSize;
        this.workQueue = workQueue;
        this.keepAliveTime = unit.toNanos(keepAliveTime);
        this.threadFactory = threadFactory;
        this.handler = handler;
    }
```

<img src="Java_并发/relationship-between-thread-pool-parameters.jpeg" alt="线程池各个参数的关系" style="zoom:50%;" />

---

### 3. 线程池的工作流程

1. 线程池创建时，**不会立即创建线程**，而是等待任务提交。
2. 任务提交后：
   - 若**当前线程数 < `corePoolSize`**，创建新线程执行任务。
   - 若**当前线程数 ≥ `corePoolSize`**，任务进入**阻塞队列 `workQueue`**。
   - 若**队列满了且 `currentPoolSize < maximumPoolSize`**，创建新线程。
   - 若**队列满了且 `currentPoolSize == maximumPoolSize`**，触发**拒绝策略**。
3. 当任务完成后，线程：
   - 若**线程数 > `corePoolSize`**，则**超过 `keepAliveTime` 后被回收**。

---

### 4. 线程池的几种常见实现（Executors 工具类）

Java 提供了 `Executors` 工具类来创建不同类型的线程池：

#### 4.1 `newFixedThreadPool(int nThreads)`（固定大小线程池）
- **特点**：创建固定数量的线程，适用于**长期任务**或**并发任务数量已知**的场景。
- **线程数量固定**，超出任务会在**队列**中等待。

```java
ExecutorService fixedThreadPool = Executors.newFixedThreadPool(5);
```
**示例**
```java
import java.util.concurrent.*;

public class FixedThreadPoolExample {
    public static void main(String[] args) {
        ExecutorService executor = Executors.newFixedThreadPool(3);

        for (int i = 1; i <= 6; i++) {
            int taskId = i;
            executor.execute(() -> {
                System.out.println(Thread.currentThread().getName() + " 执行任务 " + taskId);
            });
        }

        executor.shutdown();
    }
}
```
📌 **特点**：
- `corePoolSize == maximumPoolSize == nThreads`
- **适用于 CPU 密集型任务**（如计算任务）。

---

#### 4.2 `newSingleThreadExecutor()`（单线程线程池）
- **特点**：只有一个线程执行任务，所有任务按 **FIFO** 顺序执行，适用于**顺序执行任务**的场景。

```java
ExecutorService singleThreadExecutor = Executors.newSingleThreadExecutor();
```
📌 **特点**：
- `corePoolSize == maximumPoolSize == 1`
- 适用于**串行任务**（如日志记录）。

---

#### 4.3 `newCachedThreadPool()`（缓存线程池）
- **特点**：
  - **动态扩展线程数**，适用于**短时间大量请求的场景**。
  - **线程可复用**，但**空闲 60 秒后自动回收**。
  - **最大线程数几乎无限制**（`Integer.MAX_VALUE`），容易造成**OOM（内存溢出）**。

```java
ExecutorService cachedThreadPool = Executors.newCachedThreadPool();
```
📌 **特点**：
- `corePoolSize == 0`，`maximumPoolSize == Integer.MAX_VALUE`
- **适用于 IO 密集型任务**（如网络请求）。

---

#### 4.4 `newScheduledThreadPool(int corePoolSize)`（定时任务线程池）
- **特点**：
  - 支持 **定时任务** 和 **周期性任务**。
  - 适用于**定时调度**（如定时日志清理）。

```java
ScheduledExecutorService scheduledExecutor = Executors.newScheduledThreadPool(2);
```
📌 **特点**：
- `corePoolSize == nThreads`
- 适用于 **周期性任务**（如心跳检测）。

**示例：**
```java
import java.util.concurrent.*;

public class ScheduledThreadPoolExample {
    public static void main(String[] args) {
        ScheduledExecutorService scheduler = Executors.newScheduledThreadPool(2);

        scheduler.schedule(() -> {
            System.out.println("延迟 3 秒后执行任务");
        }, 3, TimeUnit.SECONDS);

        scheduler.scheduleAtFixedRate(() -> {
            System.out.println("每 2 秒执行一次任务");
        }, 1, 2, TimeUnit.SECONDS);
    }
}
```
---

### 5. `ThreadPoolExecutor` 自定义线程池（推荐）
使用 `Executors` 创建线程池可能会有**隐患**，如：
- `newFixedThreadPool` 使用**无界队列**，可能导致 **OOM（内存溢出）**。
- `newCachedThreadPool` 线程数**无限制增长**，可能导致 **CPU 过载**。

**最佳实践：手动创建 `ThreadPoolExecutor`**

```java
import java.util.concurrent.*;

public class CustomThreadPoolExample {
    public static void main(String[] args) {
        ThreadPoolExecutor executor = new ThreadPoolExecutor(
                2,  // corePoolSize
                5,  // maximumPoolSize
                60, TimeUnit.SECONDS, // keepAliveTime
                new LinkedBlockingQueue<>(10), // workQueue
                Executors.defaultThreadFactory(), 
                new ThreadPoolExecutor.AbortPolicy() // 拒绝策略
        );

        for (int i = 1; i <= 20; i++) {
            int taskId = i;
            executor.execute(() -> {
                System.out.println(Thread.currentThread().getName() + " 执行任务 " + taskId);
            });
        }

        executor.shutdown();
    }
}
```

---

### 6. 线程池的拒绝策略（Handler）
当线程池**任务队列已满**，且**无法创建新线程**时，触发拒绝策略：
| 拒绝策略              | 说明                                                     |
| --------------------- | -------------------------------------------------------- |
| `AbortPolicy`         | **默认策略**，直接抛出 `RejectedExecutionException` 异常 |
| `DiscardPolicy`       | **直接丢弃任务**，不抛异常                               |
| `DiscardOldestPolicy` | **丢弃最早进入队列的任务**，然后尝试执行新的任务         |
| `CallerRunsPolicy`    | **由提交任务的线程（调用者）自己执行该任务**             |

<img src="Java_并发/image-20250310205750571.png" alt="image-20250310205750571" style="zoom:50%;" />



### [CallerRunsPolicy 拒绝策略有什么风险？如何解决？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#callerrunspolicy-拒绝策略有什么风险-如何解决)

<img src="Java_并发/image-20250310205855289.png" alt="image-20250310205855289" style="zoom:50%;" />

<img src="Java_并发/image-20250310205933967.png" alt="image-20250310205933967" style="zoom:50%;" />

任务持久化：

<img src="Java_并发/image-20250310210025233.png" alt="image-20250310210025233" style="zoom:50%;" />

或者netty 在线程池之外再去创建线程去处理任务：
<img src="Java_并发/image-20250310210153789.png" alt="image-20250310210153789" style="zoom:50%;" />





---

### 7. 线程池的正确关闭
```java
executor.shutdown(); // 优雅关闭，执行完已有任务后关闭
executor.shutdownNow(); // 立即关闭，尝试中断正在运行的任务
```

---

### 8. 总结
- **优先使用 `ThreadPoolExecutor` 手动创建线程池，避免 `Executors` 隐患**。
- **选择合适的线程池**：
  - **CPU 密集型任务**：`newFixedThreadPool`
  - **IO 密集型任务**：`newCachedThreadPool`
  - **单线程执行**：`newSingleThreadExecutor`
  - **定时任务**：`newScheduledThreadPool`



## 线程池实例

### 报错解析

从报错信息来看，出现的是 `java.util.concurrent.RejectedExecutionException` 异常。这个异常表示，线程池拒绝执行提交的任务。

```java
Exception in thread "main" java.util.concurrent.RejectedExecutionException: 
Task com.hmdp.tempcode.JUC.线程池$$Lambda$15/0x000000e801001208@27fa135a rejected from 
java.util.concurrent.ThreadPoolExecutor@46f7f36a[Running, pool size = 20, active threads = 19, 
queued tasks = 2, completed tasks = 105]
```

#### 1. 解释：
- **线程池信息**：
  - **池大小 (`pool size`)** = 20：线程池最大可以容纳 20 个线程。
  - **活动线程数 (`active threads`)** = 19：当前有 19 个线程正在执行任务。
  - **队列中的任务数 (`queued tasks`)** = 2：任务队列中已经有 2 个任务在等待执行。
  - **已完成任务数 (`completed tasks`)** = 105：线程池已经执行完成了 105 个任务。

#### 2. **异常原因**：

- 该异常发生的原因是，线程池的**队列已满**，而且**活动线程数**已经接近了最大线程数（20 个线程中有 19 个正在活动），这导致线程池无法再接受新的任务。
- 在这种情况下，线程池的默认拒绝策略是 **`AbortPolicy`**，即抛出 `RejectedExecutionException` 异常。

---

### 3. 如何解决？

#### 3.1 调整线程池配置
- 增加线程池的最大线程数：通过设置 `maximumPoolSize` 来增加可以同时执行的最大线程数。例如，可以将最大线程数增大到 30。

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
    5,    // corePoolSize
    30,   // maximumPoolSize
    60, TimeUnit.SECONDS, 
    new LinkedBlockingQueue<>(10)
);
```

#### 3.2 调整队列大小
- 可以增加队列的容量，避免任务被过早拒绝。比如，增加 `LinkedBlockingQueue` 的容量。

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
    5, 
    20, 
    60, TimeUnit.SECONDS, 
    new LinkedBlockingQueue<>(50)  // 增大队列容量
);
```

#### 3.3 使用自定义拒绝策略
- 可以考虑使用 **`CallerRunsPolicy`** 或 **`DiscardOldestPolicy`**，这将影响当线程池拒绝任务时的处理方式。

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
    5, 
    20, 
    60, TimeUnit.SECONDS, 
    new LinkedBlockingQueue<>(10), 
    new ThreadPoolExecutor.CallerRunsPolicy() // 使用调用者线程执行任务
);
```

#### 3.4 分配任务的方式
- 如果可能，考虑减小提交到线程池中的任务量，或者将任务分批提交，避免瞬时任务积压。

---

### 4. 总结
`RejectedExecutionException` 主要是线程池无法再接受任务时抛出的异常。可以通过增加线程池容量、调整拒绝策略或者优化任务提交的方式来解决这个问题。





### [如何创建线程池？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#如何创建线程池)

**方式一：通过`ThreadPoolExecutor`构造函数来创建（推荐）。**



## [⭐️为什么不推荐使用内置线程池？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️为什么不推荐使用内置线程池)

<img src="Java_并发/image-20250310205424582.png" alt="image-20250310205424582" style="zoom:50%;" />





## [线程池常用的阻塞队列有哪些？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#线程池常用的阻塞队列有哪些)

<img src="Java_并发/image-20250310210515699.png" alt="image-20250310210515699" style="zoom:50%;" />

### `workQueue` 默认数据结构及自定义  

在 `ThreadPoolExecutor` 线程池中，`workQueue`（任务队列）用于存储等待执行的任务。**默认使用的是 `LinkedBlockingQueue`**，但可以自定义不同类型的队列。  

---

### 默认 `workQueue` 数据结构  

默认情况下，`Executors.newFixedThreadPool(n)` **使用 `LinkedBlockingQueue<Runnable>`**，其实现基于 **链表（`LinkedList`）**，特点如下：  

```java
BlockingQueue<Runnable> workQueue = new LinkedBlockingQueue<>();
```

- **无界队列（默认最大容量 `Integer.MAX_VALUE`）**，可能导致 OOM。  
- **FIFO（先进先出）队列**，保证任务按提交顺序执行。  
- **任务队列满时，不创建新线程，等待线程空闲**。  

**示例**  

```java
ExecutorService executor = new ThreadPoolExecutor(
        2, 4, 60, TimeUnit.SECONDS,
        new LinkedBlockingQueue<>()  // 默认无界队列
);
```

**注意**：  
- **对于 `newFixedThreadPool(n)`，`workQueue` 是** **`Integer.MAX_VALUE` 的 `LinkedBlockingQueue`**，若任务过多可能造成 OOM！  
- **对于 `newCachedThreadPool()`，`workQueue` 是 `SynchronousQueue`**（无缓冲的任务队列）。  

---

### 自定义 `workQueue`  

#### 1. `ArrayBlockingQueue`（**有界队列，避免 OOM**）  

```java
BlockingQueue<Runnable> queue = new ArrayBlockingQueue<>(10);
```

- **基于数组**实现，固定大小 **10**，超出容量时执行拒绝策略。  
- **更可控**，避免 `LinkedBlockingQueue` 可能导致的 OOM。  
- 适用于**任务数可预估**的场景，如 Web 服务器处理请求。  

**示例**  

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
        2, 4, 60, TimeUnit.SECONDS,
        new ArrayBlockingQueue<>(10)  // 有界队列，最大存 10 个任务
);
```

---

#### 2. `LinkedBlockingQueue`（**无界队列，适用于 `newFixedThreadPool()`**）  

```java
BlockingQueue<Runnable> queue = new LinkedBlockingQueue<>(100);  // 可设定容量
```

- **基于链表**实现，默认无界（`Integer.MAX_VALUE`），可手动设定大小。  
- **适用于固定大小线程池**（`newFixedThreadPool()`），不创建新线程，任务排队等待。  
- **适合 CPU 密集型任务**（任务执行速度快，队列不会长期堆积）。  

**示例**  

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
        2, 4, 60, TimeUnit.SECONDS,
        new LinkedBlockingQueue<>(100)  // 限制队列大小，防止 OOM
);
```

---

#### 3. `SynchronousQueue`（**无缓冲队列，每个任务必须立刻被线程执行**）  

```java
BlockingQueue<Runnable> queue = new SynchronousQueue<>();
```

- **无容量，生产者必须等待消费者处理任务**。  
- **适用于 `newCachedThreadPool()`**，任务来了必须创建新线程执行，否则阻塞。  
- **适合短任务，吞吐量高的场景**，如高并发下的请求处理。  

**示例**  

```java
ThreadPoolExecutor executor = new ThreadPoolExecutor(
        2, 10, 60, TimeUnit.SECONDS,
        new SynchronousQueue<>()
);
```

---

#### 4. `PriorityBlockingQueue`（**带优先级的任务队列**）  

```java
BlockingQueue<Runnable> queue = new PriorityBlockingQueue<>();
```

- **基于优先级排序**，`Runnable` 需要实现 `Comparable` 接口。  
- **适用于调度任务**，比如优先级任务调度。  
- **无界队列，可能导致 OOM！**  

**示例**  

```java
class PriorityTask implements Runnable, Comparable<PriorityTask> {
    private final int priority;
    private final String name;

    public PriorityTask(int priority, String name) {
        this.priority = priority;
        this.name = name;
    }

    @Override
    public int compareTo(PriorityTask other) {
        return Integer.compare(other.priority, this.priority);  // 优先级高的先执行
    }

    @Override
    public void run() {
        System.out.println("执行任务：" + name);
    }
}

ThreadPoolExecutor executor = new ThreadPoolExecutor(
        2, 4, 60, TimeUnit.SECONDS,
        new PriorityBlockingQueue<>()
);

executor.execute(new PriorityTask(1, "低优先级任务"));
executor.execute(new PriorityTask(10, "高优先级任务"));
executor.shutdown();
```

---

### 总结  

| 队列类型                    | 特点                         | 适用场景                             |
| --------------------------- | ---------------------------- | ------------------------------------ |
| **`ArrayBlockingQueue`**    | **有界，基于数组，FIFO**     | 控制队列大小，防止 OOM               |
| **`LinkedBlockingQueue`**   | **默认无界，基于链表，FIFO** | `newFixedThreadPool()`，任务执行较快 |
| **`SynchronousQueue`**      | **无缓冲，任务必须立即执行** | `newCachedThreadPool()`，高吞吐场景  |
| **`PriorityBlockingQueue`** | **支持优先级排序**           | 任务调度，优先级任务处理             |

### 选择建议  

- **防止 OOM**：优先选择 **`ArrayBlockingQueue(n)`** 或 **`LinkedBlockingQueue(n)`**，避免任务堆积。  
- **高吞吐场景**（任务短、立即执行）：`SynchronousQueue` + `newCachedThreadPool()`。  
- **任务有优先级**：`PriorityBlockingQueue`。  

**推荐使用 `ThreadPoolExecutor` 自定义线程池，并合理选择 `workQueue`，避免默认策略可能导致的 OOM 或性能问题！**



 

## 既然LinkedBlockingQueue会OOM，为什么它还是默认？

<img src="Java_并发/image-20250311111419944.png" alt="image-20250311111419944" style="zoom:50%;" />

### 为什么 `ThreadPoolExecutor` 默认使用 `LinkedBlockingQueue`？  

#### 1. **为什么选择 `LinkedBlockingQueue`？**
在 `ThreadPoolExecutor` 里，`workQueue`（任务队列）用于存储等待执行的任务，`LinkedBlockingQueue<Runnable>` 作为默认队列主要是基于以下几个考虑：

1. **FIFO 先进先出**  
   - `LinkedBlockingQueue` 是一个 **FIFO（First-In-First-Out）** 队列，保证任务按照提交顺序执行，符合大多数业务场景需求。

2. **线程安全**  
   - `LinkedBlockingQueue` **内部使用 `ReentrantLock` 进行加锁**，能保证多线程访问时的安全性。

3. **解耦任务提交和执行**  
   - `LinkedBlockingQueue` 可以存储大量任务，避免线程池短时间内创建过多线程。
   - 线程池中的核心线程可以不断地从队列中取任务执行，减少线程创建和销毁的开销。

4. **适合 CPU 密集型任务**  
   - 由于 `LinkedBlockingQueue` **默认是无界的**（最大容量 `Integer.MAX_VALUE`），任务会一直排队等待，而不会创建额外线程去执行。  
   - 这适用于**CPU 密集型任务**（任务执行时间较长），**避免线程池无限增长，造成系统过载**。

---

### 什么是 OOM（OutOfMemoryError）？  
OOM（OutOfMemoryError）是 **Java 内存溢出错误**，表示 JVM 没有足够的内存来分配对象。主要原因包括：  

- **内存中创建了过多对象，无法被回收**
- **任务积压过多，占用大量堆内存**
- **大量线程被创建，导致栈内存耗尽**

---

### `LinkedBlockingQueue` 为什么会导致 OOM？  
**`LinkedBlockingQueue` 的默认容量是 `Integer.MAX_VALUE`（约 21 亿）**，这意味着任务队列**理论上可以无限膨胀**，但 Java 进程的内存有限：

1. **当任务提交速度 > 任务处理速度**  
   - 任务积压在队列里，占用大量内存，最终可能导致 **OOM（堆溢出）**。

2. **线程池不会扩展线程数量**  
   - `LinkedBlockingQueue` **任务排队等待**，不会触发线程池创建新线程。  
   - 例如，`newFixedThreadPool(n)` 只会创建 `n` 个核心线程，不会动态增加线程来加快任务处理。  
   - 如果任务处理不过来，**任务会堆积，内存消耗不断增加，最终导致 OOM**。

**示例：任务积压导致 OOM**
```java
ExecutorService executor = new ThreadPoolExecutor(
        2, 2, 60, TimeUnit.SECONDS,
        new LinkedBlockingQueue<>()
);

while (true) {
    executor.execute(() -> {
        try {
            Thread.sleep(10000);  // 模拟长时间执行的任务
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    });
}
```
> **解释**：  
> - 由于 `LinkedBlockingQueue` **默认是无界的**，线程池核心线程数是 `2`，但每秒可能提交 `1000` 个任务。  
> - 任务执行很慢，任务队列会不断膨胀，最终内存溢出（OOM）。

---

### 既然可能导致 OOM，为什么默认使用 `LinkedBlockingQueue`？  
`LinkedBlockingQueue` 默认无界确实可能导致 OOM，但它仍然是默认选择，原因如下：  

1. **减少线程创建销毁的开销**  
   - **优先让任务在队列中等待，而不是创建新线程执行**，减少频繁创建和销毁线程带来的系统开销。  
   - 适用于**固定线程数**（`newFixedThreadPool(n)`），确保 CPU 负载稳定。  

2. **适用于大多数常见场景**  
   - 在 Web 服务器、日志处理等场景，任务执行较快，`LinkedBlockingQueue` 可以很好地**缓冲短时间内的任务高峰**。  
   - 适用于**吞吐量较高但不会无限积压的任务**。  

3. **开发者可以手动设置队列大小**  
   - 如果担心 OOM，**可以手动指定队列大小**，避免任务无限积压：
     ```java
     new ThreadPoolExecutor(2, 4, 60, TimeUnit.SECONDS, new LinkedBlockingQueue<>(100));
     ```
   - 这样当任务队列超过 `100` 时，线程池会执行**拒绝策略**，防止 OOM。  

---

### 解决 OOM 的方法  
1. **使用 `ArrayBlockingQueue`，限制队列大小**  
   ```java
   new ThreadPoolExecutor(2, 4, 60, TimeUnit.SECONDS, new ArrayBlockingQueue<>(100));
   ```
   > - **优点**：任务积压时触发拒绝策略，防止 OOM。  
   > - **缺点**：任务队列满了会丢弃任务或抛异常（可通过拒绝策略控制）。  

2. **使用 `SynchronousQueue`，不让任务堆积**  
   ```java
   new ThreadPoolExecutor(2, 10, 60, TimeUnit.SECONDS, new SynchronousQueue<>());
   ```
   > - **优点**：任务提交后必须立即被线程执行，任务不会积压，适用于高吞吐量场景。  
   > - **缺点**：可能导致频繁创建线程，系统负载较大。  

3. **使用 `PriorityBlockingQueue`，给任务设定优先级**  
   ```java
   new ThreadPoolExecutor(2, 4, 60, TimeUnit.SECONDS, new PriorityBlockingQueue<>());
   ```
   > - **适用于** 需要按优先级执行的任务，比如延迟任务、定时调度任务。  

4. **监控线程池状态，优化任务提交策略**  
   
   - **动态调整线程池参数**，根据负载情况增加或减少核心线程数。  
   - **监控 `ThreadPoolExecutor.getQueue().size()`**，当队列过长时，优化任务处理逻辑。  

---

### 总结  

| 方案                          | `workQueue`                         | 是否会 OOM | 适用场景                 |
| ----------------------------- | ----------------------------------- | ---------- | ------------------------ |
| `LinkedBlockingQueue`（默认） | **无界队列（`Integer.MAX_VALUE`）** | 可能会 OOM | 任务执行较快，吞吐量高   |
| `ArrayBlockingQueue(n)`       | **有界队列（固定大小）**            | 不会 OOM   | 任务量可控，防止内存溢出 |
| `SynchronousQueue`            | **无缓冲，每个任务必须立即执行**    | 不会 OOM   | 高吞吐量，适合短任务     |
| `PriorityBlockingQueue`       | **带优先级的队列**                  | 可能 OOM   | 任务需要按优先级调度     |

### 结论  

- **默认使用 `LinkedBlockingQueue` 是为了减少线程创建开销**，让任务排队等待，适合**吞吐量高、任务执行快**的场景。  
- **但由于 `LinkedBlockingQueue` 默认无界，可能导致 OOM**，推荐手动设置队列大小，或使用 `ArrayBlockingQueue` / `SynchronousQueue` 等更合适的队列类型。  
- **选择合适的 `workQueue`，合理配置线程池，避免 OOM！**





## [⭐️线程池处理任务的流程了解吗？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️线程池处理任务的流程了解吗)

线程池一般用 线程池名字.execute(任务)去执行，下面是execute()源码：

```java
   // 存放线程池的运行状态 (runState) 和线程池内有效线程的数量 (workerCount)
   private final AtomicInteger ctl = new AtomicInteger(ctlOf(RUNNING, 0));

    private static int workerCountOf(int c) {
        return c & CAPACITY;
    }
    //任务队列
    private final BlockingQueue<Runnable> workQueue;

    public void execute(Runnable command) {
        // 如果任务为null，则抛出异常。
        if (command == null)
            throw new NullPointerException();
        // ctl 中保存的线程池当前的一些状态信息
        int c = ctl.get();

        //  下面会涉及到 3 步 操作
        // 1.首先判断当前线程池中执行的任务数量是否小于 corePoolSize
        // 如果小于的话，通过addWorker(command, true)新建一个线程，并将任务(command)添加到该线程中；然后，启动该线程从而执行任务。
        if (workerCountOf(c) < corePoolSize) {
            if (addWorker(command, true))
                return;
            c = ctl.get();
        }
        // 2.如果当前执行的任务数量大于等于 corePoolSize 的时候就会走到这里，表明创建新的线程失败。
        // 通过 isRunning 方法判断线程池状态，线程池处于 RUNNING 状态并且队列可以加入任务，该任务才会被加入进去
        if (isRunning(c) && workQueue.offer(command)) {
            int recheck = ctl.get();
            // 再次获取线程池状态，如果线程池状态不是 RUNNING 状态就需要从任务队列中移除任务，并尝试判断线程是否全部执行完毕。同时执行拒绝策略。
            if (!isRunning(recheck) && remove(command))
                reject(command);
                // 如果当前工作线程数量为0，新创建一个线程并执行。
            else if (workerCountOf(recheck) == 0)
                addWorker(null, false);
        }
        //3. 通过addWorker(command, false)新建一个线程，并将任务(command)添加到该线程中；然后，启动该线程从而执行任务。
        // 传入 false 代表增加线程时判断当前线程数是否少于 maxPoolSize
        //如果addWorker(command, false)执行失败，则通过reject()执行相应的拒绝策略的内容。
        else if (!addWorker(command, false))
            reject(command);
    }
```

在 execute 方法中，多次调用 addWorker 方法。 addWorker 这个方法主要用来创建新的工作线程，如果返回 true 说明创建和启动工作线程成功，否则的话返回的就是 false。

<img src="Java_并发/image-20250310210649679.png" alt="image-20250310210649679" style="zoom:50%;" />

## [⭐️线程池中线程异常后，销毁还是复用？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️线程池中线程异常后-销毁还是复用)

<img src="Java_并发/image-20250310210729583.png" alt="image-20250310210729583" style="zoom:50%;" />

https://mp.weixin.qq.com/s/9ODjdUU-EwQFF5PrnzOGfw 

## [⭐️如何给线程池命名？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️如何给线程池命名)





## [如何设定线程池的大小？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#如何设定线程池的大小)

<img src="Java_并发/image-20250310212057691.png" alt="image-20250310212057691" style="zoom:50%;" />

## [⭐️如何动态修改线程池的参数？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️如何动态修改线程池的参数)

https://tech.meituan.com/2020/04/02/java-pooling-pratice-in-meituan.html

<img src="Java_并发/image-20250310212232738.png" alt="image-20250310212232738" style="zoom:50%;" />

## [⭐️如何设计一个能够根据任务的优先级来执行的线程池？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️如何设计一个能够根据任务的优先级来执行的线程池)

### 设计一个根据任务优先级执行的线程池

在一些实际场景中，我们需要根据任务的优先级来决定任务的执行顺序。标准的 `ThreadPoolExecutor` 并不提供优先级的处理，因此我们需要设计一个能够根据任务优先级来执行的线程池。

### 1. 设计思路

为了能够根据任务优先级执行，我们可以使用 **优先队列**（`PriorityQueue`）来存储任务。每个任务需要携带一个优先级信息，线程池会根据任务的优先级从队列中取出任务进行执行。

主要步骤如下：
- 定义一个任务类，任务类应该包含优先级信息。
- 使用 `PriorityBlockingQueue`（一个线程安全的优先队列）来存储这些任务，`PriorityBlockingQueue` 会根据优先级自动排序。
- 实现一个线程池，它从 `PriorityBlockingQueue` 中取出任务并执行。

### 2. 关键组件设计

#### 2.1 任务类（带优先级的任务）
每个任务需要一个优先级字段，可以通过实现 `Comparable` 接口或者使用 `Comparator` 来根据优先级进行排序。

```java
import java.util.concurrent.Callable;

public class PriorityTask<T> implements Callable<T>, Comparable<PriorityTask<T>> {
    private final int priority;
    private final Callable<T> task;

    public PriorityTask(int priority, Callable<T> task) {
        this.priority = priority;
        this.task = task;
    }

    public int getPriority() {
        return priority;
    }

    @Override
    public T call() throws Exception {
        return task.call();
    }

    @Override
    public int compareTo(PriorityTask<T> other) {
        // 返回负数表示当前任务优先级较高，正数表示当前任务优先级较低，0表示相同
        return Integer.compare(other.priority, this.priority);
    }
}
```

#### 2.2 优先级队列
使用 `PriorityBlockingQueue`，它是线程安全的队列，能够根据任务的优先级进行排序。

```java
import java.util.concurrent.PriorityBlockingQueue;

public class PriorityTaskQueue<T> {
    private final PriorityBlockingQueue<PriorityTask<T>> queue = new PriorityBlockingQueue<>();

    public void submit(PriorityTask<T> task) {
        queue.offer(task);
    }

    public PriorityTask<T> take() throws InterruptedException {
        return queue.take();
    }
}
```

<img src="Java_并发/image-20250310212538929.png" alt="image-20250310212538929" style="zoom:50%;" />





#### 2.3 线程池

线程池可以继承 `ThreadPoolExecutor`，并将 `PriorityBlockingQueue` 用作任务队列。我们还可以根据实际需要调整线程池的配置。

```java
import java.util.concurrent.*;

public class PriorityThreadPoolExecutor<T> {
    private final ThreadPoolExecutor executor;
    private final PriorityTaskQueue<T> taskQueue;

    public PriorityThreadPoolExecutor(int corePoolSize, int maximumPoolSize, long keepAliveTime, TimeUnit unit) {
        taskQueue = new PriorityTaskQueue<>();
        executor = new ThreadPoolExecutor(corePoolSize, maximumPoolSize, keepAliveTime, unit, new LinkedBlockingQueue<>());
    }

    public void submit(PriorityTask<T> task) {
        taskQueue.submit(task);
        executor.execute(this::executeTask);
    }

    private void executeTask() {
        try {
            PriorityTask<T> task = taskQueue.take();
            task.call();  // 执行任务
        } catch (InterruptedException | Exception e) {
            e.printStackTrace();
        }
    }

    public void shutdown() {
        executor.shutdown();
    }
}
```

### 3. 使用示例

以下是如何使用我们设计的带优先级的线程池的示例：

```java
import java.util.concurrent.*;

public class PriorityThreadPoolExample {
    public static void main(String[] args) {
        PriorityThreadPoolExecutor<String> priorityThreadPool = new PriorityThreadPoolExecutor<>(
                2,  // 核心线程数
                4,  // 最大线程数
                60, TimeUnit.SECONDS  // 保持活动时间
        );

        // 提交不同优先级的任务
        priorityThreadPool.submit(new PriorityTask<>(5, () -> {
            System.out.println("执行任务 5 - 中等优先级");
            return "任务5";
        }));

        priorityThreadPool.submit(new PriorityTask<>(10, () -> {
            System.out.println("执行任务 10 - 高优先级");
            return "任务10";
        }));

        priorityThreadPool.submit(new PriorityTask<>(1, () -> {
            System.out.println("执行任务 1 - 低优先级");
            return "任务1";
        }));

        // 关闭线程池
        priorityThreadPool.shutdown();
    }
}
```

### 4. 代码分析

- **`PriorityTask`** 类实现了 `Comparable` 接口，这样可以根据任务的优先级排序。我们选择大优先级的任务先执行，因此我们使用 `Integer.compare(other.priority, this.priority)` 来比较优先级。
  
- **`PriorityTaskQueue`** 类封装了一个 `PriorityBlockingQueue`，通过 `submit()` 方法添加任务，通过 `take()` 方法取出最高优先级的任务。

- **`PriorityThreadPoolExecutor`** 类使用 `ThreadPoolExecutor` 来管理线程池，使用一个 **`PriorityTaskQueue`** 来存储任务，并将任务从队列中取出并执行。

### 5. 线程池工作原理

- 任务提交到线程池时，按照任务的优先级顺序进行排序。
- `PriorityBlockingQueue` 会将优先级较高的任务排在队列前面。
- 当线程池的线程空闲时，它会从队列中取出最高优先级的任务来执行。

### 6. 注意事项

1. **任务优先级设计**：任务的优先级可以用整数值来表示，值越大，优先级越高。你可以根据实际需求调整优先级的范围和比较方式。

2. **线程池管理**：线程池仍然需要设置合理的线程数，避免线程池过大导致资源浪费，过小则无法高效处理任务。

3. **任务队列阻塞**：如果任务队列填满时，可以考虑使用其他的阻塞策略，如抛出 `RejectedExecutionException` 或者使用一个较大的队列。

4. **任务执行异常**：在设计任务时，要处理好任务执行中的异常，避免影响整个线程池的运行。

---

### 7. 总结

设计一个根据任务优先级来执行的线程池，可以通过结合 **优先队列**（`PriorityBlockingQueue`）和线程池的管理机制，确保优先级高的任务优先执行。这种线程池特别适用于需要任务优先级调度的场景，如分布式系统中的请求调度、实时数据处理等。





## [`Runnable` vs `Callable`](https://javaguide.cn/java/concurrent/java-thread-pool-summary.html#runnable-vs-callable)

<img src="Java_并发/image-20250311111125140.png" alt="image-20250311111125140" style="zoom:50%;" />

## [`execute()` vs `submit()`](https://javaguide.cn/java/concurrent/java-thread-pool-summary.html#execute-vs-submit)

<img src="Java_并发/image-20250311110938755.png" alt="image-20250311110938755" style="zoom:50%;" />





## [`shutdown()`VS`shutdownNow()`](https://javaguide.cn/java/concurrent/java-thread-pool-summary.html#shutdown-vsshutdownnow)

## [`isTerminated()` VS `isShutdown()`](https://javaguide.cn/java/concurrent/java-thread-pool-summary.html#isterminated-vs-isshutdown)



# Future类

## Future类

<img src="Java_并发/image-20250310213014450.png" alt="image-20250310213014450" style="zoom:50%;" />

<img src="Java_并发/image-20250310213051241.png" alt="image-20250310213051241" style="zoom:50%;" />



### 1. `Future` 类概述

在 Java 中，`Future` 接口代表了异步计算的结果。它允许你在将来的某个时间点获取计算结果，并提供了一些方法来查询计算是否完成，或者取消计算。

#### 1.1 `Future` 接口
`Future` 是一个接口，定义了以下几个关键方法：

- **`get()`**: 获取计算结果，如果计算未完成，则阻塞当前线程，直到结果可用。
  ```java
  T get() throws InterruptedException, ExecutionException;
  ```
  
- **`get(long timeout, TimeUnit unit)`**: 获取计算结果，最多等待指定的时间，如果超时，抛出 `TimeoutException`。
  ```java
  T get(long timeout, TimeUnit unit) throws InterruptedException, ExecutionException, TimeoutException;
  ```
  
- **`cancel(boolean mayInterruptIfRunning)`**: 尝试取消计算。`mayInterruptIfRunning` 参数表示如果任务正在执行时是否允许中断。
  ```java
  boolean cancel(boolean mayInterruptIfRunning);
  ```

- **`isCancelled()`**: 检查任务是否被取消。
  ```java
  boolean isCancelled();
  ```

- **`isDone()`**: 检查任务是否已完成（无论是正常完成，还是由于异常或取消完成）。
  ```java
  boolean isDone();
  ```

### 2. `Future` 的实现

在 Java 中，`Future` 接口的常见实现有以下几种：

- **`FutureTask`**: 它是 `Future` 接口的一个具体实现，允许你在单独的线程中执行任务并通过 `get()` 方法获取结果。`FutureTask` 也可以作为一个 `Runnable` 任务传递给线程池。
  
  ```java
  FutureTask<Integer> futureTask = new FutureTask<>(() -> {
      Thread.sleep(2000); // 模拟耗时操作
      return 123;
  });
  new Thread(futureTask).start();
  System.out.println(futureTask.get());  // 阻塞直到结果可用
  ```

- **`ExecutorService.submit()`**: `ExecutorService.submit()` 方法返回的对象通常是 `Future` 类型，用于表示提交给线程池的异步任务。

  ```java
  ExecutorService executorService = Executors.newFixedThreadPool(2);
  Future<Integer> future = executorService.submit(() -> {
      Thread.sleep(1000); // 模拟耗时操作
      return 42;
  });
  System.out.println(future.get());  // 阻塞直到结果可用
  executorService.shutdown();
  ```

### 3. `CompletableFuture` 类

`CompletableFuture` 是 Java 8 引入的 `Future` 接口的一个增强版本，提供了更多的功能来支持异步编程和流式操作。它不仅实现了 `Future` 接口，而且提供了异步任务链式执行的能力，支持事件驱动的异步编程模型。

<img src="Java_并发/completablefuture-class-diagram.jpg" alt="img"  />

#### 3.1 `CompletableFuture` 的特点

- **异步计算**：`CompletableFuture` 支持异步计算，允许任务在后台线程中执行，执行过程中不阻塞当前线程。
- **任务链式执行**：支持在任务完成后链式调用下一个操作。
- **支持回调**：允许在任务完成时设置回调，处理结果或异常。
- **组合多个异步任务**：可以将多个异步任务组合在一起，在一个任务完成时自动触发下一个任务。
- **异常处理**：提供了优雅的异常处理机制，能够在任务出错时自动处理。

#### 3.2 `CompletableFuture` 主要方法

- **`supplyAsync()`**：创建一个异步任务并返回一个 `CompletableFuture`，通常与 `Supplier` 一起使用。
  
  ```java
  CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> {
      return 10 * 2;
  });
  System.out.println(future.get());  // 阻塞直到结果可用
  ```

- **`runAsync()`**：创建一个异步任务，该任务没有返回值，通常与 `Runnable` 一起使用。
  
  ```java
  CompletableFuture<Void> future = CompletableFuture.runAsync(() -> {
      System.out.println("Running in another thread");
  });
  ```

- **`thenApply()`**：该方法在当前 `CompletableFuture` 完成后执行一个操作，并返回一个新的 `CompletableFuture`，操作结果是一个转换后的值。
  
  ```java
  CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> 10);
  CompletableFuture<Integer> result = future.thenApply(x -> x * 2);
  System.out.println(result.get());  // 输出 20
  ```

- **`thenAccept()`**：该方法在当前 `CompletableFuture` 完成后执行一个操作，不返回任何结果。
  
  ```java
  CompletableFuture<Void> future = CompletableFuture.supplyAsync(() -> 10);
  future.thenAccept(x -> System.out.println(x * 2));  // 输出 20
  ```

- **`thenCompose()`**：类似于 `thenApply()`，但它允许你执行另一个异步操作。`thenCompose()` 适用于需要执行连续的异步操作的场景。
  
  ```java
  CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> 10);
  CompletableFuture<Integer> result = future.thenCompose(x -> CompletableFuture.supplyAsync(() -> x * 2));
  System.out.println(result.get());  // 输出 20
  ```

- **`thenCombine()`**：在两个 `CompletableFuture` 完成后合并它们的结果，并进行后续操作。
  
  ```java
  CompletableFuture<Integer> future1 = CompletableFuture.supplyAsync(() -> 10);
  CompletableFuture<Integer> future2 = CompletableFuture.supplyAsync(() -> 20);
  CompletableFuture<Integer> result = future1.thenCombine(future2, (x, y) -> x + y);
  System.out.println(result.get());  // 输出 30
  ```

- **`exceptionally()`**：用于处理异常，如果 `CompletableFuture` 计算过程中发生了异常，可以在此方法中进行处理。
  
  ```java
  CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> {
      if (true) throw new RuntimeException("Error");
      return 10;
  });
  future.exceptionally(ex -> {
      System.out.println(ex.getMessage());  // 输出 Error
      return 0;
  }).thenAccept(System.out::println);
  ```

- **`allOf()`**：等待多个 `CompletableFuture` 完成后再执行后续操作。
  
  ```java
  CompletableFuture<Integer> future1 = CompletableFuture.supplyAsync(() -> 10);
  CompletableFuture<Integer> future2 = CompletableFuture.supplyAsync(() -> 20);
  CompletableFuture<Void> allOf = CompletableFuture.allOf(future1, future2);
  allOf.thenRun(() -> System.out.println("All tasks completed"));
  ```

- **`anyOf()`**：当任意一个 `CompletableFuture` 完成时执行后续操作。
  
  ```java
  CompletableFuture<Integer> future1 = CompletableFuture.supplyAsync(() -> 10);
  CompletableFuture<Integer> future2 = CompletableFuture.supplyAsync(() -> 20);
  CompletableFuture<Object> anyOf = CompletableFuture.anyOf(future1, future2);
  anyOf.thenAccept(result -> System.out.println("First completed: " + result));
  ```

#### 3.3 `CompletableFuture` 使用示例

```java
import java.util.concurrent.*;

public class CompletableFutureExample {
    public static void main(String[] args) throws InterruptedException, ExecutionException {
        // 创建异步任务
        CompletableFuture<Integer> future = CompletableFuture.supplyAsync(() -> {
            try {
                Thread.sleep(1000); // 模拟耗时操作
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            return 10;
        });

        // 继续处理结果
        CompletableFuture<Integer> result = future.thenApply(x -> x * 2);

        // 获取结果
        System.out.println(result.get());  // 输出 20
    }
}
```

### 4. `CompletableFuture` 与 `Future` 的区别

| 特性           | `Future`                                | `CompletableFuture`                       |
| -------------- | --------------------------------------- | ----------------------------------------- |
| 支持异步任务链 | 不支持链式调用                          | 支持链式调用，可以链式执行多个操作        |
| 异常处理       | 只提供 `get()` 方法，且异常需要手动处理 | 提供了 `exceptionally()` 等方法处理异常   |
| 完成后的操作   | `get()` 会阻塞等待结果                  | 支持 `thenApply()`, `thenAccept()` 等方法 |
| 支持多任务组合 | 不支持                                  | 支持 `allOf()`, `anyOf()` 等方法组合任务  |

### 5. 总结

- **`Future`** 接口提供了基础的异步任务控制，适用于简单的异步操作。
- **`CompletableFuture`** 是 `Future` 的增强版，支持更多的异步编程模式，如链式调用、异常处理、任务



## [⭐️一个任务需要依赖另外两个任务执行完之后再执行，怎么设计？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️一个任务需要依赖另外两个任务执行完之后再执行-怎么设计)

<img src="Java_并发/image-20250310213307431.png" alt="image-20250310213307431" style="zoom:50%;" />

## [⭐️使用 CompletableFuture，有一个任务失败，如何处理异常？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️使用-completablefuture-有一个任务失败-如何处理异常)

<img src="Java_并发/image-20250310213407619.png" alt="image-20250310213407619" style="zoom:50%;" />

## [⭐️在使用 CompletableFuture 的时候为什么要自定义线程池？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️在使用-completablefuture-的时候为什么要自定义线程池)

<img src="Java_并发/image-20250310213420809.png" alt="image-20250310213420809" style="zoom:50%;" />



# CompletableFuture

### ✅ 全面详解：Java `CompletableFuture`

------

### 一、`CompletableFuture` 是什么？

`CompletableFuture` 是 Java 8 引入的类，位于 `java.util.concurrent` 包中，是对传统 `Future` 的升级。它用于处理**异步编程（asynchronous programming）**，支持：

- 非阻塞回调（callback）
- 多任务组合（chaining, combining）
- 异常处理
- 手动完成或取消任务

`CompletableFuture` 实现了两个接口：

- `Future<T>` —— 支持结果获取、取消等基本功能
- `CompletionStage<T>` —— 提供了异步阶段处理方法（如 `thenApply`, `thenCombine`, `handle`）

------

### 🔧 二、基本使用方式

#### 1️⃣ 创建异步任务

```java
CompletableFuture<String> cf = CompletableFuture.supplyAsync(() -> {
    return "Hello";
});
```

使用 `supplyAsync()` 异步执行带返回值的任务。类似地：

- `runAsync()`：执行 `Runnable` 无返回值任务
- `supplyAsync()`：执行 `Supplier<T>`，有返回值

------

### 📌 三、常用 API 方法详解

#### ✅ 1. 任务完成后处理结果（单任务）

| 方法                   | 说明                               |
| ---------------------- | ---------------------------------- |
| `thenApply(fn)`        | 转换返回值（有返回值）             |
| `thenAccept(consumer)` | 消费返回值（无返回值）             |
| `thenRun(action)`      | 完成后执行下一步动作（不关心结果） |

```java
cf.thenApply(s -> s + " World")        // 返回新的结果
  .thenAccept(System.out::println);    // 打印结果
```

------

#### ✅ 2. 两个任务组合执行

| 方法               | 用途                         |
| ------------------ | ---------------------------- |
| `thenCombine()`    | 等两个都完成后合并结果       |
| `thenAcceptBoth()` | 两个都完成后消费它们的结果   |
| `runAfterBoth()`   | 两个都完成后执行动作，无参数 |

```java
CompletableFuture<String> t1 = CompletableFuture.supplyAsync(() -> "A");
CompletableFuture<String> t2 = CompletableFuture.supplyAsync(() -> "B");

t1.thenCombine(t2, (a, b) -> a + b)
  .thenAccept(System.out::println);  // 输出 AB
```

------

#### ✅ 3. 多个任务并行等待（集合）

| 方法      | 用途                 |
| --------- | -------------------- |
| `allOf()` | 等所有任务完成       |
| `anyOf()` | 任何一个完成即可继续 |

```java
CompletableFuture<String> t1 = CompletableFuture.supplyAsync(() -> "A");
CompletableFuture<String> t2 = CompletableFuture.supplyAsync(() -> "B");

CompletableFuture<Void> all = CompletableFuture.allOf(t1, t2);
all.thenRun(() -> System.out.println("全部完成"));
```

------

#### ✅ 4. 异常处理

| 方法              | 用途                       |
| ----------------- | -------------------------- |
| `exceptionally()` | 出现异常时返回默认值       |
| `handle()`        | 处理结果或异常（统一处理） |
| `whenComplete()`  | 打印错误日志，但不修改结果 |

```java
CompletableFuture<String> errorTask = CompletableFuture.supplyAsync(() -> {
    if (true) throw new RuntimeException("出错了");
    return "OK";
});

errorTask.exceptionally(ex -> {
    System.out.println("异常发生：" + ex.getMessage());
    return "默认值";
});
```

------

### 🟨 四、线程池控制（自定义线程池）

默认使用 **ForkJoinPool.commonPool()**，可传入自定义线程池：

```java
ExecutorService executor = Executors.newFixedThreadPool(4);
CompletableFuture<String> cf = CompletableFuture.supplyAsync(() -> "Hi", executor);
```

------

### ✅ 五、实战示例：模拟多个任务并发 + 异常处理 + 合并结果

```java
public class FullDemo {
    public static void main(String[] args) throws Exception {
        CompletableFuture<String> t1 = CompletableFuture.supplyAsync(() -> {
            sleep(1000);
            return "用户信息";
        });

        CompletableFuture<String> t2 = CompletableFuture.supplyAsync(() -> {
            sleep(800);
            return "订单信息";
        });

        CompletableFuture<String> t3 = CompletableFuture.supplyAsync(() -> {
            throw new RuntimeException("模拟失败");
        }).exceptionally(ex -> "降级信息");

        CompletableFuture<Void> all = CompletableFuture.allOf(t1, t2, t3);

        all.thenRun(() -> {
            try {
                System.out.println("全部完成：");
                System.out.println("结果1：" + t1.get());
                System.out.println("结果2：" + t2.get());
                System.out.println("结果3：" + t3.get());
            } catch (Exception e) {
                e.printStackTrace();
            }
        });

        Thread.sleep(2000); // 防止主线程提前退出
    }

    static void sleep(long ms) {
        try { Thread.sleep(ms); } catch (InterruptedException e) {}
    }
}
```

------

### ✅ 六、总结对比（与传统 Future）

| 特性         | `Future`     | `CompletableFuture` |
| ------------ | ------------ | ------------------- |
| 异步执行     | ✅            | ✅                   |
| 阻塞获取     | ✅（`get()`） | ✅（`get()`）        |
| 回调处理     | ❌            | ✅（`thenXXX()`）    |
| 多任务组合   | ❌            | ✅                   |
| 异常处理     | ❌            | ✅                   |
| 自定义线程池 | ✅            | ✅                   |
| 推荐场景     | 简单任务     | 高级异步/响应式开发 |

------

需要我再演示一个 `CompletableFuture` 串行依赖执行的链式调用吗？例如：查询用户 → 查询订单 → 查询物流。





# 🌟AQS



## 简单介绍

### 什么是 AQS（AbstractQueuedSynchronizer）？

AQS（AbstractQueuedSynchronizer）是 Java 提供的一个用于构建同步工具的框架。它是一个抽象类，提供了一种模板方法，用于构建具有队列管理功能的同步工具。AQS 主要用于实现各种同步器，比如 **锁**（如 ReentrantLock）和 **信号量**（Semaphore）等。

### AQS 的核心概念

1. **队列管理**：AQS 内部维护一个 **FIFO 队列**（先进先出队列），用于管理那些被阻塞等待资源的线程。线程在等待时会被加入到队列中，队列中的线程会按照先后顺序被唤醒。

2. **共享资源的状态**：AQS 会管理一个整型变量（通常叫做 **state**），用来表示同步资源的状态。例如，`state` 可能表示锁是否已经被占用、信号量的可用数量等等。

3. **同步状态的获取和释放**：通过 AQS 提供的接口，线程可以请求占用资源（例如加锁），或者释放资源（例如释放锁）。

### AQS 的主要方法

- `acquire(int arg)`：使线程获取同步状态。如果当前状态不可用，线程会被加入到队列中，直到它能够获取到同步状态。
- `release(int arg)`：释放同步状态，唤醒队列中的其他线程，使得它们可以尝试获取同步状态。
- `tryAcquire(int arg)`：尝试获取同步状态，通常用于非阻塞的同步操作。
- `tryRelease(int arg)`：尝试释放同步状态。

### 为什么需要 AQS？

AQS 为我们提供了一个框架，让我们不需要从头开始实现复杂的同步机制。它通过 **队列** 和 **状态管理** 来简化了多线程同步的实现，让我们可以更容易地构建各种同步工具。

### 例子

- **ReentrantLock**：AQS 被 `ReentrantLock` 用来管理锁的获取与释放，保证锁的互斥性。
- **Semaphore**：AQS 也可以用来实现信号量，用于控制多个线程对共享资源的访问。

### 总结

AQS 提供了一个高效的队列管理机制，帮助开发者实现同步工具，如锁、信号量等。通过它，线程可以通过队列等待资源，避免了直接的资源竞争。



## CAS 和 AQS 有什么关系？

<img src="Java_并发/image-20250326211849496.png" alt="image-20250326211849496" style="zoom:50%;" />





## AbstractQueuedSynchronizer 抽象队列同步器

<img src="Java_并发/image-20250310213548543.png" alt="image-20250310213548543" style="zoom:50%;" />

### 1. AQS（AbstractQueuedSynchronizer）概述

`AQS`（AbstractQueuedSynchronizer）是 Java 中一个非常重要的并发工具类，属于 `java.util.concurrent` 包，作为同步器框架的核心组件，广泛应用于实现各种锁和同步机制，例如 `ReentrantLock`、`CountDownLatch`、`Semaphore`、`ReentrantReadWriteLock` 等。

`AQS` 是一个抽象类，它提供了同步器的基础功能，开发者可以通过继承它来实现自定义的同步器，或者使用它来管理共享资源的竞争访问。

### 2. AQS 设计原理

`AQS` 采用了基于 **FIFO（先进先出）队列** 的设计方式，维护了一个内部的 **等待队列**，线程在尝试获取锁时，如果锁不可用，会被挂起并进入这个队列，直到锁被释放。每个线程通过一个 `Node` 对象表示，队列中的线程会按照顺序等待获取锁，避免了线程的饥饿问题。

#### 2.1 状态管理

`AQS` 通过一个 **共享变量（state）** 来控制同步状态。该状态通常用于表示锁的占用情况，状态值的变化由继承 `AQS` 的子类来实现。状态的管理与同步器的实现密切相关，例如：

- **独占锁**（如 `ReentrantLock`）通常是基于单一的锁状态，表示锁的持有者。
- **共享锁**（如 `Semaphore`）会允许多个线程同时访问共享资源，它使用一个整数值来表示剩余的许可数量。

AQS 将状态通过 `getState()` 和 `setState()` 方法进行获取和设置。

#### 2.2 等待队列（等待线程）

AQS 内部通过 `AbstractQueuedSynchronizer.Node` 来表示一个线程节点。每当线程获取锁失败时，AQS 会将该线程封装成一个 `Node` 对象，并将其放入等待队列。

队列中的线程按照 FIFO 顺序排列，当锁被释放时，AQS 会按照队列顺序唤醒一个或者多个线程，使其继续执行。

### 3. AQS 核心方法

AQS 提供了许多方法来帮助开发者管理同步器，主要有以下几个核心方法：

#### 3.1 `acquire(int arg)` 和 `release(int arg)`

- **`acquire(int arg)`**: 获取锁的方法，尝试获取同步器的许可。如果锁已经被其他线程占用，当前线程就会进入等待队列，直到锁可用。
  
  ```java
  public final void acquire(int arg) {
      if (!tryAcquire(arg) && acquireQueued(addWaiter(Node.EXCLUSIVE), arg))
          selfInterrupt();
  }
  ```

- **`release(int arg)`**: 释放锁的方法，当当前线程释放锁时，它会唤醒队列中的其他线程，使其有机会获取锁。
  
  ```java
  public final boolean release(int arg) {
      if (tryRelease(arg)) {
          Node h = head;
          if (h != null && h.waitStatus != 0)
              unparkSuccessor(h);
          return true;
      }
      return false;
  }
  ```

#### 3.2 `tryAcquire(int arg)` 和 `tryRelease(int arg)`

- **`tryAcquire(int arg)`**: 子类可以重写该方法来尝试获取锁。如果当前同步器的状态满足获取锁的条件，则返回 `true`，否则返回 `false`。

- **`tryRelease(int arg)`**: 子类可以重写该方法来尝试释放锁，更新同步器的状态。

这两个方法是由子类实现的，它们是获取锁和释放锁的核心方法，决定了锁的获取与释放策略。

#### 3.3 `acquireQueued(Node node, int arg)` 和 `addWaiter(Node mode)`

- **`acquireQueued(Node node, int arg)`**: 该方法会将当前线程加入队列并挂起，直到线程可以获取锁。

- **`addWaiter(Node mode)`**: 创建一个新的节点并将其加入等待队列。节点的类型由 `Node.EXCLUSIVE`（独占模式）和 `Node.SHARED`（共享模式）来决定。

#### 3.4 `unparkSuccessor(Node node)`

当当前线程释放锁时，会唤醒等待队列中的下一个线程。`unparkSuccessor()` 方法用于唤醒队列中的下一个线程。

### 4. AQS 相关的同步器

`AQS` 通过实现不同的同步器来控制资源访问。以下是一些常见的同步器，它们都是基于 AQS 实现的。

#### 4.1 `ReentrantLock`

`ReentrantLock` 是一种基于 AQS 实现的独占锁，它允许线程多次获取锁。每次获取锁时都会记录持有锁的线程，当锁被释放时，其他线程才能获取锁。

```java
public class ReentrantLockExample {
    private final ReentrantLock lock = new ReentrantLock();

    public void doSomething() {
        lock.lock();  // 获取锁
        try {
            // 临界区代码
        } finally {
            lock.unlock();  // 释放锁
        }
    }
}
```

#### 4.2 `CountDownLatch`

`CountDownLatch` 是一种基于 AQS 的计数器同步器，它允许一个或多个线程等待，直到计数器达到 0。计数器每次通过 `countDown()` 方法递减，直到为 0 时，所有等待的线程才会被唤醒。

```java
CountDownLatch latch = new CountDownLatch(3);
ExecutorService executor = Executors.newFixedThreadPool(3);
for (int i = 0; i < 3; i++) {
    executor.submit(() -> {
        // 做一些工作
        latch.countDown();  // 计数器减一
    });
}
latch.await();  // 阻塞等待计数器为零
```

#### 4.3 `Semaphore`

`Semaphore` 是一种基于 AQS 的共享锁，它控制着对共享资源的访问，允许多个线程同时访问，但有一个最大访问限制。当可用许可证数为 0 时，线程会被阻塞直到有许可证释放。

```java
Semaphore semaphore = new Semaphore(3);  // 最大3个线程可以并发访问
semaphore.acquire();  // 获取一个许可证
try {
    // 访问共享资源
} finally {
    semaphore.release();  // 释放许可证
}
```

#### 4.4 `ReentrantReadWriteLock`

`ReentrantReadWriteLock` 是基于 AQS 实现的读写锁，允许多个线程同时读共享资源，但只有一个线程能写资源。它通过两个锁（一个是读锁，另一个是写锁）来实现：

- **读锁**：多个线程可以同时持有读锁，允许并发读取。
- **写锁**：只有一个线程可以持有写锁，且获取写锁时必须等待所有读锁释放。

```java
ReentrantReadWriteLock lock = new ReentrantReadWriteLock();
ReentrantReadWriteLock.ReadLock readLock = lock.readLock();
ReentrantReadWriteLock.WriteLock writeLock = lock.writeLock();

readLock.lock();  // 获取读锁
try {
    // 执行读取操作
} finally {
    readLock.unlock();  // 释放读锁
}

writeLock.lock();  // 获取写锁
try {
    // 执行写入操作
} finally {
    writeLock.unlock();  // 释放写锁
}
```

### 5. AQS 关键概念总结

- **状态管理**：通过 `getState()` 和 `setState()` 管理同步器的状态，状态通常代表锁的占用情况。
- **队列管理**：AQS 使用 FIFO 队列来管理等待线程，确保线程按照请求的顺序获取资源。
- **同步器扩展**：AQS 提供了通用的框架，开发者可以继承 AQS 来实现不同的同步器。
- **线程唤醒与挂起**：AQS 提供了节点管理和线程挂起/唤醒机制，通过 `addWaiter()` 和 `unparkSuccessor()` 等方法来控制线程的调度。

### 6. 总结

`AQS` 是一个高度抽象的同步工具类，它为开发者提供了统一的线程同步管理框架，能够高效地管理线程的竞争与资源的访问。通过实现或继承 `AQS`，开发者可以轻松地实现复杂的并发控制机制。







## [⭐️AQS 的原理是什么？](https://javaguide.cn/java/concurrent/java-concurrent-questions-03.html#⭐️aqs-的原理是什么)

### AQS 的原理

`AQS`（AbstractQueuedSynchronizer）是 Java 并发编程中一个核心的同步工具类，它提供了一个用于构建同步器的框架。其基本原理是通过 **FIFO 队列** 来管理线程的执行顺序，结合 **状态变量** 控制同步器的状态，允许多个线程竞争资源并实现互斥或共享访问。

AQS 的原理可以通过以下几个方面进行详细解释：

### 1. 状态管理

AQS 的核心之一是 **状态变量**（`state`），它用于表示同步器的状态，通常用来表示锁的状态或者许可的数量。

- 在 **独占模式** 下（例如 `ReentrantLock`），`state` 通常表示锁是否被占用，或者当前线程是否持有锁。
- 在 **共享模式** 下（例如 `Semaphore` 或 `CountDownLatch`），`state` 通常表示剩余的许可数量或计数器的值。

AQS 提供了 `getState()` 和 `setState()` 方法来获取和更新状态。

例如：

- `state == 0` 表示锁未被占用，或计数器的初始值。
- `state > 0` 表示锁已被占用，或者许可的数量。

<img src="Java_并发/image-20250310213951794.png" alt="image-20250310213951794" style="zoom:50%;" />

### 2. 等待队列

![img](Java_并发/CLH.png)

AQS 通过一个 **等待队列** 来管理线程的竞争。当线程请求同步资源失败时，它会被挂起，并加入一个等待队列（该队列是一个双向链表，维护着等待的线程顺序）。这些等待线程的状态会被保存在 `Node` 对象中。

- 每个线程通过 `Node` 节点表示，`Node` 包含线程的信息以及该线程的状态。
- `Node` 节点有两种主要的模式：**独占模式** (`Node.EXCLUSIVE`) 和 **共享模式** (`Node.SHARED`)。

如果线程获取锁失败，它就会进入队列，等待前一个线程释放锁，按照 FIFO 顺序来保证线程的公平性。

<img src="Java_并发/image-20250310213904110.png" alt="image-20250310213904110" style="zoom:50%;" />

### 3. 自旋与挂起

AQS 的线程获取锁的过程并非简单的等待，它使用了 **自旋** 和 **挂起** 机制。

- **自旋**：当线程发现同步资源不可用时，它会首先进行短暂的自旋，尝试获取资源。如果自旋成功，线程就能获得资源。这个过程通常适用于轻量级的竞争。
- **挂起**：如果线程在自旋后依然无法获取同步资源，AQS 会将线程挂起，并将其加入到等待队列。此时，线程会处于阻塞状态，直到同步资源变得可用。

通过这种机制，AQS 避免了频繁的上下文切换，从而提高了性能。

### 4. 节点（Node）的管理

在 AQS 中，等待队列中的每个线程由一个 `Node` 表示，`Node` 节点包含以下信息：

- **线程信息**：指向当前线程的引用。
- **等待状态**：线程的当前等待状态，`Node` 可以是 **独占模式**（`Node.EXCLUSIVE`）或者 **共享模式**（`Node.SHARED`）。
- **前驱节点和后继节点**：AQS 使用双向链表来管理节点之间的顺序，以保证线程按照 FIFO 顺序获取资源。
- **等待状态**：用于表示线程当前的状态，例如：`Node.SIGNAL`（表示当前线程处于阻塞状态，等待被唤醒）。

AQS 会通过 `addWaiter()` 方法将新的线程节点加入等待队列，并通过 `unparkSuccessor()` 唤醒队列中的下一个线程。

### 5. 唤醒与阻塞机制

AQS 使用以下方法来管理线程的唤醒与阻塞：

- **`addWaiter(Node mode)`**：将当前线程添加到等待队列中。每个线程都通过 `Node` 节点加入到队列中。
- **`acquireQueued(Node node, int arg)`**：当线程获取锁失败后，它会进入等待队列，直到能够成功获取锁或者资源。
- **`unparkSuccessor(Node node)`**：当当前线程释放锁或同步资源时，它会唤醒队列中的下一个线程，使其有机会继续执行。

这些方法帮助 AQS 实现了线程的阻塞与唤醒管理。

### 6. AQS 中的锁获取与释放

AQS 主要通过 `tryAcquire()` 和 `tryRelease()` 来实现锁的获取与释放。

- **`tryAcquire(int arg)`**：尝试获取锁的操作，返回值为 `true` 表示锁成功被当前线程获取，返回值为 `false` 表示获取失败。
- **`tryRelease(int arg)`**：尝试释放锁的操作，返回值为 `true` 表示锁已成功释放，返回值为 `false` 表示释放失败。

对于一些同步器（如 `ReentrantLock`），开发者需要自己重写 `tryAcquire` 和 `tryRelease` 方法来定义获取和释放锁的规则。

### 7. AQS 的实现过程

AQS 的实现过程大体上包括以下步骤：

1. **获取资源**：
   - 当前线程尝试获取同步器的资源（锁、许可证等）。
   - 如果资源可用，线程成功获取资源，并更新同步器的状态。
   - 如果资源不可用，线程进入等待队列并挂起。

2. **队列管理**：
   - 线程进入等待队列后，AQS 会按照 FIFO 顺序管理等待的线程。
   - 每个线程在队列中会等待前一个线程释放资源。

3. **唤醒线程**：
   - 当资源被释放时，AQS 会从队列中唤醒下一个线程，让它继续获取资源。
   - 唤醒的线程继续尝试获取同步资源。

4. **资源释放**：
   - 当线程使用完同步资源后，会释放资源，并可能唤醒等待的线程。

### 8. AQS 的优点

- **高效性**：AQS 的设计在竞争不激烈时通过自旋减少了线程上下文切换的开销。只有当自旋失败时，才会将线程挂起。
- **灵活性**：AQS 通过 `tryAcquire()` 和 `tryRelease()` 提供了灵活的方式，让开发者可以根据实际需要实现同步器的具体行为。
- **公平性**：AQS 采用 FIFO 队列管理线程，保证线程按照请求的顺序获取资源，从而避免了线程饥饿问题。

### 9. 总结

`AQS` 是 Java 中一个非常强大且灵活的同步工具类，它通过状态管理、队列管理和线程的自旋与挂起机制，高效地控制多个线程对共享资源的访问。理解 AQS 的工作原理可以帮助开发者更好地理解各种基于 AQS 实现的同步工具，例如 `ReentrantLock`、`CountDownLatch`、`Semaphore` 等。同时，AQS 的设计也为开发者提供了自定义同步器的能力，极大地增强了并发控制的灵活性。







## [-------------AQS常见同步工具类-------------](https://javaguide.cn/java/concurrent/aqs.html#常见同步工具类)

## Semaphore 的用途

`Semaphore` 是 Java 并发包（`java.util.concurrent`）中的一个重要同步工具类，用于限制对共享资源的访问。它通常用于实现 **资源池** 或 **限制并发数量** 的场景。

`Semaphore` 实现了 **计数信号量**，通过控制可用的许可（permit）数量，来管理同时访问某个资源的线程数量。每当线程获取一个许可时，计数器减少，当线程释放许可时，计数器增加。

`Semaphore` 常用于以下几种场景：

1. **限流**：
   - 用于控制并发访问的线程数目，避免系统过载。例如，限制最大并发的 API 请求数、数据库连接池的并发访问数等。
   
2. **资源池管理**：
   - 用于模拟对有限资源的访问控制，确保只有有限数量的线程能够同时访问某个共享资源。例如，限制同时访问数据库连接、磁盘资源等。

3. **任务调度**：
   - 适用于需要控制并发的任务调度场景，可以限制并发执行任务的最大线程数。

### Semaphore 的原理

`Semaphore` 的实现原理基于一个 **计数器**（`state`），该计数器的值表示当前可用的许可数量。每个线程请求资源时，需要先获取一个许可，如果没有足够的许可，线程将被阻塞，直到其他线程释放许可。

`Semaphore` 基本的工作流程可以分为以下几个步骤：

#### 1. 获取许可（Acquire）

当线程调用 `acquire()` 方法时，它会检查当前可用的许可数量：

- 如果 **有足够的许可**，则线程会从 `state` 中取出一个许可，并继续执行。
- 如果 **没有足够的许可**，则线程会被阻塞，直到有许可释放。

`acquire()` 方法的实现通常采用自旋和阻塞的方式来实现：

- 自旋：线程会首先检查许可是否可用，如果可用就直接获取，否则进入挂起状态等待。

#### 2. 释放许可（Release）

当线程完成对共享资源的访问后，会调用 `release()` 方法来释放一个许可，将许可计数器增加。

- **释放许可** 使得其他等待的线程有机会获取资源。如果有线程在等待队列中，它们会被唤醒，并有机会继续执行。

#### 3. 限制并发访问

`Semaphore` 的核心作用是通过许可的数量来限制并发访问。当线程需要访问某个资源时，它们必须首先获取许可。如果许可数量为零，线程将被阻塞，直到其他线程释放许可。

### Semaphore 的关键方法

1. **`acquire()`**：
   - 使当前线程获取一个许可。如果没有可用许可，线程将被阻塞，直到有许可可用。
   
2. **`acquire(int permits)`**：
   - 获取指定数量的许可，如果许可数量不足，线程将被阻塞，直到有足够的许可。

3. **`release()`**：
   - 释放一个许可，使得其他等待的线程有机会获取资源。
   
4. **`release(int permits)`**：
   - 释放指定数量的许可，使得其他线程可以获取资源。

5. **`availablePermits()`**：
   - 返回当前 `Semaphore` 中可用的许可数量。

6. **`drainPermits()`**：
   - 获取并移除所有可用的许可，返回获取的许可数量。

7. **`hasQueuedThreads()`**：
   - 判断当前是否有线程在等待获取许可。

### Semaphore 的工作示例

假设我们有一个 `Semaphore`，它的许可数量为 3，表示最多只有 3 个线程可以同时访问某个资源。

```java
import java.util.concurrent.Semaphore;

public class SemaphoreExample {
    private static final Semaphore semaphore = new Semaphore(3);  // 最多3个线程可以同时访问

    public static void main(String[] args) throws InterruptedException {
        for (int i = 0; i < 5; i++) {
            new Thread(new Task(i)).start();  // 启动5个线程
        }
    }

    static class Task implements Runnable {
        private final int id;

        public Task(int id) {
            this.id = id;
        }

        @Override
        public void run() {
            try {
                // 获取许可
                semaphore.acquire();
                System.out.println("Thread " + id + " has acquired the semaphore.");

                // 模拟访问共享资源
                Thread.sleep(2000);  // 访问共享资源

                // 释放许可
                System.out.println("Thread " + id + " is releasing the semaphore.");
                semaphore.release();
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
```

### Semaphore 的工作原理分析

- 在这个例子中，`Semaphore` 的许可数量为 3，表示最多有 3 个线程能够同时执行任务。
- 当线程调用 `acquire()` 时，如果当前的许可数量大于 0，线程将获取一个许可，执行任务。如果许可数量为 0，线程将被阻塞。
- 线程完成任务后，调用 `release()` 方法来释放许可，使得其他线程能够获取许可并继续执行。

### Semaphore 的应用场景

1. **限流**：
   - 比如在处理高并发请求时，可以使用 `Semaphore` 限制每秒内的最大请求数，从而避免系统过载。
   
2. **资源池**：
   - 比如，限制数据库连接池的最大连接数，通过 `Semaphore` 控制对数据库连接的访问。

3. **异步任务调度**：
   - 限制并发任务的最大数量。例如，在进行批量数据处理时，可以通过 `Semaphore` 控制并发任务数，避免过度并发导致系统崩溃。

### 与其他同步工具类的对比

- **与 `ReentrantLock` 对比**：
  - `ReentrantLock` 是一种独占锁，通常用于线程间的互斥，而 `Semaphore` 是基于许可的，允许多个线程并发访问资源。`ReentrantLock` 的功能更多，支持公平锁等高级特性。
  
- **与 `CountDownLatch` 对比**：
  - `CountDownLatch` 用于实现多线程同步，线程等待直到某个计数器倒计时为零；而 `Semaphore` 是通过控制许可数量来限制线程并发数，它没有像 `CountDownLatch` 那样的倒计时功能。

- **与 `CyclicBarrier` 对比**：
  - `CyclicBarrier` 用于将一组线程同步到某个公共屏障点，而 `Semaphore` 主要通过许可的数量来控制并发线程数。

### 总结

`Semaphore` 是一个基于计数的同步工具类，用于控制并发访问共享资源的线程数。它通过管理许可的数量来实现线程的阻塞与唤醒，确保多个线程按需访问有限的资源。`Semaphore` 常用于限流、资源池管理和任务调度等场景，是 Java 并发编程中非常实用的工具之一。











## CountDownLatch 是什么？

`CountDownLatch` 是 Java 并发包 (`java.util.concurrent`) 中提供的一个同步工具类，用于实现线程的等待机制。通过 `CountDownLatch`，多个线程可以在某个条件满足之前等待其他线程的完成。它通过一个计数器来控制线程的同步，计数器从一个指定的初始值开始递减，当计数器的值减为零时，所有等待的线程将被释放，继续执行。

### CountDownLatch 的用途

`CountDownLatch` 主要用于实现线程的等待机制，它使得一组线程能够等待直到另一些线程完成某些任务。常见的应用场景包括：

1. **等待多个线程完成**：
   - 使得多个线程执行任务之后，其他线程才能开始执行，常用于协调多个并发线程的执行顺序。

2. **线程协调**：
   - 多个线程可以通过 `CountDownLatch` 等待其它线程完成特定任务后再继续执行。

3. **实现并行任务**：
   - 比如需要进行多个独立任务并行处理，等所有任务都完成后才可以开始汇总结果的操作。

### CountDownLatch 的原理

`CountDownLatch` 的核心思想是通过计数器控制线程的执行顺序。这个计数器在构造 `CountDownLatch` 时被设置为一个指定的初始值。每次有一个线程完成任务后，计数器递减，直到计数器为零时，所有等待的线程才会被释放。

#### 1. 初始化

在创建 `CountDownLatch` 时，需要指定一个初始计数值（即希望等待的线程数量）。例如，如果你想让线程 A 等待线程 B 和 C 执行完某个任务，则可以将 `CountDownLatch` 的初始计数设置为 2。

```java
CountDownLatch latch = new CountDownLatch(2);
```

#### 2. 计数器递减

当线程完成任务后，调用 `countDown()` 方法让计数器递减。每当调用一次 `countDown()`，计数器就减 1。

```java
latch.countDown();
```

#### 3. 线程等待

当计数器值大于 0 时，线程可以调用 `await()` 方法进入等待状态。线程会在此阻塞，直到计数器值变为 0，此时等待的线程才会被唤醒。

```java
latch.await();
```

#### 4. 当计数器为 0 时

当所有线程调用 `countDown()` 方法并且计数器递减为 0 时，所有调用 `await()` 的线程将被唤醒，继续执行后续操作。

### CountDownLatch 的使用示例

假设我们有三个线程，我们希望主线程等待这三个线程都执行完后再执行后续操作。

```java
import java.util.concurrent.CountDownLatch;

public class CountDownLatchExample {
    public static void main(String[] args) throws InterruptedException {
        // 创建一个计数器为 3 的 CountDownLatch
        CountDownLatch latch = new CountDownLatch(3);
        
        // 启动 3 个子线程
        for (int i = 0; i < 3; i++) {
            new Thread(new Worker(i, latch)).start();
        }
        
        // 主线程等待，直到计数器为 0
        latch.await();
        System.out.println("Main thread proceeding after all workers are finished.");
    }
    
    static class Worker implements Runnable {
        private final int id;
        private final CountDownLatch latch;
        
        public Worker(int id, CountDownLatch latch) {
            this.id = id;
            this.latch = latch;
        }
        
        @Override
        public void run() {
            try {
                System.out.println("Worker " + id + " is working...");
                Thread.sleep(1000);  // 模拟工作任务
                latch.countDown();  // 每个子线程完成后递减计数器
                System.out.println("Worker " + id + " finished.");
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
    }
}
```

#### 解释

- **`CountDownLatch latch = new CountDownLatch(3);`**：创建一个计数器为 3 的 `CountDownLatch`，表示主线程需要等待 3 个子线程。
- **`latch.await();`**：主线程调用 `await()` 等待，直到计数器为 0 时，主线程才能继续执行。
- **`latch.countDown();`**：子线程完成任务后调用 `countDown()`，每次调用会使计数器递减。
- **`System.out.println("Main thread proceeding...");`**：当 3 个子线程的 `countDown()` 方法被调用，计数器减为 0，主线程被唤醒，继续执行后续代码。

### CountDownLatch 的应用场景

1. **等待多个线程完成任务**：
   - 比如在执行一个任务时，需要等待多个线程完成前置任务后再开始汇总数据或继续执行下一个任务。

2. **模拟并发测试**：
   - 在测试时，可以利用 `CountDownLatch` 来同步多个线程的开始时机，让多个线程并行启动。

3. **实现协调机制**：
   - 例如在分布式系统中，多个节点可能需要等待其他节点完成某些初始化操作后再开始工作，使用 `CountDownLatch` 可以确保这些节点在协调的时机同时开始工作。

4. **并行计算和汇总结果**：
   - 比如将任务分解为多个独立的部分，等到所有部分都执行完毕后，再统一进行汇总或其他处理。

### CountDownLatch 的特点

1. **一次性使用**：
   - `CountDownLatch` 的计数器只能递减，并且在计数器为零后无法重置。因此，`CountDownLatch` 一般是一次性的同步工具。如果需要重用计数器，可以考虑使用 `CyclicBarrier` 或其他机制。

2. **阻塞与唤醒机制**：
   - 在等待线程调用 `await()` 后，只有在计数器为零时，等待的线程才会被唤醒。

3. **线程安全**：
   - `CountDownLatch` 是线程安全的，可以在多线程环境下安全使用。

### 与其他同步工具类的对比

- **与 `Semaphore` 对比**：
   - `Semaphore` 是基于许可机制的同步工具，它允许线程在多个线程中共享资源，而 `CountDownLatch` 是通过计数器控制线程的顺序，只有计数器为零时，所有等待的线程才会被唤醒。
   
- **与 `CyclicBarrier` 对比**：
   - `CyclicBarrier` 是一个更复杂的工具，适用于需要多次重用的同步点，而 `CountDownLatch` 只能在计数器为零后唤醒线程，不能重置。

- **与 `Exchanger` 对比**：
   - `Exchanger` 用于在两个线程之间交换数据，适用于双向数据交换，而 `CountDownLatch` 是为了等待某些线程的完成，用于同步操作。

### 总结

`CountDownLatch` 是一个非常实用的并发工具类，适用于多线程的协调和同步任务。它通过计数器来确保某些线程在执行完特定任务后，其他线程才开始执行。常用于多个线程完成任务后，再启动后续操作或进行汇总。由于其计数器是一次性的，它通常用于单次同步场景。如果需要可重复使用的同步工具，可以考虑 `CyclicBarrier` 或其他同步机制。







## CyclicBarrier 是什么？

`CyclicBarrier` 是 Java 并发包 (`java.util.concurrent`) 中提供的一个同步工具类，它允许一组线程相互等待，直到所有线程都达到某个公共屏障点（即同步点）。与 `CountDownLatch` 类似，`CyclicBarrier` 也允许多个线程在一个共同的同步点等待，但它与 `CountDownLatch` 的主要区别在于，`CyclicBarrier` 可以重用，也就是说，屏障点被触发后，所有等待的线程可以继续执行，并且屏障可以重新使用。

### CyclicBarrier 的用途

`CyclicBarrier` 主要用于多线程同步场景，尤其是在以下几种情况中：

1. **多线程分阶段处理**：
   - 当多个线程需要在某个阶段完成后才可以进入下一个阶段。`CyclicBarrier` 允许这些线程在每个阶段结束时同步，确保所有线程在某个阶段完成后才能继续下一个阶段。

2. **并行计算**：
   - 在并行计算中，多个线程通常会执行一些独立的计算任务。`CyclicBarrier` 可以确保所有线程在某个计算阶段结束时同步，进行数据的汇总或者下一个阶段的处理。

3. **模拟并发**：
   - 在并发测试中，`CyclicBarrier` 可以用来协调线程的启动时机，确保多个线程在同一时刻开始执行。

### CyclicBarrier 的原理

`CyclicBarrier` 的原理是通过一个共享的计数器来控制线程同步。当调用 `await()` 方法时，线程会被阻塞，直到所有线程都调用了 `await()` 方法。每次有线程调用 `await()`，计数器递减。只有当计数器值为 0 时，所有线程才会被唤醒，并且屏障会被重置，等待下一次使用。

#### 1. 初始化

`CyclicBarrier` 在创建时需要指定一个计数值，这个计数值表示有多少个线程需要达到屏障点。比如，如果你有 5 个线程，那么可以创建一个计数值为 5 的 `CyclicBarrier`：

```java
CyclicBarrier barrier = new CyclicBarrier(5);
```

#### 2. 线程等待

线程调用 `await()` 方法时，它会被阻塞，直到所有其他线程也都调用了 `await()`。线程会等待其他线程到达屏障点。

```java
barrier.await();
```

#### 3. 屏障触发

当所有线程都到达屏障点后，`CyclicBarrier` 会触发一个事件，即使所有线程从 `await()` 中返回，并继续执行下一个阶段的操作。此时，计数器会被重置，准备进入下一轮同步。

#### 4. 可选的屏障动作

`CyclicBarrier` 还可以选择指定一个屏障动作，这个动作会在所有线程到达屏障后执行。这个屏障动作是一个由主线程或其他线程执行的操作，通常用于进行汇总或处理一些需要等待的工作。

```java
CyclicBarrier barrier = new CyclicBarrier(5, new Runnable() {
    @Override
    public void run() {
        System.out.println("All threads have reached the barrier!");
    }
});
```

### CyclicBarrier 的使用示例

假设我们有多个线程，它们需要在某个操作完成后一起执行另一个操作，以下是一个简单的使用示例：

```java
import java.util.concurrent.CyclicBarrier;

public class CyclicBarrierExample {
    public static void main(String[] args) throws InterruptedException {
        // 创建一个屏障，设置等待线程数量为 3
        CyclicBarrier barrier = new CyclicBarrier(3, new Runnable() {
            @Override
            public void run() {
                System.out.println("All threads have reached the barrier, proceeding with the next phase.");
            }
        });
        
        // 启动 3 个子线程
        for (int i = 0; i < 3; i++) {
            new Thread(new Worker(barrier)).start();
        }
    }
    
    static class Worker implements Runnable {
        private final CyclicBarrier barrier;
        
        public Worker(CyclicBarrier barrier) {
            this.barrier = barrier;
        }
        
        @Override
        public void run() {
            try {
                System.out.println(Thread.currentThread().getName() + " is working...");
                Thread.sleep(1000);  // 模拟工作任务
                barrier.await();  // 等待其他线程
                System.out.println(Thread.currentThread().getName() + " has passed the barrier.");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
```

#### 解释

- **`CyclicBarrier barrier = new CyclicBarrier(3, new Runnable() {...})`**：创建一个 `CyclicBarrier`，它等待 3 个线程到达屏障点。当所有线程到达时，屏障动作将被执行。
- **`barrier.await();`**：每个线程调用 `await()`，并在到达屏障点时被阻塞，直到所有线程都到达屏障点。
- **屏障动作**：当所有线程都调用 `await()` 后，指定的屏障动作将被执行，通知所有线程可以继续进行后续操作。

### CyclicBarrier 的应用场景

1. **多阶段任务**：
   - 在某些任务中，多个线程可以并行执行不同的任务，但在每个阶段结束时，所有线程需要同步，确保它们都完成后再开始下一阶段的任务。例如，在并行计算中，计算任务分为多个阶段，只有当前阶段的所有任务都完成后，才能进入下一个阶段。

2. **并行数据处理**：
   - 在并行处理时，多个线程可能会处理不同的数据块。`CyclicBarrier` 可以确保所有线程完成当前阶段的处理后，进行结果的合并或下一步操作。

3. **测试并发性能**：
   - 在并发性能测试中，通常希望多个线程在同一时刻开始执行某个操作。`CyclicBarrier` 可以确保所有线程在同一时刻开始，避免测试中线程启动的延迟或不一致性。

4. **协作式工作**：
   - 在一些需要协作的工作环境中，多个线程可能需要在同一时间开始执行某项任务，`CyclicBarrier` 提供了一种简单的同步方式，确保所有线程都到达同步点后一起开始执行。

### CyclicBarrier 的特点

1. **可重用性**：
   - `CyclicBarrier` 可以在一个任务完成后重用。每当屏障被触发后，计数器会被重置，允许下一轮线程同步。

2. **屏障动作**：
   - `CyclicBarrier` 可以选择性地执行一个屏障动作，当所有线程都到达屏障点后，可以进行某些额外的操作。

3. **线程安全**：
   - `CyclicBarrier` 是线程安全的，多个线程可以并发地调用 `await()` 方法，并且它会确保正确地同步这些线程。

4. **性能开销**：
   - 相比于 `CountDownLatch`，`CyclicBarrier` 的性能开销略大，因为它需要维护和管理一个计数器，特别是在每轮屏障结束后重新初始化。

### 与其他同步工具类的对比

- **与 `CountDownLatch` 对比**：
   - `CountDownLatch` 是一次性的，一旦计数器为零，不能重用。而 `CyclicBarrier` 可以重用，每次屏障被触发后，计数器会重置，线程可以继续等待下一次同步。
   
- **与 `Semaphore` 对比**：
   - `Semaphore` 用于控制对共享资源的访问，而 `CyclicBarrier` 是用来协调线程在多个阶段之间的同步，确保它们一起执行。

### 总结

`CyclicBarrier` 是一个非常强大的同步工具，适用于多个线程之间的协调和同步，特别是在涉及多个阶段的任务时。它通过屏障点确保所有线程在同一时刻开始工作，并且可以在多个轮次之间重用。它是多线程编程中不可或缺的工具，尤其适合并行计算、阶段性任务和测试等场景。











# java并发容器

<img src="Java_并发/image-20250311113421462.png" alt="image-20250311113421462" style="zoom:50%;" />



## [ConcurrentHashMap](https://javaguide.cn/java/concurrent/java-concurrent-collections.html#concurrenthashmap)

<img src="Java_并发/image-20250311113609463.png" alt="image-20250311113609463" style="zoom:50%;" />

https://javaguide.cn/java/collection/concurrent-hash-map-source-code.html

### ConcurrentHashMap 详解

`ConcurrentHashMap` 是 Java 并发包（`java.util.concurrent`）中的一个线程安全的哈希表，它在高并发环境下提供高效的读写操作，避免了 `HashTable` 低效的全表锁机制，也比 `Collections.synchronizedMap` 具有更高的并发性能。  

---

### 1. **ConcurrentHashMap 的基本概念**
`ConcurrentHashMap` 主要用于在多线程环境下存储键值对数据，并且提供了高效的并发读写能力。  

#### 1.1 **特性**
- **线程安全**：通过分段锁、CAS 操作等机制保证线程安全。  
- **高并发性能**：支持多个线程同时执行 `put`、`get` 操作，而不会相互阻塞。  
- **弱一致性**：并发访问时，`ConcurrentHashMap` **不保证实时一致性**，但保证最终一致性。  
- **不允许 `null` 键和值**：与 `HashMap` 不同，`ConcurrentHashMap` 不能存储 `null` 作为 key 或 value。  
- **高效迭代**：采用 **fail-safe 机制**，迭代时不会抛 `ConcurrentModificationException`，但可能读取到旧数据（弱一致性）。  

---

### 2. **ConcurrentHashMap 的实现原理**
`ConcurrentHashMap` 的底层数据结构与 `HashMap` 类似，都是**基于哈希表（数组 + 链表 + 红黑树）**实现的，但采用了不同的线程安全机制。

#### 2.1 **数据结构**
- **JDK 1.7** 版本：
  - 采用 **Segment + HashEntry** 的结构，`ConcurrentHashMap` 内部分为多个 **Segment（分段）**，每个 `Segment` 维护一个哈希表，类似于小型 `HashMap`。
  - `Segment` 采用 **ReentrantLock（可重入锁）** 实现并发控制，多个线程可以同时操作不同的 `Segment`。
  - **缺点**：分段机制带来了额外的空间开销，导致锁粒度不够细。  

- **JDK 1.8 及以后**：
  - 取消了 `Segment`，直接使用 **Node 数组 + 链表 + 红黑树** 的数据结构，类似 `HashMap`。
  - 采用 **CAS + Synchronized + Volatile** 机制保证并发安全，提高了性能。
  - **为什么取消 `Segment`？**  
    - `Segment` 结构增加了复杂性，而且 `ReentrantLock` 锁开销较大。  
    - 直接在 `Node` 层面进行 CAS 操作，可以提高并发效率。  

#### 2.2 **底层结构示意**
```java
static class Node<K,V> {
    final int hash;
    final K key;
    volatile V val;
    volatile Node<K,V> next;
}
```
- **hash**：哈希值，用于定位数组索引。  
- **key, val**：存储键值对。  
- **next**：指向下一个节点（用于解决哈希冲突，形成链表）。  

当链表长度超过 `8`，并且桶的大小超过 `64`，链表会转换为 **红黑树**，提高查找效率。  

---

### 3. **线程安全机制**
#### 3.1 **读操作（`get(K key)`）**
- 采用 **无锁（volatile 变量 + CAS）** 机制进行并发读操作，多个线程可以同时读取 `ConcurrentHashMap`，不会阻塞。  
- 读取时，只要 `Node` **不发生结构性变化**（即不增删 key），就不会影响 `get()` 操作。  

```java
public V get(Object key) {
    Node<K,V>[] tab; Node<K,V> e, p; int n, eh; K ek;
    int h = spread(key.hashCode());
    if ((tab = table) != null && (n = tab.length) > 0 && (e = tabAt(tab, (n - 1) & h)) != null) {
        if ((eh = e.hash) == h) {
            if ((ek = e.key) == key || (ek != null && key.equals(ek)))
                return e.val;
        }
        while ((e = e.next) != null) {
            if (e.hash == h && ((ek = e.key) == key || (ek != null && key.equals(ek))))
                return e.val;
        }
    }
    return null;
}
```
- `tabAt(tab, index)`：使用 `Unsafe.getObjectVolatile()` 读取数组元素，确保 **可见性**。  
- `eh == h`：快速匹配哈希值，避免不必要的 `equals()` 比较。  
- **优势**：无锁读取，性能高。  

---

#### 3.2 **写操作（`put(K key, V value)`）**
- **CAS 方式插入新数据**：如果桶为空，尝试用 CAS 设置新值，避免不必要的加锁。  
- **Synchronized 方式修改链表**：如果桶不为空，使用 **synchronized 锁定头节点**，避免多线程同时修改链表。  
- **扩容时的并发处理**：多个线程可以**协同扩容**，避免 `HashMap` 的扩容阻塞问题。  

```java
public V put(K key, V value) {
    return putVal(key, value, false);
}
private final V putVal(K key, V value, boolean onlyIfAbsent) {
    if (key == null || value == null) throw new NullPointerException();
    int hash = spread(key.hashCode());
    int binCount = 0;
    for (Node<K,V>[] tab = table;;) {
        Node<K,V> f; int n, i, fh;
        if (tab == null || (n = tab.length) == 0)
            tab = initTable();
        else if ((f = tabAt(tab, i = (n - 1) & hash)) == null) {
            if (casTabAt(tab, i, null, new Node<K,V>(hash, key, value, null)))
                break;
        }
        else {
            synchronized (f) {
                Node<K,V> e; K ek;
                if (f.hash == hash &&
                    ((ek = f.key) == key || (ek != null && key.equals(ek))))
                    e = f;
                else {
                    for (binCount = 0;; ++binCount) {
                        if ((e = f.next) == null) {
                            f.next = new Node<K,V>(hash, key, value, null);
                            break;
                        }
                    }
                }
                if (e != null) {
                    V oldVal = e.val;
                    if (!onlyIfAbsent)
                        e.val = value;
                    return oldVal;
                }
            }
        }
    }
    return null;
}
```
- **CAS 机制**：如果桶为空，直接插入（`casTabAt(tab, i, null, new Node<>(...))`）。  
- **同步锁**：如果桶不为空，使用 `synchronized` 锁定头节点，防止并发冲突。  
- **红黑树优化**：如果链表长度超过 `8`，转换为 **红黑树**，提高查询效率。  

---

### 4. **ConcurrentHashMap 与 HashMap 的对比**
| 特性        | `ConcurrentHashMap`       | `HashMap`                      |
| ----------- | ------------------------- | ------------------------------ |
| 线程安全    | 是                        | 否                             |
| 并发读      | **无锁操作**              | 需要手动加锁                   |
| 并发写      | **CAS + synchronized**    | 需要 `synchronized`            |
| `null` 键值 | 不支持                    | 允许                           |
| 数据结构    | 数组 + 链表 + 红黑树      | 数组 + 链表 + 红黑树           |
| 迭代器      | **弱一致性（fail-safe）** | **快速失败（fail-fast）**      |
| 扩容        | **多线程协作扩容**        | **单线程扩容**（可能导致阻塞） |

---

### 5. **总结**

- `ConcurrentHashMap` 采用 **CAS + synchronized** 机制，提供高效的并发访问能力。  
- **读操作无锁**，提高了查询性能。  
- **写操作通过 CAS 和 synchronized 保证安全性**，但避免了全表锁。  
- **适用于缓存、并发访问计数、线程安全的 key-value 存储**等场景。







## [CopyOnWriteArrayList](https://javaguide.cn/java/concurrent/java-concurrent-collections.html#copyonwritearraylist)

<img src="Java_并发/image-20250311114147024.png" alt="image-20250311114147024" style="zoom:50%;" />

https://javaguide.cn/java/collection/copyonwritearraylist-source-code.html

### CopyOnWriteArrayList 详解

`CopyOnWriteArrayList` 是 Java 并发包（`java.util.concurrent`）中的一个 **线程安全** 的 `ArrayList`，它适用于 **读多写少** 的场景。它的主要特点是 **写操作时会复制整个数组**，从而避免了同步锁的竞争，提供了高效的并发读能力。

---

### 1. **CopyOnWriteArrayList 的基本概念**

#### 1.1 **特点**
- **线程安全**：基于 **写时复制（Copy-On-Write，COW）** 机制，在写操作时创建 **新数组**，避免读操作的并发问题。
- **适用于读多写少的场景**：由于每次写入都会创建新数组，因此**写操作开销较大**，但**读操作非常高效**。
- **弱一致性**：
  - 读取时不会阻塞写入操作，但可能读取到旧数据（**最终一致性**）。
  - 迭代器采用 **快照机制（snapshot）**，不会抛 `ConcurrentModificationException`。

---

### 2. **CopyOnWriteArrayList 的实现原理**
#### 2.1 **数据结构**
- `CopyOnWriteArrayList` 内部维护了一个 **`volatile` 修饰的数组**，用于存储数据：
  ```java
  private transient volatile Object[] array;
  ```
  - `volatile` 关键字保证了 **可见性**，确保所有线程都能看到最新的数据。
  - **所有写操作都会复制这个数组**，修改后再替换原数组，保证读操作无锁。

---

#### 2.2 **写时复制（Copy-On-Write）机制**
`CopyOnWriteArrayList` 通过 **写时复制（COW）** 机制实现线程安全：
1. **写入操作不会直接修改原数组**，而是 **先创建一个新数组** 。
2. 在新数组上进行修改。
3. 修改完成后，将新数组赋值给 `array`（使用 `volatile` 确保可见性）。

**示例：`add(E e)` 方法**
```java
public boolean add(E e) {
    final ReentrantLock lock = this.lock;
    lock.lock();  // 加锁保证写操作的原子性
    try {
        Object[] elements = array;
        int len = elements.length;
        Object[] newElements = Arrays.copyOf(elements, len + 1); // 复制数组
        newElements[len] = e; // 在新数组中添加元素
        array = newElements; // 替换原数组
        return true;
    } finally {
        lock.unlock();
    }
}
```
- 通过 **`ReentrantLock`** 确保 `add()` 是**线程安全的**。
- `Arrays.copyOf(elements, len + 1)` 创建 **新数组**，避免影响正在执行的 `get()` 操作。

---

### 3. **核心方法解析**
#### 3.1 **读取操作**
**`get(int index)`**
```java
public E get(int index) {
    return (E) array[index];  // 直接读取 volatile 数组
}
```
- **无锁读**，保证高效的并发访问。
- 读取时不会阻塞写入，可能会读到旧数据（**弱一致性**）。

---

#### 3.2 **添加操作**
**`add(E e)`**
```java
public boolean add(E e) {
    final ReentrantLock lock = this.lock;
    lock.lock();
    try {
        Object[] elements = array;
        int len = elements.length;
        Object[] newElements = Arrays.copyOf(elements, len + 1);
        newElements[len] = e;
        array = newElements;
        return true;
    } finally {
        lock.unlock();
    }
}
```
- **加锁保证线程安全**。
- **创建新数组并复制旧数据**，然后在新数组上修改。

---

#### 3.3 **删除操作**
**`remove(int index)`**
```java
public E remove(int index) {
    final ReentrantLock lock = this.lock;
    lock.lock();
    try {
        Object[] elements = array;
        int len = elements.length;
        E oldValue = (E) elements[index];

        int numMoved = len - index - 1;
        Object[] newElements = new Object[len - 1];
        System.arraycopy(elements, 0, newElements, 0, index);
        if (numMoved > 0)
            System.arraycopy(elements, index + 1, newElements, index, numMoved);
        array = newElements;
        return oldValue;
    } finally {
        lock.unlock();
    }
}
```
- **加锁保证线程安全**。
- **创建新数组并复制数据**，删除 `index` 位置的元素。
- **缺点**：每次删除操作都会复制整个数组，**开销较大**。

---

#### 3.4 **迭代操作**
`CopyOnWriteArrayList` 采用 **快照机制（Snapshot）**，迭代时不会抛 `ConcurrentModificationException`，即 **迭代过程中可以修改原集合，但不会影响当前迭代器**。

**示例：`iterator()`**
```java
public Iterator<E> iterator() {
    return new COWIterator<E>(array, 0);
}
```
**快照迭代器实现**
```java
private static class COWIterator<E> implements Iterator<E> {
    private final Object[] snapshot;
    private int cursor;

    COWIterator(Object[] array, int cursor) {
        this.snapshot = array;  // 迭代器持有快照
        this.cursor = cursor;
    }

    public boolean hasNext() {
        return cursor < snapshot.length;
    }

    public E next() {
        if (!hasNext()) throw new NoSuchElementException();
        return (E) snapshot[cursor++];
    }
}
```
- **迭代器持有一个数组快照**，即 **不会受到后续修改的影响**。
- **不会抛 `ConcurrentModificationException`**，但可能 **读取到旧数据**（弱一致性）。

---

### 4. **CopyOnWriteArrayList 与 ArrayList 对比**
| 特性     | `CopyOnWriteArrayList`                                 | `ArrayList`                                              |
| -------- | ------------------------------------------------------ | -------------------------------------------------------- |
| 线程安全 | 是（写时复制）                                         | 否                                                       |
| 读操作   | **无锁**，性能高                                       | 需要外部加锁                                             |
| 写操作   | **每次写入都会复制数组，性能较低**                     | **直接修改数组，性能高**                                 |
| 迭代器   | **快照迭代器，不抛 `ConcurrentModificationException`** | **快速失败迭代器**，抛 `ConcurrentModificationException` |
| 适用场景 | **读多写少**                                           | **读写频繁**                                             |

---

### 5. **使用场景**
`CopyOnWriteArrayList` 适用于 **读多写少** 的场景，例如：
- **缓存数据**（如白名单列表、热点数据）。
- **监听器列表**（如 GUI 事件监听器）。
- **并发环境下的临时数据存储**。

**不适用于**：
- **写操作频繁** 的场景（如高并发插入、删除），因为 **每次写入都会复制整个数组**，性能较低。

---

### 6. **总结**
- `CopyOnWriteArrayList` 通过 **写时复制（Copy-On-Write）** 机制保证 **线程安全**，读操作**无锁**，写操作**需要复制数组**。
- **适用于读多写少** 的场景，写操作成本较高，**删除/修改元素时效率较低**。
- **弱一致性**，读操作可能读取到旧数据，但不会阻塞写入。
- **迭代器是快照机制**，不会抛 `ConcurrentModificationException`，但不会反映最新的数据修改。

---
### **推荐使用场景**
✔ **适合**：
- **高并发读，低频写** 的场景（如缓存、监听器列表）。
  

❌ **不适合**：
- **高并发写** 的场景（如队列、频繁修改的集合）。











## [ConcurrentLinkedQueue](https://javaguide.cn/java/concurrent/java-concurrent-collections.html#concurrentlinkedqueue)

<img src="Java_并发/image-20250311114420556.png" alt="image-20250311114420556" style="zoom:50%;" />

### ConcurrentLinkedQueue 详解

`ConcurrentLinkedQueue` 是 Java 并发包（`java.util.concurrent`）中的一个 **无界线程安全的队列**，它基于 **非阻塞的 CAS（Compare-And-Swap）** 操作实现，适用于高并发的环境，特别是在多个线程之间共享队列的情况下。

---

### 1. **ConcurrentLinkedQueue 的基本概念**
#### 1.1 **特点**

- **无界队列**：没有设定队列的最大容量，队列的大小仅受系统内存限制。
- **线程安全**：通过非阻塞算法（CAS）保证多个线程可以同时进行入队和出队操作，且不会产生数据不一致的问题。
- **非阻塞性**：使用 **CAS** 操作代替锁，避免了由于锁竞争导致的性能瓶颈。
- **先进先出（FIFO）**：遵循 **FIFO（First-In-First-Out）** 的队列原则，即第一个进入队列的元素最先被取出。

---

### 2. **ConcurrentLinkedQueue 的实现原理**
`ConcurrentLinkedQueue` 内部采用了 **链表（Linked List）** 数据结构，使用 **非阻塞算法（CAS）** 进行节点的操作。每个节点由两个部分组成：**值**（存储元素）和 **指向下一个节点的指针**。

#### 2.1 **无锁设计**
- `ConcurrentLinkedQueue` 使用 **CAS** 操作来保证队列在多线程环境中的一致性。
- 它不依赖 **锁机制**，而是通过原子操作来完成入队和出队操作，确保线程安全。

#### 2.2 **数据结构**
`ConcurrentLinkedQueue` 使用 **节点链表** 来实现队列。每个节点包含两个指针：
1. **`item`**：存储队列中的数据。
2. **`next`**：指向下一个节点。

#### 2.3 **主要操作**
- **入队（enqueue）**：通过 CAS 操作将新元素添加到队列的尾部。
- **出队（dequeue）**：通过 CAS 操作将元素从队列的头部删除。

**示意图：**  
```
Head -> Node1(item1) -> Node2(item2) -> Node3(item3) -> Tail
```
队列的元素从头部依次出队，并且新元素添加到尾部。

---

### 3. **ConcurrentLinkedQueue 的核心方法解析**

#### 3.1 **offer(E e)** - 入队操作
```java
public boolean offer(E e) {
    if (e == null) throw new NullPointerException();
    Node<E> newNode = new Node<E>(e);
    for (Node<E> t = tail, p = t;;) {
        if (p == null) {
            p = t;
        }
        Node<E> q = p.next;
        if (q == null) {
            if (compareAndSetTail(t, newNode)) {
                p.next = newNode;
                return true;
            }
        } else {
            p = q;
        }
    }
}
```
- **步骤**：
  1. 创建新的节点 `newNode`。
  2. 通过 CAS 操作将新的节点加入队列的尾部，确保线程安全。
  3. 如果尾部的节点指向 `null`，通过 CAS 更新尾节点的 `next` 指针，成功后返回 `true`。

- **线程安全**：通过 **CAS** 来保证入队操作的原子性，不会因为多个线程同时操作而发生数据竞争。

#### 3.2 **poll()** - 出队操作
```java
public E poll() {
    Node<E> h;
    E item;
    while ((h = head) != (head = h.next)) {
        if ((item = h.item) != null)
            return item;
    }
    return null;
}
```
- **步骤**：
  1. 将队列的头部节点（`head`）取出。
  2. 通过 CAS 操作更新队列的头部指针。
  3. 如果头部节点包含有效数据，返回该数据。如果头部为空，则返回 `null`。

- **线程安全**：通过 CAS 操作来保证更新队列头部指针时不会发生数据竞争。

#### 3.3 **peek()** - 查看队列头部元素
```java
public E peek() {
    Node<E> h;
    E item;
    while ((h = head) != (head = h.next)) {
        if ((item = h.item) != null)
            return item;
    }
    return null;
}
```
- **功能**：返回队列头部的元素，但不移除它。
- **线程安全**：同样通过 CAS 操作来确保头部节点的指针更新。

#### 3.4 **size()** - 获取队列大小
`ConcurrentLinkedQueue` 中没有直接的 **`size()`** 方法，因为获取队列大小涉及遍历整个队列，这可能会导致性能下降。队列的大小是动态的，无法准确维护。

---

### 4. **ConcurrentLinkedQueue 与其他队列的对比**
| 特性     | `ConcurrentLinkedQueue` | `LinkedBlockingQueue` | `ArrayBlockingQueue` |
| -------- | ----------------------- | --------------------- | -------------------- |
| 队列类型 | 无界队列                | 有界队列              | 有界队列             |
| 线程安全 | 是                      | 是                    | 是                   |
| 入队操作 | CAS 无锁                | 使用锁                | 使用锁               |
| 出队操作 | CAS 无锁                | 使用锁                | 使用锁               |
| 性能     | 高                      | 较低                  | 较低                 |
| 适用场景 | 高并发无界队列          | 有界队列、阻塞队列    | 有界队列、阻塞队列   |

- `ConcurrentLinkedQueue` 的入队和出队操作都是 **非阻塞的**，不需要进行锁操作，因此适用于高并发环境。
- `LinkedBlockingQueue` 和 `ArrayBlockingQueue` 是 **有界的**，并且是 **阻塞的**，当队列满时，入队操作会阻塞；当队列为空时，出队操作也会阻塞。

---

### 5. **使用场景**
`ConcurrentLinkedQueue` 适用于以下场景：
- **高并发环境**：多个线程同时访问队列时，`ConcurrentLinkedQueue` 由于其无锁的特性，能够避免锁竞争，提供更高的并发性能。
- **无界队列需求**：没有固定的最大容量限制，例如任务队列或事件队列，数据量可以随着需要不断增长。
- **实时性要求**：出队操作不阻塞，因此适用于 **低延迟** 的任务队列。

---

### 6. **总结**
- **`ConcurrentLinkedQueue`** 是一个基于 **无界链表** 的线程安全队列，通过 **CAS（Compare-And-Swap）** 操作实现线程安全，避免了锁的使用，提供了高并发的性能。
- 它的核心优点是 **非阻塞性** 和 **无锁设计**，使得多线程环境下的入队和出队操作更加高效。
- 适用于 **高并发读写**，**无界队列** 的场景，特别是在多线程任务队列、事件队列等应用场景中。









## [BlockingQueue](https://javaguide.cn/java/concurrent/java-concurrent-collections.html#blockingqueue)

<img src="Java_并发/image-20250311114841234.png" alt="image-20250311114841234" style="zoom:50%;" />

### BlockingQueue 详解

`BlockingQueue` 是 Java 并发包 (`java.util.concurrent`) 中定义的一个接口，表示一个支持 **阻塞** 操作的队列。它不仅提供了常规的队列操作（如入队、出队），而且提供了 **阻塞** 的功能，这意味着在队列为空时进行出队操作的线程会被阻塞，直到队列中有元素可供消费；在队列已满时进行入队操作的线程也会被阻塞，直到队列有空间。

---

### 1. **BlockingQueue 的基本概念**

#### 1.1 **特点**
- **线程安全**：`BlockingQueue` 的所有操作都被设计为线程安全的，能够保证在多线程环境下正确执行。
- **阻塞操作**：队列支持阻塞的 **入队** 和 **出队** 操作，确保当队列为空时消费者线程可以等待数据的到来，当队列已满时生产者线程可以等待队列有空位。
- **公平性**：某些 `BlockingQueue` 实现（如 `LinkedBlockingQueue`）可以选择是否为 **公平**，即按照线程请求的顺序执行操作，避免线程饥饿。
- **无界和有界队列**：`BlockingQueue` 提供有界队列和无界队列两种类型，可以根据应用场景选择适合的实现。

#### 1.2 **BlockingQueue 的实现类**
`BlockingQueue` 的一些常见实现类包括：
- **`ArrayBlockingQueue`**：有界阻塞队列，基于数组实现。
- **`LinkedBlockingQueue`**：有界或无界阻塞队列，基于链表实现。
- **`PriorityBlockingQueue`**：无界优先级阻塞队列，根据优先级对元素进行排序。
- **`SynchronousQueue`**：没有任何元素的队列，每个 `put()` 操作都必须等待一个 `take()` 操作，反之亦然。

---

### 2. **BlockingQueue 的主要方法**

`BlockingQueue` 定义了许多方法，其中一些支持 **阻塞** 特性：

#### 2.1 **入队操作**

- **`put(E e)`**：将元素 `e` 插入队列。如果队列已满，当前线程会被阻塞，直到队列有空余空间为止。
```java
void put(E e) throws InterruptedException;
```
  - **阻塞特性**：如果队列已满，`put()` 方法会阻塞当前线程，直到有空间可插入新元素。

- **`offer(E e, long timeout, TimeUnit unit)`**：尝试将元素 `e` 插入队列。如果队列已满，当前线程会等待最多指定的时间，如果在此时间内队列有空间，则插入成功；否则，返回 `false`。
```java
boolean offer(E e, long timeout, TimeUnit unit) throws InterruptedException;
```
  - **非阻塞**：与 `put()` 方法不同，`offer()` 方法允许设置超时时间，超时后返回 `false`。

#### 2.2 **出队操作**

- **`take()`**：从队列中获取并移除一个元素。如果队列为空，当前线程会被阻塞，直到队列中有元素可供消费。
```java
E take() throws InterruptedException;
```
  - **阻塞特性**：如果队列为空，`take()` 方法会阻塞当前线程，直到队列中有元素可供获取。

- **`poll(long timeout, TimeUnit unit)`**：尝试从队列中获取一个元素。如果队列为空，当前线程会等待最多指定的时间。如果在此时间内队列中有元素，则返回该元素，否则返回 `null`。
```java
E poll(long timeout, TimeUnit unit) throws InterruptedException;
```
  - **非阻塞**：与 `take()` 方法不同，`poll()` 方法允许设置超时时间，超时后返回 `null`。

#### 2.3 **队列状态检查**

- **`remainingCapacity()`**：返回队列中剩余的可用空间。如果队列是有界的，这个方法非常有用。
```java
int remainingCapacity();
```

- **`clear()`**：清空队列中的所有元素。
```java
void clear();
```

#### 2.4 **其他方法**

- **`add(E e)`** 和 **`offer(E e)`**：如果队列没有空间，`add()` 会抛出异常，而 `offer()` 会返回 `false`。
- **`peek()`**：查看队列头部的元素，但不移除它。

---

### 3. **BlockingQueue 的实现类**

#### 3.1 **ArrayBlockingQueue**
- **有界队列**，基于数组实现。
- 当队列满时，生产者线程会被阻塞，直到有空位。
- 当队列空时，消费者线程会被阻塞，直到队列有新元素。

#### 3.2 **LinkedBlockingQueue**
- **可以是有界或无界队列**，基于链表实现。
- 如果没有指定容量，队列是无界的，通常可以容纳任意数量的元素。
- 当队列满时，生产者线程会被阻塞，直到有空位。

#### 3.3 **PriorityBlockingQueue**
- **无界队列**，根据元素的优先级排序。
- 通过 `Comparator` 来指定元素的优先级。
- 队列为空时，出队操作会阻塞当前线程。

#### 3.4 **SynchronousQueue**
- **零容量队列**，每个入队操作都必须与一个出队操作配对，且不能有任何元素存储。
- 入队和出队操作会直接交换元素，无需临时存储。

#### 3.5 **DelayQueue**
- **无界队列**，用于存储实现了 `Delayed` 接口的元素。
- 只有当元素的延迟时间到期时，它才会被出队。

---

### 4. **BlockingQueue 的应用场景**
`BlockingQueue` 适用于需要协调生产者和消费者之间的队列操作的场景，特别是在多线程环境下。

#### 4.1 **生产者-消费者问题**
- 在多线程中，生产者线程负责生成任务或数据，消费者线程负责处理任务或数据。`BlockingQueue` 允许生产者线程在队列满时等待，消费者线程在队列为空时等待。

#### 4.2 **线程池中的任务队列**
- 线程池的任务队列通常使用 `BlockingQueue` 来存储任务。`Executor` 框架中的 `ThreadPoolExecutor` 就使用了 `BlockingQueue` 来存储待执行的任务。

#### 4.3 **数据流控制**
- 当多个线程从多个源读取数据时，`BlockingQueue` 可以用作缓冲区，帮助平衡数据流，确保数据不会被过度积压或丢失。

---

### 5. **与其他队列的对比**

| 特性     | `BlockingQueue`   | `Queue`   | `Deque`           |
| -------- | ----------------- | --------- | ----------------- |
| 线程安全 | 是                | 否        | 否                |
| 阻塞操作 | 是                | 否        | 否                |
| 数据结构 | 数组/链表         | 数组/链表 | 数组/链表         |
| 操作类型 | 入队/出队（阻塞） | 入队/出队 | 入队/出队（双端） |
| 容量     | 有界/无界         | 有界      | 有界/无界         |

- **`Queue`**：是 Java 中最基本的队列接口，不提供阻塞特性。
- **`Deque`**：双端队列，支持在队列的两端进行元素的添加和删除操作。

---

### 6. **总结**
- **`BlockingQueue`** 提供了阻塞特性的队列，支持多线程环境下的线程安全操作，能够有效协调生产者和消费者线程的执行。
- 队列的阻塞性特征使其在处理 **生产者-消费者问题** 或 **线程池任务队列** 等场景时非常有效。
- 常见的实现类如 `ArrayBlockingQueue`、`LinkedBlockingQueue`、`PriorityBlockingQueue` 等适用于不同的业务需求。





## `ArrayBlockingQueue`、`LinkedBlockingQueue`、`PriorityBlockingQueue` 

### 1. **ArrayBlockingQueue**

`ArrayBlockingQueue` 是一个有界的阻塞队列，基于数组实现，属于 **`BlockingQueue`** 的一种实现。它在创建时需要指定队列的容量，并且这个容量是固定的。

#### 1.1 **特点**
- **有界队列**：`ArrayBlockingQueue` 的容量在创建时是固定的，无法动态扩展。
- **基于数组实现**：它采用一个循环数组实现，确保快速访问和较低的内存开销。
- **阻塞行为**：当队列满时，生产者线程会被阻塞，直到有空间；当队列为空时，消费者线程会被阻塞，直到有数据可供消费。

#### 1.2 **常用方法**
- `put(E e)`：将元素 `e` 插入队列。如果队列已满，当前线程会被阻塞，直到队列有空余空间。
- `take()`：从队列中获取并移除一个元素。如果队列为空，当前线程会被阻塞，直到队列中有元素可供消费。
- `offer(E e)`：尝试将元素 `e` 插入队列，如果队列已满则返回 `false`，而不是阻塞当前线程。
- `poll(long timeout, TimeUnit unit)`：尝试从队列中获取元素。如果队列为空，线程会等待指定的超时时间。

#### 1.3 **应用场景**
- **固定容量的任务队列**：例如线程池中的任务队列，当队列满时不再接受新的任务，直到有任务被处理完成。
- **资源池的缓存队列**：例如数据库连接池，限制最大并发数，防止资源过度使用。

<img src="Java_并发/image-20250311115442355.png" alt="image-20250311115442355" style="zoom:50%;" />

---

### 2. **LinkedBlockingQueue**

<img src="Java_并发/image-20250311115454391.png" alt="image-20250311115454391" style="zoom:50%;" />

`LinkedBlockingQueue` 是一个基于链表的阻塞队列，支持 **有界队列** 和 **无界队列** 两种模式。它的构造方法可以指定容量，如果不指定容量，则默认是无界队列。

#### 2.1 **特点**
- **有界/无界队列**：如果不指定容量，则默认是无界队列。你可以根据需要选择有界或无界队列。
- **基于链表实现**：链表的特点是支持动态扩展，适合于需要较大容量且不希望提前固定容量的场景。
- **阻塞行为**：当队列满时，生产者线程会被阻塞，直到有空余空间；当队列为空时，消费者线程会被阻塞，直到有数据。

#### 2.2 **常用方法**
- `put(E e)`：将元素 `e` 插入队列。如果队列已满，当前线程会被阻塞，直到队列有空余空间。
- `take()`：从队列中获取并移除一个元素。如果队列为空，当前线程会被阻塞，直到队列中有元素可供消费。
- `offer(E e)`：尝试将元素 `e` 插入队列。如果队列已满则返回 `false`，而不是阻塞当前线程。
- `poll(long timeout, TimeUnit unit)`：尝试从队列中获取元素。如果队列为空，线程会等待指定的超时时间。

#### 2.3 **应用场景**
- **任务队列**：如果你希望在队列容量达到一定限制时，线程被阻塞，以保证不会超载，可以使用有界队列。
- **生产者-消费者模式**：生产者往队列中放入数据，消费者从队列中取数据，适用于实时数据流的处理。
- **异步处理**：当生产者和消费者的速率不一致时，使用 `LinkedBlockingQueue` 可以平衡二者的速率差异，防止任务丢失。

---

### 3. **PriorityBlockingQueue**

<img src="Java_并发/image-20250311115506207.png" alt="image-20250311115506207" style="zoom:50%;" />

`PriorityBlockingQueue` 是一个无界阻塞队列，元素的出队顺序不是按照入队顺序，而是根据元素的优先级进行排序的。

#### 3.1 **特点**
- **无界队列**：`PriorityBlockingQueue` 是无界的，即不会因队列满而阻塞生产者线程。
- **基于优先级排序**：队列中的元素会按照优先级排序，优先级高的元素会先被取出。
- **线程安全**：它是线程安全的，可以在多线程环境下安全地进行操作。

#### 3.2 **常用方法**
- `put(E e)`：将元素 `e` 插入队列，按优先级排序。如果队列满，线程会阻塞，直到有空间。
- `take()`：从队列中获取并移除优先级最高的元素。如果队列为空，线程会被阻塞，直到队列有元素。
- `offer(E e)`：尝试将元素 `e` 插入队列，如果队列已满则返回 `false`，否则返回 `true`。
- `poll(long timeout, TimeUnit unit)`：尝试从队列中获取优先级最高的元素。如果队列为空，线程会等待指定的超时时间。

#### 3.3 **应用场景**
- **任务调度**：用于任务调度的队列，其中任务具有不同的优先级。优先级较高的任务应尽早被执行。
- **实时系统**：在实时系统中，可能需要根据事件的紧急程度或重要性进行排序处理，`PriorityBlockingQueue` 能够很好地满足这种需求。
- **事件驱动系统**：用于按优先级处理事件或请求，如网络请求、消息队列等。

---

### 总结

| 特性     | `ArrayBlockingQueue` | `LinkedBlockingQueue` | `PriorityBlockingQueue` |
| -------- | -------------------- | --------------------- | ----------------------- |
| 队列类型 | 有界队列             | 有界或无界队列        | 无界队列                |
| 实现方式 | 基于数组实现         | 基于链表实现          | 基于堆（优先队列）实现  |
| 队列容量 | 固定容量             | 可选择有界或无界      | 无界队列                |
| 排序方式 | 按入队顺序出队       | 按入队顺序出队        | 按元素优先级出队        |
| 应用场景 | 有固定大小限制的队列 | 生产者-消费者模式     | 优先级任务调度          |

这三种队列各自有独特的应用场景，选择哪一种取决于具体需求，例如是否需要优先级排序，是否有容量限制，或者是否需要动态扩展。













## [ConcurrentSkipListMap 跳表](https://javaguide.cn/java/concurrent/java-concurrent-collections.html#concurrentskiplistmap)

对于一个单链表，即使链表是有序的，如果我们想要在其中查找某个数据，也只能从头到尾遍历链表，这样效率自然就会很低，跳表就不一样了。跳表是一种可以用来快速查找的数据结构，有点类似于平衡树。它们都可以对元素进行快速的查找。但一个重要的区别是:对平衡树的插入和删除往往很可能导致平衡树进行一次全局的调整。而对跳表的插入和删除只需要对整个数据结构的局部进行操作即可。这样带来的好处是:在高并发的情况下，你会需要一个全局锁来保证整个平衡树的线程安全。而对于跳表，你只需要部分锁即可。这样，在高并发环境下，你就可以拥有更好的性能。而就查询的性能而言，跳表的时间复杂度也是 O(logn)所以在并发数据结构中，JDK 使用跳表来实现一个 Map。

<img src="Java_并发/image-20250311115643646.png" alt="image-20250311115643646" style="zoom:50%;" />

<img src="Java_并发/image-20250311115655352.png" alt="image-20250311115655352" style="zoom:50%;" />

