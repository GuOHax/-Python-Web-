"""
权限装饰器 - 角色验证
"""
from functools import wraps
from django.shortcuts import redirect
from django.contrib import messages
from django.contrib.auth.decorators import login_required


def student_required(view_func):
    """要求学生角色"""
    @wraps(view_func)
    @login_required
    def wrapper(request, *args, **kwargs):
        if not request.user.is_student:
            messages.error(request, '该页面仅学生可访问。')
            return redirect('home')
        return view_func(request, *args, **kwargs)
    return wrapper


def teacher_required(view_func):
    """要求教师角色"""
    @wraps(view_func)
    def wrapper(request, *args, **kwargs):
        if not request.user.is_authenticated:
            return redirect('accounts:login')
        if not request.user.is_teacher:
            messages.error(request, '该页面仅教师可访问。')
            return redirect('home')
        return view_func(request, *args, **kwargs)
    return wrapper


def admin_required(view_func):
    """要求管理员角色"""
    @wraps(view_func)
    def wrapper(request, *args, **kwargs):
        if not request.user.is_authenticated:
            return redirect('accounts:login')
        if not request.user.is_admin_user:
            messages.error(request, '该页面仅管理员可访问。')
            return redirect('home')
        return view_func(request, *args, **kwargs)
    return wrapper


def teacher_or_admin_required(view_func):
    """要求教师或管理员角色"""
    @wraps(view_func)
    def wrapper(request, *args, **kwargs):
        if not request.user.is_authenticated:
            return redirect('accounts:login')
        if not (request.user.is_teacher or request.user.is_admin_user):
            messages.error(request, '权限不足，无法访问该页面。')
            return redirect('home')
        return view_func(request, *args, **kwargs)
    return wrapper
