from flask import Flask, request, jsonify
from flask_cors import CORS
import clips
import logging

app = Flask(__name__)
CORS(app, resources={r"/api/*": {"origins": "*"}})

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

CLIPS_FILE = "main.clp"

env = clips.Environment()
try:
    env.load(CLIPS_FILE)
    env.reset()
    logger.info("main.clp успешно загружен и сброшен")
except Exception as e:
    logger.error("Ошибка загрузки main.clp: %s", e)
    raise


def run_clips_with_answers(answers_list):
    env.reset()

    for i, code in enumerate(answers_list, 1):
        env.assert_string(f'(answer (question-id {i}) (code "{code}"))')

    env.run()  
    return env


@app.route('/api/process', methods=['POST'])
def process_answer():
    data = request.json
    question_id = data.get("question_id")
    answer_code = data.get("answer_code")
    previous_answers = data.get("previous_answers", [])

    if not question_id or not answer_code:
        return jsonify({"error": "question_id и answer_code обязательны"}), 400

    try:
        all_answers = previous_answers + [answer_code]
        run_clips_with_answers(all_answers)

        explanations = []
        for fact in env.facts():
            if (fact.template.name == "explanation" and
                fact["question"] == question_id and
                fact["answer-code"] == answer_code):
                explanations.append({
                    "profession": fact["profession"],
                    "points": int(fact["points"])
                })

        return jsonify({"explanations": explanations})

    except Exception as e:
        logger.error("CLIPS error in /process: %s", e)
        import traceback
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500


# ====================== ФИНАЛЬНЫЙ РАСЧЁТ ======================
@app.route('/api/calculate', methods=['POST'])
def calculate():
    data = request.json
    answers = data.get("answers", [])

    if not answers:
        return jsonify({"error": "answers обязательны"}), 400

    try:
        run_clips_with_answers(answers)

        scores = {}
        for fact in env.facts():
            if fact.template.name == "result":
                prof = fact["profession"]
                points = int(fact["points"])
                scores[prof] = points

        sorted_scores = dict(sorted(scores.items(), key=lambda x: x[1], reverse=True))

        return jsonify({
            "result": sorted_scores
        })

    except Exception as e:
        logger.error("CLIPS error in /calculate: %s", e)
        import traceback
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500


if __name__ == '__main__':
    print("\nСервер запущен: http://127.0.0.1:5000")
    app.run(host='127.0.0.1', port=5000, debug=True)