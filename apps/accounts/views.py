"""
用户认证模块 - 视图
"""
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth import login, logout, authenticate
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from .forms import StudentRegisterForm, TeacherRegisterForm, LoginForm, ProfileEditForm
from .models import User


def register_student(request):
    """学生注册"""
    if request.user.is_authenticated:
        return redirect('home')
    if request.method == 'POST':
        form = StudentRegisterForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            messages.success(request, f'欢迎加入！学生账号 {user.username} 已创建成功。')
            return redirect('home')
    else:
        form = StudentRegisterForm()
    return render(request, 'accounts/register_student.html', {'form': form, 'role': 'student'})


def register_teacher(request):
    """教师注册"""
    if request.user.is_authenticated:
        return redirect('home')
    if request.method == 'POST':
        form = TeacherRegisterForm(request.POST)
        if form.is_valid():
            user = form.save()
            login(request, user)
            messages.success(request, f'欢迎加入！教师账号 {user.username} 已创建成功。')
            return redirect('home')
    else:
        form = TeacherRegisterForm()
    return render(request, 'accounts/register_teacher.html', {'form': form, 'role': 'teacher'})


def user_login(request):
    """用户登录"""
    if request.user.is_authenticated:
        return redirect('home')
    if request.method == 'POST':
        form = LoginForm(request, data=request.POST)
        if form.is_valid():
            user = form.get_user()
            remember_me = form.cleaned_data.get('remember_me')
            if not remember_me:
                request.session.set_expiry(0)
            login(request, user)
            messages.success(request, f'欢迎回来，{user.username}！')
            next_url = request.GET.get('next', 'home')
            return redirect(next_url)
        else:
            messages.error(request, '用户名或密码错误，请重试。')
    else:
        form = LoginForm()
    return render(request, 'accounts/login.html', {'form': form})


def user_logout(request):
    """用户登出"""
    logout(request)
    messages.info(request, '您已安全退出。')
    return redirect('accounts:login')


@login_required
def profile(request):
    """个人中心"""
    user = request.user
    context = {'user': user}
    if user.is_student:
        from apps.courses.models import StudyRecord
        from apps.quiz.models import ExamRecord
        context['study_records'] = StudyRecord.objects.filter(student=user).order_by('-last_study_time')[:5]
        context['exam_records'] = ExamRecord.objects.filter(student=user).order_by('-submitted_at')[:5]
    elif user.is_teacher:
        from apps.courses.models import MicroCourse
        context['my_courses'] = MicroCourse.objects.filter(teacher=user).order_by('-created_at')[:5]
    return render(request, 'accounts/profile.html', context)


@login_required
def profile_edit(request):
    """编辑个人资料"""
    if request.method == 'POST':
        form = ProfileEditForm(request.POST, request.FILES, instance=request.user)
        if form.is_valid():
            form.save()
            messages.success(request, '个人资料已更新。')
            return redirect('accounts:profile')
    else:
        form = ProfileEditForm(instance=request.user)
    return render(request, 'accounts/profile_edit.html', {'form': form})


def password_reset_request(request):
    """密码重置请求 - 输入邮箱"""
    if request.user.is_authenticated:
        return redirect('home')
    if request.method == 'POST':
        email = request.POST.get('email', '').strip()
        try:
            user = User.objects.get(email=email)
            from django.contrib.auth.tokens import default_token_generator
            from django.utils.http import urlsafe_base64_encode
            from django.utils.encoding import force_bytes
            from django.core.mail import send_mail
            from django.urls import reverse
            from django.conf import settings as django_settings
            
            uid = urlsafe_base64_encode(force_bytes(user.pk))
            token = default_token_generator.make_token(user)
            reset_url = request.build_absolute_uri(
                reverse('accounts:password_reset_confirm', kwargs={'uidb64': uid, 'token': token})
            )
            
            subject = '微课学堂 - 密码重置'
            message = f'''
亲爱的 {user.username}，

您请求重置密码。请点击下方链接在 24 小时内重置密码：

{reset_url}

如果您没有请求重置密码，请忽略此邮件。

微课学堂团队
            '''
            from_email = django_settings.DEFAULT_FROM_EMAIL
            send_mail(subject, message, from_email, [email], fail_silently=False)
            messages.success(request, f'密码重置链接已发送到 {email}，请检查邮箱（包括垃圾箱）。')
            return redirect('accounts:login')
        except User.DoesNotExist:
            messages.warning(request, '该邮箱未注册，请检查后重试。')
        except Exception as e:
            messages.error(request, f'发送邮件失败：{str(e)}。请稍后重试或联系管理员。')
    return render(request, 'accounts/password_reset_request.html')


def password_reset_confirm(request, uidb64, token):
    """密码重置确认 - 设置新密码"""
    if request.user.is_authenticated:
        return redirect('home')
    
    from django.contrib.auth.tokens import default_token_generator
    from django.utils.http import urlsafe_base64_decode
    from django.utils.encoding import force_str
    
    try:
        uid = force_str(urlsafe_base64_decode(uidb64))
        user = User.objects.get(pk=uid)
    except (TypeError, ValueError, OverflowError, User.DoesNotExist):
        messages.error(request, '重置链接无效或已过期。')
        return redirect('accounts:password_reset_request')
    
    if not default_token_generator.check_token(user, token):
        messages.error(request, '重置链接已过期，请重新申请。')
        return redirect('accounts:password_reset_request')
    
    if request.method == 'POST':
        password1 = request.POST.get('password1', '').strip()
        password2 = request.POST.get('password2', '').strip()
        
        if not password1 or not password2:
            messages.error(request, '密码不能为空。')
        elif len(password1) < 6:
            messages.error(request, '密码长度至少 6 个字符。')
        elif password1 != password2:
            messages.error(request, '两次输入的密码不一致。')
        else:
            user.set_password(password1)
            user.save()
            messages.success(request, '密码已重置成功，请用新密码登录。')
            return redirect('accounts:login')
    
    return render(request, 'accounts/password_reset_confirm.html', {'user': user})


def send_verification_code(request):
    """发送邮箱验证码（AJAX）"""
    from django.http import JsonResponse
    from django.core.mail import send_mail
    from .models import EmailVerificationCode
    
    if request.method != 'POST':
        return JsonResponse({'ok': False, 'msg': '方法不允许'}, status=405)
    
    email = request.POST.get('email', '').strip()
    purpose = request.POST.get('purpose', 'register')
    
    if not email:
        return JsonResponse({'ok': False, 'msg': '邮箱不能为空'})
    
    # 检查邮箱格式
    from django.core.validators import validate_email
    from django.core.exceptions import ValidationError
    try:
        validate_email(email)
    except ValidationError:
        return JsonResponse({'ok': False, 'msg': '邮箱格式不正确'})
    
    # 检查邮箱是否已注册（仅注册时检查）
    if purpose == 'register' and User.objects.filter(email=email).exists():
        return JsonResponse({'ok': False, 'msg': '该邮箱已被注册'})
    
    # 重置密码时检查邮箱是否存在
    if purpose == 'reset_password' and not User.objects.filter(email=email).exists():
        return JsonResponse({'ok': False, 'msg': '该邮箱未注册，请检查后重试'})
    
    try:
        # 删除该邮箱之前的未使用验证码
        EmailVerificationCode.objects.filter(email=email, purpose=purpose, is_used=False).delete()
        
        # 创建新验证码
        code_obj = EmailVerificationCode.create_code(email, purpose, expires_minutes=10)
        
        # 发送邮件
        from django.conf import settings as django_settings
        from_email = django_settings.DEFAULT_FROM_EMAIL
        subject = f'微课学堂 - {code_obj.get_purpose_display()}验证码'
        message = f'''
亲爱的用户，

您的验证码是：{code_obj.code}

验证码有效期为 10 分钟，请勿泄露给他人。

微课学堂团队
        '''
        send_mail(subject, message, from_email, [email], fail_silently=False)
        
        return JsonResponse({'ok': True, 'msg': f'验证码已发送到 {email}'})
    except Exception as e:
        return JsonResponse({'ok': False, 'msg': f'发送失败：{str(e)}'})


def verify_code(request):
    """验证邮箱验证码（AJAX）"""
    from django.http import JsonResponse
    from .models import EmailVerificationCode
    
    if request.method != 'POST':
        return JsonResponse({'ok': False, 'msg': '方法不允许'}, status=405)
    
    email = request.POST.get('email', '').strip()
    code = request.POST.get('code', '').strip()
    purpose = request.POST.get('purpose', 'register')
    
    if not email or not code:
        return JsonResponse({'ok': False, 'msg': '邮箱和验证码不能为空'})
    
    try:
        code_obj = EmailVerificationCode.objects.filter(
            email=email, purpose=purpose, is_used=False
        ).latest('created_at')
    except EmailVerificationCode.DoesNotExist:
        return JsonResponse({'ok': False, 'msg': '验证码不存在或已过期'})
    
    success, msg = code_obj.verify(code)
    if success:
        return JsonResponse({'ok': True, 'msg': msg})
    else:
        return JsonResponse({'ok': False, 'msg': msg})


def verify_code_demo(request):
    """邮箱验证码演示页面"""
    return render(request, 'accounts/verify_code_demo.html')


def password_reset_with_code(request):
    """通过邮箱验证码重置密码（AJAX）"""
    from django.http import JsonResponse
    from .models import EmailVerificationCode

    if request.method != 'POST':
        return JsonResponse({'ok': False, 'msg': '方法不允许'}, status=405)

    email = request.POST.get('email', '').strip()
    code = request.POST.get('code', '').strip()
    pwd1 = request.POST.get('password1', '').strip()
    pwd2 = request.POST.get('password2', '').strip()

    if not email or not code:
        return JsonResponse({'ok': False, 'field': 'code', 'msg': '邮箱和验证码不能为空'})
    if not pwd1:
        return JsonResponse({'ok': False, 'field': 'pwd', 'msg': '密码不能为空'})
    if len(pwd1) < 6:
        return JsonResponse({'ok': False, 'field': 'pwd', 'msg': '密码长度至少6个字符'})
    import re
    if not re.search(r'[a-zA-Z]', pwd1) or not re.search(r'[0-9]', pwd1):
        return JsonResponse({'ok': False, 'field': 'pwd', 'msg': '密码必须同时包含字母和数字'})
    if pwd1 != pwd2:
        return JsonResponse({'ok': False, 'field': 'pwd', 'msg': '两次输入的密码不一致'})

    try:
        user = User.objects.get(email=email)
    except User.DoesNotExist:
        return JsonResponse({'ok': False, 'field': 'code', 'msg': '该邮箱未注册'})

    try:
        code_obj = EmailVerificationCode.objects.filter(
            email=email, purpose='reset_password', is_used=False
        ).latest('created_at')
    except EmailVerificationCode.DoesNotExist:
        return JsonResponse({'ok': False, 'field': 'code', 'msg': '验证码不存在或已过期，请重新发送'})

    success, msg = code_obj.verify(code)
    if not success:
        return JsonResponse({'ok': False, 'field': 'code', 'msg': msg})

    user.set_password(pwd1)
    user.save()
    return JsonResponse({'ok': True, 'msg': '密码重置成功'})
