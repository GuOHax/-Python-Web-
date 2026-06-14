"""
在线教育微课管理系统 - 主URL配置
"""
from django.contrib import admin
from django.urls import path, include
from django.conf import settings
from django.conf.urls.static import static
from django.http import HttpResponse
from apps.courses import views as course_views

urlpatterns = [
    path('django-admin/', admin.site.urls),
    path('', course_views.home, name='home'),
    path('accounts/', include('apps.accounts.urls', namespace='accounts')),
    path('courses/', include('apps.courses.urls', namespace='courses')),
    path('quiz/', include('apps.quiz.urls', namespace='quiz')),
    path('admin-panel/', include('apps.admin_panel.urls', namespace='admin_panel')),
    path('favicon.ico', lambda r: HttpResponse(status=204)),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)
    urlpatterns += static(settings.STATIC_URL, document_root=settings.STATIC_ROOT)
