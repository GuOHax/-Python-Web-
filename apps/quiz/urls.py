from django.urls import path
from . import views

app_name = 'quiz'

urlpatterns = [
    # 教师题库管理
    path('banks/', views.bank_list, name='bank_list'),
    path('banks/create/', views.bank_create, name='bank_create'),
    path('banks/<int:pk>/', views.bank_detail, name='bank_detail'),
    path('banks/<int:pk>/edit/', views.bank_edit, name='bank_edit'),
    path('banks/<int:pk>/delete/', views.bank_delete, name='bank_delete'),
    # 教师题目管理
    path('questions/', views.question_list, name='question_list'),
    path('questions/create/', views.question_create, name='question_create'),
    path('questions/<int:pk>/edit/', views.question_edit, name='question_edit'),
    path('questions/<int:pk>/delete/', views.question_delete, name='question_delete'),
    # 教师测验管理
    path('exams/', views.exam_list, name='exam_list'),
    path('exams/create/', views.exam_create, name='exam_create'),
    path('exams/<int:pk>/edit/', views.exam_edit, name='exam_edit'),
    path('exams/<int:pk>/add-questions/', views.exam_add_questions, name='exam_add_questions'),
    path('exams/<int:pk>/publish/', views.exam_publish, name='exam_publish'),
    path('exams/<int:pk>/close/', views.exam_close, name='exam_close'),
    path('exams/<int:pk>/statistics/', views.exam_statistics, name='exam_statistics'),
    path('exams/<int:exam_pk>/reset/<int:record_pk>/', views.exam_reset_record, name='exam_reset_record'),
    # 学生测验
    path('', views.exam_index, name='exam_index'),
    path('take/<int:pk>/', views.exam_take, name='exam_take'),
    path('result/<int:pk>/', views.exam_result, name='exam_result'),
    path('my/', views.my_exams, name='my_exams'),
]
