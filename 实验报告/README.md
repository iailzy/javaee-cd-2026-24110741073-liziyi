# 实验报告说明

本目录保存课程实验一至实验八的完整报告。项目数据库演进与各版本迁移脚本的业务背景如下。

## 数据库演进

| 迁移版本 | 业务背景 | 主要变更 |
| --- | --- | --- |
| `002_add_user_profile.sql` | 个人中心需要维护简介 | 为 `users` 增加 `bio` 字段并初始化演示简介 |
| `003_add_appointment_feedback.sql` | 已完成咨询需要服务评价 | 新增 `appointment_feedback`、评分约束和顾问评价索引 |
| `004_anonymize_demo_students.sql` | 公开演示不应暴露历史学生身份 | 将固定演示账号的姓名、学号替换为占位信息 |
| `005_add_notifications.sql` | 预约、审核和树洞状态需要站内提醒 | 新增 `notifications` 和初始通知数据 |
| `006_add_session_version.sql` | 修改或重置密码后旧会话需要失效 | 为 `users` 增加 `session_version` |
| `007_add_assessments.sql` | 增加 PHQ-9、GAD-7 风险筛查 | 新增测评、逐题答案、学生外键和答案唯一约束 |
| `008_rename_demo_students.sql` | 界面演示需要稳定的虚构展示姓名 | 对展示姓名进行受控覆盖，不恢复真实身份信息 |
| `009_add_gender.sql` | 注册、个人中心和创建咨询师需要性别选项 | 为 `users` 增加 `gender` 并初始化演示数据 |
| `010_add_assessment_follow_up.sql` | 高风险测评需要负责人、备注和跟进闭环 | 增加跟进字段、负责人外键，并统一复合风险索引 |
| `011_fix_assessment_counselor_fk.sql` | 删除咨询师不能阻断测评记录 | 将负责人外键调整为 `ON DELETE SET NULL` |

完整设计说明见 `docs/设计/数据库设计说明书.md`，初始化建库脚本为 `db/campus_psychology.sql`。
