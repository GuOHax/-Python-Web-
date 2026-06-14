# 在线教育微课管理系统

基于 Django 4.2 + MySQL 实现的在线教育微课管理系统，支持学生/教师/管理员三种角色。

## 功能模块

- **用户认证**：注册/登录/角色权限（学生、教师、管理员）
- **微课管理**：上传、审核、发布、搜索、学习记录
- **题库测验**：题目管理、组卷、在线作答、自动评分、成绩统计
- **管理后台**：用户管理、分类管理、微课审核、数据统计

## 快速启动

### 1. 安装依赖
```bash
pip install -r requirements.txt
```

### 2. 配置数据库

修改 `microcourse_system/settings.py` 中的数据库配置：
```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'microcourse_db',
        'USER': 'root',
        'PASSWORD': '你的密码',
        'HOST': '127.0.0.1',
        'PORT': '3306',
    }
}
```

> 开发阶段可改用 SQLite（见 settings.py 注释）

### 3. 创建数据库
```sql
CREATE DATABASE microcourse_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 4. 迁移数据库
```bash
python manage.py makemigrations accounts courses quiz admin_panel
python manage.py migrate
```

### 5. 初始化数据
```bash
python init_data.py
```

### 6. 启动服务
```bash
python manage.py runserver
```

访问 http://127.0.0.1:8000/

## 默认账号

| 角色 | 用户名 | 密码 |
|------|--------|------|
| 管理员 | admin | admin123456 |
| 教师 | teacher1 | teacher123 |
| 学生 | student1 | student123 |

## 技术栈

- **后端**：Django 4.2, Python 3.10+
- **数据库**：MySQL 8.0 / SQLite（开发）
- **前端**：Bootstrap 5.3, Bootstrap Icons
- **字体**：Noto Serif SC, JetBrains Mono
