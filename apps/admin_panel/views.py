"""
管理员后台 - 视图
"""
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.db.models import Count, Avg, Q
from django.utils import timezone
from django.core.paginator import Paginator
from apps.accounts.models import User
from apps.accounts.decorators import admin_required
from apps.courses.models import MicroCourse, Category, StudyRecord
from apps.courses.forms import CourseReviewForm
from apps.quiz.models import Exam, ExamRecord


@admin_required
def dashboard(request):
    """管理员控制台"""
    stats = {
        'total_users': User.objects.count(),
        'total_students': User.objects.filter(role=User.Role.STUDENT).count(),
        'total_teachers': User.objects.filter(role=User.Role.TEACHER).count(),
        'total_courses': MicroCourse.objects.count(),
        'published_courses': MicroCourse.objects.filter(status=MicroCourse.Status.PUBLISHED).count(),
        'pending_courses': MicroCourse.objects.filter(status=MicroCourse.Status.PENDING).count(),
        'total_exams': Exam.objects.count(),
        'total_study_records': StudyRecord.objects.count(),
    }
    pending_courses = MicroCourse.objects.filter(status=MicroCourse.Status.PENDING).order_by('-created_at')[:5]
    recent_users = User.objects.order_by('-created_at')[:5]
    return render(request, 'admin_panel/dashboard.html', {
        'stats': stats,
        'pending_courses': pending_courses,
        'recent_users': recent_users,
    })


@admin_required
def user_list(request):
    """用户管理列表"""
    role = request.GET.get('role', '')
    search = request.GET.get('search', '')
    qs = User.objects.all().order_by('-created_at')
    if role:
        qs = qs.filter(role=role)
    if search:
        qs = qs.filter(Q(username__icontains=search) | Q(email__icontains=search))
    paginator = Paginator(qs, 20)
    users = paginator.get_page(request.GET.get('page', 1))
    return render(request, 'admin_panel/user_list.html', {
        'users': users, 'role': role, 'search': search
    })


@admin_required
def user_toggle_active(request, pk):
    """启用/禁用用户"""
    user = get_object_or_404(User, pk=pk)
    if user == request.user:
        messages.error(request, '不能禁用当前登录账号。')
    else:
        user.is_active = not user.is_active
        user.save()
        status = '启用' if user.is_active else '禁用'
        messages.success(request, f'用户 {user.username} 已{status}。')
    return redirect('admin_panel:user_list')


@admin_required
def category_list(request):
    """分类管理"""
    categories = Category.objects.annotate(
        course_count=Count('microcourse', filter=Q(microcourse__status=MicroCourse.Status.PUBLISHED))
    ).order_by('sort_order')
    return render(request, 'admin_panel/category_list.html', {'categories': categories})


@admin_required
def category_create(request):
    """创建分类"""
    if request.method == 'POST':
        name = request.POST.get('name', '').strip()
        desc = request.POST.get('description', '').strip()
        icon = request.POST.get('icon', 'bi-collection').strip()
        sort_order = int(request.POST.get('sort_order', 0))
        if name:
            Category.objects.create(name=name, description=desc, icon=icon, sort_order=sort_order)
            messages.success(request, f'分类「{name}」已创建。')
        return redirect('admin_panel:category_list')
    return render(request, 'admin_panel/category_form.html', {'action': '新增分类'})


@admin_required
def category_edit(request, pk):
    """编辑分类"""
    category = get_object_or_404(Category, pk=pk)
    if request.method == 'POST':
        category.name = request.POST.get('name', category.name).strip()
        category.description = request.POST.get('description', '').strip()
        category.icon = request.POST.get('icon', 'bi-collection').strip()
        category.sort_order = int(request.POST.get('sort_order', 0))
        category.save()
        messages.success(request, '分类已更新。')
        return redirect('admin_panel:category_list')
    return render(request, 'admin_panel/category_form.html', {
        'action': '编辑分类', 'category': category
    })


@admin_required
def category_delete(request, pk):
    """删除分类"""
    category = get_object_or_404(Category, pk=pk)
    category.delete()
    messages.success(request, '分类已删除。')
    return redirect('admin_panel:category_list')


@admin_required
def course_review_list(request):
    """待审核微课列表"""
    status = request.GET.get('status', 'pending')
    qs = MicroCourse.objects.select_related('teacher', 'category').order_by('-created_at')
    if status:
        qs = qs.filter(status=status)
    paginator = Paginator(qs, 15)
    courses = paginator.get_page(request.GET.get('page', 1))
    return render(request, 'admin_panel/course_review_list.html', {
        'courses': courses, 'status': status,
        'status_choices': MicroCourse.Status.choices,
    })


@admin_required
def course_review(request, pk):
    """审核单个微课"""
    course = get_object_or_404(MicroCourse, pk=pk)
    if request.method == 'POST':
        form = CourseReviewForm(request.POST)
        if form.is_valid():
            action = form.cleaned_data['action']
            comment = form.cleaned_data.get('comment', '')
            course.review_comment = comment
            course.reviewed_by = request.user
            course.reviewed_at = timezone.now()
            if action == 'approve':
                course.status = MicroCourse.Status.PUBLISHED
                course.published_at = timezone.now()
                messages.success(request, f'微课「{course.title}」已通过审核并发布。')
            else:
                course.status = MicroCourse.Status.REJECTED
                messages.warning(request, f'微课「{course.title}」审核未通过。')
            course.save()
            return redirect('admin_panel:course_review_list')
    else:
        form = CourseReviewForm()
    return render(request, 'admin_panel/course_review.html', {
        'course': course, 'form': form
    })


@admin_required
def study_record_list(request):
    """学习记录详细列表"""
    from apps.courses.models import StudyRecord
    search_user = request.GET.get('user', '').strip()
    search_course = request.GET.get('course', '').strip()
    qs = StudyRecord.objects.select_related('student', 'course').order_by('-last_study_time')
    if search_user:
        qs = qs.filter(
            Q(student__username__icontains=search_user) |
            Q(student__first_name__icontains=search_user)
        )
    if search_course:
        qs = qs.filter(course__title__icontains=search_course)
    paginator = Paginator(qs, 20)
    records = paginator.get_page(request.GET.get('page', 1))
    return render(request, 'admin_panel/study_record_list.html', {
        'records': records,
        'search_user': search_user,
        'search_course': search_course,
        'total': qs.count(),
    })


@admin_required
def stats_overview(request):
    """数据统计总览"""
    from django.db.models.functions import TruncDate
    top_courses = MicroCourse.objects.filter(
        status=MicroCourse.Status.PUBLISHED
    ).order_by('-view_count')[:10]
    top_exams = Exam.objects.annotate(
        participant_count=Count('records')
    ).order_by('-participant_count')[:5]
    avg_score_data = ExamRecord.objects.filter(
        status=ExamRecord.RecordStatus.SUBMITTED
    ).values('exam__title').annotate(avg=Avg('score')).order_by('-avg')[:5]
    return render(request, 'admin_panel/stats.html', {
        'top_courses': top_courses,
        'top_exams': top_exams,
        'avg_score_data': avg_score_data,
    })
