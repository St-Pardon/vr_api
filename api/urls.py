from django.urls import path, include
from rest_framework.routers import DefaultRouter
from .views import hello_view
from .views import TaskViewSet

router = DefaultRouter()
router.register(r'tasks', TaskViewSet, basename='task')

urlpatterns = [
    path('hello/', hello_view),
    path('', include(router.urls))
]

