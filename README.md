# sql-coursework

数据库课程的建表与查询练习，按章节分脚本，每个脚本都能在 MySQL 8.0 上直接顺序执行。

## 脚本

| 文件 | 内容 |
|---|---|
| sql/01_schema.sql | 门诊子系统五张表：科室、医生、患者、挂号、处方 |
| sql/02_queries.sql | 本章练习的十条查询：多表连接、分组统计、子查询、窗口函数 |

## 用法

```bash
mysql -uroot -p < sql/01_schema.sql
mysql -uroot -p outpatient < sql/02_queries.sql
```

## 说明

- 建表全部带字符集 utf8mb4，外键显式命名
- 查询脚本每段前有注释写出考察点，方便对照课堂讲义
- 里面用的样例数据是手工造的，不涉及任何真实患者信息

## 备注

第二个脚本依赖第一个建好的库，先跑 01 再跑 02。

## JDBC 示例

`src/main/java/db/JdbcDemo.java` 用最朴素的 JDBC 读回上面第 3 条查询的结果，跑之前先执行 `sql/01_schema.sql`。
