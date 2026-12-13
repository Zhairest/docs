# Spring框架核心特性

<img src="Java_Spring/image-20250304211358160.png" alt="image-20250304211358160" style="zoom:50%;" />

#  IoC

当然！Spring 的 **IoC（Inversion of Control，控制反转）** 是 Spring 框架的核心概念之一，它通过 **依赖注入（Dependency Injection, DI）** 来管理对象之间的依赖关系，简化了对象创建和管理的复杂度。下面我会详细介绍 Spring IoC 的概念、工作原理、实现方式及相关细节。

---

## 1. 什么是 IoC（控制反转）？
**IoC（Inversion of Control，控制反转）** 是一种软件设计原则，它的核心思想是将对象创建和对象间的依赖关系管理交给 Spring 容器，而不是在代码中手动管理依赖。

传统 Java 开发中，如果一个类 `A` 需要使用另一个类 `B`，通常的做法是：
```java
public class A {
    private B b;
    
    public A() {
        this.b = new B();  // 传统方式：手动创建 B 的实例
    }
}
```
这样 `A` 直接依赖 `B`，如果 `B` 发生变化（如构造函数参数不同），就需要修改 `A` 的代码，导致**高耦合**。

使用 Spring IoC 后，`A` 不再主动创建 `B`，而是由 Spring 容器**自动**把 `B` 赋值给 `A`：
```java
public class A {
    private B b;

    // 通过构造函数注入 B
    public A(B b) {
        this.b = b;
    }
}
```
这样 `A` 的实例化不再依赖 `new B()`，而是交给 Spring 容器去管理，这就是**控制反转**的思想。

---

## 2. IoC 的核心机制：依赖注入（DI）

### 什么是依赖注入？
**依赖注入（DI, Dependency Injection）** 是 IoC 的具体实现方式，它指的是将对象的依赖项**通过外部（Spring 容器）传递给对象**，而不是对象自己创建依赖。

Spring 提供三种依赖注入方式：
1. **构造函数注入**
2. **Setter 方法注入**
3. **接口注入（不常用，Spring 官方也不推荐）**

---

## 3. 依赖注入的实现方式

### 3.1 构造函数注入
使用构造函数传递依赖对象：
```java
@Component
public class B {
    public void doSomething() {
        System.out.println("B is doing something.");
    }
}

@Component
public class A {
    private final B b;

    @Autowired  // 自动注入 B
    public A(B b) {
        this.b = b;
    }

    public void execute() {
        b.doSomething();
    }
}
```
Spring 会在启动时自动创建 `B` 的实例，并将其传递给 `A` 的构造函数。

**XML 方式：**
```xml
<bean id="b" class="com.example.B"/>
<bean id="a" class="com.example.A">
    <constructor-arg ref="b"/>
</bean>
```

### 3.2 Setter 方法注入
使用 `@Autowired` 让 Spring 通过 Setter 方法注入依赖：
```java
@Component
public class A {
    private B b;

    @Autowired
    public void setB(B b) {
        this.b = b;
    }
}
```
**XML 方式：**
```xml
<bean id="a" class="com.example.A">
    <property name="b" ref="b"/>
</bean>
```

### 3.3 字段注入（不推荐）
使用 `@Autowired` 直接注入字段：
```java
@Component
public class A {
    @Autowired
    private B b;
}
```
虽然字段注入方式简单，但**不推荐**，因为：
- 违反了**依赖注入原则**（使得类无法通过构造函数测试）
- **不易测试**（难以使用 Mock 替换依赖）

---

## 4. Spring IoC 容器

Spring IoC 容器用于**管理 Bean 的创建、初始化、依赖注入、销毁等整个生命周期**，主要有两种类型：

1. **BeanFactory**（轻量级）：基础 IoC 容器，适用于资源受限的环境，如移动设备或小型应用。
2. **ApplicationContext**（高级 IoC 容器）：提供更多企业级功能，如事件发布、国际化支持、AOP 及事务管理。

通常我们使用 `ApplicationContext`，它的几种实现：
- **ClassPathXmlApplicationContext**（基于 XML）
- **AnnotationConfigApplicationContext**（基于 Java 注解）
- **FileSystemXmlApplicationContext**（基于文件系统的 XML）

**示例：**
```java
ApplicationContext context = new AnnotationConfigApplicationContext(AppConfig.class);
A a = context.getBean(A.class);
a.execute();
```

---

## 5. Bean 的生命周期

Spring IoC 容器管理 Bean 的完整生命周期，包括：
1. **实例化**（创建 Bean）
2. **依赖注入**（注入属性）
3. **初始化**（执行 `@PostConstruct` 或 `init-method`）
4. **使用**（Bean 被应用使用）
5. **销毁**（执行 `@PreDestroy` 或 `destroy-method`）

示例：
```java
@Component
public class A {

    @PostConstruct
    public void init() {
        System.out.println("A is initialized.");
    }

    @PreDestroy
    public void destroy() {
        System.out.println("A is being destroyed.");
    }
}
```

---

## 6. Spring IoC 的优点
1. **降低耦合度**：对象不再手动创建依赖，而是由 Spring 容器管理。
2. **提高可维护性**：可以轻松修改和替换组件，不影响整体架构。
3. **支持多种依赖注入方式**（构造函数、Setter 方法、字段注入）。
4. **提供 Bean 生命周期管理**，可以自动初始化和销毁 Bean。

---

## 7. 总结
1. **IoC（控制反转）** 让对象创建和依赖关系管理交给 Spring 容器。
2. **依赖注入（DI）** 是 IoC 的实现方式，包括构造函数注入、Setter 方法注入、字段注入。
3. **Spring IoC 容器** 负责创建和管理 Bean（`ApplicationContext` 是主要实现）。
4. **Bean 生命周期** 涵盖创建、初始化、使用、销毁等阶段。
5. **Spring IoC 优势**：降低耦合、提高维护性、提供完整 Bean 生命周期管理。

如果你有更具体的需求，比如 IoC 在 Web 项目中的应用、结合 Spring Boot 使用等，我可以进一步展开！🚀







# AOP

## **Spring AOP（面向切面编程）详解**

Spring **AOP（Aspect-Oriented Programming，面向切面编程）** 是 Spring 框架的重要特性之一，它的主要作用是**在不修改原始代码的情况下，为代码动态地增加额外的功能**（如日志、事务、权限控制等）。

在传统的面向对象编程（OOP）中，我们通过继承、接口、设计模式等方式来增强功能，但这往往导致**代码重复、耦合度高**。AOP 通过**切面（Aspect）** 机制，将公共功能与业务逻辑解耦，使代码更简洁、清晰。

---

## **1. AOP 核心概念**

在 Spring AOP 中，核心的术语包括：
1. **Aspect（切面）**：封装横切逻辑的模块，如日志、事务等。
2. **JoinPoint（连接点）**：可以被 AOP 拦截的点，通常是**方法调用**。
3. **Pointcut（切点）**：定义拦截哪些方法的规则（如拦截 `@Service` 层的所有方法）。
4. **Advice（通知）**：在切点执行的具体增强操作，如日志记录。
   - **Before（前置通知）**：在方法执行前运行
   - **After（后置通知）**：在方法执行后运行
   - **AfterReturning（返回通知）**：方法成功返回后运行
   - **AfterThrowing（异常通知）**：方法抛出异常时运行
   - **Around（环绕通知）**：方法执行前后都运行，可以控制是否执行目标方法
5. **Target（目标对象）**：被 AOP 代理的对象（即业务代码）。
6. **Proxy（代理对象）**：AOP 通过代理技术增强目标对象，Spring AOP 主要使用**JDK 动态代理**或**CGLIB** 代理。

<img src="Java_Spring/image-20250305093626640.png" alt="image-20250305093626640" style="zoom:50%;" />

---

## **2. AOP 具体实现方式**

Spring AOP 可以通过**基于注解** 和 **基于 XML 配置** 两种方式实现，下面分别介绍。

---

### **2.1 基于注解的 AOP**
Spring AOP 推荐使用**注解方式**，简单且易维护。

#### **（1）引入 AOP 依赖**
如果是 **Spring Boot**，默认已经包含了 AOP 依赖。如果是 **Spring 项目**，需要在 `pom.xml` 添加：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-aop</artifactId>
</dependency>
```

#### **（2）定义切面**
使用 `@Aspect` 定义切面，并用 `@Component` 让 Spring 扫描：
```java
import org.aspectj.lang.annotation.*;
import org.aspectj.lang.ProceedingJoinPoint;
import org.springframework.stereotype.Component;

@Aspect
@Component
public class LoggingAspect {

    // 定义切点，匹配 com.example.service 包下的所有方法
    @Pointcut("execution(* com.example.service.*.*(..))")
    public void serviceMethods() {}

    // 前置通知
    @Before("serviceMethods()")
    public void beforeAdvice() {
        System.out.println("方法执行前：记录日志...");
    }

    // 后置通知（不管成功或异常都会执行）
    @After("serviceMethods()")
    public void afterAdvice() {
        System.out.println("方法执行后：记录日志...");
    }

    // 返回通知（方法正常返回后执行）
    @AfterReturning("serviceMethods()")
    public void afterReturningAdvice() {
        System.out.println("方法成功执行后：记录日志...");
    }

    // 异常通知（方法抛出异常时执行）
    @AfterThrowing("serviceMethods()")
    public void afterThrowingAdvice() {
        System.out.println("方法异常时：记录日志...");
    }

    // 环绕通知（手动控制方法执行）
    @Around("serviceMethods()")
    public Object aroundAdvice(ProceedingJoinPoint joinPoint) throws Throwable {
        System.out.println("方法执行前（环绕通知）");
        Object result = joinPoint.proceed(); // 执行目标方法
        System.out.println("方法执行后（环绕通知）");
        return result;
    }
}
```

#### **（3）测试业务代码**
假设有一个 `UserService`：
```java
import org.springframework.stereotype.Service;

@Service
public class UserService {
    public void getUser() {
        System.out.println("获取用户信息...");
    }
}
```

**运行 `UserService.getUser()`，会输出如下日志：**
```
方法执行前：记录日志...
获取用户信息...
方法执行后：记录日志...
方法成功执行后：记录日志...
```
**如果 `getUser()` 抛出异常，则会执行 `@AfterThrowing` 通知。**

---

### **2.2 基于 XML 的 AOP 配置**

如果不使用注解，可以在 **Spring XML 配置文件** 方式实现 AOP。

#### **（1）开启 AOP**

在 `spring-config.xml` 中开启 AOP：
```xml
<aop:config>
    <!-- 定义切点，拦截 com.example.service 包下的方法 -->
    <aop:pointcut id="serviceMethods" expression="execution(* com.example.service.*.*(..))"/>

    <!-- 前置通知 -->
    <aop:aspect ref="loggingAspect">
        <aop:before pointcut-ref="serviceMethods" method="beforeAdvice"/>
    </aop:aspect>
</aop:config>
```

#### **（2）定义切面**
```java
public class LoggingAspect {
    public void beforeAdvice() {
        System.out.println("方法执行前：记录日志...");
    }
}
```
#### **（3）注册切面 Bean**

```xml
<bean id="loggingAspect" class="com.example.aop.LoggingAspect"/>
```
这种方式比注解繁琐，因此**不推荐 XML 方式**。

---

## **3. Spring AOP 底层原理-动态代理**

Spring AOP 的代理机制主要有两种：

<img src="Java_Spring/image-20250305095008410.png" alt="image-20250305095008410" style="zoom:50%;" />

1. **JDK 动态代理**（基于接口）
2. **CGLIB 动态代理**（基于子类）

#### **JDK 动态代理**

- 适用于 **目标对象实现了接口** 的情况
- 使用 `java.lang.reflect.Proxy` 生成代理对象
- **示例**：
  ```java
  UserService userService = (UserService) Proxy.newProxyInstance(
      UserService.class.getClassLoader(),
      new Class[]{UserService.class},
      new InvocationHandler() {
          @Override
          public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
              System.out.println("方法执行前：记录日志...");
              Object result = method.invoke(userService, args);
              System.out.println("方法执行后：记录日志...");
              return result;
          }
      }
  );
  ```

#### **CGLIB 代理**

- 适用于 **目标对象没有实现接口** 的情况
- 使用 `net.sf.cglib.proxy.Enhancer` 生成代理对象
- **Spring AOP 默认使用 CGLIB**，除非 `proxyTargetClass = false`，或者目标类实现了接口

---

## **4. AOP 典型应用场景**

1. **日志记录**（记录方法调用日志）
2. **事务管理**（Spring 事务 `@Transactional` 就是基于 AOP）
3. **权限控制**（检查用户权限）
4. **性能监控**（计算方法执行时间）
5. **异常处理**（统一异常日志）
6. **数据校验**（拦截请求参数）

---

## 5.AOP实现了哪些注解

<img src="Java_Spring/image-20250305095059826.png" alt="image-20250305095059826" style="zoom:50%;" />



## **6. 总结**

- **AOP 是面向切面编程**，用于动态增强代码，减少重复代码，提高可维护性。
- **核心概念**：切面（Aspect）、切点（Pointcut）、通知（Advice）、目标对象（Target）、代理（Proxy）。
- **实现方式**：基于**注解**（推荐）和基于 **XML**（不推荐）。
- **底层原理**：JDK 动态代理 和 CGLIB 代理。
- **常见应用**：日志、事务、权限控制、性能监控等。

如果你想深入了解 AOP 在实际项目中的应用或底层源码，我可以进一步展开！🚀









# 反射

## 反射基础

Java 的反射机制（Reflection）是一种强大的特性，允许程序在运行时动态地检查、修改和操作类、对象、方法、字段等元数据。它突破了静态类型语言的限制，为框架开发、动态代理、依赖注入等场景提供了底层支持。以下是 Java 反射机制的深入介绍：

---

### 一、反射的核心组件
反射的核心由 `java.lang.reflect` 包中的类和接口构成，主要包括：
- **`Class<T>`**：表示一个类或接口的元数据，是所有反射操作的入口。
- **`Constructor<T>`**：表示类的构造方法，用于创建对象实例。
- **`Method`**：表示类的方法，可用于动态调用方法。
- **`Field`**：表示类的字段（成员变量），支持动态读写。
- **`Modifier`**：解析类、方法、字段的修饰符（如 `public`、`static`）。
- **`Parameter`**（Java 8+）：获取方法参数的信息。
- **`Type`**：处理泛型类型（如 `List<String>`）。

---

### 二、反射的工作原理
#### 1. **类加载与 `Class` 对象**
- 当 JVM 加载一个类时，会生成一个唯一的 `Class` 对象，包含类的所有元数据（如方法、字段、构造方法等）。
- 通过以下方式获取 `Class` 对象：
  ```java
  Class<?> clazz1 = String.class;            // 类字面量
  Class<?> clazz2 = "abc".getClass();        // 对象实例的 getClass()
  Class<?> clazz3 = Class.forName("java.lang.String"); // 类全限定名
  ```

#### 2. **动态创建对象实例**
- 通过无参构造方法：
  ```java
  Class<?> clazz = Class.forName("com.example.MyClass");
  Object obj = clazz.newInstance(); // 已过时，推荐使用 getDeclaredConstructor().newInstance()
  ```
- 通过带参构造方法：
  ```java
  Constructor<?> constructor = clazz.getConstructor(String.class, int.class);
  Object obj = constructor.newInstance("example", 123);
  ```

#### 3. **动态调用方法**
- 获取并调用方法（包括私有方法）：
  ```java
  Method method = clazz.getDeclaredMethod("methodName", String.class, int.class);
  method.setAccessible(true); // 突破访问限制
  Object result = method.invoke(obj, "arg1", 123);
  ```

#### 4. **动态访问字段**
- 读取或修改字段值：
  ```java
  Field field = clazz.getDeclaredField("fieldName");
  field.setAccessible(true);
  field.set(obj, "newValue");      // 修改字段值
  Object value = field.get(obj);   // 读取字段值
  ```

#### 5. **泛型与反射**
- 反射可以绕过泛型擦除，获取泛型类型信息：
  ```java
  Type type = field.getGenericType();
  if (type instanceof ParameterizedType) {
      Type[] actualTypeArgs = ((ParameterizedType)type).getActualTypeArguments();
  }
  ```

#### 6. **动态代理**
- 反射支持动态生成代理类（如实现 AOP）：
  ```java
  interface MyInterface { void doSomething(); }
  
  MyInterface proxy = (MyInterface) Proxy.newProxyInstance(
      MyInterface.class.getClassLoader(),
      new Class[]{MyInterface.class},
      (proxyObj, method, args) -> {
          System.out.println("Before method call");
          return null; // 实际调用逻辑
      }
  );
  ```

---

### 三、反射的典型应用场景
1. **框架开发**  
   - Spring（依赖注入、Bean 实例化）、Hibernate（ORM 映射）、JUnit（测试用例发现）等框架广泛使用反射。
2. **动态代理与 AOP**  
   - 如 Spring AOP 通过反射和动态代理实现切面编程。
3. **序列化与反序列化**  
   - Jackson/Gson 通过反射读取字段信息，实现 JSON 与对象的转换。
4. **插件化架构**  
   - 动态加载外部类（如通过 `URLClassLoader`）并调用其方法。
5. **调试与代码分析工具**  
   - 如 IDE 的代码提示、调试器通过反射获取运行时信息。

---

### 四、反射的优缺点
#### **优点**：
- **动态性**：运行时决定行为（如动态加载类、调用方法）。
- **灵活性**：突破封装，访问私有成员（需安全管理器允许）。
- **框架支持**：是多数框架的基石。

#### **缺点**：
- **性能开销**：反射操作比直接调用慢（JVM 优化如 `MethodHandle` 可缓解）。
- **安全限制**：可能绕过访问控制，需配合 `SecurityManager` 使用。
- **代码复杂度**：反射代码可读性差，调试困难。
- **模块化限制**：在 Java 9+ 模块化系统中，需明确开放包（`opens`）才能反射访问。

---

### 五、注意事项与最佳实践
1. **缓存反射对象**  
   如缓存 `Method`、`Field` 对象，避免重复查找。
2. **谨慎使用 `setAccessible(true)`**  
   修改私有成员可能破坏封装性，需确保必要性。
3. **处理泛型擦除**  
   泛型类型信息在运行时被擦除，需借助 `Type` 接口处理。
4. **Java 9+ 模块化配置**  
   在 `module-info.java` 中添加 `opens` 语句允许反射访问：
   ```java
   opens com.example.mypackage to spring.core;
   ```

---

### 六、示例代码
```java
// 动态调用私有方法
public class ReflectionExample {
    public static void main(String[] args) throws Exception {
        Class<?> clazz = Class.forName("com.example.MyClass");
        Object instance = clazz.getDeclaredConstructor().newInstance();
        
        Method privateMethod = clazz.getDeclaredMethod("privateMethod");
        privateMethod.setAccessible(true);
        privateMethod.invoke(instance);
    }
}
```

---

### 七、总结
Java 反射机制为动态编程提供了强大的工具，但其使用需要权衡灵活性、性能和安全性。在框架开发、动态代理等场景中不可或缺，但在常规业务代码中应谨慎使用。结合 Java 9+ 的模块化系统，合理设计反射访问策略，可以构建高效且安全的应用程序。



## IoC与AOP与反射

Spring 框架的 **IoC（控制反转）** 和 **AOP（面向切面编程）** 是其最核心的功能，而它们的实现离不开 Java 的反射机制。以下是它们如何利用反射技术的详细说明：

---

### 一、IoC（控制反转）与反射

IoC 的核心是 **由容器管理对象的生命周期和依赖关系**，而不是由开发者手动创建和管理对象。反射在这一过程中扮演了关键角色。

#### 1. **Bean 的实例化**
Spring 容器需要根据配置（XML、注解或 Java Config）动态创建对象。例如，当配置中定义一个 Bean 的类名为 `com.example.UserService` 时，Spring 会通过反射完成以下步骤：
- **加载类元数据**：使用 `Class.forName("com.example.UserService")` 获取 `Class` 对象。
- **创建实例**：通过反射调用构造方法生成对象：
  ```java
  Class<?> clazz = Class.forName("com.example.UserService");
  Object bean = clazz.getDeclaredConstructor().newInstance();
  ```
  如果构造方法有参数，Spring 会解析依赖并递归创建依赖对象。

#### 2. **依赖注入（DI）**
Spring 通过反射为对象的字段或方法注入依赖：
- **字段注入**：通过反射访问字段（包括私有字段）并赋值：
  ```java
  Field field = clazz.getDeclaredField("userRepository");
  field.setAccessible(true); // 突破私有访问限制
  field.set(bean, userRepositoryInstance);
  ```
- **Setter 方法注入**：通过反射调用 Setter 方法：
  ```java
  Method setter = clazz.getMethod("setUserRepository", UserRepository.class);
  setter.invoke(bean, userRepositoryInstance);
  ```

#### 3. **处理注解**
Spring 通过反射扫描类、方法和字段上的注解（如 `@Component`、`@Autowired`），动态决定 Bean 的装配逻辑：
- 扫描类路径，使用 `ClassLoader` 和反射检查每个类是否包含特定注解。
- 例如，`@Autowired` 的实现会查找匹配类型的 Bean，并通过反射注入。

#### 4. **Bean 的延迟加载与动态代理**
某些 Bean（如作用域为 `prototype` 或使用 `@Lazy` 的 Bean）在需要时才通过反射创建。此外，当 Bean 需要代理（如事务管理）时，Spring 会动态生成代理对象（基于 JDK 动态代理或 CGLIB），这也依赖反射。

---

### 二、AOP（面向切面编程）与反射
AOP 通过动态代理在方法调用前后插入横切逻辑（如日志、事务）。反射在以下场景中至关重要：

#### 1. **动态代理的生成**
Spring AOP 使用两种代理方式：
- **JDK 动态代理**（基于接口）：
  - 通过 `java.lang.reflect.Proxy` 创建代理对象。
  - 代理类实现目标接口，并在 `InvocationHandler` 的 `invoke()` 方法中插入切面逻辑：
    ```java
    public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
        // 执行前置逻辑（如 @Before）
        Object result = method.invoke(target, args); // 反射调用目标方法
        // 执行后置逻辑（如 @After）
        return result;
    }
    ```
- **CGLIB 代理**（基于子类）：
  - 生成目标类的子类，覆盖父类方法。
  - 使用反射调用父类方法（`MethodProxy.invokeSuper()`）。

#### 2. **切面逻辑的织入**
AOP 的核心是在运行时动态修改字节码，将切面逻辑织入目标方法。反射用于：
- **定位切点（Pointcut）**：通过反射解析注解（如 `@Around`、`@Pointcut`）或匹配方法签名。
- **方法拦截**：通过反射调用目标方法，并在调用前后执行通知（Advice）。

#### 3. **注解驱动的 AOP**
例如，`@Transactional` 的实现：
- Spring 通过反射检查方法或类是否标注 `@Transactional`。
- 生成代理对象，在方法执行前开启事务，在方法结束后提交或回滚事务。

---

### 三、反射在 Spring 中的优化
虽然反射有性能开销，但 Spring 通过以下手段优化：
1. **缓存反射元数据**：  
   - 如 `Class` 对象、`Method`、`Field` 会被缓存，避免重复解析。
2. **使用 CGLIB 代替反射调用**：  
   - CGLIB 生成的代理类直接调用目标方法，比反射更快。
3. **预先生成代理类**：  
   - 在应用启动时生成代理类，避免运行时动态生成的开销。
4. **避免频繁反射调用**：  
   - 如依赖注入完成后直接持有对象引用，而非每次通过反射访问。

---

### 四、示例代码
#### 1. IoC 中的反射
```java
// Spring 内部简化逻辑：通过反射创建 Bean 并注入依赖
public class BeanFactory {
    public Object createBean(String className, Map<String, Object> dependencies) throws Exception {
        Class<?> clazz = Class.forName(className);
        Object instance = clazz.getDeclaredConstructor().newInstance();
        
        // 注入依赖
        for (Map.Entry<String, Object> entry : dependencies.entrySet()) {
            Field field = clazz.getDeclaredField(entry.getKey());
            field.setAccessible(true);
            field.set(instance, entry.getValue());
        }
        return instance;
    }
}
```

#### 2. AOP 中的反射
```java
// 模拟 JDK 动态代理的 InvocationHandler
public class LoggingHandler implements InvocationHandler {
    private final Object target;

    public LoggingHandler(Object target) {
        this.target = target;
    }

    @Override
    public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
        System.out.println("Before method: " + method.getName());
        Object result = method.invoke(target, args); // 反射调用目标方法
        System.out.println("After method: " + method.getName());
        return result;
    }
}

// 使用代理
UserService userService = (UserService) Proxy.newProxyInstance(
    UserService.class.getClassLoader(),
    new Class[]{UserService.class},
    new LoggingHandler(new UserServiceImpl())
);
```

---

### 五、总结
- **IoC**：  
  Spring 通过反射动态加载类、实例化对象、注入依赖，并解析注解，实现 Bean 的自动化管理。
- **AOP**：  
  利用反射生成动态代理对象，拦截方法调用，并在运行时织入切面逻辑，实现横切关注点的模块化。
- **性能与安全**：  
  反射虽带来一定开销，但 Spring 通过缓存和优化策略（如 CGLIB）降低影响，同时依赖 Java 安全管理器确保安全性。

正是反射机制的灵活性，使得 Spring 能够实现高度解耦和动态扩展，成为企业级开发的基石。









# 三级缓存

## **spring是如何解决循环依赖的？**

Spring 通过 **三级缓存（Three-Level Cache）** 和 **提前暴露对象引用** 的机制解决单例 Bean 的循环依赖问题。以下是其核心原理和实现细节：

---

### 一、循环依赖的场景
循环依赖分为以下两种常见情况：
1. **构造器循环依赖**：  
   A 的构造方法依赖 B，B 的构造方法依赖 A。  
   **Spring 无法解决这种循环依赖**，直接抛出 `BeanCurrentlyInCreationException`。
2. **Setter/字段循环依赖**：  
   A 通过 Setter 或 `@Autowired` 依赖 B，B 同样通过 Setter 或 `@Autowired` 依赖 A。  
   **Spring 可以解决这种循环依赖**。

---

### 二、三级缓存机制
Spring 内部维护三个缓存（Map），用于存储 Bean 的不同状态：
1. **一级缓存（singletonObjects）**：  
   存储完全初始化好的单例 Bean（成品 Bean）。
2. **二级缓存（earlySingletonObjects）**：  
   存储提前暴露的 Bean 的早期引用（未完成属性注入和初始化的半成品 Bean）。
3. **三级缓存（singletonFactories）**：  
   存储 Bean 的 `ObjectFactory`，用于生成早期引用（解决代理对象的问题）。

---

### 三、解决流程（以 A → B → A 为例）
1. **创建 Bean A**：
   - 实例化 A（调用构造方法，但尚未填充属性和初始化）。
   - 将 A 的 `ObjectFactory` 放入 **三级缓存**（用于后续生成早期引用）。
   - 开始为 A 注入属性（发现依赖 B）。

2. **创建 Bean B**：
   - 实例化 B（调用构造方法，尚未填充属性和初始化）。
   - 将 B 的 `ObjectFactory` 放入 **三级缓存**。
   - 开始为 B 注入属性（发现依赖 A）。

3. **解决 B 对 A 的依赖**：
   - 从 **三级缓存** 中找到 A 的 `ObjectFactory`，调用 `getObject()` 生成 A 的早期引用（可能是原始对象或代理对象）。
   - 将 A 的早期引用放入 **二级缓存**，并删除三级缓存中的 A。
   - 将 A 的早期引用注入到 B 中，完成 B 的属性填充和初始化。
   - 将 B 放入 **一级缓存**（此时 B 是完整的 Bean）。

4. **完成 A 的创建**：
   - 将已完整的 B 注入到 A 中，完成 A 的属性填充和初始化。
   - 将 A 从 **二级缓存** 移动到 **一级缓存**。

---

### 四、关键设计点
#### 1. **为什么需要三级缓存？**
   - **三级缓存（singletonFactories）**：  
     存储 `ObjectFactory`，确保在需要生成代理对象时（如 AOP 切面），能返回代理后的 Bean，而不是原始对象。  
     （若直接缓存原始对象，后续生成的代理对象会覆盖它，导致依赖注入不一致。）
   - **二级缓存（earlySingletonObjects）**：  
     存储最终确定的早期引用（无论是原始对象还是代理对象），避免重复通过 `ObjectFactory` 生成。

#### 2. **构造器循环依赖为何无法解决？**
   - 构造器注入必须在实例化阶段完成依赖注入，而实例化 A 时需要先实例化 B，实例化 B 时又需要实例化 A，形成死锁。

#### 3. **原型（Prototype）Bean 的循环依赖**
   - Spring 不会缓存原型 Bean，因此无法解决原型作用域的循环依赖，直接抛出异常。

---

### 五、源码核心逻辑
1. **`AbstractAutowireCapableBeanFactory#doCreateBean`**：  
   实例化 Bean 后，将 `ObjectFactory` 添加到三级缓存：
   ```java
   addSingletonFactory(beanName, () -> getEarlyBeanReference(beanName, mbd, bean));
   ```
2. **`DefaultSingletonBeanRegistry#getSingleton`**：  
   按顺序从一级 → 二级 → 三级缓存查找 Bean：
   ```java
   Object singletonObject = this.singletonObjects.get(beanName);
   if (singletonObject == null) {
       singletonObject = this.earlySingletonObjects.get(beanName);
       if (singletonObject == null) {
           ObjectFactory<?> singletonFactory = this.singletonFactories.get(beanName);
           if (singletonFactory != null) {
               // 通过 ObjectFactory 生成早期引用
               singletonObject = singletonFactory.getObject();
               this.earlySingletonObjects.put(beanName, singletonObject);
               this.singletonFactories.remove(beanName);
           }
       }
   }
   ```

---

### 六、开发者注意事项
1. **避免构造器循环依赖**：  
   尽量使用 Setter 或字段注入。
2. **使用 `@Lazy` 延迟注入**：  
   对某个依赖添加 `@Lazy`，让 Spring 延迟加载，打破循环：
   ```java
   @Autowired
   @Lazy
   private B b;
   ```
3. **代码设计优化**：  
   重新审视代码结构，通过接口、事件驱动或方法调用解耦循环依赖。

---

### 七、总结
Spring 通过 **三级缓存** 和 **提前暴露半成品 Bean 的引用** 解决了单例模式下 Setter/字段注入的循环依赖，其核心思想是 **“先暴露引用，后完善对象”**。然而，构造器注入和原型 Bean 的循环依赖无法解决，需开发者通过代码设计规避。理解这一机制有助于在复杂依赖场景中合理设计 Bean 的初始化流程。







# spring框架/事务

##  spring 框架中都用到了哪些设计模式

Spring框架广泛应用了多种设计模式来提升灵活性和扩展性，以下是主要设计模式及其应用场景：

1. **工厂模式（Factory Pattern）**
   - **应用**：`BeanFactory` 和 `ApplicationContext` 负责创建和管理Bean，通过配置文件或注解定义对象创建逻辑，解耦对象的实例化过程。

2. **单例模式（Singleton Pattern）**
   - **应用**：Spring默认将Bean的作用域设为单例（`singleton`），确保容器中每个Bean只有一个实例，节省资源。

3. **代理模式（Proxy Pattern）**
   - **应用**：Spring AOP通过JDK动态代理或CGLIB生成代理对象，实现事务管理、日志等横切关注点。

4. **模板方法模式（Template Method Pattern）**
   - **应用**：`JdbcTemplate`、`RestTemplate` 等封装固定流程（如资源获取、异常处理），用户只需实现具体操作（如SQL执行）。

5. **观察者模式（Observer Pattern）**
   - **应用**：事件驱动模型，通过 `ApplicationEvent` 发布事件，`ApplicationListener` 监听并响应，如上下文刷新事件。

6. **适配器模式（Adapter Pattern）**
   - **应用**：Spring MVC中 `HandlerAdapter` 适配不同Controller类型（如 `@Controller`、`Servlet`），统一调用接口。

7. **装饰者模式（Decorator Pattern）**
   - **应用**：`BeanWrapper` 包装Bean以提供额外操作，或通过AOP动态增强Bean功能（如缓存装饰）。

8. **策略模式（Strategy Pattern）**
   - **应用**：资源加载时，`Resource` 接口的不同实现（如 `ClassPathResource`、`UrlResource`）根据策略选择资源路径。

9. **责任链模式（Chain of Responsibility）**
   - **应用**：Spring Security的过滤器链和Spring MVC的拦截器链，按顺序处理请求，支持动态扩展处理逻辑。

10. **前端控制器模式（Front Controller）**
    - **应用**：`DispatcherServlet` 统一处理请求，负责路由、视图解析和异常处理，集中控制流程。

11. **原型模式（Prototype Pattern）**
    - **应用**：Bean作用域设为 `prototype` 时，每次请求生成新实例，适用于需保持独立状态的场景。

12. **建造者模式（Builder Pattern）**
    - **应用**：`BeanDefinitionBuilder` 逐步构建复杂Bean定义，或通过 `@Configuration` 类中的 `@Bean` 方法组合配置。

13. **组合模式（Composite Pattern）**
    - **应用**：AOP中的 `Pointcut` 组合多个切点，或配置文件中的复合属性（如集合注入）。

**总结**：Spring通过这些设计模式实现了松耦合、高内聚的架构，例如工厂和单例模式管理对象生命周期，代理和装饰者模式增强功能，模板方法模式封装通用流程。理解这些模式有助于深入掌握Spring的设计思想。

## spring **常用注解有什么？**

以下是 Spring 框架中常用的注解，按不同模块分类整理：

---

### **1. 核心容器（IoC/DI）**

- **`@Component`**  
  通用注解，标记类为 Spring 管理的 Bean。
- **`@Service`**  
  标记业务逻辑层（Service 层）的组件。
- **`@Repository`**  
  标记数据访问层（DAO 层）的组件，自动处理数据库异常。
- **`@Controller`**  
  标记控制器层（Web 层）的组件。
- **`@Autowired`**  
  自动注入依赖（按类型匹配）。
- **`@Qualifier`**  
  按名称注入依赖，配合 `@Autowired` 使用。
- **`@Value`**  
  注入外部配置（如 `application.properties`）的值。
- **`@Configuration`**  
  标记配置类，替代 XML 配置。
- **`@Bean`**  
  在配置类中声明 Bean。
- **`@Scope`**  
  定义 Bean 的作用域（如 `singleton`、`prototype`）。
- **`@Lazy`**  
  延迟初始化 Bean。

---

### **2. Spring MVC**
- **`@RequestMapping`**  
  映射 HTTP 请求路径和方法（如 GET/POST）。
- **`@GetMapping` / `@PostMapping` / `@PutMapping` / `@DeleteMapping`**  
  简化的请求映射（等价于 `@RequestMapping(method=RequestMethod.XXX)`）。
- **`@RequestParam`**  
  绑定 HTTP 请求参数到方法参数。
- **`@PathVariable`**  
  绑定 URI 模板变量到方法参数。
- **`@RequestBody`**  
  将 HTTP 请求体反序列化为 Java 对象（如 JSON → POJO）。
- **`@ResponseBody`**  
  将方法返回值序列化为 HTTP 响应体（如 POJO → JSON）。
- **`@RestController`**  
  组合 `@Controller` + `@ResponseBody`，用于 RESTful API。
- **`@ModelAttribute`**  
  绑定请求参数到模型对象，或在方法返回时添加到模型。
- **`@CrossOrigin`**  
  允许跨域请求。
- **`@ExceptionHandler`**  
  处理控制器内的特定异常。

---

### **3. 数据访问（JPA/MyBatis 等）**
- **`@Transactional`**  
  声明事务管理（通常用于 Service 层）。
- **`@Entity`**  
  标记 JPA 实体类。
- **`@Table`**  
  指定数据库表名（配合 `@Entity` 使用）。
- **`@Id` / `@GeneratedValue`**  
  定义主键及生成策略（JPA）。
- **`@Query`**  
  在 Spring Data JPA 中自定义查询语句。
- **`@Modifying`**  
  标记需要修改数据的 JPA 查询方法。

---

### **4. AOP（面向切面编程）**
- **`@Aspect`**  
  标记切面类。
- **`@Pointcut`**  
  定义切点表达式。
- **`@Before` / `@After` / `@Around` / `@AfterThrowing`**  
  定义通知类型（Advice）。

---

### **5. 配置与条件注解**
- **`@ComponentScan`**  
  配置自动扫描的包路径。
- **`@PropertySource`**  
  加载外部配置文件（如 `.properties`）。
- **`@Conditional`**  
  条件化注册 Bean（如根据环境选择实现类）。
- **`@Profile`**  
  根据环境配置激活 Bean（如 `dev`/`prod`）。

---

### **6. 测试**
- **`@SpringBootTest`**  
  标记 Spring Boot 集成测试类。
- **`@Test`**  
  JUnit 测试方法。
- **`@MockBean`**  
  创建模拟 Bean（用于测试环境）。
- **`@DataJpaTest`**  
  仅加载 JPA 相关配置的测试切片。

---

### **7. Spring Boot 特有**
- **`@SpringBootApplication`**  
  组合 `@Configuration` + `@ComponentScan` + `@EnableAutoConfiguration`，标记主启动类。
- **`@EnableAutoConfiguration`**  
  启用自动配置（由 Spring Boot 自动处理）。
- **`@ConfigurationProperties`**  
  将配置文件绑定到 POJO（如 `application.yml` → Java 类）。

---

### **示例代码片段**
```java
@RestController
@RequestMapping("/api")
public class UserController {
    @Autowired
    private UserService userService;

    @GetMapping("/users/{id}")
    public User getUser(@PathVariable Long id) {
        return userService.findById(id);
    }

    @PostMapping("/users")
    public User createUser(@RequestBody User user) {
        return userService.save(user);
    }
}
```

这些注解覆盖了 Spring 的核心功能，适用于大多数开发场景。具体使用需结合模块（如 Spring MVC、Spring Data JPA）深入学习。







## Spring的事务

Spring 事务管理是 Spring 框架的核心功能之一，它通过统一的抽象层简化了事务管理逻辑，支持声明式事务和编程式事务。以下是 Spring 事务的全面解析：

---

### **1. 事务的核心概念**

- **声明式事务**（Declarative Transaction）  
  通过注解或 XML 配置定义事务行为（推荐方式）。
- **编程式事务**（Programmatic Transaction）  
  通过代码手动管理事务（如 `TransactionTemplate`）。
- **事务管理器**（TransactionManager）  
  Spring 抽象的事务管理接口 `PlatformTransactionManager`，支持多种数据访问技术。

---

### **2. 核心接口与实现**
#### **`PlatformTransactionManager`**

事务管理的核心接口，常见实现类：
- **`DataSourceTransactionManager`**  
  适用于 JDBC 和 MyBatis。
- **`JpaTransactionManager`**  
  适用于 JPA（如 Hibernate）。
- **`JtaTransactionManager`**  
  适用于分布式事务（JTA）。
- **`ReactiveTransactionManager`**  
  响应式编程事务（如 R2DBC）。

#### **事务定义（`TransactionDefinition`）**  
定义事务的属性：
- **传播行为**（Propagation）
- **隔离级别**（Isolation）
- **超时时间**（Timeout）
- **是否只读**（Read-only）
- **回滚规则**（Rollback rules）

---

### **3. 事务传播行为（Propagation）**

定义事务方法之间的调用规则：
| 传播行为             | 说明                                                         |
| -------------------- | ------------------------------------------------------------ |
| **REQUIRED**（默认） | 如果当前存在事务，则加入该事务；否则新建事务。               |
| **REQUIRES_NEW**     | 新建独立事务，挂起当前事务（新事务与外部事务相互独立）。     |
| **SUPPORTS**         | 如果当前存在事务，则加入；否则以非事务方式执行。             |
| **NOT_SUPPORTED**    | 以非事务方式执行，挂起当前事务（如果存在）。                 |
| **MANDATORY**        | 必须在事务中运行，否则抛出异常。                             |
| **NEVER**            | 必须在非事务中运行，否则抛出异常。                           |
| **NESTED**           | 在当前事务中嵌套子事务（依赖数据库的保存点机制，如 MySQL）。 |

---

### **4. 事务隔离级别（Isolation）**
解决并发事务导致的问题（如脏读、不可重复读、幻读）：
| 隔离级别             | 说明                                                        |
| -------------------- | ----------------------------------------------------------- |
| **DEFAULT**          | 使用数据库默认隔离级别（如 MySQL 默认是 REPEATABLE_READ）。 |
| **READ_UNCOMMITTED** | 读未提交（可能脏读、不可重复读、幻读）。                    |
| **READ_COMMITTED**   | 读已提交（避免脏读，但可能不可重复读、幻读）。              |
| **REPEATABLE_READ**  | 可重复读（避免脏读、不可重复读，但可能幻读）。              |
| **SERIALIZABLE**     | 串行化（最高隔离级别，避免所有问题，但性能最低）。          |

---

### **5. 事务回滚规则**
默认情况下，Spring 仅在遇到 **运行时异常**（`RuntimeException`）和 **Error** 时回滚事务，**检查异常**（Checked Exception）不会触发回滚。  
可通过以下注解自定义回滚规则：
```java
@Transactional(
    rollbackFor = {SQLException.class},     // 指定哪些异常触发回滚
    noRollbackFor = {IllegalArgumentException.class}  // 指定哪些异常不触发回滚
)
```

---

### **6. 声明式事务（@Transactional）**
#### **基本用法**
```java
@Service
public class UserService {
    @Transactional(
        propagation = Propagation.REQUIRED,
        isolation = Isolation.READ_COMMITTED,
        timeout = 30,
        readOnly = false
    )
    public void createUser(User user) {
        // 业务逻辑
    }
}
```

#### **配置选项**
- **`propagation`**：传播行为（默认 `REQUIRED`）。
- **`isolation`**：隔离级别（默认 `DEFAULT`）。
- **`timeout`**：事务超时时间（秒，默认 -1，表示不超时）。
- **`readOnly`**：是否只读（默认 `false`）。
- **`rollbackFor` / `noRollbackFor`**：自定义回滚异常。

#### **生效范围**
- **类级别**：作用于所有公共方法。
- **方法级别**：覆盖类级别的配置。

---

### **7. 事务失效的常见场景**
#### **(1) 方法非 `public`**  
`@Transactional` 仅对 `public` 方法生效（由于 Spring AOP 代理机制）。

#### **(2) 自调用问题**  
同一类中的方法调用（如 `A.a()` 调用 `A.b()`），`@Transactional` 可能失效（需通过代理对象调用）。

#### **(3) 异常被捕获未抛出**  
若异常在方法内被 `try-catch` 捕获且未重新抛出，事务不会回滚。

#### **(4) 数据库引擎不支持事务**  
如 MySQL 的 MyISAM 引擎不支持事务（需使用 InnoDB）。

#### **(5) 未启用事务管理**  
未在配置类中添加 `@EnableTransactionManagement`（Spring Boot 默认启用）。

---

### **8. 编程式事务（TransactionTemplate）**
适用于需要精细控制事务的场景：
```java
@Service
public class OrderService {
    @Autowired
    private TransactionTemplate transactionTemplate;

    public void processOrder() {
        transactionTemplate.execute(status -> {
            try {
                // 业务逻辑
                return true;
            } catch (Exception e) {
                status.setRollbackOnly();  // 手动回滚
                return false;
            }
        });
    }
}
```

---

### **9. 多数据源事务管理**
当使用多个数据源时，需为每个数据源配置独立的事务管理器，并通过 `@Transactional` 指定管理器：
```java
@Transactional(transactionManager = "orderTransactionManager")
public void updateOrder() {
    // 操作 order 数据源
}
```

---

### **10. Spring Boot 中的事务**
Spring Boot 自动配置事务管理器（根据依赖的数据库技术），默认启用 `@EnableTransactionManagement`。  
**常见配置**（`application.properties`）：
```properties
# 设置事务超时时间（秒）
spring.transaction.default-timeout=30
# 是否开启事务日志
logging.level.org.springframework.transaction.interceptor=TRACE
```

---

### **总结**
Spring 事务的核心是通过 **统一抽象**（`PlatformTransactionManager`）和 **AOP 代理** 实现声明式事务管理。关键要点：
1. 使用 `@Transactional` 定义事务属性。
2. 理解传播行为和隔离级别的实际影响。
3. 避免事务失效的常见陷阱（如自调用、异常处理）。
4. 多数据源需配置独立的事务管理器。

### Spring的事务什么情况下会失效？

### Spring的事务，使用this调用是否生效？







# Bean

## Bean是？

在 Spring 框架中，**Bean** 是 Spring IoC（控制反转）容器管理的核心对象，是 Spring 应用的基本组成单元。以下是关于 Spring Bean 的核心知识点：

---

### **1. 什么是 Bean？**
- **Bean** 是由 Spring IoC 容器实例化、组装和管理的对象。
- Bean 可以是任何 Java 对象（如 Service、DAO、Controller 等），**由容器通过配置元数据（XML、注解或 Java 配置）创建**。
- 与普通对象的区别：Bean 的生命周期由 Spring 容器控制（如依赖注入、初始化、销毁等）。

---

### **2. Bean 的创建方式**

#### (1) **XML 配置**

```xml
<bean id="userService" class="com.example.UserServiceImpl"/>
```

#### (2) **注解配置**
- 使用 `@Component` 及衍生注解（`@Service`, `@Repository`, `@Controller`）。
- 需启用组件扫描：
  ```xml
  <context:component-scan base-package="com.example"/>
  ```
  或通过 Java 配置：
  ```java
  @Configuration
  @ComponentScan("com.example")
  public class AppConfig {}
  ```

#### (3) **Java 配置类**
使用 `@Bean` 方法：
```java
@Configuration
public class AppConfig {
    @Bean
    public UserService userService() {
        return new UserServiceImpl();
    }
}
```

---

### **3. Bean 的作用域（Scope）**
Spring 支持多种作用域，常用如下：
| 作用域          | 描述                                                         |
| --------------- | ------------------------------------------------------------ |
| **singleton**   | 默认作用域，容器中仅存在一个 Bean 实例（单例）。             |
| **prototype**   | 每次请求都创建一个新实例。                                   |
| **request**     | 每个 HTTP 请求创建一个实例（Web 应用）。                     |
| **session**     | 每个 HTTP 会话创建一个实例（Web 应用）。                     |
| **application** | 全局 Web 应用作用域，类似单例但限定在 ServletContext 生命周期内。 |

**配置方式**：
```java
@Scope("prototype")
@Component
public class MyBean { ... }
```

---

### **4. Bean 的生命周期**

![img](Java_Spring/1719570477922-ad595a67-be98-4272-9e13-8ad73dd75c13.png)

Spring 管理 Bean 的完整生命周期，关键阶段包括：
1. **实例化**：通过构造器或工厂方法创建对象。
2. **属性注入**：设置依赖（通过 `@Autowired` 或 XML `<property>`）。
3. **初始化**：
   - 实现 `InitializingBean` 接口的 `afterPropertiesSet()`。
   - 使用 `@PostConstruct` 注解。
   - XML 中配置 `init-method`。
4. **使用**：Bean 处于就绪状态。
5. **销毁**：
   - 实现 `DisposableBean` 接口的 `destroy()`。
   - 使用 `@PreDestroy` 注解。
   - XML 中配置 `destroy-method`。

---

### **5. 常用注解**
- **`@Component`**：通用注解，标记为 Spring Bean。
- **`@Autowired`**：自动注入依赖（按类型）。
- **`@Qualifier`**：按名称注入（解决歧义性）。
- **`@Value`**：注入简单值（如 `@Value("${property.key}")`）。
- **`@Lazy`**：延迟初始化 Bean（首次使用时创建）。

---

### **6. Bean 的依赖注入（DI）**

Spring 支持三种依赖注入方式：
1. **构造器注入**（推荐）：
   ```java
   @Autowired
   public UserService(UserRepository repository) {
       this.repository = repository;
   }
   ```
2. **Setter 注入**：
   
   ```java
   @Autowired
   public void setRepository(UserRepository repository) {
       this.repository = repository;
   }
   ```
3. **字段注入**（不推荐，但常见）：
   ```java
   @Autowired
   private UserRepository repository;
   ```

---

### **7. 注意事项**
- **循环依赖**：避免 A 依赖 B，B 又依赖 A（可通过构造器注入检测到）。
- **作用域选择**：合理使用 `prototype`，避免单例 Bean 持有状态导致线程安全问题。
- **延迟加载**：对资源消耗大的 Bean 使用 `@Lazy`。

---

### **总结**
Spring Bean 是 Spring 生态的基石，通过 IoC 容器实现了对象的解耦和灵活管理。掌握 Bean 的配置、作用域和生命周期机制，是构建高效、可维护 Spring 应用的关键。

## Bean是否单例？

<img src="Java_Spring/image-20250305103019817.png" alt="image-20250305103019817" style="zoom: 50%;" />

### Bean的单例和非单例，生命周期是否一样

<img src="Java_Spring/image-20250305103051040.png" alt="image-20250305103051040" style="zoom:50%;" />

## Bean的作用域

<img src="Java_Spring/image-20250305103501508.png" alt="image-20250305103501508" style="zoom:50%;" />



在 Spring 框架中，**Bean 的作用域（Scope）** 定义了 Bean 实例的创建方式和生命周期。合理选择作用域可以优化资源使用、管理状态以及避免潜在的并发问题。以下是 Spring Bean 作用域的详细说明：

---

### **1. 默认作用域：`singleton`**
- **特点**：  
  - 容器中仅存在一个 Bean 实例（单例模式）。  
  - 所有依赖该 Bean 的请求都返回同一个实例。  
- **生命周期**：  
  - Bean 在容器初始化时创建（除非配置为 `@Lazy`）。  
  - 容器销毁时，单例 Bean 随之销毁。  
- **适用场景**：  
  - **无状态**的 Bean（如 Service、DAO 等）。  
  - 需要共享配置或资源的对象。  
- **配置方式**：  
  ```java
  @Bean
  @Scope("singleton") // 默认值，可省略
  public MyService myService() {
      return new MyService();
  }
  ```

---

### **2. 原型作用域：`prototype`**
- **特点**：  
  - 每次请求（如通过 `getBean()` 或注入）都创建一个新实例。  
  - **不管理完整的生命周期**：容器只负责初始化，不跟踪销毁。  
- **生命周期**：  
  - 每次请求时创建新实例。  
  - 依赖方需自行管理其销毁（如调用 `destroy()`）。  
- **适用场景**：  
  - **有状态**的 Bean（如用户会话、购物车等）。  
  - 需要避免线程安全问题的场景。  
- **配置方式**：  
  ```java
  @Bean
  @Scope("prototype")
  public ShoppingCart shoppingCart() {
      return new ShoppingCart();
  }
  ```

---

### **3. Web 相关作用域**
以下作用域仅适用于 Web 环境（如 Spring MVC 或 WebFlux 应用）：

#### **(1) `request`**
- **特点**：  
  - 每个 HTTP 请求创建一个新实例。  
  - 请求结束时，实例被销毁。  
- **适用场景**：  
  - 存储请求级别的数据（如用户表单提交信息）。  
- **配置方式**：  
  ```java
  @Bean
  @Scope(value = WebApplicationContext.SCOPE_REQUEST, proxyMode = ScopedProxyMode.TARGET_CLASS)
  public RequestData requestData() {
      return new RequestData();
  }
  ```
  > **注意**：需配置 `proxyMode` 以支持依赖注入（如单例 Bean 注入 request-scoped Bean）。

#### **(2) `session`**
- **特点**：  
  - 每个 HTTP 会话创建一个实例。  
  - 会话过期或失效时，实例被销毁。  
- **适用场景**：  
  - 存储用户会话数据（如登录状态、用户偏好）。  
- **配置方式**：  
  ```java
  @Bean
  @Scope(value = WebApplicationContext.SCOPE_SESSION, proxyMode = ScopedProxyMode.TARGET_CLASS)
  public UserSession userSession() {
      return new UserSession();
  }
  ```

#### **(3) `application`**
- **特点**：  
  - 类似 `singleton`，但作用域为 `ServletContext` 生命周期。  
  - 整个 Web 应用共享一个实例。  
- **适用场景**：  
  - 全局配置或共享资源（如缓存管理器）。  
- **配置方式**：  
  ```java
  @Bean
  @Scope(WebApplicationContext.SCOPE_APPLICATION)
  public GlobalCache globalCache() {
      return new GlobalCache();
  }
  ```

#### **(4) `websocket`**
- **特点**：  
  - 每个 WebSocket 会话创建一个实例。  
  - WebSocket 会话关闭时，实例被销毁。  
- **适用场景**：  
  - 实时通信场景（如聊天室消息处理）。  
- **配置方式**：  
  ```java
  @Bean
  @Scope(scopeName = "websocket", proxyMode = ScopedProxyMode.TARGET_CLASS)
  public ChatHandler chatHandler() {
      return new ChatHandler();
  }
  ```

---

### **4. 自定义作用域**
Spring 允许通过实现 `Scope` 接口定义自定义作用域（如线程级别作用域）。  
示例步骤：  
1. 实现 `org.springframework.beans.factory.config.Scope` 接口。  
2. 注册自定义作用域到容器：  
   ```java
   @Configuration
   public class CustomScopeConfig implements BeanFactoryPostProcessor {
       @Override
       public void postProcessBeanFactory(ConfigurableListableBeanFactory beanFactory) {
           beanFactory.registerScope("thread", new ThreadScope());
       }
   }
   ```
3. 使用自定义作用域：  
   ```java
   @Bean
   @Scope("thread")
   public ThreadLocalData threadLocalData() {
       return new ThreadLocalData();
   }
   ```

---

### **5. 作用域的选择与注意事项**
#### **如何选择作用域？**
- 优先使用 `singleton`，除非有明确需求（如多例、状态隔离）。  
- Web 作用域需确保应用运行在 Web 环境。  

#### **常见陷阱**
- **单例 Bean 依赖原型 Bean**：  
  若单例 Bean 注入原型 Bean，原型 Bean 只会初始化一次。  
  **解决方案**：  
  - 使用 `@Lookup` 注解（方法注入）。  
  - 通过 `Provider<T>` 延迟获取实例：  
    ```java
    @Autowired
    private Provider<PrototypeBean> prototypeBeanProvider;
    
    public void usePrototype() {
        PrototypeBean bean = prototypeBeanProvider.get();
    }
    ```

- **线程安全问题**：  
  `singleton` Bean 中避免使用可变状态，若需状态，考虑 `prototype` 或 `ThreadLocal`。

---

### **总结**
Spring Bean 的作用域机制提供了灵活的对象生命周期管理能力：  
| 作用域        | 适用场景                     | 生命周期管理            |
| ------------- | ---------------------------- | ----------------------- |
| `singleton`   | 无状态服务、资源共享         | 容器初始化到容器销毁    |
| `prototype`   | 有状态对象、避免线程安全问题 | 请求时创建，不跟踪销毁  |
| `request`     | HTTP 请求级别数据            | 请求开始到请求结束      |
| `session`     | 用户会话数据                 | 会话开始到会话过期      |
| `application` | 全局 Web 应用资源            | ServletContext 生命周期 |

合理选择作用域是构建高性能、高可维护性 Spring 应用的关键！







## Bean注入和xml注入最终得到了相同的效果，它们在底层是怎样做的

<img src="Java_Spring/image-20250305104011096.png" alt="image-20250305104011096" style="zoom:50%;" />

<img src="Java_Spring/image-20250305104037499.png" alt="image-20250305104037499" style="zoom:50%;" />









# SpringMVC

## MVC分层

<img src="Java_Spring/image-20250305104231893.png" alt="image-20250305104231893" style="zoom:50%;" />

## SpringMVC的处理流程

<img src="Java_Spring/1716791047520-ac0d9673-be0a-4005-8732-30bdedc8f1af.webp" alt="img" style="zoom: 77%;" />

<img src="Java_Spring/image-20250305104612374.png" alt="image-20250305104612374" style="zoom:50%;" />

Spring MVC 是 Spring 框架中用于构建 Web 应用的核心模块，其核心思想是 **MVC（Model-View-Controller）** 设计模式。以下是 Spring MVC 的完整请求处理流程，分为 **核心步骤** 和 **关键组件** 的协同工作：

---

### **1. 核心处理流程**
#### **整体流程概览**
1. **HTTP 请求到达 DispatcherServlet**  
   → 2. **请求映射到 Controller**  
   → 3. **Controller 处理请求**  
   → 4. **返回 Model 和 View 信息**  
   → 5. **视图渲染**  
   → 6. **响应返回客户端**

---

#### **详细步骤分解**

| 步骤                               | 流程描述                                                     | 关键组件                                              |
| ---------------------------------- | ------------------------------------------------------------ | ----------------------------------------------------- |
| **① 请求到达 `DispatcherServlet`** | 所有 HTTP 请求首先被前端控制器 `DispatcherServlet` 拦截（配置在 `web.xml` 或 `WebApplicationInitializer` 中）。 | `DispatcherServlet`                                   |
| **② 请求映射到处理器**             | `DispatcherServlet` 查询 **HandlerMapping**，根据 URL、参数、HTTP 方法等找到匹配的 **Controller 方法**（如 `@RequestMapping` 注解的方法）。 | `HandlerMapping`（如 `RequestMappingHandlerMapping`） |
| **③ 执行拦截器预处理**             | 若配置了 **HandlerInterceptor**，则执行 `preHandle()` 方法（如权限校验、日志记录）。 | `HandlerInterceptor`                                  |
| **④ 调用目标 Controller 方法**     | `DispatcherServlet` 通过 **HandlerAdapter** 调用 Controller 方法（如 `@Controller` 中的方法），处理请求参数绑定、数据验证等。 | `HandlerAdapter`（如 `RequestMappingHandlerAdapter`） |
| **⑤ 业务逻辑处理**                 | Controller 调用 Service 层处理业务逻辑，返回 **Model 数据** 和 **逻辑视图名**（或直接返回响应体）。 | `@Controller`, `@Service`                             |
| **⑥ 处理返回结果**                 | 若返回逻辑视图名，`DispatcherServlet` 通过 **ViewResolver** 解析为具体的 **View 对象**（如 JSP、Thymeleaf 模板）。<br>若返回 `@ResponseBody`，则直接序列化为 JSON/XML。 | `ViewResolver`, `HttpMessageConverter`                |
| **⑦ 执行拦截器后处理**             | 执行 `postHandle()` 方法（可修改 Model 或 View）。           | `HandlerInterceptor`                                  |
| **⑧ 视图渲染**                     | 将 Model 数据填充到 View 中，生成最终的 HTML/JSON/XML 响应。 | `View`（如 `InternalResourceView`）                   |
| **⑨ 完成处理**                     | 执行 `afterCompletion()` 方法（资源清理）。                  | `HandlerInterceptor`                                  |
| **⑩ 返回响应**                     | 响应通过 `DispatcherServlet` 返回客户端。                    | `DispatcherServlet`                                   |

---

### **2. 关键组件详解**
#### **(1) `DispatcherServlet`**
- **前端控制器**：作为中央调度器，协调所有组件处理请求。
- **配置位置**：通过 `web.xml` 或 Java 配置类（如 `AbstractAnnotationConfigDispatcherServletInitializer`）注册。

#### **(2) `HandlerMapping`**
- **职责**：根据请求信息（URL、请求头等）找到对应的处理器（Controller 方法）。
- **常用实现**：
  - `RequestMappingHandlerMapping`：处理 `@RequestMapping` 注解。
  - `BeanNameUrlHandlerMapping`：根据 Bean 名称匹配 URL（传统方式）。

#### **(3) `HandlerAdapter`**
- **职责**：实际调用 Controller 方法，处理参数绑定、返回值处理。
- **常用实现**：`RequestMappingHandlerAdapter`（支持 `@RequestMapping` 方法）。

#### **(4) `ViewResolver`**
- **职责**：将逻辑视图名（如 `"home"`）解析为具体的 `View` 对象。
- **常用实现**：
  - `InternalResourceViewResolver`：解析 JSP 页面（如 `/WEB-INF/views/home.jsp`）。
  - `ThymeleafViewResolver`：解析 Thymeleaf 模板。
  - `ContentNegotiatingViewResolver`：根据请求内容类型（Accept 头）选择视图。

#### **(5) `View`**
- **职责**：将 Model 数据渲染为最终响应（如 HTML、JSON）。
- **示例**：
  - `JstlView`：渲染 JSP。
  - `MappingJackson2JsonView`：返回 JSON 数据。

#### **(6) `HandlerInterceptor`**
- **拦截器**：在请求处理前后插入逻辑（如日志、权限校验）。
- **核心方法**：
  - `preHandle()`：Controller 方法执行前调用。
  - `postHandle()`：Controller 方法执行后、视图渲染前调用。
  - `afterCompletion()`：整个请求完成后调用。

---

### **3. 流程示例（代码片段）**
#### **(1) Controller 定义**
```java
@Controller
public class UserController {
    @GetMapping("/user/{id}")
    public String getUser(@PathVariable Long id, Model model) {
        User user = userService.getUserById(id);
        model.addAttribute("user", user);
        return "userDetail"; // 逻辑视图名
    }
}
```

#### **(2) ViewResolver 配置**
```java
@Configuration
@EnableWebMvc
public class WebConfig implements WebMvcConfigurer {
    @Bean
    public ViewResolver viewResolver() {
        InternalResourceViewResolver resolver = new InternalResourceViewResolver();
        resolver.setPrefix("/WEB-INF/views/");
        resolver.setSuffix(".jsp");
        return resolver;
    }
}
```

---

### **4. 高级扩展**
#### **(1) 异步请求处理**
- 使用 `@Async` 或返回 `DeferredResult`/`Callable` 实现异步处理。
- `DispatcherServlet` 释放请求线程，后台处理完成后返回响应。

#### **(2) 异常处理**
- **全局异常处理**：使用 `@ControllerAdvice` + `@ExceptionHandler` 捕获异常。
- **局部异常处理**：在 Controller 中定义 `@ExceptionHandler` 方法。

#### **(3) RESTful 支持**

- 使用 `@RestController`（等价于 `@Controller` + `@ResponseBody`）。
- 通过 `HttpMessageConverter` 自动序列化响应（如 Jackson 处理 JSON）。

---

### **5. 流程图解**
```mermaid
sequenceDiagram
    participant Client
    participant DispatcherServlet
    participant HandlerMapping
    participant HandlerAdapter
    participant Controller
    participant ViewResolver
    participant View

    Client->>DispatcherServlet: HTTP 请求
    DispatcherServlet->>HandlerMapping: 查询处理器
    HandlerMapping-->>DispatcherServlet: 返回 Handler
    DispatcherServlet->>HandlerAdapter: 调用处理器
    HandlerAdapter->>Controller: 执行方法
    Controller-->>HandlerAdapter: 返回 ModelAndView
    HandlerAdapter-->>DispatcherServlet: 返回结果
    DispatcherServlet->>ViewResolver: 解析视图
    ViewResolver-->>DispatcherServlet: 返回 View
    DispatcherServlet->>View: 渲染视图
    View-->>DispatcherServlet: 生成响应
    DispatcherServlet->>Client: 返回 HTTP 响应
```

---

### **总结**
Spring MVC 的请求处理流程通过高度解耦的组件协同工作，提供了灵活、可扩展的 Web 开发能力。掌握 `DispatcherServlet`、`HandlerMapping`、`ViewResolver` 等核心组件的职责，以及请求从接收到响应的完整链路，是构建高效 Spring Web 应用的基础。











## **HandlerMapping 和 HandlerAdapter 详解**

<img src="Java_Spring/1716791047520-ac0d9673-be0a-4005-8732-30bdedc8f1af.webp" alt="img" style="zoom: 77%;" />

在 Spring MVC 中，**HandlerMapping** 和 **HandlerAdapter** 是请求处理流程中的两个核心组件，分别负责 **请求映射** 和 **处理器适配**。它们协同工作，确保不同类型的控制器（Controller）能够被灵活调用。

---

### **1. HandlerMapping：请求到处理器的映射**
#### **职责**
- **将 HTTP 请求映射到具体的处理器（Handler）**，例如：
  - 基于 `@Controller` 和 `@RequestMapping` 注解的方法。
  - 实现 `Controller` 接口的类。
  - 处理静态资源的 `ResourceHttpRequestHandler`。

#### **常见实现**
| 实现类                         | 描述                                                         |
| ------------------------------ | ------------------------------------------------------------ |
| `RequestMappingHandlerMapping` | 处理 `@RequestMapping` 注解的控制器方法（默认使用）。        |
| `BeanNameUrlHandlerMapping`    | 根据 Bean 的名称匹配 URL（传统方式，如 `/user` 对应名为 `/user` 的 Bean）。 |
| `SimpleUrlHandlerMapping`      | 通过显式配置 URL 路径到处理器的映射（常用于静态资源）。      |

#### **工作流程**
1. `DispatcherServlet` 接收到请求后，遍历所有 `HandlerMapping`。
2. 第一个找到匹配请求的 `HandlerMapping` 返回对应的处理器（Handler）和执行链（含拦截器）。
3. 若未找到匹配，返回 404 错误。

#### **示例配置**
```xml
<!-- 传统 XML 配置 -->
<bean class="org.springframework.web.servlet.handler.BeanNameUrlHandlerMapping"/>
<bean name="/user" class="com.example.UserController"/>
```

---

### **2. HandlerAdapter：处理器的适配调用**
#### **职责**
- **统一调用不同类型的处理器**，屏蔽底层差异。
- **处理参数绑定、数据验证、返回值解析**（如生成 `ModelAndView` 或直接写入响应）。

#### **常见实现**
| 实现类                           | 支持的处理器类型                                             |
| -------------------------------- | ------------------------------------------------------------ |
| `RequestMappingHandlerAdapter`   | 处理 `@Controller` 中 `@RequestMapping` 注解的方法（默认使用）。 |
| `HttpRequestHandlerAdapter`      | 处理 `HttpRequestHandler` 接口实现（如静态资源处理）。       |
| `SimpleControllerHandlerAdapter` | 处理旧的 `Controller` 接口实现（如 `implements Controller`）。 |

#### **工作流程**
1. `DispatcherServlet` 根据 `HandlerMapping` 返回的处理器（Handler），遍历所有 `HandlerAdapter`。
2. 第一个支持该处理器类型的 `HandlerAdapter` 被选中。
3. `HandlerAdapter` 执行处理器，处理参数绑定，并返回 `ModelAndView`（或直接写响应）。

#### **核心方法**
```java
public interface HandlerAdapter {
    boolean supports(Object handler); // 是否支持该处理器
    ModelAndView handle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception;
}
```

---

### **3. 协作流程示例**
以 `@RequestMapping` 注解方法为例：
1. **请求映射**：`RequestMappingHandlerMapping` 根据 URL 和方法匹配到 `@GetMapping("/user")`。
2. **适配调用**：`RequestMappingHandlerAdapter` 调用该方法，处理参数（如 `@RequestParam`），执行业务逻辑，并解析返回值。
3. **返回结果**：若方法返回 `String`（视图名），`HandlerAdapter` 将其封装为 `ModelAndView`；若返回 `@ResponseBody`，则直接序列化响应。

---

### **4. 对比总结**
| 组件               | 核心职责                         | 典型实现                       | 场景示例                    |
| ------------------ | -------------------------------- | ------------------------------ | --------------------------- |
| **HandlerMapping** | 将请求映射到处理器               | `RequestMappingHandlerMapping` | 处理 `@RequestMapping` 方法 |
| **HandlerAdapter** | 适配调用处理器，处理参数和返回值 | `RequestMappingHandlerAdapter` | 调用注解驱动的控制器方法    |

---

### **5. 常见问题**
#### **Q1：为什么需要 HandlerAdapter？**
- **解耦设计**：不同处理器（如注解方法、接口实现）的调用方式不同，`HandlerAdapter` 通过适配器模式统一调用逻辑，避免 `DispatcherServlet` 与具体处理器耦合。

#### **Q2：如何扩展自定义处理器？**
1. 实现自定义 `HandlerMapping` 和 `HandlerAdapter`。
2. 注册到 Spring 容器：
   ```java
   @Configuration
   public class CustomMvcConfig implements WebMvcConfigurer {
       @Override
       public void configureHandlerAdapters(List<HandlerAdapter> adapters) {
           adapters.add(new CustomHandlerAdapter());
       }
   
       @Override
       public void configureHandlerMappings(List<HandlerMapping> mappings) {
           mappings.add(new CustomHandlerMapping());
       }
   }
   ```

#### **Q3：Spring Boot 中如何自动配置这些组件？**
- **默认配置**：Spring Boot 自动注册 `RequestMappingHandlerMapping` 和 `RequestMappingHandlerAdapter`（通过 `WebMvcAutoConfiguration`）。
- **覆盖配置**：通过 `@Configuration` + `WebMvcConfigurer` 自定义。

---

### **总结**
- **HandlerMapping** 是请求的“导航员”，负责找到正确的处理器。
- **HandlerAdapter** 是处理器的“执行者”，负责统一调用逻辑。  
两者共同支撑了 Spring MVC 的灵活性，使其能够无缝集成多种控制器类型（注解、接口、RESTful 等）。













# SpringBoot

https://xiaolincoding.com/interview/spring.html#springboot

## springBoot介绍

### **1. Spring Boot 是什么？**
Spring Boot 是 **Spring 框架的一个子项目**，它简化了 Spring 应用的开发，让开发者可以**快速创建**基于 Spring 的独立应用。Spring Boot 主要有以下特性：
- **简化 Spring 配置**：提供 **自动配置**（AutoConfiguration），无需手动编写 XML 或 Java 配置。
- **内置 Web 服务器**：集成 **Tomcat、Jetty、Undertow**，可以直接运行。
- **无侵入性**：Spring Boot 约定优于配置，**不影响现有的 Spring 代码**。
- **生产级别特性**：提供 **监控（Actuator）**、**健康检查**、**日志**等功能。

Spring Boot 适用于：
- **企业级微服务架构**
- **RESTful API 开发**
- **后台管理系统**
- **Spring Cloud 微服务体系**

---

### **2. Spring Boot 核心特性**
#### **（1）自动配置（AutoConfiguration）**
Spring Boot 提供 **自动配置**，无需手动编写 `@Configuration`，例如：
```java
@SpringBootApplication
public class MyApplication {
    public static void main(String[] args) {
        SpringApplication.run(MyApplication.class, args);
    }
}
```

- `@SpringBootApplication`：是 `@Configuration`、`@EnableAutoConfiguration`、`@ComponentScan` 的组合注解。
- `SpringApplication.run()`：启动 Spring Boot 应用。

#### **（2）内置 Web 服务器**
Spring Boot 内置 **Tomcat**，可以直接运行：
```java
@RestController
public class HelloController {
    @GetMapping("/hello")
    public String hello() {
        return "Hello, Spring Boot!";
    }
}
```
启动后，访问 `http://localhost:8080/hello`，即可看到 `Hello, Spring Boot!`。

#### **（3）零配置 Spring MVC**
Spring Boot 默认启用 **Spring MVC**，无需额外配置：
- **自动加载 `DispatcherServlet`**
- **自动注册 `@RestController`、`@RequestMapping`**
- **支持 JSON 返回（默认使用 Jackson）**

#### **（4）Spring Boot Starters**
Spring Boot 通过 **Starter 依赖** 快速引入功能：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-web</artifactId>
</dependency>
```
常见 Starters：
| Starter                        | 功能                       |
| ------------------------------ | -------------------------- |
| `spring-boot-starter-web`      | Web 开发（内置 Tomcat）    |
| `spring-boot-starter-data-jpa` | 数据库 JPA 操作            |
| `spring-boot-starter-security` | Spring Security 认证       |
| `spring-boot-starter-test`     | 测试框架（JUnit、MockMVC） |

#### **（5）Spring Boot 配置**
Spring Boot 通过 `application.properties` 或 `application.yml` 进行配置：
```yaml
server:
  port: 8081  # 修改端口
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/mydb
    username: root
    password: 123456
```

#### **（6）Actuator 监控**
Spring Boot 提供 **监控端点**，如：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```
访问 `http://localhost:8080/actuator/health` 获取健康状态。

---

### **3. Spring Boot Web 开发**
#### **（1）创建 RESTful API**
```java
@RestController
@RequestMapping("/api")
public class UserController {
    @GetMapping("/user")
    public User getUser() {
        return new User("Alice", 25);
    }
}
```

#### **（2）返回 JSON**
Spring Boot 默认使用 **Jackson** 处理 JSON：
```java
@Data
@AllArgsConstructor
public class User {
    private String name;
    private int age;
}
```

#### **（3）参数校验**
```java
@PostMapping("/user")
public ResponseEntity<?> createUser(@Valid @RequestBody User user) {
    return ResponseEntity.ok(user);
}
```
使用 `@Valid` 自动校验请求参数。

---

### **4. Spring Boot 数据库操作**
#### **（1）集成 Spring Data JPA**
引入 JPA 依赖：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-jpa</artifactId>
</dependency>
```
配置 `application.yml`：
```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/mydb
    username: root
    password: 123456
  jpa:
    hibernate:
      ddl-auto: update
```
创建实体：
```java
@Entity
@Data
public class User {
    @Id @GeneratedValue
    private Long id;
    private String name;
    private int age;
}
```
创建 `JpaRepository`：
```java
@Repository
public interface UserRepository extends JpaRepository<User, Long> {
    List<User> findByName(String name);
}
```
在 `Service` 层调用：
```java
@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;
}
```

---

### **5. Spring Boot 事务管理**
Spring Boot 通过 `@Transactional` 管理事务：
```java
@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;

    @Transactional
    public void updateUser(Long id, String name) {
        User user = userRepository.findById(id).orElseThrow();
        user.setName(name);
        userRepository.save(user);
    }
}
```

---

### **6. Spring Boot 安全**
#### **（1）集成 Spring Security**
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```
默认用户：
```log
Using generated security password: 83a2f93d-4b42-4c3b-98d4-ef3b72e942e1
```
#### **（2）自定义用户认证**
```java
@Configuration
public class SecurityConfig extends WebSecurityConfigurerAdapter {
    @Override
    protected void configure(HttpSecurity http) throws Exception {
        http.authorizeRequests()
            .anyRequest().authenticated()
            .and().formLogin()
            .and().httpBasic();
    }
}
```

---

### **7. Spring Boot 微服务**
Spring Boot 可以与 Spring Cloud 结合，实现 **微服务架构**：
- **服务注册中心**（Eureka）
- **网关（Spring Cloud Gateway）**
- **分布式配置中心（Spring Cloud Config）**
- **服务熔断（Hystrix）**

#### **（1）Eureka 注册中心**
```xml
<dependency>
    <groupId>org.springframework.cloud</groupId>
    <artifactId>spring-cloud-starter-netflix-eureka-server</artifactId>
</dependency>
```
```java
@EnableEurekaServer
@SpringBootApplication
public class EurekaApplication {
    public static void main(String[] args) {
        SpringApplication.run(EurekaApplication.class, args);
    }
}
```

---

### **8. 总结**
| 特性       | 说明                       |
| ---------- | -------------------------- |
| 自动配置   | `@EnableAutoConfiguration` |
| 内置服务器 | Tomcat、Jetty、Undertow    |
| Web 开发   | Spring MVC 默认支持        |
| 数据访问   | JPA、JDBC、Redis           |
| 安全       | Spring Security            |
| 监控       | Spring Boot Actuator       |
| 微服务     | Spring Cloud 兼容          |

Spring Boot 是 **现代 Java 开发的主流框架**，适用于 **Web 应用、微服务、企业应用**，如果你正在学习或使用 Spring Boot，可以深入了解 **Spring Cloud、Spring Security、Spring Data** 等模块。 🚀







## SpringBoot用到哪些设计模式？

<img src="Java_Spring/image-20250305110451631.png" alt="image-20250305110451631" style="zoom:50%;" />

## SpringBoot中的约定大于配置

**约定大于配置（Convention over Configuration, CoC）** 是 Spring Boot 的核心理念之一，意思是 **提供合理的默认配置，减少开发者的手动配置工作**。开发者只需要关注业务逻辑，而不必花费大量时间去配置框架。  

### **具体表现：**
1. **默认包扫描**  
   - `@SpringBootApplication` 默认会扫描 **启动类所在包及其子包**，无需额外配置 `@ComponentScan`。
   ```java
   @SpringBootApplication
   public class MyApplication {
       public static void main(String[] args) {
           SpringApplication.run(MyApplication.class, args);
       }
   }
   ```
   只要 `Controller/Service/Repository` 在 **同一包或子包** 下，就会被自动扫描。

2. **自动配置（AutoConfiguration）**  
   - Spring Boot 提供 **starter 依赖**，自动加载常见组件，无需手动配置。
   - 例如，引入 `spring-boot-starter-web`，Spring Boot 会：
     - 自动引入 **Tomcat**
     - 自动注册 **Spring MVC**
     - 自动配置 **Jackson 解析 JSON**
   ```xml
   <dependency>
       <groupId>org.springframework.boot</groupId>
       <artifactId>spring-boot-starter-web</artifactId>
   </dependency>
   ```

3. **默认数据库配置**  
   - 如果应用中包含 **Spring Data JPA 依赖**，且 **类路径下存在 H2 或 MySQL 驱动**，Spring Boot 会自动：
     - 配置 **默认数据源**
     - 配置 **JPA 实体管理**
     - 配置 **事务管理**
   ```yaml
   spring:
     datasource:
       url: jdbc:mysql://localhost:3306/test
       username: root
       password: 123456
   ```

4. **静态资源路径默认约定**
   - Spring Boot 默认会将 `/static`、`/public`、`/resources` 目录下的文件作为 **静态资源** 提供访问，无需配置：
   ```
   src/main/resources/static/index.html
   ```
   直接访问 `http://localhost:8080/index.html` 即可。

### **总结**
Spring Boot **减少了 XML 和 Java 配置**，开发者只需要遵循约定，即可快速构建应用。如果需要自定义配置，也可以在 `application.yml` 或 Java 配置类中手动修改默认行为。这就是 **“约定大于配置”** 的核心思想。 🚀









## SpringBoot的项目结构是怎么样的？

https://xiaolincoding.com/interview/spring.html#springboot的项目结构是怎么样的

<img src="Java_Spring/1721712159282-79195670-9acf-4bfb-93b1-47d089a4bc1c.png" alt="img" style="zoom: 67%;" />











## **Spring Boot 的自动装配**

<img src="Java_Spring/image-20250305111009637.png" alt="image-20250305111009637" style="zoom:50%;" />

### **1. 什么是自动装配？**
Spring Boot 的 **自动装配（AutoConfiguration）** 是其核心特性之一，它的作用是**根据 classpath 中的依赖和应用的环境，自动配置 Spring 组件**，让开发者**无需手动配置 Bean**，即可快速搭建应用。

### **2. 自动装配的实现方式**

Spring Boot 主要依赖 `@EnableAutoConfiguration` 注解来实现自动装配：
```java
@SpringBootApplication  // 组合注解，包含 @EnableAutoConfiguration
public class MyApplication {
    public static void main(String[] args) {
        SpringApplication.run(MyApplication.class, args);
    }
}
```
其中：
- `@SpringBootApplication` 组合了 `@EnableAutoConfiguration`，开启自动装配机制。
- `SpringApplication.run()` 方法会触发 **Spring Boot 自动配置流程**。

---

### **3. 自动装配的原理**
Spring Boot 的自动装配主要基于 **SpringFactoriesLoader** 机制，即：
1. **读取 `spring.factories` 配置文件**
   - Spring Boot 会在 `classpath:/META-INF/spring.factories` 文件中找到所有可用的 **自动配置类（AutoConfiguration Classes）**。
   - 这些类通常位于 `spring-boot-autoconfigure` 包中。
   - 例如：
     ```properties
     org.springframework.boot.autoconfigure.EnableAutoConfiguration=\
     org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration,\
     org.springframework.boot.autoconfigure.web.servlet.WebMvcAutoConfiguration
     ```

2. **通过 `SpringFactoriesLoader.loadFactoryNames()` 加载自动配置类**
   - `SpringFactoriesLoader` 会读取 `spring.factories`，并实例化配置类。

3. **使用 `@Conditional` 进行条件匹配**
   - 每个自动配置类都会使用 `@Conditional` 相关注解，只有当满足条件时，才会被真正加载。
   - 例如：
     ```java
     @Configuration
     @ConditionalOnClass(DataSource.class) // 只有 classpath 里有 DataSource 才加载
     public class DataSourceAutoConfiguration {
         @Bean
         @ConditionalOnMissingBean
         public DataSource dataSource() {
             return new HikariDataSource();
         }
     }
     ```
   - `@ConditionalOnClass`：仅在 classpath 存在指定类时才生效。
   - `@ConditionalOnMissingBean`：仅在 Spring 容器**未定义该 Bean** 时才创建默认 Bean。

---

### **4. 自动装配示例**
#### **示例 1：Spring Boot 自动配置 Web 服务器**
如果项目引入 `spring-boot-starter-web` 依赖：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-web</artifactId>
</dependency>
```
Spring Boot 会自动：
- 配置 **嵌入式 Tomcat**
- 配置 **Spring MVC**
- 配置 **Jackson 处理 JSON**
- 加载 `WebMvcAutoConfiguration` 自动配置类

#### **示例 2：Spring Boot 自动配置数据库**
如果项目引入 `spring-boot-starter-data-jpa` 依赖：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-jpa</artifactId>
</dependency>
```
Spring Boot 会：
- 检测 classpath 是否包含 **数据库驱动（如 MySQL、H2）**
- 加载 `DataSourceAutoConfiguration` 进行数据库配置
- 如果未手动配置 `DataSource`，默认使用 **HikariCP 连接池**

---

### **5. 如何自定义自动装配？**
如果默认的自动配置不符合需求，可以：
1. **排除某个自动配置类**
   ```java
   @SpringBootApplication(exclude = DataSourceAutoConfiguration.class)
   public class MyApplication { ... }
   ```
2. **定义自定义配置**
   ```java
   @Configuration
   public class MyCustomConfig {
       @Bean
       public DataSource customDataSource() {
           return new HikariDataSource();
       }
   }
   ```
3. **使用 `@Conditional` 自定义自动配置**
   ```java
   @Configuration
   @ConditionalOnProperty(name = "my.custom.config.enabled", havingValue = "true")
   public class MyAutoConfig {
       @Bean
       public MyService myService() {
           return new MyService();
       }
   }
   ```
   - 只有 `application.yml` 里 `my.custom.config.enabled=true` 时才会生效。

---

### **6. 总结**
| 机制                       | 作用                      |
| -------------------------- | ------------------------- |
| `@EnableAutoConfiguration` | 启用 Spring Boot 自动装配 |
| `spring.factories`         | 定义自动配置类            |
| `SpringFactoriesLoader`    | 读取并加载自动配置        |
| `@Conditional`             | 根据条件决定是否生效      |
| `exclude = {}`             | 手动排除自动配置          |

Spring Boot 的自动装配**极大简化了 Spring 应用的配置工作**，让开发者专注于业务逻辑，而无需手动编写繁琐的 Spring XML 或 Java 配置。🚀





## @SpringBootApplication

<img src="Java_Spring/1719493065090-4ce24f82-8f39-4aa6-b399-671e68e9c18f.png" alt="img" style="zoom: 50%;" />

### **`@SpringBootApplication` 注解详解**

`@SpringBootApplication` 是 Spring Boot 的核心注解之一，它是一个**组合注解**，用于简化 Spring Boot 应用的配置，通常标注在**主应用类**上。

---

### **1. `@SpringBootApplication` 的组成**

```java
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@Inherited
@SpringBootConfiguration
@EnableAutoConfiguration
@ComponentScan
public @interface SpringBootApplication {
    ...
}
```
可以看到，`@SpringBootApplication` 其实是由 **三个核心注解** 组合而成：
1. `@SpringBootConfiguration` —— **标识该类是一个 Spring Boot 配置类**
2. `@EnableAutoConfiguration` —— **启用自动配置**
3. `@ComponentScan` —— **自动扫描 Spring 组件（`@Component`、`@Service`、`@Controller`、`@Repository`）**

---

### **2. `@SpringBootApplication` 内部的注解解析**

#### **2.1 `@SpringBootConfiguration`**

`@SpringBootConfiguration` 继承了 `@Configuration`，作用是**声明当前类是一个 Spring Boot 配置类**：
```java
@Target(ElementType.TYPE)
@Retention(RetentionPolicy.RUNTIME)
@Documented
@Configuration
public @interface SpringBootConfiguration {
}
```
等价于：
```java
@Configuration
public class MyApplicationConfig {
    @Bean
    public MyBean myBean() {
        return new MyBean();
    }
}
```
在 Spring Boot 应用中，`@SpringBootApplication` 代替了传统的 `@Configuration`。

---

#### **2.2 `@EnableAutoConfiguration`**

**作用**：Spring Boot **根据 classpath 里的依赖自动配置 Bean**，减少 XML 和 Java 配置的工作量。

**工作原理**：
1. 读取 `META-INF/spring.factories` 文件，查找 `EnableAutoConfiguration` 相关的自动配置类：
   ```properties
   org.springframework.boot.autoconfigure.EnableAutoConfiguration=\
   org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration,\
   org.springframework.boot.autoconfigure.web.servlet.WebMvcAutoConfiguration
   ```
2. **SpringFactoriesLoader 机制** 加载这些自动配置类。
3. **使用 `@Conditional` 进行条件判断**，决定是否应用该配置。

**示例**：
如果应用引入了 `spring-boot-starter-web` 依赖：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-web</artifactId>
</dependency>
```
Spring Boot 自动加载：
- `WebMvcAutoConfiguration` 配置 Spring MVC
- `DispatcherServletAutoConfiguration` 配置 `DispatcherServlet`
- `JacksonAutoConfiguration` 配置 JSON 解析

**手动排除自动配置**
如果不希望某个自动配置生效，可以使用 `exclude`：
```java
@SpringBootApplication(exclude = {DataSourceAutoConfiguration.class})
public class MyApplication {
}
```

---

#### **2.3 `@ComponentScan`**

`@ComponentScan` 作用是**自动扫描并注册 Spring 组件**：
- `@Component`
- `@Controller`
- `@Service`
- `@Repository`

默认扫描 **主类所在包及其子包**：
```java
@SpringBootApplication
public class MyApplication {
}
```
等价于：
```java
@ComponentScan(basePackages = "com.example")
public class MyApplication {
}
```

**自定义扫描包**
如果希望扫描其他包：
```java
@ComponentScan(basePackages = {"com.example.service", "com.example.dao"})
```

---

### **3. `@SpringBootApplication` 的参数**

`@SpringBootApplication` 提供了多个可配置的参数，主要包括：

#### **3.1 `exclude` & `excludeName`**

- `exclude`：用于排除指定的自动配置类
- `excludeName`：基于类名字符串排除自动配置类

**示例**
```java
@SpringBootApplication(exclude = {DataSourceAutoConfiguration.class})
```
或：
```java
@SpringBootApplication(excludeName = {"org.springframework.boot.autoconfigure.jdbc.DataSourceAutoConfiguration"})
```

---

#### **3.2 `scanBasePackages` & `scanBasePackageClasses`**

用于**自定义扫描的基础包**，与 `@ComponentScan` 类似。

**示例**
```java
@SpringBootApplication(scanBasePackages = {"com.example.service", "com.example.repository"})
```
或：
```java
@SpringBootApplication(scanBasePackageClasses = {MyService.class, MyRepository.class})
```
如果 `MyService` 在 `com.example.service`，Spring 会扫描 `com.example.service` 及其子包。

---

### **4. `@SpringBootApplication` 使用示例**

#### **4.1 标准 Spring Boot 启动类**

```java
@SpringBootApplication
public class MyApplication {
    public static void main(String[] args) {
        SpringApplication.run(MyApplication.class, args);
    }
}
```
这会：
- **自动扫描当前包** (`com.example`)
- **加载自动配置**
- **启动 Spring Boot 应用**

---

#### **4.2 自定义扫描路径**

```java
@SpringBootApplication(scanBasePackages = "com.example.custom")
public class MyApplication {
}
```
这样 `com.example.custom` 包下的组件会被扫描。

---

#### **4.3 排除特定的自动配置**

如果我们不希望 Spring Boot 自动配置数据库：
```java
@SpringBootApplication(exclude = {DataSourceAutoConfiguration.class})
public class MyApplication {
}
```
这样 Spring Boot 不会默认创建 `DataSource`。

---

### **5. 总结**

| 组件                       | 作用                                                   |
| -------------------------- | ------------------------------------------------------ |
| `@SpringBootApplication`   | Spring Boot 应用的入口，组合多个核心注解               |
| `@SpringBootConfiguration` | 标识该类为 Spring Boot 配置类（继承 `@Configuration`） |
| `@EnableAutoConfiguration` | 启用自动配置，Spring Boot 根据依赖自动配置 Bean        |
| `@ComponentScan`           | 自动扫描 `@Component`、`@Service`、`@Controller`       |

### **6. `@SpringBootApplication` 能不能替换？**

如果不使用 `@SpringBootApplication`，可以手动组合：
```java
@Configuration
@EnableAutoConfiguration
@ComponentScan(basePackages = "com.example")
public class MyApplication {
}
```
但 `@SpringBootApplication` 提供了更简洁的方式，使 Spring Boot 开发更加高效。🚀







## 写过SpringBoot starter吗?

> https://xiaolincoding.com/interview/spring.html#写过springboot-starter吗

## Spring Boot 启动器（Starter）

<img src="Java_Spring/image-20250305111742461.png" alt="image-20250305111742461" style="zoom:50%;" />

### **1. 什么是 Spring Boot Starter？**

Spring Boot **启动器（Starter）** 是 **Spring Boot 官方或第三方提供的一组依赖集合**，用于**简化项目依赖管理**，帮助开发者快速引入特定的功能。例如：
- `spring-boot-starter-web` 适用于 **Web 应用**
- `spring-boot-starter-data-jpa` 适用于 **JPA 数据访问**
- `spring-boot-starter-security` 适用于 **Spring Security**

**核心作用**：
1. **简化依赖管理**：只需引入一个 Starter，而不必手动配置多个相关依赖。
2. **自动装配支持**：Starter 通常和 **自动配置（AutoConfiguration）** 结合使用，实现开箱即用。
3. **减少冲突**：Starter 选择了一组兼容的依赖，避免版本冲突。

---

### **2. Spring Boot 官方 Starter**

Spring Boot 官方提供了一系列 Starter，主要分为 **核心 Starter**、**Web Starter**、**数据访问 Starter**、**安全 Starter**、**消息 Starter** 和 **测试 Starter** 等类别。

#### **2.1 核心 Starter**

| Starter                        | 作用                                           |
| ------------------------------ | ---------------------------------------------- |
| `spring-boot-starter`          | **核心 Starter**，包含自动配置、日志等基础组件 |
| `spring-boot-starter-logging`  | **日志 Starter**，默认使用 SLF4J + Logback     |
| `spring-boot-starter-actuator` | **监控与管理**（Actuator 端点）                |

**示例**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter</artifactId>
</dependency>
```

---

#### **2.2 Web 相关 Starter**

| Starter                          | 作用                                              |
| -------------------------------- | ------------------------------------------------- |
| `spring-boot-starter-web`        | **构建 Web 应用**（Spring MVC、Tomcat）           |
| `spring-boot-starter-webflux`    | **构建响应式 Web 应用**（Spring WebFlux + Netty） |
| `spring-boot-starter-thymeleaf`  | **支持 Thymeleaf 模板引擎**                       |
| `spring-boot-starter-freemarker` | **支持 FreeMarker 模板引擎**                      |
| `spring-boot-starter-jersey`     | **支持 Jersey 作为 RESTful 框架**                 |

**示例（Web 应用）**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-web</artifactId>
</dependency>
```
- **包含**：
  - `Spring MVC`
  - `Tomcat`
  - `Jackson`（JSON 解析）

---

#### **2.3 数据访问 Starter**

| Starter                                  | 作用                                        |
| ---------------------------------------- | ------------------------------------------- |
| `spring-boot-starter-jdbc`               | **JDBC 数据库访问**（默认 HikariCP 连接池） |
| `spring-boot-starter-data-jpa`           | **Spring Data JPA**（集成 Hibernate）       |
| `spring-boot-starter-data-mongodb`       | **MongoDB 访问支持**                        |
| `spring-boot-starter-data-redis`         | **Redis 访问支持**                          |
| `spring-boot-starter-data-elasticsearch` | **Elasticsearch 访问支持**                  |
| `spring-boot-starter-data-cassandra`     | **Cassandra 访问支持**                      |

**示例（使用 JPA 访问数据库）**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-data-jpa</artifactId>
</dependency>
```
- **包含**：
  - `Spring Data JPA`
  - `Hibernate`
  - `HikariCP`（默认数据库连接池）

---

#### **2.4 安全 Starter**

| Starter                                      | 作用                           |
| -------------------------------------------- | ------------------------------ |
| `spring-boot-starter-security`               | **Spring Security 认证和授权** |
| `spring-boot-starter-oauth2-client`          | **OAuth2 客户端**              |
| `spring-boot-starter-oauth2-resource-server` | **OAuth2 资源服务器**          |

**示例（Spring Security）**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```
- 默认情况下，Spring Security 会**启用身份验证**，默认用户是 `user`，密码存储在日志中。

---

#### **2.5 消息 Starter**

| Starter                       | 作用                            |
| ----------------------------- | ------------------------------- |
| `spring-boot-starter-mail`    | **邮件发送支持**                |
| `spring-boot-starter-amqp`    | **RabbitMQ 支持**               |
| `spring-boot-starter-kafka`   | **Kafka 支持**                  |
| `spring-boot-starter-artemis` | **JMS（ActiveMQ Artemis）支持** |

**示例（使用 RabbitMQ）**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-amqp</artifactId>
</dependency>
```

---

#### **2.6 测试 Starter**

| Starter                        | 作用                             |
| ------------------------------ | -------------------------------- |
| `spring-boot-starter-test`     | **Spring Boot 测试环境**         |
| `spring-boot-starter-data-jpa` | **包含 H2 数据库，用于测试 JPA** |

**示例（Spring Boot 测试）**：
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-test</artifactId>
    <scope>test</scope>
</dependency>
```
- **包含**：
  - `JUnit 5`
  - `Mockito`
  - `Spring Test`

---

### **3. 第三方 Starter**

除了官方提供的 Starter，很多第三方框架也提供了 Spring Boot Starter，例如：
| Starter                       | 作用                         |
| ----------------------------- | ---------------------------- |
| `mybatis-spring-boot-starter` | **MyBatis 框架**             |
| `dubbo-spring-boot-starter`   | **Apache Dubbo 分布式服务**  |
| `zipkin-spring-boot-starter`  | **分布式链路追踪（Zipkin）** |
| `quartz-spring-boot-starter`  | **Quartz 任务调度**          |

**示例（使用 MyBatis）**：
```xml
<dependency>
    <groupId>org.mybatis.spring.boot</groupId>
    <artifactId>mybatis-spring-boot-starter</artifactId>
    <version>2.2.0</version>
</dependency>
```

---

### **4. 自定义 Starter**

如果你需要为自己的项目创建一个 **Spring Boot Starter**，可以遵循以下步骤：

#### **4.1 创建 Starter 项目**

```java
@Configuration
@ConditionalOnClass(MyService.class)
@EnableConfigurationProperties(MyProperties.class)
public class MyStarterAutoConfiguration {
    @Bean
    @ConditionalOnMissingBean
    public MyService myService() {
        return new MyService();
    }
}
```

#### **4.2 在 `spring.factories` 注册**

在 `src/main/resources/META-INF/spring.factories`：
```properties
org.springframework.boot.autoconfigure.EnableAutoConfiguration=com.example.MyStarterAutoConfiguration
```

---

### **5. 总结**

| 类型       | 常见 Starter                                                 |
| ---------- | ------------------------------------------------------------ |
| **核心**   | `spring-boot-starter`，`spring-boot-starter-logging`         |
| **Web**    | `spring-boot-starter-web`，`spring-boot-starter-webflux`     |
| **数据库** | `spring-boot-starter-data-jpa`，`spring-boot-starter-jdbc`，`spring-boot-starter-data-mongodb` |
| **安全**   | `spring-boot-starter-security`，`spring-boot-starter-oauth2-client` |
| **消息**   | `spring-boot-starter-mail`，`spring-boot-starter-amqp`，`spring-boot-starter-kafka` |
| **测试**   | `spring-boot-starter-test`                                   |
| **第三方** | `mybatis-spring-boot-starter`，`dubbo-spring-boot-starter`   |

Spring Boot Starter **极大简化了依赖管理**，让开发者可以**专注于业务逻辑**，而不需要手动管理大量依赖。🚀













## springboot 开启事务？

<img src="Java_Spring/image-20250305111914920.png" alt="image-20250305111914920" style="zoom:50%;" />



















# Mybatis

[#](https://xiaolincoding.com/interview/spring.html#与传统的jdbc相比-mybatis的优点)

<img src="Java_Spring/image-20250305111959689.png" alt="image-20250305111959689" style="zoom:50%;" />



##  如果项目中要用到原生的mybatis去查询，该怎样写？

https://xiaolincoding.com/interview/spring.html#如果项目中要用到原生的mybatis去查询-该怎样写

<img src="Java_Spring/image-20250305112101606.png" alt="image-20250305112101606" style="zoom:50%;" />







## Mybatis里的 # 和 $ 的区别？

<img src="Java_Spring/image-20250305112146400.png" alt="image-20250305112146400" style="zoom:50%;" />



## MybatisPlus和Mybatis的区别？

<img src="Java_Spring/image-20250305112209049.png" alt="image-20250305112209049" style="zoom:50%;" />



















# SpringCloud

[#](https://xiaolincoding.com/interview/spring.html#了解springcloud吗-说一下他和springboot的区别)

没学





# spring 启动的时候，发生了什么

## Spring 启动过程概述

Spring 框架的启动过程包含多个重要的步骤，其中大多数都与 Spring 容器的初始化、Bean 的加载和依赖注入等相关。以下是 Spring 启动时的一般流程：

### 1. 启动类和 `main` 方法

Spring 应用的启动通常从 `main` 方法开始，通常是通过一个类（如 `@SpringBootApplication` 注解的类）来启动。

```java
public static void main(String[] args) {
    SpringApplication.run(Application.class, args);
}
```

`SpringApplication.run()` 方法是 Spring Boot 应用的核心启动方法。它负责启动 Spring 容器并初始化所有必要的组件。

### 2. 创建 SpringApplication 实例

当 `SpringApplication.run()` 被调用时，`SpringApplication` 类会初始化并开始执行启动过程。它的任务是：

- 设置必要的配置环境（例如配置文件、命令行参数等）。
- 启动 Spring 容器（即 ApplicationContext）。
- 配置并加载相关的 Bean 定义。

### 3. 配置 Environment

Spring 会初始化 `Environment`，这是一个用于存储应用配置信息的对象。

例如，`application.properties` 或 `application.yml` 文件中的配置都会被加载到 `Environment` 中。这个阶段，Spring 会处理默认的配置并覆盖开发者自定义的配置。

### 4. 初始化 ApplicationContext

Spring Boot 使用 `GenericWebApplicationContext` 或 `AnnotationConfigApplicationContext` 来初始化 `ApplicationContext`。`ApplicationContext` 是 Spring 容器的核心，它负责管理应用中的 Bean 生命周期。

- **加载配置类**：Spring 会读取配置类（通过注解标记的类），并使用 Java 配置来初始化 Bean。
- **组件扫描**：通过 `@ComponentScan` 注解，Spring 会扫描指定包下的类，将其中的 Bean 加载到上下文中，进行依赖注入。
- **自动配置**：如果使用 Spring Boot 的自动配置特性（通过 `@EnableAutoConfiguration` 或 `@SpringBootApplication`），Spring 会根据应用的依赖和配置自动提供合理的默认配置。比如，应用如果有 `spring-boot-starter-web` 依赖，Spring 会自动配置 Tomcat 服务器和相关的 Web 环境。

### 5. 创建和初始化 Bean

在应用上下文初始化后，Spring 开始创建 Bean，并根据定义的规则（如懒加载、单例模式等）管理 Bean 的生命周期。

- **依赖注入**：Spring 会检查每个 Bean 的依赖项，并使用反射机制自动注入需要的依赖。
- **初始化方法**：如果某个 Bean 定义了初始化方法（通过 `@PostConstruct` 注解标记的），Spring 会在创建完 Bean 后调用这些方法进行初始化。

### 6. 执行 `CommandLineRunner` 和 `ApplicationRunner`

`CommandLineRunner` 和 `ApplicationRunner` 是 Spring Boot 提供的两个接口，可以用于在 Spring 应用启动完成后执行一些额外的逻辑。

- `CommandLineRunner`：它的 `run(String... args)` 方法会在 Spring Boot 应用启动并且上下文加载完毕之后执行，且接受命令行参数。
- `ApplicationRunner`：与 `CommandLineRunner` 类似，区别在于它的 `run(ApplicationArguments args)` 方法可以获得更丰富的命令行参数。

这两个接口的实现类会在 Spring Boot 启动完成后被调用，通常用于执行一些初始化操作或启动时的自定义逻辑。

### 7. 启动 Web 环境（如果是 Web 应用）

对于 Web 应用，Spring Boot 会自动启动嵌入式 Web 服务器（如 Tomcat、Jetty 或 Undertow）。Spring Boot 默认会使用嵌入式 Tomcat，但也可以根据需求更换为其他 Web 服务器。

- **初始化 Servlet 容器**：Spring Boot 会初始化嵌入式的 Servlet 容器，并注册相关的 Servlet，如 `DispatcherServlet`，它是 Spring MVC 的核心，负责处理 HTTP 请求。
- **Web 配置**：Spring Boot 会自动配置 Web 环境，包括 URL 路由、过滤器、拦截器等。
- **Controller 配置**：应用中的 Controller 会被注册到 Spring MVC 的 `DispatcherServlet` 中，以便处理 HTTP 请求。

### 8. 启动完成，应用就绪

在经过上述步骤后，Spring 容器已经初始化完成，所有的 Bean 已经被加载，Web 环境已启动，Spring Boot 应用已经进入就绪状态，能够接收和处理客户端的请求。

此时，Spring Boot 会启动一个 HTTP 服务（如 Tomcat），开始监听指定端口，等待客户端请求。对于非 Web 应用，Spring Boot 会保持运行，直到收到终止信号。









































