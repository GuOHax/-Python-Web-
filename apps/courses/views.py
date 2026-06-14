"""
微课管理模块 - 视图
"""
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.db.models import Q, Count
from django.utils import timezone
from django.core.paginator import Paginator
from .models import MicroCourse, Category, StudyRecord, CourseComment
from .forms import MicroCourseForm, CourseCommentForm, CourseSearchForm, CourseReviewForm
from apps.accounts.decorators import teacher_required, student_required, teacher_or_admin_required


def home(request):
    """首页"""
    featured = MicroCourse.objects.filter(status=MicroCourse.Status.PUBLISHED).order_by('-view_count')[:6]
    newest = MicroCourse.objects.filter(status=MicroCourse.Status.PUBLISHED).order_by('-published_at')[:6]
    categories = Category.objects.all()[:8]
    total_courses = MicroCourse.objects.filter(status=MicroCourse.Status.PUBLISHED).count()
    return render(request, 'courses/home.html', {
        'featured': featured,
        'newest': newest,
        'categories': categories,
        'total_courses': total_courses,
    })


def course_list(request):
    """微课列表/搜索"""
    form = CourseSearchForm(request.GET)
    qs = MicroCourse.objects.filter(status=MicroCourse.Status.PUBLISHED)
    if form.is_valid():
        kw = form.cleaned_data.get('keyword')
        cat = form.cleaned_data.get('category')
        sort = form.cleaned_data.get('sort', 'newest')
        if kw:
            qs = qs.filter(Q(title__icontains=kw) | Q(description__icontains=kw) | Q(tags__icontains=kw))
        if cat:
            qs = qs.filter(category=cat)
        if sort == 'popular':
            qs = qs.order_by('-view_count')
        else:
            qs = qs.order_by('-published_at')
    else:
        qs = qs.order_by('-published_at')
    paginator = Paginator(qs, 12)
    page = request.GET.get('page', 1)
    courses = paginator.get_page(page)
    categories = Category.objects.all()
    return render(request, 'courses/course_list.html', {
        'courses': courses, 'form': form, 'categories': categories
    })


def course_detail(request, pk):
    """微课详情与学习"""
    course = get_object_or_404(MicroCourse, pk=pk, status=MicroCourse.Status.PUBLISHED)
    course.increment_view()
    study_record = None
    if request.user.is_authenticated and request.user.is_student:
        study_record, created = StudyRecord.objects.get_or_create(
            student=request.user, course=course
        )
        if not study_record.watched:
            study_record.watched = True
            study_record.save()
    comments = course.comments.select_related('user').all()[:20]
    comment_form = CourseCommentForm()
    related = MicroCourse.objects.filter(
        category=course.category, status=MicroCourse.Status.PUBLISHED
    ).exclude(pk=pk)[:4]
    return render(request, 'courses/course_detail.html', {
        'course': course,
        'study_record': study_record,
        'comments': comments,
        'comment_form': comment_form,
        'related': related,
    })


@login_required
def add_comment(request, pk):
    """提交评论"""
    course = get_object_or_404(MicroCourse, pk=pk, status=MicroCourse.Status.PUBLISHED)
    if request.method == 'POST':
        form = CourseCommentForm(request.POST)
        if form.is_valid():
            c = form.save(commit=False)
            c.course = course
            c.user = request.user
            c.save()
            messages.success(request, '评论已提交。')
    return redirect('courses:course_detail', pk=pk)


@teacher_required
def teacher_courses(request):
    """教师我的微课列表"""
    courses = MicroCourse.objects.filter(teacher=request.user).order_by('-created_at')
    paginator = Paginator(courses, 10)
    page = request.GET.get('page', 1)
    courses_page = paginator.get_page(page)
    return render(request, 'courses/teacher_courses.html', {'courses': courses_page})


@teacher_required
def course_create(request):
    """教师创建微课"""
    if request.method == 'POST':
        form = MicroCourseForm(request.POST, request.FILES)
        if form.is_valid():
            course = form.save(commit=False)
            course.teacher = request.user
            course.status = MicroCourse.Status.DRAFT
            course.save()
            messages.success(request, f'微课「{course.title}」已创建为草稿。')
            return redirect('courses:teacher_courses')
    else:
        form = MicroCourseForm()
    return render(request, 'courses/course_form.html', {'form': form, 'action': '创建微课'})


@teacher_required
def course_edit(request, pk):
    """教师编辑微课"""
    course = get_object_or_404(MicroCourse, pk=pk, teacher=request.user)
    if course.status == MicroCourse.Status.PUBLISHED:
        messages.warning(request, '已发布的微课不可直接编辑，请先下架后再修改。')
        return redirect('courses:teacher_courses')
    if request.method == 'POST':
        form = MicroCourseForm(request.POST, request.FILES, instance=course)
        if form.is_valid():
            form.save()
            messages.success(request, '微课信息已更新。')
            return redirect('courses:teacher_courses')
    else:
        form = MicroCourseForm(instance=course)
    return render(request, 'courses/course_form.html', {'form': form, 'action': '编辑微课', 'course': course})


@teacher_required
def course_submit_review(request, pk):
    """提交审核"""
    course = get_object_or_404(MicroCourse, pk=pk, teacher=request.user)
    if course.status in [MicroCourse.Status.DRAFT, MicroCourse.Status.REJECTED]:
        course.status = MicroCourse.Status.PENDING
        course.save()
        messages.success(request, f'微课「{course.title}」已提交审核，请等待管理员审核。')
    else:
        messages.warning(request, '当前状态不允许提交审核。')
    return redirect('courses:teacher_courses')


@teacher_required
def course_offline(request, pk):
    """教师下架微课"""
    course = get_object_or_404(MicroCourse, pk=pk, teacher=request.user)
    if course.status == MicroCourse.Status.PUBLISHED:
        course.status = MicroCourse.Status.OFFLINE
        course.save()
        messages.success(request, f'微课「{course.title}」已下架。')
    return redirect('courses:teacher_courses')


@teacher_required
def course_delete(request, pk):
    """删除草稿微课"""
    course = get_object_or_404(MicroCourse, pk=pk, teacher=request.user)
    if course.status in [MicroCourse.Status.DRAFT, MicroCourse.Status.REJECTED, MicroCourse.Status.OFFLINE]:
        title = course.title
        course.delete()
        messages.success(request, f'微课「{title}」已删除。')
    else:
        messages.error(request, '只有草稿/驳回/下架状态的微课可以删除。')
    return redirect('courses:teacher_courses')


@login_required
def my_study(request):
    """学生学习记录"""
    records = StudyRecord.objects.filter(student=request.user).select_related('course').order_by('-last_study_time')
    paginator = Paginator(records, 10)
    page = request.GET.get('page', 1)
    return render(request, 'courses/my_study.html', {'records': paginator.get_page(page)})


@login_required
def update_progress(request, pk):
    """更新学习进度（AJAX）"""
    import json
    from django.http import JsonResponse
    if request.method != 'POST':
        return JsonResponse({'ok': False}, status=405)
    if not request.user.is_student:
        return JsonResponse({'ok': False}, status=403)
    course = get_object_or_404(MicroCourse, pk=pk, status=MicroCourse.Status.PUBLISHED)
    try:
        data = json.loads(request.body)
        duration = int(data.get('duration', 0))
    except Exception:
        return JsonResponse({'ok': False}, status=400)
    record, _ = StudyRecord.objects.get_or_create(student=request.user, course=course)
    if duration > record.watch_duration:
        record.watch_duration = duration
    record.watched = True
    record.save()
    return JsonResponse({'ok': True, 'watch_duration': record.watch_duration})
