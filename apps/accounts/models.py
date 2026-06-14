"""
用户认证模块 - 模型定义
包含自定义用户模型，支持学生/教师/管理员三种角色
"""
from django.contrib.auth.models import AbstractUser
from django.db import models
from django.utils import timezone
import random
import string


class User(AbstractUser):
    """自定义用户模型，扩展角色字段"""

    class Role(models.TextChoices):
        STUDENT = 'student', '学生'
        TEACHER = 'teacher', '教师'
        ADMIN = 'admin', '管理员'

    role = models.CharField(
        max_length=10,
        choices=Role.choices,
        default=Role.STUDENT,
        verbose_name='用户角色'
    )
    avatar = models.ImageField(
        upload_to='avatars/',
        null=True,
        blank=True,
        verbose_name='头像'
    )
    bio = models.TextField(
        max_length=500,
        blank=True,
        verbose_name='个人简介'
    )
    phone = models.CharField(
        max_length=11,
        blank=True,
        verbose_name='手机号'
    )
    is_active = models.BooleanField(default=True, verbose_name='是否激活')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='注册时间')
    updated_at = models.DateTimeField(auto_now=True, verbose_name='更新时间')

    class Meta:
        verbose_name = '用户'
        verbose_name_plural = '用户列表'
        ordering = ['-created_at']

    def __str__(self):
        return f'{self.username} ({self.get_role_display()})'

    @property
    def is_student(self):
        return self.role == self.Role.STUDENT

    @property
    def is_teacher(self):
        return self.role == self.Role.TEACHER

    @property
    def is_admin_user(self):
        return self.role == self.Role.ADMIN

    def get_avatar_url(self):
        if self.avatar:
            return self.avatar.url
        return '/static/img/default_avatar.svg'


class EmailVerificationCode(models.Model):
    """邮箱验证码模型"""
    email = models.EmailField(verbose_name='邮箱地址')
    code = models.CharField(max_length=6, verbose_name='验证码')
    purpose = models.CharField(
        max_length=20,
        choices=[
            ('register', '注册'),
            ('reset_password', '重置密码'),
            ('change_email', '修改邮箱'),
            ('verify_email', '验证邮箱'),
        ],
        default='register',
        verbose_name='用途'
    )
    is_used = models.BooleanField(default=False, verbose_name='是否已使用')
    created_at = models.DateTimeField(auto_now_add=True, verbose_name='创建时间')
    expires_at = models.DateTimeField(verbose_name='过期时间')

    class Meta:
        verbose_name = '邮箱验证码'
        verbose_name_plural = '邮箱验证码列表'
        ordering = ['-created_at']
        indexes = [
            models.Index(fields=['email', 'purpose', '-created_at']),
        ]

    def __str__(self):
        return f'{self.email} - {self.get_purpose_display()}'

    @staticmethod
    def generate_code():
        """生成 6 位随机验证码"""
        return ''.join(random.choices(string.digits, k=6))

    @staticmethod
    def create_code(email, purpose='register', expires_minutes=10):
        """创建新的验证码"""
        from django.utils import timezone
        from datetime import timedelta
        code = EmailVerificationCode.generate_code()
        expires_at = timezone.now() + timedelta(minutes=expires_minutes)
        obj = EmailVerificationCode.objects.create(
            email=email,
            code=code,
            purpose=purpose,
            expires_at=expires_at
        )
        return obj

    def is_valid(self):
        """检查验证码是否有效"""
        return not self.is_used and timezone.now() < self.expires_at

    def verify(self, code):
        """验证码是否正确"""
        if self.is_used:
            return False, '验证码已被使用'
        if timezone.now() > self.expires_at:
            return False, '验证码已过期'
        if self.code != code:
            return False, '验证码错误'
        self.is_used = True
        self.save()
        return True, '验证成功'
