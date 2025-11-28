from django.db import models

class Study(models.Model):

    name = models.CharField(
        max_length=100,
        unique=True,
        verbose_name="Название направления"
    )

    def __str__(self):
        return self.name
    
    class Meta:
        verbose_name = "Направление обучения"
        verbose_name_plural = "Направления обучения"


class Question(models.Model):

    text = models.TextField(
        verbose_name="Текст вопроса"
    )
    question_number = models.IntegerField(
        unique=True,
        verbose_name="Номер вопроса"
    )

    def __str__(self):
        return f"Q{self.question_number}: {self.text[:50]}..."
    
    class Meta:
        ordering = ['question_number']
        verbose_name = "Вопрос"
        verbose_name_plural = "Вопросы"


class AnswerScore(models.Model):
 
    question = models.ForeignKey(
        Question, 
        on_delete=models.CASCADE, 
        related_name='scores',
        verbose_name="Вопрос"
    )
    
    study = models.ForeignKey(
        Study, 
        on_delete=models.CASCADE, 
        related_name='scores',
        verbose_name="Направление"
    )
    
    # Например, V1, V2, V3. Это соответствует "V" части в Q1_V1.
    answer_value = models.CharField(
        max_length=10, 
        verbose_name="Вариант ответа (V1, V2, ...)"
    )
    
    points = models.IntegerField(
        default=0, 
        verbose_name="Баллы за этот ответ"
    )

    def __str__(self):
        return f"{self.question.question_number}_{self.answer_value} -> {self.study.name}: {self.points} points"
    
    class Meta:
        unique_together = ('question', 'study', 'answer_value')
        verbose_name = "Балл за ответ"
        verbose_name_plural = "Баллы за ответы"
