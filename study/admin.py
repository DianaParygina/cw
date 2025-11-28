from django.contrib import admin
from study.models import Study

# Register your models here.
@admin.register(Study)
class StudyAdmin(admin.ModelAdmin):
    pass
