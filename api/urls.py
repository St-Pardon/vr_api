from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import hello_view, health_check
from .views import TaskViewSet

router = DefaultRouter()
router.register(r'tasks', TaskViewSet, basename='task')

urlpatterns = [
    path('hello/', hello_view),
    path('health/', health_check),
    path('', include(router.urls))
]

