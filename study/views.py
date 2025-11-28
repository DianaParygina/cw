from django.db import models
from django.shortcuts import render, redirect
from django.views import View
from django.views.generic import TemplateView
from django.http import HttpRequest, HttpResponse
from typing import Any, Dict, List, Tuple

from .models import Study, Question, AnswerScore 

class StudyListView(TemplateView):
    template_name = "study/study_list.html"

    def get_context_data(self, **kwargs: Any) -> Dict[str, Any]:
        context = super().get_context_data(**kwargs)
        context['studies'] = Study.objects.all()
        return context

class QuizView(View):
    def get(self, request: HttpRequest) -> HttpResponse:
        questions = Question.objects.all().order_by('question_number')
        answer_choices = AnswerScore.objects.values_list('answer_value', flat=True).distinct().order_by('answer_value')
        
        context = {
            'questions': questions,
            'answer_choices': answer_choices,
        }
        return render(request, "study/quiz.html", context)

    def post(self, request: HttpRequest) -> HttpResponse:
        studies = Study.objects.all()
        scores: Dict[int, int] = {study.id: 0 for study in studies}
        for key, answer_value in request.POST.items():
            if key.startswith('question_'):
                try:
                    question_id = int(key.split('_')[1])
                except (IndexError, ValueError):
                    continue 
                matching_scores = AnswerScore.objects.filter(
                    question_id=question_id,
                    answer_value=answer_value
                )
                for answer_score in matching_scores:
                    study_id = answer_score.study_id
                    scores[study_id] += answer_score.points

        request.session['quiz_results'] = scores
        return redirect('results')


class ResultView(TemplateView):
    template_name = "study/results.html"

    def get_context_data(self, **kwargs: Any) -> Dict[str, Any]:
        context = super().get_context_data(**kwargs)
        scores: Dict[str, int] = self.request.session.get('quiz_results', {})  
        if not scores:
            return redirect('quiz')
        study_ids = [int(id_str) for id_str in scores.keys()]
        studies_map = {study.id: study.name for study in Study.objects.filter(id__in=study_ids)}
        ranked_results: List[Tuple[str, int]] = []
        for id_str, score in scores.items():
            study_id = int(id_str)
            study_name = studies_map.get(study_id, "Неизвестное направление")
            ranked_results.append((study_name, score))

        ranked_results.sort(key=lambda item: item[1], reverse=True)
        total_max_points = AnswerScore.objects.aggregate(models.Sum('points'))['points__sum'] or 1 
        context['ranked_results'] = ranked_results
        context['total_max_points'] = total_max_points
        return context
