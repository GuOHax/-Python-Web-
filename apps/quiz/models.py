"""
题库与在线测验模块 - 数据模型
"""
from django.db import models
from django.conf import settings
from django.utils import timezone


class QuestionBank(models.Model):
    """题库 - 归属于某门微课，由教师创建"""
    teacher = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='question_banks', verbose_name='创建教师'
    )
    related_course = models.ForeignKey(
        'courses.MicroCourse', on_delete=models.SET_NULL,
        null=True, blank=True, related_name='question_banks',
        verbose_name='关联课程'
    )
    name = models.CharField(max_length=200, verbose_name='题库名称')
    description = models.TextField(blank=True, verbose_name='题库描述')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_at = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '题库'
        verbose_name_plural = '题库列表'
        ordering = ['-created_at']

    def __str__(self):
        return self.name

    def question_count(self):
        return self.questions.count()


class Question(models.Model):
    """题目"""

    class QuestionType(models.TextChoices):
        SINGLE = 'single', '单选题'
        MULTI = 'multi', '多选题'
        JUDGE = 'judge', '判断题'
        SUBJECTIVE = 'subjective', '主观题'

    class Difficulty(models.TextChoices):
        EASY = 'easy', '简单'
        MEDIUM = 'medium', '中等'
        HARD = 'hard', '困难'

    teacher = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='questions', verbose_name='出题教师'
    )
    bank = models.ForeignKey(
        QuestionBank, on_delete=models.SET_NULL,
        null=True, blank=True, related_name='questions',
        verbose_name='所属题库'
    )
    question_type = models.CharField(
        max_length=15, choices=QuestionType.choices,
        default=QuestionType.SINGLE, verbose_name='题型'
    )
    content = models.TextField(verbose_name='题目内容')
    difficulty = models.CharField(
        max_length=10, choices=Difficulty.choices,
        default=Difficulty.MEDIUM, verbose_name='难度'
    )
    category_tag = models.CharField(max_length=100, blank=True, verbose_name='知识点标签')
    explanation = models.TextField(blank=True, verbose_name='解析')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_at = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '题目'
        verbose_name_plural = '题目列表'
        ordering = ['-created_at']

    def __str__(self):
        return f'[{self.get_question_type_display()}] {self.content[:50]}'


class QuestionOption(models.Model):
    """选项（单选/多选/判断题使用）"""
    question = models.ForeignKey(
        Question, on_delete=models.CASCADE,
        related_name='options', verbose_name='所属题目'
    )
    label = models.CharField(max_length=5, verbose_name='选项标签(A/B/C/D)')  # A B C D
    content = models.TextField(verbose_name='选项内容')
    is_correct = models.BooleanField(default=False, verbose_name='是否正确答案')

    class Meta:
        verbose_name = '选项'
        verbose_name_plural = '选项列表'
        ordering = ['label']

    def __str__(self):
        return f'{self.label}: {self.content[:30]}'


class Exam(models.Model):
    """测验/考试"""

    class Status(models.TextChoices):
        DRAFT = 'draft', '草稿'
        PUBLISHED = 'published', '已发布'
        CLOSED = 'closed', '已关闭'

    teacher = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='exams', verbose_name='出卷教师'
    )
    title = models.CharField(max_length=200, verbose_name='测验标题')
    description = models.TextField(blank=True, verbose_name='测验说明')
    related_course = models.ForeignKey(
        'courses.MicroCourse', on_delete=models.SET_NULL,
        null=True, blank=True, verbose_name='关联微课'
    )
    questions = models.ManyToManyField(
        Question, through='ExamQuestion', verbose_name='题目'
    )
    time_limit = models.IntegerField(default=60, verbose_name='时间限制(分钟)')
    start_time = models.DateTimeField(null=True, blank=True, verbose_name='开放开始时间')
    end_time = models.DateTimeField(null=True, blank=True, verbose_name='开放结束时间')
    status = models.CharField(
        max_length=10, choices=Status.choices,
        default=Status.DRAFT, verbose_name='状态'
    )
    pass_score = models.IntegerField(default=60, verbose_name='及格分')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')

    class Meta:
        verbose_name = '测验'
        verbose_name_plural = '测验列表'
        ordering = ['-created_at']

    def __str__(self):
        return self.title

    def total_score(self):
        return sum(eq.score for eq in self.examquestion_set.all())

    def is_available(self):
        now = timezone.now()
        if self.status != self.Status.PUBLISHED:
            return False
        if self.start_time and now < self.start_time:
            return False
        if self.end_time and now > self.end_time:
            return False
        return True


class ExamQuestion(models.Model):
    """测验-题目关联（含分值）"""
    exam = models.ForeignKey(Exam, on_delete=models.CASCADE)
    question = models.ForeignKey(Question, on_delete=models.CASCADE)
    score = models.IntegerField(default=5, verbose_name='分值')
    order = models.IntegerField(default=0, verbose_name='题序')

    class Meta:
        ordering = ['order']
        unique_together = ('exam', 'question')


class ExamRecord(models.Model):
    """学生答卷记录"""

    class RecordStatus(models.TextChoices):
        IN_PROGRESS = 'in_progress', '作答中'
        SUBMITTED = 'submitted', '已提交'

    student = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='exam_records', verbose_name='学生'
    )
    exam = models.ForeignKey(
        Exam, on_delete=models.CASCADE,
        related_name='records', verbose_name='测验'
    )
    status = models.CharField(
        max_length=15, choices=RecordStatus.choices,
        default=RecordStatus.IN_PROGRESS, verbose_name='状态'
    )
    score = models.FloatField(null=True, blank=True, verbose_name='得分')
    started_at = models.DateTimeField(auto_now_add=True, verbose_name='开始时间')
    submitted_at = models.DateTimeField(null=True, blank=True, verbose_name='提交时间')

    class Meta:
        verbose_name = '答卷'
        verbose_name_plural = '答卷列表'
        unique_together = ('student', 'exam')
        ordering = ['-started_at']

    def __str__(self):
        return f'{self.student.username} - {self.exam.title}'


class StudentAnswer(models.Model):
    """学生具体答案"""
    record = models.ForeignKey(
        ExamRecord, on_delete=models.CASCADE,
        related_name='answers', verbose_name='答卷'
    )
    question = models.ForeignKey(
        Question, on_delete=models.CASCADE, verbose_name='题目'
    )
    # 客观题：存选项label，多选用逗号隔开；主观题：存文本
    answer_text = models.TextField(blank=True, verbose_name='作答内容')
    is_correct = models.BooleanField(null=True, blank=True, verbose_name='是否正确')
    score_got = models.FloatField(default=0, verbose_name='得分')

    class Meta:
        verbose_name = '学生答案'
        unique_together = ('record', 'question')
