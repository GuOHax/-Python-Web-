"""
题库与测验模块 - 表单
"""
from django import forms
from .models import Question, QuestionOption, Exam, QuestionBank


class QuestionBankForm(forms.ModelForm):
    """题库表单"""
    class Meta:
        model = QuestionBank
        fields = ['name', 'related_course', 'description']
        labels = {
            'name': '题库名称',
            'related_course': '关联课程（可选）',
            'description': '题库描述',
        }
        widgets = {
            'description': forms.Textarea(attrs={'rows': 3, 'class': 'form-control'}),
            'name': forms.TextInput(attrs={'class': 'form-control', 'placeholder': '如：Python基础题库'}),
        }

    def __init__(self, *args, teacher=None, **kwargs):
        super().__init__(*args, **kwargs)
        from apps.courses.models import MicroCourse
        if teacher:
            self.fields['related_course'].queryset = MicroCourse.objects.filter(teacher=teacher)
        else:
            self.fields['related_course'].queryset = MicroCourse.objects.none()
        self.fields['related_course'].empty_label = '— 不关联课程 —'
        self.fields['related_course'].widget.attrs['class'] = 'form-select'


class QuestionForm(forms.ModelForm):
    """题目表单"""
    class Meta:
        model = Question
        fields = ['bank', 'question_type', 'content', 'difficulty', 'category_tag', 'explanation']
        labels = {
            'bank': '所属题库',
            'question_type': '题型',
            'content': '题目内容',
            'difficulty': '难度',
            'category_tag': '知识点标签',
            'explanation': '解析',
        }
        widgets = {
            'content': forms.Textarea(attrs={'rows': 3, 'class': 'form-control'}),
            'explanation': forms.Textarea(attrs={'rows': 3, 'class': 'form-control'}),
            'category_tag': forms.TextInput(attrs={'class': 'form-control', 'placeholder': '如：Python基础、函数'}),
        }

    def __init__(self, *args, teacher=None, bank=None, **kwargs):
        super().__init__(*args, **kwargs)
        from .models import QuestionBank
        if teacher:
            self.fields['bank'].queryset = QuestionBank.objects.filter(teacher=teacher)
        else:
            self.fields['bank'].queryset = QuestionBank.objects.none()
        if bank:
            self.fields['bank'].initial = bank
        self.fields['bank'].empty_label = '— 不关联题库 —'
        for name, field in self.fields.items():
            widget = field.widget
            if hasattr(widget, 'attrs') and 'class' not in widget.attrs:
                if isinstance(widget, forms.Select):
                    widget.attrs['class'] = 'form-select'
                elif not isinstance(widget, forms.Textarea):
                    widget.attrs['class'] = 'form-control'


class QuestionOptionForm(forms.ModelForm):
    """选项表单"""
    class Meta:
        model = QuestionOption
        fields = ['label', 'content', 'is_correct']
        labels = {'label': '标签', 'content': '选项内容', 'is_correct': '是否正确'}


class ExamForm(forms.ModelForm):
    """测验创建/编辑表单"""
    class Meta:
        model = Exam
        fields = ['title', 'description', 'related_course', 'time_limit',
                  'start_time', 'end_time', 'pass_score']
        labels = {
            'title': '测验标题',
            'description': '测验说明',
            'related_course': '关联课程（可选）',
            'time_limit': '时间限制（分钟）',
            'start_time': '开放开始时间',
            'end_time': '开放结束时间',
            'pass_score': '及格分',
        }
        widgets = {
            'title': forms.TextInput(attrs={
                'class': 'form-control',
                'placeholder': '如：Python期末综合测验',
            }),
            'description': forms.Textarea(attrs={
                'class': 'form-control',
                'rows': 3,
                'placeholder': '简要说明测验内容、范围或注意事项（可选）',
            }),
            'related_course': forms.Select(attrs={'class': 'form-select'}),
            'time_limit': forms.NumberInput(attrs={
                'class': 'form-control',
                'min': 1, 'max': 300,
            }),
            'pass_score': forms.NumberInput(attrs={
                'class': 'form-control',
                'min': 0, 'max': 100,
            }),
            'start_time': forms.DateTimeInput(attrs={
                'class': 'form-control',
                'type': 'datetime-local',
            }),
            'end_time': forms.DateTimeInput(attrs={
                'class': 'form-control',
                'type': 'datetime-local',
            }),
        }

    def __init__(self, *args, teacher=None, **kwargs):
        super().__init__(*args, **kwargs)
        from apps.courses.models import MicroCourse
        if teacher:
            self.fields['related_course'].queryset = MicroCourse.objects.filter(teacher=teacher)
        else:
            self.fields['related_course'].queryset = MicroCourse.objects.all()
        self.fields['related_course'].empty_label = '— 不关联课程 —'
