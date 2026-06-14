"""
微课管理模块 - 数据模型
包含分类、微课、学习记录等核心模型
"""
from django.db import models
from django.conf import settings
from django.utils import timezone


class Category(models.Model):
    """微课分类"""
    name = models.CharField(max_length=50, unique=True, verbose_name='分类名称')
    description = models.TextField(blank=True, verbose_name='分类描述')
    icon = models.CharField(max_length=50, default='bi-collection', verbose_name='图标类名')
    sort_order = models.IntegerField(default=0, verbose_name='排序')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        verbose_name = '分类'
        verbose_name_plural = '分类列表'
        ordering = ['sort_order', 'name']

    def __str__(self):
        return self.name

    def course_count(self):
        return self.microcourse_set.filter(status=MicroCourse.Status.PUBLISHED).count()


class MicroCourse(models.Model):
    """微课信息"""

    class Status(models.TextChoices):
        DRAFT = 'draft', '草稿'
        PENDING = 'pending', '待审核'
        PUBLISHED = 'published', '已发布'
        REJECTED = 'rejected', '审核未通过'
        OFFLINE = 'offline', '已下架'

    class VideoType(models.TextChoices):
        UPLOAD = 'upload', '上传视频'
        LINK = 'link', '外部链接'

    title = models.CharField(max_length=200, verbose_name='微课标题')
    description = models.TextField(verbose_name='微课简介')
    cover = models.ImageField(upload_to='covers/', null=True, blank=True, verbose_name='封面图片')
    video_type = models.CharField(
        max_length=10, choices=VideoType.choices,
        default=VideoType.UPLOAD, verbose_name='视频类型'
    )
    video_file = models.FileField(
        upload_to='videos/', null=True, blank=True, verbose_name='视频文件'
    )
    video_url = models.URLField(blank=True, verbose_name='视频外链')
    duration = models.IntegerField(default=0, verbose_name='时长(秒)')
    category = models.ForeignKey(
        Category, on_delete=models.SET_NULL, null=True,
        verbose_name='所属分类'
    )
    teacher = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='courses_as_teacher', verbose_name='授课教师'
    )
    status = models.CharField(
        max_length=10, choices=Status.choices,
        default=Status.DRAFT, verbose_name='状态'
    )
    tags = models.CharField(max_length=200, blank=True, verbose_name='标签(逗号分隔)')
    chapter = models.CharField(max_length=100, blank=True, verbose_name='所属章节')
    view_count = models.PositiveIntegerField(default=0, verbose_name='观看次数')
    review_comment = models.TextField(blank=True, verbose_name='审核意见')
    reviewed_by = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.SET_NULL,
        null=True, blank=True, related_name='reviewed_courses', verbose_name='审核人'
    )
    reviewed_at = models.DateTimeField(null=True, blank=True, verbose_name='审核时间')
    published_at = models.DateTimeField(null=True, blank=True, verbose_name='发布时间')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    updated_at = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '微课'
        verbose_name_plural = '微课列表'
        ordering = ['-created_at']

    def __str__(self):
        return self.title

    def get_tags_list(self):
        if self.tags:
            return [t.strip() for t in self.tags.split(',') if t.strip()]
        return []

    def get_duration_display_str(self):
        if self.duration <= 0:
            return '未知'
        m, s = divmod(self.duration, 60)
        h, m = divmod(m, 60)
        if h:
            return f'{h:02d}:{m:02d}:{s:02d}'
        return f'{m:02d}:{s:02d}'

    def increment_view(self):
        MicroCourse.objects.filter(pk=self.pk).update(view_count=models.F('view_count') + 1)


class StudyRecord(models.Model):
    """学习记录"""
    student = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        related_name='study_records', verbose_name='学生'
    )
    course = models.ForeignKey(
        MicroCourse, on_delete=models.CASCADE,
        related_name='study_records', verbose_name='微课'
    )
    watched = models.BooleanField(default=False, verbose_name='是否已观看')
    watch_duration = models.IntegerField(default=0, verbose_name='累计观看时长(秒)')
    last_study_time = models.DateTimeField(auto_now=True, verbose_name='最近学习时间')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='首次学习时间')

    class Meta:
        verbose_name = '学习记录'
        verbose_name_plural = '学习记录'
        unique_together = ('student', 'course')
        ordering = ['-last_study_time']

    def __str__(self):
        return f'{self.student.username} - {self.course.title}'

    def get_watch_duration_display(self):
        """返回可读的观看时长字符串"""
        d = self.watch_duration
        if d <= 0:
            return ''
        if d >= 3600:
            h = d // 3600
            m = (d % 3600) // 60
            return f'{h}时{m:02d}分'
        elif d >= 60:
            m = d // 60
            s = d % 60
            return f'{m}分{s:02d}秒'
        else:
            return f'{d}秒'


class CourseComment(models.Model):
    """微课评论"""
    course = models.ForeignKey(
        MicroCourse, on_delete=models.CASCADE,
        related_name='comments', verbose_name='微课'
    )
    user = models.ForeignKey(
        settings.AUTH_USER_MODEL, on_delete=models.CASCADE,
        verbose_name='用户'
    )
    content = models.TextField(max_length=500, verbose_name='评论内容')
    rating = models.IntegerField(default=5, verbose_name='评分(1-5)')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='评论时间')

    class Meta:
        verbose_name = '评论'
        verbose_name_plural = '评论列表'
        ordering = ['-created_at']

    def __str__(self):
        return f'{self.user.username} 评论: {self.course.title}'
