# TPC-H 数据库综合实验

本仓库包含 TPC-H 数据库综合实验的 SQL 脚本、周探索题代码和实验报告模板。

## 文件说明

- `sql/01_schema.sql`：创建 `TPCH` 数据库、8 张基本表及完整性约束。
- `sql/02_seed_data.sql`：插入关联测试数据。
- `sql/03_required_tasks.sql`：任务 3 至任务 7，包括约束验证、复杂查询和库存预警触发器。
- `sql/04_weekly_exploration.sql`：第 2、3、4、5、7、8 周各选一道探索题。
- `docs/REPORT_TEMPLATE.md`：实验报告编写模板。
- `screenshots/`：保存运行截图。

## 执行顺序

1. 在 MySQL 8.0 或更高版本中执行 `sql/01_schema.sql`。
2. 执行 `sql/02_seed_data.sql`。
3. 执行 `sql/03_required_tasks.sql`。
4. 按需要执行 `sql/04_weekly_exploration.sql` 中的周探索题。
5. 将运行截图放入 `screenshots/`，按 `docs/REPORT_TEMPLATE.md` 整理报告后导出为 PDF。

任务 3 中的错误测试语句默认已注释。请逐条取消注释、单独执行并截图，不要批量执行。
