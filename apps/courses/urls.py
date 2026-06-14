from django.urls import path
from . import views

app_name = 'courses'

urlpatterns = [
    path('', views.course_list, name='course_list'),
    path('<int:pk>/', views.course_detail, name='course_detail'),
    path('<int:pk>/comment/', views.add_comment, name='add_comment'),
    path('teacher/', views.teacher_courses, name='teacher_courses'),
    path('teacher/create/', views.course_create, name='course_create'),
    path('teacher/<int:pk>/edit/', views.course_edit, name='course_edit'),
    path('teacher/<int:pk>/submit/', views.course_submit_review, name='course_submit_review'),
    path('teacher/<int:pk>/offline/', views.course_offline, name='course_offline'),
    path('teacher/<int:pk>/delete/', views.course_delete, name='course_delete'),
    path('my-study/', views.my_study, name='my_study'),
    path('<int:pk>/progress/', views.update_progress, name='update_progress'),
]
