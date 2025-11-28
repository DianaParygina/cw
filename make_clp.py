import pandas as pd
import os
import json

config_file = "config.txt"
excel_file = "study_scores.xlsx"
output_file = "main.clp"
questions_output = "client/src/data/questions.json"
scores_output = "client/src/data/scores.json"

# -------------------- Читаем config --------------------
def read_config():
    with open(config_file, "r", encoding="utf-8-sig") as f:
        raw = f.read()

    config = {}
    for line in raw.splitlines():
        line = line.strip()
        if line and "=" in line:
            k, v = line.split("=", 1)
            config[k.strip()] = v.strip().strip('"')

    # Парсим вопросы
    questions_raw = config["questions"].strip("[]")
    questions = [q.strip() for q in questions_raw.split("],[")]

    # Парсим option_texts
    option_texts_str = config["option_texts"]
    blocks = option_texts_str.strip("[]").split("],[")
    option_texts_per_question = []
    for block in blocks:
        block = block.strip()
        if block.startswith("["): block = block[1:]
        if block.endswith("]"): block = block[:-1]
        options = [opt.strip() for opt in block.split(";") if opt.strip()]
        option_texts_per_question.append(options)

    return {
        "num_questions": int(config["num_questions"]),
        "answers_per_question": list(map(int, config["answers_per_question"].split())),
        "questions": questions,
        "option_texts": option_texts_per_question
    }

config = read_config()

# -------------------- Читаем Excel --------------------
df = pd.read_excel(excel_file, engine='openpyxl')
study = df.iloc[:, 0].dropna().astype(str).str.strip().tolist()

# -------------------- Генерируем questions.json --------------------
questions_data = []
for qid in range(1, config["num_questions"] + 1):
    question_text = config["questions"][qid - 1]
    options = []
    n_answers = config["answers_per_question"][qid - 1]
    for aid in range(1, n_answers + 1):
        code = f"Q{qid}_V{aid}"
        text = config["option_texts"][qid - 1][aid - 1]
        options.append({"code": code, "text": text})
    
    questions_data.append({
        "id": qid,
        "text": question_text,
        "options": options
    })

with open(questions_output, "w", encoding="utf-8") as f:
    json.dump(questions_data, f, ensure_ascii=False, indent=2)

print(f"questions.json обновлён! ({len(questions_data)} вопросов)")

# -------------------- Генерируем scores.json --------------------
scores_data = {}

for qid in range(1, config["num_questions"] + 1):
    n_answers = config["answers_per_question"][qid - 1]
    for aid in range(1, n_answers + 1):
        code = f"Q{qid}_V{aid}"
        col_name = code
        if col_name not in df.columns:
            print(f"ВНИМАНИЕ: столбец {col_name} отсутствует в Excel!")
            continue
        
        scores_data[code] = {}
        for _, row in df.iterrows():
            prof = str(row.iloc[0]).strip()
            try:
                points = int(float(row[col_name]))
            except:
                points = 0
            scores_data[code][prof] = points

with open(scores_output, "w", encoding="utf-8") as f:
    json.dump(scores_data, f, ensure_ascii=False, indent=2)

# -------------------- Генерируем main.clp --------------------
with open(output_file, "w", encoding="utf-8") as f:
    f.write('''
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
''')

    # Инициализация профессий
    f.write("\n(deffacts init-professions\n")
    for s in study:
        f.write(f'   (profession-score (name "{s}"))\n')
    f.write(")\n\n")

    # Баллы из Excel
    f.write("(deffacts score-facts\n")
    for qid in range(1, config["num_questions"] + 1):
        n_ans = config["answers_per_question"][qid-1]
        for aid in range(1, n_ans + 1):
            code = f"Q{qid}_V{aid}"
            if code not in df.columns:
                print(f"ВНИМАНИЕ: нет столбца {code}")
                continue
            text = config["option_texts"][qid-1][aid-1]
            for _, row in df.iterrows():
                prof = str(row.iloc[0]).strip()
                try:
                    points = int(float(row[code]))
                except:
                    points = 0
                f.write(f'   (score (question-id {qid}) (answer-code "{code}") (profession "{prof}") (points {points})) ;; {text}\n')
    f.write(")\n\n")

    # Вопросы и варианты ответов
    f.write("(deffacts questions-and-options\n")
    for qid in range(1, config["num_questions"] + 1):
        qtext = config["questions"][qid-1]
        f.write(f'   (question (id {qid}) (text "{qtext}"))\n')
        n_ans = config["answers_per_question"][qid-1]
        for aid in range(1, n_ans + 1):
            code = f"Q{qid}_V{aid}"
            text = config["option_texts"][qid-1][aid-1]
            f.write(f'   (question-option (id {qid}) (code "{code}") (text "{text}"))\n')
    f.write(")\n\n")

    # Правило обработки ответа
    f.write('''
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
''')

print("main.clp успешно сгенерирован!")
print(f"scores.json обновлён! ({len(scores_data)} вариантов ответов)")
print("Готово! Теперь фронтенд видит актуальные вопросы и баллы.")