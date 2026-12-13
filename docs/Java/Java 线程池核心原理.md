# Java 线程池核心原理

线程池通过复用工作线程处理任务，减少频繁创建线程的开销，并通过队列和拒绝策略限制系统负载。

## 核心参数

| 参数 | 作用 |
| --- | --- |
| `corePoolSize` | 核心线程数 |
| `maximumPoolSize` | 允许的最大线程数 |
| `keepAliveTime` | 非核心空闲线程的存活时间 |
| `workQueue` | 等待执行任务的队列 |
| `RejectedExecutionHandler` | 任务无法接收时的拒绝策略 |

## 任务提交流程

```mermaid
flowchart TD
    A[提交任务] --> B{线程数小于核心线程数？}
    B -- 是 --> C[创建线程执行任务]
    B -- 否 --> D{队列可以接收？}
    D -- 是 --> E[任务进入队列]
    D -- 否 --> F{线程数小于最大线程数？}
    F -- 是 --> C
    F -- 否 --> G[执行拒绝策略]
```

实际执行过程中，线程池关闭或状态变化也可能导致任务被拒绝。

## 示例

```java
ExecutorService pool = new ThreadPoolExecutor(
    2, 4, 60, TimeUnit.SECONDS,
    new ArrayBlockingQueue<>(100),
    new ThreadPoolExecutor.AbortPolicy()
);
try {
    pool.execute(() -> System.out.println("处理任务"));
} finally {
    pool.shutdown();
}
```

`shutdown()` 不会等待任务结束；需要等待时可调用 `awaitTermination`。
