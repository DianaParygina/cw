
(deftemplate profession-score
   (slot name)
   (slot points (default 0)))

(deftemplate answer
   (slot question-id)
   (slot code))

(deftemplate score
   (slot question-id)
   (slot answer-code)
   (slot profession)
   (slot points))

(deftemplate question
   (slot id)
   (slot text))

(deftemplate question-option
   (slot id)
   (slot code)
   (slot text))

(deftemplate explanation
   (slot question)
   (slot answer-code)
   (slot answer-text)
   (slot profession)
   (slot points))

(deftemplate result
   (slot profession)
   (slot points)
   (slot percent))

(deffacts init-professions
   (profession-score (name "Архитектура и строительство"))
   (profession-score (name "Военное дело, безопасность"))
   (profession-score (name "Дипломатия и международные отношения"))
   (profession-score (name "Иностранные языки и филология"))
   (profession-score (name "Информационные технологии"))
   (profession-score (name "Искусство и творчество"))
   (profession-score (name "История и культурология"))
   (profession-score (name "Кулинарные направления"))
   (profession-score (name "Медиаиндустрия, реклама, маркетинг, PR"))
   (profession-score (name "Медицина, химико-биологические науки"))
   (profession-score (name "Мода, стиль"))
   (profession-score (name "Отрасль строения транспорта"))
   (profession-score (name "Педагогика и психолгия"))
   (profession-score (name "Природа, сельское хозяйство, науки о земле"))
   (profession-score (name "Спорт и фитнес"))
   (profession-score (name "Техника и технологии"))
   (profession-score (name "Экономика, управление и бизнес"))
   (profession-score (name "Физико-математичиские науки"))
   (profession-score (name "Юриспруденция и право"))
)

(deffacts score-facts
   (score (question-id 1) (answer-code "Q1_V1") (profession "Архитектура и строительство") (points 3)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Военное дело, безопасность") (points 6)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Дипломатия и международные отношения") (points 10)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Иностранные языки и филология") (points 3)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Информационные технологии") (points 2)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Искусство и творчество") (points 5)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "История и культурология") (points 10)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Кулинарные направления") (points 3)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Медицина, химико-биологические науки") (points 4)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Мода, стиль") (points 6)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Отрасль строения транспорта") (points 5)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Педагогика и психолгия") (points 7)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Спорт и фитнес") (points 5)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Техника и технологии") (points 2)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Экономика, управление и бизнес") (points 8)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Физико-математичиские науки") (points 2)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V1") (profession "Юриспруденция и право") (points 8)) ;; Гуманитарные (история, обществознание, география)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Архитектура и строительство") (points 6)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Военное дело, безопасность") (points 2)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Дипломатия и международные отношения") (points 3)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Иностранные языки и филология") (points 3)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Информационные технологии") (points 4)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Искусство и творчество") (points 10)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "История и культурология") (points 6)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Кулинарные направления") (points 6)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 7)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Медицина, химико-биологические науки") (points 2)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Мода, стиль") (points 8)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Отрасль строения транспорта") (points 2)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Педагогика и психолгия") (points 4)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 2)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Спорт и фитнес") (points 6)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Техника и технологии") (points 4)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Экономика, управление и бизнес") (points 5)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Физико-математичиские науки") (points 3)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V2") (profession "Юриспруденция и право") (points 3)) ;; Творческие (ИЗО/рисование, музыка, литература)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Архитектура и строительство") (points 3)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Военное дело, безопасность") (points 4)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Дипломатия и международные отношения") (points 6)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Иностранные языки и филология") (points 10)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Информационные технологии") (points 2)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Искусство и творчество") (points 7)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "История и культурология") (points 6)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Кулинарные направления") (points 2)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Медицина, химико-биологические науки") (points 3)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Мода, стиль") (points 5)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Отрасль строения транспорта") (points 3)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Педагогика и психолгия") (points 8)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 3)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Спорт и фитнес") (points 4)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Техника и технологии") (points 2)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Экономика, управление и бизнес") (points 6)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Физико-математичиские науки") (points 2)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V3") (profession "Юриспруденция и право") (points 8)) ;; Языковые (русский язык, иностранные языки, лингвистика)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Архитектура и строительство") (points 2)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Военное дело, безопасность") (points 2)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Дипломатия и международные отношения") (points 3)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Иностранные языки и филология") (points 2)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Информационные технологии") (points 3)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Искусство и творчество") (points 2)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "История и культурология") (points 4)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Кулинарные направления") (points 5)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 3)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Медицина, химико-биологические науки") (points 10)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Мода, стиль") (points 2)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Отрасль строения транспорта") (points 6)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Педагогика и психолгия") (points 5)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Спорт и фитнес") (points 7)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Техника и технологии") (points 6)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Экономика, управление и бизнес") (points 4)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Физико-математичиские науки") (points 8)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V4") (profession "Юриспруденция и право") (points 4)) ;; Естественно-научные (химия, биология, экология, астрономия)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Архитектура и строительство") (points 10)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Военное дело, безопасность") (points 8)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Дипломатия и международные отношения") (points 4)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Иностранные языки и филология") (points 1)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Информационные технологии") (points 9)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Искусство и творчество") (points 3)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "История и культурология") (points 2)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Кулинарные направления") (points 4)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 4)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Медицина, химико-биологические науки") (points 6)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Мода, стиль") (points 3)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Отрасль строения транспорта") (points 8)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Педагогика и психолгия") (points 3)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 6)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Спорт и фитнес") (points 4)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Техника и технологии") (points 10)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Экономика, управление и бизнес") (points 6)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Физико-математичиские науки") (points 10)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V5") (profession "Юриспруденция и право") (points 3)) ;; Технические (математика, физика, информатика, черчение)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Архитектура и строительство") (points 3)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Военное дело, безопасность") (points 9)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Дипломатия и международные отношения") (points 2)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Иностранные языки и филология") (points 1)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Информационные технологии") (points 2)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Искусство и творчество") (points 3)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "История и культурология") (points 1)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Кулинарные направления") (points 4)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 1)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Медицина, химико-биологические науки") (points 4)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Мода, стиль") (points 5)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Отрасль строения транспорта") (points 4)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Педагогика и психолгия") (points 4)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Спорт и фитнес") (points 10)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Техника и технологии") (points 3)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Экономика, управление и бизнес") (points 2)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Физико-математичиские науки") (points 2)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V6") (profession "Юриспруденция и право") (points 2)) ;; Спортивные (физкультура)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Архитектура и строительство") (points 5)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Военное дело, безопасность") (points 7)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Дипломатия и международные отношения") (points 9)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Иностранные языки и филология") (points 6)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Информационные технологии") (points 4)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Искусство и творчество") (points 6)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "История и культурология") (points 8)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Кулинарные направления") (points 6)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Медицина, химико-биологические науки") (points 4)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Мода, стиль") (points 6)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Отрасль строения транспорта") (points 4)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Педагогика и психолгия") (points 10)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Спорт и фитнес") (points 7)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Техника и технологии") (points 4)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Экономика, управление и бизнес") (points 9)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Физико-математичиские науки") (points 4)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V7") (profession "Юриспруденция и право") (points 10)) ;; Социально-психологические (психология, философия)
   (score (question-id 1) (answer-code "Q1_V8") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 1) (answer-code "Q1_V8") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V1") (profession "Архитектура и строительство") (points 6)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Военное дело, безопасность") (points 4)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Дипломатия и международные отношения") (points 4)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Иностранные языки и филология") (points 6)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Информационные технологии") (points 10)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Искусство и творчество") (points 8)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "История и культурология") (points 8)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Кулинарные направления") (points 8)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 4)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Медицина, химико-биологические науки") (points 6)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Мода, стиль") (points 5)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Отрасль строения транспорта") (points 5)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Педагогика и психолгия") (points 3)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Спорт и фитнес") (points 3)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Техника и технологии") (points 7)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Экономика, управление и бизнес") (points 6)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Физико-математичиские науки") (points 10)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V1") (profession "Юриспруденция и право") (points 6)) ;; В тишине и одиночестве
   (score (question-id 2) (answer-code "Q2_V2") (profession "Архитектура и строительство") (points 5)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Военное дело, безопасность") (points 7)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Дипломатия и международные отношения") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Иностранные языки и филология") (points 9)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Информационные технологии") (points 4)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Искусство и творчество") (points 6)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "История и культурология") (points 8)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Кулинарные направления") (points 7)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Медицина, химико-биологические науки") (points 6)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Мода, стиль") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Отрасль строения транспорта") (points 5)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Педагогика и психолгия") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Спорт и фитнес") (points 8)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Техника и технологии") (points 5)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Экономика, управление и бизнес") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Физико-математичиские науки") (points 3)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V2") (profession "Юриспруденция и право") (points 10)) ;; Среди людей и общения
   (score (question-id 2) (answer-code "Q2_V3") (profession "Архитектура и строительство") (points 8)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Военное дело, безопасность") (points 9)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Дипломатия и международные отношения") (points 6)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Иностранные языки и филология") (points 5)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Информационные технологии") (points 3)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Искусство и творчество") (points 7)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "История и культурология") (points 6)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Кулинарные направления") (points 5)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Медицина, химико-биологические науки") (points 7)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Мода, стиль") (points 5)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Отрасль строения транспорта") (points 6)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Педагогика и психолгия") (points 7)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 10)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Спорт и фитнес") (points 10)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Техника и технологии") (points 6)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Экономика, управление и бизнес") (points 5)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Физико-математичиские науки") (points 4)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V3") (profession "Юриспруденция и право") (points 5)) ;; В движении и на природе
   (score (question-id 2) (answer-code "Q2_V4") (profession "Архитектура и строительство") (points 9)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Военное дело, безопасность") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Дипломатия и международные отношения") (points 4)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Иностранные языки и филология") (points 5)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Информационные технологии") (points 10)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Искусство и творчество") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "История и культурология") (points 5)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Кулинарные направления") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Медицина, химико-биологические науки") (points 7)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Мода, стиль") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Отрасль строения транспорта") (points 8)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Педагогика и психолгия") (points 4)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 4)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Спорт и фитнес") (points 3)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Техника и технологии") (points 10)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Экономика, управление и бизнес") (points 6)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Физико-математичиские науки") (points 9)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V4") (profession "Юриспруденция и право") (points 5)) ;; За компьютером или с техникой в руках
   (score (question-id 2) (answer-code "Q2_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 2) (answer-code "Q2_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V1") (profession "Архитектура и строительство") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Военное дело, безопасность") (points 3)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Дипломатия и международные отношения") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Иностранные языки и филология") (points 8)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Информационные технологии") (points 10)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Искусство и творчество") (points 8)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "История и культурология") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Кулинарные направления") (points 8)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Медицина, химико-биологические науки") (points 4)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Мода, стиль") (points 9)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Отрасль строения транспорта") (points 6)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Педагогика и психолгия") (points 5)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 6)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Спорт и фитнес") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Техника и технологии") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Экономика, управление и бизнес") (points 8)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Физико-математичиские науки") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V1") (profession "Юриспруденция и право") (points 7)) ;; Гибкий график
   (score (question-id 3) (answer-code "Q3_V2") (profession "Архитектура и строительство") (points 7)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Военное дело, безопасность") (points 10)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Дипломатия и международные отношения") (points 8)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Иностранные языки и филология") (points 6)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Информационные технологии") (points 5)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Искусство и творчество") (points 4)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "История и культурология") (points 7)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Кулинарные направления") (points 6)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Медицина, химико-биологические науки") (points 9)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Мода, стиль") (points 5)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Отрасль строения транспорта") (points 8)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Педагогика и психолгия") (points 8)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Спорт и фитнес") (points 7)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Техника и технологии") (points 8)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Экономика, управление и бизнес") (points 7)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Физико-математичиские науки") (points 6)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V2") (profession "Юриспруденция и право") (points 9)) ;; Стабильность
   (score (question-id 3) (answer-code "Q3_V3") (profession "Архитектура и строительство") (points 9)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Военное дело, безопасность") (points 3)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Дипломатия и международные отношения") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Иностранные языки и филология") (points 8)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Информационные технологии") (points 9)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Искусство и творчество") (points 10)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "История и культурология") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Кулинарные направления") (points 10)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Медицина, химико-биологические науки") (points 6)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Мода, стиль") (points 10)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Отрасль строения транспорта") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Педагогика и психолгия") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Спорт и фитнес") (points 8)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Техника и технологии") (points 8)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Экономика, управление и бизнес") (points 7)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Физико-математичиские науки") (points 6)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V3") (profession "Юриспруденция и право") (points 5)) ;; Творчество
   (score (question-id 3) (answer-code "Q3_V4") (profession "Архитектура и строительство") (points 7)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Военное дело, безопасность") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Дипломатия и международные отношения") (points 10)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Иностранные языки и филология") (points 7)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Информационные технологии") (points 9)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Искусство и творчество") (points 7)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "История и культурология") (points 6)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Кулинарные направления") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Медицина, химико-биологические науки") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Мода, стиль") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Отрасль строения транспорта") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Педагогика и психолгия") (points 6)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Спорт и фитнес") (points 8)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Техника и технологии") (points 9)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Экономика, управление и бизнес") (points 10)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Физико-математичиские науки") (points 7)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V4") (profession "Юриспруденция и право") (points 10)) ;; Высокая зарплата
   (score (question-id 3) (answer-code "Q3_V5") (profession "Архитектура и строительство") (points 5)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Военное дело, безопасность") (points 9)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Дипломатия и международные отношения") (points 8)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Иностранные языки и филология") (points 8)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Информационные технологии") (points 5)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Искусство и творчество") (points 4)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "История и культурология") (points 6)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Кулинарные направления") (points 6)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Медицина, химико-биологические науки") (points 10)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Мода, стиль") (points 5)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Отрасль строения транспорта") (points 6)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Педагогика и психолгия") (points 10)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Спорт и фитнес") (points 9)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Техника и технологии") (points 7)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Экономика, управление и бизнес") (points 6)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Физико-математичиские науки") (points 5)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V5") (profession "Юриспруденция и право") (points 9)) ;; Помощь людям
   (score (question-id 3) (answer-code "Q3_V6") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 3) (answer-code "Q3_V6") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V1") (profession "Архитектура и строительство") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Военное дело, безопасность") (points 8)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Дипломатия и международные отношения") (points 6)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Иностранные языки и филология") (points 6)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Информационные технологии") (points 10)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Искусство и творчество") (points 4)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "История и культурология") (points 6)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Кулинарные направления") (points 5)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Медицина, химико-биологические науки") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Мода, стиль") (points 5)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Отрасль строения транспорта") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Педагогика и психолгия") (points 6)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Спорт и фитнес") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Техника и технологии") (points 9)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Экономика, управление и бизнес") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Физико-математичиские науки") (points 10)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V1") (profession "Юриспруденция и право") (points 7)) ;; Логические
   (score (question-id 4) (answer-code "Q4_V2") (profession "Архитектура и строительство") (points 9)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Военное дело, безопасность") (points 3)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Дипломатия и международные отношения") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Иностранные языки и филология") (points 8)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Информационные технологии") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Искусство и творчество") (points 10)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "История и культурология") (points 7)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Кулинарные направления") (points 10)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Медицина, химико-биологические науки") (points 4)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Мода, стиль") (points 10)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Отрасль строения транспорта") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Педагогика и психолгия") (points 8)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Спорт и фитнес") (points 7)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Техника и технологии") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Экономика, управление и бизнес") (points 6)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Физико-математичиские науки") (points 4)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V2") (profession "Юриспруденция и право") (points 4)) ;; Творческие
   (score (question-id 4) (answer-code "Q4_V3") (profession "Архитектура и строительство") (points 6)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Военное дело, безопасность") (points 9)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Дипломатия и международные отношения") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Иностранные языки и филология") (points 5)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Информационные технологии") (points 9)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Искусство и творчество") (points 5)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "История и культурология") (points 9)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Кулинарные направления") (points 6)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Медицина, химико-биологические науки") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Мода, стиль") (points 6)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Отрасль строения транспорта") (points 9)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Педагогика и психолгия") (points 9)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Спорт и фитнес") (points 8)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Техника и технологии") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Экономика, управление и бизнес") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Физико-математичиские науки") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V3") (profession "Юриспруденция и право") (points 10)) ;; Аналитические
   (score (question-id 4) (answer-code "Q4_V4") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 4) (answer-code "Q4_V4") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V1") (profession "Архитектура и строительство") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Военное дело, безопасность") (points 2)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Дипломатия и международные отношения") (points 5)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Иностранные языки и филология") (points 7)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Информационные технологии") (points 10)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Искусство и творчество") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "История и культурология") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Кулинарные направления") (points 5)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 7)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Медицина, химико-биологические науки") (points 2)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Мода, стиль") (points 7)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Отрасль строения транспорта") (points 5)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Педагогика и психолгия") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Спорт и фитнес") (points 4)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Техника и технологии") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Экономика, управление и бизнес") (points 7)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Физико-математичиские науки") (points 5)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V1") (profession "Юриспруденция и право") (points 6)) ;; Онлайн
   (score (question-id 5) (answer-code "Q5_V2") (profession "Архитектура и строительство") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Военное дело, безопасность") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Дипломатия и международные отношения") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Иностранные языки и филология") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Информационные технологии") (points 6)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Искусство и творчество") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "История и культурология") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Кулинарные направления") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Медицина, химико-биологические науки") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Мода, стиль") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Отрасль строения транспорта") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Педагогика и психолгия") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Спорт и фитнес") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Техника и технологии") (points 9)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Экономика, управление и бизнес") (points 8)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Физико-математичиские науки") (points 7)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V2") (profession "Юриспруденция и право") (points 10)) ;; Очно
   (score (question-id 5) (answer-code "Q5_V3") (profession "Архитектура и строительство") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Военное дело, безопасность") (points 5)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Дипломатия и международные отношения") (points 7)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Иностранные языки и филология") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Информационные технологии") (points 9)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Искусство и творчество") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "История и культурология") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Кулинарные направления") (points 7)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Медицина, химико-биологические науки") (points 7)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Мода, стиль") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Отрасль строения транспорта") (points 7)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Педагогика и психолгия") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Спорт и фитнес") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Техника и технологии") (points 9)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Экономика, управление и бизнес") (points 9)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Физико-математичиские науки") (points 9)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V3") (profession "Юриспруденция и право") (points 8)) ;; Смешанный
   (score (question-id 5) (answer-code "Q5_V4") (profession "Архитектура и строительство") (points 7)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Военное дело, безопасность") (points 3)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Дипломатия и международные отношения") (points 6)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Иностранные языки и филология") (points 8)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Информационные технологии") (points 9)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Искусство и творчество") (points 9)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "История и культурология") (points 8)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Кулинарные направления") (points 6)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Медицина, химико-биологические науки") (points 1)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Мода, стиль") (points 8)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Отрасль строения транспорта") (points 5)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Педагогика и психолгия") (points 5)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Спорт и фитнес") (points 6)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Техника и технологии") (points 7)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Экономика, управление и бизнес") (points 9)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Физико-математичиские науки") (points 5)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V4") (profession "Юриспруденция и право") (points 7)) ;; Самообучение
   (score (question-id 5) (answer-code "Q5_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 5) (answer-code "Q5_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V1") (profession "Архитектура и строительство") (points 6)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Военное дело, безопасность") (points 5)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Дипломатия и международные отношения") (points 7)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Иностранные языки и филология") (points 8)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Информационные технологии") (points 9)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Искусство и творчество") (points 6)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "История и культурология") (points 10)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Кулинарные направления") (points 5)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 7)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Медицина, химико-биологические науки") (points 8)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Мода, стиль") (points 6)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Отрасль строения транспорта") (points 6)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Педагогика и психолгия") (points 8)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Спорт и фитнес") (points 5)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Техника и технологии") (points 7)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Экономика, управление и бизнес") (points 9)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Физико-математичиские науки") (points 10)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V1") (profession "Юриспруденция и право") (points 10)) ;; Через текст и чтение
   (score (question-id 6) (answer-code "Q6_V2") (profession "Архитектура и строительство") (points 10)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Военное дело, безопасность") (points 7)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Дипломатия и международные отношения") (points 6)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Иностранные языки и филология") (points 6)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Информационные технологии") (points 8)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Искусство и творчество") (points 10)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "История и культурология") (points 7)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Кулинарные направления") (points 8)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Медицина, химико-биологические науки") (points 7)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Мода, стиль") (points 10)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Отрасль строения транспорта") (points 9)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Педагогика и психолгия") (points 7)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Спорт и фитнес") (points 8)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Техника и технологии") (points 9)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Экономика, управление и бизнес") (points 7)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Физико-математичиские науки") (points 8)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V2") (profession "Юриспруденция и право") (points 6)) ;; Через картинки и схемы
   (score (question-id 6) (answer-code "Q6_V3") (profession "Архитектура и строительство") (points 5)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Военное дело, безопасность") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Дипломатия и международные отношения") (points 10)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Иностранные языки и филология") (points 10)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Информационные технологии") (points 5)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Искусство и творчество") (points 7)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "История и культурология") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Кулинарные направления") (points 6)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Медицина, химико-биологические науки") (points 6)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Мода, стиль") (points 7)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Отрасль строения транспорта") (points 5)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Педагогика и психолгия") (points 10)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 6)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Спорт и фитнес") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Техника и технологии") (points 5)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Экономика, управление и бизнес") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Физико-математичиские науки") (points 4)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V3") (profession "Юриспруденция и право") (points 8)) ;; Через прослушивание
   (score (question-id 6) (answer-code "Q6_V4") (profession "Архитектура и строительство") (points 9)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Военное дело, безопасность") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Дипломатия и международные отношения") (points 7)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Иностранные языки и филология") (points 6)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Информационные технологии") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Искусство и творчество") (points 8)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "История и культурология") (points 5)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Кулинарные направления") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 7)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Медицина, химико-биологические науки") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Мода, стиль") (points 8)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Отрасль строения транспорта") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Педагогика и психолгия") (points 8)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Спорт и фитнес") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Техника и технологии") (points 10)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Экономика, управление и бизнес") (points 7)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Физико-математичиские науки") (points 9)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V4") (profession "Юриспруденция и право") (points 6)) ;; Через практику и действия
   (score (question-id 6) (answer-code "Q6_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 6) (answer-code "Q6_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V1") (profession "Архитектура и строительство") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Военное дело, безопасность") (points 7)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Дипломатия и международные отношения") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Иностранные языки и филология") (points 6)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Информационные технологии") (points 9)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Искусство и творчество") (points 7)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "История и культурология") (points 6)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Кулинарные направления") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Медицина, химико-биологические науки") (points 7)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Мода, стиль") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Отрасль строения транспорта") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Педагогика и психолгия") (points 6)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Спорт и фитнес") (points 7)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Техника и технологии") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Экономика, управление и бизнес") (points 10)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Физико-математичиские науки") (points 8)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V1") (profession "Юриспруденция и право") (points 9)) ;; Деньги
   (score (question-id 7) (answer-code "Q7_V2") (profession "Архитектура и строительство") (points 7)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Военное дело, безопасность") (points 9)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Дипломатия и международные отношения") (points 10)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Иностранные языки и филология") (points 8)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Информационные технологии") (points 6)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Искусство и творчество") (points 9)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "История и культурология") (points 8)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Кулинарные направления") (points 8)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Медицина, химико-биологические науки") (points 7)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Мода, стиль") (points 10)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Отрасль строения транспорта") (points 7)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Педагогика и психолгия") (points 8)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Спорт и фитнес") (points 9)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Техника и технологии") (points 6)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Экономика, управление и бизнес") (points 8)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Физико-математичиские науки") (points 6)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V2") (profession "Юриспруденция и право") (points 9)) ;; Признание и похвала
   (score (question-id 7) (answer-code "Q7_V3") (profession "Архитектура и строительство") (points 9)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Военное дело, безопасность") (points 6)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Дипломатия и международные отношения") (points 8)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Иностранные языки и филология") (points 9)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Информационные технологии") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Искусство и творчество") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "История и культурология") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Кулинарные направления") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Медицина, химико-биологические науки") (points 8)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Мода, стиль") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Отрасль строения транспорта") (points 8)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Педагогика и психолгия") (points 8)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Спорт и фитнес") (points 9)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Техника и технологии") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Экономика, управление и бизнес") (points 8)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Физико-математичиские науки") (points 10)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V3") (profession "Юриспруденция и право") (points 7)) ;; Интересная задача
   (score (question-id 7) (answer-code "Q7_V4") (profession "Архитектура и строительство") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Военное дело, безопасность") (points 10)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Дипломатия и международные отношения") (points 7)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Иностранные языки и филология") (points 8)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Информационные технологии") (points 4)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Искусство и творчество") (points 6)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "История и культурология") (points 7)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Кулинарные направления") (points 6)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Медицина, химико-биологические науки") (points 10)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Мода, стиль") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Отрасль строения транспорта") (points 6)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Педагогика и психолгия") (points 10)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Спорт и фитнес") (points 9)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Техника и технологии") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Экономика, управление и бизнес") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Физико-математичиские науки") (points 5)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V4") (profession "Юриспруденция и право") (points 8)) ;; Помощь другим
   (score (question-id 7) (answer-code "Q7_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 7) (answer-code "Q7_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V1") (profession "Архитектура и строительство") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Военное дело, безопасность") (points 7)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Дипломатия и международные отношения") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Иностранные языки и филология") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Информационные технологии") (points 10)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Искусство и творчество") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "История и культурология") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Кулинарные направления") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Медицина, химико-биологические науки") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Мода, стиль") (points 10)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Отрасль строения транспорта") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Педагогика и психолгия") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Спорт и фитнес") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Техника и технологии") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Экономика, управление и бизнес") (points 10)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Физико-математичиские науки") (points 9)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V1") (profession "Юриспруденция и право") (points 8)) ;; Маленькая команда 3–5 человек
   (score (question-id 8) (answer-code "Q8_V2") (profession "Архитектура и строительство") (points 6)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Военное дело, безопасность") (points 10)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Дипломатия и международные отношения") (points 9)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Иностранные языки и филология") (points 8)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Информационные технологии") (points 5)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Искусство и творчество") (points 6)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "История и культурология") (points 7)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Кулинарные направления") (points 7)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Медицина, химико-биологические науки") (points 9)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Мода, стиль") (points 7)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Отрасль строения транспорта") (points 8)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Педагогика и психолгия") (points 9)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Спорт и фитнес") (points 10)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Техника и технологии") (points 7)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Экономика, управление и бизнес") (points 8)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Физико-математичиские науки") (points 5)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V2") (profession "Юриспруденция и право") (points 9)) ;; Большой коллектив
   (score (question-id 8) (answer-code "Q8_V3") (profession "Архитектура и строительство") (points 7)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Военное дело, безопасность") (points 4)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Дипломатия и международные отношения") (points 4)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Иностранные языки и филология") (points 6)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Информационные технологии") (points 10)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Искусство и творчество") (points 9)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "История и культурология") (points 8)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Кулинарные направления") (points 7)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Медицина, химико-биологические науки") (points 5)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Мода, стиль") (points 7)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Отрасль строения транспорта") (points 6)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Педагогика и психолгия") (points 5)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Спорт и фитнес") (points 5)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Техника и технологии") (points 8)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Экономика, управление и бизнес") (points 6)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Физико-математичиские науки") (points 10)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V3") (profession "Юриспруденция и право") (points 6)) ;; Работаю один
   (score (question-id 8) (answer-code "Q8_V4") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 8) (answer-code "Q8_V4") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V1") (profession "Архитектура и строительство") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Военное дело, безопасность") (points 10)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Дипломатия и международные отношения") (points 7)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Иностранные языки и филология") (points 7)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Информационные технологии") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Искусство и творчество") (points 6)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "История и культурология") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Кулинарные направления") (points 7)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Медицина, химико-биологические науки") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Мода, стиль") (points 6)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Отрасль строения транспорта") (points 9)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Педагогика и психолгия") (points 7)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Спорт и фитнес") (points 7)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Техника и технологии") (points 9)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Экономика, управление и бизнес") (points 8)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Физико-математичиские науки") (points 9)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V1") (profession "Юриспруденция и право") (points 9)) ;; Всё по плану
   (score (question-id 9) (answer-code "Q9_V2") (profession "Архитектура и строительство") (points 6)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Военное дело, безопасность") (points 7)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Дипломатия и международные отношения") (points 10)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Иностранные языки и филология") (points 10)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Информационные технологии") (points 4)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Искусство и творчество") (points 7)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "История и культурология") (points 8)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Кулинарные направления") (points 8)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Медицина, химико-биологические науки") (points 8)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Мода, стиль") (points 9)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Отрасль строения транспорта") (points 6)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Педагогика и психолгия") (points 10)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Спорт и фитнес") (points 9)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Техника и технологии") (points 5)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Экономика, управление и бизнес") (points 9)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Физико-математичиские науки") (points 4)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V2") (profession "Юриспруденция и право") (points 8)) ;; Много общения
   (score (question-id 9) (answer-code "Q9_V3") (profession "Архитектура и строительство") (points 9)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Военное дело, безопасность") (points 6)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Дипломатия и международные отношения") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Иностранные языки и филология") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Информационные технологии") (points 10)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Искусство и творчество") (points 10)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "История и культурология") (points 9)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Кулинарные направления") (points 10)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 10)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Медицина, химико-биологические науки") (points 7)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Мода, стиль") (points 10)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Отрасль строения транспорта") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Педагогика и психолгия") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Спорт и фитнес") (points 9)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Техника и технологии") (points 9)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Экономика, управление и бизнес") (points 9)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Физико-математичиские науки") (points 8)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V3") (profession "Юриспруденция и право") (points 7)) ;; Новые задачи каждый день
   (score (question-id 9) (answer-code "Q9_V4") (profession "Архитектура и строительство") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Военное дело, безопасность") (points 7)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Дипломатия и международные отношения") (points 5)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Иностранные языки и филология") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Информационные технологии") (points 7)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Искусство и творчество") (points 5)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "История и культурология") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Кулинарные направления") (points 5)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 4)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Медицина, химико-биологические науки") (points 7)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Мода, стиль") (points 5)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Отрасль строения транспорта") (points 7)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Педагогика и психолгия") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 7)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Спорт и фитнес") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Техника и технологии") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Экономика, управление и бизнес") (points 5)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Физико-математичиские науки") (points 8)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V4") (profession "Юриспруденция и право") (points 6)) ;; Спокойно и без стресса
   (score (question-id 9) (answer-code "Q9_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 9) (answer-code "Q9_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V1") (profession "Архитектура и строительство") (points 10)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Военное дело, безопасность") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Дипломатия и международные отношения") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Иностранные языки и филология") (points 8)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Информационные технологии") (points 10)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Искусство и творчество") (points 7)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "История и культурология") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Кулинарные направления") (points 8)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 8)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Медицина, химико-биологические науки") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Мода, стиль") (points 7)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Отрасль строения транспорта") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Педагогика и психолгия") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Спорт и фитнес") (points 8)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Техника и технологии") (points 10)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Экономика, управление и бизнес") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Физико-математичиские науки") (points 10)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V1") (profession "Юриспруденция и право") (points 9)) ;; Спокойно анализирую
   (score (question-id 10) (answer-code "Q10_V2") (profession "Архитектура и строительство") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Военное дело, безопасность") (points 2)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Дипломатия и международные отношения") (points 4)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Иностранные языки и филология") (points 5)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Информационные технологии") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Искусство и творчество") (points 8)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "История и культурология") (points 5)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Кулинарные направления") (points 6)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 6)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Медицина, химико-биологические науки") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Мода, стиль") (points 8)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Отрасль строения транспорта") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Педагогика и психолгия") (points 4)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Природа, сельское хозяйство, науки о земле") (points 4)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Спорт и фитнес") (points 5)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Техника и технологии") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Экономика, управление и бизнес") (points 4)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Физико-математичиские науки") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V2") (profession "Юриспруденция и право") (points 3)) ;; Обижаюсь
   (score (question-id 10) (answer-code "Q10_V3") (profession "Архитектура и строительство") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Военное дело, безопасность") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Дипломатия и международные отношения") (points 8)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Иностранные языки и филология") (points 8)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Информационные технологии") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Искусство и творчество") (points 7)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "История и культурология") (points 8)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Кулинарные направления") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Медицина, химико-биологические науки") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Мода, стиль") (points 8)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Отрасль строения транспорта") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Педагогика и психолгия") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Природа, сельское хозяйство, науки о земле") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Спорт и фитнес") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Техника и технологии") (points 10)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Экономика, управление и бизнес") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Физико-математичиские науки") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V3") (profession "Юриспруденция и право") (points 9)) ;; Стараюсь исправиться сразу
   (score (question-id 10) (answer-code "Q10_V4") (profession "Архитектура и строительство") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Военное дело, безопасность") (points 3)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Дипломатия и международные отношения") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Иностранные языки и филология") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Информационные технологии") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Искусство и творчество") (points 6)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "История и культурология") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Кулинарные направления") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Медицина, химико-биологические науки") (points 3)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Мода, стиль") (points 6)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Отрасль строения транспорта") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Педагогика и психолгия") (points 3)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Природа, сельское хозяйство, науки о земле") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Спорт и фитнес") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Техника и технологии") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Экономика, управление и бизнес") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Физико-математичиские науки") (points 5)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V4") (profession "Юриспруденция и право") (points 4)) ;; Игнорирую
   (score (question-id 10) (answer-code "Q10_V5") (profession "Архитектура и строительство") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Военное дело, безопасность") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Дипломатия и международные отношения") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Иностранные языки и филология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Информационные технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Искусство и творчество") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "История и культурология") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Кулинарные направления") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Медиаиндустрия, реклама, маркетинг, PR") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Медицина, химико-биологические науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Мода, стиль") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Отрасль строения транспорта") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Педагогика и психолгия") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Природа, сельское хозяйство, науки о земле") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Спорт и фитнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Техника и технологии") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Экономика, управление и бизнес") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Физико-математичиские науки") (points 5)) ;; Затрудняюсь ответить
   (score (question-id 10) (answer-code "Q10_V5") (profession "Юриспруденция и право") (points 5)) ;; Затрудняюсь ответить
)

(deffacts questions-and-options
   (question (id 1) (text "Какое направление предметов вам нравится больше всего?"))
   (question-option (id 1) (code "Q1_V1") (text "Гуманитарные (история, обществознание, география)"))
   (question-option (id 1) (code "Q1_V2") (text "Творческие (ИЗО/рисование, музыка, литература)"))
   (question-option (id 1) (code "Q1_V3") (text "Языковые (русский язык, иностранные языки, лингвистика)"))
   (question-option (id 1) (code "Q1_V4") (text "Естественно-научные (химия, биология, экология, астрономия)"))
   (question-option (id 1) (code "Q1_V5") (text "Технические (математика, физика, информатика, черчение)"))
   (question-option (id 1) (code "Q1_V6") (text "Спортивные (физкультура)"))
   (question-option (id 1) (code "Q1_V7") (text "Социально-психологические (психология, философия)"))
   (question-option (id 1) (code "Q1_V8") (text "Затрудняюсь ответить"))
   (question (id 2) (text "Где вы чувствуете себя наиболее комфортно?"))
   (question-option (id 2) (code "Q2_V1") (text "В тишине и одиночестве"))
   (question-option (id 2) (code "Q2_V2") (text "Среди людей и общения"))
   (question-option (id 2) (code "Q2_V3") (text "В движении и на природе"))
   (question-option (id 2) (code "Q2_V4") (text "За компьютером или с техникой в руках"))
   (question-option (id 2) (code "Q2_V5") (text "Затрудняюсь ответить"))
   (question (id 3) (text "Что для вас важнее в работе?"))
   (question-option (id 3) (code "Q3_V1") (text "Гибкий график"))
   (question-option (id 3) (code "Q3_V2") (text "Стабильность"))
   (question-option (id 3) (code "Q3_V3") (text "Творчество"))
   (question-option (id 3) (code "Q3_V4") (text "Высокая зарплата"))
   (question-option (id 3) (code "Q3_V5") (text "Помощь людям"))
   (question-option (id 3) (code "Q3_V6") (text "Затрудняюсь ответить"))
   (question (id 4) (text "Какой тип задач вам ближе?"))
   (question-option (id 4) (code "Q4_V1") (text "Логические"))
   (question-option (id 4) (code "Q4_V2") (text "Творческие"))
   (question-option (id 4) (code "Q4_V3") (text "Аналитические"))
   (question-option (id 4) (code "Q4_V4") (text "Затрудняюсь ответить"))
   (question (id 5) (text "Какое обучение вам подходит больше?"))
   (question-option (id 5) (code "Q5_V1") (text "Онлайн"))
   (question-option (id 5) (code "Q5_V2") (text "Очно"))
   (question-option (id 5) (code "Q5_V3") (text "Смешанный"))
   (question-option (id 5) (code "Q5_V4") (text "Самообучение"))
   (question-option (id 5) (code "Q5_V5") (text "Затрудняюсь ответить"))
   (question (id 6) (text "Как вы быстрее всего запоминаете информацию?"))
   (question-option (id 6) (code "Q6_V1") (text "Через текст и чтение"))
   (question-option (id 6) (code "Q6_V2") (text "Через картинки и схемы"))
   (question-option (id 6) (code "Q6_V3") (text "Через прослушивание"))
   (question-option (id 6) (code "Q6_V4") (text "Через практику и действия"))
   (question-option (id 6) (code "Q6_V5") (text "Затрудняюсь ответить"))
   (question (id 7) (text "Что вас больше мотивирует?"))
   (question-option (id 7) (code "Q7_V1") (text "Деньги"))
   (question-option (id 7) (code "Q7_V2") (text "Признание и похвала"))
   (question-option (id 7) (code "Q7_V3") (text "Интересная задача"))
   (question-option (id 7) (code "Q7_V4") (text "Помощь другим"))
   (question-option (id 7) (code "Q7_V5") (text "Затрудняюсь ответить"))
   (question (id 8) (text "Какой коллектив вам комфортнее?"))
   (question-option (id 8) (code "Q8_V1") (text "Маленькая команда 3–5 человек"))
   (question-option (id 8) (code "Q8_V2") (text "Большой коллектив"))
   (question-option (id 8) (code "Q8_V3") (text "Работаю один"))
   (question-option (id 8) (code "Q8_V4") (text "Затрудняюсь ответить"))
   (question (id 9) (text "Что для вас идеальный рабочий день?"))
   (question-option (id 9) (code "Q9_V1") (text "Всё по плану"))
   (question-option (id 9) (code "Q9_V2") (text "Много общения"))
   (question-option (id 9) (code "Q9_V3") (text "Новые задачи каждый день"))
   (question-option (id 9) (code "Q9_V4") (text "Спокойно и без стресса"))
   (question-option (id 9) (code "Q9_V5") (text "Затрудняюсь ответить"))
   (question (id 10) (text "Как вы реагируете на критику?"))
   (question-option (id 10) (code "Q10_V1") (text "Спокойно анализирую"))
   (question-option (id 10) (code "Q10_V2") (text "Обижаюсь"))
   (question-option (id 10) (code "Q10_V3") (text "Стараюсь исправиться сразу"))
   (question-option (id 10) (code "Q10_V4") (text "Игнорирую"))
   (question-option (id 10) (code "Q10_V5") (text "Затрудняюсь ответить"))
)


(defrule process-answer
   (declare (salience 50))
   ?a <- (answer (question-id ?qid) (code ?code))
   =>
   (retract ?a)
   (do-for-all-facts ((?s score))
      (and (= ?s:question-id ?qid) (eq ?s:answer-code ?code))
      (do-for-all-facts ((?p profession-score))
         (eq ?p:name ?s:profession)
         (modify ?p (points (+ ?p:points ?s:points)))
         (do-for-all-facts ((?opt question-option))
            (and (= ?opt:id ?qid) (eq ?opt:code ?code))
            (assert (explanation
               (question ?qid)
               (answer-code ?code)
               (answer-text ?opt:text)
               (profession ?s:profession)
               (points ?s:points)))
         )
      )
   )
)

(defrule finalize-results
   (declare (salience -100))
   =>
   (do-for-all-facts ((?p profession-score)) TRUE
      (assert (result 
         (profession ?p:name) 
         (points ?p:points)
      ))
   )
)
