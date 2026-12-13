# SQL基础

## 实体完整性

### 📌 具体约束条件：

1. 主键（Primary Key）列 **不允许为 NULL**
2. 主键列的值必须是 **唯一的**
3. 一个表只能有 **一个主键**，可以由一个或多个列组合（复合主键）

**实体完整性 = 主键唯一 + 主键非空**，是每张表都必须遵守的基本数据规范。



## ACID

## 数据库三大范式

<img src="Java_MySQL/image-20250306151726025.png" alt="image-20250306151726025" style="zoom:50%;" />

<img src="Java_MySQL/image-20250306151839949.png" alt="image-20250306151839949" style="zoom:50%;" />

<img src="Java_MySQL/image-20250306152046241.png" alt="image-20250306152046241" style="zoom:50%;" />

## MySQL如何避免重复插入数据？

<img src="Java_MySQL/image-20250306153640865.png" alt="image-20250306153640865" style="zoom:50%;" />



# MySQL的关键字in和exist

---

### **1. `IN` 关键字**

#### **（1）作用**

- `IN` 用于检查某个字段的值是否 **在一个指定的列表或子查询结果中**。
- 类似于 `OR` 连接多个条件，但更简洁。

#### **（2）基本语法**

```sql
SELECT column_name FROM table_name WHERE column_name IN (value1, value2, value3);
```
等效于：
```sql
SELECT column_name FROM table_name WHERE column_name = value1 OR column_name = value2 OR column_name = value3;
```

#### **（3）示例**

假设有一个 `users` 表：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);

INSERT INTO users (id, name, age) VALUES (1, '张三', 25), (2, '李四', 30), (3, '王五', 28);
```

**查询年龄是 25 或 28 的用户：**

```sql
SELECT * FROM users WHERE age IN (25, 28);
```
结果：
| id   | name | age  |
| ---- | ---- | ---- |
| 1    | 张三 | 25   |
| 3    | 王五 | 28   |

---

#### **（4）`IN` + 子查询**

可以用 `IN` 结合子查询来匹配 **另一个表中的数据**。

例如，有一个 `orders` 表：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO orders (order_id, user_id, amount) VALUES (101, 1, 200.50), (102, 2, 150.75), (103, 3, 300.00);
```

查询 **所有有订单的用户**：
```sql
SELECT * FROM users WHERE id IN (SELECT user_id FROM orders);
```
**执行流程：**
1. 先执行子查询 `SELECT user_id FROM orders`，返回 `[1, 2, 3]`。
2. 再查询 `users` 表中 `id IN (1, 2, 3)` 的记录。

---

#### **（5）`NOT IN`**

- 作用：选出 **不在列表中的值**。
- 示例：查询 **没有订单的用户**：
  ```sql
  SELECT * FROM users WHERE id NOT IN (SELECT user_id FROM orders);
  ```
  - 如果 `orders.user_id` 为空或者包含 `NULL`，会导致 `NOT IN` 结果为空！
  - 解决方案：改用 `LEFT JOIN` 或 `EXISTS`。

---

### **2. `EXISTS` 关键字**

#### **（1）作用**

- `EXISTS` 用于检查 **子查询是否返回数据**，如果返回数据，则外层查询返回 **TRUE**，否则返回 **FALSE**。
- **适用于存在性判断，不直接返回子查询结果。**

#### **（2）基本语法**

```sql
SELECT column_name FROM table_name WHERE EXISTS (子查询);
```
- **子查询返回数据 → `EXISTS` 结果为 `TRUE` → 取出外层查询数据**
- **子查询无数据 → `EXISTS` 结果为 `FALSE` → 外层查询返回空**

---

#### **（3）示例**

查询 **所有有订单的用户**：
```sql
SELECT * FROM users u WHERE EXISTS (SELECT 1 FROM orders o WHERE o.user_id = u.id);
```
**执行流程：**
1. 对 `users` 表的每一行：
2. 检查 `orders` 表是否有匹配的 `user_id`。
3. **如果 `orders` 表存在符合条件的记录，则返回 `users` 记录，否则跳过。**

---

#### **（4）`NOT EXISTS`**

查询 **没有订单的用户**：
```sql
SELECT * FROM users u WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.user_id = u.id);
```
**优势**：
- 避免 `NULL` 值问题（`NOT IN` 会因为 `NULL` 导致错误结果）。
- 在某些情况下性能比 `NOT IN` 更好。

---

### **3. `IN` vs `EXISTS` 的区别**

| **对比项**           | **`IN`**                              | **`EXISTS`**                                  |
| -------------------- | ------------------------------------- | --------------------------------------------- |
| **适用场景**         | 列表或子查询匹配                      | 存在性判断                                    |
| **子查询返回内容**   | **返回一列数据**（供外层查询匹配）    | **只返回 TRUE/FALSE**（用于筛选外层数据）     |
| **数据量大时的性能** | 适用于 **子查询返回较少数据**         | 适用于 **外层表数据量较小，子查询数据量较大** |
| **是否受 NULL 影响** | `NOT IN` 受 `NULL` 影响，可能导致错误 | `NOT EXISTS` **不会** 受 `NULL` 影响          |
| **查询方式**         | 直接匹配值                            | 逐行检查是否存在                              |

### **【优化建议】**
- **子查询结果较少时**（如 `orders.user_id` 只有几个值），使用 **`IN`** 更快。
- **子查询数据较大且外层表数据较小**，使用 **`EXISTS`** 可能更高效。
- **如果子查询可能包含 `NULL`，优先使用 `EXISTS`** 代替 `NOT IN`。

---

### **4. 总结**

- `IN` 适用于 **直接匹配多个值**，尤其是子查询返回较少数据时更快。
- `EXISTS` 适用于 **存在性判断**，子查询返回大量数据时效率更高。
- `NOT EXISTS` **比 `NOT IN` 更稳定**，避免 `NULL` 问题。

---

<img src="Java_MySQL/image-20250325192612193.png" alt="image-20250325192612193" style="zoom:50%;" />







# SQL查询语句的执行顺序是怎么样的？

SQL 查询的执行顺序 **并不是** 按照 `SELECT` 语句的书写顺序来执行的，而是按照 SQL 查询的逻辑执行顺序进行的。通常，SQL 查询语句的 **执行顺序** 如下：

<img src="Java_MySQL/image-20240820114027032.png" alt="image-20240820114027032" style="zoom: 77%;" />

| **执行顺序** | **SQL 关键字**     | **作用**                               |
| ------------ | ------------------ | -------------------------------------- |
| **1**        | `FROM`             | 确定查询的数据来源（表、子查询、JOIN） |
| **2**        | `JOIN`             | 处理表连接（如果有的话）               |
| **3**        | `WHERE`            | 过滤数据，排除不符合条件的行           |
| **4**        | `GROUP BY`         | 对数据进行分组                         |
| **5**        | `HAVING`           | 对分组后的数据进行过滤                 |
| **6**        | `SELECT`           | 选择需要返回的列                       |
| **7**        | `DISTINCT`         | 去除重复的记录                         |
| **8**        | `ORDER BY`         | 对结果集进行排序                       |
| **9**        | `LIMIT` / `OFFSET` | 限制返回的行数                         |

---

## **示例解析**
假设有以下 SQL 语句：
```sql
SELECT category, SUM(price) AS total_price 
FROM products 
WHERE price > 100 
GROUP BY category 
HAVING total_price > 500 
ORDER BY total_price DESC 
LIMIT 10;
```

### **实际执行顺序**
1. **`FROM products`**  
   - 先从 `products` 表中加载数据。
  
2. **`WHERE price > 100`**  
   - 先过滤 `price > 100` 的数据，减少数据量。

3. **`GROUP BY category`**  
   - 按 `category` 分组，聚合相同类别的记录。

4. **`SUM(price) AS total_price`**  
   - 计算每个 `category` 的 `SUM(price)`。

5. **`HAVING total_price > 500`**  
   - 过滤分组后 `SUM(price) > 500` 的数据。

6. **`SELECT category, SUM(price) AS total_price`**  
   - 选择 `category` 和 `total_price` 作为最终查询结果。

7. **`ORDER BY total_price DESC`**  
   - 按 `total_price` 降序排序。

8. **`LIMIT 10`**  
   - 仅返回前 10 行。

---

## 总结

- **先确定数据来源** (`FROM`)
- **先过滤行** (`WHERE`)，再进行**分组** (`GROUP BY`)
- **聚合计算** (`SUM`、`AVG`等)
- **再过滤分组后的数据** (`HAVING`)
- **最后选择需要的列** (`SELECT`)
- **排序** (`ORDER BY`)
- **限制返回数据** (`LIMIT`)

这样可以更清楚 SQL 执行的逻辑，优化查询效率！









# 联表查询ON where

在 SQL 查询中，`JOIN` 用于连接两个或多个表，而 `WHERE` 和 `ON` 主要用于过滤数据和指定连接条件。下面详细介绍各种 `JOIN` 类型以及 `ON` 和 `WHERE` 的区别。

---

### 1. SQL 中的 `JOIN` 类型
SQL `JOIN` 主要有以下几种类型：

#### **1.1 INNER JOIN（内连接）**
**只返回两张表中匹配的行**（即两张表的交集）。如果某个 `id` 在一张表中存在但在另一张表中不存在，则不会出现在结果集中。

**示例**：
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
INNER JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id;
```
**等价于：**
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees, EmployeeUNI
WHERE Employees.id = EmployeeUNI.id;
```
**作用**：
- 只有 `Employees.id` 和 `EmployeeUNI.id` 匹配的行才会出现在结果中。
- 不匹配的行不会返回。

---

#### **1.2 LEFT JOIN（左连接）**
**返回左表（Employees）的所有数据，即使在右表（EmployeeUNI）中没有匹配项**，没有匹配项的 `unique_id` 会显示 `NULL`。

```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id;
```
**作用**：
- 确保 `Employees` 表的所有行都会出现在结果中。
- 如果 `EmployeeUNI` 表中没有匹配的 `id`，则 `unique_id` 显示 `NULL`。

---

#### **1.3 RIGHT JOIN（右连接）**
**返回右表（EmployeeUNI）的所有数据，即使左表（Employees）中没有匹配项**，没有匹配项的 `name` 会显示 `NULL`。

```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
RIGHT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id;
```
**作用**：
- 确保 `EmployeeUNI` 表的所有行都会出现在结果中。
- 如果 `Employees` 表中没有匹配的 `id`，则 `name` 显示 `NULL`。

---

#### **1.4 FULL OUTER JOIN（全连接）**
**返回两张表的所有数据**，如果某一张表中没有匹配项，则相应字段返回 `NULL`。但 MySQL 不支持 `FULL OUTER JOIN`，可以用 `UNION` 代替：

```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id
UNION
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
RIGHT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id;
```

---

### 2. `ON` 和 `WHERE` 的区别
#### **2.1 `ON` 用于 `JOIN` 条件**
- `ON` 主要用于指定 `JOIN` 连接时的匹配条件。
- `ON` 影响的是 `JOIN` 过程，在 `JOIN` 时就决定了哪些数据会被保留，而不会影响 `WHERE` 之后的过滤。

示例：
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id;
```
在 `LEFT JOIN` 过程中，`ON` 决定了 `Employees` 和 `EmployeeUNI` 如何匹配。

---

#### **2.2 `WHERE` 用于过滤最终的结果**
- `WHERE` 只作用于最终的结果集，而不影响 `JOIN` 过程。
- `WHERE` 适用于 **排除不符合条件的数据**，它是在 `JOIN` 之后执行的。

示例：
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id
WHERE EmployeeUNI.unique_id IS NOT NULL;
```
**作用**：
- 先执行 `LEFT JOIN`，保留 `Employees` 表的所有行，即使 `unique_id` 为空。
- 然后 `WHERE EmployeeUNI.unique_id IS NOT NULL` 过滤掉 `unique_id` 为空的行，相当于变成 `INNER JOIN` 了。

---

### 3. `ON` 和 `WHERE` 的影响示例
#### **3.1 `ON` 影响 `JOIN` 结果**
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id AND EmployeeUNI.unique_id > 1;
```
**作用**：
- `ON` 过滤掉 `unique_id <= 1` 的行，但仍然保留 `Employees` 表的所有数据，未匹配的 `unique_id` 变成 `NULL`。

---

#### **3.2 `WHERE` 影响最终结果**
```sql
SELECT Employees.id, Employees.name, EmployeeUNI.unique_id
FROM Employees
LEFT JOIN EmployeeUNI ON Employees.id = EmployeeUNI.id
WHERE EmployeeUNI.unique_id > 1;
```
**作用**：
- `LEFT JOIN` 先执行，`Employees` 表的所有数据都被保留。
- 但 `WHERE` 过滤掉 `unique_id <= 1` 的行，如果 `EmployeeUNI.unique_id` 为空，这一行也会被过滤掉，最终的效果相当于 `INNER JOIN`。

---

### 4. 总结
| 类型              | 作用                                                         |
| ----------------- | ------------------------------------------------------------ |
| `INNER JOIN`      | 只返回两张表中匹配的数据，不匹配的数据不会出现。             |
| `LEFT JOIN`       | 以左表为主，右表没有匹配的数据时，用 `NULL` 填充。           |
| `RIGHT JOIN`      | 以右表为主，左表没有匹配的数据时，用 `NULL` 填充。           |
| `FULL OUTER JOIN` | 返回两张表的所有数据，匹配不到的用 `NULL` 填充（MySQL 不支持）。 |
| `ON`              | 用于 `JOIN` 的条件，影响 `JOIN` 过程中如何匹配数据。         |
| `WHERE`           | 用于过滤最终的结果集，在 `JOIN` 之后执行。                   |

如果你的 SQL 逻辑涉及 `JOIN`，推荐：
1. **使用 `ON` 进行表的匹配**，这样能确保 `LEFT JOIN` 等功能正常。
2. **使用 `WHERE` 过滤最终的数据**，避免 `LEFT JOIN` 变成 `INNER JOIN` 造成数据丢失。

这样，你的 SQL 代码会更加清晰、准确。





# 联表查询

<img src="Java_MySQL/image-20250306152315576.png" alt="image-20250306152315576" style="zoom:50%;" />

MySQL 的联表查询（JOIN）用于从多个表中获取数据，主要有以下几种类型：

---

## 1. INNER JOIN（内连接）
**作用**：返回两个表中 **匹配** 的记录，不匹配的不会返回。  

**语法**：
```sql
SELECT A.列名, B.列名 
FROM 表A 
INNER JOIN 表B ON A.共同字段 = B.共同字段;
```

**示例**：
```sql
SELECT employees.name, departments.dept_name
FROM employees
INNER JOIN departments ON employees.dept_id = departments.dept_id;
```
**解释**：  
- `employees` 表和 `departments` 表通过 `dept_id` 关联  
- 只返回 `employees` 和 `departments` **匹配** 的数据  

---

## 2. LEFT JOIN（左连接）
**作用**：返回 **左表** 中的所有数据，即使在右表中没有匹配项。右表没有匹配时，返回 `NULL`。  

**语法**：
```sql
SELECT A.列名, B.列名 
FROM 表A 
LEFT JOIN 表B ON A.共同字段 = B.共同字段;
```

**示例**：
```sql
SELECT employees.name, departments.dept_name
FROM employees
LEFT JOIN departments ON employees.dept_id = departments.dept_id;
```
**解释**：  
- 以 `employees` 表为主，即使 `departments` 没有对应的 `dept_id`，`employees` 仍然会返回，`departments.dept_name` 为空（`NULL`）。

---

## 3. RIGHT JOIN（右连接）

**作用**：返回 **右表** 中的所有数据，即使在左表中没有匹配项。左表没有匹配时，返回 `NULL`。  

**语法**：
```sql
SELECT A.列名, B.列名 
FROM 表A 
RIGHT JOIN 表B ON A.共同字段 = B.共同字段;
```

**示例**：
```sql
SELECT employees.name, departments.dept_name
FROM employees
RIGHT JOIN departments ON employees.dept_id = departments.dept_id;
```
**解释**：  
- 以 `departments` 表为主，即使 `employees` 没有对应的 `dept_id`，`departments` 仍然会返回，`employees.name` 为空（`NULL`）。

---

## 4. FULL JOIN（全外连接）

返回左右表 **所有** 记录（无论是否匹配），没有匹配的部分填 `NULL`。

> **MySQL 不支持 FULL JOIN**，但可以用 `UNION` 变通实现。  
> **作用**：返回左右表 **所有** 记录（无论是否匹配），没有匹配的部分填 `NULL`。  

**模拟 FULL JOIN 方式**：
```sql
SELECT A.列名, B.列名 
FROM 表A 
LEFT JOIN 表B ON A.共同字段 = B.共同字段
UNION
SELECT A.列名, B.列名 
FROM 表A 
RIGHT JOIN 表B ON A.共同字段 = B.共同字段;
```

---

## 5. CROSS JOIN（交叉连接）
**作用**：笛卡尔积，即 **两张表的所有记录两两组合**，不需要 `ON` 条件。  
如果 `表A` 有 `m` 条记录，`表B` 有 `n` 条记录，返回 `m × n` 条记录。  

**语法**：
```sql
SELECT A.列名, B.列名 
FROM 表A 
CROSS JOIN 表B;
```

**示例**：
```sql
SELECT employees.name, departments.dept_name
FROM employees
CROSS JOIN departments;
```
**解释**：  
- `employees` 表的每个 `name` 都会和 `departments` 表的每个 `dept_name` 进行组合。

---

## 6. 自连接（SELF JOIN）
**作用**：表自身作为两个实例进行连接，通常用于层级关系。  

**语法**：
```sql
SELECT A.列名, B.列名 
FROM 表A AS A
JOIN 表A AS B ON A.共同字段 = B.共同字段;
```

**示例**：
```sql
SELECT A.name AS 员工, B.name AS 经理
FROM employees AS A
JOIN employees AS B ON A.manager_id = B.id;
```
**解释**：  
- `employees` 表的 `manager_id` 与 `id` 进行匹配，用于查找员工和他们的经理。

---

### **总结**
| 连接类型                 | 作用                  |
| ------------------------ | --------------------- |
| INNER JOIN               | 只返回匹配的记录      |
| LEFT JOIN                | 左表全部 + 右表匹配项 |
| RIGHT JOIN               | 右表全部 + 左表匹配项 |
| FULL JOIN（MySQL不支持） | 返回左右表所有记录    |
| CROSS JOIN               | 笛卡尔积（所有组合）  |
| SELF JOIN                | 同一表的自连接        |

如果你的数据表有 **主外键关系**，通常 `INNER JOIN` 和 `LEFT JOIN` 是最常见的查询方式。  

你目前的 **果树游戏** 项目可能会用 `LEFT JOIN` 进行好友树数据关联，或者 `INNER JOIN` 来确保用户和游戏数据匹配。你有具体的 SQL 需求吗？







当然，下面通过 **实例** 详细介绍 MySQL 的联表查询，包括 **数据准备**、**查询示例** 和 **结果分析**。

---

## **！示例数据**

假设我们有两个表：  
1. **`employees`（员工表）**：
   - `id`：员工ID（主键）
   - `name`：员工姓名
   - `dept_id`：部门ID（外键）

2. **`departments`（部门表）**：
   - `dept_id`：部门ID（主键）
   - `dept_name`：部门名称

**创建表并插入数据**：
```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

INSERT INTO employees (id, name, dept_id) VALUES
(1, '张三', 101),
(2, '李四', 102),
(3, '王五', 103),
(4, '赵六', NULL);

INSERT INTO departments (dept_id, dept_name) VALUES
(101, '技术部'),
(102, '市场部'),
(104, '财务部');
```
---
## **2. INNER JOIN（内连接）**
**需求**：查询所有有 **匹配部门** 的员工姓名和部门名称。

```sql
SELECT employees.name, departments.dept_name
FROM employees
INNER JOIN departments ON employees.dept_id = departments.dept_id;
```

**查询结果**：
| name | dept_name |
| ---- | --------- |
| 张三 | 技术部    |
| 李四 | 市场部    |

**分析**：
- `王五`（`dept_id = 103`）的部门在 `departments` 中 **不存在**，所以不在结果中。
- `赵六`（`dept_id = NULL`），没有匹配的部门，也不在结果中。

---

## **3. LEFT JOIN（左连接）**
**需求**：查询 **所有员工**，如果员工没有部门，则部门名称显示 `NULL`。

```sql
SELECT employees.name, departments.dept_name
FROM employees
LEFT JOIN departments ON employees.dept_id = departments.dept_id;
```

**查询结果**：
| name | dept_name |
| ---- | --------- |
| 张三 | 技术部    |
| 李四 | 市场部    |
| 王五 | NULL      |
| 赵六 | NULL      |

**分析**：
- `王五` 和 `赵六` 没有部门，所以 `dept_name` 显示 `NULL`。

---

## **4. RIGHT JOIN（右连接）**
**需求**：查询 **所有部门**，即使部门没有员工，员工姓名显示 `NULL`。

```sql
SELECT employees.name, departments.dept_name
FROM employees
RIGHT JOIN departments ON employees.dept_id = departments.dept_id;
```

**查询结果**：
| name | dept_name |
| ---- | --------- |
| 张三 | 技术部    |
| 李四 | 市场部    |
| NULL | 财务部    |

**分析**：
- `财务部（dept_id = 104）` 没有匹配的员工，所以 `name = NULL`。

---

## **5. FULL JOIN（全连接，MySQL不支持）**
**需求**：查询 **所有员工和所有部门**，即使没有匹配项。

**MySQL 不支持 `FULL JOIN`，但可以用 `UNION` 实现**：
```sql
SELECT employees.name, departments.dept_name
FROM employees
LEFT JOIN departments ON employees.dept_id = departments.dept_id
UNION
SELECT employees.name, departments.dept_name
FROM employees
RIGHT JOIN departments ON employees.dept_id = departments.dept_id;
```

**查询结果**（`LEFT JOIN` 和 `RIGHT JOIN` 结果的合并）：
| name | dept_name |
| ---- | --------- |
| 张三 | 技术部    |
| 李四 | 市场部    |
| 王五 | NULL      |
| 赵六 | NULL      |
| NULL | 财务部    |

---

## **6. CROSS JOIN（交叉连接）**
**需求**：获取所有员工和所有部门的组合（不论是否有关联）。

```sql
SELECT employees.name, departments.dept_name
FROM employees
CROSS JOIN departments;
```

**查询结果**（每个员工都和每个部门组合）：
| name | dept_name |
| ---- | --------- |
| 张三 | 技术部    |
| 张三 | 市场部    |
| 张三 | 财务部    |
| 李四 | 技术部    |
| 李四 | 市场部    |
| 李四 | 财务部    |
| 王五 | 技术部    |
| 王五 | 市场部    |
| 王五 | 财务部    |
| 赵六 | 技术部    |
| 赵六 | 市场部    |
| 赵六 | 财务部    |

**分析**：
- 结果是 `employees × departments` 的 **笛卡尔积**，即 `4 × 3 = 12` 条记录。

---

## **7. SELF JOIN（自连接）**
**需求**：查询所有员工及其直接经理的信息（假设 `employees` 表有 `manager_id` 字段）。

**修改 `employees` 表**：
```sql
ALTER TABLE employees ADD COLUMN manager_id INT;

UPDATE employees SET manager_id = 1 WHERE id IN (2, 3);
UPDATE employees SET manager_id = 2 WHERE id = 4;
```

**查询员工及其经理信息**：
```sql
SELECT e1.name AS 员工, e2.name AS 经理
FROM employees e1
LEFT JOIN employees e2 ON e1.manager_id = e2.id;
```

**查询结果**：
| 员工 | 经理 |
| ---- | ---- |
| 李四 | 张三 |
| 王五 | 张三 |
| 赵六 | 李四 |
| 张三 | NULL |

**分析**：
- `张三` 没有经理，所以 `经理 = NULL`。
- `李四` 和 `王五` 的经理是 `张三`。
- `赵六` 的经理是 `李四`。

---

## **总结**
| 连接类型                 | 作用                               |
| ------------------------ | ---------------------------------- |
| INNER JOIN               | 只返回 **匹配** 记录               |
| LEFT JOIN                | **所有左表** 记录 + 右表匹配项     |
| RIGHT JOIN               | **所有右表** 记录 + 左表匹配项     |
| FULL JOIN（MySQL不支持） | **所有** 记录，匹配不到的为 `NULL` |
| CROSS JOIN               | **笛卡尔积**（所有组合）           |
| SELF JOIN                | **同一表** 自连接                  |

你现在的 **果树游戏** 可能会用到：
- `LEFT JOIN`：获取玩家信息，即使玩家没有种树；
- `INNER JOIN`：获取 **已绑定的玩家** 和 **种植的树**；
- `SELF JOIN`：处理 **好友系统**，查找好友贡献数据。

你具体的游戏数据表是怎么样的？可以给我一个结构，我帮你写 **联表 SQL**！😃



# 小表驱动大表

### 小表驱动大表时的性能优化方法（针对MySQL Join）

在执行 SQL 中的 `JOIN` 操作时，让 **小表驱动大表**（即小表作为驱动表）通常可以显著提高性能，尤其在大表数据量巨大的场景下。

以下是具体的优化策略：

------

#### ✅ 1. **确保小表在前（适用于 `Nested Loop Join`）**

MySQL 默认使用 **嵌套循环连接（Nested Loop Join）**。执行时，小表作为外层循环（驱动表）是最优的：

```sql
SELECT ...
FROM small_table s
JOIN large_table l ON s.id = l.id;
```

**优化方式：**

- 明确将小表写在前面（MySQL 有时会按语句顺序选择驱动表）。
- 加上 `STRAIGHT_JOIN` 强制执行顺序：

```sql
SELECT ...
FROM small_table s
STRAIGHT_JOIN large_table l ON s.id = l.id;
```

------

#### ✅ 2. **使用合适的索引**

确保 **大表被驱动访问时，有可用索引**，否则会造成全表扫描。

- 大表 `ON` 子句的字段必须建立索引。
- 使用 `EXPLAIN` 分析执行计划，确认大表走的是 `ref` 或 `eq_ref` 类型的索引访问。

------

#### ✅ 3. **避免隐式类型转换**

如果连接字段数据类型不一致（如一个是 `INT`，另一个是 `VARCHAR`），会导致 **索引失效**：

```sql
-- 错误：隐式转换可能导致大表索引无效
ON s.id = l.user_id  -- s.id 是 VARCHAR，l.user_id 是 INT

-- 正确：确保两边类型一致
ON CAST(s.id AS SIGNED) = l.user_id
```

最佳做法是让字段类型统一，避免转换。

------

#### ✅ 4. **使用 `IN` 或 `JOIN` 子查询方式**

如果小表非常小，可以考虑使用 `IN (子查询)` 或将小表结果放入内存中：

```sql
SELECT *
FROM large_table
WHERE id IN (SELECT id FROM small_table);
```

MySQL 优化器会尝试将其转换成 **半连接（semi-join）** 或 **物化小表**，提高性能。

------

#### ✅ 5. **开启 `join_buffer_size` 调优**

当索引无法使用时，MySQL 会分配 Join Buffer 来做全表扫描：

- 可以增大 `join_buffer_size` 来缓解连接性能损耗，但这只适用于无索引的情况。
- 本质上仍建议：**驱动表小，非驱动表需有索引。**

------

#### ✅ 6. **考虑临时表或物化小表**

如果小表是一个复杂查询结果，不稳定，可以手动将其先 materialize 到临时表中：

```sql
CREATE TEMPORARY TABLE tmp_small AS
SELECT ... FROM original_small_table WHERE ...;

-- 再做 JOIN
SELECT ...
FROM tmp_small s
JOIN large_table l ON s.id = l.id;
```

这种方式可以显著提升 JOIN 的稳定性与可控性。

------

### 🔍 总结建议

| 优化点        | 说明                               |
| ------------- | ---------------------------------- |
| STRAIGHT_JOIN | 显式指定小表为驱动表               |
| 索引设计      | 大表连接字段需建索引               |
| 避免类型转换  | 保证连接字段类型一致               |
| EXPLAIN 检查  | 验证连接顺序和访问方式             |
| 小表物化      | 用临时表缓存小表结果，减少多次计算 |

需要我帮你看一个实际的 `JOIN` SQL 的执行计划并给出优化建议吗？





# Union

## `UNION` —— 合并两个结果集 + 自动去重

```sql
SELECT name FROM table1
UNION
SELECT name FROM table2;
```

> 📌 两个查询结果合并，**自动去除重复行**





## `UNION ALL` —— 合并两个结果集，不去重 ✅性能更高

```sql
SELECT name FROM table1
UNION ALL
SELECT name FROM table2;
```

> 📌 比 `UNION` 快，因为不需要排序去重，适用于你**明确允许重复**的情况



UNION 会去重，UNION ALL 保留重复更高效！



## FULL OUTER JOIN 实现

当然有！😎 除了用 `LEFT JOIN + RIGHT JOIN + UNION` 实现 `FULL OUTER JOIN`，在 **MySQL 中你还有其他几种方案**可以选择，视你项目复杂度、性能要求、语义清晰程度而定。

------

### ✅ 一、方案 1：经典写法（你已经知道）

**`LEFT JOIN + RIGHT JOIN + UNION`**

优点：✅ 兼容所有版本
缺点：❌ SQL 冗长、不太优雅
适合：数据量不大、SQL 可读性要求不高的场景

------

### ✅ 二、方案 2：`LEFT JOIN + RIGHT JOIN` + `WHERE` 去重（性能更高）

```sql
SELECT u.id, u.name, o.user_id, o.product
FROM user u
LEFT JOIN `order` o ON u.id = o.user_id

UNION ALL

SELECT u.id, u.name, o.user_id, o.product
FROM user u
RIGHT JOIN `order` o ON u.id = o.user_id
WHERE u.id IS NULL;
```

> 💡 `WHERE u.id IS NULL` 是关键，**排除掉已经在左连接中出现过的记录**
> ✅ 这个方式比纯 `UNION` 更快（避免排序去重）

------

### ✅ 三、方案 3：使用 `FULL JOIN` 视图/函数封装（MySQL 8+）

#### ✅ 自定义视图封装为 full join：

```sql
CREATE VIEW full_join_user_order AS
SELECT ... LEFT JOIN ...
UNION
SELECT ... RIGHT JOIN ...;
```

> ✅ 把复杂的 join 抽成视图，调用更简单

```sql
SELECT * FROM full_join_user_order WHERE ...
```

------

### ✅ 四、方案 4：使用 `COALESCE()` 简化 key 匹配逻辑

有时你只关心匹配 ID 的话，可以使用 `COALESCE` 合并左右表：

```sql
SELECT 
  COALESCE(u.id, o.user_id) AS id,
  u.name,
  o.product
FROM user u
FULL JOIN (模拟实现)
```

MySQL 没有原生 `FULL JOIN`，这里你依然要借助 UNION，但 `COALESCE` 可以让结果更整洁。

------

### ✅ 五、方案 5：中间表 + 临时表 处理（适合大表）

1. 分别将 `LEFT JOIN` 和 `RIGHT JOIN` 查询结果存入临时表（或 CTE）；
2. 最后从临时表中合并、去重、分页、排序；
3. 对于**超大数据量的 FULL JOIN** 推荐这种方式。

------

### ✅ 六、方案 6：改用支持 FULL JOIN 的数据库引擎（进阶）

如果你频繁需要 `FULL JOIN`，可以考虑：

| 数据库     | 是否支持 `FULL OUTER JOIN`     |
| ---------- | ------------------------------ |
| PostgreSQL | ✅ 原生支持                     |
| Oracle     | ✅ 原生支持                     |
| SQL Server | ✅ 原生支持                     |
| MySQL      | ❌ 需要手动实现（如上几种方式） |

> ✅ 有时候换数据库比写花式 SQL 更高效！

------

### ✅ 七、一句话总结 🎯

> **MySQL 虽不支持 `FULL JOIN`，但可以灵活组合 JOIN + UNION + 过滤条件实现效果，
> 还能封装成视图、函数、甚至切换引擎，方案多的是，看你场景需求！**

------

如果你想我整理出一张“模拟 FULL JOIN 的五种方式对比表（效率 vs 简洁度）”，或者直接给你打包一段可复用的 SQL 工具函数，随时安排！😎







# INTERSECT

## SQL 中的 `INTERSECT` 是什么？

`INTERSECT` 是 SQL 中的一个集合操作符，用于获取**两个 `SELECT` 查询结果的交集**，即返回两个查询中都出现的记录。

------

### 🧠 关键特点

- 只返回 **两个查询中都存在的记录**。
- 默认会进行 **去重**（类似 `DISTINCT`）。
- 查询的列数、列顺序、列的数据类型必须一致。
- 常用于数据对比、找出公共项。

------

### ✅ 基本语法

```sql
SELECT column1, column2, ...
FROM tableA
INTERSECT
SELECT column1, column2, ...
FROM tableB;
```

------

### 🔍 示例

假设有两个表：

```sql
-- 学生选了哪些课程
students_math
+--------+----------+
| name   | course   |
+--------+----------+
| Alice  | Math     |
| Bob    | Math     |
| Carol  | Math     |

students_physics
+--------+----------+
| name   | course   |
+--------+----------+
| Alice  | Physics  |
| Carol  | Physics  |
| Dave   | Physics  |
```

**找出同时选了 Math 和 Physics 的学生：**

```sql
SELECT name FROM students_math
INTERSECT
SELECT name FROM students_physics;
```

**结果：**

```
+--------+
| name   |
+--------+
| Alice  |
| Carol  |
```

------

### 🚫 注意事项

- **MySQL** 不支持 `INTERSECT`，但你可以用 `INNER JOIN` 或 `IN` 子查询代替。
- 支持 `INTERSECT` 的数据库包括 **PostgreSQL、SQL Server、Oracle** 等。

------

需要我帮你用 `INTERSECT` 重写一段查询语句，或在不支持它的系统中实现同样的逻辑吗？



## `INTERSECT` 和 `FULL JOIN` 是一样的吗？

**不是，意思完全不同！**
虽然它们都涉及多个表的数据比较，但用途和结果差异很大。

------

### 🔁 对比总结

| 特性/区别        | `INTERSECT`                            | `FULL JOIN`（或 `FULL OUTER JOIN`）                    |
| ---------------- | -------------------------------------- | ------------------------------------------------------ |
| 结果             | 两个查询中**都出现**的记录（**交集**） | 两个表**所有记录的并集**，没有匹配的地方填 `NULL`      |
| 数据来源         | **两个 `SELECT` 的交集**               | **两个表的连接结果**，不要求结构完全相同               |
| 是否保留所有行   | 否，只保留两个集合的**公共部分**       | 是，**全部记录**都保留                                 |
| 是否支持在 MySQL | ❌ 不支持                               | ✅ 支持（间接，通过 `UNION` 或 `LEFT/RIGHT JOIN` 组合） |
| 去重             | 默认会 `DISTINCT`                      | 不自动去重                                             |

------

### 🧠 举个例子理解差异

假设有两个表：

```sql
tableA:
+----+-------+
| id | name  |
+----+-------+
| 1  | Alice |
| 2  | Bob   |
| 3  | Carol |
tableB:
+----+--------+
| id | name   |
+----+--------+
| 2  | Bob    |
| 3  | Carol  |
| 4  | Dave   |
```

#### `INTERSECT`

```sql
SELECT id, name FROM tableA
INTERSECT
SELECT id, name FROM tableB;
```

✅ 输出：

```
+----+-------+
| 2  | Bob   |
| 3  | Carol |
```

#### `FULL OUTER JOIN`

```sql
SELECT COALESCE(a.id, b.id) AS id,
       a.name AS name_a,
       b.name AS name_b
FROM tableA a
FULL OUTER JOIN tableB b ON a.id = b.id;
```

✅ 输出：

```
+----+--------+--------+
| id | name_a | name_b |
+----+--------+--------+
| 1  | Alice  | NULL   |
| 2  | Bob    | Bob    |
| 3  | Carol  | Carol  |
| 4  | NULL   | Dave   |
```

------

### ✅ 总结一句话：

- `INTERSECT` → 取 **共同部分**（交集）
- `FULL JOIN` → 取 **全部数据**（并集+空值补齐）

你想实现的是“找出两个表的共有数据”，还是“整合两个表的全部数据”？





# **MySQL 常用函数速查表**

在 SQL 处理中，函数大致可以分为以下几类：  

- **字符串函数**
- **数值函数**
- **日期时间函数**
- **聚合函数**
- **条件函数**
- **窗口函数**
- **JSON 处理函数**

---

## **1. 字符串函数**

| **函数**                                       | **作用**                           | **示例**                                                |
| ---------------------------------------------- | ---------------------------------- | ------------------------------------------------------- |
| `CONCAT(s1, s2, ...)`                          | 连接字符串                         | `SELECT CONCAT('Hello', ' ', 'World');` → `Hello World` |
| `SUBSTRING(s, start, len)`                     | 截取子字符串                       | `SELECT SUBSTRING('MySQL', 2, 3);` → `ySQ`              |
| `LEFT(s, n)`                                   | 从左侧取 `n` 个字符                | `SELECT LEFT('MySQL', 2);` → `My`                       |
| `RIGHT(s, n)`                                  | 从右侧取 `n` 个字符                | `SELECT RIGHT('MySQL', 2);` → `QL`                      |
| `LENGTH(s)`                                    | 计算字节长度（UTF-8 汉字长度为 3） | `SELECT LENGTH('你好');` → `6`                          |
| `CHAR_LENGTH(s)`                               | 计算字符长度（汉字长度为 1）       | `SELECT CHAR_LENGTH('你好');` → `2`                     |
| `LOCATE(substr, s[, start])`                   | 找子串位置                         | `SELECT LOCATE('y', 'MySQL');` → `2`                    |
| `REPLACE(s, from, to)`                         | 替换字符串                         | `SELECT REPLACE('abc', 'b', 'x');` → `axc`              |
| `TRIM([BOTH | LEADING | TRAILING] 'x' FROM s)` | 去除首尾字符                       | `SELECT TRIM(BOTH 'x' FROM 'xxHelloxx');` → `Hello`     |

---

## **2. 数值函数**

| **函数**      | **作用**                  | **示例**                             |
| ------------- | ------------------------- | ------------------------------------ |
| `ABS(x)`      | 绝对值                    | `SELECT ABS(-10);` → `10`            |
| `ROUND(x, d)` | 四舍五入，保留 `d` 位小数 | `SELECT ROUND(3.14159, 2);` → `3.14` |
| `FLOOR(x)`    | 向下取整                  | `SELECT FLOOR(3.9);` → `3`           |
| `CEIL(x)`     | 向上取整                  | `SELECT CEIL(3.1);` → `4`            |
| `RAND()`      | 生成随机数（0~1）         | `SELECT RAND();` → `0.7234`          |
| `MOD(x, y)`   | 取余数                    | `SELECT MOD(10, 3);` → `1`           |
| `POW(x, y)`   | 计算 `x` 的 `y` 次幂      | `SELECT POW(2, 3);` → `8`            |
| `SQRT(x)`     | 平方根                    | `SELECT SQRT(16);` → `4`             |

---

## **3. 日期时间函数**

| **函数**                      | **作用**                                                     | **示例**                                                     |
| ----------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| `NOW()`                       | 获取当前时间                                                 | `SELECT NOW();` → `2025-03-25 12:34:56`                      |
| `CURDATE()`                   | 获取当前日期                                                 | `SELECT CURDATE();` → `2025-03-25`                           |
| `CURTIME()`                   | 获取当前时间                                                 | `SELECT CURTIME();` → `12:34:56`                             |
| `DATE_FORMAT(date, format)`   | 格式化日期                                                   | `SELECT DATE_FORMAT(NOW(), '%Y-%m-%d');` → `2025-03-25`      |
| `DATEDIFF(d1, d2)`            | 计算日期差                                                   | `SELECT DATEDIFF('2025-04-01', '2025-03-25');` → `7`         |
| `TIMESTAMPDIFF(unit, d1, d2)` | 计算时间差（单位可选：YEAR, MONTH, DAY, HOUR, MINUTE, SECOND） | `SELECT TIMESTAMPDIFF(DAY, '2025-03-25', '2025-04-01');` → `7` |
| `ADDDATE(d, INTERVAL n unit)` | 加日期                                                       | `SELECT ADDDATE('2025-03-25', INTERVAL 10 DAY);` → `2025-04-04` |
| `SUBDATE(d, INTERVAL n unit)` | 减日期                                                       | `SELECT SUBDATE('2025-03-25', INTERVAL 5 DAY);` → `2025-03-20` |

---

## **4. 聚合函数**

| **函数**          | **作用**       | **示例**                                |
| ----------------- | -------------- | --------------------------------------- |
| `COUNT(*)`        | 统计行数       | `SELECT COUNT(*) FROM users;`           |
| `SUM(x)`          | 计算总和       | `SELECT SUM(salary) FROM employees;`    |
| `AVG(x)`          | 计算平均值     | `SELECT AVG(salary) FROM employees;`    |
| `MAX(x)`          | 计算最大值     | `SELECT MAX(salary) FROM employees;`    |
| `MIN(x)`          | 计算最小值     | `SELECT MIN(salary) FROM employees;`    |
| `GROUP_CONCAT(x)` | 组内拼接字符串 | `SELECT GROUP_CONCAT(name) FROM users;` |

---

## **5. 条件函数**

| **函数**                                 | **作用**                       | **示例**                                              |
| ---------------------------------------- | ------------------------------ | ----------------------------------------------------- |
| `IF(condition, true_value, false_value)` | 条件判断                       | `SELECT IF(1 > 0, 'Yes', 'No');` → `Yes`              |
| `IFNULL(x, y)`                           | 如果 `x` 为 `NULL`，则返回 `y` | `SELECT IFNULL(NULL, 'default');` → `default`         |
| `CASE WHEN ... THEN ... ELSE ... END`    | 多条件分支                     | `SELECT CASE WHEN score >= 90 THEN 'A' ELSE 'B' END;` |

---

## **6. 窗口函数**

| **函数**                                             | **作用**    | **示例**                                                     |
| ---------------------------------------------------- | ----------- | ------------------------------------------------------------ |
| `ROW_NUMBER() OVER (PARTITION BY col ORDER BY col2)` | 分组内编号  | `SELECT ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC);` |
| `RANK() OVER (PARTITION BY col ORDER BY col2)`       | 分组内排名  | `SELECT RANK() OVER (PARTITION BY department ORDER BY salary DESC);` |
| `DENSE_RANK() OVER (PARTITION BY col ORDER BY col2)` | 无跳跃排名  | `SELECT DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC);` |
| `LAG(x, n) OVER (PARTITION BY col ORDER BY col2)`    | 取前 `n` 行 | `SELECT LAG(salary, 1) OVER (PARTITION BY department ORDER BY salary);` |
| `LEAD(x, n) OVER (PARTITION BY col ORDER BY col2)`   | 取后 `n` 行 | `SELECT LEAD(salary, 1) OVER (PARTITION BY department ORDER BY salary);` |

---

## **7. JSON 处理函数**

| **函数**                         | **作用**       | **示例**                                                    |
| -------------------------------- | -------------- | ----------------------------------------------------------- |
| `JSON_OBJECT(k, v, k2, v2, ...)` | 创建 JSON 对象 | `SELECT JSON_OBJECT('name', 'Tom', 'age', 30);`             |
| `JSON_ARRAY(v1, v2, ...)`        | 创建 JSON 数组 | `SELECT JSON_ARRAY('apple', 'banana', 'cherry');`           |
| `JSON_EXTRACT(json, path)`       | 提取 JSON 值   | `SELECT JSON_EXTRACT('{"name": "Tom"}', '$.name');` → `Tom` |
| `JSON_UNQUOTE(json)`             | 去除引号       | `SELECT JSON_UNQUOTE('"Tom"');` → `Tom`                     |

---

### **总结**

这些是 **MySQL 最常用的函数**，掌握这些基本就能应对大多数 SQL 需求了！ 🚀  
有些函数的作用很相似，使用时要根据具体业务场景选择最合适的。



# 外键约束

### **MySQL 外键（FOREIGN KEY）介绍**
#### **1. 什么是外键？**
**外键（Foreign Key，简称 FK）** 是 **一列或多列字段**，用于建立两张表之间的 **关联关系**，保证数据的完整性和一致性。  

在 **子表（从表，foreign table）** 中，外键字段引用 **主表（父表，primary table）** 的主键（Primary Key），确保子表中的数据必须与主表中的数据对应。

#### **2. 外键的作用**
- **保证数据一致性和完整性**
  - 例如：订单表中的 `user_id` 必须是用户表中的某个 `id`，否则无法插入订单。
- **维护表之间的关联关系**
  - 外键可以让数据库自动处理级联操作（CASCADE），如 **删除用户时自动删除相关订单**。
- **提高查询效率**
  - 通过外键连接表，可以减少数据冗余，优化查询。

---

## **二、外键的基本使用**
### **1. 创建外键**
创建 **主表**（`users`）和 **子表**（`orders`）：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,     -- 用户ID，主键
    name VARCHAR(50) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,  -- 订单ID，主键
    user_id INT,               -- 关联用户ID
    amount DECIMAL(10,2),      -- 订单金额
    FOREIGN KEY (user_id) REFERENCES users(id)  -- user_id 是 users(id) 的外键
);
```
**说明：**
- `users.id` 是 **主键**（`PRIMARY KEY`）。
- `orders.user_id` 是 **外键**，它引用 `users.id`。
- 这样可以保证 `orders.user_id` 只能是 `users.id` 中的值，否则插入数据会报错。

---

### **2. 插入数据**
插入用户数据：
```sql
INSERT INTO users (id, name) VALUES (1, '张三'), (2, '李四');
```
插入订单数据（必须引用 `users.id`）：
```sql
INSERT INTO orders (order_id, user_id, amount) VALUES (101, 1, 200.50), (102, 2, 150.75);
```
**错误示例**（假设 `user_id=3` 在 `users` 表中不存在）：
```sql
INSERT INTO orders (order_id, user_id, amount) VALUES (103, 3, 300.00);
-- ERROR: Cannot add or update a child row: a foreign key constraint fails
```
因为 `users` 表中 **没有 id=3**，所以插入失败。

---

### **3. 外键约束（ON DELETE / ON UPDATE）**
在创建外键时，我们可以定义 **级联操作（CASCADE）**，用来控制 **删除或更新父表数据时子表如何响应**。

#### **3.1 `ON DELETE CASCADE`（级联删除）**
如果删除 `users` 表中的某个用户，那么 `orders` 表中所有与该用户相关的订单也会自动删除：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
```
执行：
```sql
DELETE FROM users WHERE id = 1;
```
那么 `orders` 表中 `user_id = 1` 的订单也会 **自动删除**！

---

#### **3.2 `ON DELETE SET NULL`（删除时设为 NULL）**

如果删除 `users` 中的数据，`orders` 表中的 `user_id` 设为 `NULL`（前提是 `user_id` 允许 `NULL`）：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);
```
执行：
```sql
DELETE FROM users WHERE id = 1;
```
`orders` 表会变成：
| order_id | user_id | amount |
| -------- | ------- | ------ |
| 101      | NULL    | 200.50 |
| 102      | 2       | 150.75 |

---

#### **3.3 `ON UPDATE CASCADE`（级联更新）**
如果 `users` 表中的 `id` 被更新，则 `orders` 表中对应的 `user_id` 也会自动更新：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(id) ON UPDATE CASCADE
);
```
执行：
```sql
UPDATE users SET id = 5 WHERE id = 1;
```
那么 `orders` 表中 `user_id = 1` 的所有订单都会变成 `user_id = 5`！

---

## **四、外键的注意事项**
1. **被引用的字段必须是主键（PRIMARY KEY）或唯一键（UNIQUE）**
   ```sql
   CREATE TABLE employees (
       emp_id INT PRIMARY KEY,
       name VARCHAR(50),
       dept_id INT UNIQUE  -- 允许外键引用，因为是 UNIQUE
   );
   ```
2. **被引用表（父表）中的数据必须先存在**
   - **先插入主表，再插入子表**
3. **删除数据时，子表如果有引用，则默认无法删除主表数据**
   - 需要 `ON DELETE CASCADE` 或 `ON DELETE SET NULL`
4. **外键列的数据类型必须与主表一致**
   - 例如 `users.id` 是 `INT`，那么 `orders.user_id` 也必须是 `INT`。
5. **MySQL 只有 InnoDB 支持外键**
   - MyISAM 不支持外键，必须使用 **InnoDB**。

---

## **五、外键 vs. 其他关系**
| 关系类型          | 说明                                                         |
| ----------------- | ------------------------------------------------------------ |
| **一对多（1:N）** | **最常见**，如 `users(id) -> orders(user_id)`                |
| **一对一（1:1）** | 通过 `UNIQUE` 限制，如 `person(id) -> passport(person_id)`   |
| **多对多（M:N）** | 需要 **中间表**，如 `students_courses(student_id, course_id)` |

**多对多示例（学生选课）**：
```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

CREATE TABLE students_courses (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);
```

---

## **六、外键的常见应用**
- **游戏开发**
  - 玩家（`players`）和存档数据（`saves`）
  - 玩家（`players`）和好友关系（`friends`）
- **电商系统**
  - 用户（`users`）和订单（`orders`）
  - 订单（`orders`）和商品（`products`）
- **社交平台**
  - 用户（`users`）和评论（`comments`）
  - 用户（`users`）和点赞（`likes`）

你目前的 **果树游戏** 可能会用到：
- `users(user_id)` → `trees(owner_id)` （用户和种植的树）
- `trees(tree_id)` → `watering_logs(tree_id)` （树和浇水记录）
- `users(user_id)` → `friends(friend_id)` （好友系统）

如果你有具体的数据表结构，我可以帮你设计 **外键关系**！😃







# 例子

## sql题：给学生表、课程成绩表，求不存在01课程但存在02课程的学生的成绩

<img src="Java_MySQL/image-20250306160513466.png" alt="image-20250306160513466" style="zoom:50%;" />

## 给定一个学生表 student_score（stu_id，subject_id，score），查询总分排名在5-10名的学生id及对应的总分

<img src="Java_MySQL/image-20250306160718081.png" alt="image-20250306160718081" style="zoom:50%;" />





# ✨如何用 MySQL 实现一个可重入的锁？

<img src="Java_MySQL/image-20250325193139300.png" alt="image-20250325193139300" style="zoom:50%;" />

在 MySQL 中，可以使用 **`GET_LOCK()`**、**事务+悲观锁** 或 **基于表的锁实现可重入锁**。下面介绍几种方法。

---

## **1. 使用 `GET_LOCK()` 实现可重入锁**

MySQL 提供了 `GET_LOCK(name, timeout)` 函数，它允许多个会话请求具名锁（Named Lock）。**MySQL 8.0+ 支持同一会话对相同锁的可重入**，因此这是最简单的实现方式。

### **（1）获取锁**

```sql
SELECT GET_LOCK('my_lock', 10);
```

- `'my_lock'` 是锁的名称，全局唯一。
- `10` 是等待超时时间（秒）。
- 返回 `1` 表示成功获取，`0` 表示超时，`NULL` 表示错误。

### **（2）释放锁**

```sql
SELECT RELEASE_LOCK('my_lock');
```

- 只有持有该锁的会话可以释放锁。
- 成功返回 `1`，没有锁返回 `0`，错误返回 `NULL`。

### **（3）检查锁状态**

```sql
SELECT IS_USED_LOCK('my_lock');
```

- 返回持有锁的会话 ID（线程 ID），否则返回 `NULL`。

**✅ `GET_LOCK()` 适用于轻量级锁，且 MySQL 8.0+ 支持可重入。**

---

## **2. 基于事务 + `SELECT ... FOR UPDATE` 实现可重入锁**

对于 MySQL 5.7 或更早版本，`GET_LOCK()` 不是可重入的，因此可以使用 **事务 + 悲观锁** 实现可重入锁。

### **（1）创建锁表**

```sql
CREATE TABLE distributed_lock (
    lock_name VARCHAR(255) PRIMARY KEY,
    owner_session_id INT NOT NULL
);
```

### **（2）获取锁**

```sql
START TRANSACTION;
-- 查询当前锁是否存在
SELECT owner_session_id FROM distributed_lock WHERE lock_name = 'my_lock' FOR UPDATE;

-- 如果锁不存在，则插入
INSERT INTO distributed_lock (lock_name, owner_session_id)
SELECT 'my_lock', CONNECTION_ID()
WHERE NOT EXISTS (SELECT 1 FROM distributed_lock WHERE lock_name = 'my_lock');

COMMIT;
```

- `FOR UPDATE` 会锁住该行，防止并发修改。
- `CONNECTION_ID()` 代表当前会话 ID，确保只有当前会话可以释放锁。

### **（3）释放锁**

```sql
DELETE FROM distributed_lock WHERE lock_name = 'my_lock' AND owner_session_id = CONNECTION_ID();
```

- 只有持有锁的会话才能删除。

**✅ 适用于数据库事务环境，支持可重入。**

---

## **3. 基于 `INSERT IGNORE` 实现非阻塞可重入锁**

如果不想使用 `SELECT ... FOR UPDATE`，可以利用 `INSERT IGNORE`，因为主键冲突不会抛出错误，而是忽略。

### **（1）获取锁**

```sql
INSERT IGNORE INTO distributed_lock (lock_name, owner_session_id) VALUES ('my_lock', CONNECTION_ID());
```

- 如果 `lock_name` 已存在，则不会插入新数据。

### **（2）检查是否持有锁**

```sql
SELECT owner_session_id FROM distributed_lock WHERE lock_name = 'my_lock';
```

- 如果 `owner_session_id = CONNECTION_ID()`，说明当前会话持有锁。

### **（3）释放锁**

```sql
DELETE FROM distributed_lock WHERE lock_name = 'my_lock' AND owner_session_id = CONNECTION_ID();
```

**✅ 适用于高并发环境，但不会阻塞等待锁释放。**

---

## **总结**

| 方法                           | 可重入 | 并发安全 | 适用场景                     |
| ------------------------------ | ------ | -------- | ---------------------------- |
| `GET_LOCK()` (MySQL 8.0+)      | ✅ 是   | ✅ 是     | 轻量级锁，适用于简单业务     |
| `SELECT ... FOR UPDATE` + 事务 | ✅ 是   | ✅ 是     | 需要事务支持的锁             |
| `INSERT IGNORE` + 自定义锁表   | ✅ 是   | ✅ 是     | 非阻塞可重入锁，适用于高并发 |

**👉 选择合适的方案，确保锁的可重入性和性能！** 🚀









# 执行一条SQL请求的过程是什么？

## 全过程

https://xiaolincoding.com/interview/mysql.html#执行一条sql请求的过程是什么

<img src="Java_MySQL/1720155840218-b95c4217-6502-42b8-bcc5-384b297de75d.png" alt="img" style="zoom:67%;" />

在 MySQL 中，执行一条 SQL 查询的过程可以分为多个阶段，包括 **客户端请求**、**连接管理**、**查询解析**、**优化执行**、**存储引擎处理** 和 **结果返回** 等。  

---

### **1. 客户端请求**
当客户端（如 MySQL 命令行、应用程序）发送一条 SQL 语句时，它通过 **MySQL Connector**（如 JDBC、ODBC）与 MySQL 服务器建立连接，并发送请求。  

- 连接方式：TCP/IP、Unix Socket、Named Pipe  
- 认证：MySQL 通过 **用户名、密码、权限** 进行身份验证  

**示例**
```sql
SELECT * FROM users WHERE id = 1;
```

---

### **2. 连接管理（Connection Management）**
MySQL 服务器会维护一个 **连接线程池**（线程或进程），每个客户端连接都会分配一个线程进行处理。

- **连接池管理**：MySQL 使用 **线程池** 来优化高并发连接。
- **权限校验**：检查用户是否有权限执行该 SQL 语句（如 `SELECT`、`UPDATE`）。
- **查询缓存检查**（MySQL 8.0 已移除）：如果缓存中有该查询的结果，直接返回。

---

### **3. 查询解析（Parser & Preprocessor）**
MySQL 解析 SQL 语句，理解其含义，并检查语法是否正确。

#### **（1）词法解析（Lexical Analysis）**
将 SQL 语句拆分成 **Token（关键字、标识符、运算符等）**，如：
```sql
SELECT → 关键字
*      → 通配符
FROM   → 关键字
users  → 表名
WHERE  → 关键字
id     → 列名
=      → 运算符
1      → 常量
```
如果 SQL 语法错误，如 `SELCT * FROM users;`，此时会报错。

#### **（2）语法解析（Syntax Parsing）**
MySQL 生成 **语法树（AST, Abstract Syntax Tree）**，并检查 SQL 语法是否符合 SQL 规范。

#### **（3）预处理（Preprocessor）**
- 检查表、列是否存在。
- 解析 **表别名、函数、JOIN 语法**。
- **权限检查**（如 `SELECT` 是否有权限）。

---

### **4. 查询优化（Query Optimization）**
优化器决定 SQL 语句的执行方式，选择最优的查询方案。

#### **（1）选择最优的索引**
- **全表扫描**（Table Scan）：当没有索引可用时，扫描整个表。
- **索引扫描**（Index Scan）：如果 `id` 有索引，查询会使用 B+ 树索引查找数据。
- **覆盖索引**（Covering Index）：如果索引已包含所需的列，直接从索引获取数据，无需回表。

#### **（2）选择执行顺序**
优化器可能会调整 `JOIN` 语句的顺序，例如：
```sql
SELECT * FROM A JOIN B ON A.id = B.id WHERE A.name = 'Tom';
```
如果 `A.name` 有索引，则优化器可能先过滤 `A` 再 `JOIN B`，提高效率。

#### **（3）使用 `EXPLAIN` 分析执行计划**
```sql
EXPLAIN SELECT * FROM users WHERE id = 1;
```
- `type`: `ALL`（全表扫描）、`index`（索引扫描）、`ref`（索引查找）。
- `possible_keys`: 可能使用的索引。
- `rows`: 预计扫描的行数。

---

### **5. 执行计划 & 存储引擎访问数据**
查询优化器选择最佳执行计划后，执行器开始访问存储引擎。

#### **（1）打开表**
- MySQL 先从 **表缓存（Table Cache）** 查找表，若未缓存，则从磁盘读取元数据（表结构、索引等）。
- 检查是否有 **行级锁（InnoDB）或表锁（MyISAM）**。

#### **（2）索引查找或全表扫描**
- **B+ 树索引**（InnoDB 默认）：如果 `id` 有索引，则在索引树中查找叶子节点数据。
- **回表查询**：如果索引中没有需要的字段（如 `SELECT *`），则回表查询。
- **覆盖索引**：如果索引包含所有查询列，则无需回表，直接返回数据。

---

### **6. 返回结果**
- MySQL 读取数据后，将结果存储到 **查询缓存（MySQL 8.0+ 已移除）** 或 **Session 缓冲区**。
- 通过 **TCP/IP** 或 **Unix Socket** 发送数据给客户端。

**示例**
```json
[
  { "id": 1, "name": "Alice", "age": 25 }
]
```

---

## **执行流程总结**

```mermaid
graph TD
  A[客户端请求] -->|SQL 语句| B[连接管理]
  B -->|解析语法 & 权限检查| C[查询解析]
  C -->|选择最优索引 & 执行顺序| D[查询优化]
  D -->|选择存储引擎 & 访问数据| E[执行计划 & 访问数据]
  E -->|返回结果集| F[客户端]
```

### **执行流程核心步骤**
1. **客户端发送 SQL 请求**
2. **连接管理（身份认证、权限校验）**
3. **查询解析（词法分析、语法分析、预处理）**
4. **查询优化（选择索引、优化执行计划）**
5. **存储引擎访问数据（索引查找 / 全表扫描）**
6. **返回结果**

---

### **性能优化建议**
1. **使用索引**，避免全表扫描（`EXPLAIN` 分析执行计划）。
2. **避免 `SELECT *`**，只查询需要的列，减少回表查询。
3. **使用连接池**，减少数据库连接开销（如 MySQL Proxy、C3P0、HikariCP）。
4. **减少 JOIN 复杂度**，尽量使用索引连接表。
5. **适当分库分表**，避免单表数据量过大导致性能下降。
6. **开启查询缓存（如果适用）**，减少重复查询带来的性能损耗（MySQL 8.0 已移除）。
7. **定期分析和优化表**：
   
   ```sql
   ANALYZE TABLE users;
   OPTIMIZE TABLE users;
   ```

---

### **总结**

**执行 SQL 语句时，MySQL 经过解析、优化、执行、存储引擎访问数据，最终返回结果**。理解执行流程，有助于分析 SQL 性能、优化查询，提高数据库效率 🚀。



# **数据库查询流程及查询优化**

数据库的查询优化是后端开发面试的常考点，涉及 SQL 执行流程、索引优化、缓存、SQL 重写等多个方面。  

---

### **1. 数据查询流程**
数据库查询主要经历 **SQL 解析、优化、执行** 这几个步骤，具体流程如下：  

#### **（1）解析 SQL 语句**
- **词法分析（Lexical Analysis）**：将 SQL 语句拆分为关键字、表名、列名等元素。  
- **语法分析（Syntax Analysis）**：检查 SQL 语法是否正确，并构建语法树。  

#### **（2）查询优化**
- **查询重写**：优化 SQL 语句，如 **谓词下推、合并子查询、消除冗余字段**。  
- **索引选择**：数据库优化器会选择合适的 **B+ 树索引** 或 **全表扫描**。  
- **执行计划**：数据库优化器生成查询计划，决定 **表连接顺序、索引使用情况**。  

#### **（3）执行 SQL**
- **获取数据**：如果有索引，则走索引查找；否则执行全表扫描。  
- **缓存检查**：检查是否命中数据库缓存（如 MySQL Buffer Pool）。  
- **结果返回**：返回查询结果，数据库可能会进行排序、聚合等计算。  

---

### **2. 查询优化策略**
查询优化的核心目标是 **减少 I/O、优化索引、降低 CPU 计算开销**。  

#### **（1）索引优化**
- **使用合适的索引**（B+ 树索引、哈希索引、全文索引）。  
- **避免索引失效**（如 `LIKE '%abc%'`，`!=`，`OR` 可能导致全表扫描）。  
- **索引覆盖**：让查询的数据 **全部命中索引**，避免回表。  
- **索引选择性**：`cardinality` 越高，索引越有价值。  

#### **（2）SQL 语句优化**
- **避免 SELECT ***，仅查询需要的字段**。  
- **避免 OR**，用 **UNION ALL** 或 **IN** 替代。  
- **尽量让筛选条件中的 **`WHERE` 字段走索引。  
- **小表驱动大表**（减少嵌套查询）。  

#### **（3）EXPLAIN 分析执行计划**
使用 `EXPLAIN` 命令查看 SQL 执行计划：
```sql
EXPLAIN SELECT * FROM users WHERE age > 30;
```
- **type='index' 或 'range'**：较优，能利用索引。  
- **type='ALL'**：全表扫描，可能需要优化索引。  

#### **（4）缓存 & 分片**
- **缓存热点数据**：使用 Redis 进行数据缓存，减少数据库压力。  
- **数据库分库分表**：使用分片方案 **（水平分表/垂直分表）** 处理大数据量。  

---

### **3. 查询优化总结**
| **优化点**       | **方法**                     |
| ---------------- | ---------------------------- |
| **索引优化**     | 选择合适的索引，避免索引失效 |
| **SQL 语法优化** | 避免 `SELECT *`，避免 `OR`   |
| **EXPLAIN 分析** | 观察 `type` 是否为 `ALL`     |
| **缓存优化**     | 使用 Redis 缓存热点数据      |
| **数据库分片**   | 分库分表，减少单库负载       |

数据库查询优化是 **后端性能优化** 的核心，掌握 **索引 + SQL 优化 + 缓存** 是面试的重点。





# mysql的引擎

## InnoDB是默认引擎

### innodb与MyISAM的区别

### **MySQL 存储引擎概述**  
MySQL 支持多种存储引擎，常见的包括 **InnoDB、MyISAM、Memory、CSV、Archive、NDB** 等，其中 **InnoDB** 是 MySQL 5.5 及以上版本的默认存储引擎。不同的存储引擎适用于不同的应用场景，选择合适的存储引擎可以显著提高数据库性能和数据管理能力。

---

### **1. MySQL 支持的存储引擎**
| 存储引擎           | 事务支持 | 索引类型                 | 锁机制 | 适用场景             |
| ------------------ | -------- | ------------------------ | ------ | -------------------- |
| **InnoDB**         | ✅ 支持   | B+树索引，支持聚簇索引   | 行级锁 | 高并发，事务处理     |
| **MyISAM**         | ❌ 不支持 | B+树索引，不支持聚簇索引 | 表级锁 | 读多写少的查询场景   |
| **Memory**         | ❌ 不支持 | 哈希索引/B+树索引        | 表级锁 | 高速缓存，临时表     |
| **CSV**            | ❌ 不支持 | 无索引                   | 无锁   | 纯文本存储，数据交换 |
| **Archive**        | ❌ 不支持 | 仅支持 B+树索引          | 行级锁 | 归档数据，存储日志   |
| **NDB（Cluster）** | ✅ 支持   | B+树索引                 | 行级锁 | 高可用分布式存储     |

---

### **2. 为什么 InnoDB 是 MySQL 默认存储引擎？**
MySQL 从 **5.5.5 版本（2010年）** 开始，默认存储引擎由 MyISAM 改为 **InnoDB**，主要原因如下：

#### **（1）支持事务**
InnoDB 是 **MySQL 中唯一完全支持 ACID 事务** 的存储引擎，而 MyISAM **不支持事务**。ACID 特性包括：
- **A（原子性）**：事务操作要么全部执行，要么全部回滚。
- **C（一致性）**：事务执行后，数据保持一致性。
- **I（隔离性）**：事务之间互不干扰，防止脏读、幻读。
- **D（持久性）**：事务提交后，数据永久存储，不会丢失。

#### **（2）行级锁 vs. 表级锁**
- **InnoDB** 使用 **行级锁**，在高并发场景下性能更优。
- **MyISAM** 采用 **表级锁**，当数据更新时会锁住整张表，影响并发性能。

#### **（3）支持外键**
- **InnoDB** 支持外键约束（`FOREIGN KEY`），保证数据完整性。
- **MyISAM** 不支持外键，数据一致性需要应用程序控制。

#### **（4）支持崩溃恢复**
- **InnoDB** 采用 **WAL（Write-Ahead Logging）** 机制，使用 **Redo Log（重做日志）** 和 **Undo Log（回滚日志）**，保证数据库崩溃后可以恢复数据。
- **MyISAM** 没有日志机制，数据库崩溃时可能会导致数据丢失。

#### **（5）支持 MVCC（多版本并发控制）**
- **InnoDB** 支持 **MVCC（Multi-Version Concurrency Control）**，能有效避免 **幻读、脏读、不可重复读** 等问题，提高并发性能。
- **MyISAM** 不支持 MVCC，所有操作都是直接锁定表或行，影响读写性能。

---

### **3. InnoDB vs. MyISAM 的核心区别**
| 对比项       | **InnoDB**                    | **MyISAM**                   |
| ------------ | ----------------------------- | ---------------------------- |
| **事务**     | ✅ 支持 ACID 事务              | ❌ 不支持                     |
| **锁机制**   | 行级锁，适合高并发            | 表级锁，读多写少场景         |
| **索引结构** | B+树索引，**支持聚簇索引**    | B+树索引，**不支持聚簇索引** |
| **外键**     | ✅ 支持                        | ❌ 不支持                     |
| **存储方式** | 数据和索引分开存储            | 数据和索引分开存储           |
| **崩溃恢复** | ✅ 支持（Redo Log & Undo Log） | ❌ 不支持                     |
| **全文索引** | 5.6 之后支持                  | ✅ 支持                       |
| **适用场景** | 高并发、事务处理              | 读密集型、数据分析           |

---

### **4. InnoDB 与 MyISAM 适用场景**
#### **（1）使用 InnoDB**
- **OLTP（在线事务处理）应用**
- **高并发读写**（行级锁提升性能）
- **数据一致性要求高**（支持事务）
- **需要外键约束**
- **如：银行系统、订单管理、电商交易系统**

#### **（2）使用 MyISAM**
- **读密集型应用（日志系统、全文搜索）**
- **不需要事务**
- **数据分析（如 BI 系统）**
- **如：博客系统、CMS、统计报表**

---

### **5. 如何切换存储引擎？**
#### **（1）查看当前表的存储引擎**
```sql
SHOW TABLE STATUS WHERE Name = 'users';
```

#### **（2）修改表的存储引擎**
```sql
ALTER TABLE users ENGINE = InnoDB;
```

#### **（3）查看 MySQL 默认存储引擎**
```sql
SHOW VARIABLES LIKE 'default_storage_engine';
```

#### **（4）修改 MySQL 默认存储引擎**
修改 MySQL 配置文件（`my.cnf` 或 `my.ini`）：
```ini
[mysqld]
default-storage-engine=InnoDB
```
然后重启 MySQL 服务：
```bash
service mysql restart
```

---

### **6. 总结**
- **InnoDB 是 MySQL 默认存储引擎**，支持事务、行级锁、MVCC、外键，适用于高并发应用。
- **MyISAM 适合读多写少的场景**，但不支持事务，也不支持行级锁。
- **如何选择？**
  - **事务系统（电商、金融）用 InnoDB**
  - **日志、搜索、统计分析用 MyISAM**
- **在高并发写入场景下，InnoDB 更具优势**，这是 MySQL 选择它作为默认存储引擎的主要原因。

---





# -------------------------------------



# 索引

<img src="Java_MySQL/image-20250306161656931.png" alt="image-20250306161656931" style="zoom:50%;" />

<img src="Java_MySQL/image-20250306161745867.png" alt="image-20250306161745867" style="zoom:50%;" />



原文直接去看，这里再介绍一下联合索引

## 联合索引-**最左匹配原则**

<img src="Java_MySQL/image-20250325162451525.png" alt="image-20250325162451525" style="zoom:50%;" />

<img src="Java_MySQL/image-20250325162513070.png" alt="image-20250325162513070" style="zoom:50%;" />











## 聚簇索引和非聚簇索引的区别

<img src="Java_MySQL/1721709935338-fe01a58d-da89-47b5-9288-0f0e966937ca.png" alt="img" style="zoom: 67%;" />

<img src="Java_MySQL/image-20250306162832317.png" alt="image-20250306162832317" style="zoom:50%;" />



## MySQL主键是聚簇索引

<img src="Java_MySQL/image-20250306162932199.png" alt="image-20250306162932199" style="zoom:50%;" />



## 什么字段适合当做主键

- 字段具有唯一性，且不能为空的特性
- 字段最好的是有递增的趋势的，如果字段的值是随机无序的，可能会引发页分裂的问题，造型性能影响
- 不建议用业务数据作为主键，比如会员卡号、订单号、学生号之类的，因为我们无法预测未来会不会因为业务需要，而出现业务字段重复或者重用的情况。
- 通常情况下会用自增字段来做主键，对于单机系统来说是没问题的。但是，如果有多台服务器，各自都可以录入数据，那就不一定适用了。因为如果每台机器各自产生的数据需要合并，就可能会出现主键重复的问题，这时候就需要考虑分布式 id 的方案了。



## 性别字段能加索引么

https://xiaolincoding.com/interview/mysql.html#性别字段能加索引么-为啥



## 表中十个字段，你主键用自增ID还是UUID，为什么？

### **主键选择：自增 ID vs UUID**

在 MySQL 设计表结构时，选择主键（Primary Key）通常有两种方案：
1. **自增 ID（INT / BIGINT + AUTO_INCREMENT）**
2. **UUID（VARCHAR(36) 或 BINARY(16)）**

两者各有优缺点，具体选择取决于业务需求和性能考虑。下面详细分析它们的优缺点以及适用场景。

---

### **1. 自增 ID（AUTO_INCREMENT）**
**定义：**  
自增 ID 通常是 `INT` 或 `BIGINT`，数据库会自动生成连续的整数作为主键。

```sql
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);
```

#### **✅ 优势**
1. **存储空间小，查询性能高**  
   - `INT` (4字节) 或 `BIGINT` (8字节) 比 `UUID`（36字节）占用更少的存储空间。
   - B+ 树索引更紧凑，**IO 更少，查询更快**。

2. **索引维护成本低**  
   - InnoDB 的**主键索引是聚簇索引（Clustered Index）**，自增 ID 使数据按插入顺序存储，减少索引分裂和磁盘碎片。

3. **自增 ID 更易读、更易调试**  
   - 例如，`id=10086` 直观易读，而 `UUID=550e8400-e29b-41d4-a716-446655440000` 难以记忆。

4. **支持 MySQL 自增机制**  
   - 省去了手动生成 ID 的步骤，代码简洁。

#### **❌ 缺点**
1. **容易被猜测**  
   - 由于 ID 是递增的，攻击者可以推测出系统中有多少条数据，从而暴力枚举接口。

2. **数据迁移/分库分表可能有冲突**  
   - 多个数据库实例插入数据时可能出现**主键冲突**，需要设计全局唯一 ID 方案（如雪花算法）。

3. **不适用于分布式系统**  
   - 如果有多个数据库实例，主键必须唯一，而 MySQL 的 `AUTO_INCREMENT` 机制在多个实例间不共享。

---

### **2. UUID（VARCHAR(36) / BINARY(16)）**
**定义：**  
UUID（通用唯一标识符）是一种 128 位的唯一标识符，通常以 `VARCHAR(36)` 存储，也可以转换为 `BINARY(16)` 以减少存储空间。

示例：
```sql
CREATE TABLE users (
    id CHAR(36) PRIMARY KEY,  -- UUID 存储
    name VARCHAR(50)
);
```
或者优化为 `BINARY(16)`：
```sql
CREATE TABLE users (
    id BINARY(16) PRIMARY KEY,  -- 使用压缩存储
    name VARCHAR(50)
);
```

#### **✅ 优势**
1. **全局唯一性**  
   - UUID 是**分布式生成**的，适用于**多数据库实例、分布式系统**，避免主键冲突。

2. **不易被猜测**  
   - 由于 UUID 不是连续的，攻击者无法预测 ID，提高安全性。

3. **适用于数据迁移和合并**  
   - 由于 UUID 保证唯一性，多个数据库合并时不会有 ID 冲突。

#### **❌ 缺点**
1. **存储占用大，影响性能**
   - `UUID` 存储为 `VARCHAR(36)`，占用**36 字节**，比 `INT (4字节)` 或 `BIGINT (8字节)` 大很多，索引会变得更大，查询更慢。
   - **优化方式：使用 BINARY(16) 存储 UUID**，但不易读。

2. **插入顺序无序，影响索引性能**
   - UUID 是**随机生成的**，新数据可能插入到 B+ 树的任何位置，导致**索引碎片化，性能下降**。
   - **优化方式：使用 time-based UUID（如 UUIDv1） 或 重新排序 UUID**，让 ID 具有时间顺序。

3. **不易调试**
   - 手动查询或调试时，UUID 过长且不直观。

---

### **3. 如何选择？**
| 需求/特性      | 自增 ID (AUTO_INCREMENT)   | UUID (VARCHAR/BINARY)  |
| -------------- | -------------------------- | ---------------------- |
| **查询性能**   | ✅ 快（索引小）             | ❌ 慢（索引大）         |
| **存储空间**   | ✅ 小（4-8 字节）           | ❌ 大（16-36 字节）     |
| **索引效率**   | ✅ 插入有序，索引维护成本低 | ❌ 随机插入，碎片化严重 |
| **分布式支持** | ❌ 需要额外处理冲突         | ✅ 天然全局唯一         |
| **数据迁移**   | ❌ 可能有 ID 冲突           | ✅ 不会冲突             |
| **安全性**     | ❌ 易被猜测                 | ✅ 不易被猜测           |
| **可读性**     | ✅ 直观                     | ❌ 复杂                 |

---

### **4. 结论**
- **一般业务推荐使用 `自增 ID`**
  - 存储空间小，查询快，索引效率高。
  - 适用于 **单数据库实例、查询性能优先** 的系统（如 CMS、ERP）。
  - **适合互联网后端、管理系统等场景**。

- **分布式、高并发、大规模数据推荐 `UUID（优化存储）`**
  - 如果是**分布式系统或微服务架构**，推荐 UUID（但要优化存储方式）。
  - **推荐使用 `BINARY(16)` 而不是 `VARCHAR(36)`**，提高存储效率。

- **进阶方案：UUID + 时间顺序优化**
  - 如果必须用 UUID，可使用 **UUIDv1（带时间信息）**，或**使用 UUIDv4 并重新排序**，降低索引碎片化。

---

### **5. 参考优化方案**
如果要在分布式系统使用 UUID，同时优化查询性能，可以：
1. **使用 `UUID_TO_BIN()` 存储为 `BINARY(16)`**：
   ```sql
   INSERT INTO users (id, name) VALUES (UUID_TO_BIN(UUID()), 'Alice');
   ```
   - 这样可以减少索引占用，提高查询效率。

2. **使用时间排序的 UUID（UUIDv1）**：
   - UUIDv1 **带时间戳**，可以部分缓解随机插入问题。

3. **使用雪花算法（Snowflake ID）**：
   - 例如 Twitter 的 **Snowflake ID（64 位整型）**，包含时间戳、机器 ID、自增序列，适用于高并发场景：
   ```shell
   0000000000000000000000000000000000000000000000000000000000000000
   | timestamp (41 bits) | machine ID (10 bits) | sequence (12 bits) |
   ```
   - 这种方案比 UUID 高效，同时支持分布式系统。

---

### **6. 总结**
- **单机 MySQL：用自增 ID（AUTO_INCREMENT）**
- **分布式系统：用 UUID（优化存储，BINARY(16)）**
- **高并发+分布式：用 Snowflake ID 或优化的 UUID**

如果你的系统是**普通业务表**，推荐用 **自增 ID**，因为它性能最好。如果你的系统需要 **分布式唯一 ID**，可以考虑 **UUID（BINARY(16)）或雪花算法**。



## 查询数据时，到了B+树的叶子节点，之后的查找数据是如何做？

### **MySQL B+树索引在叶子节点的查找过程**
在 MySQL 的 InnoDB 存储引擎中，索引一般是 **B+树（B+Tree）** 结构。当查询数据时，搜索路径最终会到达 **B+树的叶子节点**，之后的查找方式取决于索引的类型和查询条件。  

---

### **1. B+树的基本结构**
B+树是一种 **多叉平衡树**，每个节点包含多个键值。其特点：
- **非叶子节点** 仅存储键值（不存数据），用于索引和查找路径。
- **叶子节点** 存储完整的数据（聚簇索引）或主键指针（二级索引）。
- **叶子节点之间有双向链表**，支持**范围查询**和**顺序查询**优化。

---

### **2. 叶子节点的数据查找**
#### **（1）主键索引（聚簇索引，Clustered Index）**
> 叶子节点存储 **完整的行数据**  

如果使用 **主键索引（Primary Key Index）** 进行查询，例如：
```sql
SELECT * FROM users WHERE id = 10086;
```
- MySQL 按 B+树的路径查找到叶子节点。
- **叶子节点直接存储完整的行数据**，所以查找到目标 ID 后，数据已在内存中，直接返回。

✅ **特点：**
- 叶子节点存储了完整行数据，**不需要回表**。
- 适用于 `SELECT * FROM table WHERE 主键 = ?` 的查询。

---

#### **（2）二级索引（非聚簇索引，Secondary Index）**
> 叶子节点存储 **主键值**，需要 **回表查询**  

如果使用二级索引（如 `name` 字段建立索引）：
```sql
SELECT * FROM users WHERE name = 'Alice';
```
- B+树索引先找到 `name = 'Alice'` 在**索引的叶子节点**中的位置。
- **叶子节点存的是主键 ID**，例如 `id = 10086`。
- 需要**回表查询（回到聚簇索引 B+树），通过主键 ID 查找完整行数据**。

✅ **特点：**
- 叶子节点不存完整数据，**存主键 ID**，查找数据时需要**回表**。
- 适用于 `WHERE 非主键字段 = ?` 的查询。

---

#### **（3）索引覆盖（覆盖索引，Covering Index）**
> 叶子节点存储 **索引字段 + 一些额外数据**，**避免回表**  

如果查询的字段**全部**包含在二级索引中，例如：
```sql
SELECT name, age FROM users WHERE name = 'Alice';
```
假设 `name` 建了索引，并且 **索引存储了 `age`**：
- MySQL 在 `name` 索引的 **叶子节点** 直接找到 `name = 'Alice'` 的记录。
- 因为 `age` 也在索引中，**直接返回结果，不需要回表**。

✅ **特点：**
- 叶子节点存储了**所有查询字段**，**避免回表**，提高查询效率。
- **索引覆盖查询**比普通二级索引查询更快。

---

### **3. 叶子节点查找的三种情况总结**
| 查找方式                   | 叶子节点存储内容 | 是否回表 | 查询特点             |
| -------------------------- | ---------------- | -------- | -------------------- |
| **主键索引（聚簇索引）**   | 完整数据行       | ❌ 不需要 | 查询效率最高         |
| **二级索引（非聚簇索引）** | 主键 ID          | ✅ 需要   | 先查索引，再回表     |
| **覆盖索引**               | 需要的查询字段   | ❌ 不需要 | 查询效率高，避免回表 |

---

### **4. 叶子节点数据的查找优化**
**如何让查询更快？**
- **主键查询**：选择合适的 **主键索引（聚簇索引）**，尽量基于主键查询数据。
- **减少回表**：设计**覆盖索引**，使查询字段包含在二级索引中，避免回表。
- **使用合适的索引**：避免 `LIKE '%xxx'` 这样的查询，影响索引效率。

---

### **5. 例子：优化 MySQL 查询**
#### **示例 1：二级索引导致回表**
```sql
SELECT * FROM users WHERE name = 'Alice';
```
🔴 **问题**：`name` 是索引，但 `SELECT *` 需要所有字段，**必须回表**。

✅ **优化：使用覆盖索引**
```sql
SELECT name, age FROM users WHERE name = 'Alice';
```
- 只查询索引中已有的 `name, age`，避免回表，查询更快。

---

#### **示例 2：主键查询（最优）**
```sql
SELECT * FROM users WHERE id = 10086;
```
✅ **最优查询方式**，因为 `id` 是聚簇索引，叶子节点直接存储完整数据。

---

### **6. 总结**
- MySQL 索引基于 **B+树**，查询时会查找到**叶子节点**，然后返回数据。
- **主键索引（聚簇索引）** 的叶子节点存完整数据，**无需回表**，查询最快。
- **二级索引（非聚簇索引）** 叶子节点存 **主键 ID**，查询时需要**回表**，性能稍差。
- **覆盖索引（Covering Index）** 可以避免回表，提高查询速度。

🔥 **优化查询时，尽量使用主键索引或覆盖索引，避免回表，提高性能！**





## mysql B+叶子结点是双向

是的，**MySQL InnoDB 存储引擎的 B+ 树索引的叶子节点是** **双向链表**。  

---

### **1. 为什么 B+ 树的叶子节点是双向链表？**
B+ 树的 **叶子节点存储了实际数据或主键值**，并且 **所有叶子节点通过双向链表连接**，主要原因如下：
- **支持范围查询（BETWEEN、ORDER BY）**  
  - 叶子节点的双向链表结构 **可以顺序遍历**，提高范围查询的效率。
  - 例如：
    ```sql
    SELECT * FROM users WHERE age BETWEEN 20 AND 30;
    ```
    - MySQL 先通过 B+ 树索引找到 `age = 20` 的位置。
    - 然后直接沿着**双向链表**顺序查找 `age = 30`，而不需要回溯 B+ 树的层级结构。

- **提高 ORDER BY 查询效率**  
  - 假设 `age` 字段建立了索引：
    ```sql
    SELECT * FROM users ORDER BY age ASC;
    ```
    - MySQL 只需 **从最左叶子节点开始，顺序遍历链表**，不需要回到根节点或非叶子节点，提高查询性能。

- **支持反向遍历**  
  - 由于叶子节点是**双向链表**，可以支持 `ORDER BY DESC` 的高效查询：
    ```sql
    SELECT * FROM users ORDER BY age DESC;
    ```
    - 只需从最右叶子节点开始，顺序向左遍历链表即可。

---

### **2. B+ 树叶子节点的结构**
B+ 树的叶子节点包含：
1. **索引字段的值**
2. **主键 ID（如果是二级索引）**
3. **完整行数据（如果是聚簇索引）**
4. **指向下一个叶子节点的指针（右指针）**
5. **指向上一个叶子节点的指针（左指针）**

示意图如下：
```
            (非叶子节点)
           ┌───┬───┬───┐
           │ 10│ 20│ 30│
           └───┴───┴───┘
             ↓    ↓    ↓
      ┌──────┬──────┬──────┐
      │  1~9 │ 10~19│ 20~29│ (叶子节点)
      ├──────┼──────┼──────┤
左←→  │  5  │  15  │  25  │ ←→ 右 (双向链表)
      └──────┴──────┴──────┘
```
- **中间层（非叶子节点）** 只是存储索引值，不存数据。
- **叶子节点存储完整数据，并通过** **双向链表连接**。

---

### **3. B+ 树 vs. B 树的区别（为什么 B+ 树适合数据库？）**
| **特性**         | **B 树**             | **B+ 树**（MySQL InnoDB）            |
| ---------------- | -------------------- | ------------------------------------ |
| **数据存储位置** | 所有节点都存数据     | **只有叶子节点存数据**               |
| **叶子节点结构** | 无特殊连接           | **双向链表连接**                     |
| **范围查询**     | 需要回溯树的各层索引 | **直接顺序遍历叶子节点（更快）**     |
| **ORDER BY**     | 需要多次回溯和遍历   | **直接沿着双向链表顺序遍历（更快）** |

✅ **B+ 树更适合数据库索引，因为叶子节点双向链表结构支持高效的范围查询和排序。**

---

### **4. 总结**
1. **MySQL InnoDB 存储引擎的 B+ 树叶子节点是双向链表**，用于提高范围查询 (`BETWEEN`)、`ORDER BY` 和倒序遍历的效率。
2. **B+ 树的叶子节点存储完整数据（聚簇索引）或主键 ID（二级索引）**，而非叶子节点仅存索引值，提高索引效率。
3. **相较于 B 树，B+ 树由于叶子节点的双向链表特性，能更高效地执行范围查询和排序查询**。

🚀 **因此，MySQL 选择 B+ 树作为索引结构，是性能优化的最佳选择！**





## MySQL为什么用B+树结构？和其他结构比的优点？

MySQL 的 **InnoDB** 存储引擎默认使用 **B+ 树（B+ Tree）** 作为索引结构，主要用于 **聚簇索引（Clustered Index）** 和 **辅助索引（Secondary Index）**。  

**选择 B+ 树的主要原因：**

1. **适合磁盘存储，减少 I/O 操作，提高查询效率**  
2. **支持范围查询、顺序访问，性能稳定**  
3. **分层结构平衡，查询复杂度低（O(log N)）**  
4. **相比 B-树 和 哈希索引，B+ 树更适合数据库索引**

---

### **1. B+ 树的基本特性**
B+ 树是 **平衡多路搜索树（Balanced Multi-way Search Tree）** 的一种变体，具有以下特性：

- **非叶子节点只存储索引，不存储数据**（仅用于加速查找）
- **数据仅存储在叶子节点**，并且 **所有叶子节点通过指针连接**（支持区间查询）
- **所有叶子节点的深度相同**，保证树的平衡性
- **节点的分支数较多（高阶树）**，减少树的高度，降低磁盘 I/O 次数

---

### **2. B+ 树 vs. 其他索引结构**

#### **2.1 B+ 树 vs. B- 树**
| 对比项           | B+ 树                                | B- 树                              |
| ---------------- | ------------------------------------ | ---------------------------------- |
| **数据存储位置** | 仅叶子节点存储数据                   | 所有节点都存数据                   |
| **范围查询**     | 叶子节点有链表指针，支持快速范围查询 | 需要中序遍历整个树，性能较差       |
| **磁盘 I/O**     | 更少（层级少，查询更快）             | 较多（层级相对深）                 |
| **单次查询性能** | 需要访问叶子节点                     | 可能提前命中数据                   |
| **稳定性**       | 读取性能稳定，树的结构更规整         | 可能出现数据分布不均导致查询不稳定 |

**总结：**  
- B+ 树**更适合数据库索引**，因为它的 **叶子节点有序存储，并且支持顺序扫描**，适合**范围查询**和**排序查询**。  
- B- 树适合**小型数据存储**，但对于数据库索引，范围查询效率不如 B+ 树。

---

#### **2.2 B+ 树 vs. 哈希索引**
| 对比项       | B+ 树                      | 哈希索引                             |
| ------------ | -------------------------- | ------------------------------------ |
| **查询方式** | 适合范围查询、模糊查询     | 仅支持等值查询                       |
| **磁盘存储** | 适用于磁盘存储（减少 I/O） | 适用于内存存储                       |
| **顺序查询** | 叶子节点链表可支持         | 无法进行范围查询                     |
| **哈希冲突** | 无                         | 可能会发生冲突，影响查询速度         |
| **适用场景** | 适用于**大部分数据库索引** | 适用于**高频等值查询**（如缓存系统） |

**总结：**
- **哈希索引适合** **`WHERE id = 123`** 这样的**精准查找**，但不支持范围查询。
- **B+ 树索引适合数据库存储**，可支持 **范围查询**、**排序查询**，更通用。

---

#### **2.3 B+ 树 vs. 跳表（Skip List）**
| 对比项         | B+ 树                | 跳表                      |
| -------------- | -------------------- | ------------------------- |
| **查询复杂度** | O(log N)             | O(log N)                  |
| **范围查询**   | 支持                 | 支持（但性能一般）        |
| **索引存储**   | 磁盘存储，减少 I/O   | 适用于内存存储            |
| **应用场景**   | 适用于磁盘数据库索引 | 适用于 Redis 等内存数据库 |

**总结：**
- 跳表主要用于 **Redis** 这样的 **内存数据库**，适合**高并发场景**。
- **B+ 树适用于磁盘数据库**，减少 I/O，提高查询效率。

---

### **3. B+ 树的优点总结**
1. **磁盘 I/O 少，查询更快**  
   - **每个节点存多个索引值（多路平衡树），减少磁盘访问次数**，提高查询效率。
   - 树的高度低，通常 **3~4 层即可索引百万级数据**。

2. **支持范围查询、排序查询**
   - 叶子节点**按顺序存储数据**，并且**通过指针相连**，可以**快速遍历区间数据**。

3. **查询性能稳定**
   - 由于**所有数据都存储在叶子节点**，查询时**必须走到叶子节点**，查询时间稳定。

4. **支持批量插入、删除**
   - 由于 B+ 树是**平衡树**，增删数据时**自动保持平衡**，不会像二叉树那样退化成链表。

5. **适用于大规模数据存储**
   - **相比哈希索引和跳表**，B+ 树更适合 **磁盘数据库**，能在**磁盘存储+大数据量查询**中保持高效。

---

### **4. 为什么 InnoDB 选择 B+ 树作为索引？**
- **事务支持（ACID）**：  
  - B+ 树适用于 **磁盘存储**，减少 I/O，提高事务效率。
- **支持聚簇索引**：  
  - InnoDB **主键索引（聚簇索引）就是 B+ 树**，数据存储在叶子节点，主键范围查询很快。
- **优化磁盘读取**：  
  - 数据块按页存储，每次读取一整页（通常 16KB），B+ 树能**减少访问磁盘的次数**。

---

### **5. 结论**
- **B+ 树比 B- 树更适合数据库索引**，因为**查询稳定**，支持**范围查询**，减少 I/O。
- **相比哈希索引，B+ 树支持范围查询，不容易发生哈希冲突**。
- **相比跳表，B+ 树适用于磁盘存储，适合 MySQL 这样的关系型数据库**。
- **MySQL InnoDB 默认使用 B+ 树索引**，既支持高效查询，又能保持事务的一致性。

---
### **6. 你可能还想问**
**1. B+ 树索引适用于哪些查询？**  
   - **适用于大部分查询**，如：
     ```sql
     SELECT * FROM users WHERE id = 100;  -- 精确查询
     SELECT * FROM users WHERE age > 18;  -- 范围查询
     SELECT * FROM users ORDER BY age;    -- 排序查询
     ```

**2. 什么时候不适用 B+ 树索引？**  
   - **低选择性的字段**（如 `性别` 只有 `男/女`，索引作用不大）。
   - **小表**（数据量很小，索引反而增加管理开销）。
   - **高频点查询**（如 Redis 适合哈希索引）。

如果你有更具体的问题，比如 **如何优化 B+ 树索引的使用**，可以继续问我！😃











## [#](https://xiaolincoding.com/interview/mysql.html#联合索引的实现原理)联合索引的实现原理？

### **联合索引（Composite Index）是什么？**
**联合索引（Composite Index）**，也称为**复合索引**，是指**在多个列上建立的索引**。  
相比单列索引，联合索引可以优化多列的查询，提高查询效率。  

#### **示例：创建联合索引**
假设我们有一个 `users` 表，包含 `id`、`name`、`age` 和 `city` 四个字段：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50)
);
```
现在，我们创建一个 **`(age, city)` 的联合索引**：
```sql
CREATE INDEX idx_age_city ON users(age, city);
```
这样，MySQL 就会在 `(age, city)` 这两个列上创建一个 **B+ 树索引**，提高查询效率。

---

### **联合索引的原理**
MySQL **联合索引** 依然基于 **B+ 树** 进行存储，**索引的排列顺序** 会影响查询效率。  

对于 `idx_age_city (age, city)` 这个索引：
- MySQL **会按照 `age` 进行排序**，`age` **相同时，再按照 `city` 进行排序**。
- 查询时，会**优先使用索引的最左列**（**最左匹配原则**）。

示意图（B+ 树索引结构）：  
```
(age, city) 联合索引：
----------------------------------
| age  | city  | id（数据）  |
----------------------------------
| 18   | BJ    | ...        |
| 18   | SH    | ...        |
| 20   | GZ    | ...        |
| 22   | SZ    | ...        |
| 22   | BJ    | ...        |
----------------------------------
```
可以看出，数据是按照 **age -> city** 进行排序的，因此 MySQL 在查询时可以 **快速找到符合条件的数据**。

---

### **如何使用联合索引？**
联合索引的使用遵循 **最左匹配原则**，也就是说，**查询必须从索引的最左列开始，否则索引无法生效！**

#### **索引能生效的查询**
假设我们创建了 `idx_age_city (age, city)` 这个索引：
```sql
CREATE INDEX idx_age_city ON users(age, city);
```
那么，以下查询可以**正确利用索引**：
```sql
-- ✅ 使用了 age，能用索引
SELECT * FROM users WHERE age = 20;

-- ✅ 使用了 age 和 city，能用索引
SELECT * FROM users WHERE age = 20 AND city = 'BJ';

-- ✅ 范围查询时，age 用索引，city 仍然可用
SELECT * FROM users WHERE age >= 20 AND city = 'BJ';
```

#### **索引无法生效的查询**
如果查询**不从最左列 `age` 开始**，索引就会失效：
```sql
-- ❌ 只查询 city，无法使用索引
SELECT * FROM users WHERE city = 'BJ';

-- ❌ age 使用了函数，索引失效
SELECT * FROM users WHERE age + 1 = 21;
```
原因是：  
- **索引按照 `age` 排序**，如果不从 `age` 这个字段开始匹配，MySQL **无法利用索引加速查询**。
- **索引列不能使用函数或计算**，否则 MySQL 无法利用索引。

---

### **联合索引 vs. 单列索引**
| 类型                     | 查询方式                         | 是否能使用索引     | 适用场景                           |
| ------------------------ | -------------------------------- | ------------------ | ---------------------------------- |
| **单列索引**             | `WHERE age = 20`                 | ✅                  | 适用于只查询单个字段的情况         |
| **单列索引**             | `WHERE age = 20 AND city = 'BJ'` | ❌ 需要创建多个索引 | 需要多个索引，性能可能不如联合索引 |
| **联合索引 (age, city)** | `WHERE age = 20 AND city = 'BJ'` | ✅                  | 多列查询更高效，减少回表查询       |

**总结**：  
- **单列索引** 适合单个字段的查询，但**多个单列索引不一定比联合索引好**。  
- **联合索引** 适合多字段查询，减少回表查询，**但必须注意最左匹配原则**。

---

### **什么时候使用联合索引？**
#### **✅ 适合使用联合索引的情况**
1. **多列经常一起出现在 `WHERE` 条件中**
   ```sql
   SELECT * FROM users WHERE age = 25 AND city = 'SH';
   ```
2. **组合查询比单列查询更频繁**
   - 如果 `age` 和 `city` 经常一起查询，而 `city` 单独查询较少，则 `(age, city)` 的联合索引更优。
3. **需要提高范围查询的效率**
   
   ```sql
   SELECT * FROM users WHERE age > 20 AND city = 'BJ';
   ```
   - **联合索引支持 `age` 的范围查询，同时能利用 `city` 进行过滤**。

#### **❌ 不适合使用联合索引的情况**
1. **查询时不会使用索引的第一列**
   - 如果经常只用 `city` 查询，而很少用 `age`，那么 `(age, city)` 这个索引就不合适。
   ```sql
   -- ❌ 只用 city，无法使用 (age, city) 索引
   SELECT * FROM users WHERE city = 'SH';
   ```
   - 解决方案：**可以创建 `city` 的单独索引**。

2. **索引列的选择性不高**
   
   - **如果 `age` 只有 10 个不同的值（如 10, 20, 30…）**，那索引的区分度很低，查询优化效果有限。
   - 解决方案：**优先选择高区分度的列放在前面**。

---

### **总结**
1. **联合索引可以提高多列查询的性能**，但必须**遵循最左匹配原则**。
2. **查询必须包含索引的最左列，否则索引可能失效**。
3. **适用于多列频繁一起查询的情况**，能减少回表，提高查询效率。
4. **单列索引 vs. 联合索引的选择**，取决于**查询的具体模式**：
   - **如果 `WHERE` 主要查询单个字段 → 使用单列索引**
   - **如果 `WHERE` 经常同时查询多个字段 → 使用联合索引**

如果你有更具体的 MySQL 索引优化问题，可以继续问我！😃





## 创建联合索引时需要注意什么？

<img src="Java_MySQL/image-20250325190823504.png" alt="image-20250325190823504" style="zoom:50%;" />

## 索引失效

<img src="Java_MySQL/image-20250325191022952.png" alt="image-20250325191022952" style="zoom:50%;" />

### **MySQL 索引失效的常见情况**
在 MySQL 中，索引可以极大提高查询性能，但某些情况下索引可能**无法生效**，导致 MySQL 进行 **全表扫描**（`EXPLAIN` 显示 `type=ALL`），降低查询效率。以下是常见的索引失效原因：

---

### **1. 隐式类型转换导致索引失效**
> **索引列的数据类型和查询条件的数据类型不匹配**，MySQL 需要进行类型转换，导致索引失效。

#### **示例**
假设 `id` 是 `INT` 类型：
```sql
SELECT * FROM users WHERE id = '100'; -- ❌ 失效
```
**问题**：`id` 是 `INT`，但查询传入的是字符串 `'100'`，MySQL 需要转换类型，导致索引失效。

✅ **正确做法**
```sql
SELECT * FROM users WHERE id = 100; -- ✅ 索引生效
```

---

### **2. 使用 `LIKE` 模糊查询时索引失效**
> **`LIKE` 查询时，如果前缀是通配符 (`%`) ，索引会失效。**

#### **示例**
```sql
SELECT * FROM users WHERE name LIKE '%Alice%'; -- ❌ 失效
```
**问题**：`%` 在前，MySQL **无法使用索引进行前缀匹配**，必须进行**全表扫描**。

✅ **正确做法**
```sql
SELECT * FROM users WHERE name LIKE 'Alice%'; -- ✅ 索引生效
```
- `LIKE 'Alice%'` 可利用 B+ 树索引，从 `Alice` 开始查找，提高效率。
- **如果必须使用 `%` 开头，可以考虑全文索引（FULLTEXT）。**

---

### **3. 计算/函数操作导致索引失效**
> **对索引字段进行计算或函数操作，MySQL 不能利用索引。**

#### **示例**

```sql
SELECT * FROM users WHERE YEAR(created_at) = 2024; -- ❌ 失效
```
**问题**：`YEAR(created_at)` 对 `created_at` 进行了计算，索引失效。

✅ **正确做法**
```sql
SELECT * FROM users WHERE created_at >= '2024-01-01' AND created_at < '2025-01-01'; -- ✅ 索引生效
```
**优化**：避免对索引字段做计算，改为范围查询。

---

### **4. `OR` 条件导致索引失效**
> **`OR` 连接多个字段时，如果只有一个字段有索引，索引可能会失效。**

#### **示例**

```sql
SELECT * FROM users WHERE id = 100 OR name = 'Alice'; -- ❌ 失效
```
**问题**：
- `id` 是索引，`name` 也可能是索引，但 `OR` 连接时，MySQL **可能无法使用单个索引**。

✅ **正确做法**
```sql
SELECT * FROM users WHERE id = 100
UNION
SELECT * FROM users WHERE name = 'Alice'; -- ✅ 可能使用索引
```
**优化**：
- 如果 `OR` 两侧字段都有索引，可以用 `UNION` 代替，提高索引利用率。

---

### **5. 复合索引未遵循最左匹配原则**
> **复合索引（联合索引）必须遵循“最左匹配”规则，否则索引可能失效。**

#### **示例**
假设有复合索引 `(name, age, city)`：
```sql
SELECT * FROM users WHERE age = 25 AND city = 'Beijing'; -- ❌ 失效
```
**问题**：
- **索引顺序是 `(name, age, city)`**，查询没有使用 `name`，索引失效。

✅ **正确做法**
```sql
SELECT * FROM users WHERE name = 'Alice' AND age = 25; -- ✅ 索引生效
```
**最左匹配原则**：
- **必须从左到右使用索引字段，不能跳过中间的字段。**
- **如果跳过索引的最左字段，索引会失效。**

---

### **6. `NOT IN` / `!=` 导致索引失效**
> **`NOT IN` 或 `!=` 会让 MySQL 放弃索引，进行全表扫描。**

#### **示例**

```sql
SELECT * FROM users WHERE id != 100; -- ❌ 失效
```
**问题**：`!=` 不能利用 B+ 树索引，导致全表扫描。

✅ **正确做法**
```sql
SELECT * FROM users WHERE id > 100 OR id < 100; -- ✅ 可能使用索引
```
**优化**：
- `NOT IN` 可能会索引失效，可以使用 `BETWEEN` 或 `OR` 替代。

---

### **7. `IS NULL` / `IS NOT NULL` 可能导致索引失效**
> **`IS NULL` 或 `IS NOT NULL` 可能无法使用索引，具体取决于 MySQL 版本。**

#### **示例**
```sql
SELECT * FROM users WHERE age IS NOT NULL; -- ❌ 可能失效
```
**问题**：
- 在某些版本的 MySQL 中，`IS NOT NULL` 可能无法使用索引，需要**额外优化**。

✅ **正确做法**
```sql
ALTER TABLE users ADD INDEX idx_age (age); -- ✅ 创建索引
SELECT * FROM users WHERE age >= 0; -- ✅ 可能使用索引
```
**优化**：
- **尽量避免 `IS NULL` 查询，可以设置默认值（如 `0` 或 `''`）。**
- **某些版本 MySQL 8.0+ 可能会优化 `IS NOT NULL` 查询，使索引生效。**

---

### **8. 使用 `ORDER BY` 时索引失效**
> **如果 `ORDER BY` 的字段不在索引中，或者 `ORDER BY` 与 `WHERE` 条件不匹配，索引可能失效。**

#### **示例**
```sql
SELECT * FROM users ORDER BY age; -- ❌ 可能失效
```
**问题**：
- `age` 没有索引，或者 `ORDER BY` 顺序与索引顺序不匹配。

✅ **正确做法**
```sql
SELECT * FROM users WHERE name = 'Alice' ORDER BY age; -- ✅ 索引生效（假设 `name, age` 是复合索引）
```
**优化**：
- `ORDER BY` **必须与索引顺序匹配**，否则可能会进行 `filesort`（额外排序操作）。

---

### **总结**
| **索引失效原因**              | **优化方案**                  |
| ----------------------------- | ----------------------------- |
| **隐式类型转换**              | 确保查询值的类型匹配          |
| **LIKE `%xxx%`**              | 使用 `LIKE 'xxx%'` 或全文索引 |
| **计算或函数**                | 避免对索引字段进行计算        |
| **OR 语句**                   | 用 `UNION` 替代 `OR`          |
| **复合索引未按顺序使用**      | 遵循**最左匹配原则**          |
| **`!=` / `NOT IN`**           | 改用 `BETWEEN` 或 `OR`        |
| **`IS NULL` / `IS NOT NULL`** | 避免 NULL，使用默认值         |
| **ORDER BY 索引不匹配**       | 确保 `ORDER BY` 和索引匹配    |

✅ **MySQL 性能优化的关键是合理使用索引，避免索引失效，提高查询效率！** 🚀



## 什么情况下会回表查询（覆盖索引



<img src="Java_MySQL/image-20250325191151495.png" alt="image-20250325191151495" style="zoom:50%;" />

### **回表查询 & 覆盖索引**
在 MySQL 中，索引的使用方式对查询性能影响很大，其中 **回表查询** 和 **覆盖索引** 是两个重要概念。

---

### **1. 什么情况下会发生回表查询？**
**回表查询（回表）** 指的是 **MySQL 查询时需要先通过索引查找，再回到主表获取数据** 的过程。  
回表查询通常发生在**使用二级索引（非聚簇索引）**时。

#### **回表查询的触发条件**

- **查询字段不在索引中**  
- **使用的是非主键索引（二级索引）**
- **InnoDB 存储引擎**
- **查询的数据不能通过索引直接获取**

---

#### **回表查询示例**
假设有如下 `users` 表：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    email VARCHAR(100),
    INDEX idx_name (name)  -- 在 name 字段上创建索引
);
```
#### **执行查询**
```sql
SELECT email FROM users WHERE name = 'Alice';
```
**回表流程：**
1. **索引扫描**：MySQL 在 `idx_name` 索引中找到 `name = 'Alice'` 对应的 `id`。
2. **回表查询**：通过 `id` 回到主表 `users`，获取 `email` 字段的值。

**回表示意图（B+树）**
```
idx_name (name, id)
  ├── ('Alice', 3)  -->  users表 (id = 3)  -->  读取 email
  ├── ('Bob', 7)
  ├── ('Charlie', 9)
```
因为 `email` **不在索引中**，所以 MySQL 需要**回表**到 `users` 表中获取完整数据。

---

### **2. 什么是覆盖索引？**
**覆盖索引（Covering Index）** 指的是 **查询所需的所有列都能从索引中获取，不需要回表**。

#### **覆盖索引的触发条件**
- **查询的字段全部在索引中** ✅
- **不需要回表查询** ✅

---

#### **覆盖索引示例**
```sql
SELECT name FROM users WHERE name = 'Alice';
```
**为什么不会回表？**
- `name` 已经是索引 `idx_name` 的一部分，MySQL **直接从索引获取数据**，不需要回表。

**覆盖索引的优势**
- **避免回表，提高查询效率**
- **减少 I/O 操作**
- **减少 CPU 计算量**

---

### **3. 如何利用覆盖索引优化查询？**
**（1）建立合适的索引**  
例如，如果查询经常使用 `name` 和 `email`，可以创建**联合索引**：
```sql
CREATE INDEX idx_name_email ON users(name, email);
```
这样，查询 `name` 和 `email` 时可以直接使用索引，无需回表：
```sql
SELECT name, email FROM users WHERE name = 'Alice'; -- ✅ 覆盖索引
```

**（2）尽量避免 `SELECT *`**  
```sql
SELECT * FROM users WHERE name = 'Alice'; -- ❌ 可能导致回表
```
改成：
```sql
SELECT name, email FROM users WHERE name = 'Alice'; -- ✅ 尽量使用覆盖索引
```

---

### **4. 回表查询 vs. 覆盖索引**
| 查询类型                                             | 是否回表   | 说明                                      |
| ---------------------------------------------------- | ---------- | ----------------------------------------- |
| `SELECT email FROM users WHERE name = 'Alice'`       | ✅ 需要回表 | `email` 不在索引中                        |
| `SELECT name FROM users WHERE name = 'Alice'`        | ❌ 不回表   | **覆盖索引**                              |
| `SELECT name, email FROM users WHERE name = 'Alice'` | ❌ 不回表   | **覆盖索引**（`idx_name_email` 联合索引） |

---

### **总结**
- **回表查询**：查询字段**不在索引中**，需要回到主表获取完整数据，影响查询性能。
- **覆盖索引**：查询字段**全部在索引中**，避免回表，提高查询效率。
- **优化建议**：
  - **创建合理的联合索引**，使查询字段尽可能全部在索引中。
  - **避免 `SELECT *`**，只查询必要的字段，提高覆盖索引的使用率。

✅ **合理使用覆盖索引，可以大幅减少回表，提高查询效率！** 🚀





## 什么是覆盖索引？

<img src="Java_MySQL/image-20250325191513693.png" alt="image-20250325191513693" style="zoom:50%;" />





## 如果一个列即是单列索引，又是联合索引，单独查它的话先走哪个？

<img src="Java_MySQL/image-20250325191547536.png" alt="image-20250325191547536" style="zoom:50%;" />

## 索引已经建好了，那我再插入一条数据，索引会有哪些变化？

<img src="Java_MySQL/image-20250325191606504.png" alt="image-20250325191606504" style="zoom:50%;" />

当 MySQL 表中已经建立了索引，并且插入一条新数据时，索引会发生相应的变化。这里我们主要讨论 **B+ 树索引**（适用于 InnoDB 存储引擎），看看索引在插入数据时如何调整。  

---

### **1. MySQL 索引插入数据时的变化**
索引的变化取决于索引类型，我们分别讨论 **主键索引（聚簇索引）** 和 **二级索引（非聚簇索引）**。

#### **（1）主键索引（聚簇索引）**
主键索引存储在 **B+ 树的叶子节点**，新数据插入时：
- **按照主键的顺序** 插入数据（如果是 `AUTO_INCREMENT`，新数据通常追加到叶子节点末尾）。
- **如果叶子节点有空间**，直接插入。
- **如果叶子节点已满**，触发 **节点分裂**：
  1. 叶子节点分裂成两个节点，并把一部分数据移动到新节点中。
  2. 新节点的最小值会提升到上层 **非叶子节点** 作为新索引。
  3. 如果上层非叶子节点也满了，递归分裂，可能导致 **B+ 树高度增加**。

**示例**
```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT
);
```
```sql
INSERT INTO users (name, age) VALUES ('Alice', 25);
```
如果 `id` 是 `AUTO_INCREMENT`，新数据会追加到 B+ 树的最后一个叶子节点：
```
B+ 树插入前：
    ┌───────┐
    │   5   │
    ├───────┤
    │ 1 | 3 │  →  叶子节点 (id=1, id=3)
    │ 5 | 8 │  →  叶子节点 (id=5, id=8)

插入新数据 id=10 后：
    ┌───────┐
    │   5   │
    ├───────┤
    │ 1 | 3 │  
    │ 5 | 8 | 10 │
```
如果 `id=8` 的叶子节点已满，则 `id=10` 需要新建一个叶子节点，并进行索引分裂。

---

#### **（2）二级索引（非聚簇索引）**
二级索引（普通索引）存储的是：
- **索引列的值**（如 `name`）
- **主键 ID**（用于回表查询）

新数据插入时：
- 在 **二级索引的 B+ 树** 里按照索引字段的值排序插入。
- **如果索引页已满，则发生索引分裂**，类似于主键索引。
- **回表查询仍然需要通过主键 ID 获取完整数据**。

**示例**
```sql
CREATE INDEX idx_name ON users(name);
```
```sql
INSERT INTO users (name, age) VALUES ('Bob', 30);
```
B+ 树的索引页变化：
```
B+ 树插入前：
    ┌───────┐
    │  Alice  │
    ├───────┤
    │ (Alice, id=3) │  
    │ (Charlie, id=5) │

插入 "Bob" 后：
    ┌───────────┐
    │  Alice    │
    ├───────────┤
    │ (Alice, id=3) │  
    │ (Bob, id=4)   │
    │ (Charlie, id=5) │
```
Bob 需要插入到索引树的 **合适位置**，如果空间不足，则索引分裂。

---

### **2. 索引插入的影响**
#### **（1）插入速度**
- **主键索引（自增 ID）插入较快**，因为数据按顺序追加，不会频繁触发索引分裂。
- **随机插入（如 UUID 作为主键）可能导致大量索引分裂**，降低插入性能。

#### **（2）索引分裂**
- **索引节点满时会分裂，导致 B+ 树变高**，影响查询性能。
- **尽量选择合适的索引顺序**，减少索引分裂。

#### **（3）碎片化**
- **频繁插入和删除可能导致索引页碎片化**，影响查询效率。
- **定期优化表 (`OPTIMIZE TABLE`) 可能有帮助**。

---

### **3. 如何优化索引插入性能？**
- **尽量使用 `AUTO_INCREMENT` 作为主键**，避免随机插入导致索引分裂。
- **避免过多的二级索引**，每次插入数据时，所有二级索引都需要更新，影响插入性能。
- **使用 `INSERT IGNORE` 或 `REPLACE INTO` 避免重复插入带来的额外开销**。
- **如果插入大量数据，考虑先删除索引，插入后再重建索引**：
  ```sql
  ALTER TABLE users DROP INDEX idx_name;
  INSERT INTO users (name, age) VALUES (...);
  ALTER TABLE users ADD INDEX idx_name (name);
  ```

---

### **总结**
- **B+ 树索引的叶子节点存储数据，插入时按顺序更新**。
- **自增主键插入性能好，UUID 可能导致索引分裂**。
- **索引分裂会导致 B+ 树变高，影响查询效率**。
- **优化索引插入性能的方法**：
  - 使用 `AUTO_INCREMENT` 作为主键。
  - 避免过多的二级索引。
  - 批量插入时，先删除索引再重建。

✅ **合理设计索引，减少索引分裂，提高 MySQL 性能！** 🚀



## 索引的缺点

<img src="Java_MySQL/image-20250325191825838.png" alt="image-20250325191825838" style="zoom:50%;" />





## 怎么决定建立哪些索引?

<img src="Java_MySQL/image-20250325194857079.png" alt="image-20250325194857079" style="zoom:50%;" />



## 索引优化详细讲讲

---

### **3. MySQL 索引类型**

| 索引类型                          | 说明                                      | 适用场景                      |
| --------------------------------- | ----------------------------------------- | ----------------------------- |
| **主键索引（Primary Key）**       | 唯一标识行，自动创建 B+ 树索引            | 用于标识唯一行                |
| **唯一索引（Unique Index）**      | 保证列值唯一，允许 NULL                   | 适用于用户 ID、邮箱等唯一字段 |
| **普通索引（Index）**             | 用于加速查询，无唯一性要求                | 适用于经常查询的字段          |
| **前缀索引（Prefix Index）**      | 只索引字符串的前 N 个字符                 | 适用于长字符串字段            |
| **全文索引（Fulltext Index）**    | 针对文本内容的全文搜索                    | 适用于 `TEXT` 和 `VARCHAR`    |
| **组合索引（Composite Index）**   | 多列组合索引                              | 适用于多条件查询              |
| **覆盖索引（Covering Index）**    | 查询的数据只在索引中                      | 避免回表查询，提升性能        |
| **聚簇索引（Clustered Index）**   | InnoDB 的主键索引，数据存储在索引叶子节点 | 提高主键查询效率              |
| **非聚簇索引（Secondary Index）** | InnoDB 的普通索引，存储索引指向主键       | 降低查询性能但节省存储        |

---

### **4. 索引优化策略**

#### **（1）覆盖索引**

**覆盖索引（Covering Index）** 是指查询的所有字段都在索引中，避免回表查询。例如：
```sql
-- 创建索引
CREATE INDEX idx_user_name ON users(name);

-- 查询时使用覆盖索引
SELECT name FROM users WHERE name = 'Alice';
```
- **不需要访问数据表，只需查索引**
- **避免回表查询，提高性能**

---

#### **（2）最左前缀原则**

**多列索引（组合索引）** 在查询时遵循 **最左前缀匹配** 原则：
```sql
CREATE INDEX idx_user ON users(name, age, city);
```
- **使用 `name` 查询：✅ 可用索引**
- **使用 `name, age` 查询：✅ 可用索引**
- **使用 `age, city` 查询：❌ 索引失效**

**示例：**
```sql
SELECT * FROM users WHERE name = 'Alice';  -- ✅ 使用索引
SELECT * FROM users WHERE name = 'Alice' AND age = 25; -- ✅ 使用索引
SELECT * FROM users WHERE age = 25 AND city = 'Beijing'; -- ❌ 索引失效
```

---

#### **（3）避免索引失效**

**常见索引失效的情况：**
1. **使用 `OR` 连接多个字段**
   ```sql
   SELECT * FROM users WHERE name = 'Alice' OR age = 25;
   ```
   - 解决方案：拆分查询或使用 **联合索引**
   
2. **使用 `LIKE '%xxx'`**
   ```sql
   SELECT * FROM users WHERE name LIKE '%Alice%';
   ```
   - 解决方案：使用 **全文索引（Fulltext）**
   
3. **对索引列进行函数计算**
   ```sql
   SELECT * FROM users WHERE LEFT(name, 3) = 'Ali';
   ```
   - 解决方案：改为 `name LIKE 'Ali%'`
   
4. **数据类型不匹配**
   ```sql
   SELECT * FROM users WHERE id = '100';
   ```
   - `id` 是 `INT`，查询时字符串 `'100'`，导致索引失效。
   - 解决方案：确保查询类型匹配。

5. **隐式类型转换**
   ```sql
   SELECT * FROM users WHERE phone = 13800138000; -- phone 是 VARCHAR 类型
   ```
   - 解决方案：改为 `phone = '13800138000'`

---

#### **（4）合理使用索引**

- **不要给小表加索引（全表扫描更快）**
- **避免在频繁更新的字段上建索引**
- **适当删除冗余索引**
- **只在高查询频率的字段上建立索引**
- **不要创建过长的索引（前缀索引优化）**

---

### **5. 索引优化案例**

#### **案例 1：优化 ORDER BY**

```sql
-- 索引失效（需要额外排序）
SELECT * FROM users ORDER BY age;
```
优化方案：
```sql
CREATE INDEX idx_user_age ON users(age);
```
---

#### **案例 2：优化分页查询**

```sql
-- 低效查询（OFFSET 会导致查询慢）
SELECT * FROM users ORDER BY id LIMIT 10000, 10;
```
优化方案：
```sql
SELECT * FROM users WHERE id > (SELECT id FROM users ORDER BY id LIMIT 10000, 1) LIMIT 10;
```
---

### **6. 总结**

- **索引是数据库优化的关键**，但不合理使用可能会降低性能。
- **B+ 树索引是 MySQL 的主流索引**，适用于范围查询。
- **使用覆盖索引、最左前缀、合理创建索引可以提升查询性能**。
- **避免索引失效，如 `LIKE '%xx%'`、函数计算等**。
- **在大表中使用索引优化 `ORDER BY` 和 `LIMIT`，提高查询效率**。

索引优化是 MySQL 调优的核心，希望这些技巧对你有帮助！🚀



## 前缀索引

### **前缀索引（Prefix Index）详解**  

#### **1. 什么是前缀索引？**  
前缀索引（Prefix Index）是指 **对字符串类型的字段，只索引其前 N 个字符**，而不是整个字段内容，从而减少索引的存储空间，提高查询效率。  

适用于：
- **VARCHAR / TEXT 类型的字段**（整数和日期类型不适用）。
- **字段较长，但前几个字符已足够区分数据的情况**。

---

#### **2. 为什么使用前缀索引？**  
如果直接对长字符串字段创建索引，会有两个问题：
1. **索引占用空间大**：例如 `VARCHAR(255)`，如果索引整个字段，占用大量存储。
2. **索引查询效率低**：B+ 树索引的存储和检索成本增加。

**解决方案**：使用 **前 N 个字符** 建立索引，既能加速查询，又能节省空间。

---

#### **3. 如何创建前缀索引？**  
语法：
```sql
CREATE INDEX idx_prefix ON table_name(column_name(N));
```
其中 `N` 代表前 N 个字符。

**示例**：
假设有一个 `users` 表：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    email VARCHAR(255)
);
```
如果直接给 `email` 建索引：
```sql
CREATE INDEX idx_email ON users(email);
```
- **问题**：如果 `email` 很长，索引会占用大量空间。  

**优化**（使用前缀索引）：  
```sql
CREATE INDEX idx_email ON users(email(10));
```
- 只索引 **email 的前 10 个字符**，大幅减少索引存储需求。
- 适用于前 10 个字符可以有效区分大部分数据的情况。

---

#### **4. 前缀长度怎么选？**
如果前缀太短，可能会导致索引 **区分度不够**，查询效率降低。  
通常可以使用 `SELECT COUNT(DISTINCT LEFT(column, N)) / COUNT(*)` 来计算**前缀的选择性**：
```sql
SELECT COUNT(DISTINCT LEFT(email, 10)) / COUNT(*) AS selectivity FROM users;
```
- **接近 1（如 0.9 以上）**：前缀索引效果较好。
- **太低（如 0.3 以下）**：说明前缀不能很好地区分数据，建议加大 `N`。

---

#### **5. 前缀索引的优缺点**
✅ **优点：**
- 减少索引存储占用（适用于大文本字段）。
- 提高查询速度，减少 B+ 树的存储压力。

❌ **缺点：**
- **不能使用覆盖索引**，因为索引中只有前 N 个字符，查询时可能仍需回表查询完整数据。
- **可能影响索引区分度**，如果前 N 个字符重复率高，索引效果下降。

---

#### **6. 适用场景**
- **邮箱、URL、UUID、长字符串字段**（如 `email`, `url`, `uuid`, `address`）。
- **文本字段（TEXT, VARCHAR）**，但**不能用于数值或日期字段**。

---

#### **7. 总结**
- **前缀索引适用于长字符串字段**，可以减少索引存储，提高查询效率。
- **选择合适的前缀长度（N）**，确保索引的区分度足够高（>0.9）。
- **适用于不需要覆盖索引的情况**，但会影响索引的完整性。

如果你要优化一个长字符串字段的索引，前缀索引可能是个不错的选择！🚀



# 事务

## 事务的特性

ACID：

<img src="Java_MySQL/image-20250306165404675.png" alt="image-20250306165404675" style="zoom:50%;" />

redo ：重做，先把事务的操作保存起来，崩溃了也能重做：持久性 D

undo：事务开始时保存当前状态，崩溃了还能回退：原子性 A

MVCC 或者锁 保证隔离性 I

然后三者再包装 一致性C



## mysql的是怎么解决并发问题

https://xiaolincoding.com/interview/mysql.html#mysql的是怎么解决并发问题的

<img src="Java_MySQL/image-20250325195919485.png" alt="image-20250325195919485" style="zoom:50%;" />



## **MySQL 并发可能出现的问题及其处理方式**

<img src="Java_MySQL/image-20250306165521035.png" alt="image-20250306165521035" style="zoom:50%;" />

在 MySQL 中，并发访问数据库时，可能会出现 **脏读（Dirty Read）、不可重复读（Non-Repeatable Read）、幻读（Phantom Read）** 等问题。  
MySQL 通过 **事务（Transaction）、锁（Lock）、MVCC（多版本并发控制）** 等机制来解决这些问题。

---

### **1. MySQL 并发问题**

#### **1.1 脏读（Dirty Read）**
**定义**：事务 A 读取了事务 B **未提交的数据**，如果 B 之后回滚了，A 读到的数据就成了**脏数据**。  
**示例**：
```sql
-- 事务 A
START TRANSACTION;
SELECT balance FROM accounts WHERE id = 1; -- 读取余额 100
-- 事务 B
START TRANSACTION;
UPDATE accounts SET balance = 50 WHERE id = 1; -- 修改余额 100 → 50
-- 事务 A 读取了 50（但事务 B 还没提交）
SELECT balance FROM accounts WHERE id = 1;  -- 读取到 50（脏读）
-- 事务 B 回滚
ROLLBACK;
-- 事务 A 再次读取
SELECT balance FROM accounts WHERE id = 1;  -- 现在又变回 100
```


---

#### **1.2 不可重复读（Non-Repeatable Read）**
**定义**：事务 A 在事务 B 提交数据前后，**两次读取同一条数据，发现数据发生了变化**。  
**示例**：
```sql
-- 事务 A
START TRANSACTION;
SELECT balance FROM accounts WHERE id = 1;  -- 读取到 100
-- 事务 B
START TRANSACTION;
UPDATE accounts SET balance = 50 WHERE id = 1;
COMMIT;
-- 事务 A 再次读取
SELECT balance FROM accounts WHERE id = 1;  -- 读取到 50（数据变了）
```


---

#### **1.3 幻读（Phantom Read）**
**定义**：事务 A 在事务 B 提交新数据前后，**两次查询的结果集不一致**（多了一些行）。  

**示例**：

```sql
-- 事务 A
START TRANSACTION;
SELECT COUNT(*) FROM orders WHERE amount > 100;  -- 读取到 10 条数据
-- 事务 B
START TRANSACTION;
INSERT INTO orders (id, amount) VALUES (101, 150);
COMMIT;
-- 事务 A 再次查询
SELECT COUNT(*) FROM orders WHERE amount > 100;  -- 读取到 11 条数据（幻读）
```


---

### **2. MySQL 如何处理并发问题？**

#### **✨2.1 事务（Transaction）**

事务是数据库操作的最小单元，具有 **ACID**（原子性、一致性、隔离性、持久性）特性。  
MySQL 通过 **事务隔离级别** 控制并发问题：

| **隔离级别**         | **脏读** | **不可重复读** | **幻读** |
| -------------------- | -------- | -------------- | -------- |
| **READ UNCOMMITTED** | ✅ 可能   | ✅ 可能         | ✅ 可能   |
| **READ COMMITTED**   | ❌ 禁止   | ✅ 可能         | ✅ 可能   |
| **REPEATABLE READ**  | ❌ 禁止   | ❌ 禁止         | ✅ 可能   |
| **SERIALIZABLE**     | ❌ 禁止   | ❌ 禁止         | ❌ 禁止   |

<img src="Java_MySQL/image-20250306165958307.png" alt="image-20250306165958307" style="zoom:50%;" />

默认情况下，**InnoDB 存储引擎的默认隔离级别是 `REPEATABLE READ`**。

<img src="Java_MySQL/image-20250306170152649.png" alt="image-20250306170152649" style="zoom:50%;" />

---

#### **2.2 锁机制**

MySQL 通过 **表锁、行锁、意向锁** 控制并发访问：

- **表锁（Table Lock）**：
  - **适用于 MyISAM**，整个表加锁，写入时锁定整个表，适合**读多写少的场景**。
- **行锁（Row Lock）**：
  - **适用于 InnoDB**，基于索引加锁，只锁定操作的行，适合**高并发场景**。
- **意向锁（Intention Lock）**：
  - 事务加行锁时，会先加意向锁，以避免冲突，提高并发效率。

**示例：行锁**
```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM accounts WHERE id = 1 FOR UPDATE;  -- 加行锁
-- 事务 B（此时会阻塞，等待事务 A 提交）
UPDATE accounts SET balance = 50 WHERE id = 1;
```

---

#### **2.3 MVCC（多版本并发控制）**
MVCC 通过**快照数据**让事务看到**提交前的数据**，避免加锁，提高并发性能。  
- **实现方式**：
  - 读取数据时，**读取历史版本**（**UNDO 日志**存储旧数据）。
  - **事务提交后，旧数据被清理**。

**示例：MVCC 事务快照**
```sql
-- 事务 A
START TRANSACTION;
SELECT balance FROM accounts WHERE id = 1;  -- 读取到 100（事务快照）
-- 事务 B（并发修改）
UPDATE accounts SET balance = 50 WHERE id = 1;
COMMIT;
-- 事务 A 再次查询
SELECT balance FROM accounts WHERE id = 1;  -- 仍然看到 100（快照数据）
```
**MVCC 适用于 `READ COMMITTED` 和 `REPEATABLE READ`，但不适用于 `SERIALIZABLE`**。

---

### **3. 总结**
| **并发问题**   | **原因**                     | **解决方案**      |
| -------------- | ---------------------------- | ----------------- |
| **脏读**       | 读取了未提交数据             | `READ COMMITTED`  |
| **不可重复读** | 同一事务内多次读取结果不一致 | `REPEATABLE READ` |
| **幻读**       | 查询的数据行数发生变化       | `SERIALIZABLE`    |

**MySQL 通过事务、锁机制、MVCC 处理并发问题**：
- **事务（Transaction）** 通过 **ACID** 保障数据一致性。
- **锁机制（Locking）** 通过行锁、表锁、意向锁防止数据冲突。
- **MVCC** 通过 **多版本快照** 提高读性能，减少加锁。

如果你的 MySQL 需要优化并发性能，可以结合 **索引优化、事务控制、锁管理** 进行调整。😃



## 事务的隔离级别有哪些？

<img src="Java_MySQL/image-20250325200126582.png" alt="image-20250325200126582" style="zoom:50%;" />

### **MySQL 事务的隔离级别**  

在 MySQL 中，事务（Transaction）可以确保数据的 **ACID**（原子性、一致性、隔离性、持久性）特性。**隔离性（Isolation）**决定了不同事务之间如何相互影响，MySQL 提供了 4 种隔离级别。

---

### **1. 事务的四种隔离级别**

MySQL（InnoDB 引擎）支持以下 **4 种事务隔离级别**，从低到高依次是：

1. **读未提交（Read Uncommitted）**
2. **读已提交（Read Committed）**
3. **可重复读（Repeatable Read）**（**MySQL 默认**）
4. **可串行化（Serializable）**

| 隔离级别            | 脏读       | 不可重复读 | 幻读       |
| ------------------- | ---------- | ---------- | ---------- |
| **读未提交**        | ✅ 可能发生 | ✅ 可能发生 | ✅ 可能发生 |
| **读已提交**        | ❌ 避免     | ✅ 可能发生 | ✅ 可能发生 |
| **可重复读** (默认) | ❌ 避免     | ❌ 避免     | ✅ 可能发生 |
| **可串行化**        | ❌ 避免     | ❌ 避免     | ❌ 避免     |

---

### **2. 事务隔离级别详解**

#### **1️⃣ 读未提交（Read Uncommitted）**

- **特性**：一个事务可以读取到 **其他事务未提交的数据**。

- **问题**：

  - 可能会发生 **脏读（Dirty Read）**：读取到了未提交的数据，如果事务回滚，数据就会不一致。

  事务 B 可能读取到事务 A 还未提交的 `balance` 值。

---

#### **2️⃣ 读已提交（Read Committed）**

- **特性**：只能读取到 **已提交的数据**，不会读取未提交的数据。

- **问题**：

  - 可能发生 **不可重复读（Non-Repeatable Read）**：同一个事务中，前后两次查询的数据可能不同。

  在事务 B 内部，两次 `SELECT` 得到不同的结果。

---

#### **3️⃣ 可重复读（Repeatable Read，MySQL 默认）**

- **特性**：
  - **同一个事务内的多次查询，数据保持一致**（即使其他事务已提交更新）。
  - 解决了 **不可重复读** 问题。
  - 可能发生 **幻读**，但 **InnoDB 通过 MVCC 解决了这个问题**。
- **问题**：
  - **幻读（Phantom Read）**：如果事务 A 读取了一批数据，而事务 B 插入了新数据，事务 A 再次查询时，会发现“幻影数据”。

---

#### **4️⃣ 可串行化（Serializable）**

- **特性**：

  - **最高级别的隔离**，事务是串行执行的，相当于 **对每个查询加锁**。
  - 解决了 **脏读、不可重复读、幻读**。
  - **性能最差**，容易导致大量事务等待。

  ```sql
  SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
  ```

  每次读取数据时，都会加上锁，保证其他事务无法修改。

---

### **3. 如何查看 & 修改 MySQL 的事务隔离级别**

#### **1️⃣ 查看当前隔离级别**

```sql
SELECT @@tx_isolation;  -- MySQL 5.7 及以下
SELECT @@transaction_isolation; -- MySQL 8.0 及以上
```

默认返回 `REPEATABLE-READ`。

#### **2️⃣ 修改全局隔离级别**

```sql
SET GLOBAL TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

⚠ **需要重启 MySQL 才生效**。

#### **3️⃣ 修改当前会话隔离级别**

```sql
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

**仅对当前连接生效**，断开连接后恢复默认。

---

### **4. 事务隔离级别的选择**

| 业务场景                                     | 推荐隔离级别       |
| -------------------------------------------- | ------------------ |
| 允许读未提交数据，追求最高性能               | `READ UNCOMMITTED` |
| 解决脏读，提高查询性能（如 Oracle 默认）     | `READ COMMITTED`   |
| **默认值，解决不可重复读，适用于大多数场景** | `REPEATABLE READ`  |
| 最高安全性，但性能差（如金融系统）           | `SERIALIZABLE`     |

---

### **5. 总结**

- **MySQL 默认隔离级别是 `REPEATABLE READ`**
- **`READ COMMITTED` 在 Oracle 是默认的，适用于高并发环境**。
- **`SERIALIZABLE` 太慢，适用于银行等极端安全要求的场景**。
- **事务隔离级别影响并发和一致性，需要根据业务需求选择合适的级别！** 🚀



















## **为什么 可重复读 可能出现幻读问题？**

在 MySQL 中，**`REPEATABLE READ`** 隔离级别能够确保在同一个事务内对同一数据的读取结果一致性，防止了 **不可重复读**（即同一事务内多次读取同一行数据结果不同）的情况。然而，**幻读问题** 依然可能存在。

#### **幻读问题的出现**

幻读是指在同一事务中，执行两次相同的 `SELECT` 查询时，返回的结果集不同（即查询的行数发生了变化）。这种现象通常出现在 **插入新记录** 或 **删除记录** 的情况下。

在 `REPEATABLE READ` 隔离级别下，虽然事务 A 内对数据行的读取是稳定的（即读取到相同的数据），但当查询的条件涉及到 **范围查询** 时，如果其他事务（事务 B）插入或删除符合查询条件的记录，事务 A 在两次查询时会看到不同的结果集，从而产生幻读。

#### **示例：幻读问题**

假设我们有一个 `orders` 表，存储订单信息，包括 `amount` 字段。事务 A 和事务 B 如下所示：
```sql
-- 事务 A
START TRANSACTION;
SELECT COUNT(*) FROM orders WHERE amount > 100;  -- 查询符合条件的订单数（假设为 5）

-- 事务 B（在事务 A 执行期间插入新的符合条件的记录）
START TRANSACTION;
INSERT INTO orders (id, amount) VALUES (101, 150);  -- 插入一条新记录
COMMIT;

-- 事务 A 再次查询
SELECT COUNT(*) FROM orders WHERE amount > 100;  -- 现在返回 6（幻读）
```
在上面的例子中，**事务 A 在开始时读取到 5 条符合条件的记录**，但在事务 B 提交后，**事务 A 再次读取时发现多了一条符合条件的记录**（由于事务 B 插入了新数据），这就产生了幻读。

尽管 `REPEATABLE READ` 隔离级别能保证事务 A 内部的读取结果不会受到其他事务修改数据的影响（即避免了不可重复读），但 **`REPEATABLE READ` 并不能避免其他事务插入新的符合条件的数据**，从而导致幻读问题。

---







## **如何避免幻读问题？**

为了**避免幻读问题**，可以采用 **`SERIALIZABLE` 隔离级别** 或使用 **`SELECT ... FOR UPDATE`** 等锁机制。

#### **1. 使用 `SERIALIZABLE` 隔离级别**

**`SERIALIZABLE`** 是最高的事务隔离级别，除了保证 **不可重复读** 和 **脏读**，它还会通过对**读取的数据加锁**来防止其他事务插入或删除符合查询条件的记录，从而避免幻读问题。

在 `SERIALIZABLE` 隔离级别下，MySQL 会对所有读取的数据行加 **共享锁**，并且**在事务提交之前，其他事务不能修改或插入这些数据行**，即使插入符合查询条件的新记录也会被阻塞。

```sql
-- 设置事务隔离级别为 SERIALIZABLE
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- 事务 A
START TRANSACTION;
SELECT COUNT(*) FROM orders WHERE amount > 100;  -- 读取符合条件的记录
-- 事务 B（不能插入符合条件的记录，直到事务 A 提交）
START TRANSACTION;
INSERT INTO orders (id, amount) VALUES (101, 150);  -- 会被阻塞，直到事务 A 提交
COMMIT;
-- 事务 A 提交后
COMMIT;
```

在 `SERIALIZABLE` 隔离级别下，事务 A 会**锁定**查询条件中的数据，事务 B 需要等待事务 A 提交才能继续插入数据，从而有效避免了幻读问题。

#### **2. 使用行级锁（`SELECT ... FOR UPDATE`）**
另一种避免幻读问题的方式是在 **`SELECT` 查询中加上 `FOR UPDATE` 锁**，这会锁定查询到的所有行，防止其他事务对这些行进行插入或修改。

```sql
-- 事务 A
START TRANSACTION;
SELECT COUNT(*) FROM orders WHERE amount > 100 FOR UPDATE;  -- 对查询的记录加锁

-- 事务 B（不能插入符合条件的记录，直到事务 A 提交）
START TRANSACTION;
INSERT INTO orders (id, amount) VALUES (101, 150);  -- 插入记录时会被阻塞，直到事务 A 提交
COMMIT;

-- 事务 A 提交
COMMIT;
```
`FOR UPDATE` 使得**查询结果中的数据行会被锁定**，并且**直到事务提交之前，其他事务无法插入或修改符合条件的记录**，从而避免幻读的发生。

#### **3. 使用 `Gap Lock`（间隙锁）**
在 **`InnoDB` 存储引擎**中，如果希望避免插入新数据造成幻读，可以使用 **间隙锁（Gap Lock）** 来锁定查询的范围。间隙锁会锁定**指定范围内的间隙**，防止其他事务在该范围内插入数据。

```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE amount > 100 FOR UPDATE;  -- 锁定查询的范围

-- 事务 B（插入符合条件的数据时会被阻塞）
START TRANSACTION;
INSERT INTO orders (id, amount) VALUES (101, 150);  -- 插入时会被阻塞，直到事务 A 提交
COMMIT;

-- 事务 A 提交
COMMIT;
```

**间隙锁**能够有效阻止其他事务在查询条件范围内插入新记录，从而避免幻读问题。

---

### **总结**
1. **`REPEATABLE READ`** 隔离级别无法完全解决幻读问题，因为它只确保事务内的读取一致性，对于**插入新数据的事务**无法做出有效的限制。
2. **`SERIALIZABLE` 隔离级别**通过对数据加锁，防止其他事务插入符合查询条件的新记录，从而避免幻读问题，但会带来性能开销。
3. 使用 **`SELECT ... FOR UPDATE`** 或 **`Gap Lock`** 可以对查询数据加锁，从而避免幻读。

因此，在高并发环境中，选择合适的事务隔离级别及锁机制来平衡 **数据一致性** 和 **性能** 是非常重要的。







## Mysql 设置了可重读隔离级后，怎么保证不发生幻读？

### **MySQL 在 `REPEATABLE READ`（可重复读）隔离级别下如何防止幻读？**

在 MySQL 的 `REPEATABLE READ`（可重复读）隔离级别下，MySQL **通过 MVCC（多版本并发控制）解决了** **普通 `SELECT` 查询的幻读问题**，但对于 `SELECT ... FOR UPDATE` 这类加锁查询，可能仍然会发生幻读，MySQL 通过 **间隙锁（Gap Lock）+ 行锁（Record Lock）= Next-Key Lock 机制** 来防止幻读。  

---

### **1. 幻读的表现**

**幻读（Phantom Read）** 指的是 **同一个事务内，两次查询相同的范围，结果的行数却不同**，原因是 **其他事务在当前事务执行过程中插入或删除了符合查询条件的行**。

**示例：**
```sql
-- 事务 A（查询 user_id = 1 的订单）
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1;
```
**查询结果（初始）**：

| id   | user_id | amount |
| ---- | ------- | ------ |
| 1    | 1       | 100.00 |
| 2    | 1       | 200.00 |

**此时，事务 B 插入了新订单**
```sql
-- 事务 B
START TRANSACTION;
INSERT INTO orders (user_id, amount) VALUES (1, 150.00);
COMMIT;
```
**事务 A 再次查询**
```sql
SELECT * FROM orders WHERE user_id = 1;
```
**结果（事务 A 内查询两次，结果不一致）：**
| id   | user_id | amount |
| ---- | ------- | ------ |
| 1    | 1       | 100.00 |
| 2    | 1       | 200.00 |
| 3    | 1       | 150.00 |

---

### **2. MySQL 如何防止幻读？**

#### **方法 1：MVCC 解决普通 `SELECT` 查询的幻读**

- **`REPEATABLE READ` 级别下，普通 `SELECT` 语句使用的是 MVCC（多版本并发控制）**，所以 **即使其他事务插入了数据，当前事务也不会看到这些变化**。  
- 这意味着 **`SELECT` 语句不会产生幻读**，因为它始终读取的是 **事务开始时的一致性快照**。

💡 **示例（普通 `SELECT` 查询不会幻读）**
```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1;
-- 此时，即使事务 B 插入新数据，事务 A 仍然查询不到
```
**即使事务 B 插入了新订单，事务 A 仍然读取的是事务开始时的快照，不会发生幻读。**

---

#### **方法 2：间隙锁（Gap Lock）+ 行锁（Record Lock）= Next-Key Lock**

**当 `SELECT ... FOR UPDATE` 或 `UPDATE` 时，InnoDB 会采用 `Next-Key Lock` 机制，防止插入新数据，避免幻读。**

##### **Next-Key Lock 机制**

- **行锁（Record Lock）**：锁住已经存在的记录，防止其他事务修改。
- **间隙锁（Gap Lock）**：锁住一个范围（包括记录间隙），防止其他事务插入新数据。

💡 **示例（使用 `SELECT ... FOR UPDATE` 解决幻读）**
```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1 FOR UPDATE;
-- 事务 A 现在对 `user_id = 1` 的范围加锁
```
如果 **事务 B 试图插入新数据**：
```sql
-- 事务 B
START TRANSACTION;
INSERT INTO orders (user_id, amount) VALUES (1, 150.00);
-- ⚠️ 这里会 **阻塞**，直到事务 A 提交
```
**原因：**

- 事务 A 使用了 `SELECT ... FOR UPDATE`，触发 `Next-Key Lock`。
- `Next-Key Lock` 锁住了 `user_id = 1` 相关的范围，使事务 B **无法插入新数据，防止幻读**。

---

### **3. 总结**

| 方式                               | 是否防止幻读？                                            | 适用范围                                                     |
| ---------------------------------- | --------------------------------------------------------- | ------------------------------------------------------------ |
| **MVCC**                           | ✅ **防止普通 `SELECT` 查询的幻读**                        | 适用于 **普通 `SELECT` 语句**                                |
| **Next-Key Lock（间隙锁 + 行锁）** | ✅ **防止 `SELECT ... FOR UPDATE` 和 `UPDATE` 语句的幻读** | 适用于 **需要加锁的查询**（`SELECT ... FOR UPDATE`、`UPDATE`） |

### **最终结论**

- **MySQL 的 `REPEATABLE READ` 级别下，普通 `SELECT` 查询不会发生幻读（因为使用 MVCC）。**
- **如果是 `SELECT ... FOR UPDATE`，可能会发生幻读，但 InnoDB 通过 `Next-Key Lock`（行锁 + 间隙锁）来防止幻读。**
- **如果要完全避免幻读，可以使用 `SERIALIZABLE` 级别，但会降低并发性能。** 🚀





## **MVCC（多版本并发控制）实现原理**

[https://xiaolincoding.com/interview/mysql.html#介绍mvcc实现原理](https://xiaolincoding.com/interview/mysql.html#介绍mvcc实现原理)

<img src="Java_MySQL/image-20250325203012638.png" alt="image-20250325203012638" style="zoom:50%;" />

<img src="Java_MySQL/image-20250325203025371.png" alt="image-20250325203025371" style="zoom:50%;" />

<img src="Java_MySQL/image-20250325203036124.png" alt="image-20250325203036124" style="zoom:50%;" />

**MVCC**（Multi-Version Concurrency Control）是一种通过在数据库中存储多个版本的数据来实现并发控制的技术。它使得不同事务可以并行操作同一数据，而不会相互阻塞，从而提高数据库的并发性和性能。MySQL 的 **InnoDB 存储引擎**广泛采用 MVCC 来处理并发问题，尤其是在 **`REPEATABLE READ`** 和 **`READ COMMITTED`** 隔离级别下。

MVCC 的核心思想是 **每个事务都看到自己开始时的数据快照**，即使其他事务对数据进行了修改，事务仍然可以读取到自己的“历史版本”，从而避免了 **脏读** 和 **不可重复读** 问题。

---

### **MVCC 的实现机制**

#### **1. 数据版本管理**
MVCC 通过给每一行数据添加多个版本来实现。每个版本包含以下信息：

- **数据版本**：记录数据的多个版本，通常包括当前版本及其历史版本。
- **事务 ID**：标记该版本是由哪个事务创建的。
- **创建时间戳**：记录该版本的数据是在哪个时间点由事务创建的。
- **删除标记**：如果该行数据被删除，这个标记会告诉系统当前版本是删除的。

在 InnoDB 中，每条数据的版本信息通常通过两个隐藏的列来存储：

- **`DB_TRX_ID`**：存储数据版本的事务 ID（即创建该版本的事务）。
- **`DB_ROLL_PTR`**：指向事务回滚链的指针（用于存储前一个版本的指针）。

---

#### **2. 数据读取和事务快照**
当一个事务开始时，它会创建一个 **快照**，这个快照记录了事务开始时数据库的所有数据的状态（即该事务可以看到的数据版本）。

- **读取数据**：当事务执行 `SELECT` 操作时，它并不是直接读取数据库中的最新版本，而是读取与事务快照一致的数据版本。这确保了事务在执行过程中看到的数据是一致的，避免了 **不可重复读** 的问题。
- **事务隔离性**：即使其他事务修改了数据库中的数据，当前事务仍然可以继续使用它的快照数据，不会受到其他事务的影响。

---

#### **3. 插入、更新和删除操作**
- **插入操作**：当事务插入数据时，它会在数据库中创建一条新的数据记录，并记录当前事务的事务 ID。每个数据版本都带有事务 ID，标明它是由哪个事务插入的。
  
- **更新操作**：当一个事务更新数据时，实际上并没有修改原有数据，而是创建了一条新的数据版本。新的数据版本会带有当前事务的事务 ID，而旧的数据版本则标记为已经过时或被删除。原始数据行会保留多个版本，以便事务能够访问自己可以看到的版本。

- **删除操作**：当事务删除数据时，它也不会立刻删除数据，而是标记该数据行为已删除状态，原始数据版本仍然存在。实际删除的过程是通过回滚（**ROLLBACK**）来完成的，删除操作并不会影响其他事务访问旧版本数据。

---

#### **4. 清理过期数据（垃圾回收）**
随着时间的推移，数据库中会产生大量的过期数据版本（即已经提交的事务无法再访问的版本）。这些过期的数据版本需要通过 **回滚日志** 和 **清理操作** 定期清理，以避免数据库的存储空间被无用的历史数据版本占据。

- **回滚链**：每个数据版本会记录指向前一个版本的指针。通过回滚链，系统可以删除过期的版本，释放存储空间。
  
- **死锁和事务回滚**：当一个事务提交时，它的版本会被标记为可见，而不再需要保留历史版本。已提交事务的回滚链会被清理，回滚的数据会释放。

---

### **MVCC 的优点**

1. **提高并发性**：通过多版本控制，MVCC 可以允许多个事务并发地读取和写入数据，而不会相互干扰，极大提高了数据库的并发性能。
  
2. **避免加锁**：与传统的加锁机制相比，MVCC 避免了很多情况下的行级锁竞争，减少了死锁的发生。

3. **提高数据一致性**：每个事务读取的是事务开始时的一致快照数据，确保了事务内的数据一致性。

---

### **MVCC 的缺点**

1. **空间开销**：每个数据都有多个版本，这意味着数据库需要存储多个副本的同一数据，导致了存储空间的开销。

2. **回滚管理**：为了处理事务回滚和数据版本的清理，数据库必须管理多个版本的存储，增加了系统的复杂性。

3. **垃圾回收**：MVCC 生成的过期版本需要定期清理，否则会占用大量存储空间，影响数据库性能。

---

### **总结**
MVCC 是一种通过管理数据的多个版本来解决并发问题的技术，允许多个事务并发执行，避免了大多数并发控制问题，如脏读和不可重复读。MySQL 中的 **InnoDB 存储引擎** 采用了 MVCC 来提高事务的并发性和性能。通过对数据行的多版本管理，MVCC 保证了事务的 **一致性** 和 **隔离性**，但它也带来了存储空间的开销和复杂的回滚管理问题。



## **MVCC并不能完全解决幻读问题**

我之前的说法有些不严谨，**MVCC（多版本并发控制）并不能完全解决幻读问题**，它只能防止 **普通 `SELECT` 查询** 看到其他事务提交的新数据，但 **对于 `SELECT ... FOR UPDATE` 或 `UPDATE` 这类需要加锁的查询，仍然可能发生幻读**。所以 **真正防止幻读的是 `Next-Key Lock`（间隙锁 + 行锁）**，而不是 MVCC 本身。  

---

### **1. 重新分析 MVCC 是否能防止幻读**
**MVCC 只能解决普通 `SELECT` 查询的幻读问题，但无法防止 `UPDATE`、`DELETE`、`SELECT ... FOR UPDATE` 产生的幻读**。  
### **🔹 MVCC 如何运作**
- **MVCC 依靠“当前读”（Current Read）和“快照读”（Snapshot Read）** 来保证事务隔离性：
  - **快照读（Snapshot Read）**：  
    - **不会加锁**，而是使用事务开始时的数据快照（历史版本）。  
    - **防止普通 `SELECT` 产生幻读**，因为事务读取的始终是开始时的快照，其他事务插入的新数据不可见。  
  - **当前读（Current Read）**：  
    - **涉及锁（`SELECT ... FOR UPDATE`、`UPDATE`、`DELETE`）**，必须读取最新数据，并需要加锁。  
    - **如果不加 `Next-Key Lock`，就会产生幻读。**

---

#### **🔸 举例：MVCC 是否能防止幻读**

##### **🌟 情况 1：MVCC 防止普通 `SELECT` 查询的幻读**

```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1;  -- 读取快照数据（快照读）
```
**此时，事务 B 插入了一条新数据：**
```sql
-- 事务 B
START TRANSACTION;
INSERT INTO orders (user_id, amount) VALUES (1, 150.00);
COMMIT;
```
**事务 A 继续查询**
```sql
SELECT * FROM orders WHERE user_id = 1;
```
💡 **结果：事务 A 仍然看不到事务 B 插入的 `user_id = 1` 的数据。**  
**✅ 结论：普通 `SELECT` 查询（快照读）不会发生幻读。**

---

##### **🌟 情况 2：MVCC 无法防止 `UPDATE` 时的幻读**

```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1 FOR UPDATE;  -- 读取最新数据（当前读）
```
**此时，事务 B 插入了一条新数据：**
```sql
-- 事务 B
START TRANSACTION;
INSERT INTO orders (user_id, amount) VALUES (1, 150.00);
COMMIT;
```
**事务 A 继续查询**
```sql
SELECT * FROM orders WHERE user_id = 1 FOR UPDATE;
```
💡 **结果：事务 A 发现比之前多了一条数据（幻读发生）。**  
**❌ 结论：MVCC 不能防止 `SELECT ... FOR UPDATE` 产生幻读。**

---

### **2. InnoDB 如何防止幻读？—— `Next-Key Lock`**

MySQL InnoDB 通过 **Next-Key Lock（行锁 + 间隙锁）** 防止 `UPDATE`、`DELETE`、`SELECT ... FOR UPDATE` 产生幻读：
- **行锁（Record Lock）**：锁住已有数据，防止其他事务修改。
- **间隙锁（Gap Lock）**：锁住索引范围，防止其他事务插入新数据。

##### **🌟 情况 3：`Next-Key Lock` 防止 `UPDATE` 时的幻读**

```sql
-- 事务 A
START TRANSACTION;
SELECT * FROM orders WHERE user_id = 1 FOR UPDATE; -- 触发 Next-Key Lock
```
**事务 B 试图插入数据**
```sql
-- 事务 B
START TRANSACTION;
INSERT INTO orders (user_id, amount) VALUES (1, 150.00); -- 被阻塞 ❌
```
**事务 B 无法插入新数据，直到事务 A 提交**。  
**✅ 结论：Next-Key Lock 防止 `UPDATE`、`DELETE` 产生幻读。**

---

### **3. 结论**

| 机制              | 是否防止幻读？                             | 适用情况                                                     |
| ----------------- | ------------------------------------------ | ------------------------------------------------------------ |
| **MVCC**          | ❌ **无法防止 `UPDATE`、`DELETE` 产生幻读** | 仅适用于 **普通 `SELECT` 查询**                              |
| **Next-Key Lock** | ✅ **能防止 `UPDATE`、`DELETE` 产生幻读**   | 适用于 **加锁查询（`SELECT ... FOR UPDATE`、`UPDATE`、`DELETE`）** |

### **最终结论**

- **MVCC 不能完全防止幻读，只能保证普通 `SELECT` 读取的是快照数据，不会看到新插入的行**。
- **真正防止幻读的是 `Next-Key Lock`，它通过间隙锁 + 行锁阻止新数据插入，确保 `UPDATE`、`DELETE` 查询结果不会变动**。
- **如果要完全避免幻读，可以使用 `SERIALIZABLE` 级别，但会降低并发性能。** 🚀









# 锁

<img src="Java_MySQL/1720433609532-38aec7fc-734e-4b35-a802-4e6ba3339ffa.png" alt="img" style="zoom:70%;" />



## **MySQL 中的锁类型**

在 MySQL 中，锁是用于并发控制的机制。锁的使用帮助保证事务之间的数据一致性和隔离性。

### 一、按锁的粒度分类

### 1. 全局锁

- FLUSH TABLES WITH READ LOCK (FTWRL)
  - 锁定整个数据库实例
  - 所有表变为只读状态
  - 常用于全库备份

---

### 2. 表级锁

- **表锁(Table Lock)**
  - `LOCK TABLES ... READ/WRITE`
  - 手动锁定整张表
  - 开销小，并发度低

### 3. 行级锁

InnoDB 行锁是通过对索引数据页上的记录加锁实现的，MySQL InnoDB 支持三种行锁定方式：

- **记录锁（Record Lock）**：属于单个行记录上的锁。
- **间隙锁（Gap Lock）**：锁定一个范围，不包括记录本身。
- **临键锁（Next-Key Lock）**：Record Lock+Gap Lock，锁定一个范围，包含记录本身，主要目的是为了解决幻读问题（MySQL 事务部分提到过）。记录锁只能锁住已经存在的记录，为了避免插入新记录，需要依赖间隙锁。

在 InnoDB 默认的隔离级别 REPEATABLE-READ 下，行锁默认使用的是 Next-Key Lock。但是，如果操作的索引是唯一索引或主键，InnoDB 会对 Next-Key Lock 进行优化，将其降级为 Record Lock，即仅锁住索引本身，而不是范围。









**表级锁和行级锁对比**：

- **表级锁：** MySQL 中锁定粒度最大的一种锁（全局锁除外），是针对非索引字段加的锁，对当前操作的整张表加锁，实现简单，资源消耗也比较少，加锁快，不会出现死锁。不过，触发锁冲突的概率最高，高并发下效率极低。表级锁和存储引擎无关，MyISAM 和 InnoDB 引擎都支持表级锁。
- **行级锁：** MySQL 中锁定粒度最小的一种锁，是 **针对索引字段加的锁** ，只针对当前操作的行记录进行加锁。 行级锁能大大减少数据库操作的冲突。其加锁粒度最小，并发度高，但加锁的开销也最大，加锁慢，会出现死锁。行级锁和存储引擎有关，是在存储引擎层面实现的。



### 二、按锁的性质分类

不论是表级锁还是行级锁，都存在共享锁（Share Lock，S 锁）和排他锁（Exclusive Lock，X 锁）这两类：

**共享锁（S 锁）**：又称读锁，事务在读取记录的时候获取共享锁，允许多个事务同时获取（锁兼容）。

**排他锁（X 锁）**：又称写锁/独占锁，事务在修改记录的时候获取排他锁，不允许多个事务同时获取。如果一个记录已经被加了排他锁，那其他事务不能再对这条事务加任何类型的锁（锁不兼容）。















## 行锁再深入

好的，下面我来详细介绍一下 **MySQL 的行级锁（Row-level Lock）**，包括其中的三种重要类型：**记录锁（Record Lock）**、**间隙锁（Gap Lock）** 和 **临键锁（Next-Key Lock）**。这三种锁是 InnoDB 存储引擎中为了支持高并发和事务隔离而引入的重要机制。

------

### 🧱 行级锁的基本概念

行级锁是 MySQL 中粒度最细的锁，用于锁定数据表中的某一行（或多行）数据，能最大限度地减少锁冲突，提高并发性能。

适用于 **InnoDB** 引擎，在执行 SQL 时，如果开启了事务且使用了 **非默认隔离级别（如 REPEATABLE READ）**，InnoDB 会自动启用行级锁。

------

### 🔐 三种行级锁的类型

#### 1. ✅ 记录锁（Record Lock）

- **定义**：锁定某一条已经存在的数据记录。

- **作用范围**：仅锁住**该条记录本身**，不影响其它记录的插入或修改。

- **使用场景**：比如你执行如下语句：

  ```sql
  SELECT * FROM users WHERE id = 5 FOR UPDATE;
  ```

  此时，InnoDB 会对 id=5 的这条记录加上**排他锁（X锁）**。

- **特点**：

  - 只锁住当前存在的记录。
  - 不阻止范围内的新插入。

------

#### 2. 🚫 间隙锁（Gap Lock）

- **定义**：锁住两个记录之间的**“间隙”**，阻止其它事务**在这个间隙之间插入新记录**。

- **作用范围**：并不锁住已有的记录，只锁住两个已有记录之间的空隙。

- **使用场景**：

  假设表中有值 `10, 20, 30`，你执行：

  ```sql
  SELECT * FROM users WHERE age > 10 AND age < 30 FOR UPDATE;
  ```

  InnoDB 会对 `(10,30)` 这个范围加上 **间隙锁**，防止其它事务插入 age=15 这样的值。

- **特点**：

  - 防止幻读（Phantom Read）的一种手段。
  - 会降低并发性，因为它锁住了并不存在的记录位置。

------

#### 3. 🔄 临键锁（Next-Key Lock）

- **定义**：**记录锁 + 间隙锁**的组合，也就是锁定**当前记录及其前面的间隙**。

- **作用范围**：锁住某条记录以及**前一个记录和该记录之间的范围**。

- **使用场景**：

  假设表中有值 `10, 20, 30`，执行：

  ```sql
  SELECT * FROM users WHERE age = 20 FOR UPDATE;
  ```

  InnoDB 实际上会对 `(10, 20]` 加上锁，也就是 **锁住 age=20 以及 (10,20) 间隙**。

- **特点**：

  - 默认隔离级别 REPEATABLE READ 下防止幻读的标准手段。
  - 是 InnoDB 默认的行锁模式。

------

### 🔎 锁类型的对比总结

| 锁类型 | 锁住的内容          | 是否锁住已有记录 | 是否锁住间隙 | 应用目的           |
| ------ | ------------------- | ---------------- | ------------ | ------------------ |
| 记录锁 | 一条具体存在的记录  | ✅                | ❌            | 更新、读取某条记录 |
| 间隙锁 | 两条记录之间的范围  | ❌                | ✅            | 防止插入幻影行     |
| 临键锁 | 一条记录 + 其前间隙 | ✅                | ✅            | 默认锁模式         |

------

### 💡 注意事项

1. 行级锁只在**事务中才有效**，非事务语句默认是使用表锁。
2. 要触发行锁，必须使用**唯一索引或主键**，否则可能退化为**表锁或意外加锁多个行**。
3. 在默认的 **REPEATABLE READ 隔离级别**中，InnoDB 会使用 **临键锁** 来防止幻读。
4. 在 **READ COMMITTED** 隔离级别下，InnoDB 只会对**命中的记录加锁**，不会加间隙锁（即不会加临键锁）。





## 行所什么时候会退化

这是一个非常重要且细节性很强的问题。InnoDB 中的 **临键锁（Next-Key Lock）是否会退化为记录锁或间隙锁**，确实是影响数据库并发性能与事务一致性的关键点。下面我来详细解释这个问题。

------

### 🔄 临键锁是否会退化？

#### ✅ 是的，**临键锁**在某些情况下**会退化**为记录锁或间隙锁。

InnoDB 为了减少锁的粒度、提高并发性，在某些特定条件下会自动“退化”临键锁，表现为：

- **只加记录锁（Record Lock）**
- 或 **只加间隙锁（Gap Lock）**

但是否退化，**依赖于多个因素**，包括：

------

### 📌 决定临键锁是否退化的因素

#### 1. **是否使用唯一索引或主键**

- 如果查询条件命中了**唯一索引或主键**，并且查询的结果是**精确匹配的一条记录**，**临键锁会退化为记录锁**。

  **例子：**

  ```sql
  SELECT * FROM users WHERE id = 5 FOR UPDATE;
  ```

  - `id` 是主键，条件精确匹配唯一一条记录。
  - 加锁范围：**仅对 id=5 加记录锁**（Record Lock）。
  - ⚠️ 不会锁住任何间隙。

------

#### 2. **是否存在范围查询（范围条件 + 非唯一索引）**

- 如果是**范围查询**，或使用了**非唯一索引**，或者没有使用索引，那么仍然会加**临键锁**（即 记录锁 + 间隙锁）。

  **例子：**

  ```sql
  SELECT * FROM users WHERE age > 10 AND age < 30 FOR UPDATE;
  ```

  - 假设 `age` 字段不是唯一索引。
  - 加锁范围：可能是 `(10, 30)` 之间多个记录的临键锁。
  - ⚠️ 防止其它事务在此间隙中插入“幻影行”。

------

#### 3. **事务隔离级别的不同**

| 隔离级别                    | 是否加临键锁       | 是否允许退化               |
| --------------------------- | ------------------ | -------------------------- |
| **REPEATABLE READ**（默认） | ✅ 是（防幻读）     | ❌ 启用范围查询时不会退化   |
| **READ COMMITTED**          | ❌ 默认不加间隙锁   | ✅ 只加记录锁，避免锁住间隙 |
| **READ UNCOMMITTED**        | ❌ 不加任何行锁     | ❌ 无需考虑退化问题         |
| **SERIALIZABLE**            | ✅ 加全表锁（表级） | ❌ 不会退化（全表锁）       |

- **总结**：
  - 在 **READ COMMITTED** 下，即使是范围查询，也**只加记录锁，不加间隙锁**，所以临键锁可以视为**退化为记录锁**。
  - 在 **REPEATABLE READ** 下，范围查询会加上临键锁，**不会退化**。

------

#### 4. **使用的 SQL 语句类型（SELECT / UPDATE / DELETE）**

- `SELECT ... FOR UPDATE` / `SELECT ... LOCK IN SHARE MODE` 等语句才会触发行级锁。
- 单纯的 `SELECT` 是不加锁的（除非你设置了事务隔离级别为 `SERIALIZABLE` 或加了锁语句）。

------

### ✅ 总结：什么时候退化 / 不退化？

| 情况                                          | 是否退化 | 实际加锁类型            |
| --------------------------------------------- | -------- | ----------------------- |
| 使用唯一索引精确查找（如主键）                | ✅ 会退化 | 记录锁                  |
| 使用非唯一索引或未命中索引 + 范围查询         | ❌ 不退化 | 临键锁（记录 + 间隙锁） |
| 使用唯一索引但查询条件不是等值（如 `>`、`<`） | ❌ 不退化 | 临键锁                  |
| 使用 READ COMMITTED 隔离级别（不防幻读）      | ✅ 会退化 | 记录锁                  |
| 使用 SERIALIZABLE 隔离级别                    | ❌ 不退化 | 表级锁（锁整张表）      |

------

## [当前读和快照读有什么区别？](#当前读和快照读有什么区别)

**快照读**（一致性非锁定读）就是单纯的 `SELECT` 语句，但不包括下面这两类 `SELECT` 语句：



```
SELECT ... FOR UPDATE
# 共享锁 可以在 MySQL 5.7 和 MySQL 8.0 中使用
SELECT ... LOCK IN SHARE MODE;
# 共享锁 可以在 MySQL 8.0 中使用
SELECT ... FOR SHARE;
```

快照即记录的历史版本，每行记录可能存在多个历史版本（多版本技术）。

快照读的情况下，如果读取的记录正在执行 UPDATE/DELETE 操作，读取操作不会因此去等待记录上 X 锁的释放，而是会去读取行的一个快照。

只有在事务隔离级别 RC(读取已提交) 和 RR（可重读）下，InnoDB 才会使用一致性非锁定读：

- 在 RC 级别下，对于快照数据，一致性非锁定读总是读取被锁定行的最新一份快照数据。
- 在 RR 级别下，对于快照数据，一致性非锁定读总是读取本事务开始时的行数据版本。

快照读比较适合对于数据一致性要求不是特别高且追求极致性能的业务场景。

**当前读** （一致性锁定读）就是给行记录加 X 锁或 S 锁。

当前读的一些常见 SQL 语句类型如下：



```sql
# 对读的记录加一个X锁
SELECT...FOR UPDATE
# 对读的记录加一个S锁
SELECT...LOCK IN SHARE MODE
# 对读的记录加一个S锁
SELECT...FOR SHARE
# 对修改的记录加一个X锁
INSERT...
UPDATE...
DELETE...
```

### 



## 数据库的表锁和行锁有什么作用？

<img src="Java_MySQL/image-20250325204218835.png" alt="image-20250325204218835" style="zoom:50%;" />

## update语句是不是原子性

<img src="Java_MySQL/image-20250325204316219.png" alt="image-20250325204316219" style="zoom:50%;" />



## **MySQL 两个线程的 UPDATE 语句同时处理一条数据时的阻塞情况**

在 MySQL 中，是否发生阻塞以及如何发生阻塞取决于 **锁机制**、**索引的使用**、**事务的隔离级别** 等因素。当两个线程同时尝试更新同一条数据时，以下是两种常见情况：

---

### **1. 使用主键或索引时的阻塞**

如果 **UPDATE** 操作使用了主键或索引进行定位数据（即 WHERE 子句中使用了主键或索引列），MySQL 会加 **行锁**，具体来说是：

- **共享锁（S Lock）** 或 **排他锁（X Lock）**，通过索引定位到该行时，会对该行加排他锁，阻止其他事务对同一行数据的修改。
- 如果两个线程都尝试更新同一行数据，并且 **两者都使用了相同的索引** 来定位数据，则它们会竞争同一行的 **排他锁**。

#### **会有阻塞吗？**
- **是的**，两个线程会在尝试获取该行的排他锁时发生 **阻塞**。只有一个事务能获取到锁，另一个事务将会等待，直到第一个事务提交或回滚。

#### **具体情况**：
- 如果线程 A 获得了该行的排他锁，而线程 B 试图修改同一行数据，则线程 B 将被阻塞，直到线程 A 提交或回滚事务。
  
---

### **2. 如果没有使用主键或索引**

如果 **UPDATE** 操作没有使用索引或者主键，而是直接使用 **没有索引的列**，MySQL 将会对整个表进行 **全表扫描** 来查找符合条件的行。在这种情况下，MySQL 会使用 **表锁** 而不是行锁。

#### **会有阻塞吗？**
- **是的**，因为在没有主键或索引的情况下，MySQL 会加上 **表锁**。当一个线程对表进行更新时，它会锁住整个表，阻止其他线程对该表进行操作。

#### **具体情况**：
- 当线程 A 正在更新表中的某一行数据时，它会加上表锁，整个表会被锁住。线程 B 如果尝试更新同一张表中的其他行数据，也会被阻塞，直到线程 A 提交或回滚事务。

这种情况在没有主键或索引时可能会导致更严重的阻塞，因为全表扫描和表锁的粒度较大，会影响其他线程对表中其他行数据的操作。

---

### **总结**

- **使用主键或索引时**：MySQL 会对更新的数据行加 **行锁**。如果两个线程同时操作同一行数据，则会发生 **阻塞**，直到第一个事务提交或回滚。
- **没有使用主键或索引时**：MySQL 会对整个表加 **表锁**，如果有多个线程操作同一表，也会发生 **阻塞**。

为了减少锁竞争和提高并发性能，建议尽量使用 **主键或索引** 来进行查询和更新操作。







<img src="Java_MySQL/image-20250325204357989.png" alt="image-20250325204357989" style="zoom:50%;" />

<img src="Java_MySQL/image-20250325204423276.png" alt="image-20250325204423276" style="zoom:50%;" />



# 日志

## [日志文件是分成了哪几种](https://xiaolincoding.com/interview/mysql.html#日志文件是分成了哪几种)

<img src="Java_MySQL/image-20250306171532207.png" alt="image-20250306171532207" style="zoom:50%;" />

### **总结**

| 日志类型                         | 作用                    | 触发时机                       | 适用场景                    |
| -------------------------------- | ----------------------- | ------------------------------ | --------------------------- |
| **Redo Log**（重做日志）         | **崩溃恢复**            | 事务提交时                     | 确保 MySQL 崩溃后不丢失数据 |
| **Undo Log**（回滚日志）         | **回滚 & MVCC**         | 事务执行时                     | 事务回滚、快照读（MVCC）    |
| **Bin Log**（二进制日志）        | **主从复制 & 数据恢复** | 事务提交后                     | 复制、增量备份              |
| **Relay Log**（中继日志）        | **主从复制（从库）**    | 从库接收 Bin Log               | 让从库重放主库日志          |
| **Slow Query Log**（慢查询日志） | **查询优化**            | SQL 执行超过 `long_query_time` | 找出慢 SQL                  |

💡 **重点：**

- **Redo Log 解决崩溃恢复**，保证事务**持久化（WAL 机制）**。
- **Undo Log 解决事务回滚和 MVCC**。
- **Bin Log 解决主从复制和增量恢复**。
- **Relay Log 让从库同步主库数据**。
- **Slow Query Log 让 DBA 优化查询**。

<img src="Java_MySQL/image-20250327201339746.png" alt="image-20250327201339746" style="zoom:50%;" />



不是所有 MySQL 日志都是针对**事务**的，MySQL 的日志主要分为 **事务日志** 和 **非事务日志**，它们的用途不同：

---

**1. 事务相关的日志**

这些日志主要用于 **保证事务的可靠性、可回滚性和一致性**。

### **（1）Redo Log（重做日志）**
**⚡ 作用：保证 MySQL 崩溃后事务数据不丢失（**崩溃恢复**）。**  
- 仅适用于 **InnoDB** 存储引擎。  
- **事务提交时写入**，即使数据还没落盘，事务也能恢复。  

🔹 **事务提交过程**：
1. **事务执行 `UPDATE/INSERT/DELETE`**，数据页写入 **Buffer Pool**（内存），**不会立即写入磁盘**。
2. **先写 Redo Log，并持久化（fsync）**，确保 MySQL 崩溃后可以恢复事务数据。
3. **事务提交**。
4. 后台线程**异步**将数据写入磁盘（Flush）。  

💡 **即使 MySQL 崩溃，重启后也可以重放 Redo Log 恢复数据**。

---

### **（2）Undo Log（回滚日志）**
**⚡ 作用：**
- **事务回滚**：事务失败时，Undo Log 可以撤销事务，使数据回滚到原始状态。
- **MVCC（多版本并发控制）**：存储数据的历史版本，支持快照读（避免加锁）。  

🔹 **事务回滚过程**：
1. 执行 `UPDATE/DELETE` 语句时，**先记录旧数据到 Undo Log**。
2. 如果事务 `ROLLBACK`，MySQL 读取 Undo Log 还原数据。  

💡 **即使事务失败，Undo Log 也能确保回滚，不会破坏数据一致性。**

---

### **（3）Bin Log（二进制日志）**
**⚡ 作用：**
- **主从复制**：主库的 Bin Log 复制到从库，从库执行 SQL 保持同步。  
- **增量恢复**：可结合全量备份，实现 `Point-in-Time Recovery（PITR）`。  

🔹 **与 Redo Log 区别**
| 日志类型     | 作用                | 触发时机   | 适用场景             |
| ------------ | ------------------- | ---------- | -------------------- |
| **Redo Log** | **崩溃恢复**        | 事务执行时 | 事务持久化、崩溃恢复 |
| **Bin Log**  | **主从复制 & 恢复** | 事务提交时 | 复制、增量恢复       |

💡 **Redo Log 是物理日志，Bin Log 是逻辑日志**。Redo Log 仅用于**崩溃恢复**，而 Bin Log 主要用于**复制和恢复**。

---

**2. 非事务相关的日志**

这些日志并不直接针对事务，而是用于 MySQL 的复制、查询优化、错误排查等。

### **（4）Relay Log（中继日志）**
⚡ 作用：用于 **MySQL 主从复制**，存储从主库同步的 Bin Log。  
- 适用于 **MySQL 主从架构**，从库先下载 Bin Log，并存入 Relay Log，再执行 SQL 应用数据。  
- Relay Log **并不属于事务日志**，它只是**Bin Log 的一个副本**，用于在从库执行 SQL。  

---

### **（5）Slow Query Log（慢查询日志）**
**⚡ 作用：记录执行时间超过 `long_query_time`（默认 10s）的 SQL**，用于 **查询优化**。  
- 适用于 **查询优化 & 性能调优**，帮助 DBA 发现低效 SQL 并优化索引。  
- **不属于事务日志**，它只是记录了执行过的慢 SQL。  

---

### **（6）Error Log（错误日志）**
**⚡ 作用：记录 MySQL 运行时的错误信息**，用于排查问题。  
- 适用于 **故障排查**，如果 MySQL 启动失败、崩溃，错误日志能帮助分析原因。  
- **不属于事务日志**，只记录 MySQL 服务器状态和错误信息。  









<img src="Java_MySQL/image-20250325211610534.png" alt="image-20250325211610534" style="zoom: 67%;" />

<img src="Java_MySQL/image-20250325211906136.png" alt="image-20250325211906136" style="zoom:50%;" />



## [redo log](https://javaguide.cn/database/mysql/mysql-logs.html#redo-log)

### 1. REDO LOG 介绍
**REDO LOG（重做日志）** 是数据库管理系统（DBMS）中 **用于崩溃恢复的日志**，它的作用是**确保已提交事务的数据不会因为宕机而丢失**，从而保证 **持久性（Durability）**。  

REDO LOG 主要由 **InnoDB 存储引擎**（MySQL 的默认存储引擎）管理，并采用 **WAL（Write-Ahead Logging）** 机制，即 **先写日志，再写数据**，提高数据库的性能和可靠性。

---

### 2. REDO LOG 的作用

1. **保证事务的持久性（Durability）**：
   - 事务提交时，数据先写入 REDO LOG，而不直接写入磁盘，防止因宕机导致数据丢失。
   - 即使 MySQL 崩溃，在恢复时可以用 REDO LOG 重新执行事务，使数据保持一致。
   - <img src="Java_MySQL/image-20250325212215506.png" alt="image-20250325212215506" style="zoom:50%;" />
   
2. **提高数据库的写性能**：
   - 磁盘 I/O 操作开销大，而 REDO LOG 是 **顺序写**，相比数据随机写入磁盘更快。
   - 数据修改可以先写入 REDO LOG，等系统负载低时再写入数据文件（**延迟刷盘**）。

3. **避免频繁的磁盘 I/O**：
   - 事务执行时，如果直接修改数据页并写入磁盘，会产生大量 **随机 I/O**，影响性能。
   - 通过 **先写 REDO LOG，再异步刷新数据页**，可以批量写入，提高效率。

---

### 3. REDO LOG 的结构
REDO LOG 主要由两部分组成：
1. **日志缓冲区（redo log buffer）**：
   - 事务执行时，修改的日志会先写入 **内存中的 redo log buffer**，减少磁盘 I/O。
   - 该缓冲区大小固定，一旦达到一定阈值，就会将数据刷入 REDO LOG 文件。

2. **日志文件（redo log file）**：
   - **持久化存储的日志文件**，用于记录事务的修改历史。
   - MySQL 默认使用 `ib_logfile0` 和 `ib_logfile1` 存储 REDO LOG（循环覆盖）。
   - REDO LOG 采用 **固定大小+循环写入** 方式，不会无限增长，而是**写满后从头覆盖**。

**REDO LOG 文件格式**
- REDO LOG 由多个**日志块（log block）** 组成，每个日志块固定 **512 字节**。
- 主要内容：
  - **LSN（Log Sequence Number）**：日志序列号，每个日志块都有唯一编号。
  - **日志头（Log Header）**：记录事务 ID、操作类型（插入/更新/删除）等信息。
  - **日志数据（Log Data）**：存储具体的修改数据。

---

### 4. REDO LOG 的工作流程
REDO LOG 遵循 **WAL（Write-Ahead Logging）** 机制，整个过程如下：

1. **事务执行**
   - 事务对数据进行修改，先将变更写入 **REDO LOG 缓冲区（redo log buffer）**，并不会直接写入数据文件。

2. **事务提交**
   - 事务提交时，REDO LOG 从缓冲区刷入磁盘的日志文件 `ib_logfile0` 或 `ib_logfile1`，此时事务才算**真正提交**。

3. **数据刷盘（Checkpoint 机制）**
   - REDO LOG 仅保证事务提交后的数据不会丢失，但数据本身仍然在 **内存（Buffer Pool）**，未必写入了磁盘的 **数据页（Data Page）**。
   - 当系统内存不足或触发 **Checkpoint（检查点）** 时，后台进程会将 **数据页** 刷入磁盘，确保数据最终持久化。

4. **崩溃恢复**
   - MySQL 重启时，会读取 REDO LOG，检查是否有未写入数据文件的数据，并重新执行，确保事务数据不丢失。

---

### 5. REDO LOG 的存储方式（循环写入）
REDO LOG 采用 **固定大小+循环写入**，不会无限增长，而是**写满后从头覆盖**，其机制如下：
- REDO LOG 由两部分指针管理：
  - **write_pos（写入位置）**：指向当前写入的位置，事务提交时会不断推进。
  - **checkpoint（检查点）**：指向当前 **可以被覆盖** 的位置，只有当数据页被刷入磁盘后，checkpoint 才会推进。

#### **循环写入示例**
假设 REDO LOG 共有 4 个日志块：
```
[ 数据1 | 数据2 | 数据3 | 数据4 ]
 ↑      ↑
checkpoint  write_pos
```
- `write_pos` 指向写入数据的位置，数据不断写入。
- `checkpoint` 只能推进到已刷入磁盘的数据。
- 当 `write_pos` 追上 `checkpoint` 时，必须触发 **Checkpoint**，否则无法继续写入。

---

### 6. REDO LOG 与 UNDO LOG 的区别
|              | REDO LOG                     | UNDO LOG                     |
| ------------ | ---------------------------- | ---------------------------- |
| **作用**     | 事务提交后的崩溃恢复         | 事务未提交时的回滚           |
| **记录内容** | 事务的 **新值**（Redo 记录） | 事务的 **旧值**（Undo 记录） |
| **触发时机** | 事务提交时写入               | 事务执行前写入               |
| **存储位置** | `ib_logfile0/ib_logfile1`    | InnoDB 回滚段                |
| **作用范围** | 确保数据不会丢失             | 确保事务原子性 & MVCC        |

---

### 7. REDO LOG 的优化策略
- **控制刷盘频率**：
  - `innodb_flush_log_at_trx_commit=1`（默认）：每次事务提交，立即刷入磁盘（最安全，但 I/O 开销大）。
  - `innodb_flush_log_at_trx_commit=2`：每次事务提交，写入 OS 缓冲区，后台进程再写入磁盘（性能高）。
  - `innodb_flush_log_at_trx_commit=0`：每秒刷盘一次，事务提交只写入内存（性能最高，但可能丢失 1 秒的数据）。

- **调整 REDO LOG 大小**：
  - `innodb_log_file_size`：单个日志文件大小。
  - `innodb_log_files_in_group`：日志文件数量，默认 2 个。

- **优化 Checkpoint 触发策略**：
  - 触发 Checkpoint 可以**避免 REDO LOG 覆盖未刷盘数据**，减少数据丢失风险。

---

### 8. 总结
- **REDO LOG 用于崩溃恢复，保证事务提交后的数据不会丢失。**
- **它采用 WAL（Write-Ahead Logging）机制，先写日志，再写数据，提高性能。**
- **数据修改会先写入 REDO LOG，再异步刷入数据文件，避免频繁磁盘 I/O。**
- **REDO LOG 采用固定大小 + 循环写入，避免无限增长。**
- **事务提交时才会刷入 REDO LOG，数据真正写入磁盘由 Checkpoint 机制控制。**

这就是 **REDO LOG** 的核心机制，如果你有更具体的问题，欢迎继续讨论！

<img src="Java_MySQL/image-20250326103217450.png" alt="image-20250326103217450" style="zoom:50%;" />









## undo log

### 1. UNDO LOG 介绍
**UNDO LOG（回滚日志）** 是数据库事务管理中的关键组件，**用于回滚未提交的事务**，确保事务的**原子性（Atomicity）**，并在**MVCC（多版本并发控制）**中提供一致性读的支持。

**UNDO LOG 主要用于：**
1. **事务回滚**（Rollback）：如果事务执行失败或者被主动回滚，可以使用 UNDO LOG 恢复数据到修改前的状态。
2. **支持 MVCC**（Multi-Version Concurrency Control，多版本并发控制）：用于生成**历史版本**，确保不同事务能读取正确的数据快照，提高数据库的并发性能。

---

### 2. UNDO LOG 的作用
1. **事务回滚（Rollback）**
   - 事务执行时，数据库会在修改数据之前**记录原始值到 UNDO LOG**。
   - 如果事务回滚，数据库会利用 UNDO LOG 将数据恢复到事务执行前的状态。

2. **支持 MVCC（多版本并发控制）**
   - UNDO LOG 记录旧版本数据，使得未提交事务的修改对其他事务不可见。
   - 通过**快照读（Snapshot Read）** 提供一致性视图，确保事务隔离级别（如**可重复读**）。

---

### 3. UNDO LOG 的存储结构
UNDO LOG 主要存储在 **InnoDB 的回滚段（Rollback Segment）**，属于表空间的一部分：
- **每个事务** 在修改数据时，会产生相应的 UNDO LOG。
- **UNDO LOG 并不会立即删除**，而是随着事务提交变为 **历史版本**，直到不再被查询才被清理（**Purge 机制**）。

UNDO LOG 主要分为**两种类型**：
1. **Insert Undo Log（插入回滚日志）**
   - 记录 **INSERT 语句** 的回滚信息。
   - 事务回滚时，直接删除插入的数据即可。
   - 事务提交后，**Insert Undo Log 立即被删除**（因为不需要 MVCC）。

2. **Update Undo Log（更新回滚日志）**
   - 记录 **UPDATE 和 DELETE 语句** 的回滚信息。
   - 事务回滚时，需要将数据恢复到更新前的状态。
   - 事务提交后，**Update Undo Log 不能立即删除**，因为 MVCC 可能需要读取它提供的历史版本。

---

### 4. UNDO LOG 的工作流程
#### **（1）事务执行**
- 事务执行 `UPDATE/DELETE/INSERT` 时，先把 **旧数据** 记录到 UNDO LOG。

#### **（2）事务提交**
- `INSERT` 操作的 UNDO LOG 直接丢弃。
- `UPDATE/DELETE` 操作的 UNDO LOG 不能立即删除，因为 MVCC 可能需要历史版本。

#### **（3）事务回滚**
- 读取 UNDO LOG，把数据恢复到修改前的版本。

#### **（4）Purge 机制（垃圾回收）**
- 当数据库确定没有活跃事务需要访问旧数据时，会**清理 UNDO LOG**，释放存储空间。

---

### 5. UNDO LOG 的存储方式
UNDO LOG 主要存储在 **回滚段（Rollback Segment）**，属于 InnoDB 的 **共享表空间**。

#### **存储位置**
- 在 MySQL 5.6 及以前，UNDO LOG 存储在 `ibdata1` 文件中。
- 从 MySQL 5.7 开始，可以**独立存储** UNDO LOG 到 `undo tablespace` 中，避免 `ibdata1` 过度增长。

#### **存储格式**
UNDO LOG 由 **UNDO 记录（Undo Record）** 组成，每条记录存储：
- 事务 ID
- 表的主键 ID
- 旧值（更新前的数据）
- 操作类型（INSERT、UPDATE、DELETE）
- 指向前一个 UNDO 记录的指针（形成链表）

---

### 6. UNDO LOG 示例
假设有一张 `users` 表：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);
```
用户执行：
```sql
START TRANSACTION;
UPDATE users SET balance = balance - 100 WHERE id = 1;
```
- **此时，数据库会生成 UNDO LOG**，记录 `balance` 的原始值（假设是 500）。
- 如果事务回滚：
  ```sql
  ROLLBACK;
  ```
  - 数据库会从 UNDO LOG 读取旧值 `500`，恢复 `balance`。

如果事务提交：
```sql
COMMIT;
```
- 事务提交后，UNDO LOG **不会立即删除**，因为 MVCC 可能需要访问历史版本。

---

### 7. UNDO LOG 与 REDO LOG 的区别
|                    | UNDO LOG                            | REDO LOG                                      |
| ------------------ | ----------------------------------- | --------------------------------------------- |
| **作用**           | 事务回滚（撤销未提交的修改）        | 事务提交后的崩溃恢复（保证数据不丢失）        |
| **记录内容**       | 事务前的旧值（用于回滚）            | 事务后的新值（用于恢复）                      |
| **触发时机**       | 事务修改数据前写入                  | 事务提交时写入                                |
| **存储位置**       | InnoDB 的回滚段（Rollback Segment） | InnoDB 的日志文件（ib_logfile0、ib_logfile1） |
| **是否提交后保留** | MVCC 需要时保留，最终会被清理       | 提交后仍然保留，直到数据刷盘                  |
| **主要用途**       | 事务回滚、MVCC                      | 事务持久性、崩溃恢复                          |

---

### 8. UNDO LOG 的优化策略
- **避免 UNDO LOG 过大**
  - `innodb_undo_tablespaces`：可以配置独立的 UNDO 表空间，防止 `ibdata1` 文件无限增长。
  - `innodb_undo_log_truncate=ON`：启用 UNDO LOG 回收，防止日志文件过大。

- **加快 UNDO LOG 清理**
  - `innodb_purge_threads=4`（默认 1）：增加清理线程，避免 UNDO LOG 积压。

- **减少事务回滚**
  - 尽量减少大事务，避免生成大量 UNDO LOG，影响回滚速度。

---

### 9. 总结
1. **UNDO LOG 主要用于事务回滚（Rollback）和 MVCC**，记录数据的**旧值**。
2. **UNDO LOG 记录事务的反向操作**，如果事务回滚，可以利用它恢复数据。
3. **INSERT 操作的 UNDO LOG 在事务提交后立即删除，而 UPDATE/DELETE 操作的 UNDO LOG 需要保留**，直到 MVCC 不再需要它。
4. **UNDO LOG 与 REDO LOG 配合使用**：
   - UNDO LOG 解决 **事务回滚** 问题，保证事务的 **原子性（Atomicity）**。
   - REDO LOG 解决 **崩溃恢复** 问题，保证事务的 **持久性（Durability）**。
5. **UNDO LOG 主要存储在 InnoDB 的回滚段，并受到 Purge 机制管理**，以减少存储占用。





## bin log

### 1. BINLOG（Binary Log）介绍

二进制日志是 **MySQL 复制和恢复的关键**，但它是**二进制格式**，不能直接读取，需要使用 `mysqlbinlog` 命令解析。

**BINLOG（Binary Log，二进制日志）** 是 MySQL 服务器提供的一种**逻辑日志**，主要用于**数据恢复、主从复制、审计**等功能。它记录了数据库的所有 **DDL（数据定义语句）** 和 **DML（数据操作语句）**，但不包括 **SELECT** 这类只读查询。  

---

### 2. BINLOG 的作用
#### **1. 数据恢复**
- **基于备份 + BINLOG 进行增量恢复**
  - 先从物理备份恢复数据（比如 `mysqldump` 或 `xtrabackup`）。
  - 再应用 `binlog`，回放增量操作，恢复最新数据。

#### **2. 主从复制（Replication）**
- MySQL **主从复制** 依赖 `binlog`。
- **主库（Master）** 记录 `binlog`，从库读取 `binlog` 并执行相同的 SQL，保持主从数据一致。

#### **3. 数据审计**
- 由于 `binlog` 记录了所有 DML/DDL 语句，可以用于**数据变更追踪**，实现审计功能。

---

### 3. BINLOG 的存储格式
MySQL 的 `binlog` 支持三种格式：
1. **STATEMENT（基于 SQL 语句）**
   - 记录执行的 SQL 语句，复制时在从库重新执行。
   - **缺点**：某些 SQL（如 `NOW()`、`UUID()`）可能在主从库执行结果不同。
   - **优点**：占用存储空间小。

2. **ROW（基于行）**
   - 记录 **每一行的具体变更**，包括更新前后的数据。
   - **优点**：避免了 `STATEMENT` 模式的副作用，保证数据一致性。
   - **缺点**：占用日志空间较大。

3. **MIXED（混合模式）**
   - 默认使用 `STATEMENT`，但在 `STATEMENT` 可能导致数据不一致时，自动切换为 `ROW`。

👉 **推荐使用 `ROW` 模式**，保证主从复制和数据恢复的准确性。

---

### 4. BINLOG 的存储方式
1. **文件存储**
   - `binlog` 以 **二进制格式** 存储于磁盘中，默认位于 `mysql` 数据目录下，例如：
     ```shell
     /var/lib/mysql/binlog.000001
     ```
   - 由多个 **二进制日志文件** 组成，每个文件默认大小 `1GB`，超过后会滚动生成新的日志文件。

2. **索引文件**
   - MySQL 还会维护一个 `binlog.index` 文件，记录所有 `binlog` 文件的列表：
     ```shell
     /var/lib/mysql/binlog.index
     ```

3. **Binlog 事件**
   - `binlog` 由**多个事件（Event）** 组成，每个事件描述一次数据库变更，例如：
     - **Query Event**（记录 DDL 和 DML 语句）
     - **Row Event**（记录 `ROW` 模式的数据变化）
     - **Transaction Event**（记录事务的 `BEGIN` 和 `COMMIT`）

---

### 5. BINLOG 的工作流程
#### **1. 事务执行**
- 当事务执行 **`INSERT/UPDATE/DELETE`** 语句时，MySQL 会先在 **REDO LOG** 记录 WAL 预写日志（保证崩溃恢复）。
- 事务提交后，再将 SQL 变更记录到 **BINLOG**（持久化到磁盘）。

#### **2. 日志写入机制**
MySQL 在 `binlog` 写入时遵循 **两阶段提交（2PC）**：
1. **事务提交前，先写入 BINLOG（持久化到磁盘）**
2. **然后提交 REDO LOG，真正完成事务提交**

这样可以保证 `binlog` 与 `redo log` 之间的一致性，避免主从复制时数据丢失或不一致。

---

### 6. BINLOG 示例
#### **1. 启用 BINLOG**
首先，检查 MySQL 是否启用了 `binlog`：
```sql
SHOW VARIABLES LIKE 'log_bin';
```
如果未启用，可以在 MySQL 配置文件 `my.cnf` 中添加：
```ini
[mysqld]
log-bin=mysql-bin
binlog-format=ROW
```
然后重启 MySQL 以生效。

#### **2. 生成 BINLOG**
执行以下 SQL：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);
INSERT INTO users VALUES (1, 'Alice', 100);
UPDATE users SET balance = 200 WHERE id = 1;
DELETE FROM users WHERE id = 1;
```
MySQL 会在 `binlog` 记录：
```
BINLOG:
Event 1: CREATE TABLE users ...
Event 2: INSERT INTO users VALUES (1, 'Alice', 100)
Event 3: UPDATE users SET balance = 200 WHERE id = 1
Event 4: DELETE FROM users WHERE id = 1
```

#### **3. 查看 BINLOG**
使用 `mysqlbinlog` 工具解析 `binlog`：
```shell
mysqlbinlog --base64-output=DECODE-ROWS -v /var/lib/mysql/binlog.000001
```

---

### 7. BINLOG 与 REDO LOG / UNDO LOG 的区别
| 日志类型     | 作用                | 记录内容                         | 触发时机                  | 持久化位置              | 是否可用于崩溃恢复 |
| ------------ | ------------------- | -------------------------------- | ------------------------- | ----------------------- | ------------------ |
| **BINLOG**   | **主从复制 / 恢复** | **所有 DDL & DML（逻辑日志）**   | **事务提交时写入**        | **磁盘（binlog 文件）** | ❌ 不能直接恢复数据 |
| **REDO LOG** | **崩溃恢复**        | **数据页的物理变更（WAL 日志）** | **事务执行时写入（WAL）** | **磁盘（ib_logfile）**  | ✅ 可用于崩溃恢复   |
| **UNDO LOG** | **事务回滚 / MVCC** | **事务前的旧值（用于回滚）**     | **数据修改前写入**        | **表空间（回滚段）**    | ❌ 只用于回滚       |

---

### 8. BINLOG 的优化策略
- **合理配置 binlog 过期时间**：
  ```ini
  expire_logs_days=7  # 自动清理 7 天前的 binlog
  ```
- **定期清理 binlog，防止占用过多磁盘空间**：
  ```sql
  PURGE BINARY LOGS TO 'mysql-bin.000010';
  ```
- **开启 binlog 组提交**（提高吞吐量）：
  ```ini
  binlog_group_commit_sync_delay=1000  # 单位微秒，批量写入
  ```
- **使用 `ROW` 模式，确保复制数据一致性**：
  ```ini
  binlog-format=ROW
  ```

---

### 9. 总结
1. **BINLOG 主要用于主从复制、数据恢复和审计**。
2. **BINLOG 记录 DDL 和 DML，但不记录 SELECT**，采用**逻辑日志**存储。
3. **支持 `STATEMENT`、`ROW` 和 `MIXED` 三种格式**，推荐 `ROW` 确保数据一致性。
4. **BINLOG 不能用于崩溃恢复，但可以结合物理备份做增量恢复**。
5. **BINLOG 和 REDO LOG / UNDO LOG 作用不同**，三者结合才能保证 MySQL 事务的完整性。

---

如果你想深入了解 **binlog 在主从复制中的作用** 或 **binlog 如何用于数据恢复**，欢迎继续讨论！



<img src="Java_MySQL/image-20250325212311128.png" alt="image-20250325212311128" style="zoom:50%;" />









## update语句的具体执行过程是怎样的？

<img src="Java_MySQL/image-20250306173906526.png" alt="image-20250306173906526" style="zoom:50%;" />





### **UPDATE 语句的执行流程**  

在 MySQL 中，`UPDATE` 语句的执行涉及多个核心组件，包括 **存储引擎（如 InnoDB）、缓冲池（Buffer Pool）、事务日志（redo log、undo log）、binlog** 以及 **索引**。MySQL 通过 **WAL（Write-Ahead Logging，预写日志）** 和 **两阶段提交（2PC）** 来保证数据的可靠性和一致性。  

---

### **1. UPDATE 语句的具体执行步骤**  

假设表结构如下：
```sql
CREATE TABLE users (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    balance INT
);
INSERT INTO users VALUES (1, 'Alice', 100);
```
执行：
```sql
UPDATE users SET balance = 200 WHERE id = 1;
```

#### **1.1. 解析与优化**  
- **SQL 解析器** 检查语法和语义是否合法。  
- **优化器** 选择最优的执行计划，如是否使用索引。  

#### **1.2. 查询旧值**  
1. **查找数据页**  
   - 先在 **Buffer Pool（缓冲池）** 查找该数据页，如果已存在，直接读取；  
   - 若缓冲池没有，则 **从磁盘加载数据页到缓冲池**（触发 I/O）。  

2. **加锁**  
   - **行锁（Record Lock）** 确保数据一致性，避免并发更新。  
   - 可能涉及 **间隙锁（Gap Lock）**，视事务隔离级别而定。  

---

### **2. 事务日志的记录**

#### **2.1. 记录 UNDO LOG（支持回滚 & MVCC）**  
在修改数据前，MySQL 先把 **旧值** 记录到 `UNDO LOG`，以支持：
- **事务回滚**，若事务失败，可恢复原始值。  
- **MVCC（多版本并发控制）**，用于一致性读取。  

示例：
```sql
UNDO LOG: balance = 100  （用于事务回滚）
```

#### **2.2. 更新数据 & 记录 REDO LOG（WAL 机制）**  
1. **修改 Buffer Pool（内存）中的数据页**，但**不会立即写入磁盘**。  
2. **记录 REDO LOG**，用于崩溃恢复（WAL 机制）。  

示例：
```sql
REDO LOG: "UPDATE users SET balance = 200 WHERE id = 1;"
```

---

### **3. 记录 BINLOG（主从复制 & 数据恢复）**  
- `BINLOG` 记录的是 **逻辑变更**，如 `UPDATE` 语句，而 `REDO LOG` 记录 **物理数据变更**。  
- `BINLOG` 采用 **追加写入**，不会覆盖旧日志。  

示例：
```sql
BINLOG: "UPDATE users SET balance = 200 WHERE id = 1;"
```

---

### **4. 事务提交（两阶段提交 2PC）**  
MySQL 采用 **两阶段提交（2PC）** 确保 `BINLOG` 和 `REDO LOG` 一致：
1. **先写 BINLOG**（确保主从一致性）。  
2. **再提交 REDO LOG**（标记事务 `COMMIT`）。  

这样，即使 MySQL 崩溃：
- **REDO LOG 可恢复数据**，防止丢失。  
- **BINLOG 保证主从复制一致性**。  

---

### **5. 后台刷盘（CheckPoint 机制）**  
- **Buffer Pool 的脏页不会立即写入磁盘**，而是由 **后台线程** 定期 **批量刷盘**，减少 I/O 开销。  
- `sync_binlog=1` 可强制 `BINLOG` 立即持久化，提高可靠性。  

---

### **6. 事务回滚的处理**  
假设事务未提交：
```sql
START TRANSACTION;
UPDATE users SET balance = 200 WHERE id = 1;
```
- **当前事务可见** `balance=200`，但其他事务仍然看到 `balance=100`（MVCC）。  

#### **6.1. 事务回滚（ROLLBACK）**  
```sql
ROLLBACK;
```
- MySQL 通过 `UNDO LOG` **恢复旧值**，即 `balance=100`。  
- `BINLOG` **不会记录 `ROLLBACK` 操作**，因为它只存 `COMMIT` 的变更。  

#### **6.2. 事务提交（COMMIT）**  
```sql
COMMIT;
```
- `BINLOG` **追加 `UPDATE` 记录**，用于主从复制。  
- `REDO LOG` **标记事务已提交**，数据最终一致。  
- **后台 Checkpoint 线程** 批量刷盘，提高效率。  

---

### **7. 为什么需要 UNDO LOG、REDO LOG 和 BINLOG？**  

| 日志类型     | 作用                | 记录内容             | 触发时机          | 作用范围    |
| ------------ | ------------------- | -------------------- | ----------------- | ----------- |
| **UNDO LOG** | 事务回滚 / MVCC     | 旧数据（修改前的值） | `UPDATE` 之前写入 | 仅用于回滚  |
| **REDO LOG** | 崩溃恢复            | 物理数据变更         | `UPDATE` 时写入   | 事务日志    |
| **BINLOG**   | 主从复制 / 数据恢复 | SQL 语句（逻辑日志） | 事务提交时写入    | 备份 / 复制 |

---

### **8. 如何优化 UPDATE 性能？**  

#### **8.1. 使用索引**
```sql
UPDATE users SET balance = 200 WHERE id = 1;  -- 推荐
```
**避免无索引查询**：
```sql
UPDATE users SET balance = 200 WHERE name = 'Alice';  -- 若 name 无索引，可能导致全表扫描
```

#### **8.2. 批量更新，减少事务开销**
```sql
UPDATE users SET balance = balance + 100 WHERE id IN (1,2,3);
```

#### **8.3. 避免大事务**
- **拆分多个小事务**，减少 `UNDO LOG` 和 `REDO LOG` 压力。  
- **使用 `autocommit=1`**，避免长事务锁表。  

---

### **9. 总结**  
1. `UPDATE` 语句先解析 SQL，优化执行计划。  
2. 读取数据，加锁，并生成 `UNDO LOG`（事务回滚 & MVCC）。  
3. 修改 `Buffer Pool` 数据，写入 `REDO LOG`（保证崩溃恢复）。  
4. 事务提交时，写入 `BINLOG`（保证主从一致）。  
5. **两阶段提交（2PC）** 确保 `BINLOG` 和 `REDO LOG` 的一致性。  
6. MySQL **不会立即写磁盘**，而是通过 `Checkpoint` **批量刷盘**，提高效率。  

这样，MySQL 既能保证事务的 **一致性**，又能提高 **性能**！ 🚀











## MySQL 的两次写（Double Write Buffer）机制

### **MySQL 的两次写（Double Write Buffer）机制**  

在 MySQL 的 InnoDB 存储引擎中，**两次写（Double Write Buffer）** 是一个 **防止数据页损坏（Partial Page Write, PWD）** 的机制。它的主要作用是 **提高数据可靠性**，防止数据库崩溃后出现 **页损坏**，同时减少 **部分写入失败（Partial Write）** 带来的数据不一致问题。

---

### **1. 为什么需要两次写？（解决 Partial Page Write）**  

#### **1.1. 数据页损坏问题**
- InnoDB 以 **16KB** 为单位存储数据（即 **数据页**）。
- 但 **磁盘的最小 I/O 单位** 通常是 **4KB（扇区大小）**，**写 16KB 可能需要 4 次磁盘写入**。
- **如果 MySQL 在写 16KB 数据页的过程中崩溃（如掉电、进程崩溃）**：
  - 可能有部分 4KB 成功写入，而另一部分失败，导致 **数据页损坏**（Partial Write）。
  - **损坏的数据页无法被正常解析**，可能会导致索引或表数据损坏。

#### **1.2. 解决方案**
MySQL **通过两次写机制**，先将数据页写入一个 **独立的 Double Write Buffer**，再写入最终的表空间文件（.ibd），以确保数据完整性。

---

### **2. Double Write Buffer 的工作流程**  

两次写主要发生在 **Buffer Pool 脏页刷盘时**，具体流程如下：

1. **第一步：写入 Double Write Buffer**  
   - **脏页（Dirty Page）从 Buffer Pool 写入到 `doublewrite buffer`（大小 2MB）**。  
   - `doublewrite buffer` 由 **两个 1MB 大小的连续空间** 组成，每次写入 1MB（64 个 16KB 页）。  

2. **第二步：刷入表空间（真正写入磁盘）**  
   - **从 `doublewrite buffer` 读取数据**，再写入表空间（.ibd 文件）。  
   - **如果 MySQL 崩溃，重启时可以从 Double Write Buffer 恢复未完成的写入**。

---

### **3. Double Write Buffer 机制示例**  

#### **示例 1：正常情况下**
1. 脏页写入 `doublewrite buffer`（**第一步**）。
2. `doublewrite buffer` 写入 **表空间（真正刷盘）**（**第二步**）。
3. 数据成功持久化，无需额外恢复。

#### **示例 2：崩溃时**
- **如果在第一步（写入 doublewrite buffer）时崩溃**：
  - **无影响**，因 `doublewrite buffer` 只是临时区域，重新执行即可。

- **如果在第二步（写入表空间）时崩溃**：
  - **从 `doublewrite buffer` 重新恢复数据页**，确保页的完整性。

---

### **4. Double Write Buffer 的优势**
| 机制                     | 作用           | 优势                         |
| ------------------------ | -------------- | ---------------------------- |
| **Double Write Buffer**  | 预防数据页损坏 | 确保数据完整性，防止部分写入 |
| **Redo Log（WAL 机制）** | 预防事务丢失   | 事务未提交时崩溃，可恢复事务 |

- **与 Redo Log（WAL 机制）不同**，Double Write 主要解决的是 **页损坏问题**，而 Redo Log 解决的是 **事务崩溃恢复**。  
- 结合 **Redo Log + Double Write**，MySQL 能同时保证 **事务一致性** 和 **数据页完整性**。

---

### **5. Double Write Buffer 的性能影响**
- **额外的 I/O 负担**
  - 每次写入数据都要先写 `doublewrite buffer`，然后再写入表空间，**导致两次磁盘写入**。
  - 但 **由于 doublewrite buffer 是顺序写**，**影响较小**，不会带来明显的 IOPS 开销。

- **可以通过参数关闭**
  ```ini
  innodb_doublewrite = 0  # 关闭 Double Write Buffer（不推荐）
  ```
  - **通常不建议关闭**，除非使用 **支持原子写入的存储设备**（如 SSD、RAID 控制器）。

---

### **6. 总结**
1. **Double Write Buffer 是 InnoDB 的数据保护机制，防止 Partial Page Write（部分写入失败）**。
2. **通过“先写入 Buffer，再写入磁盘”确保 16KB 数据页的一致性**，避免写入过程崩溃导致的页损坏。
3. **与 Redo Log 互补**：
   - **Redo Log 解决事务恢复问题**（崩溃后可重放事务）。  
   - **Double Write Buffer 解决物理数据页损坏问题**（崩溃后可恢复完整数据页）。  
4. **默认开启，建议保留**，除非 **存储设备支持原子写入**（如 SSD）。  

这样，MySQL 既保证了**数据安全性**，又尽量减少**额外 I/O 负担**！ 🚀



#  性能调优

[#](https://xiaolincoding.com/interview/mysql.html#mysql的explain有什么作用)



## mysql的explain有什么作用？

### **MySQL 的 `EXPLAIN` 作用与解析**  

#### **1. `EXPLAIN` 作用**  
`EXPLAIN` 主要用于**分析 SQL 语句的执行计划**，帮助开发者优化查询。它可以提供以下信息：  

- **查询的执行顺序**（表的访问顺序）
- **索引的使用情况**（是否使用索引，使用哪个索引）
- **SQL 的执行方式**（如全表扫描、索引扫描、范围查询等）
- **查询的成本估算**（影响查询性能的因素）
- **JOIN 连接方式**（查看表之间的连接方式）

---

#### **2. `EXPLAIN` 的基本使用**  
基本语法：
```sql
EXPLAIN SELECT * FROM employees WHERE id = 1001;
```
或  
```sql
EXPLAIN FORMAT=JSON SELECT * FROM employees WHERE id = 1001;
```
其中，`FORMAT=JSON` 可以以 JSON 形式输出更详细的信息。

---

#### **3. `EXPLAIN` 结果字段解析**
执行 `EXPLAIN` 后，会返回多个字段，最重要的字段如下：

| 字段名          | 作用                                                         |
| --------------- | ------------------------------------------------------------ |
| `id`            | 查询的执行顺序，`id` 相同的语句是并行执行，`id` 越大，查询执行越靠后 |
| `select_type`   | 查询类型，如 `SIMPLE`（简单查询）、`PRIMARY`（最外层查询）、`SUBQUERY`（子查询） |
| `table`         | 访问的表名                                                   |
| `partitions`    | 访问的分区（如果使用了分区表）                               |
| `type`          | 访问方式（如 `ALL`、`index`、`range`、`ref`、`const` 等）    |
| `possible_keys` | 查询可能使用的索引                                           |
| `key`           | 实际使用的索引                                               |
| `key_len`       | 索引长度                                                     |
| `ref`           | 与索引进行匹配的列或常量                                     |
| `rows`          | 估算需要扫描的行数（数值越小越好）                           |
| `filtered`      | 服务器估算的匹配数据行的百分比                               |
| `extra`         | 额外的优化信息，如 `Using index`、`Using filesort`、`Using temporary` |

---

#### **4. `type` 字段解析（访问方式，从最优到最差）**

<img src="Java_MySQL/image-20250326104239244.png" alt="image-20250326104239244" style="zoom:50%;" />

`type` 字段表示 SQL 扫描表的方式，性能影响从高到低如下：v

| `type` 值 | 访问方式         | 说明                                  |
| --------- | ---------------- | ------------------------------------- |
| `system`  | 常数查询         | 仅有一行数据的表（系统表）            |
| `const`   | 常量查询         | 通过主键或唯一索引查询                |
| `eq_ref`  | 通过唯一索引连接 | 常见于 `JOIN` 操作，每次查询返回 1 行 |
| `ref`     | 通过非唯一索引   | 通过非唯一索引查找，可能返回多行      |
| `range`   | 范围扫描         | `BETWEEN`、`>`、`<` 这样的范围查询    |
| `index`   | 索引扫描         | 通过索引全表扫描                      |
| `ALL`     | 全表扫描         | 性能最差，尽量避免                    |

**优化目标**：**尽量使用 `const`、`eq_ref` 或 `ref` 访问方式，避免 `ALL`。**

---

#### **5. `extra` 字段解析（额外优化信息）**
`extra` 字段显示 MySQL **优化器对查询的额外处理**，常见值如下：

| `extra` 值          | 说明                      | 优化建议                         |
| ------------------- | ------------------------- | -------------------------------- |
| `Using index`       | 覆盖索引查询              | 效率高，不需要访问表数据         |
| `Using where`       | 需要通过 `WHERE` 过滤数据 | 说明索引没有完全覆盖查询         |
| `Using filesort`    | 需要进行排序              | 考虑添加索引优化排序             |
| `Using temporary`   | 使用了临时表              | 可能导致磁盘 IO，考虑优化 SQL    |
| `Using join buffer` | 需要使用 Join 缓冲区      | 表连接时无索引，可能导致性能问题 |

**优化目标**：避免 `Using filesort` 和 `Using temporary`，尽可能让查询走索引。

<img src="Java_MySQL/image-20250326104312481.png" alt="image-20250326104312481" style="zoom:50%;" />

---

#### **6. `EXPLAIN` 结果分析示例**
##### **示例 1：主键查询**
```sql
EXPLAIN SELECT * FROM employees WHERE id = 1001;
```
返回结果：
| id   | select_type | table     | type  | possible_keys | key     | key_len | ref   | rows | extra       |
| ---- | ----------- | --------- | ----- | ------------- | ------- | ------- | ----- | ---- | ----------- |
| 1    | SIMPLE      | employees | const | PRIMARY       | PRIMARY | 4       | const | 1    | Using index |

**分析**：
- `type = const`，说明主键查询，性能非常高。
- `rows = 1`，说明只需要扫描 1 行数据。
- `extra = Using index`，表示覆盖索引，避免回表，查询优化良好。

---

##### **示例 2：索引范围查询**
```sql
EXPLAIN SELECT * FROM employees WHERE age > 30;
```
返回结果：
| id   | select_type | table     | type  | possible_keys | key     | key_len | ref  | rows | extra       |
| ---- | ----------- | --------- | ----- | ------------- | ------- | ------- | ---- | ---- | ----------- |
| 1    | SIMPLE      | employees | range | idx_age       | idx_age | 4       | NULL | 1500 | Using where |

**分析**：
- `type = range`，使用了索引 `idx_age`，说明 `age` 字段有索引。
- `rows = 1500`，估算扫描 1500 行数据，仍需优化。
- `extra = Using where`，说明仍然需要通过 `WHERE` 进行过滤。

**优化建议**：
- 若 `age` 频繁作为查询条件，可以考虑 **索引优化** 或 **分区表**。

---

##### **示例 3：全表扫描**
```sql
EXPLAIN SELECT * FROM employees WHERE salary * 2 > 10000;
```
返回结果：
| id   | select_type | table     | type | possible_keys | key  | key_len | ref  | rows  | extra       |
| ---- | ----------- | --------- | ---- | ------------- | ---- | ------- | ---- | ----- | ----------- |
| 1    | SIMPLE      | employees | ALL  | NULL          | NULL | NULL    | NULL | 50000 | Using where |

**分析**：
- `type = ALL`，表示全表扫描，性能较差。
- `possible_keys = NULL`，说明 `salary` 字段无索引。
- `extra = Using where`，说明 SQL 需要进行过滤，且不能使用索引。

**优化建议**：
- **避免在 `WHERE` 条件中使用计算**，如 `salary * 2`，应改为：
  
  ```sql
  EXPLAIN SELECT * FROM employees WHERE salary > 5000;
  ```
- **为 `salary` 字段加索引**，提高查询效率。

---

#### **7. 总结**
1. `EXPLAIN` 是 **SQL 执行计划分析工具**，可以查看查询优化情况。
2. **关注 `type` 字段**：
   - `ALL` → **全表扫描，最差**
   - `index` → **索引扫描**
   - `range` → **范围查询**
   - `ref/eq_ref` → **索引连接**
   - `const/system` → **最优**
3. **关注 `extra` 字段**：
   - `Using index` → **索引覆盖，性能好**
   - `Using filesort`、`Using temporary` → **排序、临时表，影响性能**
4. **优化 SQL 方式**：
   - **使用合适的索引**
   - **避免 `WHERE` 条件中使用计算**
   - **优化 `JOIN` 查询，减少回表**

`EXPLAIN` 结合索引优化，能有效提高 MySQL 性能！ 🚀













## 给你张表，发现查询速度很慢，你有那些解决方案

<img src="Java_MySQL/image-20250306174034110.png" alt="image-20250306174034110" style="zoom:50%;" />

在面对 MySQL 查询性能慢的问题时，有许多方面可以考虑优化。以下是一些常见的解决方案和优化思路：

---

### **1. 确保使用索引**

#### **问题分析**：
- 如果查询中涉及的字段没有索引，MySQL 会进行全表扫描，导致查询效率低下。

#### **解决方案**：
- **创建索引**：确保对查询中经常使用的列（如 `WHERE` 子句、`JOIN` 条件和排序字段）创建索引。
  - 例如，查询中经常使用 `user_id` 和 `status` 进行筛选，可以在这两个字段上创建联合索引。
  ```sql
  CREATE INDEX idx_user_status ON table_name(user_id, status);
  ```

- **优化现有索引**：检查是否有多余或冗余的索引，减少不必要的索引，避免影响插入和更新操作的性能。

- **使用覆盖索引**：覆盖索引是指查询中所需的所有列都可以通过索引提供，无需访问表数据行。确保索引包含所有查询需要的字段，避免回表。

---

### **2. 查询优化**

#### **问题分析**：
- 有些查询语句设计不合理，导致执行效率低。常见的情况包括：不合理的 `JOIN`、复杂的子查询、过多的 `GROUP BY` 或 `ORDER BY` 操作。

#### **解决方案**：
- **使用 `EXPLAIN` 分析查询计划**：通过 `EXPLAIN` 查看查询的执行计划，检查是否有全表扫描或者不合适的索引使用。
  ```sql
  EXPLAIN SELECT * FROM table_name WHERE user_id = 1;
  ```

- **避免不必要的子查询**：尽量避免在 `SELECT` 语句中使用嵌套查询，可以考虑通过 `JOIN` 来优化。
  ```sql
  -- 不推荐使用子查询
  SELECT * FROM users WHERE id IN (SELECT user_id FROM orders WHERE status = 'completed');
  
  -- 使用 JOIN 优化
  SELECT users.* FROM users JOIN orders ON users.id = orders.user_id WHERE orders.status = 'completed';
  ```

- **避免使用 `SELECT *`**：仅选择查询中实际需要的字段，避免加载多余的数据。
  ```sql
  SELECT user_id, username FROM users WHERE user_id = 1;
  ```

- **优化 `GROUP BY` 和 `ORDER BY`**：这些操作可能会造成性能瓶颈。考虑是否可以通过索引优化这些操作，或者在业务逻辑上进行调整。

---

### **3. 数据库表结构优化**

#### **问题分析**：
- 表结构设计不合理，字段冗余或数据分布不均，可能影响查询性能。

#### **解决方案**：
- **数据分区（Partitioning）**：如果表的数据量非常大，可以考虑使用表分区，将数据按某个规则（例如时间）进行分区存储，减少每次查询的扫描范围。
  ```sql
  CREATE TABLE orders (
      order_id INT NOT NULL,
      order_date DATE,
      PRIMARY KEY (order_id, order_date)
  ) PARTITION BY RANGE (YEAR(order_date)) (
      PARTITION p0 VALUES LESS THAN (2020),
      PARTITION p1 VALUES LESS THAN (2021),
      PARTITION p2 VALUES LESS THAN (2022)
  );
  ```

- **表拆分**：如果表的数据量特别大，单表查询速度慢，考虑拆分为多个子表，按时间、地域等维度拆分。

- **避免过多的列**：删除冗余字段，避免表中存储大量不常用的数据。

---

### **4. 查询缓存**

#### **问题分析**：
- 如果查询经常返回相同的结果，但数据不频繁变动，查询缓存可能会显著提升查询性能。

#### **解决方案**：
- **启用查询缓存**：在 MySQL 配置文件中启用查询缓存（对于 MySQL 5.7 及之前版本），缓存查询结果，提高相同查询的响应速度。
  ```bash
  query_cache_size = 64M
  query_cache_type = 1
  ```

- **优化缓存策略**：对于频繁更新的表，避免依赖查询缓存，因为缓存会因为表的更新而失效，导致性能下降。

---

### **5. 硬件和配置优化**

#### **问题分析**：
- 查询性能受限于硬件性能或者数据库配置不当时，可以通过优化硬件或配置来提高性能。

#### **解决方案**：
- **增加内存**：增加内存容量，可以提高 MySQL 查询缓存和数据缓存的效果，减少磁盘 IO。
- **调整 InnoDB 参数**：
  - `innodb_buffer_pool_size`：增加 InnoDB 缓冲池的大小，使更多数据能够被缓存。
  - `innodb_log_buffer_size`：调整 InnoDB 的日志缓冲区，避免频繁写入磁盘。
  - `innodb_flush_log_at_trx_commit`：根据应用场景选择合适的日志刷新策略。
  
  ```bash
  innodb_buffer_pool_size = 2G
  innodb_log_buffer_size = 64M
  ```

- **优化硬盘 I/O 性能**：使用更快的 SSD 硬盘，或者将数据库和日志文件分开存储，以提高 I/O 性能。

---

### **6. 使用合适的存储引擎**

#### **问题分析**：
- MySQL 支持多个存储引擎（如 InnoDB、MyISAM、Memory 等）。不同的引擎在性能上有很大的差异。

#### **解决方案**：
- **选择合适的存储引擎**：对于大多数 OLTP（在线事务处理）应用，InnoDB 是首选存储引擎，因为它支持事务、行级锁等特性，适合并发访问。
  - 对于只读的数据，可以考虑使用 MyISAM 引擎，它在某些只读场景下比 InnoDB 更高效。
  
- **启用 InnoDB 的压缩**：对于非常大的数据表，启用 InnoDB 表的压缩特性（`ROW_FORMAT=COMPRESSED`）可以减少磁盘空间的占用并提高查询效率。

---

### **7. 调整查询的并发性**

#### **问题分析**：
- 如果查询涉及多个并发用户，数据库可能会因为并发访问而变慢。

#### **解决方案**：
- **使用连接池**：通过数据库连接池管理连接，减少连接的建立和关闭时间，提高并发处理能力。
  
- **分库分表**：当数据量极大时，可以考虑通过分库分表的方式，将查询分散到不同的数据库和表上，减轻单一数据库的负载。

- **负载均衡**：在集群环境中，使用负载均衡将查询请求分发到多个数据库实例，以提高查询吞吐量。

---

### **总结**

| 优化方法           | 说明                                                         |
| ------------------ | ------------------------------------------------------------ |
| **确保使用索引**   | 对常用的查询字段（`WHERE`、`JOIN`）创建适当的索引，提高查询效率。 |
| **查询优化**       | 使用 `EXPLAIN` 分析查询计划，避免不必要的子查询，选择适当的字段。 |
| **数据表结构优化** | 使用数据分区、拆分大表、避免过多的列来减少表的大小和扫描范围。 |
| **查询缓存**       | 启用查询缓存，特别是在数据不频繁变动的场景下，减少查询时间。 |
| **硬件和配置优化** | 增加内存，调整数据库配置（如 `innodb_buffer_pool_size`），提高性能。 |
| **存储引擎优化**   | 使用 InnoDB 存储引擎，并根据需求调整存储引擎的设置。         |
| **查询并发优化**   | 使用数据库连接池、分库分表和负载均衡来处理高并发查询。       |

通过这些方法，可以逐步分析并解决查询性能慢的问题。







## **MySQL的EXPLAIN是什么？有什么作用？**

`EXPLAIN` 是 MySQL 中的一个非常重要的命令，用于分析 SQL 查询的执行计划。它可以帮助开发人员了解 MySQL 如何执行查询，并指出潜在的性能瓶颈。

#### **作用**：

- **查询优化**：通过 `EXPLAIN` 输出的执行计划，开发人员可以了解 MySQL 选择的执行路径，识别是否使用了索引、是否进行了全表扫描等，从而找出性能优化的空间。
- **理解查询执行过程**：帮助开发人员理解查询如何在 MySQL 内部处理，涉及哪些表、如何连接、使用了哪些索引等。
- **调试性能问题**：当遇到查询性能较慢时，`EXPLAIN` 能帮助定位查询瓶颈，如未使用索引、冗余的排序操作等。

---

### **使用方法**：
`EXPLAIN` 通常在 `SELECT`、`DELETE`、`INSERT` 和 `UPDATE` 查询语句前使用，示例如下：

```sql
EXPLAIN SELECT * FROM orders WHERE user_id = 1;
```

或者使用 `EXPLAIN` 和 `ANALYZE` 组合以查看更详细的执行计划及实际执行时间：

```sql
EXPLAIN ANALYZE SELECT * FROM orders WHERE user_id = 1;
```

---

### **EXPLAIN 输出字段解释**：

1. **id**：查询的标识符。对于联合查询来说，不同的查询会有不同的 id。id 较小的查询会先执行。
2. **select_type**：查询的类型，常见类型包括：
   - `SIMPLE`：简单查询，不涉及子查询或联合查询。
   - `PRIMARY`：主查询。
   - `UNION`：用于 UNION 操作。
   - `SUBQUERY`：子查询。
3. **table**：该行数据对应的表。
4. **type**：连接类型，表示 MySQL 用来连接表的方式。常见类型包括：
   - `ALL`：全表扫描，最慢，表示没有使用索引。
   - `index`：使用索引扫描，但返回的行是索引中的行，而不是数据表。
   - `range`：范围扫描，通常用于带有 `BETWEEN`、`<`、`>` 等条件的查询。
   - `ref`：非唯一索引扫描，返回匹配某个单独值的所有行。
   - `eq_ref`：对于唯一索引，针对每一行返回最多一个匹配项，效率较高。
   - `const`：表中的某些值能通过常数查询得出，最快。
5. **possible_keys**：查询优化器可能会用到的索引。
6. **key**：实际使用的索引。
7. **key_len**：实际使用索引的长度。若该值较小，可能表示 MySQL 没有使用复合索引的最优前缀。
8. **ref**：显示与查询的某个列相匹配的列值，通常是常数或者列名。
9. **rows**：MySQL 估算需要扫描的行数，行数越少，查询越高效。
10. **Extra**：提供额外的执行信息，常见的值有：
    - `Using where`：表明在查询中有 `WHERE` 过滤条件。
    - `Using index`：表示查询仅通过索引进行，不需要访问表数据。
    - `Using temporary`：表示查询需要使用临时表，可能影响性能。
    - `Using filesort`：表示查询需要排序操作，可能影响性能。

---

### **EXPLAIN 输出实例**：

假设有以下查询：

```sql
EXPLAIN SELECT * FROM orders WHERE user_id = 1;
```

可能得到如下的执行计划：

| id   | select_type | table  | type | possible_keys | key         | key_len | ref   | rows | Extra       |
| ---- | ----------- | ------ | ---- | ------------- | ----------- | ------- | ----- | ---- | ----------- |
| 1    | SIMPLE      | orders | ref  | user_id_idx   | user_id_idx | 4       | const | 100  | Using where |

**解释**：
- `id = 1`：这是一个简单查询。
- `select_type = SIMPLE`：这不是一个子查询或联合查询。
- `table = orders`：查询的表是 `orders`。
- `type = ref`：使用了索引扫描，查询效率较高。
- `possible_keys = user_id_idx`：优化器考虑过的索引是 `user_id_idx`。
- `key = user_id_idx`：实际使用的索引是 `user_id_idx`。
- `key_len = 4`：使用的索引长度是 4 字节。
- `ref = const`：该查询通过常量 `user_id = 1` 来匹配索引。
- `rows = 100`：MySQL 估算大约需要扫描 100 行。
- `Extra = Using where`：查询使用了 `WHERE` 子句进行过滤。

---

### **总结**：

`EXPLAIN` 是 MySQL 中用来分析 SQL 查询执行计划的强大工具，它能够帮助开发人员诊断查询性能问题，优化查询语句。通过分析查询执行计划中的各个字段，开发人员可以决定是否需要优化索引、调整查询逻辑或对表进行结构优化。







## 查询优化器，优化语法树

### MySQL 优化语法树的方式  

MySQL 的查询优化器（Query Optimizer）在执行 SQL 语句之前，会先解析 SQL 语法，并构建 **语法树（Parse Tree）**，然后再进行 **逻辑优化** 和 **物理优化**，最终生成 **执行计划（Execution Plan）**。其主要流程如下：  

1. **SQL 解析（Parsing）**  
   - MySQL 解析 SQL 语句并构建 **语法树（Parse Tree）**，检查语法是否正确。  
   - 例如，`SELECT * FROM users WHERE age > 20`，MySQL 解析后形成一个结构化的树表示。  

2. **查询重写（Query Rewriting）**  
   - MySQL 会进行等价变换，比如优化 `OR` 条件为 `UNION`，或者消除不必要的 `DISTINCT`。  

3. **查询优化（Query Optimization）**  
   - **基于代价的优化（CBO，Cost-Based Optimization）**：MySQL 通过统计信息（如索引、表的行数等）计算不同执行方式的代价，并选择代价最低的执行计划。  
   - **基于规则的优化（RBO，Rule-Based Optimization）**：包括谓词下推、索引选择、表连接顺序优化等。  

4. **生成执行计划（Execution Plan）**  
   - MySQL 选择最优的执行方式并最终执行。  

---

### 如何查看 MySQL 的执行计划并进行优化？  

在 MySQL 中，我们可以使用 **`EXPLAIN`** 和 **`SHOW PROFILE`** 来查看 SQL 的执行计划和性能数据。  

#### 1. `EXPLAIN`（分析执行计划）
```sql
EXPLAIN SELECT * FROM users WHERE age > 20;
```
- **type**：访问类型，如 `ALL`（全表扫描）、`INDEX`（索引扫描）、`RANGE`（索引范围扫描）。  
- **possible_keys**：可能使用的索引。  
- **key**：实际使用的索引。  
- **rows**：预计扫描的行数，越少越好。  
- **extra**：额外优化信息，如 `Using index`、`Using filesort`（需要排序）。  

**优化方向：**
- 如果 `type = ALL`，考虑添加索引，避免全表扫描。  
- 如果 `extra` 中有 `Using filesort`，考虑优化 `ORDER BY`，避免额外排序。  

#### 2. `SHOW PROFILE`（分析 SQL 执行时间）
```sql
SET profiling = 1;
SELECT * FROM users WHERE age > 20;
SHOW PROFILES;
```
- 可以查看 SQL 在 **解析、优化、执行** 各阶段的耗时，找出瓶颈。  

#### 3. `SHOW STATUS`（查看慢查询情况）
```sql
SHOW SESSION STATUS LIKE 'Handler_read%';
```
- `Handler_read_rnd_next` 值高，说明可能有 **全表扫描**，需要优化索引。  

---

### 其他 MySQL 优化方法  

1. **索引优化**：
   - 使用 **覆盖索引**（`INDEX (col1, col2)`）。
   - 避免 `SELECT *`，只查询必要字段（**减少回表**）。
   - 避免 `LIKE '%xx%'`，使用 **全文索引（FULLTEXT）**。  

2. **SQL 语句优化**：
   - 使用 **EXISTS 代替 IN**，减少子查询开销。  
   - 避免 `ORDER BY RAND()` 影响性能，可以用 `LIMIT + OFFSET` 或者 **预先随机排序的 ID 列**。  

3. **表结构优化**：
   - **分库分表**：数据量过大时，考虑 **分库分表** 方案。  
   - **分区表**：使用 MySQL 的 **RANGE** 或 **HASH 分区** 优化查询效率。  

---

### 总结  
1. MySQL 先解析 SQL 语法树，再进行查询优化，最终执行计划。  
2. `EXPLAIN` 分析执行计划，避免 **全表扫描** 和 **临时表**。  
3. `SHOW PROFILE` 和 `SHOW STATUS` 可分析 SQL 执行性能，找出瓶颈。  
4. **索引优化**、**SQL 语句优化** 和 **表结构优化** 可以提高查询效率。  

如果贵公司有特定的优化场景，可以分享一下，我可以结合实际案例进行分析优化！ 😊







# 架构

<img src="Java_MySQL/image-20250306174442780.png" alt="image-20250306174442780" style="zoom:50%;" />

## **MySQL主从复制是什么**

MySQL 主从复制是一种常见的数据库复制机制，它允许将主数据库（Master）中的数据实时地同步到从数据库（Slave）。通过主从复制，多个从数据库可以复制主数据库的所有或部分数据，实现数据的冗余备份、高可用性和负载均衡。

在主从复制中，所有对主库的写操作都会同步到从库，这样从库可以作为主库的备份，或者在读操作中分担一部分负载。

---

### **主从复制的工作原理**

<img src="Java_MySQL/image-20250326104831975.png" alt="image-20250326104831975" style="zoom:50%;" />

MySQL 主从复制基于异步的方式工作，具体步骤如下：

1. **写入操作到主库**：
   - 客户端对主库执行写操作（如 `INSERT`、`UPDATE`、`DELETE` 等），主库会将这些操作记录到 **二进制日志（binlog）** 中。

2. **从库请求主库的二进制日志**：
   - 从库通过 **IO线程** 连接到主库，并请求获取主库的二进制日志（binlog）文件，开始从主库接收日志。

3. **主库传输日志到从库**：
   - 主库将二进制日志文件传送给从库，传输过程是实时的。主库会将日志文件按顺序分配给从库。

4. **从库应用日志**：
   - 从库的 **SQL线程** 从主库获取到日志后，将日志中的写操作（如插入、更新、删除）应用到自己的数据表中。此过程通常会根据日志的顺序进行。

5. **同步与延迟**：
   - 一般来说，主从复制是异步的，这意味着从库的更新可能会比主库稍有延迟。如果从库应用日志时遇到性能问题，可能会出现延迟。
   - <img src="Java_MySQL/image-20250326104909440.png" alt="image-20250326104909440" style="zoom:50%;" />

---

### **主从复制的常见配置**

1. **配置主库**：
   - 打开主库的二进制日志：
     ```ini
     [mysqld]
     log-bin=mysql-bin
     server-id=1  # 唯一的服务器ID
     ```
   - 重启 MySQL 服务使配置生效。

2. **创建复制账号**：
   - 在主库中创建一个专门用于复制的账户：
     ```sql
     CREATE USER 'replica_user'@'%' IDENTIFIED BY 'password';
     GRANT REPLICATION SLAVE ON *.* TO 'replica_user'@'%';
     FLUSH PRIVILEGES;
     ```
   
3. **配置从库**：
   - 在从库上配置服务器 ID，确保唯一：
     ```ini
     [mysqld]
     server-id=2  # 唯一的服务器ID
     ```
   - 设置从库连接到主库并开始复制：
     ```sql
     CHANGE MASTER TO
     MASTER_HOST='master_host',      -- 主库 IP 或主机名
     MASTER_USER='replica_user',     -- 主库复制账户
     MASTER_PASSWORD='password',    -- 主库复制账户的密码
     MASTER_LOG_FILE='mysql-bin.000001',  -- 主库的二进制日志文件名
     MASTER_LOG_POS= 107;           -- 主库日志的起始位置
     START SLAVE;                   -- 启动复制
     ```

4. **检查主从复制状态**：
   - 在从库上执行以下命令检查复制状态：
     ```sql
     SHOW SLAVE STATUS\G
     ```
   - 如果 `Slave_IO_Running` 和 `Slave_SQL_Running` 的状态都是 `Yes`，表示主从复制正常工作。

---

### **主从复制的优缺点**

#### **优点**：
1. **数据冗余与备份**：从库可以作为主库的实时备份，避免主库数据丢失。
2. **负载均衡**：通过在从库上执行只读查询，可以分担主库的读取压力，提高系统的查询性能。
3. **高可用性**：若主库出现故障，可以将从库提升为主库，确保服务的持续运行。
4. **扩展性**：通过增加更多的从库，可以提高系统的扩展性和处理能力。

#### **缺点**：
1. **延迟问题**：由于复制是异步进行的，从库的更新会有一定的延迟，可能导致读取的数据与主库的数据不一致。
2. **复杂性**：主从复制的配置和管理较为复杂，需要确保主库和从库的同步与健康状态。
3. **故障恢复**：如果主库的数据发生损坏，从库也会同步错误的数据，可能导致数据丢失或不一致。

---

### **主从复制常见问题**

1. **复制延迟**：
   - 由于主从复制是异步的，从库可能会滞后于主库。这可能是由于从库的硬件性能不够、网络延迟或主库的写入压力过大导致的。

2. **数据不一致**：
   - 如果主库发生崩溃或其他故障，可能会导致主从复制的中断，从库和主库的数据不一致。解决方案包括 GTID（全局事务标识符）复制和定期进行一致性检查。

3. **复制中断**：
   - 如果从库无法读取主库的二进制日志，复制会中断。可以通过修复复制错误（如通过跳过错误的事务）来恢复复制。

4. **主库不可用时的切换问题**：
   - 在主库故障时，需要人工干预将一个从库提升为主库。这可以通过 **MHA（MySQL High Availability）** 或 **Percona XtraDB Cluster** 等工具自动化。

---

### **总结**

MySQL 主从复制是提高数据库性能、可用性和扩展性的重要技术。它通过将主库的数据同步到多个从库，提供了数据备份、负载均衡和高可用性支持。在实施主从复制时，务必关注复制延迟、数据一致性和故障恢复策略，确保系统稳定性和可靠性。









## **主从延迟是什么，都有什么处理方法？**

**强制走主库方案**：对于大事务或资源密集型操作，直接在主库上执行，避免从库的额外延迟。



**主从延迟**（Replication Lag）指的是在 MySQL 主从复制环境中，从库的数据更新滞后于主库的现象。由于主库的写操作需要通过网络和从库的复制机制传输到从库，而这个过程可能会出现延迟，导致从库的数据比主库稍微落后一些。

延迟的出现可能会影响系统的一致性和实时性，特别是在从库处理大量读取请求时，从库上的数据可能不是最新的。

---

### **主从延迟的原因**

1. **主库负载过高**：
   - 主库的写操作过于频繁，或者执行复杂的查询操作，可能导致二进制日志的生成和传输速度跟不上。

2. **从库的硬件性能不足**：
   - 如果从库的硬件配置不够强大，无法迅速处理来自主库的二进制日志数据，可能会导致应用日志到数据表的延迟。

3. **网络延迟或带宽问题**：
   - 主库和从库之间的网络带宽不足或存在较大的网络延迟时，从库接收到主库的日志信息会变得缓慢。

4. **IO线程和SQL线程的处理速度问题**：
   - 从库的 IO 线程用于从主库拉取二进制日志，而 SQL 线程负责应用这些日志。如果这两个线程在从库上工作较慢，也会导致延迟。

5. **事务处理较多**：
   - 大量并发的写操作，尤其是包含大量数据修改的事务，会导致二进制日志量增大，从库可能会因为数据量过大而无法及时同步。

6. **长时间锁定**：
   - 主库和从库在执行事务时，可能会长时间持有锁，尤其是在涉及复杂更新操作时，锁等待可能会导致延迟。

---

### **如何处理主从延迟**

#### 1. **优化主库性能**

   - **减少写操作的数量**：减少不必要的写操作，优化应用程序的写入频率。
   - **提高主库的性能**：通过优化主库的硬件配置（如增加内存、提高磁盘速度）来提升写操作的速度，确保主库能够高效地生成二进制日志。

#### 2. **优化从库性能**

   - **增加从库硬件性能**：提升从库的硬件配置，如增加 CPU 核心、提升内存和磁盘性能等，使得从库可以更快地处理主库传输过来的日志。
   - **调整从库的 MySQL 配置**：
     - 可以调整 `innodb_flush_log_at_trx_commit` 等参数，优化写入性能。
     - 增加 `read_buffer_size`、`read_rnd_buffer_size` 等参数，提高从库查询的性能。
   - **使用多线程复制**：从 MySQL 5.6 开始，MySQL 支持基于 GTID（全局事务标识符）的多线程复制。通过设置 `slave_parallel_workers` 参数，增加并发复制线程，提升从库的日志应用速度。

#### 3. **网络优化**

   - **提高网络带宽**：增加主库与从库之间的网络带宽，减少网络延迟，提高数据传输速度。
   - **降低网络延迟**：将主库和从库部署在物理位置接近的地方，或者选择低延迟的网络传输技术。

#### 4. **优化从库的日志处理**

   - **减少事务的提交时间**：优化从库的事务处理，避免长时间运行的事务，以减少复制过程中的阻塞。
   - **定期清理数据**：定期清理不必要的日志和数据，减少从库的负担，提高复制性能。

#### 5. **提高从库的并行处理能力**

   - 在有多个从库的环境中，可以使用 **半同步复制**（Semi-Synchronous Replication）来减少延迟。半同步复制是指主库在提交事务时，等待至少一个从库确认事务已接收并写入日志。

#### 6. **使用延迟监控和告警**

   - 使用工具如 **Percona Monitoring and Management (PMM)**、**Prometheus** 等进行延迟监控，及时发现延迟的增长并采取措施。
   - 配置告警机制，当延迟超过设定阈值时，自动报警，方便及时处理。

#### 7. **启用GTID和自动故障转移**

   - **GTID（全局事务标识符）** 可以帮助更好地管理复制过程。启用 GTID 后，即使主从复制中断，恢复过程会更简单。
   - **自动故障转移**：如果延迟严重，可以使用自动故障转移机制将从库提升为主库，恢复系统的正常运行。

#### 8. **避免大批量数据修改**

   - 执行批量插入、更新或删除时，要考虑是否对系统的性能产生影响。尽量避免单个事务涉及大量的数据修改，分批次进行操作。

---

### **总结**

主从延迟是 MySQL 主从复制中常见的问题，可能会影响数据的实时性和系统的整体性能。其原因通常与主库负载、从库性能、网络延迟等因素相关。通过优化主库和从库的性能、增加并发复制、优化事务处理以及网络环境等方法，可以有效减少主从延迟，确保主从复制系统的高效运行。









## **分表和分库是什么？有什么用有什么区别？**

<img src="Java_MySQL/image-20250326105235168.png" alt="image-20250326105235168" style="zoom:50%;" />

<img src="Java_MySQL/image-20250326105222217.png" alt="image-20250326105222217" style="zoom:50%;" />

**分表**和**分库**是数据库在高并发、大数据量情况下，常用的两种优化手段。它们的目的是为了提高数据库的性能、可扩展性以及系统的可维护性。通过将数据分布到多个表或库中，可以有效避免单表或单库因数据量过大而导致的性能瓶颈。

---

### **分表（Sharding）**

**分表**是指将一个大表分成多个小表，数据根据一定的规则（如主键、范围、哈希等）分布到不同的表中。每个表中存储数据的一部分，表之间没有关系，只是逻辑上的划分。

#### **分表的目的和作用**：
1. **提高查询性能**：通过分散数据，减少单表的存储量，降低查询时的IO压力。
2. **提高写入性能**：每个表的数据量减少，写入时不会对单个表产生过多的压力。
3. **避免表锁**：通过分散表的负载，可以减少锁的争用，提高并发性能。

#### **分表的常见方式**：
1. **水平分表（Horizontal Sharding）**：
   - 通过将数据按行分布到不同的表中，每个表结构相同，但每个表的数据是原表的一部分。
   - 例如：将一个用户表按用户ID分成多个表（`user_1`, `user_2`, `user_3` 等）。
   
2. **垂直分表（Vertical Sharding）**：
   - 通过将表的列分散到多个表中，一个表存储部分字段，另一个表存储另外的字段。
   - 例如：将一个包含用户基本信息和用户订单信息的表分成两个表，一个存储用户基本信息，另一个存储订单信息。

#### **分表的挑战**：
- **复杂的查询**：涉及跨表查询时需要额外的逻辑来处理数据，可能增加查询的复杂性。
- **数据迁移问题**：如果分表策略变化（如重新分配数据），需要额外的迁移工作。
- **分表规则设计**：选择合适的分表策略至关重要，错误的分表方式可能导致数据不均匀分布。

---

### **分库（Database Sharding）**

**分库**是将数据按照某种规则分布到多个数据库实例中，而不仅仅是分布在不同的表中。每个库通常包含一个或多个表，数据库的数量会随着数据量的增加而增加。

#### **分库的目的和作用**：
1. **提高可扩展性**：随着业务的增长，单个数据库实例的容量和性能会受限，通过分库可以水平扩展数据库，避免单点故障。
2. **减轻单个数据库的压力**：分布到不同的数据库实例中，减少单个数据库的压力。
3. **提高可用性**：可以将数据分布到不同的物理服务器上，提供更高的容灾能力。

#### **分库的常见方式**：
1. **水平分库（Horizontal Sharding）**：
   - 数据根据某个字段（如用户ID）分布到不同的数据库实例中，每个数据库存储部分数据。
   - 例如：将用户表按照用户ID分布到不同的数据库（`db_1`, `db_2`, `db_3` 等）。
   
2. **垂直分库（Vertical Sharding）**：
   - 将不同功能的数据存储在不同的数据库中，例如将用户表存储在一个数据库，订单表存储在另一个数据库。

#### **分库的挑战**：
- **跨库查询困难**：涉及多个数据库的查询需要额外的处理逻辑，查询复杂性增加。
- **事务管理**：分库后，跨库事务的处理会变得更加复杂，需要额外的分布式事务管理方案。
- **数据一致性**：多个数据库的分布可能导致数据一致性问题，尤其是在高并发情况下。

---

### **分表与分库的区别**

| **特性**       | **分表**                                                 | **分库**                                           |
| -------------- | -------------------------------------------------------- | -------------------------------------------------- |
| **数据分布**   | 将数据分散到多个表中，通常在同一个数据库中               | 将数据分散到多个数据库中，通常跨多个物理机器       |
| **应用场景**   | 适用于数据量过大，且单库处理能力达到瓶颈                 | 适用于数据量大，单数据库硬件资源不足或需要扩展     |
| **查询复杂度** | 查询需要跨多个表时会增加复杂性                           | 查询涉及跨库时的复杂度会更高，尤其是事务管理       |
| **扩展性**     | 分表能有效扩展数据库的读写性能，但只能在单个数据库上扩展 | 分库能够实现水平扩展，跨多个数据库分担负载         |
| **维护成本**   | 需要考虑表之间的数据一致性，分表策略需要合理设计         | 需要额外管理多个数据库实例，跨库操作的维护成本较高 |

---

### **分表与分库的结合使用**

在实际应用中，分表和分库通常是结合使用的。分库和分表可以共同解决大规模数据存储和访问的问题。具体的方式是：首先根据某些规则（如用户ID）对数据进行分表，接着再将这些分表分布到不同的数据库中，这种方式可以充分利用分库和分表的优势。

#### **分库分表示例**：
- 用户数据根据用户ID进行分表（水平分表），每个表的数据量较小。然后，将这些分表数据按需分布到多个数据库实例中。
  - `db_1.user_1`, `db_1.user_2`, `db_2.user_1`, `db_2.user_2`

---

### **总结**

- **分表**主要用于在同一个数据库中划分数据，避免单表数据量过大而导致性能瓶颈。
- **分库**则是通过将数据分布到多个数据库实例中，解决单数据库无法扩展的问题。
- 分库和分表可以结合使用，以实现高效的水平扩展，并提高系统的性能和可扩展性。在设计分库分表策略时，需要综合考虑数据的访问方式、查询频率、数据一致性等因素。



# **`INTERVAL` 关键字介绍**
在 SQL 中，`INTERVAL` 关键字用于 **对日期/时间数据进行加减操作**，可以用于 `DATE`、`DATETIME`、`TIMESTAMP` 类型的数据。

语法：
```sql
date_column + INTERVAL N unit
date_column - INTERVAL N unit
```
- `N` 是数值，表示时间跨度（多少天、小时、分钟等）。
- `unit` 是时间单位，例如：
  - `SECOND`（秒）
  - `MINUTE`（分钟）
  - `HOUR`（小时）
  - `DAY`（天）
  - `MONTH`（月）
  - `YEAR`（年）

---

### **常见示例**
#### **1. 日期加减**
**示例：** 获取 `2024-03-25` **的前一天和后一天**
```sql
SELECT '2024-03-25' + INTERVAL 1 DAY;  -- 结果: 2024-03-26
SELECT '2024-03-25' - INTERVAL 1 DAY;  -- 结果: 2024-03-24
```
---

#### **2. 计算前 7 天的数据**
**示例：** 查询 `Weather` 表中过去 7 天的数据
```sql
SELECT * FROM Weather
WHERE recordDate >= CURDATE() - INTERVAL 7 DAY;
```
- `CURDATE()` 获取当前日期
- `CURDATE() - INTERVAL 7 DAY` 计算 7 天前的日期
- **查询过去 7 天的数据**

---

#### **3. 计算过去 3 个月的数据**
**示例：** 查询过去 3 个月的数据：
```sql
SELECT * FROM Orders
WHERE order_date >= CURDATE() - INTERVAL 3 MONTH;
```
---

#### **4. 提取特定时间**
**示例：** 查询最近 30 天内的数据
```sql
SELECT * FROM Sales
WHERE sale_date BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE();
```
- **`BETWEEN`** 用于查询一个范围的数据
- `CURDATE() - INTERVAL 30 DAY` 计算 30 天前的日期
- `CURDATE()` 是今天

---

### **`INTERVAL` 在 `JOIN` 语句中的应用**
在 **`JOIN` 语句** 里，`INTERVAL` 常用于连接具有日期关系的数据，例如：
```sql
SELECT w1.id
FROM Weather w1
JOIN Weather w2 
ON w1.recordDate = w2.recordDate + INTERVAL 1 DAY
WHERE w1.temperature > w2.temperature;
```
解释：
1. `w2.recordDate + INTERVAL 1 DAY` 计算 **`w2` 的下一天**。
2. `ON w1.recordDate = w2.recordDate + INTERVAL 1 DAY` 让 `w1` 和 `w2` 匹配，即 **`w1` 是 `w2` 的后一天**。
3. `WHERE w1.temperature > w2.temperature` 过滤出 **温度比前一天高的记录**。

---

### **总结**
`INTERVAL` 是 SQL 里非常重要的日期计算工具，常用于：
✅ **计算时间范围**（过去 7 天、过去 3 个月等）  
✅ **计算日期之间的关系**（前一天、后一天）  
✅ **在 `JOIN` 中用于时间匹配**  

你可以试着在自己的 SQL 查询里多用 `INTERVAL`，熟悉它的用法！ 🚀



# 题目

## 对事务约束模式

<img src="Java_MySQL/image-20250320154521767.png" alt="image-20250320154521767" style="zoom:33%;" />

### **正确答案：A. `SET TRANSACTION`**

---

### **解析**

在 SQL 中，**事务（Transaction）** 是一组操作的集合，通常需要满足 **ACID**（原子性、一致性、隔离性、持久性）特性。而 **事务的约束模式** 主要是指 **事务隔离级别（Isolation Level）**，用来控制并发事务间的数据可见性。

#### **✅ A. `SET TRANSACTION`**
- **`SET TRANSACTION` 语句用于设置当前事务的隔离级别**，即 **事务的约束模式**，常见的 SQL 语法如下：
  ```sql
  SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
  ```
- 可选的 **隔离级别**：
  - `READ UNCOMMITTED`（读未提交）
  - `READ COMMITTED`（读已提交）
  - `REPEATABLE READ`（可重复读）
  - `SERIALIZABLE`（可串行化）

因此，**正确答案是 A：`SET TRANSACTION`**。

---

### **其他选项解析**
#### **❌ B. `SET CONSTRAINTS`**
- `SET CONSTRAINTS` 语句用于 **启用或延迟外键约束**，与事务的约束模式（隔离级别）无关。
- 例如：
  ```sql
  SET CONSTRAINTS ALL IMMEDIATE;
  ```
  这个语句表示 **所有的外键约束立即生效**。

#### **❌ C. `SERIALIZABLE`**
- `SERIALIZABLE` **不是一个独立的 SQL 语句**，它是 **事务的最高隔离级别**，可以通过 `SET TRANSACTION` 语句来设置：
  
  ```sql
  SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
  ```
- 但 `SERIALIZABLE` **不能单独用作 SQL 语句**，所以它不是正确答案。

#### **❌ D. `IMMEDIATE`**

- `IMMEDIATE` 也不是一个独立的 SQL 语句，它通常在 `SET CONSTRAINTS` 语句中使用，用于控制约束的执行方式：
  
  ```sql
  SET CONSTRAINTS ALL IMMEDIATE;
  ```
- 但它 **不能用于设置事务的隔离级别**，因此不是正确答案。

---

### **总结**
✅ **正确答案：A. `SET TRANSACTION`**（用于设置事务的隔离级别）。  
❌ `SET CONSTRAINTS`、`SERIALIZABLE` 和 `IMMEDIATE` 都不是用于设置事务约束模式的正确 SQL 语句。







## 跨多个数据源的查询

![image-20250320154649634](Java_MySQL/image-20250320154649634.png)

### **正确答案：B**

---

### **解析**
跨多个数据源的查询处理通常涉及 **分布式查询** 或 **联邦查询**（Federated Query），它允许查询来自不同数据库、存储系统的数据，并进行连接、聚合等操作。

#### **✅ A. 不同数据源能够支持不同的查询功能**
- **正确**，因为不同数据源（如 MySQL、PostgreSQL、MongoDB、Elasticsearch）支持的 SQL 功能不一样。
- 例如：
  - **MySQL** 和 **PostgreSQL** 都支持标准 SQL 查询，但 PostgreSQL 还支持 **窗口函数** 和 **递归查询**。
  - **MongoDB** 使用 NoSQL，查询方式与 SQL 数据库不同，依赖 **聚合管道（Aggregation Pipeline）** 进行复杂查询。
  - **Elasticsearch** 主要用于全文搜索，支持 DSL（Domain-Specific Language）查询，而不是标准 SQL。

#### **❌ B. 如果数据源是支持 SQL 的数据库，那么无法在数据源上执行连接或聚集等运算**
- **错误**，因为 **SQL 数据库本身就支持连接（JOIN）和聚集（GROUP BY, SUM, COUNT）**，这些操作可以直接在数据源上执行，而不一定要在分布式查询层面完成。
- **实际上，很多分布式查询优化策略会优先在数据源端执行连接和聚集，以减少数据传输量**，提高查询效率。例如：
  ```sql
  SELECT dept.name, COUNT(emp.id) 
  FROM employees emp 
  JOIN departments dept ON emp.dept_id = dept.id
  GROUP BY dept.name;
  ```
  这个 SQL 语句在支持 SQL 的数据库（如 MySQL、PostgreSQL）中执行时，连接和聚集都是在 **数据源层面** 完成的。

#### **✅ C. 可以使用布隆过滤器这种采用位图的概率数据结构来计算半连接结果的有效值**
- **正确**，布隆过滤器（Bloom Filter）是一种高效的 **概率数据结构**，常用于 **减少分布式查询的通信开销**，特别是在 **半连接（Semi-Join）** 操作中。
- 半连接的作用：
  - 例如，两个分布在不同数据源的表 `A(id, name)` 和 `B(id, salary)`，当我们只需要 `A.id` 存在于 `B.id` 的记录，可以用 **布隆过滤器** 来减少 `B` 传输给 `A` 的数据量：
    ```sql
    SELECT A.*
    FROM A
    WHERE A.id IN (SELECT id FROM B);
    ```
  - 具体流程：
    1. **在 B 端构造布隆过滤器**，存储所有 `B.id`。
    2. **将布隆过滤器发送给 A 端**。
    3. **A 端使用布隆过滤器快速筛选可能匹配的 `id`**，然后再执行查询。
    4. **最终只传输符合条件的数据**，减少网络开销。

#### **✅ D. 分布式查询优化主要可以分为**
- **正确**，分布式查询优化主要包括：
  1. **将数据的位置记录为数据的物理性质**  
     - 例如，将不同数据存放在不同的数据库分片（shard）或节点上，并记录数据分布的元数据。
  2. **跟踪运算符的执行位置**  
     - 例如，确定 `JOIN` 应该在数据源执行，还是拉取到中央节点执行。
  3. **采用半连接运算**  
     - 例如，使用 **半连接（Semi-Join）** 或 **布隆过滤器** 来减少数据传输量，提高查询效率。

---

### **总结**
✅ **正确答案：B**，因为 **SQL 数据库可以在数据源上执行 JOIN 和聚集运算**，这一说法是错误的。  
✔ A、C、D 都是关于 **分布式查询处理** 的正确描述。







## sql



<img src="Java_MySQL/image-20250320155109987.png" alt="image-20250320155109987" style="zoom:33%;" />



### **正确答案：D**（`DISTINCT P1.name, P1.price` 和 `P1.name <> P2.name`）

---

### **题目解析**
我们希望查询 **所有价格相同但名称不同的商品对**。

给定 SQL 结构：
```sql
SELECT ①
FROM PRODUCT P1, PRODUCT P2
WHERE P1.price = P2.price
AND ②
```
需要填充 `①` 和 `②` 使查询结果符合要求。

---

### **分析选项**
| 选项  | `①`（SELECT）                | `②`（WHERE）         | 影响                       |
| ----- | ---------------------------- | -------------------- | -------------------------- |
| **A** | `P1.name, P1.price`          | `P1.name != P2.name` | ✅ 可行，但可能有重复数据   |
| **B** | `P1.name, P1.price`          | `P1.name == P2.name` | ❌ 错误，会把自己和自己匹配 |
| **C** | `P1.name, P1.price`          | `P1.name <> P2.name` | ✅ 可行，但可能有重复数据   |
| **D** | `DISTINCT P1.name, P1.price` | `P1.name <> P2.name` | ✅ **最优解，去重避免重复** |

---

### **为什么选 D？**
- `WHERE P1.price = P2.price` 让相同价格的商品匹配。
- `AND P1.name <> P2.name` 避免匹配到自身（如 `P1.name = "A"` 时 `P2.name` 也为 `"A"`）。
- **`DISTINCT` 去重**，避免相同的组合重复出现（例如 `(A, B)` 和 `(B, A)`）。

---

### **最终 SQL**
```sql
SELECT DISTINCT P1.name, P1.price
FROM PRODUCT P1, PRODUCT P2
WHERE P1.price = P2.price
AND P1.name <> P2.name;
```
**✅ D 选项最优！**]









## [1581. 进店却未进行过交易的顾客](https://leetcode.cn/problems/customer-who-visited-but-did-not-make-any-transactions/)

https://leetcode.cn/problems/customer-who-visited-but-did-not-make-any-transactions/?envType=study-plan-v2&envId=sql-free-50

### **思路分析**
我们需要找到 **到过购物中心但未进行交易的顾客**，并计算这些顾客的 **未交易次数**。题目给出了两个表：

- `Visits`：包含 `visit_id` 和 `customer_id`，表示某个顾客的到访记录。
- `Transactions`：包含 `visit_id`，表示某次访问是否发生了交易。

**解题步骤如下**：
1. **找出所有未发生交易的 `visit_id`**  
   - 通过 `LEFT JOIN` 连接 `Visits` 和 `Transactions`，让所有 `Visits` 的数据都出现。
   - 交易过的 `visit_id` 在 `Transactions` 表中有匹配的 `visit_id`，否则 `transaction_id` 为空。
   - 过滤 `transaction_id IS NULL`，即 **没有交易的 visit 记录**。

2. **按 `customer_id` 进行分组并统计未交易次数**  
   - 统计 `customer_id` 对应的 `visit_id` 数量，即 **该顾客未交易的次数**。

---

### **SQL 代码**
```sql
SELECT v.customer_id, COUNT(v.visit_id) AS count_no_trans
FROM Visits v
LEFT JOIN Transactions t ON v.visit_id = t.visit_id
WHERE t.transaction_id IS NULL
GROUP BY v.customer_id;
```

---

### **思路讲解**
- `LEFT JOIN Transactions t ON v.visit_id = t.visit_id`：
  - 这样 `Visits` 表中的所有 `visit_id` 都会出现。
  - 若 `Transactions` 表没有该 `visit_id`，则 `t.transaction_id` 为空。
  
- `WHERE t.transaction_id IS NULL`：
  - 只保留 `transaction_id` 为空的行，即 **那些没有发生交易的 visit 记录**。

- `GROUP BY v.customer_id`：
  - 以 `customer_id` 分组，计算 **未交易的 visit_id 记录数**。

- `COUNT(v.visit_id) AS count_no_trans`：
  - 统计 `visit_id` 出现的次数，即 **该顾客未交易的次数**。

---

### **示例执行过程**
#### **原始表**
| visit_id | customer_id |
| -------- | ----------- |
| 1        | 23          |
| 2        | 9           |
| 4        | 30          |
| 5        | 54          |
| 6        | 96          |
| 7        | 54          |
| 8        | 54          |

| transaction_id | visit_id | amount |
| -------------- | -------- | ------ |
| 2              | 5        | 310    |
| 3              | 5        | 300    |
| 9              | 5        | 200    |
| 12             | 1        | 910    |
| 13             | 2        | 970    |

#### **JOIN 结果**
| visit_id | customer_id | transaction_id |
| -------- | ----------- | -------------- |
| 1        | 23          | 12             |
| 2        | 9           | 13             |
| 4        | 30          | NULL           |
| 5        | 54          | 2              |
| 5        | 54          | 3              |
| 5        | 54          | 9              |
| 6        | 96          | NULL           |
| 7        | 54          | NULL           |
| 8        | 54          | NULL           |

#### **过滤 `transaction_id IS NULL`**
| visit_id | customer_id |
| -------- | ----------- |
| 4        | 30          |
| 6        | 96          |
| 7        | 54          |
| 8        | 54          |

#### **按 `customer_id` 统计**
| customer_id | count_no_trans |
| ----------- | -------------- |
| 30          | 1              |
| 96          | 1              |
| 54          | 2              |

---

### **时间复杂度分析**
- `LEFT JOIN`：O(N)（假设 `Visits` 和 `Transactions` 有索引，连接成本接近 O(N)）
- `WHERE t.transaction_id IS NULL`：O(N)
- `GROUP BY customer_id`：O(N)

**总体时间复杂度** ≈ **O(N)**，适用于大数据量查询。

---

### **总结**
- `LEFT JOIN` 用于保留所有访问记录。
- `WHERE t.transaction_id IS NULL` 过滤出未交易的记录。
- `GROUP BY` 和 `COUNT()` 统计未交易次数。

这个解法简洁高效，是处理 **找出未交易记录** 这类问题的标准 SQL 方案。







## [197. 上升的温度](https://leetcode.cn/problems/rising-temperature/)

### **解题思路**
这道题的关键在于：
1. **比较当前日期和前一天的温度**  
   - 需要找到 **昨天的日期** 并进行比较。
2. **如果当前日期的温度高于昨天的温度，就返回当前日期的 `id`**。

### **解法**
我们可以使用 **自连接（Self Join）** 来让表中的数据与自身进行匹配：
- 设 `w1` 代表当前日期的数据。
- 设 `w2` 代表昨天的数据。
- 通过 `w1.recordDate = w2.recordDate + INTERVAL 1 DAY` 关联前一天的温度信息。
- 只保留 `w1.temperature > w2.temperature` 的记录，即比昨天温度高的日期。

---

### **SQL 代码**
```sql
SELECT w1.id
FROM Weather w1
JOIN Weather w2 
ON w1.recordDate = w2.recordDate + INTERVAL 1 DAY
WHERE w1.temperature > w2.temperature;
```

---

### **代码解析**
1. `JOIN Weather w2 ON w1.recordDate = w2.recordDate + INTERVAL 1 DAY`
   - 让 `w1` 代表当前日期
   - 让 `w2` 代表 **前一天（`recordDate - 1`）** 的数据
   - `INTERVAL 1 DAY` 作用是让 `w2.recordDate` 向前推一天，使其匹配 `w1`
2. `WHERE w1.temperature > w2.temperature`
   - 过滤出 **比昨天温度高的日期**
3. 只 `SELECT w1.id`
   - 只返回满足条件的日期的 `id` 值。

---

### **示例执行**
假设 `Weather` 表数据如下：
| id   | recordDate | Temperature |
| ---- | ---------- | ----------- |
| 1    | 2015-01-01 | 10          |
| 2    | 2015-01-02 | 25          |
| 3    | 2015-01-03 | 20          |
| 4    | 2015-01-04 | 30          |

查询过程：
- `2015-01-02` (`25℃`) 比 `2015-01-01` (`10℃`) 高，返回 `id = 2`
- `2015-01-03` (`20℃`) 比 `2015-01-02` (`25℃`) 低，不返回
- `2015-01-04` (`30℃`) 比 `2015-01-03` (`20℃`) 高，返回 `id = 4`

最终输出：
```sql
+----+
| id |
+----+
| 2  |
| 4  |
+----+
```

---

### **复杂度分析**
- **时间复杂度：O(n²)**  
  - 由于 `JOIN` 需要两次遍历 `Weather` 表，所以理论上是 O(n²) 复杂度。
  - 但如果 `recordDate` **有索引**，查询可以优化到接近 O(n)。
- **空间复杂度：O(1)**  
  - 仅使用了基本的 SQL 操作，没有额外的空间开销。

---

### **优化方案**
如果 `recordDate` **是连续的**，可以使用 **窗口函数（`LAG()`）**：
```sql
SELECT id
FROM (
    SELECT id, temperature, recordDate,
           LAG(temperature) OVER (ORDER BY recordDate) AS prev_temp
    FROM Weather
) t
WHERE temperature > prev_temp;
```
- `LAG(temperature) OVER (ORDER BY recordDate)` 让 SQL 直接获取 **前一天的温度**，省去 `JOIN` 操作，提高性能。

如果数据量大，且数据库支持 **窗口函数**（如 MySQL 8.0+，PostgreSQL），这个优化方案会更高效！ 🚀









## [1661. 每台机器的进程平均运行时间](https://leetcode.cn/problems/average-time-of-process-per-machine/)

### **解题思路**
我们需要计算每台 `machine_id` 的 **平均进程运行时间**，即：
\[
$$
\text{processing time} = \frac{\sum (\text{end timestamp} - \text{start timestamp})}{\text{进程总数}}
$$
\]
由于 `start` 和 `end` 记录在同一张表 `Activity` 中，我们可以：
1. **使用 `JOIN`** 将 `start` 和 `end` 记录配对（按 `machine_id` 和 `process_id` 匹配）。
2. **计算每个进程的运行时间**（`end.timestamp - start.timestamp`）。
3. **按 `machine_id` 分组** 计算平均耗时（`AVG()`）。

---

### **SQL 代码**
```sql
SELECT 
    a.machine_id, 
    ROUND(AVG(b.timestamp - a.timestamp), 3) AS processing_time
FROM Activity a
JOIN Activity b 
ON a.machine_id = b.machine_id 
AND a.process_id = b.process_id
AND a.activity_type = 'start'
AND b.activity_type = 'end'
GROUP BY a.machine_id;
```

---

### **代码解析**
1. **`JOIN` 连接 `Activity` 表自身**：
   - `a` 表：筛选 `activity_type = 'start'` 的记录（进程开始时间）。
   - `b` 表：筛选 `activity_type = 'end'` 的记录（进程结束时间）。
   - 通过 `machine_id` 和 `process_id` 匹配，使 `a` 和 `b` 形成 **(start, end) 配对**。

2. **计算每个进程的运行时间**：
   - `b.timestamp - a.timestamp` 计算每个进程的运行时间。

3. **按 `machine_id` 进行 `GROUP BY` 分组**：
   - `AVG(b.timestamp - a.timestamp)` 计算 **每台机器的平均运行时间**。

4. **四舍五入 `ROUND(..., 3)`**：
   - 结果保留 **3 位小数**。

---

### **执行示例**
#### **输入**
```sql
Activity
+------------+------------+---------------+-----------+
| machine_id | process_id | activity_type | timestamp |
+------------+------------+---------------+-----------+
| 0          | 0          | start         | 0.712     |
| 0          | 0          | end           | 1.520     |
| 0          | 1          | start         | 3.140     |
| 0          | 1          | end           | 4.120     |
| 1          | 0          | start         | 0.550     |
| 1          | 0          | end           | 1.550     |
| 1          | 1          | start         | 0.430     |
| 1          | 1          | end           | 1.420     |
| 2          | 0          | start         | 4.100     |
| 2          | 0          | end           | 4.512     |
| 2          | 1          | start         | 2.500     |
| 2          | 1          | end           | 5.000     |
+------------+------------+---------------+-----------+
```
#### **输出**
```sql
+------------+-----------------+
| machine_id | processing_time |
+------------+-----------------+
| 0          | 0.894           |
| 1          | 0.995           |
| 2          | 1.456           |
+------------+-----------------+
```

---

### **复杂度分析**
- **`JOIN` 操作**：O(N)（所有行两两匹配）
- **`AVG()` 计算**：O(N)
- **总复杂度**：O(N)

这是一种 **高效的 SQL 解决方案**，在数据量较大时也能保持良好的性能！ 🚀





## [577. 员工奖金](https://leetcode.cn/problems/employee-bonus/)

你可以使用 **LEFT JOIN** 来确保所有员工都包含在结果中，并用 **WHERE** 过滤符合条件的员工。  

### **SQL 代码**
```sql
SELECT e.name, b.bonus
FROM Employee e
LEFT JOIN Bonus b ON e.empId = b.empId
WHERE b.bonus < 1000 OR b.bonus IS NULL;
```

### **解析**
1. **LEFT JOIN**：  
   - 连接 `Employee` 和 `Bonus` 表，确保所有 `Employee` 记录都在结果集中，即使 `Bonus` 表中没有对应的 `empId` 记录。
   
2. **过滤条件**：
   - `b.bonus < 1000`：筛选奖金小于 `1000` 的员工。
   - `b.bonus IS NULL`：筛选没有奖金的员工（因为 `LEFT JOIN` 可能导致 `NULL`）。

### **示例数据分析**
| empId | name | bonus |
| ----- | ---- | ----- |
| 3     | Brad | NULL  |
| 1     | John | NULL  |
| 2     | Dan  | 500   |

结果符合题目要求！ 🚀









## [1280. 学生们参加各科测试的次数 ☹️难](https://leetcode.cn/problems/students-and-examinations/)

你可以使用 **CROSS JOIN** 生成所有学生与所有科目的组合，然后 **LEFT JOIN** `Examinations` 表统计考试次数。

### **SQL 代码**
```sql
SELECT s.student_id, s.student_name, sub.subject_name, 
       COUNT(e.student_id) AS attended_exams
FROM Students s
CROSS JOIN Subjects sub
LEFT JOIN Examinations e 
ON s.student_id = e.student_id AND sub.subject_name = e.subject_name
GROUP BY s.student_id, s.student_name, sub.subject_name
ORDER BY s.student_id, sub.subject_name;
```

### **解析**
1. **CROSS JOIN**：
   - 生成所有学生与所有科目的组合，确保每位学生都有所有科目的记录，即使他没有参加考试。

2. **LEFT JOIN**：
   - 连接 `Examinations` 表，匹配 `student_id` 和 `subject_name`，获取考试次数。

3. **COUNT(e.student_id)**：
   - 统计每个 `(student_id, subject_name)` 组合的考试次数，如果没有匹配，则计数为 `0`。

4. **GROUP BY**：
   - 按 `student_id` 和 `subject_name` 进行分组，计算每个学生每个科目的考试次数。

5. **ORDER BY**：
   - 按 `student_id` 和 `subject_name` 排序，确保结果符合要求。

### **示例数据分析**
| student_id | student_name | subject_name | attended_exams |
| ---------- | ------------ | ------------ | -------------- |
| 1          | Alice        | Math         | 3              |
| 1          | Alice        | Physics      | 2              |
| 1          | Alice        | Programming  | 1              |
| 2          | Bob          | Math         | 1              |
| 2          | Bob          | Physics      | 0              |
| 2          | Bob          | Programming  | 1              |
| 6          | Alex         | Math         | 0              |
| 6          | Alex         | Physics      | 0              |
| 6          | Alex         | Programming  | 0              |
| 13         | John         | Math         | 1              |
| 13         | John         | Physics      | 1              |
| 13         | John         | Programming  | 1              |

🚀 这样就能正确计算出每个学生每门科目的考试次数了！



## 5名下属的经理



https://leetcode.cn/problems/managers-with-at-least-5-direct-reports/

你的 SQL 语句存在以下几个问题：  

### **问题分析**
1. **COUNT() 不能直接用在 `WHERE` 子句**  
   - `COUNT(e1.id) >= 5` 需要在 `HAVING` 子句中，而不是 `WHERE` 子句。

2. **多表连接时，不需要限制 `department`**  
   - 你误用了 `e1.department = e2.department`，它会导致只有相同部门的员工才会被计数，而题目没有要求部门相同。

3. **`GROUP BY` 需要按照 `e1.id` 分组**  
   - 统计每个经理的直接下属数量时，需要按 `e1.id` 进行 `GROUP BY`。

---

### **正确 SQL 语句**
```sql
SELECT e1.name
FROM Employee e1
JOIN Employee e2
ON e1.id = e2.managerId
GROUP BY e1.id, e1.name
HAVING COUNT(e2.id) >= 5;
```

---

### **解析**
1. **`JOIN Employee e2`**：
   - 把 `Employee` 表连接自身，使 `e2.managerId = e1.id`，即找到所有 `e1` 作为经理的员工 `e2`。

2. **`GROUP BY e1.id, e1.name`**：
   - 按 `e1.id` 进行分组，计算每个经理的直接下属数量。

3. **`HAVING COUNT(e2.id) >= 5`**：
   - 统计 `e1` 作为经理时的 `e2` 人数，筛选出下属数大于等于 5 的经理。

---

### **示例数据分析**
| id   | name  | department | managerId |
| ---- | ----- | ---------- | --------- |
| 101  | John  | A          | NULL      |
| 102  | Dan   | A          | 101       |
| 103  | James | A          | 101       |
| 104  | Amy   | A          | 101       |
| 105  | Anne  | A          | 101       |
| 106  | Ron   | B          | 101       |

- `John (101)` 的 `managerId` 为 `NULL`，是最高层领导。
- `John` 直接管理了 `5` 个人：`Dan、James、Amy、Anne、Ron`。

最终返回：
| name |
| ---- |
| John |

🚀 **这样就能正确找出至少有 5 名直接下属的经理！**

## [1633. 各赛事的用户注册率](https://leetcode.cn/problems/percentage-of-users-attended-a-contest/)

你的 SQL 代码存在 **两个关键问题**：

---

### **❌ 问题 1：`COUNT(u.user_id)` 计算方式错误**
你在 `COUNT(u.user_id)` 里计算的是 **整个 `Users` 表的总用户数**，但你是 `LEFT JOIN Register` 的，会导致 **重复计算用户数**。

🔹 **正确方式**：`COUNT(DISTINCT u.user_id)`  
- 计算 **`Users` 表中唯一的用户数量**，确保分母是所有用户的总数，而不是重复的 `Users` 记录。

---

### **❌ 问题 2：`GROUP BY r.contest_id` 可能导致 `NULL` 数据**
- `Register` 表可能 **没有某些 `contest_id` 的数据**，那么 `LEFT JOIN` 后 `r.contest_id` 可能是 `NULL`。
- 这样 `GROUP BY r.contest_id` 可能会导致部分数据丢失。

🔹 **解决方法**：
- 只对 `Register` 进行 `GROUP BY`，计算每个 `contest_id` 的注册人数。
- `Users` 总数在整个查询范围内计算，不需要 `JOIN`。

---

### ✅ **优化后的 SQL**
```sql
SELECT 
    r.contest_id,  
    ROUND((COUNT(DISTINCT r.user_id) / (SELECT COUNT(*) FROM Users)) * 100, 2) AS percentage
FROM Register r
GROUP BY r.contest_id
ORDER BY percentage DESC, contest_id ASC;
```

---

### **🔍 关键优化点**
1. **修正分母的计算** ✅
   - `(SELECT COUNT(*) FROM Users)` 计算 `Users` 表中**所有用户的总数**，不会受到 `JOIN` 影响。
   - 这样不会重复计算 `user_id`。

2. **修正 `GROUP BY` 逻辑** ✅
   - 只对 `Register` 表进行 `GROUP BY`，计算 `contest_id` 的注册用户数。

3. **确保 `ORDER BY` 正确** ✅
   - **`percentage DESC`**（按注册率降序）
   - **`contest_id ASC`**（注册率相同时按赛事 ID 升序）

---

### **🆚 复杂度对比**
| SQL 方案                              | 复杂度     | 是否优化           |
| ------------------------------------- | ---------- | ------------------ |
| **错误 `JOIN` + `COUNT(u.user_id)`**  | `O(N * M)` | ❌ 易超时、错误计算 |
| **优化 `COUNT(DISTINCT) + GROUP BY`** | `O(N + M)` | ✅ 高效、准确       |

这样优化后，查询不会超时，并且能正确计算每个赛事的注册率！🚀



## [1211. 查询结果的质量和占比](https://leetcode.cn/problems/queries-quality-and-percentage/)





```sql
# Write your MySQL query statement below
select query_name,
  round(AVG(rating/position),2)  as quality,
  round(
    (SUM(CASE WHEN rating < 3 THEN 1 ELSE 0 END))/(count(*))*100
    ,2)  as poor_query_percentage
from Queries 
group by query_name
```









## [1193. 每月交易 I](https://leetcode.cn/problems/monthly-transactions-i/)

我们可以先通过 `DATE_FORMAT` 函数提取交易月份，然后按月份和国家分组，使用聚合函数统计各项指标。

例如，你可以这样写：

```sql
SELECT 
  DATE_FORMAT(trans_date, '%Y-%m') AS month,
  country,
  COUNT(*) AS trans_count,
  SUM(state = 'approved') AS approved_count,
  SUM(amount) AS trans_total_amount,
  SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM Transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country;
```

### **解析：**

1. **月份提取**  
   - 使用 `DATE_FORMAT(trans_date, '%Y-%m')` 将交易日期格式化为 `"YYYY-MM"`，例如 `2018-12`、`2019-01`。

2. **按月份和国家分组**  
   - `GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country` 将数据按照月份和国家进行分组。

3. **统计总交易数和总金额**  
   - `COUNT(*)` 统计每组的总交易数，  
   - `SUM(amount)` 统计每组的总金额。

4. **统计已批准交易**  
   - `SUM(state = 'approved')`：在 MySQL 中布尔表达式 `state = 'approved'` 若为真会被计算为 `1`，这样可以直接统计已批准交易的数量；  
   - `SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END)`：统计已批准交易的金额。

这样，每个月和每个国家的交易数和金额（包括已批准的统计）就可以计算出来。



当你使用两个字段进行 `GROUP BY`（这里是 `month` 和 `country`）时，查询会将结果按照这两个字段的组合进行分组统计。让我解释一下这个查询的结果会是什么样子：

### 查询功能说明：
这个查询从 `Transactions` 表中统计以下信息，并按月份和国家分组：
1. 每月每国的交易总数 (`trans_count`)
2. 每月每国的已批准交易数 (`approved_count`)
3. 每月每国的交易总金额 (`trans_total_amount`)
4. 每月每国的已批准交易总金额 (`approved_total_amount`)

### 结果示例：
假设原始数据如下：
```
trans_date    | country | state    | amount
--------------|---------|----------|-------
2023-01-01    | US      | approved | 100
2023-01-02    | US      | declined | 200
2023-01-03    | US      | approved | 150
2023-01-01    | CN      | approved | 50
2023-02-01    | US      | approved | 300
2023-01-15    | CN      | declined | 100
```

查询结果会是：
```
month    | country | trans_count | approved_count | trans_total_amount | approved_total_amount
---------|---------|-------------|-----------------|--------------------|-----------------------
2023-01  | US      | 3           | 2               | 450 (100+200+150)   | 250 (100+150)
2023-01  | CN      | 2           | 1               | 150 (50+100)        | 50
2023-02  | US      | 1           | 1               | 300                 | 300
```

### 关键点：
1. 分组层级：先按月份分组，然后在每个月内再按国家分组
2. 计算方式：
   - `count(*)` 计算每组内的总行数
   - `SUM(state = 'approved')` 计算每组内状态为 'approved' 的行数
   - `SUM(amount)` 计算每组内所有交易金额总和
   - `SUM(CASE WHEN...END)` 只计算已批准交易的金额总和

3. 如果某个月份-国家组合没有数据，则该组合不会出现在结果中（不会显示零值行）

这种双重分组在分析跨国业务的月度表现时非常有用，可以同时看到时间和地理维度的分布情况。





























# 面试题目

## 设计一个 **KV数据库**

设计一个 **Key-Value（K-V）数据库** 需要考虑存储、索引、查询、并发控制、持久化等多个方面。下面是一个完整的 K-V 数据库设计方案，包括核心组件和实现细节。

---

### **1. 需求分析**
- **基本功能**
  - `Put(key, value)`：存储键值对
  - `Get(key)`：查询键值对
  - `Delete(key)`：删除键值对
  - `Update(key, value)`：更新键值对
- **高级特性**
  - **持久化存储**（如 WAL + SSTable、LSM Tree）
  - **索引机制**（哈希索引、B+树、跳表等）
  - **缓存优化**（如 LRU 缓存）
  - **分布式架构**（Raft/Zookeeper 一致性协议）
  - **事务支持**（ACID）

---

### **2. 存储引擎**
K-V 数据库的核心是存储引擎，主要有两种方案：
1. **基于 Hash Table（Redis 类似）**
   - 适用于 **内存型** K-V 数据库，查询速度快。
   - 但不适合大规模存储，因为哈希索引无法高效处理范围查询。

2. **基于 LSM-Tree（RocksDB、LevelDB）**
   - 适用于 **磁盘型** K-V 数据库，写入快，适合高吞吐场景。
   - LSM-Tree 采用 **WAL（Write-Ahead Log）+ SSTable** 存储，数据写入后先写日志，再异步合并到磁盘文件。
   - 适合大规模数据存储，能有效利用磁盘。

> **选型建议：**
> - **高性能缓存数据库** → 选择基于哈希表的存储（如 Redis）。
> - **大规模存储、磁盘优化** → 选择基于 LSM-Tree 的存储（如 RocksDB）。

---

### **3. 索引设计**
索引是提升查询效率的关键，常见索引方式：
1. **哈希索引**
   - 适用于 **快速查找单个 Key** 的场景（如 Redis）。
   - 但不支持范围查询，哈希冲突可能影响性能。

2. **B+ 树索引**
   - 适用于 **范围查询** 和 **磁盘存储**，数据库（如 MySQL InnoDB）广泛使用。
   - 但是写入时需要维护树结构，写入性能比 LSM-Tree 略低。

3. **跳表（SkipList）**
   - 适用于 **有序存储 + 高并发**（如 Redis Sorted Set）。
   - 在内存中表现优越，查询性能接近 B+ 树，但更易实现。

4. **LSM-Tree**
   - 适用于 **大规模数据存储**（如 LevelDB、RocksDB）。
   - 通过 **MemTable + SSTable** 结构，支持高吞吐量写入，并通过 Compaction 机制优化查询。

> **选型建议：**
> - **高吞吐写入（日志型）** → LSM-Tree
> - **快速单点查询** → 哈希索引
> - **有序查询** → B+ 树或跳表

---

### **4. 事务与一致性**
如果需要支持事务（ACID），可以采用：
- **WAL（Write-Ahead Logging）+ MVCC（多版本控制）**
- **两阶段提交（2PC）** / **三阶段提交（3PC）**（分布式事务）
- **Raft / Paxos 一致性协议**（分布式共识）

> **示例：LSM-Tree + WAL 事务**
> - **写入时** 先写 WAL 以确保数据安全，再写入 MemTable（内存）。
> - **查询时** 先查 MemTable，再查 SSTable，确保数据最新。
> - **崩溃恢复** 时，读取 WAL 重放数据，恢复一致性。

---

### **5. 缓存优化**
为了提升访问性能，可以在前端增加缓存层：
1. **LRU Cache（Redis）**
   - **热点数据** 存储在 LRU 缓存中，减少磁盘 IO。
2. **Bloom Filter**
   - 预判 Key 是否存在，减少磁盘查询开销。
3. **Read Through / Write Through 缓存**
   - 让数据库和缓存协同工作，避免缓存不一致。

> **示例：缓存层优化**
> - 查询时：**先查缓存 → 缓存未命中 → 查数据库 → 写回缓存**
> - 写入时：**更新数据库 → 同步更新缓存**

---

### **6. 分布式设计**
单机 K-V 数据库有存储瓶颈，可采用 **分布式架构**：
1. **数据分片（Sharding）**
   - 按 **哈希** 或 **范围** 拆分 Key 到不同的节点上。
2. **主从复制（Master-Slave）**
   - 采用 **Leader-Follower** 结构，Leader 负责写入，Follower 负责读取。
3. **一致性协议（Raft / Paxos）**
   - 确保多节点数据一致性，避免脑裂问题。

> **示例：分布式 K-V 存储**
> - **写操作**：先写主节点，主节点同步给从节点（异步 / 强一致）。
> - **读操作**：可从主节点或从节点查询，提升吞吐量。

---

### **7. API 设计**
设计简洁的 API 方便调用：
```java
interface KeyValueStore {
    void put(String key, String value);
    String get(String key);
    void delete(String key);
}
```
> **实现方式**
> - 采用 **HashMap** + **持久化存储**（如 RocksDB）。
> - 结合 **缓存优化**，提高查询性能。

---

### **8. 示例代码**
一个简单的 **内存 K-V 存储** 示例：
```java
import java.util.concurrent.ConcurrentHashMap;

public class SimpleKVStore {
    private ConcurrentHashMap<String, String> store = new ConcurrentHashMap<>();

    public void put(String key, String value) {
        store.put(key, value);
    }

    public String get(String key) {
        return store.get(key);
    }

    public void delete(String key) {
        store.remove(key);
    }

    public static void main(String[] args) {
        SimpleKVStore kv = new SimpleKVStore();
        kv.put("name", "Alice");
        System.out.println(kv.get("name"));  // 输出: Alice
        kv.delete("name");
        System.out.println(kv.get("name"));  // 输出: null
    }
}
```
> 这个实现只是 **内存版 K-V 存储**，实际应用中需要持久化、索引优化、分布式设计等。

---

### **9. 总结**
| 组件         | 方案                                      |
| ------------ | ----------------------------------------- |
| **存储引擎** | LSM-Tree（RocksDB）或 Hash Table（Redis） |
| **索引**     | 哈希索引、B+ 树、跳表                     |
| **缓存**     | LRU Cache + Bloom Filter                  |
| **事务**     | WAL + MVCC 或 Raft 一致性协议             |
| **分布式**   | 分片 + 主从复制 + Raft                    |

> **最终架构：**
> - **小型数据库（单机）**：基于 HashMap + 文件存储
> - **中型数据库（持久化）**：LSM-Tree + WAL + B+ 树
> - **大型数据库（分布式）**：Raft + Sharding + 分布式一致性

这样，一个高性能、可扩展的 **K-V 数据库** 设计就完成了！ 🚀









# 自适应哈希索引（AHI）

### MySQL InnoDB 现在还有自适应哈希索引吗？

是的，**MySQL InnoDB 引擎目前仍然支持“自适应哈希索引”（Adaptive Hash Index, AHI）**，但它在一些版本中已经被默认关闭或逐步弱化。

------

#### ✅ 自适应哈希索引（AHI）简介：

InnoDB 会**自动监控访问模式**，如果某些 B+ 树页被频繁以相同方式访问，就会在内存中为这部分数据构建 **hash 表**，提高查询效率。

- 自适应哈希索引是 InnoDB 的一种优化手段，用来自动地将**频繁访问的 B+ 树页的部分内容建立哈希索引**，以加速基于等值查询的访问。
- 它并不是用户可控的索引，而是 InnoDB 自动检测热点页生成的内存结构。
- 哈希索引存储在 **Buffer Pool** 中，不占磁盘空间。

------

#### ⚙️ 是否启用 AHI（取决于版本和配置）

| MySQL 版本 | 默认是否启用 AHI | 控制方式                                |
| ---------- | ---------------- | --------------------------------------- |
| MySQL 5.7  | ✅ 启用           | `innodb_adaptive_hash_index=ON`         |
| MySQL 8.0  | ❌ 默认关闭       | 同上，但通常建议保持关闭                |
| Percona    | ✅/❌ 依赖配置     | Percona 在某些版本强化了 AHI 的控制能力 |

------

#### 🚫 为什么 MySQL 8.0 开始弱化 AHI？

- AHI 的**并发性能不好**：在高并发情况下，哈希索引结构存在**锁争用问题（latch contention）**。
- 随着 MySQL 8.0 优化器和 InnoDB 本身性能的提升，**AHI 带来的收益下降**。
- 更现代的缓存机制、索引策略以及性能指标分析方法降低了对 AHI 的依赖。

------

#### 🔍 查看当前是否启用 AHI

```sql
SHOW VARIABLES LIKE 'innodb_adaptive_hash_index';
```

------

#### 🧠 小结：

| 方面         | 状态                             |
| ------------ | -------------------------------- |
| 是否仍存在   | ✅ 是，仍存在                     |
| 是否推荐开启 | ❌ 一般不推荐                     |
| 默认是否开启 | ❌（MySQL 8.0 起默认关闭）        |
| 是否会被移除 | ❓ 暂无明确计划，但趋势是逐步淡化 |

------

需要我帮你分析你当前的 MySQL 是否适合开启 AHI 吗？







# `DROP TABLE` 和 `DELETE FROM`

`DROP TABLE` 和 `DELETE FROM` 是 SQL 语句，用于处理数据库中的表和数据，但它们的功能和影响有本质的区别。

```sql
-- 删除所有数据，保留表结构
DELETE FROM users;

-- 删除部分数据
DELETE FROM users WHERE age < 18;

-- 删除表，数据 + 表结构都没了
DROP TABLE users;

```

### **1. `DROP TABLE`**

- **定义：** `DROP TABLE` 语句用于**删除整个表**。
- **作用：** 它不仅删除表中的所有数据，还会**删除表的结构（定义）、索引、约束（如主键、外键）、触发器以及与该表相关的所有元数据**。
- **类型：** 属于 **DDL (Data Definition Language)** 语句，即数据定义语言，用于定义和管理数据库的结构。
- **可回滚性：** 通常情况下，`DROP TABLE` 是**不可回滚**的。一旦执行，表及其所有相关对象就彻底从数据库中消失了，除非有备份，否则无法恢复。
- **自增列：** 如果表中有自增列（如 `AUTO_INCREMENT`），删除表后，自增计数器会被重置。
- **性能：** 执行速度通常很快，因为它直接删除整个对象，而不是逐行删除数据。

**示例：**

SQL

```
DROP TABLE Customers;
```

这条语句会彻底删除名为 `Customers` 的表，包括其中的所有数据和表定义。

### **2. `DELETE FROM`**

- **定义：** `DELETE FROM` 语句用于**删除表中的行（数据）**。
- **作用：** 它只删除表中的数据，而**保留表的结构、索引、约束等**。表本身依然存在，只是里面的数据被移除了（根据 `WHERE` 子句决定删除哪些行）。
- **类型：** 属于 **DML (Data Manipulation Language)** 语句，即数据操作语言，用于操作数据库中的数据。
- **可回滚性：** `DELETE FROM` 通常是**可回滚**的。因为它是一个 DML 语句，会参与事务，如果执行在事务中，可以通过 `ROLLBACK` 命令撤销删除操作。
- **自增列：** 删除数据后，自增列的计数器**不会重置**。新插入的数据会接着之前最大的自增值继续递增。
- **性能：** 执行速度相对较慢，特别是当删除大量数据时，因为它需要逐行检查和删除数据。

**示例：**

SQL

```
DELETE FROM Customers WHERE CustomerID = 101;
```

这条语句会删除 `Customers` 表中 `CustomerID` 为 101 的那一行数据，但表结构保持不变。

SQL

```
DELETE FROM Customers;
```

这条语句会删除 `Customers` 表中的所有数据，但表的结构仍然存在。

**总结表格：**

| **特性**     | **DROP TABLE**       | **DELETE FROM**                      |
| ------------ | -------------------- | ------------------------------------ |
| **操作对象** | 整个表（结构和数据） | 表中的数据行                         |
| **保留结构** | 否                   | 是                                   |
| **DDL/DML**  | DDL (数据定义语言)   | DML (数据操作语言)                   |
| **可回滚性** | 通常不可回滚         | 可回滚（在事务中）                   |
| **自增列**   | 重置                 | 不重置                               |
| **性能**     | 快（删除整个对象）   | 相对慢（逐行删除）                   |
| **使用场景** | 不再需要某个表时     | 需要清除部分或全部数据但保留表结构时 |

在实际使用中，选择哪个语句取决于你的具体需求。如果你想彻底移除一个表，就用 `DROP TABLE`；如果你只是想删除表中的数据，而保留表的定义以便将来使用，就用 `DELETE FROM` (或者 `TRUNCATE TABLE`，它也是删除所有数据但比 `DELETE FROM` 更快且不可回滚)。





# SQL 语句大全

SQL 提供了多种语法结构来操作数据：

- 数据定义语言（表结构管理）（DDL，Data Definition Language）：

  ```sql
  CREATE TABLE users (id INT, name VARCHAR(50));
  ```

- 数据操作语言（DML，Data Manipulation Language）：

  ```sql
  INSERT INTO users VALUES (1, 'Alice');
  SELECT * FROM users;
  ```

- 数据控制语言（DCL，Data Control Language）：

  ```sql
  GRANT SELECT ON users TO 'user1';
  ```

- 事务控制语言（TCL，Transaction Control Language）：

  ```sql
  BEGIN;
  UPDATE users SET name = 'Bob' WHERE id = 1;
  COMMIT;
  ```

这些语句大部分都可以在 MySQL 中直接使用。

## 一、数据操作类（DML）

### 1️⃣ 插入数据（`INSERT`）

```sql
-- 插入完整一行
INSERT INTO users (id, name, age) VALUES (1, 'Tom', 25);

-- 插入多行
INSERT INTO users (id, name, age) VALUES (2, 'Jerry', 22), (3, 'Alice', 30);
```

✅ **场景**：新增数据
⚠️ **注意**：字段顺序必须匹配；避免主键冲突

### 2️⃣ 条件插入或更新（`INSERT ... ON DUPLICATE KEY UPDATE`）

```sql
INSERT INTO users (id, name) VALUES (1, 'Tom')
ON DUPLICATE KEY UPDATE name = 'Tom2';
```

✅ **场景**：主键冲突时更新（Upsert）
🚫 **MySQL 特有**，其他数据库不支持

### 3️⃣ 删除数据（`DELETE` / `TRUNCATE` / `DROP`）

```sql
-- 删除部分数据
DELETE FROM users WHERE age < 18;

-- 清空整张表数据（不触发触发器）
TRUNCATE TABLE users;

-- 删除表结构（不可恢复）
DROP TABLE users;
```

✅ **DELETE 适合复杂条件**；`TRUNCATE` 更快但无事务

### 4️⃣ 更新数据（`UPDATE`）

```sql
UPDATE users SET age = age + 1 WHERE id = 3;
```

✅ **支持多列更新、子查询、连接更新**
⚠️ 注意 WHERE 条件防止全表更新

## 二、数据查询类（`SELECT`）

### 1️⃣ 基础查询

```sql
SELECT name, age FROM users WHERE age > 18;
```

### 2️⃣ 分组聚合

```sql
SELECT department, COUNT(*) AS total FROM employees GROUP BY department;
```

### 3️⃣ 排序 & 分页

```sql
SELECT * FROM users ORDER BY age DESC LIMIT 10 OFFSET 20;
```

✅ `LIMIT` 用于分页，适合 Web API 接口

### 4️⃣ 连接查询（JOIN）

```sql
-- INNER JOIN
SELECT u.name, o.amount
FROM users u
JOIN orders o ON u.id = o.user_id;

-- LEFT JOIN
SELECT u.name, o.amount
FROM users u
LEFT JOIN orders o ON u.id = o.user_id;
```





## 三、表结构管理（DDL）

### 1️⃣ 创建表

```sql
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50),
  age INT
);
```

### 2️⃣ 修改表结构（`ALTER`）

```sql
ALTER TABLE users ADD COLUMN email VARCHAR(100);
ALTER TABLE users MODIFY age TINYINT;
ALTER TABLE users DROP COLUMN email;
```

------

### 3️⃣ 重命名或复制表

```sql
RENAME TABLE users TO users_backup;

CREATE TABLE new_users AS SELECT * FROM users WHERE age > 18;
```

------

## 🧩 四、索引与约束管理

### 1️⃣ 添加主键、唯一约束

```sql
ALTER TABLE users ADD CONSTRAINT pk_users PRIMARY KEY (id);
ALTER TABLE users ADD UNIQUE (name);
```

### 2️⃣ 添加/删除索引

```sql
CREATE INDEX idx_name ON users(name);
DROP INDEX idx_name ON users;
```

------

## 五、事务控制（ACID）

```sql
START TRANSACTION;

UPDATE accounts SET balance = balance - 100 WHERE id = 1;
UPDATE accounts SET balance = balance + 100 WHERE id = 2;

COMMIT;  -- 或 ROLLBACK;
```

✅ **事务必须配合 InnoDB 使用**
⚠️ 注意死锁场景与行锁粒度控制



常见事务控制语句（TCL）：

| 语句                          | 作用                   |
| ----------------------------- | ---------------------- |
| `BEGIN` / `START TRANSACTION` | 开始一个事务           |
| `COMMIT`                      | 提交事务，永久保存修改 |
| `ROLLBACK`                    | 回滚事务，撤销修改     |
| `SAVEPOINT`                   | 设置保存点             |
| `ROLLBACK TO`                 | 回滚到某个保存点       |
| `SET TRANSACTION`             | 设置事务隔离级别       |













## 六、锁控制（适用于并发业务）

### 1️⃣ 行级锁

```sql
SELECT * FROM accounts WHERE id = 1 FOR UPDATE;
```

✅ 通常用于转账、库存扣减等操作中的悲观锁

------

### 2️⃣ 表级锁（不推荐）

```sql
LOCK TABLES users WRITE;
-- 操作...
UNLOCK TABLES;
```







| 操作           | 作用                       | 会删除数据吗 | 常见用法                     |
| -------------- | -------------------------- | ------------ | ---------------------------- |
| `ALTER TABLE`  | 修改表结构（如字段、索引） | ❌            | 增删列、加索引、修改字段类型 |
| `DROP TABLE`   | 删除整个表                 | ✅            | 永久移除表                   |
| `RENAME TABLE` | 改表名                     | ❌            | 表迁移重命名、归档           |

| JOIN 类型    | 是否保留左右表   | 特点                |
| ------------ | ---------------- | ------------------- |
| `INNER JOIN` | ❌ 只保留匹配记录 | 常用，性能好        |
| `LEFT JOIN`  | ✅ 保留左表全部   | 右表无匹配则为 NULL |
| `RIGHT JOIN` | ✅ 保留右表全部   | 左表无匹配则为 NULL |

| 操作                    | 用途                    | 是否标准 SQL    |
| ----------------------- | ----------------------- | --------------- |
| `IS NULL / IS NOT NULL` | 判断是否为 NULL         | ✅               |
| `= NULL`                | 错误写法，永远为 false  | ❌               |
| `COALESCE(a, b)`        | 遇到第一个非 NULL 返回  | ✅（标准 SQL）   |
| `IFNULL(a, b)`          | 如果 a 为 NULL 就返回 b | ✅（MySQL 特有） |





# 数据分库分表、分区

## 分库分表

数据库进行分库分表（Sharding）通常是为了解决**单一数据库实例的性能瓶颈和存储容量限制**，以应对业务的快速增长和高并发访问。这是一个复杂的架构升级决策，通常是在进行了一系列其他优化措施（如优化SQL、增加索引、读写分离、使用缓存等）之后，仍然无法满足业务需求时才考虑的。

以下是需要考虑分库分表的主要场景和驱动因素：

### 1. 数据量达到单机瓶颈

- **单表数据量过大：** 当某个表的行数达到千万甚至亿级别时，即使有优秀的索引，查询、插入、更新和删除操作的性能也会显著下降。B+树索引的高度会增加，导致更多的磁盘I/O，从而降低查询效率。例如，阿里开发手册曾建议，单表行数超过 500 万行或单表容量超过 2GB 时，可以考虑分库分表。
- **数据库存储容量不足：** 单个数据库服务器的存储空间是有限的。当数据总量持续增长，超出单台服务器的存储能力时，分库分表是必然选择。

### 2. 并发量达到单机瓶颈

- **高并发读写压力：** 随着用户量的增加和业务活跃度的提升，数据库的并发连接数和每秒处理的事务数（TPS/QPS）可能达到单台服务器的上限。即使读写分离可以分担读压力，但写操作仍然集中在主库上，可能成为瓶颈。
- **锁竞争严重：** 在高并发场景下，如果大量操作集中在同一张表或同一个数据库实例上，容易导致锁竞争，进而影响事务处理效率和系统整体性能。

### 3. 业务快速发展和未来可扩展性

- **预测未来增长：** 如果业务处于快速增长期，且预期数据量和并发量将持续大幅增长，那么提前规划分库分表可以为未来的扩展打下基础，避免临时抱佛脚。
- **业务解耦：** 在某些情况下，垂直分库（按业务模块拆分数据库）可以实现业务的彻底解耦，使不同业务线使用独立的数据库，降低相互影响，方便独立开发和部署。

### 4. 降低维护成本和风险

- **备份和恢复耗时：** 数据量过大导致数据库备份和恢复时间过长，增加了运维风险。分库分表可以减小单个数据库的规模，缩短备份和恢复时间。
- **单点故障风险：** 即使有主从复制，但单一数据库实例仍然存在单点故障的风险（虽然有主从切换，但切换过程中服务可能短暂不可用）。分库分表可以分散风险，提高系统的整体可用性。

### 总结考虑分库分表的信号：

- **SQL 查询变慢，索引优化、SQL 优化、读写分离和缓存等手段效果不明显。**
- **单表数据量达到千万级别或数十亿级别。**
- **数据库连接数经常打满，CPU、内存、I/O 资源利用率居高不下。**
- **备份恢复时间过长，影响运维。**
- **业务发展迅猛，预测未来数据量和并发量将远超当前单机数据库承载能力。**

### 分库分表带来的复杂性（需要考虑和解决的问题）：

分库分表并非银弹，它会引入显著的复杂性，需要仔细评估和权衡：

- **数据一致性：** 跨库事务变得复杂，可能需要分布式事务解决方案（如 2PC、TCC、最终一致性）。
- **跨库 JOIN 和聚合查询：** 跨库 JOIN 变得困难甚至不可能，需要通过应用层多次查询、数据冗余或数据整合（如 ETL 到数据仓库）来解决。跨库聚合查询（如 `COUNT`, `SUM`）也需要将各分片结果汇总计算。
- **分布式 ID：** 传统的数据库自增 ID 在分库分表后不再适用，需要引入全局唯一 ID 生成策略（如 UUID、雪花算法、数据库号段模式等）。
- **分片规则选择：** 如何选择合适的分片键和分片策略（如哈希取模、范围分片、时间分片等）至关重要，它直接影响数据均衡、查询效率和未来扩容。
- **数据迁移和扩容：** 当分片不足时，如何平滑地进行数据迁移和增加新的分片，是一个极具挑战性的问题。
- **复杂查询：** 不带分片键的查询可能需要扫描所有分片，导致性能下降。
- **运维复杂度：** 增加了数据库实例的数量，运维管理、监控、故障排查都变得更加复杂。
- **开发复杂度：** 业务代码需要感知分库分表逻辑（直接或通过中间件间接感知），增加了开发和维护成本。
- **事务：** 分库后的事务处理变得复杂，需要考虑分布式事务。

**结论：**

分库分表是解决数据库扩展性问题的重要手段，但它会引入巨大的技术和运维成本。因此，只有在确实面临单机数据库瓶颈且其他优化手段无效时，才应该谨慎地考虑和实施分库分表。对于大多数中小型系统，读写分离、缓存、SQL 优化、索引优化等手段通常足以支撑一段时间的业务增长。





## 数据库分区

数据库分区（Partitioning）是一种将**大型表或索引物理地细分为更小、更易于管理的部分**的技术，但这些部分在逻辑上仍然属于同一个表或索引。与分库分表不同，分区通常是在**单个数据库实例内部**进行的，它旨在提高查询性能、简化数据管理，并改善系统可用性。

### 1. 什么是数据库分区？

数据库分区是指将一个逻辑上的大表（或索引）的数据，根据某个或某几个字段的值（称为分区键），水平地物理存储到多个独立的物理存储单元中。这些独立的存储单元可以是文件系统上的不同文件、不同的表空间（tablespace）或不同的磁盘区域。

尽管数据被物理分隔，但对应用程序来说，这个表仍然是一个单一的逻辑实体，SQL 查询可以直接针对这个大表执行，数据库管理系统（DBMS）会负责将查询路由到正确的分区。

### 2. 什么时候要分区？

数据库分区主要用于解决单个大表的性能和管理问题，其目的通常包括：

- 提高查询性能：
  - **减少扫描数据量：** 当查询条件包含分区键时，数据库可以只扫描相关的分区，而不是整个大表，从而大大减少 I/O 操作，提高查询速度。
  - **优化连接操作：** 在某些情况下，如果连接条件也涉及分区键，分区可以帮助优化连接性能。
- 简化数据管理和维护：
  - **数据归档和删除：** 可以通过删除或归档一个或多个分区来快速删除或移动大量历史数据，而无需对整个表进行操作。例如，按日期分区后，直接删除一个旧日期的分区比 `DELETE FROM ... WHERE date < '...'` 快得多。
  - **备份和恢复：** 可以对独立的分区进行备份和恢复，而不是整个大表，从而缩短备份窗口和恢复时间。
  - **索引重建：** 可以只重建或维护单个分区的索引，而不是整个大表的巨大索引，减少维护时间和资源消耗。
- 提高可用性：
  - **局部故障影响小：** 如果某个分区发生损坏，可能只会影响该分区的数据，而不是整个表的数据。
  - **在线维护：** 某些数据库允许在不影响其他分区的情况下，对单个分区进行维护操作（如重建索引）。
- **均衡 I/O：** 将数据分散到不同的物理存储设备上，可以分散 I/O 负载。
- **应对高并发写：** 如果写操作可以均匀地分散到不同的分区，可以减少锁竞争。

**典型场景：**

- **日志表、流水表、订单历史表：** 这些表通常数据量巨大且持续增长，按时间（如年、月、日）分区非常常见，方便历史数据归档和查询。
- **具有明确范围或列表分类的数据：** 例如，按区域、按用户 ID 范围、按产品类别等。
- **需要定期删除或归档旧数据。**
- **单表数据量非常大，即使优化了 SQL 和索引，查询性能仍然不理想。**

### 3. 如何分区？

分区的实现方式取决于所使用的数据库管理系统（DBMS），但主要的分区策略是相似的。

#### 常见的分区策略（根据分区键的类型）：

1. **范围分区 (Range Partitioning)：**
   - **描述：** 根据分区键的范围来分配数据。每个分区包含一个特定范围内的数据。
   - 示例：
     - 按日期范围分区：`orders` 表可以按 `order_date` 分区，例如一个分区包含 2023 年的数据，另一个包含 2024 年的数据。
     - 按数值范围分区：`users` 表可以按 `user_id` 范围分区，例如 ID 在 1-1000000 的用户在一个分区，1000001-2000000 的在另一个分区。
   - **优点：** 易于管理连续的数据，查询时指定范围能高效定位分区。方便历史数据归档。
   - **缺点：** 容易出现数据热点（例如，所有新数据都写入最新分区），可能导致某个分区过大。
2. **列表分区 (List Partitioning)：**
   - **描述：** 根据分区键的离散值列表来分配数据。每个分区包含指定值的集合。
   - 示例：
     - 按地区分区：`customers` 表可以按 `region` 字段分区，例如一个分区包含 'North'、'South' 地区的用户，另一个包含 'East'、'West' 地区的用户。
     - 按状态分区：`products` 表可以按 `status` 字段分区（如 'ACTIVE', 'INACTIVE', 'DELETED'）。
   - **优点：** 适用于分区键是枚举类型或有限离散值的情况。
   - **缺点：** 如果列表值新增，可能需要手动添加新分区。
3. **哈希分区 (Hash Partitioning)：**
   - **描述：** 根据分区键的哈希值来分配数据。数据库内部会计算分区键的哈希值，然后根据哈希值决定数据存储到哪个分区。
   - **示例：** `orders` 表可以按 `order_id` 的哈希值模 N（N 为分区数）分区，将数据均匀分散到 N 个分区。
   - **优点：** 数据可以均匀地分散到各个分区，避免热点问题。
   - **缺点：** 无法直观判断某个数据属于哪个分区；当需要添加或删除分区时，通常需要重新计算所有数据的哈希值并进行数据迁移，过程复杂。
4. **复合分区 (Composite Partitioning)：**
   - **描述：** 结合两种或多种分区策略。例如，先按范围分区，然后在每个范围内再按哈希分区。
   - **示例：** 先按年份范围分区，然后在每个年份分区内，再按 `user_id` 进行哈希分区。
   - **优点：** 提供更细粒度的控制，可以同时利用不同分区策略的优点。
   - **缺点：** 增加复杂性。

#### 如何实施分区（以 MySQL 为例）：

MySQL 5.1 及更高版本支持分区。

1. **创建分区表：** 在 `CREATE TABLE` 语句中使用 `PARTITION BY` 子句定义分区策略和分区数量。

   SQL

   ```
   -- 范围分区示例 (按年份)
   CREATE TABLE sales (
       id INT NOT NULL AUTO_INCREMENT,
       store_id INT NOT NULL,
       sale_date DATE NOT NULL,
       amount DECIMAL(10, 2),
       PRIMARY KEY (id, sale_date) -- 注意：分区键通常需要是主键的一部分
   )
   PARTITION BY RANGE (YEAR(sale_date)) (
       PARTITION p0 VALUES LESS THAN (2020),
       PARTITION p1 VALUES LESS THAN (2021),
       PARTITION p2 VALUES LESS THAN (2022),
       PARTITION p3 VALUES LESS THAN (2023),
       PARTITION p4 VALUES LESS THAN MAXVALUE -- MAXVALUE 用于捕获所有超出已知范围的值
   );
   
   -- 哈希分区示例 (按 ID 模 4)
   CREATE TABLE users (
       id INT NOT NULL PRIMARY KEY,
       name VARCHAR(100)
   )
   PARTITION BY HASH (id)
   PARTITIONS 4; -- 分成 4 个分区
   ```

2. **添加/删除/合并/拆分分区：** 使用 `ALTER TABLE` 语句来管理分区。

   SQL

   ```
   -- 添加一个新分区（范围分区）
   ALTER TABLE sales ADD PARTITION (PARTITION p5 VALUES LESS THAN (2024));
   
   -- 删除一个旧分区
   ALTER TABLE sales DROP PARTITION p0;
   
   -- 合并分区（具体语法取决于数据库，MySQL 不直接支持合并，通常是删除后重新添加）
   -- 拆分分区 (MySQL 8.0+ 支持 RANGE 分区的 SPLIT PARTITION)
   ```

3. **查询分区信息：** 可以查询系统表来获取分区信息。

   SQL

   ```
   SELECT * FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 'sales';
   ```

**注意事项：**

- **分区键的选择至关重要：** 分区键的选择直接影响分区的效果。理想的分区键应该能够使数据均匀分布，并且经常出现在查询条件中。
- **主键和唯一键的限制：** 在许多数据库中（如 MySQL），所有主键和唯一键都必须包含分区键，或者分区键本身就是主键的一部分。
- **查询优化器：** 数据库的查询优化器会利用分区信息来优化查询路径（分区修剪 Partition Pruning）。如果查询条件不包含分区键，可能仍然需要扫描所有分区。
- **维护复杂度：** 虽然分区简化了某些维护任务，但也增加了整体的维护复杂性，例如新分区需要定期添加，旧分区需要定期删除。

数据库分区是一种强大的优化工具，但在引入之前，务必仔细评估其带来的利弊和管理成本。









## **数据库分区 和 **水平分表

你抓住了核心！**数据库分区（Partitioning）** 和 **水平分表（Horizontal Sharding）** 确实在概念上非常相似，而且水平分表（Sharding）实际上就是一种特殊的数据库分区。

但它们之间有一个**关键的区别**，决定了它们的使用场景和解决的问题的规模：

------

### 核心区别：是否跨越数据库实例 / 物理服务器

- **数据库分区（Partitioning）**：
  - **在单个数据库实例内部**：它是在一个数据库服务器上，将一个**逻辑上**的表分解成多个**物理上**更小的段。这些段可能存储在同一个服务器的不同文件、文件组或表空间中。
  - **不涉及多个服务器**：分区不会将数据分布到多台独立的数据库服务器上。
  - **解决问题：** 主要解决**单个大表**的性能和管理问题，例如查询效率低下、数据维护困难、备份恢复时间长等。它能减少每次查询需要扫描的数据量，提高局部读写性能，简化数据归档。
  - **扩展能力：** 只能在单个服务器的硬件资源（CPU、内存、I/O）限制内进行扩展。
- **水平分表（Horizontal Sharding）**：
  - **跨越多个数据库实例/物理服务器**：它是将一个**逻辑上**的表分解成多个小的表，并将这些小的表（或数据库）分布到**不同的数据库实例**上，而这些实例通常运行在**不同的物理服务器或虚拟机上**。
  - **涉及多个服务器**：这是其与数据库分区最根本的区别。
  - **解决问题：** 主要解决**单个数据库实例**的**存储容量瓶颈**和**并发处理能力瓶颈**。通过将数据分散到多个服务器，可以利用多台机器的计算、存储和网络资源，实现数据库的**水平扩展（Scale Out）**。
  - **扩展能力：** 理论上可以无限扩展，只要增加更多的服务器，就能承载更大的数据量和更高的并发。

------

### 类比理解

可以想象你有一本书，这本书非常厚：

- **数据库分区**：就像你把这本书拆分成几部分，比如第一章到第十章为第一部分，第十一章到第二十章为第二部分。这些部分仍然都在**同一本书**里，只是被物理地分开了，查找内容时可以只翻阅对应的部分。
- **水平分表（Sharding）**：就像你把这本书的内容复制多份，然后将一部分内容（比如按字母A-L开头的人名）放到第一本书里，另一部分内容（按字母M-Z开头的人名）放到第二本书里。这两本书是**独立的实体**，可以放在不同的房间（服务器），你查A-L的人名就去第一个房间，查M-Z的人名就去第二个房间。这样你可以同时查两本书，也可以增加更多的书来存储更多内容。

------

### 总结比较

| **特性**     | **数据库分区 (Partitioning)**                | **水平分表 (Horizontal Sharding)**                   |
| ------------ | -------------------------------------------- | ---------------------------------------------------- |
| **物理位置** | **单个数据库实例内**（同一服务器）           | **多个数据库实例之间**（通常是不同服务器）           |
| **目的**     | 优化单个大表的性能、管理和维护               | 突破单个数据库实例的存储和并发瓶颈，实现**水平扩展** |
| **复杂性**   | 相对较低，由数据库系统内部管理               | 较高，引入分布式事务、跨库查询、分布式ID等问题       |
| **数据**     | 逻辑上仍是完整一张表，物理拆分               | 物理上拆分到多张表/库，每张表/库只包含部分数据       |
| **高可用性** | 自身不提供跨服务器的高可用，依赖数据库HA机制 | 通过多台服务器实现分散风险，每个分片可独立高可用     |
| **管理**     | 数据库层面透明管理                           | 需要应用层或中间件感知和路由                         |

因此，当你听到“水平分表”时，它通常意味着为了应对超大规模数据和高并发，数据已经被分散到了多台独立的数据库服务器上。而“数据库分区”则是在单台服务器内部对大表进行的优化手段。水平分表包含分区的概念，但更进一步，实现了真正的分布式存储和处理。









# mysql中分页查询如何实现

### 一、基本分页语法（LIMIT + OFFSET）

```sql
SELECT * FROM 表名
ORDER BY 某字段
LIMIT offset, pageSize;
```

offset：跳过多少条记录（= (pageNo - 1) × pageSize）
pageSize：每页返回的记录数

#### 示例：查询第 3 页，每页 10 条用户数据

```sql
SELECT id, username, email
FROM users
ORDER BY id
LIMIT 20, 10;
```

> 第 3 页：offset = (3 - 1) × 10 = 20

#### 三、分页参数计算逻辑（后端常见 Java 示例）

```java
int pageNo = 3;
int pageSize = 10;
int offset = (pageNo - 1) * pageSize;

String sql = "SELECT * FROM users ORDER BY id LIMIT ?, ?";
ps.setInt(1, offset);
ps.setInt(2, pageSize);
```

### 大数据分页时的问题

#### ❌ 问题一：性能下降

当 offset 很大时（如 `LIMIT 100000, 10`），**MySQL 会从头扫描并跳过前面10万行，效率极低**。

#### ❌ 问题二：数据不稳定

数据更新过程中分页可能出现重复或缺失，尤其是多用户并发翻页时。



### 分页优化方案

#### ✅ 1. 使用 **覆盖索引** 提高分页性能

```sql
SELECT id FROM orders ORDER BY id LIMIT 100000, 10;  -- 只查主键
```

再通过主键关联查询：

```sql
SELECT * FROM orders WHERE id IN (...);
```

#### 2. 使用 **条件分页（推荐）**

不要使用 OFFSET，而是记录上一页的最大 ID 作为分页游标：

```sql
-- 第10001~10010条记录 MySQL 会跳过前面 10,000 条 → 性能差（行越多越慢）
SELECT * FROM orders 
ORDER BY id 
LIMIT 10000, 10;

-- 上一页最后一个 id 是 10000 只扫描匹配记录，效率高（适合大表）
SELECT * FROM orders 
WHERE id > 10000 
ORDER BY id 
LIMIT 10;
```

> 适合 ID 单调递增的场景，如订单、日志、流水表。



### 使用 MyBatis-Plus 或 PageHelper 来简化分页

#### 1. **MyBatis-Plus 的分页（强烈推荐）**

> MyBatis-Plus 是对 MyBatis 的增强封装，分页是它的强项之一，**非常适合 Spring Boot 项目**。

① 引入依赖：② 开启分页插件配置：

③ 使用分页查询代码：

```sql
Page<User> page = new Page<>(1, 10); // 第1页，10条
IPage<User> result = userMapper.selectPage(page, null);
List<User> users = result.getRecords();
```

✅ 自动生成 SQL 语句：

```sql
SELECT * FROM user LIMIT 0, 10
```

#### **2.PageHelper 插件（经典老牌，MyBatis 原生支持）**

PageHelper 是早期 MyBatis 用户最常用的分页插件，配置简单，适配 JDBC/MyBatis 原生项目更好。

① 引入依赖：

② 使用方式：

```java
PageHelper.startPage(1, 10); // 第1页，每页10条
List<User> users = userMapper.selectAll(); // SQL 会自动拼 LIMIT

PageInfo<User> pageInfo = new PageInfo<>(users);
System.out.println("总页数：" + pageInfo.getPages());
```

> 通过 AOP 拦截 `select` 方法，自动添加 LIMIT 和 COUNT 查询。







# JOIN / GROUP BY / ORDER BY 的列进行索引，底层是怎么样的状态？

这个问题问得非常好！它涉及 MySQL 中**索引是如何参与执行计划的底层行为**，特别是当我们在 `JOIN` / `GROUP BY` / `ORDER BY` 上添加索引时，**MySQL 是如何“借助索引提升性能”的**。我们分模块来解析，并结合底层行为说明清楚。

------

## 🔍 一、JOIN 的列建索引：底层发生了什么？

### ✅ 背景：

```sql
SELECT * FROM A JOIN B ON A.id = B.a_id;
```

通常情况下：

- A 是 **驱动表（外层）**
- B 是 **被驱动表（内层）**

### ✅ 底层执行逻辑：

1. 从 A 表中获取一条记录（假设是外层表）
2. 拿 `A.id` 去 B 表中找对应的 `B.a_id`
   👉 如果 **B.a_id 建了索引**，B 表就可以**快速定位匹配行**
3. 否则将全表扫描 B 表，每条都判断是否相等（性能差）

### ✅ 用索引的类型：

`EXPLAIN` 中 `type=ref`、`key=xxx` 表示使用了索引匹配。

------

### 📌 建议：

- 被驱动表（JOIN 的 ON 字段）**必须建索引**
- 特别是在 JOIN + 过滤 的场景下，索引能极大提升性能

------

## 🧮 二、GROUP BY 的列建索引：底层优化原理

### ✅ 背景：

```sql
SELECT category, COUNT(*) FROM product GROUP BY category;
```

### ✅ 底层原理：

如果 `category` 是有序索引，那么：

- MySQL 执行时可以**顺序扫描相邻相同字段**
- 实时进行分组聚合，**避免排序和额外缓存**

否则：

- 必须对结果集做排序或中间缓存聚合（Using temporary + Using filesort）

### ✅ 观察方式：

```sql
EXPLAIN SELECT category, COUNT(*) FROM product GROUP BY category;
```

- `Extra` 出现 **Using index** → ✅ 用了覆盖索引 + 顺序扫描
- 出现 `Using temporary; Using filesort` → ❌ 没有用索引顺序

------

## 📦 三、ORDER BY 的列建索引：底层状态分析

### ✅ 背景：

```sql
SELECT * FROM orders ORDER BY create_time DESC LIMIT 10;
```

### ✅ 如果 `create_time` 是索引字段：

- MySQL 可**按索引顺序扫描（B+树）**
- 不需要再排序（`filesort`），效率高

### ✅ 否则：

- 会使用临时表或 `filesort` 算法，进行排序操作，**慢且占内存**

> ✅ 如果 ORDER BY 是联合索引的前缀字段，**也可以复用索引顺序**

------

## 🧠 四、三者优化对比总结

| 场景     | 是否推荐建索引 | 建索引字段                | 用途                |
| -------- | -------------- | ------------------------- | ------------------- |
| JOIN     | ✅ 强烈推荐     | 被 JOIN 的字段（ON 右侧） | 加速连接            |
| GROUP BY | ✅ 推荐         | 分组字段 + 覆盖索引       | 减少临时表排序      |
| ORDER BY | ✅ 推荐         | 排序字段（前缀字段）      | 避免 Using filesort |

------

## 🛠 五、查看底层是否命中索引（用 EXPLAIN）

```sql
EXPLAIN SELECT ... FROM ... WHERE ... JOIN ... GROUP BY ... ORDER BY ...;
```

| 字段    | 意义                                                      |
| ------- | --------------------------------------------------------- |
| `type`  | 访问类型：`const` > `ref` > `range` > `index` > `ALL`     |
| `key`   | 实际使用的索引                                            |
| `Extra` | 是否有 `Using index`, `Using filesort`, `Using temporary` |

------

## ✅ 面试答题模板：

> 当我们对 JOIN / GROUP BY / ORDER BY 所涉及的字段建立索引后，MySQL 可以利用索引顺序或快速查找方式来提升执行效率。在 JOIN 中，被驱动表的连接字段加索引可以避免全表扫描；在 GROUP BY 中，有序索引可以避免排序与临时表；在 ORDER BY 中，索引顺序能直接返回结果而无需额外排序。我们可以通过 EXPLAIN 查看是否命中了索引及是否避免了 filesort 和 temporary table，从而判断优化是否生效。

------

如果你希望我：

- 给出具体 `EXPLAIN` 示例，演示不同索引对执行计划的影响
- 演示使用联合索引后 `JOIN + ORDER BY` 性能如何提升
- 展示 B+ 树结构图帮助你理解索引是如何“顺序扫描”的

我可以继续补充。是否深入这部分？









# 全文索引

很好，这是一个和模糊搜索、高性能检索相关的实用知识点。下面我来系统讲解一下：

------

## 🔍 一、什么是 **FULLTEXT（全文索引）**？

> **FULLTEXT 索引是 MySQL 提供的一种用于高效文本搜索的索引类型**，主要用于对大段文本（如文章、标题、描述）进行**关键字匹配、相关度排序、自然语言处理**等搜索场景。

它不同于普通的 B+ 树索引，不是用于加速精确查找，而是用于加速 **“关键词匹配”** 类型的模糊搜索。

------

## 📦 二、FULLTEXT 适用于哪些列？

| 类型                             | 是否支持全文索引 |
| -------------------------------- | ---------------- |
| `CHAR`, `VARCHAR`                | ✅ 支持           |
| `TEXT`, `MEDIUMTEXT`, `LONGTEXT` | ✅ 支持           |
| `INT`, `DATE` 等非字符串字段     | ❌ 不支持         |

------

## 🛠 三、使用 FULLTEXT 索引的基本语法（MySQL 5.6+ 支持 InnoDB）

### ✅ 1. 创建表时添加 FULLTEXT 索引

```sql
CREATE TABLE articles (
  id INT PRIMARY KEY,
  title VARCHAR(200),
  body TEXT,
  FULLTEXT(title, body)
);
```

### ✅ 2. 已有表添加全文索引

```sql
ALTER TABLE articles ADD FULLTEXT(title, body);
```

------

## 🔍 四、全文搜索语法：`MATCH ... AGAINST`

```sql
SELECT * FROM articles
WHERE MATCH(title, body) AGAINST('Java并发编程');
```

默认使用的是 **自然语言模式（NATURAL LANGUAGE MODE）**，按相关性匹配。

------

### ✅ 支持三种搜索模式：

| 模式                 | 语法                                       | 特点                                 |
| -------------------- | ------------------------------------------ | ------------------------------------ |
| 自然语言模式（默认） | `AGAINST('关键词')`                        | 会自动分词、忽略无意义词             |
| 布尔模式             | `AGAINST('+Java -Python' IN BOOLEAN MODE)` | 支持 +包含、-排除、通配符等          |
| WITH QUERY EXPANSION | `AGAINST('Java' WITH QUERY EXPANSION)`     | 基于搜索结果自动扩展关键字，精度更高 |

------

## ⚠️ 五、注意事项

| 限制                              | 说明                                |
| --------------------------------- | ----------------------------------- |
| 最短匹配词长度默认为 4 字符       | 小于 4 个字符的词不会被索引（可调） |
| 英文效果好，中文效果差            | 原生不支持中文分词（解决方法见下）  |
| FULLTEXT 在 LIKE '%xxx%' 场景无效 | FULLTEXT 是倒排索引，逻辑不同       |
| 不能跨多字段模糊包含              | 只能基于 `MATCH(col)` 做关键词匹配  |

------

## 🇨🇳 中文支持问题（重点）

MySQL 原生 **不支持中文分词**，比如：

```sql
-- 中文 "并发编程" 会当作一个整体词，无法正确分词
SELECT * FROM articles WHERE MATCH(title) AGAINST('并发编程');
```

### ✅ 解决方法：

1. 使用第三方插件：如 [**Mroonga**] 或 [**AliSQL**] 提供中文全文索引支持
2. 或者替代方案：使用 **Elasticsearch、Sphinx、Xunsearch** 等全文检索引擎
3. 使用分词中间层：业务层先用 IKAnalyzer / HanLP 分词后，按关键词拼接 SQL

------

## 🧠 和 LIKE、B+树索引的区别

| 特性           | FULLTEXT   | LIKE | 普通索引（B+树） |
| -------------- | ---------- | ---- | ---------------- |
| 模糊搜索效率   | ✅ 很高     | ❌ 低 | ❌ 无效           |
| 精确查找       | ❌ 不适合   | ✅    | ✅                |
| 关键词权重排序 | ✅ 有相关度 | ❌ 无 | ❌ 无             |
| 中文支持       | ❌ 差       | ✅    | ✅                |

------

## ✅ 面试答题模板

> FULLTEXT 是 MySQL 提供的全文检索功能，用于加速大文本字段的关键词搜索。它通过倒排索引实现关键词匹配，支持自然语言模式、布尔模式等多种搜索方式。相比于 LIKE，它在大文本模糊搜索中性能更优。InnoDB 从 5.6 开始支持 FULLTEXT，但不支持中文分词，通常我们会结合中文分词器或使用 Elasticsearch 替代。

------

## ✅ 应用场景：

- 文章搜索、商品描述匹配
- 新闻系统、论坛、文档中心
- 用户评价、日志系统关键词筛选

------

需要我继续为你：

- 对比 FULLTEXT 与 Elasticsearch 的使用区别？
- 写出 Java + MySQL 实现全文搜索的完整例子？
- 展示倒排索引的结构图和工作流程？

可以继续深入，你感兴趣哪一块？





# **主键（PRIMARY KEY）和唯一键（UNIQUE KEY）**

| 对比项                     | 主键（PRIMARY KEY）            | 唯一键（UNIQUE KEY）                            |
| -------------------------- | ------------------------------ | ----------------------------------------------- |
| 是否允许为空               | ❌ 不允许为 `NULL`              | ✅ 允许有 **一个 NULL**（甚至多个，取决于 DBMS） |
| 一个表中数量               | ❗**只能有一个**                | ✅ 可以有多个                                    |
| 是否作为聚簇索引（InnoDB） | ✅ 是（用于存储排序）           | ❌ 否（为辅助索引）                              |
| 是否自动创建索引           | ✅ 是                           | ✅ 是                                            |
| 是否用于外键引用           | ✅ 通常是（推荐）               | ✅ 也可以引用                                    |
| 意义                       | 唯一标识一行记录，表的核心主键 | 保证字段唯一性，不一定用于主标识                |
| 设计约定                   | 业务/逻辑主键，一般不可变      | 约束性字段，如邮箱、手机号                      |
| 是否可组合（联合）         | ✅ 可以多列组合                 | ✅ 支持联合唯一索引                              |



## 🔍 InnoDB 聚簇索引的生成规则（很重要）

创建表时，如果你**没有显式设置主键**，InnoDB 会按照如下顺序选择聚簇索引字段：

### 📌 选择规则优先级：

1. ✅ **存在 `PRIMARY KEY`** → 用主键作为聚簇索引 ✅
2. ✅ **没有主键，但存在第一个 `UNIQUE NOT NULL` 列** → 使用该列作为聚簇索引 ✅
3. ⚠️ **没有上述两种情况时** → ❗InnoDB **自动生成一个隐藏的 6 字节主键（row_id）**，作为聚簇索引使用（开发者不可见）







## Mysql 主键可以没有吗

在 MySQL 中，**主键（Primary Key）不是强制必须的**，**但是非常建议定义**。我们分几种情况详细说明。

------

### ✅ 一、**MySQL 中主键可以没有**

是的，**技术上主键不是必须字段**，你可以创建没有主键的表：

```sql
CREATE TABLE user (
  name VARCHAR(100),
  age INT
);
```

这张表是合法的。

------

#### ⚠️ 二、没有主键的情况下，MySQL 会怎么处理？

#### 1. **InnoDB 存储引擎下的处理规则：**

InnoDB 会**自动选择或生成一个“聚簇索引”主键**（用于组织数据存储）：

> 选择顺序如下：

1. 如果存在 `PRIMARY KEY`，就用它
2. 如果没有主键但有 `UNIQUE NOT NULL` 字段，则选第一个作为主键
3. 如果都没有，InnoDB 会**自动生成一个 6 字节的隐藏主键 `row_id`**，并维护它

------

### 📦 三、为什么推荐必须要有主键？

| 原因                   | 说明                                         |
| ---------------------- | -------------------------------------------- |
| ✅ 保证唯一性           | 唯一标识一行数据，避免重复插入               |
| ✅ 加快查询             | 可以被用作聚簇索引，高效查找                 |
| ✅ 提高更新效率         | UPDATE/DELETE 能快速定位记录                 |
| ✅ 支撑外键约束         | 被关联字段必须是主键或唯一键                 |
| ✅ 程序习惯依赖主键     | ORM 框架（MyBatis、JPA）很多功能依赖主键存在 |
| ✅ 避免 InnoDB 隐式主键 | 否则生成无感知主键，难以维护和 debug         |

------

### 🚨 四、不推荐无主键的后果（尤其是 InnoDB）

- 无主键可能导致 **回表性能下降**（不能基于主键精确定位）
- 插入数据时 InnoDB 会自动维护隐藏主键，占空间且不可控
- 难以进行**主从复制一致性校验**（如基于 `ROW` 模式的 binlog）
- 某些云数据库（如 AliCloud RDS、腾讯云 TDSQL）**禁止无主键表**

------

### 🧠 面试答题模板：

> 虽然在 MySQL 中主键不是强制的，但在使用 InnoDB 存储引擎时，建议每张表都显式定义主键，因为 InnoDB 的聚簇索引依赖主键来组织数据。如果没有主键，InnoDB 会自动选择或生成一个隐藏主键，这会影响查询性能和数据管理。主键还能保证数据唯一性、提高更新效率，也是 ORM 框架常用的字段，实际项目中主键是必不可少的设计元素。



# --------------------------

# 数据库连接池

数据库连接池（Connection Pool）是一种 **管理数据库连接的技术**，它通过维护一组可复用的数据库连接，避免了每次访问数据库都需要重新创建连接的高开销。

**核心原理：**

- 启动时，池中创建一定数量的连接（初始连接数）。
- 应用需要数据库连接时，从池中获取一个可用连接。
- 使用完毕后，连接不会关闭，而是归还到池中，供下次使用。



在 Java / Spring 生态中，常见的数据库连接池有：

- **HikariCP**（Spring Boot 默认推荐，性能优异）
- **Druid**（阿里开源，功能强大，支持 SQL 监控）
- **C3P0**（较早期的方案，现在使用较少）
- **Tomcat JDBC Pool**（Tomcat 自带连接池）



## HikariCP

**HikariCP** 是目前 Java 领域中非常流行且高性能的 **数据库连接池**，被称为“最快的连接池”。

- 名字里的 “Hikari” 在日语中是“光”的意思，代表它非常轻量、快速。
- 它在 Spring Boot 中是 **默认的连接池实现**（从 2.x 开始）。

Spring Boot 默认就集成了 HikariCP，你只需要配置 `spring.datasource`，就会自动使用它：

```yml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/mydb
    username: root
    password: root
    hikari:
      minimum-idle: 5       # 最小空闲连接数
      maximum-pool-size: 20 # 最大连接池大小
      idle-timeout: 30000   # 空闲连接超时时间（毫秒）
      max-lifetime: 600000  # 连接最大存活时间
```

如果你不指定连接池，Spring Boot 默认会自动使用 HikariCP。

| 参数                | 作用                                   |
| ------------------- | -------------------------------------- |
| `minimumIdle`       | 最小空闲连接数                         |
| `maximumPoolSize`   | 最大连接池大小                         |
| `connectionTimeout` | 等待获取连接的最大时间                 |
| `idleTimeout`       | 空闲连接的存活时间                     |
| `maxLifetime`       | 单个连接的最大生命周期，避免数据库超时 |
| `validationTimeout` | 连接验证超时时间                       |

### 数据库连接池监控

- **HikariCP** 内部自带了 `HikariPoolMXBean`，可以暴露连接池核心指标（如活跃连接数、空闲连接数、等待线程数等）。
- **Spring Boot Actuator** 集成了 `Micrometer`，会自动把 HikariCP 的指标暴露为 `metrics` 端点。
- 只要引入了 Actuator 和 Micrometer，对应的指标就能通过 `/actuator/metrics` 查看，还可以对接 Prometheus、Grafana 实现可视化。

| 指标名称                        | 说明                                           |
| ------------------------------- | ---------------------------------------------- |
| `hikaricp.connections`          | 当前总连接数（活跃 + 空闲）                    |
| `hikaricp.connections.active`   | 当前正在使用（活跃）的连接数                   |
| `hikaricp.connections.idle`     | 当前空闲连接数                                 |
| `hikaricp.connections.max`      | 连接池允许的最大连接数                         |
| `hikaricp.connections.min`      | 最小空闲连接数                                 |
| `hikaricp.connections.pending`  | 等待获取连接的线程数                           |
| `hikaricp.connections.timeout`  | 获取连接失败的次数（超时）                     |
| `hikaricp.connections.creation` | 创建连接的次数（可用于判断池是否经常新建连接） |



# ALTER TABLE

`ALTER TABLE` 是 SQL 中用于 **修改表结构** 的 DDL（数据定义语言）语句，意思就是：

> **在不丢失表中已有数据的前提下，对表做结构级别的更改。**

| 用途           | 语法示例                                            | 解释                       |
| -------------- | --------------------------------------------------- | -------------------------- |
| ✅ 添加列       | `ALTER TABLE t ADD COLUMN new_col INT;`             | 表里新增一列               |
| ✅ 删除列       | `ALTER TABLE t DROP COLUMN col_name;`               | 删除列                     |
| ✅ 修改列       | `ALTER TABLE t MODIFY COLUMN col_name VARCHAR(50);` | 修改列类型、长度           |
| ✅ 重命名列     | `ALTER TABLE t CHANGE old_name new_name INT;`       | 重命名列，可能还会改变类型 |
| ✅ 添加索引     | `ALTER TABLE t ADD INDEX idx_col (col);`            | 给列加索引                 |
| ✅ 删除索引     | `ALTER TABLE t DROP INDEX idx_col;`                 | 删除索引                   |
| ✅ 重命名表     | `ALTER TABLE t RENAME TO new_t;`                    | 重命名表                   |
| ✅ 修改表的约束 | `ALTER TABLE t ADD CONSTRAINT ...`                  | 比如加外键、唯一约束等     |

**可以，一条语句里可以写多个动作！**

示例：

```
ALTER TABLE t 
  ADD COLUMN new_col INT,
  ADD INDEX idx_col (col),
  MODIFY COLUMN name VARCHAR(100);
```

这条语句：

- 新增一个列
- 新增一个索引
- 修改 `name` 列类型

✅ 一次执行，减少表的重建次数（有些操作是单独执行也行）。

在 **MySQL（InnoDB）** 中，还能加一些额外的执行参数：

- `ALGORITHM=INPLACE` 👉 选择执行算法
- `LOCK=NONE` 👉 锁策略
- `ONLINE`（老版本里）👉 表示允许在线执行

示例：

```
ALTER TABLE t 
  ADD INDEX idx_col (col)
  ALGORITHM=INPLACE, LOCK=NONE;
```

### 添加索引要加Online操作

在一些关系型数据库（比如 **MySQL** 的 InnoDB，**Oracle**, **SQL Server**, **PostgreSQL** 的部分扩展）中，执行 **`ALTER TABLE ... ADD INDEX`** 时，可以使用 `ONLINE`（或同义参数）来控制 **是否允许在不锁表或最小锁表的情况下创建索引**。



### 为什么需要 `ONLINE`？

> **不加 `ONLINE`**：
>
> - 默认是 **`OFFLINE`** 模式。
> - 表可能会被长时间锁住（尤其是大表），导致读写都受阻，影响线上业务。

> **加 `ONLINE`**：
>
> - 尽量保证在创建索引时，**表仍可读写**，对线上业务影响最小。
> - 背后一般使用 MVCC 或临时影子索引的技术来保证一致性。

| 数据库         | 是否支持 `ONLINE` | 示例                                                         | 备注                    |
| -------------- | ----------------- | ------------------------------------------------------------ | ----------------------- |
| MySQL (InnoDB) | 支持              | `ALTER TABLE t1 ADD INDEX idx_col (col) , ALGORITHM=INPLACE, LOCK=NONE;` | `LOCK=NONE` 表示 Online |

关键点是：

- `CREATE INDEX` 本身没有 `ALGORITHM` 和 `LOCK` 参数，所以不能显式控制是否在线。
- `ALTER TABLE` 提供了 `ALGORITHM` 和 `LOCK`，可以显式要求走在线 DDL。

示例：

✅ 推荐在线执行写法：

```sql
ALTER TABLE t1 
ADD INDEX idx_col (col), 
ALGORITHM=INPLACE, 
LOCK=NONE;
```

含义：

- `ALGORITHM=INPLACE`：走在线 DDL（在支持的情况下）
- `LOCK=NONE`：完全不锁表（如果无法满足，会报错）表示在执行时，**即使是短暂锁也不能接受**，否则宁愿失败。
- 综合含义：
  - ✅ 能在线加就在线加
    ✅ 如果做不到完全在线（需要表锁），就直接报错，不要锁住表影响业务



### `ALGORITHM` 参数的作用

在 MySQL 执行 `ALTER TABLE`（比如添加索引）时，`ALGORITHM` 用来告诉 MySQL **使用哪种执行算法**。

可选值有：

- `ALGORITHM=COPY`：老式的复制表方式。
- `ALGORITHM=INPLACE`：在线 DDL（InnoDB 支持）。不会创建一个新表再把数据复制过去，而是在原表上直接修改结构。数据页在需要时会做行级的增量更新，尽量避免全表锁和全表重写。
- `ALGORITHM=INSTANT`（MySQL 8.0+）：更高级，元数据瞬间修改，几乎零开销（只支持某些操作）。





## OceanBase 的在线 DDL 支持现状

- OceanBase 的设计初衷就是**分布式在线可用性**，它的大多数 DDL（如 `ADD INDEX`）默认就是在线执行，不需要显式加 `ALGORITHM=INPLACE` 或 `LOCK=NONE`。
- 在 OceanBase 的 MySQL 模式里，并不支持 MySQL 原生的 `ALGORITHM` 和 `LOCK` 参数，它们会被忽略或直接报语法错误。

OceanBase 的官方文档说明：

- 在 MySQL 模式中执行：

  ```
  CREATE INDEX idx_col ON t(col);
  ```

  或

  ```
  ALTER TABLE t ADD INDEX idx_col(col);
  ```

  **都是默认在线执行的**，不会阻塞表读写。

- 它内部会通过增量回放、版本快照等机制保证数据一致性，和 InnoDB 的 `ALGORITHM=INPLACE` 的效果类似。
