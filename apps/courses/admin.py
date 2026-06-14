from django.contrib import admin
from .models import Category, MicroCourse, StudyRecord, CourseComment


@admin.register(Category)
class CategoryAdmin(admin.ModelAdmin):
    list_display = ('name', 'sort_order', 'created_at')
    search_fields = ('name',)


@admin.register(MicroCourse)
class MicroCourseAdmin(admin.ModelAdmin):
    list_display = ('title', 'teacher', 'category', 'status', 'view_count', 'created_at')
    list_filter = ('status', 'category')
    search_fields = ('title', 'teacher__username')
    readonly_fields = ('view_count', 'created_at', 'updated_at')


@admin.register(StudyRecord)
class StudyRecordAdmin(admin.ModelAdmin):
    list_display = ('student', 'course', 'watched', 'last_study_time')
    list_filter = ('watched',)


@admin.register(CourseComment)
class CourseCommentAdmin(admin.ModelAdmin):
    list_display = ('user', 'course', 'rating', 'created_at')
    list_filter = ('rating',)
