"""
题库与在线测验模块 - 视图
"""
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth.decorators import login_required
from django.contrib import messages
from django.utils import timezone
from django.core.paginator import Paginator
from django.db.models import Avg, Count
from .models import Question, QuestionOption, Exam, ExamQuestion, ExamRecord, StudentAnswer, QuestionBank
from .forms import QuestionForm, ExamForm, QuestionBankForm
from apps.accounts.decorators import teacher_required, student_required


# ────────────────────────────── 教师题库管理 ──────────────────────────────

@teacher_required
def bank_list(request):
    """题库列表 - 按课程分组"""
    from apps.courses.models import MicroCourse
    course_id = request.GET.get('course', '')
    banks = QuestionBank.objects.filter(teacher=request.user).select_related('related_course')
    if course_id == '0':
        banks = banks.filter(related_course__isnull=True)
    elif course_id:
        banks = banks.filter(related_course_id=course_id)
    banks = banks.order_by('-created_at')
    teacher_courses = MicroCourse.objects.filter(teacher=request.user).select_related('category').order_by('title')
    return render(request, 'quiz/bank_list.html', {
        'banks': banks,
        'course_id': course_id,
        'teacher_courses': teacher_courses,
    })


@teacher_required
def bank_create(request):
    """创建题库"""
    if request.method == 'POST':
        form = QuestionBankForm(request.POST, teacher=request.user)
        if form.is_valid():
            bank = form.save(commit=False)
            bank.teacher = request.user
            bank.save()
            messages.success(request, f'题库「{bank.name}」已创建。')
            return redirect('quiz:bank_detail', pk=bank.pk)
    else:
        form = QuestionBankForm(teacher=request.user)
    return render(request, 'quiz/bank_form.html', {'form': form, 'action': '创建题库'})


@teacher_required
def bank_edit(request, pk):
    """编辑题库"""
    bank = get_object_or_404(QuestionBank, pk=pk, teacher=request.user)
    if request.method == 'POST':
        form = QuestionBankForm(request.POST, instance=bank, teacher=request.user)
        if form.is_valid():
            form.save()
            messages.success(request, '题库信息已更新。')
            return redirect('quiz:bank_detail', pk=bank.pk)
    else:
        form = QuestionBankForm(instance=bank, teacher=request.user)
    return render(request, 'quiz/bank_form.html', {'form': form, 'action': '编辑题库', 'bank': bank})


@teacher_required
def bank_delete(request, pk):
    """删除题库"""
    bank = get_object_or_404(QuestionBank, pk=pk, teacher=request.user)
    name = bank.name
    bank.delete()
    messages.success(request, f'题库「{name}」已删除。')
    return redirect('quiz:bank_list')


@teacher_required
def bank_detail(request, pk):
    """题库详情 - 查看该题库下的所有题目"""
    bank = get_object_or_404(QuestionBank, pk=pk, teacher=request.user)
    qtype = request.GET.get('type', '')
    qs = bank.questions.all()
    if qtype:
        qs = qs.filter(question_type=qtype)
    paginator = Paginator(qs, 15)
    questions = paginator.get_page(request.GET.get('page', 1))
    return render(request, 'quiz/bank_detail.html', {
        'bank': bank,
        'questions': questions,
        'qtype': qtype,
        'type_choices': Question.QuestionType.choices,
    })


@teacher_required
def question_list(request):
    """所有题目列表（简化视图，跳转到题库）"""
    return redirect('quiz:bank_list')


@teacher_required
def question_create(request):
    """创建题目"""
    bank_id = request.GET.get('bank', '')
    bank = None
    if bank_id:
        bank = get_object_or_404(QuestionBank, pk=bank_id, teacher=request.user)
    if request.method == 'POST':
        form = QuestionForm(request.POST, teacher=request.user)
        if form.is_valid():
            question = form.save(commit=False)
            question.teacher = request.user
            question.save()
            _save_options(request, question)
            messages.success(request, '题目创建成功。')
            if question.bank:
                return redirect('quiz:bank_detail', pk=question.bank.pk)
            return redirect('quiz:bank_list')
    else:
        form = QuestionForm(teacher=request.user, bank=bank)
    return render(request, 'quiz/question_form.html', {
        'form': form, 'action': '创建题目', 'bank': bank
    })


@teacher_required
def question_edit(request, pk):
    """编辑题目"""
    question = get_object_or_404(Question, pk=pk, teacher=request.user)
    if request.method == 'POST':
        form = QuestionForm(request.POST, instance=question, teacher=request.user)
        if form.is_valid():
            form.save()
            question.options.all().delete()
            _save_options(request, question)
            messages.success(request, '题目已更新。')
            if question.bank:
                return redirect('quiz:bank_detail', pk=question.bank.pk)
            return redirect('quiz:bank_list')
    else:
        form = QuestionForm(instance=question, teacher=request.user)
    return render(request, 'quiz/question_form.html', {
        'form': form, 'action': '编辑题目', 'question': question
    })


@teacher_required
def question_delete(request, pk):
    """删除题目"""
    question = get_object_or_404(Question, pk=pk, teacher=request.user)
    bank = question.bank
    question.delete()
    messages.success(request, '题目已删除。')
    if bank:
        return redirect('quiz:bank_detail', pk=bank.pk)
    return redirect('quiz:bank_list')


def _save_options(request, question):
    """从POST数据中解析并保存选项"""
    qtype = question.question_type
    if qtype == Question.QuestionType.JUDGE:
        correct = request.POST.get('judge_correct', 'True')
        QuestionOption.objects.create(question=question, label='A', content='正确',
                                      is_correct=(correct == 'True'))
        QuestionOption.objects.create(question=question, label='B', content='错误',
                                      is_correct=(correct == 'False'))
    elif qtype in [Question.QuestionType.SINGLE, Question.QuestionType.MULTI]:
        labels = ['A', 'B', 'C', 'D', 'E', 'F']
        correct_list = request.POST.getlist('correct_options')
        for label in labels:
            content = request.POST.get(f'option_{label}', '').strip()
            if content:
                QuestionOption.objects.create(
                    question=question, label=label, content=content,
                    is_correct=(label in correct_list)
                )


# ────────────────────────────── 教师测验管理 ──────────────────────────────

@teacher_required
def exam_list(request):
    """教师测验列表"""
    exams = Exam.objects.filter(teacher=request.user).annotate(
        participant_count=Count('records')
    ).order_by('-created_at')
    return render(request, 'quiz/exam_list.html', {'exams': exams})


@teacher_required
def exam_create(request):
    """创建测验"""
    if request.method == 'POST':
        form = ExamForm(request.POST, teacher=request.user)
        if form.is_valid():
            exam = form.save(commit=False)
            exam.teacher = request.user
            exam.save()
            messages.success(request, f'测验「{exam.title}」已创建。')
            return redirect('quiz:exam_add_questions', pk=exam.pk)
    else:
        form = ExamForm(teacher=request.user)
    return render(request, 'quiz/exam_form.html', {'form': form, 'action': '创建测验'})


@teacher_required
def exam_edit(request, pk):
    """编辑测验基本信息"""
    exam = get_object_or_404(Exam, pk=pk, teacher=request.user)
    if request.method == 'POST':
        form = ExamForm(request.POST, instance=exam, teacher=request.user)
        if form.is_valid():
            form.save()
            messages.success(request, '测验信息已更新。')
            return redirect('quiz:exam_list')
    else:
        form = ExamForm(instance=exam, teacher=request.user)
    return render(request, 'quiz/exam_form.html', {'form': form, 'action': '编辑测验', 'exam': exam})


@teacher_required
def exam_add_questions(request, pk):
    """向测验添加题目"""
    exam = get_object_or_404(Exam, pk=pk, teacher=request.user)
    bank_id = request.GET.get('bank', '')
    qtype = request.GET.get('type', '')
    all_questions = Question.objects.filter(teacher=request.user).select_related('bank')
    if bank_id:
        all_questions = all_questions.filter(bank_id=bank_id)
    if qtype:
        all_questions = all_questions.filter(question_type=qtype)

    # 取已选题目ID及分值（保持用户保存时的顺序）
    selected_ids = set(exam.examquestion_set.values_list('question_id', flat=True))
    selected_scores = {eq.question_id: eq.score for eq in exam.examquestion_set.all()}
    exam_order_map = {
        eq.question_id: eq.order
        for eq in exam.examquestion_set.all()
    }

    # 按题型顺序常量（单选题→多选题→判断题→主观题）
    type_order = ['single', 'multi', 'judge', 'subjective']

    def _sort_key(q):
        return (
            type_order.index(q.question_type) if q.question_type in type_order else 99,
            q.created_at
        )

    # 分离并排序
    selected_qs = sorted([q for q in all_questions if q.pk in selected_ids], key=_sort_key)
    unselected_qs = sorted([q for q in all_questions if q.pk not in selected_ids], key=_sort_key)

    def _build_grouped(qs):
        """返回列表，每个元素是包含题目及其元数据的字典"""
        result = []
        seen = set()
        for q in qs:
            is_new_type = q.question_type not in seen
            if is_new_type:
                seen.add(q.question_type)
            result.append({
                'q': q,
                'is_new_type': is_new_type,
                'type_count': sum(1 for x in qs if x.question_type == q.question_type),
            })
        return result

    def _enrich_grouped(grouped):
        """为分组中的每个题目附加上完整渲染内容（用于弹窗详情）"""
        # 一次性预加载所有选项（避免 N+1）
        q_ids = [item['q'].pk for item in grouped]
        options_map = {}
        if q_ids:
            opts = QuestionOption.objects.filter(question_id__in=q_ids).select_related('question')
            for op in opts:
                options_map.setdefault(op.question_id, []).append(op)
        for item in grouped:
            q = item['q']
            opts = options_map.get(q.pk, [])
            item['display_content'] = _render_question_display(q, opts)
        return grouped

    def _render_question_display(q, options):
        """渲染题目的完整展示内容（用于弹窗）"""
        type_label = q.get_question_type_display()
        diff_label = q.get_difficulty_display()
        bank_name = q.bank.name if q.bank else ''

        # 主体内容
        content = q.content

        # 客观题附加选项
        extra = ''
        if q.question_type in ('single', 'multi', 'judge') and options:
            if q.question_type == 'judge':
                for op in options:
                    extra += f'<div style="padding:.35rem .6rem;font-size:.88rem;color:var(--mc-text);background:var(--mc-surface);border:1px solid var(--mc-border);border-radius:6px;margin-top:.4rem;">{op.content}</div>'
            else:
                labels = list('ABCDEFGH')
                for i, op in enumerate(options):
                    is_correct = '✓' if op.is_correct else ''
                    style = 'background:rgba(76,175,114,.08);border-color:var(--mc-accent);' if op.is_correct else ''
                    extra += f'<div style="display:flex;align-items:flex-start;padding:.3rem .6rem;font-size:.88rem;color:var(--mc-text);background:var(--mc-surface);border:1px solid var(--mc-border);border-radius:6px;margin-top:.3rem;{style}">' \
                             f'<span style="font-weight:600;margin-right:.5rem;min-width:1.2rem;color:var(--mc-primary);">{labels[i] if i < len(labels) else ""}.</span>' \
                             f'<span style="flex:1;">{op.content}</span>' \
                             f'<span style="color:var(--mc-accent);font-weight:600;margin-left:.5rem;">{is_correct}</span>' \
                             f'</div>'

        return {
            'type_label': type_label,
            'diff_label': diff_label,
            'bank_name': bank_name,
            'content': content,
            'extra': extra,
            'has_options': bool(options),
        }

    # 预加载选项，避免 N+1 查询
    selected_grouped = _build_grouped(selected_qs)
    unselected_grouped = _build_grouped(unselected_qs)

    # 附加上完整显示数据
    selected_grouped = _enrich_grouped(selected_grouped)
    unselected_grouped = _enrich_grouped(unselected_grouped)

    # 按题型统计已选数量
    selected_by_type = {}
    for q in selected_qs:
        selected_by_type.setdefault(q.question_type, []).append(q)

    banks = QuestionBank.objects.filter(teacher=request.user).select_related('related_course')
    if request.method == 'POST':
        selected = request.POST.getlist('question_ids')
        if not selected:
            messages.error(request, '请至少选择一道题目，或返回测验列表取消本次修改。')
            return redirect('quiz:exam_add_questions', pk=pk)
        exam.examquestion_set.all().delete()
        for order, qid in enumerate(selected):
            raw_score = request.POST.get(f'score_{qid}', '').strip()
            try:
                score = int(raw_score) if raw_score else 5
                if score < 1:
                    score = 1
                elif score > 100:
                    score = 100
            except (ValueError, TypeError):
                score = 5
            ExamQuestion.objects.create(exam=exam, question_id=int(qid), score=score, order=order)
        messages.success(request, '题目设置已保存。')
        return redirect('quiz:exam_list')
    return render(request, 'quiz/exam_add_questions.html', {
        'exam': exam,
        'selected_grouped': selected_grouped,
        'unselected_grouped': unselected_grouped,
        'selected_ids': selected_ids,
        'selected_scores': selected_scores,
        'selected_by_type': selected_by_type,
        'banks': banks,
        'bank_id': bank_id,
        'qtype': qtype,
        'type_choices': Question.QuestionType.choices,
    })


@teacher_required
def exam_publish(request, pk):
    """发布测验"""
    exam = get_object_or_404(Exam, pk=pk, teacher=request.user)
    if exam.examquestion_set.count() == 0:
        messages.error(request, '请先添加题目后再发布。')
    else:
        exam.status = Exam.Status.PUBLISHED
        exam.save()
        messages.success(request, f'测验「{exam.title}」已发布。')
    return redirect('quiz:exam_list')


@teacher_required
def exam_close(request, pk):
    """关闭测验"""
    exam = get_object_or_404(Exam, pk=pk, teacher=request.user)
    exam.status = Exam.Status.CLOSED
    exam.save()
    messages.success(request, f'测验「{exam.title}」已关闭。')
    return redirect('quiz:exam_list')


@teacher_required
def exam_statistics(request, pk):
    """测验统计"""
    exam = get_object_or_404(Exam, pk=pk, teacher=request.user)
    records = ExamRecord.objects.filter(exam=exam, status=ExamRecord.RecordStatus.SUBMITTED)
    avg_score = records.aggregate(avg=Avg('score'))['avg'] or 0
    total = records.count()
    pass_count = records.filter(score__gte=exam.pass_score).count()
    eq_list = exam.examquestion_set.select_related('question').all()
    q_stats = []
    for eq in eq_list:
        answers = StudentAnswer.objects.filter(record__exam=exam, question=eq.question)
        correct = answers.filter(is_correct=True).count()
        total_ans = answers.count()
        q_stats.append({
            'question': eq.question,
            'score': eq.score,
            'correct_rate': round(correct / total_ans * 100, 1) if total_ans else 0,
        })
    return render(request, 'quiz/exam_statistics.html', {
        'exam': exam,
        'records': records,
        'avg_score': round(avg_score, 1),
        'total': total,
        'pass_count': pass_count,
        'q_stats': q_stats,
    })


@teacher_required
def exam_reset_record(request, exam_pk, record_pk):
    """退回学生成绩，允许重新测验"""
    exam = get_object_or_404(Exam, pk=exam_pk, teacher=request.user)
    record = get_object_or_404(ExamRecord, pk=record_pk, exam=exam)
    student_name = record.student.username
    record.answers.all().delete()
    record.delete()
    messages.success(request, f'已退回学生「{student_name}」的答卷，该学生可重新参加测验。')
    return redirect('quiz:exam_statistics', pk=exam_pk)


# ────────────────────────────── 学生测验 ──────────────────────────────

@login_required
def exam_index(request):
    """学生可参加的测验列表"""
    now = timezone.now()
    exams = Exam.objects.filter(status=Exam.Status.PUBLISHED)
    my_records = {r.exam_id: r for r in ExamRecord.objects.filter(student=request.user)}
    return render(request, 'quiz/exam_index.html', {
        'exams': exams, 'my_records': my_records, 'now': now
    })


@login_required
@student_required
def exam_take(request, pk):
    """学生进入测验/作答"""
    exam = get_object_or_404(Exam, pk=pk)
    if not exam.is_available():
        messages.error(request, '该测验当前不可参加。')
        return redirect('quiz:exam_index')
    record, created = ExamRecord.objects.get_or_create(
        student=request.user, exam=exam,
        defaults={'status': ExamRecord.RecordStatus.IN_PROGRESS}
    )
    if record.status == ExamRecord.RecordStatus.SUBMITTED:
        messages.info(request, '您已完成该测验，请查看成绩。')
        return redirect('quiz:exam_result', pk=pk)
    eq_list = exam.examquestion_set.select_related('question').prefetch_related('question__options').all()
    # 已保存的答案
    saved = {a.question_id: a.answer_text for a in StudentAnswer.objects.filter(record=record)}
    if request.method == 'POST':
        for eq in eq_list:
            q = eq.question
            if q.question_type == Question.QuestionType.MULTI:
                ans = ','.join(sorted(request.POST.getlist(f'q_{q.pk}')))
            else:
                ans = request.POST.get(f'q_{q.pk}', '')
            StudentAnswer.objects.update_or_create(
                record=record, question=q,
                defaults={'answer_text': ans}
            )
        # 自动判分（客观题）
        _auto_grade(record, eq_list)
        record.status = ExamRecord.RecordStatus.SUBMITTED
        record.submitted_at = timezone.now()
        record.save()
        messages.success(request, '答卷已提交！')
        return redirect('quiz:exam_result', pk=pk)
    exam.time_limit_seconds = exam.time_limit * 60
    return render(request, 'quiz/exam_take.html', {
        'exam': exam, 'eq_list': eq_list, 'record': record, 'saved': saved
    })


def _auto_grade(record, eq_list):
    """自动评分客观题"""
    total = 0
    for eq in eq_list:
        q = eq.question
        if q.question_type == Question.QuestionType.SUBJECTIVE:
            continue
        try:
            sa = StudentAnswer.objects.get(record=record, question=q)
        except StudentAnswer.DoesNotExist:
            continue
        correct_labels = set(
            q.options.filter(is_correct=True).values_list('label', flat=True)
        )
        if q.question_type == Question.QuestionType.MULTI:
            given = set(sa.answer_text.split(',')) if sa.answer_text else set()
        else:
            given = {sa.answer_text} if sa.answer_text else set()
        is_correct = (given == correct_labels)
        sa.is_correct = is_correct
        sa.score_got = eq.score if is_correct else 0
        sa.save()
        total += sa.score_got
    record.score = total
    record.save()


@login_required
@student_required
def exam_result(request, pk):
    """查看成绩与错题回顾"""
    exam = get_object_or_404(Exam, pk=pk, status=Exam.Status.PUBLISHED)
    record = get_object_or_404(ExamRecord, student=request.user, exam=exam,
                               status=ExamRecord.RecordStatus.SUBMITTED)
    answers = StudentAnswer.objects.filter(record=record).select_related(
        'question').prefetch_related('question__options')
    eq_map = {eq.question_id: eq.score for eq in exam.examquestion_set.all()}
    return render(request, 'quiz/exam_result.html', {
        'exam': exam, 'record': record, 'answers': answers, 'eq_map': eq_map
    })


@login_required
@student_required
def my_exams(request):
    """学生测验历史"""
    records = ExamRecord.objects.filter(
        student=request.user, status=ExamRecord.RecordStatus.SUBMITTED
    ).select_related('exam').order_by('-submitted_at')
    return render(request, 'quiz/my_exams.html', {'records': records})
