#  MySQL

## 概述

![image-20240928145155206](JavaWeb2-MySQL专辑/image-20240928145155206.png)

![image-20240928151459703](JavaWeb2-MySQL专辑/image-20240928151459703.png)

```xml
       <property name="username" value="root"/>
       <property name="password" value="zhair0923"/>


			在 cmd 中用 mysql -uroot -p 即可登录
```

![image-20240928152319183](JavaWeb2-MySQL专辑/image-20240928152319183.png)

可以自己下个 VMWare 当服务器，按照 MySQL；





## MySQL 数据模型

![image-20240928152522657](JavaWeb2-MySQL专辑/image-20240928152522657.png)

![image-20240928152723202](JavaWeb2-MySQL专辑/image-20240928152723202.png)

# SQL 语句

![image-20240928152846837](JavaWeb2-MySQL专辑/image-20240928152846837.png)

![image-20240928152957082](JavaWeb2-MySQL专辑/image-20240928152957082.png)

![image-20240928153154277](JavaWeb2-MySQL专辑/image-20240928153154277.png)

# DDL 数据库设计

![image-20240928154013216](JavaWeb2-MySQL专辑/image-20240928154013216.png)

**DDL**（Data Definition Language，数据定义语言）是用于定义和管理数据库结构的 SQL 语言。它允许我们创建、修改和删除数据库中的**表**、**视图**、**索引**、**约束**等对象。DDL 语句不会修改数据本身，而是修改数据库的**结构**和**元数据**。

### 1. **DDL 的常见操作分类**
DDL 主要包括以下几种操作：
- **CREATE**：创建数据库对象（如表、视图、索引等）。
- **ALTER**：修改数据库对象的结构。
- **DROP**：删除数据库对象。
- **TRUNCATE**：快速清空表中的数据，但保留表的结构。

下面我们详细介绍 DDL 的各个操作，并通过示例来展示如何使用它们。

### 2. **CREATE 语句**
`CREATE` 语句用于创建数据库中的**表**、**视图**、**索引**、**数据库**等对象。

#### 2.1 **CREATE TABLE**
`CREATE TABLE` 语句用于创建新表，定义表的列、数据类型、约束条件等。

##### 基本语法：
```sql
CREATE TABLE table_name ( 
    column1 datatype constraint,
    column2 datatype constraint,
    ...
);
```

![image-20240928161106429](JavaWeb2-MySQL专辑/image-20240928161106429.png)

![image-20240928162544050](JavaWeb2-MySQL专辑/image-20240928162544050.png)

![image-20240928162738972](JavaWeb2-MySQL专辑/image-20240928162738972.png)

##### 数据类型

以下是常见的 SQL 数据类型的分类及其说明，通常用于 `CREATE TABLE` 语句中定义表的列。根据数据存储类型的不同，SQL 中的数据类型可以分为：**数值类型**、**字符串类型**、**日期/时间类型** 和 **其他类型**。

| **数据类型类别**  | **数据类型**     | **描述**                                                     | **示例**                        |
| ----------------- | ---------------- | ------------------------------------------------------------ | ------------------------------- |
| **数值类型**      | **INT**          | 整数类型，范围为 -2^31 到 2^31-1                             | `INT`、`INT(10)`                |
|                   | **SMALLINT**     | 较小的整数，范围为 -32,768 到 32,767                         | `SMALLINT`                      |
|                   | **TINYINT**      | 极小的整数，范围为 0 到 255 或 -128 到 127（有符号）         | `TINYINT(1)`                    |
|                   | **BIGINT**       | 大整数，范围为 -2^63 到 2^63-1                               | `BIGINT`                        |
|                   | **DECIMAL(p,s)** | 精确的小数，`p` 为总精度，`s` 为小数点后位数                 | `DECIMAL(10,2)`                 |
|                   | **NUMERIC(p,s)** | 类似于 `DECIMAL`，但在标准 SQL 中精度有所不同                | `NUMERIC(10,2)`                 |
|                   | **FLOAT**        | 单精度浮点数，近似值存储，用于存储大范围的小数               | `FLOAT(7,3)`                    |
|                   | **DOUBLE**       | 双精度浮点数，近似值存储，用于存储更大范围的小数             | `DOUBLE(10,5)`                  |
|                   | **BIT**          | 位字段，用于存储 1 和 0                                      | `BIT(1)`                        |
| **字符串类型**    | **CHAR(n)**      | 固定长度的字符串，长度 `n` 最大为 255 字符<br />固定长度，给 10 就是 10 | `CHAR(10)`                      |
|                   | **VARCHAR(n)**   | 可变长度的字符串，最大长度为 `n`，最多 65,535 字符<br />可变长度，给 10，实际 9 那就会变 9 | `VARCHAR(255)`                  |
|                   | **TEXT**         | 可变长度的字符串，用于存储较长文本数据，最大可存储 65,535 字符 | `TEXT`                          |
|                   | **TINYTEXT**     | 极小的文本字符串，最大可存储 255 字符                        | `TINYTEXT`                      |
|                   | **MEDIUMTEXT**   | 中等长度的文本，最大可存储 16,777,215 字符                   | `MEDIUMTEXT`                    |
|                   | **LONGTEXT**     | 长文本数据，最大可存储 4,294,967,295 字符                    | `LONGTEXT`                      |
|                   | **BINARY(n)**    | 固定长度的二进制数据，长度 `n` 最大为 255 字节               | `BINARY(16)`                    |
|                   | **VARBINARY(n)** | 可变长度的二进制数据，长度 `n` 最大为 65,535 字节            | `VARBINARY(255)`                |
| **日期/时间类型** | **DATE**         | 日期，格式为 `YYYY-MM-DD`<br />年月日                        | `DATE`                          |
|                   | **TIME**         | 时间，格式为 `HH:MI:SS`                                      | `TIME`                          |
|                   | **DATETIME**     | 日期和时间，格式为 `YYYY-MM-DD HH:MI:SS`<br />年月日+时分秒  | `DATETIME`                      |
|                   | **TIMESTAMP**    | 自动存储记录插入或更新的时间戳，格式为 `YYYY-MM-DD HH:MI:SS`<br />但是 2038 就不行了。 | `TIMESTAMP`                     |
|                   | **YEAR**         | 存储年份，格式为 `YYYY`，范围为 1901 到 2155                 | `YEAR`                          |
| **其他类型**      | **BOOLEAN**      | 布尔类型，表示 `TRUE` 或 `FALSE`，通常对应 `TINYINT(1)`      | `BOOLEAN`                       |
|                   | **ENUM**         | 枚举类型，定义可选值的列表                                   | `ENUM('low', 'medium', 'high')` |
|                   | **SET**          | 集合类型，可以存储一个或多个值的集合                         | `SET('a', 'b', 'c')`            |
|                   | **BLOB**         | 二进制大对象，用于存储二进制数据（如图像、文件等），最大可存储 65,535 字节 | `BLOB`                          |
|                   | **TINYBLOB**     | 极小的二进制对象，最大可存储 255 字节                        | `TINYBLOB`                      |
|                   | **MEDIUMBLOB**   | 中等大小的二进制对象，最大可存储 16,777,215 字节             | `MEDIUMBLOB`                    |
|                   | **LONGBLOB**     | 大型二进制对象，最大可存储 4,294,967,295 字节                | `LONGBLOB`                      |









#### 2.2 **CREATE DATABASE**

`CREATE DATABASE` 语句用于创建新的数据库。

##### 基本语法：
```sql
CREATE DATABASE database_name;
```

```sql
-- 创建名为 company 的数据库
CREATE DATABASE company;
```

#### 2.3 **CREATE INDEX**
`CREATE INDEX` 语句用于在表的列上创建索引，以提高查询性能。

##### 基本语法：
```sql
CREATE INDEX index_name
ON table_name (column_name);
```

##### 示例：
```sql
-- 为 employees 表的 name 列创建索引
CREATE INDEX idx_name ON employees (name);
```

#### 2.4 **CREATE VIEW**
`CREATE VIEW` 语句用于创建视图，视图是从一个或多个表中导出的虚拟表，它本身不存储数据，但可以简化复杂查询。

##### 基本语法：
```sql
CREATE VIEW view_name AS
SELECT column1, column2, ...
FROM table_name
WHERE condition;
```

##### 示例：
```sql
-- 创建一个视图，显示 salary 大于 5000 的员工信息
CREATE VIEW high_salary_employees AS
SELECT name, salary
FROM employees
WHERE salary > 5000;
```

### 3. **ALTER 语句**
`ALTER` 语句用于修改现有的数据库对象，如**表**的结构。你可以增加、修改或删除表中的列，也可以添加约束或修改索引。

![image-20240929132500549](JavaWeb2-MySQL专辑/image-20240929132500549.png)

#### 3.1 **ALTER TABLE**（增加、修改、删除列）

##### 基本语法：
```sql
-- 增加列
ALTER TABLE table_name
	ADD column_name datatype;

-- 修改列的数据类型
ALTER TABLE table_name
	MODIFY column_name datatype;

-- 删除列
ALTER TABLE table_name
	DROP COLUMN column_name;
```

##### 示例：
```sql
-- 向 employees 表中增加 age 列
ALTER TABLE employees
ADD age INT;

-- 修改 salary 列的数据类型
ALTER TABLE employees
MODIFY salary DECIMAL(12, 2);

-- 删除 age 列
ALTER TABLE employees
DROP COLUMN age;
```

![image-20240929132653416](JavaWeb2-MySQL专辑/image-20240929132653416.png)

#### 3.2 **ALTER TABLE**（修改约束）

##### 基本语法：
```sql
-- 添加主键
ALTER TABLE table_name
ADD PRIMARY KEY (column_name);

-- 添加外键约束
ALTER TABLE table_name
ADD CONSTRAINT fk_name
FOREIGN KEY (column_name) REFERENCES other_table (other_column);
```

##### 示例：
```sql
-- 向 employees 表的 id 列添加主键
ALTER TABLE employees
ADD PRIMARY KEY (id);

-- 为 employees 表添加外键，关联 departments 表
ALTER TABLE employees
ADD CONSTRAINT fk_department
FOREIGN KEY (department_id) REFERENCES departments(id);
```



### 4. **DROP 语句**

`DROP` 语句用于删除数据库对象，如**表**、**视图**、**索引**、**数据库**等。`DROP` 操作是不可逆的，被删除的对象及其所有数据将永久丢失。

#### 4.1 **DROP TABLE**
`DROP TABLE` 语句用于删除整个表及其数据。

##### 基本语法：
```sql
DROP TABLE table_name;
```

##### 示例：
```sql
-- 删除 employees 表
DROP TABLE employees;

-- 如果存在则删除 employees 表
DROP TABLE if exists employees;
```

#### 4.2 **DROP DATABASE**
`DROP DATABASE` 语句用于删除整个数据库。

##### 基本语法：
```sql
DROP DATABASE database_name;
```

##### 示例：
```sql
-- 删除 company 数据库
DROP DATABASE company;
```

#### 4.3 **DROP INDEX**
`DROP INDEX` 语句用于删除表的索引。

##### 基本语法：
```sql
DROP INDEX index_name
ON table_name;
```

##### 示例：
```sql
-- 删除 employees 表上的 idx_name 索引
DROP INDEX idx_name
ON employees;
```

#### 4.4 **DROP VIEW**
`DROP VIEW` 语句用于删除视图。

##### 基本语法：
```sql
DROP VIEW view_name;
```

##### 示例：
```sql
-- 删除视图 high_salary_employees
DROP VIEW high_salary_employees;
```

### 5. **TRUNCATE 语句**
`TRUNCATE` 语句用于快速删除表中的所有数据，但保留表的结构。`TRUNCATE` 的速度通常比 `DELETE` 更快，因为它不记录单行删除操作。

#### 5.1 **TRUNCATE TABLE**

##### 基本语法：
```sql
TRUNCATE TABLE table_name;
```

##### 示例：
```sql
-- 清空 employees 表的数据，但保留表结构
TRUNCATE TABLE employees;
```

> **注意**：`TRUNCATE` 不能触发 `DELETE` 触发器，因为它不是逐行删除，而是直接清空表。

### 6. **约束（Constraints）**

在创建或修改表时，可以应用各种约束来确保数据的完整性。常见的约束包括：

#### 6.1 **PRIMARY KEY**
- `PRIMARY KEY` 约束用于唯一标识表中的每条记录。主键列的值必须唯一且不能为空。

```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50)
);
```

#### 6.2 **FOREIGN KEY**
- `FOREIGN KEY` 约束用于维护两个表之间的关系，确保某列的值必须存在于另一个表的主键列中。

```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES departments(id)
);
```

#### 6.3 **NOT NULL**
- `NOT NULL` 约束用于确保某列不能包含 `NULL` 值。

```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
```

#### 6.4 **UNIQUE**
- `UNIQUE` 约束确保某列的所有值都是唯一的，但一个表可以有多个唯一列。

```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);
```

#### 6.5 **CHECK**
- `CHECK` 约束用于限制列中的值，确保其符合特定条件。

```sql
CREATE TABLE employees (
    id INT PRIMARY KEY,
    salary DECIMAL(10, 2),
    CHECK (salary >= 0)
);
```

### 7. **DDL 操作的特点**

#### 7.1 **自动提交**
- DDL 语句默认是**自动提交**的。这意味着一旦执行 `CREATE`、`ALTER`、`DROP`、`TRUNCATE` 等操作，它们会立即生效并自动提交，无法回滚。

#### 7.2 **不可逆**
- DDL 操作不可逆，特别是 `DROP` 操作，一旦删除，数据和结构都无法恢复。因此，执行这些操作时要非常谨慎。

#### 7.3 **影响数据库结构**
- DDL 语句用于管理数据库的结构和元数据，并不直接涉及表中数据的修改，但它可以对表中的数据完整性产生影响。例如，添加 `NOT NULL` 约束后，表中的某些列不能再接受空值。

### 8. **总结**
DDL（数据定义语言）用于定义和管理数据库的结构，包括**创建**、**修改**和**删除**表、视图、索引和数据库等对象。通过 DDL 语句，开发者可以灵活地创建和维护数据库架构，确保数据的完整性和一致性。

常见的 DDL 操作包括：
- **`CREATE`**：创建表、数据库、索引、视图等对象。
- **`ALTER`**：修改表结构或对象属性，如增加、修改或删除列和约束。
- **`DROP`**：删除表、数据库、索引、视图等对象。
- **`TRUNCATE`**：清空表中的所有数据，但保留表结构。

DDL 是数据库管理的核心部分，理解和熟练使用 DDL 语句是管理数据库系统的基本能力。

![image-20240929132201503](JavaWeb2-MySQL专辑/image-20240929132201503.png)







# DML 数据库操作

![image-20240929133255034](JavaWeb2-MySQL专辑/image-20240929133255034.png)

**DML**（Data Manipulation Language，数据操作语言）是用于操作数据库中**数据**的 SQL 语言。DML 语句用于对数据库表中的数据进行**增、删、改、查**操作，涉及的数据不会影响表的结构，只会对表中的记录进行处理。DML 是日常开发中最常使用的 SQL 语句之一。

## DML 操作的分类：
- **INSERT**：插入数据。
- **UPDATE**：更新数据。
- **DELETE**：删除数据。
- **SELECT**：查询数据（属于 DQL，即数据查询语言，但通常一起讨论）。

下面我们将详细介绍每个操作的用法和特点。



---

## 1. **INSERT：插入数据**

`INSERT` 语句用于向表中**插入数据**。可以插入单行数据，也可以一次插入多行。

![image-20240929133459322](JavaWeb2-MySQL专辑/image-20240929133459322.png)

### 1.1 **基本语法**

```sql
INSERT INTO table_name (column1, column2, ...)
VALUES (value1, value2, ...);
```

- `table_name`：要插入数据的表的名称。
- `column1, column2, ...`：要插入数据的列。
- `value1, value2, ...`：对应列的值。

### 1.2 **示例**

```sql
-- 向 employees 表中插入一条数据
INSERT INTO employees (name, salary, department_id)
VALUES ('John Doe', 5000, 3);
```

### 1.3 **一次插入多行**

```sql
-- 向 employees 表中一次插入多行数据
INSERT INTO employees (name, salary, department_id)
VALUES
    ('Alice', 6000, 2),
    ('Bob', 5500, 1),
    ('Charlie', 6500, 3);
```

### 1.4 **INSERT INTO SELECT**

`INSERT INTO SELECT` 用于从一个表中查询数据并插入到另一个表中。

```sql
-- 从 old_employees 表中选取数据插入到 employees 表中
INSERT INTO employees (name, salary, department_id)
SELECT name, salary, department_id
FROM old_employees
WHERE salary > 5000;
```

![image-20240929133851486](JavaWeb2-MySQL专辑/image-20240929133851486.png)





---

## 2. **UPDATE：更新数据**

`UPDATE` 语句用于**修改表中的数据**。它可以更新一个或多个记录的字段值。

![image-20240929135711680](JavaWeb2-MySQL专辑/image-20240929135711680.png)

### 2.1 **基本语法**

```sql
UPDATE table_name
SET column1 = value1, column2 = value2, ...
WHERE condition;
```

- `table_name`：要更新数据的表的名称。
- `column1, column2`：需要修改的列。
- `value1, value2`：要更新的值。
- `WHERE`：指定更新的条件。如果省略 `WHERE`，将更新表中的**所有行**。

### 2.2 **示例**

```sql
-- 更新 name 为 'John Doe' 的员工的工资
UPDATE employees
  SET salary = 6000
  WHERE name = 'John Doe';
```

### 2.3 **更新多列**

```sql
-- 更新 name 为 'John Doe' 的员工的工资和部门
UPDATE employees
  SET salary = 6000, department_id = 2
  WHERE name = 'John Doe';
```

### 2.4 **更新多行**

```sql
-- 将 salary 小于 5000 的员工工资统一调到 5500
UPDATE employees
  SET salary = 5500
  WHERE salary < 5000;
```

### 2.5 **注意**

- **`WHERE` 条件很重要**：`UPDATE` 语句中必须慎重使用 `WHERE` 子句，否则可能意外更新整个表的数据。
- **可以用子查询**：在 `SET` 中可以使用子查询动态设置新的值。

```sql
-- 根据其他表中的信息更新员工的工资
UPDATE employees
  SET salary = (SELECT AVG(salary) FROM employees WHERE department_id = 1)
  WHERE department_id = 1;
```







---

## 3. **DELETE：删除数据**

`DELETE` 语句用于**删除表中的数据**。它可以删除一个或多个符合条件的记录。

![image-20240929140506171](JavaWeb2-MySQL专辑/image-20240929140506171.png)

### 3.1 **基本语法**

```sql
DELETE FROM table_name
WHERE condition;
```

- `table_name`：要删除数据的表的名称。
- `WHERE`：指定要删除的条件。**如果没有 WHERE，表中的所有记录都会被删除**。

### 3.2 **示例**

```sql
-- 删除 name 为 'John Doe' 的员工记录
DELETE FROM employees
	WHERE name = 'John Doe';	
```

### 3.3 **删除多行**

```sql
-- 删除工资小于 5000 的员工记录
DELETE FROM employees
	WHERE salary < 5000;
```

### 3.4 **删除全部数据**

删除表中的所有记录，但保留表结构。

```sql
-- 删除 employees 表中的所有记录
DELETE FROM employees;
```

> **注意**：`DELETE` 语句会逐行删除数据，操作会较慢，并且会触发删除触发器。对于清空表中所有数据，可以使用 `TRUNCATE` 代替 `DELETE`，`TRUNCATE` 更高效且不会触发触发器。

### 3.5 **DELETE 与 TRUNCATE 的区别**

| **DELETE**                           | **TRUNCATE**                           |
| ------------------------------------ | -------------------------------------- |
| 删除指定条件的记录                   | 清空整个表的数据                       |
| 可以带 `WHERE` 子句删除部分数据      | 不能带 `WHERE` 子句，只能删除所有数据  |
| 逐行删除数据，速度较慢，适合小数据量 | 整体清空数据，速度快，适合大量数据删除 |
| 会触发 `DELETE` 触发器               | 不会触发任何触发器                     |
| 删除操作可回滚（在事务中）           | 删除操作不可回滚                       |

---

## 4. **SELECT：查询数据**

`SELECT` 是最常用的 DML 语句，用于从数据库中**检索数据**。它能够从一个或多个表中提取记录，并进行过滤、排序、分组等操作。

### 4.1 **基本语法**

```sql
SELECT column1, column2, ...
FROM table_name
WHERE condition;
```

- `column1, column2`：要查询的列。
- `table_name`：要查询的表的名称。
- `WHERE`：用于过滤符合条件的记录。

### 4.2 **示例**

```sql
-- 查询 employees 表中的 name 和 salary 列
SELECT name, salary
FROM employees;
```

### 4.3 **常见的 SELECT 语法扩展**

#### 4.3.1 **`WHERE` 子句：条件筛选**

```sql
-- 查询工资大于 5000 的员工
SELECT name, salary
FROM employees
WHERE salary > 5000;
```

#### 4.3.2 **`DISTINCT`：去重**

```sql
-- 查询不同的部门 ID
SELECT DISTINCT department_id
FROM employees;
```

#### 4.3.3 **`ORDER BY`：排序**

```sql
-- 按工资降序排列员工信息
SELECT name, salary
FROM employees
ORDER BY salary DESC;
```

#### 4.3.4 **`LIMIT`：限制结果数量**

```sql
-- 查询前 5 条员工记录
SELECT name, salary
FROM employees
LIMIT 5;
```

#### 4.3.5 **`GROUP BY` 和 `HAVING`：分组和聚合**

```sql
-- 按部门分组，统计每个部门的平均工资
SELECT department_id, AVG(salary)
FROM employees
GROUP BY department_id;
```

#### 4.3.6 **`JOIN`：联接表**

```sql
-- 查询员工的名字和所在部门的名称
SELECT employees.name, departments.department_name
FROM employees
JOIN departments ON employees.department_id = departments.id;
```

### 4.4 **聚合函数**

- **`COUNT()`**：统计行数。
    ```sql
    SELECT COUNT(*) FROM employees;
    ```

- **`SUM()`**：求和。
    ```sql
    SELECT SUM(salary) FROM employees;
    ```

- **`AVG()`**：平均值。
    ```sql
    SELECT AVG(salary) FROM employees;
    ```

- **`MAX()` 和 `MIN()`**：最大值和最小值。
    ```sql
    SELECT MAX(salary), MIN(salary) FROM employees;
    ```

---

## 5. **DML 操作中的事务**

DML 操作涉及对数据库的修改，因此事务管理至关重要。事务确保多个 DML 操作可以**作为一个单元**执行，要么全部成功，要么全部失败。

### 5.1 **事务控制语句**
- **`START TRANSACTION`**：开始事务。
- **`COMMIT`**：提交事务，使更改生效。
- **`ROLLBACK`**：回滚事务，撤销未提交的更改。

### 5.2 **示例**

```sql
-- 启动事务
START TRANSACTION;

-- 插入和更新操作
INSERT INTO employees (name, salary, department_id) VALUES ('Jane Doe', 6000, 2);
UPDATE employees SET salary = 7000 WHERE name = 'John Doe';

-- 提交事务
COMMIT;

-- 如果出现错误，回滚事务
ROLLBACK;
```

### 5.3 **事务 ACID 特性**

- **A（原子性）**：事务中的所有操作要么全部执行，要么全部不执行。
- **C（一致性）**：事务执行前后，数据库都必须处于一致状态。
- **I（隔离性）**：多个事务之间的操作互不干扰。
- **D（持久性）**：一旦事务提交，所做的修改将永久保存。

---

## 6. **DML 操作总结**

### 6.1 **INSERT（插入数据）**
- `INSERT INTO` 用于向表中插入一行或多行数据。
- 支持从其他表查询并插入数据（`INSERT INTO SELECT`）。

### 6.2 **UPDATE（更新数据）**
- `UPDATE` 用于修改表中的数据，必须慎重使用 `WHERE` 子句。
- 支持同时更新多个列，并可使用子查询动态更新。

### 6.3 **DELETE（删除数据）**
- `DELETE` 用于删除表中的数据，配合 `WHERE` 子句使用。
- `DELETE` 是逐行删除，删除全部数据可使用 `TRUNCATE` 提高效率。

### 6.4 **SELECT（查询数据）**
- `SELECT` 是用于从数据库中检索数据的主要语句，支持多种扩展功能，如排序、分组、联接、聚合等。
- `WHERE` 子句用于筛选数据，`ORDER BY` 用于排序，`GROUP BY` 用于分组，`JOIN` 用于联接多个表的数据。

### 6.5 **事务管理**
- 事务保证多条 DML 语句要么全部执行成功，要么全部回滚，确保数据的完整性和一致性。

DML 是开发中使用最多的 SQL 语句，掌握这些操作能够帮助你灵活地对数据库进行查询、更新、插入和删除操作，确保数据的准确性和一致性。









# DQL 数据库查询

**DQL**（Data Query Language，数据查询语言）是 SQL 中的一类用于**查询数据**的语言。它的主要作用是从数据库中**检索和提取数据**，而不对数据进行修改。DQL 语句的核心是 **`SELECT`**，这是最常用的 SQL 语句之一。

![image-20240929141005064](JavaWeb2-MySQL专辑/image-20240929141005064.png)

### 1. **DQL 的作用**
DQL 主要用于从一个或多个表中查询数据，检索的信息可以是完整的表、部分列、带有条件的记录等。通过 `SELECT` 语句，我们可以获取并展示数据库中的数据，支持条件过滤、排序、分组、连接等操作。

### 2. **`SELECT` 语句**
`SELECT` 语句是 DQL 的核心语句，用于从数据库中**提取数据**。它可以根据指定的条件、顺序、数量等参数从数据库的表中检索数据并返回给用户。

![image-20240929141500987](JavaWeb2-MySQL专辑/image-20240929141500987.png)

#### 2.1 **基本语法**
```sql
SELECT column1, column2, ...
  FROM table_name
  WHERE condition;
```

- **`column1, column2`**：要查询的列名。如果要查询所有列，可以使用 `*`。
- **`table_name`**：从哪个表中查询数据。
- **`WHERE`**：指定查询条件，用于筛选记录。

#### 示例：
```sql
-- 查询 employees 表中的 name 和 salary 列
SELECT name, salary 
	FROM employees;
```

#### 2.2 **查询所有列**
通过 `SELECT *`，可以查询表中的所有列。

```sql
SELECT * 
	FROM employees;
```

### 3. **`SELECT` 语句的扩展**

`SELECT` 语句功能非常强大，支持多种扩展操作，如去重、条件过滤、排序、分组等。下面将详细介绍这些操作。

#### 3.1 **`DISTINCT`：去除重复值**
`DISTINCT` 关键字用于去除查询结果中的重复记录。

##### 语法：
```sql
SELECT DISTINCT column1, column2, ...
	FROM table_name;
```

##### 示例：
```sql
-- 查询 employees 表中的所有部门，并去掉重复的部门
SELECT DISTINCT department_id 
	FROM employees;
```

#### 3.2 **`WHERE`：条件筛选**

![image-20240929142143639](JavaWeb2-MySQL专辑/image-20240929142143639.png)

`WHERE` 子句用于指定查询的条件，只有满足条件的记录才会返回。

##### 语法：
```sql
SELECT column1, column2, ...
  FROM table_name
  WHERE condition;
```

##### 常见条件运算符：
- `=`：等于
- `!=` 或 `<>`：不等于
- `>`、`<`、`>=`、`<=`：大于、小于、大于等于、小于等于
- `BETWEEN ... AND ...`：在某个范围内
- `IN`：在指定的列表中
- `LIKE`：模糊匹配（如 `%` 表示匹配任意字符）
- is null / is not null；
- or 

##### 示例：
```sql
-- 查询工资大于 5000 的员工
SELECT name, salary 
  FROM employees 
  WHERE salary > 5000;

-- 查询名字以 'J' 开头的员工
SELECT name 
  FROM employees 
  WHERE name LIKE 'J%';
```

![image-20240929142228356](JavaWeb2-MySQL专辑/image-20240929142228356.png)





#### 3.3 **`ORDER BY`：排序查询**

`ORDER BY` 子句用于对查询结果进行排序，可以按升序（默认）或降序排列。

##### 语法：
```sql
SELECT column1, column2, ...
  FROM table_name
  ORDER BY column1 [ASC|DESC];
```

##### 示例：
```sql
-- 按工资降序排列员工信息
SELECT name, salary 
  FROM employees 
  ORDER BY salary DESC;

-- 按部门升序排列，工资降序排列
SELECT name, department_id, salary 
  FROM employees 
  ORDER BY department_id ASC, salary DESC;
```

![image-20240929143356665](JavaWeb2-MySQL专辑/image-20240929143356665.png)





#### 3.4 **`LIMIT`：限制返回记录数**

`LIMIT` 子句用于限制返回的记录数量，特别适合分页查询。

##### 语法：
```sql
SELECT column1, column2, ...
  FROM table_name
  LIMIT number_of_rows OFFSET start_position;
```

##### 示例：
```sql
-- 查询前 5 条员工记录
SELECT name, salary 
  FROM employees 
  LIMIT 5;

-- 从第 6 条开始，查询 5 条记录
SELECT name, salary 
  FROM employees 
  LIMIT 5 OFFSET 5;
```



#### 3.5 **`GROUP BY` 和 `HAVING`：分组与过滤**

`GROUP BY` 用于将查询结果按一个或多个列进行分组，常与聚合函数（如 `COUNT`、`SUM`、`AVG` 等）一起使用。`HAVING` 用于对分组后的数据进行筛选，类似于 `WHERE`，但 `WHERE` 不能用于聚合后的结果。

##### 语法：
```sql
SELECT column1, SUM(column2)
  FROM table_name
  GROUP BY column1
  HAVING condition;
```

##### 示例：
```sql
-- 按部门统计每个部门的平均工资
SELECT department_id, AVG(salary) 
  FROM employees 
  GROUP BY department_id;

-- 只显示平均工资大于 5000 的部门
SELECT department_id, AVG(salary) 
  FROM employees 
  GROUP BY department_id 
  HAVING AVG(salary) > 5000;
```

![image-20240929142851988](JavaWeb2-MySQL专辑/image-20240929142851988.png)

![image-20240929143035457](JavaWeb2-MySQL专辑/image-20240929143035457.png)



### 4. **连接（Join）操作**

`JOIN` 操作用于将两个或多个表的数据结合在一起，基于表之间的关联关系（通常是通过外键）。连接是数据库查询中非常重要的操作，特别是在**关系型数据库**中。

#### 4.1 **INNER JOIN**
`INNER JOIN` 只返回两个表中有匹配关系的记录。

##### 语法：
```sql
SELECT columns
FROM table1
INNER JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
-- 查询员工的名字和所在部门的名字
SELECT employees.name, departments.department_name 
FROM employees
INNER JOIN departments ON employees.department_id = departments.id;
```

#### 4.2 **LEFT JOIN**
`LEFT JOIN` 返回左表中的所有记录，即使右表中没有匹配的记录。

##### 语法：
```sql
SELECT columns
FROM table1
LEFT JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
-- 查询所有员工，即使他们没有分配部门
SELECT employees.name, departments.department_name 
FROM employees
LEFT JOIN departments ON employees.department_id = departments.id;
```

#### 4.3 **RIGHT JOIN**
`RIGHT JOIN` 返回右表中的所有记录，即使左表中没有匹配的记录。

##### 语法：
```sql
SELECT columns
FROM table1
RIGHT JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
-- 查询所有部门，即使部门中没有员工
SELECT employees.name, departments.department_name 
FROM employees
RIGHT JOIN departments ON employees.department_id = departments.id;
```

#### 4.4 **FULL OUTER JOIN**
`FULL OUTER JOIN` 返回两个表中的所有记录，匹配的记录合并，未匹配的记录结果中会显示 `NULL`。

##### 语法：
```sql
SELECT columns
FROM table1
FULL OUTER JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
-- 查询所有员工和部门信息，即使员工没有分配部门或部门没有员工
SELECT employees.name, departments.department_name 
FROM employees
FULL OUTER JOIN departments ON employees.department_id = departments.id;
```





### 5. **聚合函数**

SQL 提供了一些常用的**聚合函数**，用于对数据进行汇总统计。

#### 5.1 **常见聚合函数**

- **`COUNT()`**：统计行数。 推荐使用 count*
  
    ```sql
    SELECT COUNT(*) FROM employees;
    ```
- **`SUM()`**：求和。
  
    ```sql
    SELECT SUM(salary) FROM employees;
    ```
- **`AVG()`**：求平均值。
    ```sql
    SELECT AVG(salary) FROM employees;
    ```
- **`MAX()`** 和 **`MIN()`**：求最大值和最小值。
    ```sql
    SELECT MAX(salary), MIN(salary) FROM employees;
    ```

#### 示例：
```sql
-- 查询员工的总数、平均工资、最高工资和最低工资
SELECT COUNT(*), AVG(salary), MAX(salary), MIN(salary) 
FROM employees;
```

![image-20240929142520413](JavaWeb2-MySQL专辑/image-20240929142520413.png)

![image-20240929142647331](JavaWeb2-MySQL专辑/image-20240929142647331.png)





###  6. **子查询（Subquery）**

子查询是嵌套在另一个查询中的查询，用于更复杂的查询场景。

#### 6.1 **基本语法**
```sql
SELECT column1
FROM table_name
WHERE column2 = (SELECT column FROM other_table WHERE condition);
```

#### 示例：
```sql
-- 查询工资高于所有员工平均工资的员工
SELECT name, salary 
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);
```



### 6.1 分页查询

![image-20240929143706927](JavaWeb2-MySQL专辑/image-20240929143706927.png)



![image-20240930110019585](JavaWeb2-MySQL专辑/image-20240930110019585.png)



### 7. **总结**

**DQL** 是数据库操作中最常用的一类语言，负责从数据库中查询和提取数据。其核心语句是 `SELECT`，通过 `SELECT` 语句可以完成以下操作：

- **基本查询**：通过 `SELECT` 语句从数据库中检索数据。
- **过滤条件**：使用 `WHERE` 子句筛选符合条件的数据。
- **排序**：使用 `ORDER BY` 子句对查询结果进行排序。
- **去重**：使用 `DISTINCT` 去除重复记录。
- **分组和聚合**：使用 `GROUP BY` 和 `HAVING` 实现分组汇总统计。
- **连接查询**：通过 `JOIN` 操作从多个表中获取相关联的数据。
- **聚合函数**：通过 `COUNT()`、`SUM()`、`AVG()` 等聚合函数对数据进行统计汇总。

掌握这些 DQL 操作能够帮助开发者在处理和分析数据库中的数据时更高效地完成各种任务。



## IF Case 语句

在 **MySQL** 中，**`IF`** 和 **`CASE`** 等条件控制语句用于根据某些条件来选择执行不同的操作。这些语句非常类似于编程语言中的条件控制语句，允许根据条件来决定查询或更新的结果。接下来将详细介绍它们的使用方法。

### 1. **IF 函数**
`IF` 函数用于在 SQL 语句中根据条件返回不同的值，类似于编程语言中的三元运算符。语法如下：

```sql
IF(condition, true_value, false_value)
```

- **`condition`**：条件表达式，如果条件为真则返回 `true_value`，否则返回 `false_value`。
- **`true_value`**：当条件为 `TRUE` 时返回的值。
- **`false_value`**：当条件为 `FALSE` 时返回的值。

#### 示例：
```sql
SELECT IF(salary > 5000, 'High Salary', 'Low Salary') AS salary_category
FROM employees;
```
在这个查询中，`IF` 函数会根据员工的 `salary` 是否大于 5000，返回 `'High Salary'` 或 `'Low Salary'`。

### 2. **IFNULL 函数**
`IFNULL` 函数用于检查某个字段是否为 `NULL`，如果是 `NULL` 则返回指定的值，否则返回字段本身的值。语法如下：

```sql
IFNULL(expression, value_if_null)
```

- **`expression`**：要检查是否为 `NULL` 的表达式。
- **`value_if_null`**：当表达式为 `NULL` 时返回的值。

#### 示例：
```sql
SELECT IFNULL(email, 'No Email') AS contact_email
FROM employees;
```
在这个查询中，如果 `email` 列为空 (`NULL`)，它将返回 `'No Email'`。

### 3. **CASE 语句**
`CASE` 语句是一种条件选择语句，允许根据多个条件返回不同的结果。`CASE` 语句分为两种形式：**简单 CASE** 和 **搜索 CASE**。

#### 3.1 **简单 CASE 语法**
简单 `CASE` 语句类似于 `switch` 语句，逐个检查表达式是否等于某个值，如果匹配，则返回对应的结果。

```sql
CASE expression
    WHEN value1 THEN result1
    WHEN value2 THEN result2
    ...
    ELSE default_result
END
```

- **`expression`**：要检查的值。
- **`value1`, `value2`**：用于比较的值。
- **`result1`, `result2`**：当匹配时返回的结果。
- **`default_result`**：当没有匹配时的默认结果。

#### 示例：
```sql
SELECT name,
    CASE department_id
        WHEN 1 THEN 'HR'
        WHEN 2 THEN 'Finance'
        WHEN 3 THEN 'IT'
        ELSE 'Unknown'
    END AS department_name
FROM employees;
```
在这个查询中，根据 `department_id` 的值，返回对应的部门名称。

#### 3.2 **搜索 CASE 语法**
搜索 `CASE` 语句允许你为每个 `WHEN` 语句指定一个条件表达式，而不仅仅是匹配某个值。

```sql
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ...
    ELSE default_result
END
```

#### 示例：
```sql
SELECT name,
    CASE
        WHEN salary > 7000 THEN 'High'
        WHEN salary BETWEEN 5000 AND 7000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category
FROM employees;
```
在这个查询中，`CASE` 会根据工资的范围返回 `'High'`、`'Medium'` 或 `'Low'`。

### 4. **NULLIF 函数**
`NULLIF` 函数用于比较两个表达式，如果它们相等则返回 `NULL`，否则返回第一个表达式的值。语法如下：

```sql
NULLIF(expression1, expression2)
```

- **`expression1`, `expression2`**：两个要比较的表达式。

#### 示例：
```sql
SELECT NULLIF(salary, 0) AS non_zero_salary
FROM employees;
```
在这个查询中，如果 `salary` 是 0，则返回 `NULL`，否则返回 `salary` 的值。

### 5. **COALESCE 函数**
`COALESCE` 函数返回第一个非 `NULL` 的值，适用于处理多个字段可能存在 `NULL` 的情况。语法如下：

```sql
COALESCE(expression1, expression2, ..., expression_n)
```

- **`expression1, expression2, ..., expression_n`**：要检查的多个表达式，按顺序返回第一个非 `NULL` 的值。

#### 示例：
```sql
SELECT COALESCE(mobile, email, 'No Contact Info') AS contact_info
FROM employees;
```
在这个查询中，`COALESCE` 函数将首先返回 `mobile` 列，如果它是 `NULL`，则返回 `email`，如果 `email` 也是 `NULL`，则返回 `'No Contact Info'`。

### 6. **比较 IF、CASE 和 COALESCE**
- **`IF`**：用于处理简单的二元条件判断（如 true/false 情况），只能处理两个返回值（true 和 false）。
- **`CASE`**：用于处理多条件、多值选择。适用于更复杂的条件判断，且比 `IF` 更灵活。
- **`COALESCE`**：用于处理多个可能为 `NULL` 的表达式，返回第一个非 `NULL` 的值，常用于处理多字段数据。

### 7. **示例总结**
#### 使用 `IF` 进行简单条件判断：
```sql
SELECT name, IF(salary > 5000, 'High', 'Low') AS salary_level
FROM employees;
```

#### 使用 `CASE` 实现更复杂的条件：
```sql
SELECT name,
    CASE
        WHEN salary > 10000 THEN 'Very High'
        WHEN salary > 5000 THEN 'High'
        ELSE 'Low'
    END AS salary_category
FROM employees;
```

#### 使用 `COALESCE` 处理多个可能为空的字段：
```sql
SELECT name, COALESCE(phone, email, 'No Contact Info') AS contact_info
FROM employees;
```

### 总结
MySQL 提供了多种条件处理函数，能够应对不同的查询需求：
- **`IF`**：适合简单的二元条件判断。
- **`CASE`**：处理多条件选择，适用于复杂的条件判断。
- **`IFNULL`** 和 **`COALESCE`**：适合处理 `NULL` 值的处理。
- **`NULLIF`**：比较两个表达式，相等则返回 `NULL`。

这些条件函数的合理使用可以使查询逻辑更灵活和高效。

















# 多表前提：外键约束

**外键约束（Foreign Key Constraint）**是关系型数据库中的一种约束，用于维护数据库表之间的**关系**以及**数据的完整性**。它通过一个表的列引用另一个表的**主键**或唯一键，确保两个表之间的数据保持一致，防止孤立记录的产生。

### 1. **外键的作用**
外键约束的主要作用是通过建立表与表之间的关联，确保数据库中的数据具有以下特点：
- **数据一致性**：外键确保从表的某一列值必须在主表的主键列中存在，防止从表中的记录引用了不存在的父表记录。
- **数据完整性**：通过限制插入、删除、更新操作，确保数据的一致性和完整性。

### 2. **外键的定义**
外键通常定义在从表中，用来引用主表的主键或唯一键。创建外键时，可以选择是否让外键在插入、更新或删除时执行一些**级联操作**。

#### 2.1 **基本语法**
在 MySQL 中，定义外键的语法如下：

```sql
CREATE TABLE table_name (
    column_name1 datatype,
    column_name2 datatype,
    ...
    FOREIGN KEY (column_name) REFERENCES parent_table(parent_column)
);
```

- **`column_name`**：从表中作为外键的列，该列的值必须与主表的 `parent_column` 列相匹配。
- **`parent_table`**：父表（主表）的名称。
- **`parent_column`**：主表的主键或唯一键列。

#### 示例：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
```
在这个例子中，`orders` 表中的 `user_id` 列是外键，它引用了 `users` 表中的 `user_id` 列，这意味着 `orders` 表中的 `user_id` 值必须在 `users` 表中存在。

![image-20240930113504841](JavaWeb2-MySQL专辑/image-20240930113504841.png)



### 3. **外键约束的常见操作**

#### 3.1 **外键插入限制**
外键的一个基本作用是**确保引用完整性**。例如，如果从表的某个字段是外键，那么它必须指向父表中的一条有效记录。否则，插入操作将会失败。

```sql
-- 插入一个用户的订单，前提是该用户存在于 users 表中
INSERT INTO orders (order_id, user_id, order_date)
VALUES (1, 100, '2023-09-22');  -- 如果 user_id = 100 在 users 表中不存在，此操作将失败。
```

#### 3.2 **外键删除限制**
外键可以限制父表中记录的删除。例如，如果在从表中有数据引用了主表中的记录，则不能删除主表中的记录。

```sql
-- 删除 users 表中的记录，如果在 orders 表中引用了 user_id = 100，则删除会失败
DELETE FROM users WHERE user_id = 100;
```

#### 3.3 **外键更新限制**
类似于删除操作，外键可以限制主表中记录的更新。如果更新了主表中记录的主键值，而从表中引用了该主键，则更新操作会失败，除非使用了某些级联操作。

### 4. **外键的级联操作**

外键约束支持**级联操作**，即当主表的记录被删除或更新时，自动对从表执行相应的操作。MySQL 中常用的级联操作包括：

#### 4.1 **ON DELETE CASCADE**
当主表的记录被删除时，自动删除从表中所有引用该记录的行。

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
```
在这个例子中，如果 `users` 表中的某个 `user_id` 被删除，`orders` 表中所有引用该 `user_id` 的订单记录也会自动删除。

#### 4.2 **ON UPDATE CASCADE**
当主表中的主键被更新时，自动更新从表中的外键值。

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON UPDATE CASCADE
);
```
在这里，如果 `users` 表中的 `user_id` 发生变化，则 `orders` 表中所有引用该 `user_id` 的记录也会自动更新。

#### 4.3 **ON DELETE SET NULL**
当主表中的记录被删除时，将从表中引用该记录的外键字段设置为 `NULL`。

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);
```
在这个例子中，如果 `users` 表中的某个 `user_id` 被删除，`orders` 表中的 `user_id` 列将自动设置为 `NULL`。

#### 4.4 **ON UPDATE SET NULL**
当主表中的记录被更新时，将从表中引用该记录的外键字段设置为 `NULL`。

#### 4.5 **ON DELETE RESTRICT 和 ON UPDATE RESTRICT**
`RESTRICT` 选项表示如果主表中有被从表引用的记录，则禁止删除或更新主表中的记录。

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT
);
```
在这个示例中，如果 `orders` 表中有记录引用了 `users` 表中的某个 `user_id`，则不能删除或更新 `users` 表中的该 `user_id`。



### 5. **创建和删除外键**

#### 5.1 **在创建表时定义外键**
可以在创建表时直接定义外键。

```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
```

#### 5.2 **在现有表中添加外键**
如果表已经创建，可以使用 `ALTER TABLE` 语句添加外键。

```sql
ALTER TABLE orders
ADD CONSTRAINT fk_user_id FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE;
```

#### 5.3 **删除外键**
可以使用 `ALTER TABLE` 删除外键约束。

```sql
ALTER TABLE orders
DROP FOREIGN KEY fk_user_id;
```



### 6. **外键的注意事项**

#### 6.1 **外键字段的数据类型**
外键字段的**数据类型**和长度必须与主表的主键或唯一键字段保持一致，否则无法创建外键。例如，如果主表的主键是 `INT` 类型，那么外键字段也必须是 `INT` 类型。

#### 6.2 **索引**
MySQL 要求外键引用的字段必须是主键或**具有唯一约束**的字段。此外，从表中的外键列通常会自动建立索引，以提高查询性能。

#### 6.3 **外键与性能**
虽然外键能确保数据的完整性，但它也会对性能产生一些影响，特别是在进行大量插入、删除或更新操作时。因此，在高性能要求的场景中，有时会选择**手动维护数据的完整性**，而不使用外键约束。



### 7. **外键的优势与缺点**

#### 7.1 **优势**
- **数据完整性**：外键约束可以确保表与表之间的数据一致性和完整性，防止孤立的记录出现。
- **自动化操作**：通过级联操作，可以自动管理相关数据的更新或删除，减少手动维护的复杂性。

#### 7.2 **缺点**
- **性能问题**：外键在执行插入、删除和更新操作时，会增加额外的检查，导致性能下降。
- **复杂性增加**：当数据库结构复杂时，维护外键约束以及其级联规则可能会变得复杂。



### 8. **外键的实际应用场景**

外键常见于以下场景：
- **用户和订单**：用户表和订单表之间，订单表中的外键 `user_id` 引用用户表中的 `user_id`，确保每个订单都属于一个有效的用户。
- **商品与分类**：商品表和分类表之间，商品表中的 `category_id` 引用分类表中的 `category_id`，确保每个商品都属于一个有效的分类。
- **学生与课程**：学生表和课程表之间，通过外键来管理选课系统，确保学生选课的合法性。



### 总结

外键约束是 MySQL 中用于确保数据一致性和完整性的强大工具。它通过在从表中定义一个外键来引用主表的主键，从而维护表与表之间的关联关系。通过外键的级联删除、级联更新功能，数据库可以自动管理相关的数据，简化操作流程。然而，由于外键约束在性能上的开销，实际开发中需根据具体情况决定是否使用外键。





# 物理外键和逻辑外键

![image-20240930115025990](JavaWeb2-MySQL专辑/image-20240930115025990.png)

在数据库设计中，**物理外键**和**逻辑外键**是两种处理数据库表之间关系的方式，尽管它们最终的目标是确保数据的关联性和一致性，但它们的实现方式不同。接下来我将详细介绍两者的区别及其应用场景。

### 1. **物理外键（Physical Foreign Key）**

**物理外键**是在数据库中通过数据库管理系统（DBMS）本身的外键约束功能显式定义的外键约束。也就是说，数据库系统通过外键来维护数据的完整性，并且在插入、更新或删除数据时，数据库系统会自动检查外键约束，确保引用的完整性。

#### 特点：
- **数据库强制约束**：数据库系统会根据定义的外键约束强制实施检查。
- **自动数据一致性**：数据库在进行数据修改（如插入、更新、删除）时会自动确保数据的一致性。例如，如果尝试插入从表中没有对应主表记录的外键值，数据库会拒绝执行插入操作。
- **级联操作**：物理外键可以设置级联删除或更新，删除或更新主表中的记录时，从表会自动同步进行删除或更新。
- **数据一致性由数据库维护**：数据的完整性检查和关系约束是由数据库管理系统自动维护的，减少了应用层的复杂性。

#### 示例：
```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
```
在这个例子中，`orders` 表中的 `user_id` 是一个物理外键，它引用 `users` 表中的 `user_id`。当 `users` 表中的某个用户被删除时，`orders` 表中引用该用户的所有订单记录会自动删除（通过 `ON DELETE CASCADE`）。

#### 优势：
- **自动化管理**：数据库系统会自动确保数据的一致性和完整性，减少了开发者在应用层的工作。
- **可靠性强**：物理外键是数据库内置的强制约束，减少了因人为错误导致数据不一致的风险。
- **维护方便**：级联操作可以自动删除或更新相关记录，避免手动维护多表关系。

#### 缺点：
- **性能开销**：由于每次插入、删除或更新时，数据库必须执行外键检查，可能会影响性能，尤其是在高并发和大量数据的情况下。
- **灵活性较低**：物理外键约束是数据库级别的硬性规则，在某些需要更灵活数据处理的场景下可能不适用。

### 2. **逻辑外键（Logical Foreign Key）**

**逻辑外键**则是一种通过应用程序或业务逻辑来实现的外键关系，而不是依靠数据库的外键约束。换句话说，数据库中并没有明确定义外键约束，而是通过应用代码或业务逻辑来确保表与表之间的关系和数据一致性。

#### 特点：
- **应用程序控制**：数据库本身不执行外键约束的检查，而是由应用程序在进行插入、更新、删除操作时，主动去维护和检查数据的一致性。
- **灵活性高**：由于没有数据库层面的硬性约束，开发者可以在应用程序逻辑中自由决定何时、如何检查数据一致性。
- **不依赖数据库约束**：可以跨多个数据库或数据源保持一致性，尤其适用于一些分布式系统或 NoSQL 数据库等不支持物理外键的场景。
- **数据一致性由应用程序维护**：由于没有数据库强制执行外键约束，数据一致性完全依赖于开发者在应用层的实现。

#### 示例：
```sql
-- 假设没有显式定义外键约束
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE
);

-- 在应用程序层面进行数据一致性检查
-- 例如，在插入订单时，手动检查用户是否存在
```

在这个例子中，`orders` 表的 `user_id` 没有物理外键约束。在插入数据时，应用程序必须手动检查 `users` 表中是否存在相应的 `user_id`。

#### 优势：
- **灵活性高**：逻辑外键允许开发者根据具体业务需求灵活处理数据的关联性，适用于分布式数据库和高性能场景。
- **性能更优**：因为没有数据库层的外键检查，插入、删除和更新操作会更快，适合高并发的场景。
- **跨数据库实现**：在分布式系统中，逻辑外键可以用于维护跨多个数据库或不同类型数据存储系统之间的关系。

#### 缺点：
- **数据一致性风险**：由于数据库没有强制检查外键约束，数据一致性完全依赖应用程序的正确实现，可能会因为开发者的疏忽或错误导致数据不一致。
- **开发复杂度增加**：应用层代码需要额外的逻辑来维护数据一致性，例如，在插入数据之前手动检查关联表的数据是否存在。
- **维护成本较高**：随着系统复杂度的增加，维护逻辑外键的代码和规则会变得更加复杂。

### 3. **物理外键 vs 逻辑外键的对比**

| **比较维度**     | **物理外键（Physical Foreign Key）**     | **逻辑外键（Logical Foreign Key）** |
| ---------------- | ---------------------------------------- | ----------------------------------- |
| **实现方式**     | 通过数据库的外键约束显式定义             | 通过应用程序的逻辑维护              |
| **数据一致性**   | 数据库系统强制执行，自动检查一致性       | 完全依赖应用程序的逻辑，手动检查    |
| **性能**         | 插入、更新、删除时有外键检查，性能稍低   | 没有数据库层的外键检查，性能更好    |
| **灵活性**       | 灵活性较低，必须遵循数据库约束           | 灵活性高，适用于复杂或分布式场景    |
| **自动级联**     | 支持自动级联删除或更新                   | 需要手动实现级联逻辑                |
| **维护复杂度**   | 数据库层面维护，开发者工作量小           | 需要开发者手动维护，工作量较大      |
| **适用场景**     | 适用于数据一致性要求严格的小型、中型项目 | 适用于大型、高并发或分布式系统场景  |
| **跨数据库支持** | 只适用于单一数据库系统                   | 可以跨多个数据库或数据源            |

### 4. **使用场景分析**

#### 4.1 **物理外键的适用场景**
- **中小型项目**：物理外键适合中小型项目，尤其是数据一致性非常重要的场景。例如，订单管理系统、用户和权限系统等场景中，使用物理外键可以减少开发人员的工作量，确保数据库自动维护数据一致性。
- **单一数据库系统**：物理外键适合单一数据库系统，数据库本身支持外键约束的情况。对于不需要跨多个数据库的系统，物理外键非常有效。

#### 4.2 **逻辑外键的适用场景**
- **高并发和大规模系统**：逻辑外键适用于高并发、大规模或分布式系统中。由于物理外键可能带来性能开销，在这些系统中逻辑外键能够提供更高的性能，并允许开发者灵活控制数据一致性。
- **分布式数据库或 NoSQL 数据库**：在一些分布式数据库（如 Cassandra）或不支持外键的数据库（如 MongoDB）中，逻辑外键是实现数据关联性的唯一方法。

### 5. **选择物理外键还是逻辑外键**

- **如果项目规模较小，性能要求不高**，并且需要保证数据的一致性和完整性，建议使用**物理外键**，这可以减少开发和维护的复杂性，数据库会自动管理数据的关系。
  
- **如果项目规模大、高并发，或者是分布式系统**，则可以考虑使用**逻辑外键**，这种方式更灵活，但需要开发人员对数据一致性进行严格的手动控制。

### 总结

**物理外键**和**逻辑外键**是数据库设计中的两种不同方法，各有优缺点。物理外键依赖数据库系统自动管理数据关系，能确保数据的完整性和一致性，但在某些情况下可能影响性能；而逻辑外键则提供了更高的灵活性，适合分布式系统和高性能需求的场景，但需要开发者在应用层手动维护数据的关系。

在选择使用物理外键还是逻辑外键时，应该根据项目的规模、性能需求、数据复杂性和业务需求进行权衡。











# 多表的设计

**MySQL 多表设计**是数据库设计的核心内容，尤其在设计**关系型数据库**时，正确的多表设计能够提高数据的结构化程度，降低数据冗余，并确保数据一致性和可扩展性。在实际项目中，我们经常使用**多表设计**来表达实体之间的关系，比如用户和订单、课程和学生、商品和类别等。

以下是 MySQL 中多表设计的一些重要概念和常见的关系模型。



### 1. **多表设计的基本原则**

- **范式**：设计表时，应遵循数据库设计的范式（如第一范式、第二范式、第三范式），以确保数据结构的合理性和减少数据冗余。
- **避免冗余**：通过将数据划分到多个表中，可以减少数据重复，尤其是对于常常变化的数据（如地址、联系方式等），应该单独存放到独立的表中。
- **主键与外键**：每张表应该有主键，表示该表中的唯一标识。通过外键来表示表与表之间的关联。



### 2. **常见的表关系**

#### 2.1 **一对一关系**

**一对一关系**指的是一个表中的某一行只能与另一个表中的一行关联。通常，一对一关系用于存储附加信息，或者将不常用的字段拆分出来。

- **设计方法**：可以通过两个表共享相同的主键来实现，或者通过外键约束来维护一对一关系。

##### 示例：
假设我们有一张用户表 `users`，存储用户的基本信息，同时我们想把用户的详细信息（如地址、身份证号等）存储在另一张表 `user_details` 中。

```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE user_details (
    user_id INT PRIMARY KEY,
    address VARCHAR(255),
    id_number VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
```

在这里，`users` 和 `user_details` 表之间存在一对一的关系，`user_details` 表通过 `user_id` 作为外键与 `users` 表关联。

![image-20240930115637117](JavaWeb2-MySQL专辑/image-20240930115637117.png)





#### 2.2 **一对多关系**

**一对多关系**是最常见的数据库关系，它表示一个表中的一行数据可以与另一个表中的多行数据相关联。例如，一个用户可以拥有多个订单。

- **设计方法**：通过在多方表中引入一个外键，指向主表的主键。
- 外键约束。

##### 示例：
我们有一张 `users` 表存储用户信息，另一张 `orders` 表存储用户的订单信息。一个用户可以有多个订单。

```sql
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
```

在这里，`orders` 表中的 `user_id` 列是 `users` 表的外键，表示一个用户可以拥有多个订单。

![image-20240930112235284](JavaWeb2-MySQL专辑/image-20240930112235284.png)







#### 2.3 **多对多关系**

**多对多关系**表示一个表中的一行可以与另一个表中的多行关联，反之亦然。例如，一个学生可以选多门课，一门课可以有多个学生选修。

- **设计方法**：需要引入**中间表**来解决多对多关系。中间表通常包含两个外键，分别指向两个相关的表。

##### 示例：
假设有 `students` 表存储学生信息，`courses` 表存储课程信息，一个学生可以选多门课，而一门课程可以被多个学生选修。我们需要一个 `enrollments` 表作为中间表来处理多对多关系。

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50)
);

CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);
```

在这里，`enrollments` 是中间表，记录学生与课程的多对多关系。

![image-20240930115751610](JavaWeb2-MySQL专辑/image-20240930115751610.png)





### 3. **多表设计中的外键约束**

外键（**Foreign Key**）是用来建立表与表之间关系的重要手段。外键在表中用来引用另一个表的主键，并维护数据的完整性。

#### 外键的作用：
- **确保数据一致性**：外键可以确保引用的记录在父表中存在，从而防止孤立的记录。
- **自动级联操作**：可以设置外键在父表记录删除或更新时，自动在子表中执行相应的操作。

#### 外键的级联操作：
- **ON DELETE CASCADE**：当删除父表的记录时，自动删除子表中引用该记录的行。
- **ON UPDATE CASCADE**：当父表记录的主键发生更新时，自动更新子表中的外键。
  
##### 示例：
```sql
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE ON UPDATE CASCADE
);
```
在这个示例中，若 `users` 表中的 `user_id` 被删除，则 `orders` 表中引用该用户的订单记录也会被自动删除。





### 4. **多表查询**

在多表设计中，数据经常存储在不同的表中，因此需要通过**多表查询**来获取相关的数据。最常见的多表查询是**连接查询**（`JOIN`）。

#### 4.1 **INNER JOIN（内连接）**
内连接返回两个表中匹配的行，如果没有匹配的记录则不会返回。

##### 示例：
查询所有用户及其订单信息：
```sql
SELECT users.username, orders.order_id, orders.total_amount
FROM users
INNER JOIN orders ON users.user_id = orders.user_id;
```

#### 4.2 **LEFT JOIN（左连接）**
左连接返回左表的所有记录，即使右表中没有匹配的记录。

##### 示例：
查询所有用户及其订单信息，如果没有订单，用户信息仍然显示：
```sql
SELECT users.username, orders.order_id, orders.total_amount
FROM users
LEFT JOIN orders ON users.user_id = orders.user_id;
```

#### 4.3 **RIGHT JOIN（右连接）**
右连接与左连接相反，返回右表的所有记录，即使左表中没有匹配的记录。

#### 4.4 **CROSS JOIN（交叉连接）**
交叉连接会返回两个表的笛卡尔积，结果是两个表中每一行的组合。



### 5. **多表设计中的规范化**

**数据库规范化**是通过将数据划分到多个表来消除数据冗余，并确保数据的完整性。常见的范式包括：

- **第一范式（1NF）**：确保每列中的值都是原子的，不可再分。
- **第二范式（2NF）**：确保每个非主键列完全依赖于主键。
- **第三范式（3NF）**：确保每个非主键列不传递依赖于主键。

通过多表设计和规范化，可以确保数据存储更加合理，避免重复数据的出现。



### 6. **反规范化与性能优化**

尽管数据库设计通常遵循规范化原则，但在实际应用中，有时为了**性能优化**，会进行**反规范化**。反规范化的主要目的是减少复杂查询的开销，将部分冗余数据保存在表中以减少查询时的联表操作。例如，将一些统计字段直接存储在主表中，而不是每次查询时计算。



### 7. **多表设计的常见实践**

1. **实体关系图（ER 图）**：在设计复杂的多表关系时，可以先使用 ER 图（Entity-Relationship Diagram）来展示表与表之间的关系，帮助规划数据库结构。
2. **索引优化**：多表设计中，查询涉及多个表的连接和条件查询，可以通过建立适当的索引来提高查询效率。
3. **数据完整性**：使用外键约束、触发器等机制，确保表与表之间的数据一致性和完整性。





### 总结

在 MySQL 多表设计中，通过合理地划分数据到不同的表，可以减少数据冗余、提高数据一致性并增强数据库的可扩展性。常见的表关系有一对一、一对多和多对多，结合使用主键、外键和范式设计，可以让数据库结构更为清晰。同时，通过连接查询、索引和适当的反规范化，可以确保多表设计在性能上也能达到要求。







# 多表查询

**多表查询**是指在数据库中查询来自两个或多个表的数据，并根据表之间的关系（如外键、关联列等）整合成一组结果。它是关系型数据库查询中非常重要的技术，特别是在涉及到复杂业务逻辑和数据之间有明显关系的情况下。





在 MySQL 中，多表查询通常通过**连接（JOIN）**操作实现。此外，还可以通过子查询、联合查询等方式来处理多表之间的数据关系。下面我将详细介绍 MySQL 中多表查询的几种常见方法。



### 1. **JOIN 查询（连接查询）**

**JOIN** 操作是多表查询最常用的方式，用于在两个或多个表之间建立关联。**JOIN** 可以将表中基于某些条件的数据组合在一起，形成一个联合的数据集。

#### 1.1 **INNER JOIN（内连接）**

**INNER JOIN** 只返回两个表中存在匹配关系的行。即当两个表中至少有一行满足连接条件时，才会返回结果。如果没有匹配关系的行，则不会被返回。

##### 语法：
```sql
SELECT columns
FROM table1
INNER JOIN table2 ON table1.column = table2.column;
```

##### 示例：
假设有两张表：
- `employees`（员工表）：包含员工的 `employee_id` 和 `name`。
- `departments`（部门表）：包含部门的 `department_id` 和 `department_name`。

现在需要查询每个员工及其所属的部门名称。

```sql
SELECT employees.name, departments.department_name
FROM employees
INNER JOIN departments ON employees.department_id = departments.department_id;
```

这条查询语句将只返回那些在 `employees` 和 `departments` 表中存在匹配关系的记录。

![image-20240930124230693](JavaWeb2-MySQL专辑/image-20240930124230693.png)







#### 1.2 **LEFT JOIN（左连接）**

**LEFT JOIN 返回左表中的所有记录**，即使右表中没有匹配的记录。对于右表中没有匹配的数据，其值会返回 `NULL`。

##### 语法：
```sql
SELECT columns
FROM table1
LEFT JOIN table2 ON table1.column = table2.column;
```

##### 示例：
如果想要查询所有员工的信息，即使他们没有分配部门，仍然返回员工的名字和部门信息，可以使用 `LEFT JOIN`。

```sql
SELECT employees.name, departments.department_name
FROM employees
LEFT JOIN departments ON employees.department_id = departments.department_id;
```

如果某个员工没有分配部门，那么 `departments.department_name` 的值会是 `NULL`。

![image-20240930124600322](JavaWeb2-MySQL专辑/image-20240930124600322.png)



#### 1.3 **RIGHT JOIN（右连接）**

**RIGHT JOIN** 与 `LEFT JOIN` 类似，**区别在于返回的是右表中的所有记录，即使左表中没有匹配的记录**。

##### 语法：
```sql
SELECT columns
FROM table1
RIGHT JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
SELECT employees.name, departments.department_name
FROM employees
RIGHT JOIN departments ON employees.department_id = departments.department_id;
```

这条语句会返回所有部门的名称，即使某个部门没有员工，结果中 `employees.name` 会是 `NULL`。





#### 1.4 **FULL OUTER JOIN（全外连接）**

**FULL OUTER JOIN** 返回两个表中所有的记录，无论它们是否匹配。如果某一方表中没有匹配记录，则返回 `NULL`。MySQL 不直接支持 `FULL OUTER JOIN`，可以通过 `UNION` 来实现。

##### 语法：
```sql
SELECT columns
FROM table1
LEFT JOIN table2 ON table1.column = table2.column
UNION
SELECT columns
FROM table1
RIGHT JOIN table2 ON table1.column = table2.column;
```

##### 示例：
```sql
SELECT employees.name, departments.department_name
FROM employees
LEFT JOIN departments ON employees.department_id = departments.department_id
UNION
SELECT employees.name, departments.department_name
FROM employees
RIGHT JOIN departments ON employees.department_id = departments.department_id;
```

这将返回所有员工和所有部门的信息，确保即使没有匹配的数据也会显示。



#### 1.5 **CROSS JOIN（交叉连接）** 笛卡尔积

**CROSS JOIN** 是笛卡尔积，即将表 A 的每一行与表 B 的每一行进行组合，通常在没有 `ON` 条件的 `JOIN` 时会默认生成笛卡尔积。

##### 语法：
```sql
SELECT columns
FROM table1
CROSS JOIN table2;
```

##### 示例：
```sql
SELECT employees.name, departments.department_name
FROM employees
CROSS JOIN departments;
```

假设 `employees` 表中有 10 个员工，`departments` 表中有 5 个部门，则会生成 10 * 5 = 50 条结果。





### 2. **子查询（Subquery）**

**子查询**是在 **SQL 查询中嵌套一个查询语句**，子查询的结果可以作为外部查询的输入。子查询可以用于替代某些情况下的连接查询。

![image-20240930124907128](JavaWeb2-MySQL专辑/image-20240930124907128.png)

#### 标量子查询：

![image-20240930125124510](JavaWeb2-MySQL专辑/image-20240930125124510.png)

 ![image-20240930125516415](JavaWeb2-MySQL专辑/image-20240930125516415.png)

#### 列子查询：

![image-20240930125628392](JavaWeb2-MySQL专辑/image-20240930125628392.png)

#### 行子查询：

![image-20240930125757227](JavaWeb2-MySQL专辑/image-20240930125757227.png)

![image-20240930125850242](JavaWeb2-MySQL专辑/image-20240930125850242.png)

#### 表子查询：

![image-20240930130152645](JavaWeb2-MySQL专辑/image-20240930130152645.png)











#### 2.1 **在 `SELECT` 中使用子查询**

子查询可以嵌入在 `SELECT` 语句中，作为一个计算列来返回特定的值。

##### 示例：
假设我们想要查询每个员工的名字以及他们的订单总数，使用 `orders` 表（订单表）。

```sql
SELECT employees.name,
    (SELECT COUNT(*) FROM orders WHERE orders.employee_id = employees.employee_id) AS order_count
FROM employees;
```

这个查询会在每行员工的记录中嵌入一个子查询，统计该员工的订单数量。

#### 2.2 **在 `WHERE` 子句中使用子查询**

子查询可以用于 `WHERE` 子句中，以限定查询的范围。

##### 示例：
查询所有曾下过订单的员工信息：

```sql
SELECT * FROM employees
WHERE employee_id IN (SELECT employee_id FROM orders);
```

这个查询会查找所有在 `orders` 表中出现的员工，并返回他们的详细信息。

#### 2.3 **在 `FROM` 子句中使用子查询**

子查询可以出现在 `FROM` 子句中，作为临时表使用。

##### 示例：
查询每个部门的平均工资，首先创建一个包含每个员工工资的子查询，再在外层查询中计算平均值。

```sql
SELECT department_id, AVG(salary)
FROM (SELECT department_id, salary FROM employees) AS employee_salary
GROUP BY department_id;
```



### 3. **UNION 查询**

**UNION** 操作符用于将两个或多个 `SELECT` 语句的结果组合成一个结果集。`UNION` 会自动消除重复的行，若想保留重复行，可以使用 `UNION ALL`。

#### 3.1 **UNION 基本语法**

```sql
SELECT columns FROM table1
UNION
SELECT columns FROM table2;
```

#### 示例：
假设我们有两张表：`employees` 和 `managers`，它们都有 `name` 和 `salary` 字段。现在我们想要查询所有的员工和经理名单。

```sql
SELECT name, salary FROM employees
UNION
SELECT name, salary FROM managers;
```

#### 3.2 **UNION ALL**

`UNION ALL` 不会去除重复的行，而是将两个结果集直接合并。

##### 示例：
```sql
SELECT name, salary FROM employees
UNION ALL
SELECT name, salary FROM managers;
```





### 4. **自连接（Self Join）**

**自连接** 是指同一个表与自己进行连接查询，通常用于查找表中某些记录的相对关系，如层次结构或关系数据。

#### 4.1 **基本语法**

```sql
SELECT A.column, B.column
FROM table_name A
JOIN table_name B ON A.some_column = B.some_column;
```

#### 示例：
假设在 `employees` 表中，每个员工都有一个 `manager_id`，指向该员工的经理的 `employee_id`。为了查询每个员工及其经理的名字，可以使用自连接。

```sql
SELECT e.name AS employee_name, m.name AS manager_name
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id;
```

这个查询会返回员工及其经理的配对。





### 5. **多表查询的实际应用**

多表查询在实际开发中非常常见，尤其是当业务场景涉及多个实体之间的复杂关系时。以下是一些常见的实际应用场景：

#### 5.1 **查询订单及其相关客户信息**

假设我们有一个 `orders` 表（订单表）和 `customers` 表（客户表），查询订单及其对应的客户信息。

```sql
SELECT orders.order_id, orders.order_date, customers.customer_name
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id;
```

#### 5.2 **统计每个部门的员工数量**

假设我们有 `employees` 表（员工表）和 `departments` 表（部门表），查询每个部门的员工数量。

```sql
SELECT departments.department_name, COUNT(employees.employee_id) AS employee_count
FROM departments
LEFT JOIN employees ON departments.department_id = employees.department_id
GROUP BY departments.department_name;
```





### 6. **性能优化建议**

多表查询虽然功能强大，但在处理大数据集时，可能会导致性能问题。以下是一些优化建议：

- **索引**：确保在连接的列上创建适当的索引，能够显著提高查询性能。
- **避免笛卡尔积**：使用 `JOIN` 时，要确保 `ON` 子句条件合适，避免意外生成过多的笛卡尔积结果。
- **合理使用子查询和连接**：对于简单查询，尽量使用 `JOIN`。对于复杂逻辑，可以考虑使用子查询，但避免嵌套过深的子查询。
- **使用 `EXPLAIN` 分析查询性能**：可以通过 `EXPLAIN` 查看查询的执行计划，识别瓶颈，优化性能。





### 总结

多表查询是 MySQL 中非常重要的查询技术，能够帮助开发者从多个表中提取和组合数据。常见的多表查询方式包括 `JOIN`、子查询、`UNION` 和自连接。合理运用这些查询方式，结合索引和优化手段，可以有效提升数据查询的效率，满足复杂的业务需求。













# 事务

在 **SQL** 中，**事务（Transaction）** 是数据库操作的一个重要概念。它指的是由一组 SQL 语句组成的逻辑单元，这些语句要么全部执行成功并提交，要么在发生错误时全部回滚，确保数据的**一致性**、**完整性**和**隔离性**。事务可以有效管理并发操作，避免数据不一致的情况。

本文将从事务的定义、特性、SQL 中的事务控制语句、隔离级别、事务的并发问题等方面全面详细地介绍 **SQL 中的事务**。

---

## 1. **什么是事务？（Transaction）**

**事务** 是由多个 SQL 语句组成的一个工作单元。这些操作被视为一个整体，要么全部执行成功，要么完全不执行。它确保了数据库在遇到错误或异常情况时，能够保持数据的完整性和一致性。

### 事务的核心功能：
- **确保数据的一致性**：事务使得即使发生了部分操作失败或系统崩溃，数据库仍然处于一致的状态。
- **批量执行**：事务允许将一系列操作作为一个单元执行，以便批量处理多个语句，并决定是提交所有更改还是回滚所有更改。

### 事务的典型例子：
假设你要进行银行转账，操作包括：
1. 从账户 A 中扣款 100 元。
2. 向账户 B 中增加 100 元。

这两个操作必须作为一个事务来处理，要么同时成功，要么同时失败。否则，如果只执行了其中一个操作，数据库就会出现错误数据。

---





## 2. **事务的 ACID 特性**

事务的四大核心特性被称为 **ACID**，它们确保事务的可靠性。ACID 分别是：
- **A（Atomicity，原子性）**：事务中的所有操作要么全部成功，要么全部回滚。在任何情况下，不会有部分操作成功而其他操作失败的情况。
- **C（Consistency，一致性）**：事务执行前后，数据库必须保持一致性。无论事务是否成功或失败，数据库的状态都应该是合法的。
- **I（Isolation，隔离性）**：多个事务并发执行时，彼此不会相互影响，每个事务的中间状态对其他事务不可见。
- **D（Durability，持久性）**：一旦事务提交，所做的修改将永久保存在数据库中，即使系统崩溃数据也不会丢失。

### 详细解释：
- **原子性** 确保了事务要么完全执行，要么完全不执行。
- **一致性** 保证了数据始终保持有效状态。
- **隔离性** 防止了多个事务之间的干扰，尤其在并发执行时。
- **持久性** 则保证了事务成功提交后，数据的永久保存。

---



## 3. **SQL 中的事务控制语句**

为了控制事务的行为，SQL 提供了一些常用的事务控制语句，用于开启、提交和回滚事务。

![image-20240930130828750](JavaWeb2-MySQL专辑/image-20240930130828750.png)

### 3.1 **START TRANSACTION**

用于显式地开启一个事务，通常在一个事务块的开始处使用。在这个语句之后的所有操作都会包含在该事务内，直到执行 `COMMIT` 或 `ROLLBACK`。

```sql
START TRANSACTION;
-- 或 BEGIN;
```

### 3.2 **COMMIT**

`COMMIT` 用于提交当前事务的所有更改，使之永久生效。事务提交后，所有的修改将不可逆。

```sql
COMMIT;
```

### 3.3 **ROLLBACK**

只要有一个操作失败，我们就要回滚事务。

`ROLLBACK` 用于回滚当前事务，即撤销自事务开始以来所做的所有修改，将数据库恢复到事务开始时的状态。

```sql
ROLLBACK;
```

### 3.4 **SAVEPOINT**

`SAVEPOINT` 用于在事务中创建一个保存点，可以在发生错误时回滚到该保存点，而不必回滚整个事务。

```sql
SAVEPOINT savepoint_name;
```

### 3.5 **ROLLBACK TO SAVEPOINT**

`ROLLBACK TO SAVEPOINT` 用于回滚到指定的保存点，而不是回滚整个事务。

```sql
ROLLBACK TO SAVEPOINT savepoint_name;
```

### 3.6 **SET AUTOCOMMIT**

MySQL 默认开启 `AUTOCOMMIT` 模式，即每一条 SQL 语句都会自动作为一个事务提交。你可以使用以下命令关闭或开启自动提交模式。

```sql
SET AUTOCOMMIT = 0; -- 关闭自动提交，手动控制事务
SET AUTOCOMMIT = 1; -- 开启自动提交
```

---



## 4. **事务的隔离级别**

在并发操作中，多个事务同时访问数据库，可能会产生一些并发问题。事务的**隔离性**决定了一个事务在执行过程中是否可见其他事务的未提交修改。SQL 标准定义了四种**事务隔离级别**，从低到高分别是：

1. **READ UNCOMMITTED**（未提交读）
2. **READ COMMITTED**（提交读）
3. **REPEATABLE READ**（可重复读）
4. **SERIALIZABLE**（可串行化）

### 4.1 **READ UNCOMMITTED**（未提交读）
- 事务可以读取其他事务尚未提交的修改，可能会导致**脏读**（Dirty Read）。
- **脏读**：一个事务读取了另一个事务未提交的数据，而这些数据可能会被回滚。

##### 示例：
```sql
SET TRANSACTION ISOLATION LEVEL READ UNCOMMITTED;
```

### 4.2 **READ COMMITTED**（提交读）
- 事务只能读取其他事务已经提交的修改，避免了脏读问题。
- 但在同一事务中，如果某一行数据在不同时间点被读取，可能会看到不一致的值（即**不可重复读**）。

##### 示例：
```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
```

### 4.3 **REPEATABLE READ**（可重复读）
- 事务在开始执行时，所有已读取的数据在整个事务内保持一致。即使其他事务提交了数据修改，当前事务仍然看到开始时的数据。
- 解决了**不可重复读**问题，但可能会遇到**幻读**（Phantom Read）。

##### 示例：
```sql
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;
```

### 4.4 **SERIALIZABLE**（可串行化）
- 最严格的隔离级别，事务完全串行化执行，避免了所有并发问题，但代价是性能较差。

##### 示例：
```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;
```

### 隔离级别的选择：
- **READ UNCOMMITTED** 和 **READ COMMITTED** 性能较高，但可能存在脏读或不可重复读的问题。
- **REPEATABLE READ** 是 MySQL InnoDB 的默认隔离级别，能够避免大多数问题，性能较好。
- **SERIALIZABLE** 最安全，但性能最差，通常用于对数据一致性要求极高的场景。

---





## 5. **事务中的并发问题**

在多用户并发访问数据库时，可能会遇到以下几种典型问题，了解这些问题可以帮助我们选择合适的隔离级别：

### 5.1 **脏读（Dirty Read）**
- 事务 A 读取了事务 B 修改但尚未提交的数据，事务 B 随后回滚，导致事务 A 读取到错误数据。
- 解决方法：使用 **READ COMMITTED** 或更高的隔离级别。

### 5.2 **不可重复读（Non-repeatable Read）**
- 事务 A 在两次读取同一行数据时，看到不同的结果，因为事务 B 在事务 A 进行第二次读取前修改并提交了该数据。
- 解决方法：使用 **REPEATABLE READ** 或更高的隔离级别。

### 5.3 **幻读（Phantom Read）**
- 事务 A 查询满足某个条件的记录集，事务 B 插入了一些新的记录，导致事务 A 再次查询时发现额外的记录（幻像）。
- 解决方法：使用 **SERIALIZABLE** 隔离级别。

---





## 6. **事务的实际应用场景**

事务常用于需要保证数据一致性的场景，例如：

### 6.1 **银行转账**
在银行系统中，转账操作通常涉及多个步骤，且必须确保所有步骤要么全部完成，要么全部失败。例如：
1. 从账户 A 扣款。
2. 向账户 B 存款。
   

这两个操作应该作为一个事务进行处理，以防止只有部分操作成功而导致的资金不一致问题。

```sql
START TRANSACTION;

UPDATE accounts SET balance = balance - 100 WHERE account_id = 'A';
UPDATE accounts SET balance = balance + 100 WHERE account_id = 'B';

COMMIT;
```

### 6.2 **订单系统**
在电商平台中，创建订单时涉及到多张表的操作（如订单表、订单详情表、库存表等），需要通过事务来保证订单创建的原子性。

```sql
START TRANSACTION;

INSERT INTO orders (order_id, customer_id, order_date) VALUES (...);
INSERT INTO order_items (order_id, product_id, quantity) VALUES (...);
UPDATE products SET stock = stock - 1 WHERE product_id = 'X';

COMMIT;
```

---





## 7. **总结**

**事务** 是 SQL 中用于确保数据一致性和完整性的一个关键机制。事务通过 **ACID** 特性（原子性、一致性、隔离性、持久性）来管理复杂的数据库操作，并通过不同的**隔离级别**控制并发事务之间的交互。

### 事务的关键点：
- **原子性** 保证所有操作作为一个整体执行。
- **一致性** 确保事务执行前后数据库状态的一致性。
- **隔离性** 防止事务间的相互干扰。
- **持久性** 确保事务提交后数据永久保存。

SQL 提供了 `START TRANSACTION`、`COMMIT`、`ROLLBACK` 等控制语句，以及不同的隔离级别来处理并发问题。在实际应用中，选择适当的隔离级别和设计合理的事务结构能够大幅提高数据库的性能和数据一致性。









# 索引 

![image-20240930131321734](JavaWeb2-MySQL专辑/image-20240930131321734.png)

**SQL 中的索引（Index）** 是数据库性能优化的一个重要工具。通过在数据库表的列上创建索引，能够显著加快查询速度，尤其是在处理大量数据时，索引对于提高读操作的效率非常有帮助。然而，索引的创建、维护和使用需要合理设计，否则可能带来负面影响。

接下来，我们将以系统化、框架化的方式详细介绍 **SQL 中的索引**，从索引的定义、类型、创建、优化、使用场景、优缺点等各个方面展开讨论。

---

## 1. **索引的概念**

### 1.1 **什么是索引？**

索引是一种数据库对象，通常用于加速数据的查询。可以把索引类比为一本书的目录，它记录了表中某些字段的值和对应记录的位置。当查询数据时，数据库会先查找索引，而不是直接扫描整个表，索引能够快速定位到数据的位置，从而加速查询。

![image-20240930132437250](JavaWeb2-MySQL专辑/image-20240930132437250.png)

### 1.2 **索引的作用**

- **加速查询**：索引通过减少数据库需要扫描的数据量，显著加快了 SELECT 查询的执行速度。
- **加快排序和分组**：索引也可以用于优化 `ORDER BY` 和 `GROUP BY` 操作。
- **唯一性约束**：索引可以强制数据库表的某列具有唯一值，避免重复数据。

### 1.3 **索引的结构**

索引通常采用 **B-Tree** 或 **哈希表** 这样的数据结构来存储。常见的索引结构有：
- **B-Tree 索引**：最常见的索引结构，适用于大多数查询场景。
- **哈希索引**：在等值查询时具有极高的效率，但不适用于范围查询。
- ![image-20240930132708238](JavaWeb2-MySQL专辑/image-20240930132708238.png)

---





## 2. **索引的类型**

### 2.1 **单列索引（Single Column Index）**

单列索引是最基础的索引类型，即索引只作用于表中的某一列。它适用于针对某个特定字段的查询加速。

![image-20240930132059764](JavaWeb2-MySQL专辑/image-20240930132059764.png)

#### 示例：
```sql
CREATE INDEX idx_employee_name ON employees (name);
```
在 `employees` 表中的 `name` 列上创建了一个单列索引，用于加速基于 `name` 列的查询。



### 2.2 **复合索引（Composite Index）**

复合索引（也叫多列索引）是指在表的多个列上创建的索引，适用于多列组合查询场景。复合索引遵循“最左前缀原则”，即索引可以用于从第一列到连续列的查询。

#### 示例：
```sql
CREATE INDEX idx_employee_name_dept ON employees (name, department_id);
```
这个索引既可以加速 `(name)` 列的查询，也可以加速 `(name, department_id)` 的查询，但无法单独加速 `(department_id)` 的查询。



### 2.3 **唯一索引（Unique Index）**

唯一索引保证了列中的值是唯一的，适用于那些需要唯一约束的列。唯一索引不仅加速查询，还可以确保数据不重复。

#### 示例：
```sql
CREATE UNIQUE INDEX idx_employee_email ON employees (email);
```
这个索引不仅能加速查询，还可以确保 `email` 列中的值是唯一的。



### 2.4 **主键索引（Primary Key Index）**

主键索引是数据库自动为主键列创建的唯一索引，每个表只能有一个主键。主键索引在保证唯一性的同时，还能加速查询。

#### 示例：
```sql
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100)
);
```
`employee_id` 是主键列，数据库会为它自动创建主键索引。



### 2.5 **全文索引（Full-text Index）**

全文索引用于加速大文本字段的查询，特别是 `LIKE` 或全文检索场景，通常用于搜索引擎应用中。MySQL 中的 InnoDB 和 MyISAM 引擎支持全文索引。

#### 示例：
```sql
CREATE FULLTEXT INDEX idx_content ON articles (content);
```
这个索引适用于加速对 `content` 列的大文本内容的全文检索。



### 2.6 **哈希索引（Hash Index）**

哈希索引是一种基于哈希表的数据结构，适用于快速的等值查询（`=`），但不支持范围查询或排序操作。MySQL 的 `MEMORY` 引擎使用哈希索引。

#### 示例：
```sql
CREATE INDEX idx_employee_id_hash ON employees (employee_id) USING HASH;
```
哈希索引加速基于 `employee_id` 的等值查询。


### 2.7 **空间索引（Spatial Index）**

空间索引是用于加速地理空间数据（如 `POINT`、`LINESTRING` 等）的查询，通常用于 GIS 系统。

#### 示例：
```sql
CREATE SPATIAL INDEX idx_location ON geodata (location);
```

---







## 3. **创建和管理索引**

### 3.1 **创建索引**

索引可以在创建表时定义，也可以在表创建后通过 `CREATE INDEX` 命令添加。

#### 基本语法：
```sql
CREATE [UNIQUE] INDEX index_name ON table_name (column1, column2, ...);
```

### 3.2 **删除索引**

如果某个索引不再需要，可以使用 `DROP INDEX` 来删除索引。

#### 示例：
```sql
DROP INDEX idx_employee_name ON employees;
```

### 3.3 **查看索引**

你可以通过 `SHOW INDEX` 命令查看某张表中的索引。

#### 示例：
```sql
SHOW INDEX FROM employees;
```

### 3.4 **ALTER TABLE 方式创建或删除索引**

除了 `CREATE INDEX` 语句，你也可以在 `ALTER TABLE` 语句中添加或删除索引。

#### 示例：
```sql
ALTER TABLE employees ADD INDEX idx_employee_age (age);
ALTER TABLE employees DROP INDEX idx_employee_name;
```

---







## 4. **索引的工作原理**

### 4.1 **B-Tree 索引**

B-Tree 是大多数数据库系统默认使用的索引类型。B-Tree 是一种自平衡的树结构，每个节点可以有多个子节点，具有快速的查找、插入、删除和范围查询能力。

B-Tree 索引适用于大多数查询类型，尤其是：
- **等值查询**：如 `WHERE name = 'Alice'`。
- **范围查询**：如 `WHERE age BETWEEN 20 AND 30`。
- **排序查询**：如 `ORDER BY`、`GROUP BY`。

### 4.2 **哈希索引**

哈希索引基于哈希表实现，哈希表能够根据键的哈希值直接定位数据，查找速度非常快。哈希索引仅适用于**等值查询**（如 `=`），不适用于范围查询（如 `BETWEEN`）。

### 4.3 **全文索引**

全文索引通过将文本分词、倒排索引等技术实现高效的全文检索，常用于搜索引擎和博客系统等需要处理大量文本数据的应用中。

---





## 5. **索引的使用场景**

### 5.1 **适合使用索引的场景**

- **频繁的查询**：如果某列经常用于 `SELECT` 语句中的 `WHERE` 子句，适合为该列创建索引。
- **经常用于排序或分组**：如 `ORDER BY`、`GROUP BY` 等操作，尤其是在大数据量时，索引可以显著提高查询效率。
- **唯一性约束**：索引可以帮助确保某些列的唯一性，例如用户名、电子邮件等场景。
- **多表连接**：在 `JOIN` 操作中，索引能够加快表与表之间的连接查询。

### 5.2 **不适合使用索引的场景**

- **频繁更新的列**：如果某列经常被更新或删除，索引的维护开销会很大。频繁更新的列不适合建立索引。
- **小表**：对于数据量非常小的表，全表扫描的效率可能比使用索引更高。
- **低选择性列**：例如性别字段（只有 "男" 和 "女" 两个值），索引效果不明显，因为选择性过低。

---





## 6. **索引的优点和缺点**

### 6.1 **优点**

- **加速查询**：索引显著提高 `SELECT` 语句的执行速度，尤其是针对大数据量时。
- **加速排序和分组**：对于 `ORDER BY` 和 `GROUP BY` 操作，索引可以帮助快速排序和分组。
- **强制唯一性**：唯一索引可以确保某列的数据唯一性，防止插入重复数据。

### 6.2 **缺点**

- **插入、更新、删除操作变慢**：由于索引需要维护，增加、删除或更新数据时会增加额外的开销，尤其是有大量索引时。
- **占用磁盘空间**：索引是独立于数据存储的，它占用额外的磁盘空间，特别是在大表中创建多个索引时，空间消耗较大。
- **维护成本**：索引的创建、更新和优化都需要消耗一定的计算资源，频繁的索引维护可能会影响系统性能。
- ![image-20240930132508842](JavaWeb2-MySQL专辑/image-20240930132508842.png)

---





## 7. **索引优化技巧**

### 7.1 **最左前缀原则**

复合索引的使用遵循最左前缀原则。即当查询中使用了复合索引的最左边的一列或多列时，索引才能被有效利用。

#### 示例：
```sql
CREATE INDEX idx_name_age ON employees (name, age);
```

在以下查询中，索引会被使用：
```sql
SELECT * FROM employees WHERE name = 'Alice'; 
SELECT * FROM employees WHERE name = 'Alice' AND age = 25;
```

但在下面的查询中，索引不会被使用：
```sql
SELECT * FROM employees WHERE age = 25;  -- 因为跳过了最左列（name）
```

### 7.2 **避免使用函数操作**

在 `WHERE` 子句中使用函数操作会使索引失效，因为数据库在使用索引时需要完全匹配字段。

#### 示例：
```sql
SELECT * FROM employees WHERE YEAR(birthdate) = 1990;  -- 索引失效
```

可以改为：
```sql
SELECT * FROM employees WHERE birthdate BETWEEN '1990-01-01' AND '1990-12-31';  -- 索引生效
```

### 7.3 **合理选择索引类型**

不同场景适合不同类型的索引：
- **等值查询** 使用哈希索引。
- **范围查询和排序** 使用 B-Tree 索引。
- **全文检索** 使用全文索引。

### 7.4 **使用 `EXPLAIN` 分析查询**

`EXPLAIN` 命令可以显示查询的执行计划，帮助识别查询中是否正确使用了索引。

#### 示例：
```sql
EXPLAIN SELECT * FROM employees WHERE name = 'Alice';
```

---





## 8. **索引的实际案例分析**

### 8.1 **单列查询加速**

假设有一张员工表，包含 100 万条记录，表结构如下：

```sql
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    department_id INT
);
```

为了加速基于 `name` 的查询，我们可以创建单列索引：

```sql
CREATE INDEX idx_employee_name ON employees (name);
```

### 8.2 **复合查询加速**

如果我们经常需要根据 `name` 和 `department_id` 进行查询，可以创建复合索引：

```sql
CREATE INDEX idx_name_dept ON employees (name, department_id);
```

这将加速如下查询：
```sql
SELECT * FROM employees WHERE name = 'Alice' AND department_id = 3;
```

---





## 总结

**SQL 中的索引** 是提高数据库查询性能的关键工具。通过合理设计索引，可以显著加快 `SELECT` 查询、排序、分组等操作。然而，索引的使用也有其缺点，包括对写操作的影响、占用额外存储空间等。为了达到最优的性能，数据库设计者需要根据具体业务需求合理选择索引类型，避免滥用索引，并通过 `EXPLAIN` 分析工具持续优化查询。

索引设计的关键在于：
1. **了解业务查询模式**，为常用的查询操作创建合适的索引。
2. **平衡读写性能**，避免过度使用索引导致写性能下降。
3. **定期维护和优化**，通过分析查询执行计划，调整索引策略。
