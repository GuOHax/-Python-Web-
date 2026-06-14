"""
微课管理模块 - 表单
"""
from django import forms
from .models import MicroCourse, CourseComment, Category


class MicroCourseForm(forms.ModelForm):
    """微课创建/编辑表单"""

    class Meta:
        model = MicroCourse
        fields = [
            'title', 'description', 'cover', 'category',
            'video_type', 'video_file', 'video_url',
            'duration', 'tags', 'chapter'
        ]
        labels = {
            'title': '微课标题',
            'description': '微课简介',
            'cover': '封面图片',
            'category': '所属分类',
            'video_type': '视频类型',
            'video_file': '上传视频文件',
            'video_url': '视频外部链接',
            'duration': '时长（秒）',
            'tags': '标签（逗号分隔）',
            'chapter': '所属章节',
        }
        widgets = {
            'description': forms.Textarea(attrs={'rows': 4, 'class': 'form-control'}),
            'tags': forms.TextInput(attrs={'placeholder': '例如：Python,编程,入门', 'class': 'form-control'}),
            'chapter': forms.TextInput(attrs={'placeholder': '例如：第一章 基础入门', 'class': 'form-control'}),
            'video_url': forms.URLInput(attrs={'placeholder': 'https://...', 'class': 'form-control'}),
            'title': forms.TextInput(attrs={'class': 'form-control', 'placeholder': '请输入微课标题'}),
            'duration': forms.NumberInput(attrs={'class': 'form-control', 'placeholder': '视频时长，单位：秒'}),
            'cover': forms.ClearableFileInput(attrs={'class': 'form-control'}),
            'video_file': forms.ClearableFileInput(attrs={'class': 'form-control'}),
            'category': forms.Select(attrs={'class': 'form-select'}),
            'video_type': forms.RadioSelect(),
        }

    def clean(self):
        cleaned = super().clean()
        vtype = cleaned.get('video_type')
        vfile = cleaned.get('video_file')
        vurl = cleaned.get('video_url')
        if vtype == MicroCourse.VideoType.UPLOAD and not vfile:
            # 编辑时允许不重新上传（已有文件）
            pass
        if vtype == MicroCourse.VideoType.LINK and not vurl:
            self.add_error('video_url', '选择外部链接时，必须填写视频链接。')
        return cleaned


class CourseReviewForm(forms.Form):
    """微课审核表单（管理员使用）"""
    ACTIONS = [
        ('approve', '通过审核'),
        ('reject', '驳回'),
    ]
    action = forms.ChoiceField(choices=ACTIONS, label='审核操作')
    comment = forms.CharField(
        widget=forms.Textarea(attrs={'rows': 3}),
        required=False,
        label='审核意见'
    )

    def clean(self):
        cleaned = super().clean()
        if cleaned.get('action') == 'reject' and not cleaned.get('comment'):
            self.add_error('comment', '驳回时必须填写审核意见。')
        return cleaned


class CourseCommentForm(forms.ModelForm):
    """评论表单"""
    class Meta:
        model = CourseComment
        fields = ['content', 'rating']
        labels = {'content': '评论内容', 'rating': '评分'}
        widgets = {
            'content': forms.Textarea(attrs={'rows': 3, 'placeholder': '写下您的学习心得...'}),
            'rating': forms.Select(choices=[(i, f'{i}星') for i in range(1, 6)]),
        }


class CourseSearchForm(forms.Form):
    """微课搜索表单"""
    keyword = forms.CharField(
        required=False,
        widget=forms.TextInput(attrs={'placeholder': '搜索微课...'}),
        label='关键词'
    )
    category = forms.ModelChoiceField(
        queryset=Category.objects.all(),
        required=False,
        empty_label='全部分类',
        label='分类'
    )
    sort = forms.ChoiceField(
        choices=[
            ('newest', '最新'),
            ('popular', '最热'),
        ],
        required=False,
        initial='newest',
        label='排序'
    )
