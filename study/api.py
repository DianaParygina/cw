from rest_framework.viewsets import GenericViewSet
from rest_framework import mixins
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import status
from django.db.models import Sum
from typing import Dict, Any, List

from .models import Study, Question, AnswerScore
from .serializers import StudySerializer, QuestionSerializer, ResultItemSerializer

class StudyViewset(mixins.ListModelMixin, GenericViewSet):
    queryset = Study.objects.all()
    serializer_class = StudySerializer


class QuestionViewset(mixins.ListModelMixin, GenericViewSet):
    queryset = Question.objects.all().order_by('question_number')
    serializer_class = QuestionSerializer


class QuizSubmitAPIView(APIView):
    def post(self, request, *args, **kwargs) -> Response:
        answers: Dict[str, str] = request.data
        all_studies = Study.objects.all()
        scores: Dict[int, int] = {study.id: 0 for study in all_studies}
        for question_id_str, answer_value in answers.items():
            try:
                question_id = int(question_id_str)
            except ValueError:
                continue 

            matching_scores = AnswerScore.objects.filter(
                question_id=question_id,
                answer_value=answer_value
            )

            for answer_score in matching_scores:
                study_id = answer_score.study_id
                scores[study_id] += answer_score.points

        studies_map = {study.id: study.name for study in all_studies}
        ranked_results: List[Dict[str, Any]] = []
        
        for study_id, score in scores.items():
            study_name = studies_map.get(study_id, "Неизвестное направление")
            ranked_results.append({
                "study_name": study_name,
                "study_id": study_id,
                "score": score
            })

        ranked_results.sort(key=lambda item: item["score"], reverse=True)
        results_serializer = ResultItemSerializer(ranked_results, many=True)
        total_max_points = AnswerScore.objects.aggregate(Sum('points'))['points__sum'] or 0
        response_data = {
            "max_possible_score_sum": total_max_points,
            "results": results_serializer.data
        }
        return Response(response_data, status=status.HTTP_200_OK)
