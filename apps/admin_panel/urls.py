from django.urls import path
from . import views

app_name = 'admin_panel'

urlpatterns = [
    path('', views.dashboard, name='dashboard'),
    path('users/', views.user_list, name='user_list'),
    path('users/<int:pk>/toggle/', views.user_toggle_active, name='user_toggle_active'),
    path('categories/', views.category_list, name='category_list'),
    path('categories/create/', views.category_create, name='category_create'),
    path('categories/<int:pk>/edit/', views.category_edit, name='category_edit'),
    path('categories/<int:pk>/delete/', views.category_delete, name='category_delete'),
    path('courses/', views.course_review_list, name='course_review_list'),
    path('courses/<int:pk>/review/', views.course_review, name='course_review'),
    path('stats/', views.stats_overview, name='stats_overview'),
    path('study-records/', views.study_record_list, name='study_record_list'),
]
