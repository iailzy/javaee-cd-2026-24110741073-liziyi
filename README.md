# 心屿 · 校园心理咨询预约与匿名树洞

![Java](https://img.shields.io/badge/Java-21-2f6f4e)
![Servlet](https://img.shields.io/badge/Servlet-6.1-3f7d62)
![JSP](https://img.shields.io/badge/JSP-JSTL%203.0-7ca58e)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4b7f8a)
![Tomcat](https://img.shields.io/badge/Tomcat-11-d9a56f)

“心屿”是一套面向高校学生、心理咨询师和心理中心管理员的心理支持系统。

项目采用经典 MVC 分层，强调隐私保护、风险筛查、匿名表达和温暖可信赖的桌面端体验。

## 课程信息

- 题目：校园心理咨询预约与匿名树洞
- 抽题编号：DS. 41C
- 学号：24110741073
- 姓名：李子依
- 仓库：`javaee-cd-2026-24110741073-liziyi`

## 功能

### 学生端

- 浏览咨询师、选择日期和空闲时段、提交预约。
- 查看预约审核状态、取消尚未开始的预约。
- 查看由咨询师开放的咨询记录摘要。
- 提交或更新服务评价。
- 匿名发布树洞内容，按心情分类并为他人送上支持。
- 完成 PHQ-9 和 GAD-7 心理筛查，查看风险等级和求助资源。
- 维护个人资料、性别、简介和密码。
- 接收预约、审核、记录、评价和测评相关站内通知。

### 咨询师端

- 审核预约、查看日程和处理冲突时段。
- 填写咨询摘要、状态评估、建议及后续关注。
- 查看学生测评风险、逐题答案和跟进状态。
- 将高风险测评标记为待跟进、已联系、已预约或已结案。
- 以专业身份回应匿名树洞。

### 管理员端

- 查看平台预约、满意度和高风险测评统计。
- 审核匿名树洞内容。
- 搜索用户、按角色筛选、启停账号。
- 重置临时密码并创建咨询师账号。
- 维护用户性别与基础资料。

## 技术栈

- JDK 21
- Maven 3.9+
- Servlet 6.1
- JSP + JSTL 3.0
- JDBC
- MySQL 8.0
- Tomcat 11
- JUnit 5

## 架构

```text
Browser
  -> EncodingFilter / CsrfFilter / AuthFilter
  -> NotificationFilter / SecurityHeadersFilter
  -> Servlet Controller
  -> DAO / JDBC
  -> MySQL
  -> JSP + JSTL View
```

课程文档：

- [需求规格说明书](docs/需求/需求规格说明书.md)
- [架构设计说明书](docs/设计/架构设计说明书.md)
- [数据库设计说明书](docs/设计/数据库设计说明书.md)
- [接口清单](docs/设计/接口清单.md)
- [架构决策记录 ADR](docs/设计/ADR.md)
- [测试用例集](docs/测试/测试用例集.md)
- [测试报告](docs/测试/测试报告.md)
- [缺陷登记与回归记录](docs/测试/缺陷登记与回归记录.md)
- [AI 协作记录](AI_LOG.md)
- [提交信息规范](CONTRIBUTING.md#提交信息规范)
- [第二轮评语整改说明](docs/评审/第二轮评语整改说明.md)

## 项目结构

```text
src/main/java/com/campus/
  controller/     Servlet 控制器
  dao/            JDBC 数据访问
  filter/         编码、权限、CSRF、通知和安全响应头
  model/          实体模型
  service/        评分、通知和登录限流
  util/           数据库、密码、时间与通用工具
src/main/webapp/
  assets/         CSS、JS、图片和图标
  WEB-INF/views/  JSP 与公共布局
src/test/         JUnit 5 单元测试
db/               完整建库脚本和增量迁移
docs/需求/        需求规格、用例图和验收标准
docs/设计/        架构、数据库、接口和 ADR
docs/测试/        测试用例、测试报告和缺陷回归
docs/screenshots/ 公开界面截图
scripts/          提交信息校验脚本
.githooks/        Git 提交钩子
AI_LOG.md         AI 协作记录
.gitmessage       提交信息规范模板
```

## 界面预览

### 登录

![登录页](docs/screenshots/login.png)

### 注册

![注册页](docs/screenshots/register.png)

### 危机支持

![帮助页](docs/screenshots/help.png)

## 快速开始

### 1. 初始化数据库

```powershell
mysql -u root -p < db/campus_psychology.sql
```

已有旧数据库时，按编号执行 `db/migrations/` 中尚未应用的脚本。

### 2. 配置数据库密码

提交到仓库的 [db.properties](src/main/resources/db.properties) 默认不包含真实密码。

推荐设置环境变量：

```powershell
$env:DB_PASSWORD="你的MySQL密码"
```

也可以创建本机私有配置，该文件不会进入 Git 或 WAR：

```text
C:\Users\你的用户名\.campus-psychology\db.properties
```

内容：

```properties
jdbc.password=你的MySQL密码
```

支持以下环境变量覆盖：

```text
DB_URL
DB_USER
DB_PASSWORD
APP_DB_CONFIG
```

### 3. 构建

```powershell
mvn clean package
```

部署文件：

```text
target/campus_psychology_system.war
```

### 4. 部署到 Tomcat

将 WAR 放入 Tomcat `webapps`，启动 Tomcat 后访问：

```text
http://localhost:8080/campus_psychology_system/
```

IDEA 中请将应用上下文配置为 `/campus_psychology_system`。

### 5. IDEA 本地运行步骤

1. 使用 IDEA 打开项目根目录，等待 Maven 完成依赖导入。
2. 在 `Run/Debug Configurations` 中新增 `Tomcat Server -> Local`，选择 Tomcat 11。
3. 在 `Deployment` 中添加 `campus-psychology-system:war exploded`，将 Application context 设置为 `/campus_psychology_system`。
4. 推荐在运行配置的 Environment variables 中设置 `DB_PASSWORD=你的MySQL密码`，或使用第 2 步中的本机私有配置文件。
5. 启动 Tomcat，访问 `http://localhost:8080/campus_psychology_system/`。

如果出现 `Access denied for user 'root'@'localhost' (using password: NO)`，请检查 IDEA 运行配置是否继承了 `DB_PASSWORD`，以及 `C:\Users\你的用户名\.campus-psychology\db.properties` 是否包含正确密码。该文件允许 UTF-8 BOM，加载器会自动处理。

## 演示账号

| 角色 | 用户名 | 密码 |
| --- | --- | --- |
| 学生 | `student` | `student123` |
| 咨询师 | `counselor` | `counselor123` |
| 管理员 | `admin` | `admin123` |

演示密码仅用于本地课程展示，部署到公网前必须修改。

## 测试

```powershell
mvn test
```

当前测试覆盖：

- PHQ-9 / GAD-7 评分。
- 自伤相关条目触发的风险升级。
- BCrypt 密码校验。
- 登录失败限流。
- 性别字段规范化和显示文案。

## 安全设计

- BCrypt 密码哈希。
- CSRF Token。
- 登录失败限流。
- 角色路径权限过滤。
- Session 版本校验，密码重置后旧会话失效。
- 安全响应头。
- 数据库密码不进入公开仓库和 WAR。
- 树洞不保存发布者身份。

## 数据隐私说明

心理测评和咨询记录属于敏感信息。本项目用于课程设计与功能演示，不构成医疗诊断。正式部署前应补充 HTTPS、访问审计、数据备份、字段加密、隐私授权和个人信息删除机制。

如出现明确的自伤或伤人风险，应优先联系校园心理中心、辅导员、急救服务或心理援助热线。

## AI 工具使用声明

本项目在需求梳理、架构评审、代码实现与审查、测试设计、缺陷修复和文档润色过程中使用了 Codex AI 辅助。所有 AI 生成的代码与文档均经过人工审查、修改，并在本地完成构建、测试和页面验证。

详细协作过程、提示要点、产出摘要和采纳修改情况见 [AI_LOG.md](AI_LOG.md)。

## License

[MIT](LICENSE)
