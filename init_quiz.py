import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'microcourse_system.settings')
django.setup()
from apps.accounts.models import User
from apps.courses.models import MicroCourse
from apps.quiz.models import Question, QuestionOption, Exam, ExamQuestion

teacher = User.objects.filter(username='teacher1').first()
assert teacher, 'teacher1 not found'

# 清理重复题目（保留最早创建的那条）
from collections import defaultdict
from django.db.models import Min
groups = defaultdict(list)
for q in Question.objects.filter(teacher=teacher).only('pk', 'content', 'question_type', 'created_at'):
    groups[(q.content, q.question_type)].append(q.pk)
dup_count = 0
for (content, qtype), pks in groups.items():
    if len(pks) > 1:
        keep = min(pks)
        for pk in pks:
            if pk != keep:
                Question.objects.filter(pk=pk).delete()
                dup_count += 1
if dup_count:
    print(f'已清理 {dup_count} 条重复题目')

def get_course(kw):
    return MicroCourse.objects.filter(title__icontains=kw, teacher=teacher).first()

def sq(course, tag, diff, content, opts, expl):
    q, _ = Question.objects.get_or_create(content=content, teacher=teacher,
        question_type='single',
        defaults=dict(difficulty=diff, category_tag=tag,
                      explanation=expl))
    if _:
        for lb, ct, ic in opts:
            QuestionOption.objects.create(question=q, label=lb, content=ct, is_correct=ic)
        print('+S', content[:38])
    return q

def mq(course, tag, diff, content, opts, expl):
    q, _ = Question.objects.get_or_create(content=content, teacher=teacher,
        question_type='multi',
        defaults=dict(difficulty=diff, category_tag=tag,
                      explanation=expl))
    if _:
        for lb, ct, ic in opts:
            QuestionOption.objects.create(question=q, label=lb, content=ct, is_correct=ic)
        print('+M', content[:38])
    return q

def jq(course, tag, diff, content, ans, expl):
    q, _ = Question.objects.get_or_create(content=content, teacher=teacher,
        question_type='judge',
        defaults=dict(difficulty=diff, category_tag=tag,
                      explanation=expl))
    if _:
        QuestionOption.objects.create(question=q, label='A', content='正确', is_correct=ans)
        QuestionOption.objects.create(question=q, label='B', content='错误', is_correct=not ans)
        print('+J', content[:38])
    return q

c_py1 = get_course('Python基础入门')
c_py2 = get_course('Python函数')
c_py3 = get_course('Python面向对象')
c_html = get_course('HTML5')
c_js = get_course('JavaScript')
c_django = get_course('Django')
c_mysql = get_course('MySQL数据库基础')
c_mysql2 = get_course('索引与查询')
c_algo = get_course('排序算法')
c_ds = get_course('链表与树')

qs = []

# Python基础
qs.append(sq(c_py1,'Python基础','easy','Python中，下列哪个关键字用于定义函数？',
    [('A','def',True),('B','func',False),('C','function',False),('D','define',False)],'Python使用def关键字定义函数。'))
qs.append(sq(c_py1,'Python基础','easy','以下哪个是Python中合法的变量名？',
    [('A','2name',False),('B','my-var',False),('C','_count',True),('D','class',False)],'下划线开头合法，数字开头和保留字不合法。'))
qs.append(sq(c_py1,'Python基础','medium','print(type(1/2)) 的输出结果是？',
    [('A',"<class 'int'>",False),('B',"<class 'float'>",True),('C',"<class 'str'>",False),('D','报错',False)],'Python3中 / 始终返回float，// 才是整除。'))
qs.append(mq(c_py1,'Python基础','medium','以下哪些是Python的内置数据类型？（多选）',
    [('A','list',True),('B','dict',True),('C','array',False),('D','tuple',True),('E','stack',False)],'list/dict/tuple/set/str是内置类型；array和stack不是。'))
qs.append(jq(c_py1,'Python基础','easy','Python中字符串可以用单引号或双引号定义，两者完全等价。',
    True,'单引号和双引号均可定义字符串，功能相同。'))

# Python函数
qs.append(sq(c_py2,'Python函数','easy','*args用于接收任意数量的位置参数，说法正确的是？',
    [('A','只能传一个参数',False),('B','接收任意数量位置参数为元组',True),('C','只能接收关键字参数',False),('D','与**kwargs完全相同',False)],'*args将多余位置参数收集为元组，**kwargs收集关键字参数为字典。'))
qs.append(sq(c_py2,'Python函数','medium','list.append()和list.extend()的主要区别是？',
    [('A','append添加单个元素，extend添加可迭代对象所有元素',True),('B','两者完全相同',False),('C','extend只能添加列表',False),('D','append只能添加数字',False)],'append整体添加参数；extend逐一添加可迭代对象的元素。'))
qs.append(jq(c_py2,'Python函数','medium','Python中，函数内部定义的变量默认是全局变量。',
    False,'函数内部变量是局部变量，需global关键字才能声明为全局变量。'))

# Python面向对象
qs.append(sq(c_py3,'面向对象','easy','Python中定义类使用哪个关键字？',
    [('A','class',True),('B','def',False),('C','object',False),('D','struct',False)],'Python使用class关键字定义类。'))
qs.append(sq(c_py3,'面向对象','medium','关于Python装饰器，以下说法正确的是？',
    [('A','只能用于类方法',False),('B','是接受函数作为参数并返回函数的高阶函数',True),('C','使用后原函数名称永久丢失',False),('D','不能带参数',False)],'装饰器是高阶函数，functools.wraps可保留原函数元信息。'))
qs.append(jq(c_py3,'面向对象','medium','Python中子类可以重写父类的方法，这体现了面向对象的多态特性。',
    True,'方法重写（Override）是多态的体现，子类用自己的实现替换父类方法。'))
qs.append(mq(c_py3,'面向对象','hard','关于Python类的特殊方法，以下说法正确的是？（多选）',
    [('A','__init__是构造方法，用于初始化对象',True),('B','__str__定义对象的字符串表示',True),('C','__len__在调用len()时被调用',True),('D','__del__在对象创建时被调用',False)],'__del__是析构方法，在对象销毁时调用，不是创建时。'))

# HTML5
qs.append(sq(c_html,'Web前端','easy','HTML5中，以下哪个标签用于定义导航栏？',
    [('A','<div>',False),('B','<nav>',True),('C','<header>',False),('D','<menu>',False)],'<nav>是HTML5语义化标签，专门用于定义导航链接区域。'))
qs.append(sq(c_html,'Web前端','medium','CSS中，Flexbox容器属性display应设置为？',
    [('A','display: block',False),('B','display: inline',False),('C','display: flex',True),('D','display: grid',False)],'display:flex将元素设为flex容器，子元素成为flex项目。'))
qs.append(jq(c_html,'Web前端','easy','CSS中，class选择器使用.前缀，id选择器使用#前缀。',
    True,'class选择器用.className，id选择器用#idName。'))

# JavaScript
qs.append(sq(c_js,'JavaScript','easy','JavaScript中，向数组末尾添加元素使用哪个方法？',
    [('A','push()',True),('B','pop()',False),('C','shift()',False),('D','unshift()',False)],'push()添加到末尾，pop()删除末尾，shift()删除开头，unshift()添加到开头。'))
qs.append(sq(c_js,'JavaScript','medium','关于var、let、const的说法，正确的是？',
    [('A','三者完全相同',False),('B','const不能重新赋值，let有块级作用域',True),('C','var有块级作用域',False),('D','let可在同一作用域重复声明',False)],'let/const有块级作用域，var没有；const不能重新赋值。'))
qs.append(jq(c_js,'JavaScript','medium','JavaScript是单线程语言，可通过Promise和async/await实现异步操作。',
    True,'JS通过事件循环机制配合Promise/async/await实现非阻塞异步。'))
qs.append(mq(c_js,'JavaScript','hard','以下哪些是JavaScript的数据类型？（多选）',
    [('A','String',True),('B','Number',True),('C','Boolean',True),('D','Integer',False),('E','undefined',True)],'JS基本类型：String/Number/Boolean/null/undefined/Symbol/BigInt，没有Integer。'))

# Django
qs.append(sq(c_django,'Django','easy','Django中，URL配置文件通常命名为？',
    [('A','urls.py',True),('B','routes.py',False),('C','views.py',False),('D','config.py',False)],'Django使用urls.py配置URL路由。'))
qs.append(sq(c_django,'Django','medium','Django ORM中，获取单个对象不存在时抛出异常的方法是？',
    [('A','filter()',False),('B','get()',True),('C','first()',False),('D','find()',False)],'get()不存在抛DoesNotExist，多个则抛MultipleObjectsReturned。'))
qs.append(jq(c_django,'Django','medium','@login_required装饰器用于限制只有登录用户才能访问某个视图。',
    True,'@login_required检查用户是否登录，未登录重定向到LOGIN_URL。'))
qs.append(mq(c_django,'Django','hard','Django ORM中，哪些操作会立即执行数据库查询？（多选）',
    [('A','filter()',False),('B','len(queryset)',True),('C','list(queryset)',True),('D','exclude()',False),('E','queryset[0]',True)],'QuerySet是惰性的，len()/list()/迭代/切片才真正执行SQL。'))

# MySQL基础
qs.append(sq(c_mysql,'数据库','easy','SQL中用于查询数据的关键字是？',
    [('A','INSERT',False),('B','SELECT',True),('C','UPDATE',False),('D','DELETE',False)],'SELECT查询，INSERT插入，UPDATE更新，DELETE删除。'))
qs.append(sq(c_mysql,'数据库','medium','对查询结果降序排列使用哪个SQL语句？',
    [('A','ORDER BY f ASC',False),('B','ORDER BY f DESC',True),('C','SORT BY f DESC',False),('D','GROUP BY f DESC',False)],'ORDER BY配合DESC实现降序，ASC为升序（默认）。'))
qs.append(jq(c_mysql,'数据库','easy','MySQL中，主键的值不能重复且不能为NULL。',
    True,'主键必须唯一且非空，这是关系数据库的基本约束。'))
qs.append(mq(c_mysql,'数据库','medium','以下哪些是SQL中的聚合函数？（多选）',
    [('A','COUNT()',True),('B','SUM()',True),('C','AVG()',True),('D','FIND()',False),('E','MAX()',True)],'SQL聚合函数：COUNT/SUM/AVG/MAX/MIN，FIND不是聚合函数。'))

# MySQL索引优化
qs.append(sq(c_mysql2,'数据库优化','medium','以下关于MySQL索引的说法正确的是？',
    [('A','索引越多越好',False),('B','索引可加快查询但会降低写入速度',True),('C','索引对SELECT没有影响',False),('D','主键不是索引',False)],'索引加快查询，但INSERT/UPDATE/DELETE需维护索引，有额外开销。'))
qs.append(jq(c_mysql2,'数据库优化','medium','使用EXPLAIN语句可以查看MySQL查询执行计划，帮助分析慢查询。',
    True,'EXPLAIN展示执行计划，包括是否使用索引、扫描行数等。'))

# 排序算法
qs.append(sq(c_algo,'算法','easy','以下哪种排序算法的平均时间复杂度为O(nlogn)？',
    [('A','冒泡排序',False),('B','选择排序',False),('C','快速排序',True),('D','插入排序',False)],'快速排序平均O(nlogn)，冒泡/选择/插入排序均为O(n2)。'))
qs.append(jq(c_algo,'算法','hard','快速排序在最坏情况下的时间复杂度是O(n2)。',
    True,'当每次pivot都选到极值（如已排序数组）时，快速排序退化为O(n2)。'))
qs.append(mq(c_algo,'算法','medium','以下哪些排序算法是稳定排序？（多选）',
    [('A','冒泡排序',True),('B','快速排序',False),('C','归并排序',True),('D','堆排序',False),('E','插入排序',True)],'稳定排序：冒泡、归并、插入；不稳定：快速、堆、选择。'))

# 链表与树
c_ds = get_course('链表与树')
qs.append(sq(c_ds,'数据结构','easy','单链表中，每个节点包含哪两部分？',
    [('A','数据域和指针域',True),('B','键和值',False),('C','左子树和右子树',False),('D','数组和索引',False)],'链表节点由数据域（存储数据）和指针域（指向下一节点）组成。'))
qs.append(sq(c_ds,'数据结构','medium','二叉搜索树（BST）的中序遍历结果是？',
    [('A','随机顺序',False),('B','升序排列',True),('C','降序排列',False),('D','层序排列',False)],'BST的中序遍历（左-根-右）结果是升序序列，这是BST的重要性质。'))
qs.append(jq(c_ds,'数据结构','medium','链表的随机访问效率（O(1)）优于数组。',
    False,'链表随机访问需O(n)遍历，数组支持O(1)随机访问；但链表插入删除为O(1)。'))

print(f'\n共创建题目: {len(qs)} 道')

# 创建测验
exams_cfg = [
    ('Python全面测验','覆盖Python基础、函数、面向对象三大模块，限时40分钟。',
     40, 35, [c_py1, c_py2, c_py3]),
    ('Web前端开发测验','考察HTML5/CSS3与JavaScript核心知识，限时30分钟。',
     30, 25, [c_html, c_js]),
    ('后端开发综合测验','涵盖Django框架与MySQL数据库知识，限时30分钟。',
     30, 25, [c_django, c_mysql, c_mysql2]),
    ('算法与数据结构测验','考察排序算法与常见数据结构，限时25分钟。',
     25, 20, [c_algo, c_ds]),
]

for title, desc, tl, ps, courses in exams_cfg:
    exam, created = Exam.objects.get_or_create(
        title=title, teacher=teacher,
        defaults=dict(description=desc, time_limit=tl, pass_score=ps,
                      status=Exam.Status.PUBLISHED))
    if not created:
        print('skip:', title)
        continue
    n = 0
    for q in qs:
        if q.bank and q.bank.related_course in courses:
            ExamQuestion.objects.get_or_create(exam=exam, question=q,
                defaults=dict(score=5, order=n))
            n += 1
    print(f'created exam: {title} ({n} questions)')

print('\nDone! Total questions:', Question.objects.filter(teacher=teacher).count())

    