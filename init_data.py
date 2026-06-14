"""
初始化演示数据
创建管理员、教师、学生账号，以及课程分类和示例微课

用法: python manage.py shell < init_data.py
或直接运行: python init_data.py
"""
import os
import sys
import django

# 自动设置 Django 环境
script_dir = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, script_dir)
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'microcourse_system.settings')
django.setup()

from apps.accounts.models import User
from apps.courses.models import Category, MicroCourse


def create_users():
    print("\n=== 创建用户账号 ===")
    created = []

    # 管理员
    admin, c = User.objects.get_or_create(
        username='admin',
        defaults=dict(
            email='admin@example.com',
            role=User.Role.ADMIN,
            first_name='系统管理员',
            is_staff=True,
            is_superuser=True,
        )
    )
    if c:
        admin.set_password('admin123456')
        admin.save()
        created.append('admin (管理员)')
        print('  + admin (管理员) / admin123456')
    else:
        print('  - admin 已存在')

    # 教师
    teacher, c = User.objects.get_or_create(
        username='teacher1',
        defaults=dict(
            email='teacher1@example.com',
            role=User.Role.TEACHER,
            first_name='李明老师',
            bio='从事Python教学多年，擅长Web开发和数据分析。',
        )
    )
    if c:
        teacher.set_password('teacher123')
        teacher.save()
        created.append('teacher1 (教师)')
        print('  + teacher1 / teacher123')
    else:
        print('  - teacher1 已存在')

    teacher2, c = User.objects.get_or_create(
        username='teacher2',
        defaults=dict(
            email='teacher2@example.com',
            role=User.Role.TEACHER,
            first_name='王芳老师',
            bio='前端开发专家，精通HTML5、CSS3、JavaScript等前端技术。',
        )
    )
    if c:
        teacher2.set_password('teacher123')
        teacher2.save()
        created.append('teacher2 (教师)')
        print('  + teacher2 / teacher123')
    else:
        print('  - teacher2 已存在')

    # 学生
    student, c = User.objects.get_or_create(
        username='student1',
        defaults=dict(
            email='student1@example.com',
            role=User.Role.STUDENT,
            first_name='张小明',
        )
    )
    if c:
        student.set_password('student123')
        student.save()
        created.append('student1 (学生)')
        print('  + student1 / student123')
    else:
        print('  - student1 已存在')

    student2, c = User.objects.get_or_create(
        username='student2',
        defaults=dict(
            email='student2@example.com',
            role=User.Role.STUDENT,
            first_name='李小红',
        )
    )
    if c:
        student2.set_password('student123')
        student2.save()
        created.append('student2 (学生)')
        print('  + student2 / student123')
    else:
        print('  - student2 已存在')

    student3, c = User.objects.get_or_create(
        username='student3',
        defaults=dict(
            email='student3@example.com',
            role=User.Role.STUDENT,
            first_name='王小强',
        )
    )
    if c:
        student3.set_password('student123')
        student3.save()
        created.append('student3 (学生)')
        print('  + student3 / student123')
    else:
        print('  - student3 已存在')

    return teacher


def create_categories():
    print("\n=== 创建课程分类 ===")
    categories_data = [
        ('bi-code-slash', '编程开发', '软件开发、编程语言相关课程', 1),
        ('bi-filetype-py', 'Python', 'Python语言基础、Web开发、数据分析', 2),
        ('bi-filetype-html', 'Web前端', 'HTML、CSS、JavaScript等前端技术', 3),
        ('bi-database', '数据库', 'MySQL、Redis、MongoDB等数据库技术', 4),
        ('bi-cpu', '算法与数据结构', '经典算法与数据结构实现与分析', 5),
        ('bi-bar-chart', '数据分析', '数据分析、可视化、机器学习', 6),
        ('bi-globe', '计算机基础', '操作系统、计算机网络、编译原理', 7),
        ('bi-cloud', '云计算与DevOps', 'Docker、Kubernetes、CI/CD', 8),
    ]
    created = []
    for icon, name, desc, order in categories_data:
        cat, c = Category.objects.get_or_create(
            name=name,
            defaults=dict(description=desc, icon=icon, sort_order=order)
        )
        if c:
            created.append(name)
            print(f'  + {name}')
        else:
            print(f'  - {name} 已存在')
    return created


def create_sample_courses(teacher):
    print("\n=== 创建示例微课 ===")
    teacher2 = User.objects.filter(username='teacher2', role=User.Role.TEACHER).first()

    courses_data = [
        {
            'title': 'Python基础入门',
            'description': '''本课程为零基础学习者设计，系统讲解Python语言的基础知识。

内容包括：
- Python环境搭建与开发工具使用
- 变量、数据类型与运算符
- 条件判断与循环结构
- 列表、元组、字典、集合四大数据结构
- 字符串处理与常用内置函数

通过大量实例和练习，帮助初学者快速掌握Python编程基础。''',
            'category_name': 'Python',
            'teacher': teacher,
            'tags': 'Python,入门,编程',
            'chapter': '第一章 编程基础',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 1800,
            'published_at_days_ago': 30,
        },
        {
            'title': 'Python函数与模块',
            'description': '''深入学习Python函数的定义与使用，掌握函数的参数传递、返回值、作用域等核心概念。

内容包括：
- 函数定义与调用
- 参数类型：位置参数、关键字参数、默认参数、*args、**kwargs
- 函数返回值与lambda表达式
- 变量的作用域（局部、全局）
- 模块的导入与使用
- 常用标准库模块介绍''',
            'category_name': 'Python',
            'teacher': teacher,
            'tags': 'Python,函数,模块',
            'chapter': '第二章 函数编程',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2100,
            'published_at_days_ago': 20,
        },
        {
            'title': 'Python面向对象编程',
            'description': '''从零理解面向对象编程思想，掌握Python类和对象的实现。

内容包括：
- 类与对象的概念
- 类的定义与属性、方法
- 构造方法 __init__ 与析构方法 __del__
- 继承与多态
- 特殊方法（__str__、__repr__、__len__等）
- 访问控制与属性装饰器''',
            'category_name': 'Python',
            'teacher': teacher,
            'tags': 'Python,面向对象,OOP',
            'chapter': '第三章 面向对象',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2400,
            'published_at_days_ago': 15,
        },
        {
            'title': 'HTML5与CSS3网页制作',
            'description': '''学习现代网页制作技术，掌握HTML5语义化标签和CSS3样式设计。

内容包括：
- HTML5文档结构与语义化标签
- 文本、图像、链接、表格、表单元素
- CSS3选择器与盒模型
- Flexbox与Grid布局
- 响应式设计与媒体查询
- CSS动画与过渡效果''',
            'category_name': 'Web前端',
            'teacher': teacher2,
            'tags': 'HTML5,CSS3,前端',
            'chapter': '第一章 Web基础',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 1500,
            'published_at_days_ago': 25,
        },
        {
            'title': 'JavaScript核心语法',
            'description': '''系统学习JavaScript语言的核心语法和重要特性。

内容包括：
- JavaScript变量与数据类型
- 函数、作用域与闭包
- 原型与原型链
- 异步编程：回调、Promise、async/await
- DOM操作与事件处理
- ES6+新特性详解''',
            'category_name': 'Web前端',
            'teacher': teacher2,
            'tags': 'JavaScript,ES6,前端',
            'chapter': '第二章 JavaScript',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2700,
            'published_at_days_ago': 10,
        },
        {
            'title': 'Django Web框架入门',
            'description': '''基于Django框架开发完整的Web应用，掌握MTV开发模式。

内容包括：
- Django项目与应用创建
- URL路由配置与视图函数
- Template模板引擎
- Django ORM数据库操作
- 表单处理与数据验证
- 中间件与会话管理''',
            'category_name': '编程开发',
            'teacher': teacher,
            'tags': 'Django,Web,Python',
            'chapter': '第四章 Web框架',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 3000,
            'published_at_days_ago': 5,
        },
        {
            'title': 'MySQL数据库基础',
            'description': '''学习MySQL数据库的安装、配置和SQL基础操作。

内容包括：
- MySQL安装与配置
- 数据库与表的创建、修改、删除
- DML：INSERT、UPDATE、DELETE
- DQL：SELECT查询与条件过滤
- 聚合函数与分组统计
- 多表查询与连接（JOIN）
- 索引的原理与使用''',
            'category_name': '数据库',
            'teacher': teacher,
            'tags': 'MySQL,数据库,SQL',
            'chapter': '第一章 数据库基础',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2000,
            'published_at_days_ago': 18,
        },
        {
            'title': 'MySQL索引与查询优化',
            'description': '''深入理解MySQL索引机制，掌握SQL查询优化技巧。

内容包括：
- B+树索引原理
- 主键索引、唯一索引、普通索引
- 复合索引与最左前缀原则
- EXPLAIN执行计划分析
- SQL慢查询分析与优化
- 常见优化技巧与最佳实践''',
            'category_name': '数据库',
            'teacher': teacher,
            'tags': 'MySQL,索引,优化',
            'chapter': '第二章 查询优化',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 1800,
            'published_at_days_ago': 8,
        },
        {
            'title': '排序算法详解',
            'description': '''系统学习各种排序算法的原理、实现和时间复杂度分析。

内容包括：
- 冒泡排序与选择排序
- 插入排序与希尔排序
- 归并排序与快速排序
- 堆排序与计数排序
- 各算法的时间复杂度对比分析
- Python实现与性能测试''',
            'category_name': '算法与数据结构',
            'teacher': teacher,
            'tags': '算法,排序,时间复杂度',
            'chapter': '第一章 排序算法',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2200,
            'published_at_days_ago': 12,
        },
        {
            'title': '链表与二叉树',
            'description': '''掌握链表和二叉树两种重要数据结构的实现与应用。

内容包括：
- 单链表、双向链表、循环链表
- 链表节点的插入、删除、查找
- 二叉树的概念与存储方式
- 二叉树的遍历（前、中、后、层序）
- 二叉搜索树（BST）的实现
- 常见面试题型解析''',
            'category_name': '算法与数据结构',
            'teacher': teacher,
            'tags': '数据结构,链表,二叉树',
            'chapter': '第二章 树形结构',
            'status': MicroCourse.Status.PUBLISHED,
            'duration': 2500,
            'published_at_days_ago': 6,
        },
    ]

    created = []
    from datetime import timedelta
    from django.utils import timezone

    for data in courses_data:
        cat = Category.objects.filter(name=data['category_name']).first()
        course, c = MicroCourse.objects.get_or_create(
            title=data['title'],
            teacher=data['teacher'],
            defaults=dict(
                description=data['description'],
                category=cat,
                tags=data['tags'],
                chapter=data['chapter'],
                status=data['status'],
                duration=data['duration'],
            )
        )
        if c:
            from django.utils import timezone
            course.published_at = timezone.now() - timedelta(days=data['published_at_days_ago'])
            course.save()
            created.append(data['title'])
            print(f'  + {data["title"]}')
        else:
            print(f'  - {data["title"]} 已存在')

    return created


def main():
    print("=" * 50)
    print("  微课学堂 - 初始化演示数据")
    print("=" * 50)

    teacher = create_users()
    create_categories()
    courses = create_sample_courses(teacher)

    print("\n" + "=" * 50)
    print("  初始化完成！")
    print("=" * 50)
    print(f"""
默认账号:
  管理员  admin       / admin123456
  教师    teacher1    / teacher123
  教师    teacher2    / teacher123
  学生    student1    / student123
  学生    student2    / student123
  学生    student3    / student123

已创建:
  - 用户: {User.objects.count()} 个
  - 分类: {Category.objects.count()} 个
  - 微课: {MicroCourse.objects.count()} 个

运行测验数据初始化:
  python init_quiz.py
  python migrate_banks.py
""")


if __name__ == '__main__':
    main()
