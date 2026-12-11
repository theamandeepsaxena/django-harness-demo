from django.http import JsonResponse
from django.urls import path


def home(request):
    return JsonResponse({
        "application": "Django Harness CI/CD Demo",
        "status": "running",
        "message": "Application deployed successfully"
    })


def health(request):
    return JsonResponse({
        "status": "healthy"
    })


urlpatterns = [
    path("", home, name="home"),
    path("health/", health, name="health"),
]
