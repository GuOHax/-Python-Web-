"""
用户认证模块 - 表单定义
"""
from django import forms
from django.contrib.auth.forms import UserCreationForm, AuthenticationForm
from .models import User


class StudentRegisterForm(UserCreationForm):
    """学生注册表单"""
    email = forms.EmailField(required=True, label='邮箱',
        widget=forms.EmailInput(attrs={'class': 'form-control', 'placeholder': '请输入邮箱'}))
    first_name = forms.CharField(max_length=30, required=False, label='姓名',
        widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': '请输入姓名（选填）'}))

    class Meta:
        model = User
        fields = ('username', 'email', 'first_name', 'password1', 'password2')

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for field_name, field in self.fields.items():
            if not field.widget.attrs.get('class'):
                field.widget.attrs['class'] = 'form-control'
            if field_name == 'username':
                field.widget.attrs['placeholder'] = '请输入用户名'
            if field_name == 'password1':
                field.widget.attrs['placeholder'] = '请输入密码'
            if field_name == 'password2':
                field.widget.attrs['placeholder'] = '请再次输入密码'

    def save(self, commit=True):
        user = super().save(commit=False)
        user.role = User.Role.STUDENT
        user.email = self.cleaned_data['email']
        if commit:
            user.save()
        return user


class TeacherRegisterForm(UserCreationForm):
    """教师注册表单"""
    email = forms.EmailField(required=True, label='邮箱',
        widget=forms.EmailInput(attrs={'class': 'form-control', 'placeholder': '请输入邮箱'}))
    first_name = forms.CharField(max_length=30, required=True, label='真实姓名',
        widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': '请输入真实姓名'}))
    bio = forms.CharField(
        widget=forms.Textarea(attrs={'class': 'form-control', 'rows': 3, 'placeholder': '请简要介绍自己的教学背景（选填）'}),
        required=False, label='教师简介')

    class Meta:
        model = User
        fields = ('username', 'email', 'first_name', 'bio', 'password1', 'password2')

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for field_name, field in self.fields.items():
            if not field.widget.attrs.get('class'):
                field.widget.attrs['class'] = 'form-control'
            if field_name == 'username':
                field.widget.attrs['placeholder'] = '请输入用户名'
            if field_name == 'password1':
                field.widget.attrs['placeholder'] = '请输入密码'
            if field_name == 'password2':
                field.widget.attrs['placeholder'] = '请再次输入密码'

    def save(self, commit=True):
        user = super().save(commit=False)
        user.role = User.Role.TEACHER
        user.email = self.cleaned_data['email']
        user.bio = self.cleaned_data.get('bio', '')
        if commit:
            user.save()
        return user


class LoginForm(AuthenticationForm):
    """登录表单"""
    username = forms.CharField(
        label='用户名',
        widget=forms.TextInput(attrs={'class': 'form-control', 'placeholder': '请输入用户名', 'autofocus': True})
    )
    password = forms.CharField(
        label='密码',
        widget=forms.PasswordInput(attrs={'class': 'form-control', 'placeholder': '请输入密码'})
    )
    remember_me = forms.BooleanField(required=False, label='记住我')


class ProfileEditForm(forms.ModelForm):
    """用户个人资料编辑表单"""
    class Meta:
        model = User
        fields = ('first_name', 'email', 'phone', 'bio', 'avatar')
        labels = {
            'first_name': '真实姓名',
            'email': '邮箱',
            'phone': '手机号',
            'bio': '个人简介',
            'avatar': '头像',
        }
        widgets = {
            'bio': forms.Textarea(attrs={'class': 'form-control', 'rows': 3}),
        }

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        for field_name, field in self.fields.items():
            if field_name != 'avatar' and not field.widget.attrs.get('class'):
                field.widget.attrs['class'] = 'form-control'
