# Contributing

感谢你关注“心屿”。

## 提交问题

请说明：

- 使用的 JDK、Maven、MySQL 和 Tomcat 版本。
- 可以稳定复现的步骤。
- 预期结果和实际结果。
- 相关日志，但请先删除数据库密码、学号、姓名和咨询内容。

## 提交代码

1. 从默认分支（当前为 `master`）创建功能分支。
2. 保持 MVC 分层，不把 SQL 写进 JSP。
3. 所有 SQL 必须使用参数化查询。
4. 新增数据库字段时同时提供迁移脚本。
5. 新增业务规则时补充测试。
6. 提交前执行：

```powershell
mvn clean package
```

## 提交信息规范

提交信息必须包含“模块名”“动作”和正文。第一行格式为：

```text
<模块>: <动作>
```

正文至少写一句，说明本次修改的内容、原因或验证结果。

示例：

```text
auth: 修复登录页 CSRF 令牌重复生成

补充登录失败次数清理和会话令牌校验说明。
```

### 模块名对照表

| 模块 | 使用场景 |
| --- | --- |
| `auth` | 登录、退出、密码与会话认证 |
| `profile` | 个人资料、性别、联系方式和密码维护 |
| `appointment` | 预约、取消、审核、时段和评价 |
| `record` | 咨询记录与摘要 |
| `assessment` | PHQ-9、GAD-7、风险等级和跟进 |
| `treehole` | 匿名树洞、审核、支持和回应 |
| `notification` | 站内通知和未读状态 |
| `student` | 学生端跨模块页面与流程 |
| `counselor` | 咨询师端跨模块页面与流程 |
| `admin` | 管理端治理和统计 |
| `ui` | 样式、布局、交互与桌面端体验 |
| `security` | CSRF、权限、限流、安全响应头和密钥配置 |
| `db` | 建库脚本、迁移、索引、约束和数据修复 |
| `docs` | README、需求、设计、测试和 AI 记录 |
| `test` | 单元测试、回归测试和测试数据 |
| `build` | Maven、部署、CI 和构建配置 |
| `chore` | 与业务无直接关系的工程维护 |

禁止使用 `update`、`fix`、`change`、`modify`、`修改`、`提交` 等笼统动作，也禁止空正文。根目录 `.gitmessage` 提供提交模板，`.githooks/commit-msg` 调用 `scripts/check-commit-message.sh` 进行本地校验，GitHub Actions CI 会对推送或 PR 中的新提交执行相同检查。

本地启用方式：

```powershell
git config --local commit.template .gitmessage
git config --local core.hooksPath .githooks
```

Linux 和 macOS 克隆仓库后首次启用时，如文件没有执行权限，请运行：

```bash
chmod +x .githooks/commit-msg scripts/check-commit-message.sh
```

### 提交前自查清单

- [ ] 提交标题符合 `<模块>: <动作>`，且不是 `update`、`fix` 等笼统描述。
- [ ] 提交正文写明修改内容、原因或验证方式。
- [ ] 一个提交只处理一个明确主题。
- [ ] 接口或路由变化已同步 `docs/设计/接口清单.md`，并运行 `bash scripts/verify-controller-routes.sh`。
- [ ] 数据库字段或约束变化已增加迁移脚本并更新数据库设计说明。
- [ ] 提交前运行 `mvn test`；交付前运行 `mvn clean package`。
- [ ] 未提交数据库密码、真实个人信息、Token、私钥或真实咨询内容。
- [ ] AI 参与内容已同步记录到 `AI_LOG.md`，且经过人工审查修改。

提交前请确认一个提交只处理一个明确主题。

## 隐私

不要提交真实学生信息、咨询记录、数据库密码、日志中的个人信息或生产环境密钥。
