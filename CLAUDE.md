# Claude Skills Collection - 项目说明

## 项目结构

```
claude-skills-collection/
├── skills/                   # 所有技能目录
│   ├── xlsx/                # Excel 处理技能
│   ├── pdf/                 # PDF 处理技能
│   ├── docx/                # Word 处理技能
│   ├── pptx/                # PowerPoint 处理技能
│   ├── notebooklm/          # NotebookLM 集成
│   ├── canvas-design/       # 视觉设计
│   ├── imagen/              # 图像生成
│   ├── frontend-design/     # 前端设计
│   ├── mcp-builder/         # MCP 构建工具
│   ├── skill-creator/       # 技能创建模板
│   ├── git-pushing/         # Git 自动化
│   ├── test-fixing/         # 测试修复
│   ├── root-cause-tracing/  # 根因分析
│   └── ...                  # 其他技能
├── install.sh               # 一键安装脚本
├── README.md                # 项目说明
├── CLAUDE.md                # 本文件
└── .gitignore               # Git 忽略规则
```

## 技能开发规范

### 基本结构

每个技能应包含：

```
skill-name/
├── SKILL.md          # 必需：技能说明文档
├── LICENSE.txt       # 可选：许可证
├── scripts/          # 可选：辅助脚本
├── requirements.txt  # 可选：Python 依赖
└── README.md         # 可选：额外说明
```

### SKILL.md 格式

```markdown
# 技能名称

简要描述技能功能（一句话）

## 使用场景

- 场景1
- 场景2

## 使用方法

具体步骤说明

## 依赖要求

- 工具1
- 工具2

## 注意事项

...
```

## 发布流程

1. **更新技能** - 修改对应技能目录
2. **更新 README** - 更新技能列表和描述
3. **测试安装** - 运行 `install.sh` 测试
4. **提交 PR** - 推送到分支并创建 PR
5. **版本发布** - 合并后创建 Git Release

## 版本管理

- 遵循语义化版本 (Semver)
- 主版本号：重大变更
- 次版本号：新增功能
- 修订号：bug 修复

## 贡献指南

欢迎贡献新技能！请确保：

1. 技能经过充分测试
2. 包含清晰的 SKILL.md
3. 遵循现有目录结构
4. 更新 README.md 中的技能列表
