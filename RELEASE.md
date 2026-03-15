# Khoj Pro v1.0.0 发布说明

## 新功能

### 🇨🇳 中文模型支持
- **Zhipu GLM-4** - 智谱 AI 旗舰模型，中文理解最佳
- **DeepSeek Chat** - 高性价比通用对话模型
- **DeepSeek Coder** - 专业编程辅助模型

### 🚀 一键部署
- Docker 容器化部署
- 环境变量配置
- 自动健康检查

## 技术实现

### 新增文件
```
src/khoj/processor/conversation/zhipu/
  ├── __init__.py
  └── zhipu_chat.py

src/khoj/processor/conversation/deepseek/
  ├── __init__.py
  └── deepseek_chat.py

src/khoj/database/migrations/
  └── 0100_add_zhipu_deepseek_model_type.py
```

### 修改文件
```
src/khoj/database/models/__init__.py  - 添加 ModelType.ZHIPU/DEEPSEEK
src/khoj/routers/helpers.py           - 添加路由支持
```

## API 兼容性

Zhipu 和 DeepSeek 均使用 OpenAI 兼容 API，无需额外适配：
- Zhipu: `https://open.bigmodel.cn/api/paas/v4`
- DeepSeek: `https://api.deepseek.com`

## 下一步计划

- [ ] 飞书文档同步
- [ ] 多用户权限管理
- [ ] 知识库分享功能
- [ ] 移动端适配

---

**发布日期**: 2026-03-15
**基于**: Khoj v1.0.0
**授权**: AGPL-3.0（同上游）