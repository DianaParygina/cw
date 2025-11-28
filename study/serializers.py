from rest_framework import serializers
from .models import Study, Question, AnswerScore
from typing import List

class StudySerializer(serializers.ModelSerializer):
    class Meta:
        model = Study
        fields = ['id', 'name']


class QuestionSerializer(serializers.ModelSerializer):
    answer_choices = serializers.SerializerMethodField()
    class Meta:
        model = Question
        fields = ['id', 'question_number', 'text', 'answer_choices']

    def get_answer_choices(self, obj: Question) -> List[str]:
        return list(obj.scores.values_list('answer_value', flat=True).distinct().order_by('answer_value'))


class ResultItemSerializer(serializers.Serializer):
    study_id = serializers.IntegerField()
    study_name = serializers.CharField(max_length=100)
    score = serializers.IntegerField()
