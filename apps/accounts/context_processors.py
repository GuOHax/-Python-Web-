"""
上下文处理器 - 注入用户角色信息到所有模板
"""


def user_role(request):
    """向模板注入用户角色信息"""
    context = {
        'is_student': False,
        'is_teacher': False,
        'is_admin_user': False,
    }
    if request.user.is_authenticated:
        context['is_student'] = request.user.is_student
        context['is_teacher'] = request.user.is_teacher
        context['is_admin_user'] = request.user.is_admin_user
    return context
