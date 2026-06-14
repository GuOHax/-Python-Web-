from django.contrib import admin
from .models import Question, QuestionOption, Exam, ExamQuestion, ExamRecord, StudentAnswer


class OptionInline(admin.TabularInline):
    model = QuestionOption
    extra = 4


@admin.register(Question)
class QuestionAdmin(admin.ModelAdmin):
    list_display = ('content', 'question_type', 'difficulty', 'teacher', 'created_at')
    list_filter = ('question_type', 'difficulty')
    inlines = [OptionInline]


class ExamQuestionInline(admin.TabularInline):
    model = ExamQuestion
    extra = 1


@admin.register(Exam)
class ExamAdmin(admin.ModelAdmin):
    list_display = ('title', 'teacher', 'status', 'time_limit', 'created_at')
    list_filter = ('status',)
    inlines = [ExamQuestionInline]


@admin.register(ExamRecord)
class ExamRecordAdmin(admin.ModelAdmin):
    list_display = ('student', 'exam', 'status', 'score', 'submitted_at')
    list_filter = ('status',)
