"""
URL configuration for app project.

The `urlpatterns` list routes URLs to views. For more information please see:
    https://docs.djangoproject.com/en/5.2/topics/http/urls/
Examples:
Function views
    1. Add an import:  from my_app import views
    2. Add a URL to urlpatterns:  path('', views.home, name='home')
Class-based views
    1. Add an import:  from other_app.views import Home
    2. Add a URL to urlpatterns:  path('', Home.as_view(), name='home')
Including another URLconf
    1. Import the include() function: from django.urls import include, path
    2. Add a URL to urlpatterns:  path('blog/', include('blog.urls'))
"""
from django.contrib import admin
from django.urls import path, include 

from study import views

from rest_framework.routers import DefaultRouter
from study.api import StudyViewset
from study.views import StudyListView, QuizView, ResultView

router = DefaultRouter()
router.register("study", StudyViewset, basename="study")
router.register("question", StudyViewset, basename="question")
router.register("results", StudyViewset, basename="results")

urlpatterns = [
    path('', StudyListView.as_view(), name='study_list'),
    path('admin/', admin.site.urls),
    path('api/', include(router.urls)),
    path('question/', QuizView.as_view(), name='question'), 
    path('results/', ResultView.as_view(), name='results'), 
]
