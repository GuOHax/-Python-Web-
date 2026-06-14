import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'microcourse_system.settings')
django.setup()
from apps.accounts.models import User
from apps.courses.models import MicroCourse
from apps.quiz.models import Question, QuestionOption, Exam, ExamQuestion, QuestionBank

teacher = User.objects.filter(username='teacher1').first()
assert teacher, 'teacher1 not found'

def get_course(kw):
    return MicroCourse.objects.filter(title__icontains=kw, teacher=teacher).first()

def get_or_create_bank(name, course, desc=''):
    bank, c = QuestionBank.objects.get_or_create(
        name=name, teacher=teacher,
        defaults=dict(related_course=course, description=desc)
    )
    if c: print(f'+bank: {name}')
    return bank

# 获取课程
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

# 创建题库
b_py1 = get_or_create_bank('Python基础入门题库', c_py1, 'Python变量、类型、内置函数等基础知识')
b_py2 = get_or_create_bank('Python函数与模块题库', c_py2, 'Python函数定义、参数、作用域等')
b_py3 = get_or_create_bank('Python面向对象题库', c_py3, '类、继承、多态、特殊方法等')
b_html = get_or_create_bank('HTML5与CSS3题库', c_html, 'HTML语义化标签、CSS布局等')
b_js = get_or_create_bank('JavaScript题库', c_js, 'JS数据类型、变量声明、异步等')
b_django = get_or_create_bank('Django框架题库', c_django, 'Django路由、ORM、视图、装饰器等')
b_mysql = get_or_create_bank('MySQL基础题库', c_mysql, 'SQL语句、聚合函数、约束等')
b_mysql2 = get_or_create_bank('MySQL索引优化题库', c_mysql2, '索引原理、EXPLAIN、查询优化等')
b_algo = get_or_create_bank('排序算法题库', c_algo, '各类排序算法的时间复杂度、稳定性等')
b_ds = get_or_create_bank('链表与树题库', c_ds, '链表结构、二叉树遍历、BST性质等')

# 将现有题目关联到题库（按题目内容关键词匹配）
mappings = [
    (b_py1, ['合法的变量名', '定义函数', 'type(1/2)', '内置数据类型']),
    (b_py2, ['append', 'extend', '*args', '全局变量']),
    (b_py3, ['定义类', '装饰器', '多态', '特殊方法', '__init__']),
    (b_html, ['导航栏', 'Flexbox', 'class选择器']),
    (b_js, ['数组末尾', 'var、let', '单线程', 'JavaScript的数据类型']),
    (b_django, ['URL配置', '单个对象', 'login_required', '数据库查询']),
    (b_mysql, ['查询数据', '降序排列', '主键', '聚合函数']),
    (b_mysql2, ['MySQL索引', 'EXPLAIN']),
    (b_algo, ['O(nlogn)', 'O(n2)', '稳定排序']),
    (b_ds, ['每个节点', '中序遍历', '随机访问']),
]

updated = 0
for bank, keywords in mappings:
    for kw in keywords:
        qs = Question.objects.filter(teacher=teacher, content__icontains=kw, bank__isnull=True)
        for q in qs:
            q.bank = bank
            q.save()
            updated += 1
            print(f'  linked: [{bank.name}] {q.content[:40]}')

# 也更新已有题库但bank为空的题目（兜底）
remaining = Question.objects.filter(teacher=teacher, bank__isnull=True)
print(f'Remaining unlinked: {remaining.count()}')
if remaining.exists():
    for q in remaining:
        print(f'  unlinked: {q.content[:50]}')

print(f'\nDone! Banks: {QuestionBank.objects.filter(teacher=teacher).count()}, Updated questions: {updated}')
