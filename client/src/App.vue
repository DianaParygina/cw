<template>
  <div class="container">
    <h1 class="main-title">Система для абитуриентов</h1>

    <div class="progress">
      <div class="progress-bar" :style="{ width: `${progressPercent}%` }"></div>
    </div>

    <div v-if="!results" class="layout">

      <!-- ЛЕВЫЙ КОНТЕЙНЕР -->
      <div class="left-panel">
        <div class="question-card">
          <h2>{{ currentQ.id }}. {{ currentQ.text }}</h2>

          <div class="options">
            <label
              v-for="opt in currentQ.options"
              :key="opt.code"
              class="option"
              :class="{ selected: answers[currentQ.id] === opt.code }"
            >
              <input
                type="radio"
                :value="opt.code"
                v-model="answers[currentQ.id]"
                @change="onAnswerChange"
              >
              <span>{{ opt.text }}</span>
            </label>
          </div>

          <div class="navigation">
            <button @click="prev" :disabled="currentQuestion === 0" class="btn secondary">
              Назад
            </button>
            <button @click="next" :disabled="!isCurrentAnswered" class="btn primary">
              {{ isLast ? 'Завершить' : 'Далее' }}
            </button>
          </div>
        </div>
      </div>

      <!-- ПРАВЫЙ КОНТЕЙНЕР -->
      <div class="right-panel">
        <transition-group name="fade" tag="div" class="points-cards">
          <div
            v-for="group in dynamicExplanations"
            :key="group.profession"
            class="points-card"
          >
            <div class="card-header">
              <h3>{{ group.profession }}</h3>
              <!-- <div class="total">Итого: {{ group.total }} баллов</div> -->
            </div>
            <div class="card-body">
              <div
                v-for="item in group.items"
                :key="item.question + '-' + item.answer"
                class="row"
              >
                <span class="label">
                  Вопрос {{ item.question }}: {{ getAnswerText(item.question, item.answer) }}
                </span>
                <span class="points" :class="{ positive: item.points > 0, zero: item.points === 0 }">
                  {{ item.points > 0 ? '+' : '' }}{{ item.points }}
                </span>
              </div>
            </div>
          </div>
        </transition-group>

        <!-- если ответа ещё нет -->
        <div v-if="!isCurrentAnswered && dynamicExplanations.length === 0" class="placeholder">
          Выберите ответ, чтобы увидеть, как он повлияет на направления →
        </div>
      </div>
    </div>

    <!-- === РЕЗУЛЬТАТЫ === -->
      <div class="scores">
        <div v-for="res in results" :key="res.name" class="score-item">
          <div class="label">{{ res.name }}</div>
          <div class="bar">
            <div class="fill" :style="{ width: res.percent + '%' }"></div>
          </div>
          <div class="value">{{ res.points }} баллов</div>
        </div>
      </div>

      <div class="result-buttons">
        <button @click="showChain = !showChain" class="btn secondary large">
          {{ showChain ? 'Скрыть подробный расчёт' : 'Показать подробный расчёт' }}
        </button>
        <button @click="reset" class="btn primary large">Пройти заново</button>
      </div>

      <transition name="fade">
        <div v-if="showChain" class="final-explanation">
          <h3>Как считались баллы по каждому направлению</h3>
          <div v-for="[profession, items] in groupedExplanations" :key="profession" class="prof-block">
            <h4 class="prof-title">
              {{ profession }}
              <span class="total-points">
                Итого: {{ items.reduce((s, e) => s + e.points, 0) }} баллов
              </span>
            </h4>
            <div class="prof-contributions">
              <div v-for="item in items" :key="item.question" class="contrib">
                <span class="qref">Вопрос {{ item.question }}: {{ item.answerText }}</span>
                <span class="pts" :class="{ positive: item.points > 0 }">
                  {{ item.points > 0 ? '+' : '' }}{{ item.points }}
                </span>
              </div>
            </div>
          </div>
        </div>
      </transition>
    </div>
</template>

<script setup>
import { ref, computed } from 'vue'
import questionsData from './data/questions.json'

const API_PROCESS_URL = 'http://127.0.0.1:5000/api/process'
const API_CALCULATE_URL = 'http://127.0.0.1:5000/api/calculate'

const currentQuestion = ref(0)
const answers = ref({})
const results = ref(null)
const allExplanations = ref([])          
const dynamicExplanations = ref([])       
const processedQuestions = ref(new Set())
const showChain = ref(false)

const currentQ = computed(() => questionsData[currentQuestion.value])
const isLast = computed(() => currentQuestion.value === questionsData.length - 1)
const isCurrentAnswered = computed(() => !!answers.value[currentQ.value.id])
const progressPercent = computed(() => (Object.keys(answers.value).length / questionsData.length) * 100)


const groupedExplanations = computed(() => {
  const map = new Map()
  allExplanations.value.forEach(exp => {
    const key = exp.profession
    if (!map.has(key)) map.set(key, [])
    map.get(key).push({
      question: exp.question,
      answerText: getAnswerText(exp.question, exp.answer),
      points: exp.points
    })
  })
  return [...map.entries()].sort((a, b) => {
    const sumA = a[1].reduce((s, e) => s + e.points, 0)
    const sumB = b[1].reduce((s, e) => s + e.points, 0)
    return sumB - sumA
  })
})

const getAnswerText = (qid, code) => {
  const q = questionsData.find(q => q.id === qid)
  return q?.options.find(o => o.code === code)?.text || code
}

const groupExplanations = (exps) => {
  const map = new Map()
  exps.forEach(exp => {
    const key = exp.profession
    if (!map.has(key)) {
      map.set(key, { profession: key, items: [], total: 0 })
    }
    const group = map.get(key)
    group.items.push({
      question: exp.question,
      answer: exp.answer,
      points: exp.points
    })
    group.total += exp.points
  })
  return [...map.values()].sort((a, b) => b.total - a.total)
}

const onAnswerChange = async () => {
  const qid = currentQ.value.id
  const answer = answers.value[qid]

  if (!answer) {
    dynamicExplanations.value = []
    return
  }

  const previous = Object.keys(answers.value)
    .filter(id => Number(id) < qid)
    .map(id => answers.value[id])

  try {
    const res = await fetch(API_PROCESS_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ question_id: qid, answer_code: answer, previous_answers: previous })
    })
    const data = await res.json()
    if (res.ok) {
      const newExps = data.explanations.map(e => ({ ...e, question: qid, answer }))
      dynamicExplanations.value = groupExplanations(newExps)
    }
  } catch (err) {
    console.error('Ошибка при получении объяснений:', err)
  }
}

const next = () => {
  if (!isCurrentAnswered.value) return

  const qid = currentQ.value.id

  if (!processedQuestions.value.has(qid)) {
    dynamicExplanations.value.forEach(group => {
      group.items.forEach(item => {
        allExplanations.value.push({
          profession: group.profession,
          question: item.question,
          answer: item.answer,
          points: item.points
        })
      })
    })
    processedQuestions.value.add(qid)
  }

  if (isLast.value) {
    getResultsFromClips()
  } else {
    currentQuestion.value++
    dynamicExplanations.value = [] 
  }
}

const prev = () => {
  if (currentQuestion.value > 0) {
    currentQuestion.value--
    dynamicExplanations.value = []
  }
}

const getResultsFromClips = async () => {
  const answersList = Object.values(answers.value)
  try {
    const res = await fetch(API_CALCULATE_URL, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ answers: answersList })
    })
    const data = await res.json()
    if (res.ok) {
  const raw = data.result
  const total = Object.values(raw).reduce((a, b) => a + b, 0)
  
  results.value = Object.entries(raw)
    .map(([name, points]) => ({
      name,
      points: Number(points),
      percent: total > 0 ? Math.round((points / total) * 1500) : 0
    }))
    .sort((a, b) => b.points - a.points)
}
  } catch {
    results.value = [{ name: 'Ошибка сервера', percent: 0 }]
  }
}

const reset = () => {
  currentQuestion.value = 0
  answers.value = {}
  results.value = null
  allExplanations.value = []
  dynamicExplanations.value = []
  showChain.value = false
  processedQuestions.value.clear()
}
</script>

<style scoped>
.layout { display: flex; gap: 32px; align-items: flex-start; }
.left-panel { flex: 1; min-width: 550px;}
.right-panel { flex: 1; min-width: 380px; }

.question-card, .points-card {
  background: white;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0,0,0,0.08);
  padding: 40px;
}

.question-card h2 { font-size: 1.7rem; margin-bottom: 36px; color: #1f2937; }

.container { max-width: 1000px; margin: 40px auto; padding: 0 20px; font-family: 'Inter', sans-serif; }
.main-title { text-align: center; color: #4f46e5; font-size: 2rem; margin-bottom: 30px; }

.progress { height: 8px; background: #e5e7eb; border-radius: 4px; overflow: hidden; margin-bottom: 40px; }
.progress-bar { height: 100%; background: linear-gradient(90deg, #4f46e5, #8b5cf6); transition: width 0.5s ease; }

.question-section {
  display: grid;
  grid-template-columns: 1fr 420px;
  gap: 40px;
  align-items: start;
  background: white;
  padding: 40px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0,0,0,0.08);
  position: relative;
}

.question-block h2 { font-size: 1.6rem; margin-bottom: 32px; color: #1f2937; }

.options { display: flex; flex-direction: column; gap: 16px; }
.option {
  padding: 20px 24px; border: 2px solid #e5e7eb; border-radius: 16px;
  background: #fafafa; cursor: pointer; transition: all 0.3s; display: flex; align-items: center;
  font-size: 1.05rem;
}
.option:hover { border-color: #4f46e5; background: #f8f7ff; }
.option.selected { border-color: #4f46e5; background: #eef2ff; font-weight: 600; }
.option input { margin-right: 16px; transform: scale(1.5); accent-color: #4f46e5; }

.points-table {
  background: #f8f9ff; border-radius: 16px; overflow: hidden; box-shadow: 0 4px 20px rgba(79,70,229,0.1);
}
.table-header {
  background: #4f46e5; color: white; padding: 16px 20px; display: flex; justify-content: space-between; align-items: center;
}
.table-header h3 { margin: 0; font-size: 1.25rem; }
.total { font-weight: 700; font-size: 1.1rem; }

.table-body {
  padding: 16px 20px; background: white;
}
.table-row {
  display: flex; justify-content: space-between; padding: 12px 0; font-size: 0.95rem;
  border-bottom: 1px solid #f0f0f0;
}
.table-row:last-child { border-bottom: none; }
.question-label { color: #444; flex: 1; }
.points { font-weight: 700; margin-left: 16px; }
.positive { color: #059669; }

.navigation-bottom {
  grid-column: 1 / -1;
  margin-top: 40px;
  display: flex;
  justify-content: space-between;
}

.result { background: white; padding: 40px; border-radius: 20px; box-shadow: 0 10px 40px rgba(0,0,0,0.08); }
.result-buttons {
  display: flex;
  flex-direction: column;
  gap: 16px;
  margin: 40px 0;
  align-items: center;
}

.btn { padding: 14px 32px; border-radius: 14px; font-weight: 600; cursor: pointer; transition: 0.3s; }
.btn.primary { background: #4f46e5; color: white; }
.btn.secondary { background: white; color: #4f46e5; border: 2px solid #4f46e5; }
.btn.large { padding: 16px 40px; font-size: 1.1rem; width: 360px; }

.scores { margin: 40px 0; }
.score-item { display: flex; align-items: center; gap: 20px; margin-bottom: 20px; font-size: 1.15rem; }
.label { width: 240px; font-weight: 600; }
.bar { flex: 1; height: 26px; background: #e5e7eb; border-radius: 13px; overflow: hidden; }
.fill { height: 100%; background: linear-gradient(90deg, #4f46e5, #8b5cf6); }

.final-explanation { margin-top: 40px; padding: 32px; background: #f8f9fa; border-radius: 16px; }
.prof-block { margin-bottom: 32px; }
.prof-title {
  font-size: 1.4rem; color: #1f2937; margin: 0 0 16px; padding-bottom: 8px;
  border-bottom: 3px solid #4f46e5; display: flex; justify-content: space-between; align-items: center;
}
.total-points { color: #4f46e5; font-weight: 700; }
.prof-contributions {
  background: white; padding: 20px; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,0.05);
}
.contrib {
  display: flex; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #f0f0f0;
}
.contrib:last-child { border: none; }

.fade-enter-active, .fade-leave-active { transition: opacity 0.4s ease; }
.fade-enter-from, .fade-leave-to { opacity: 0; }

.navigation {
  display: flex;
  justify-content: space-between;
  margin-top: 48px;
}

.points-cards { display: flex; flex-direction: column; gap: 20px; }
.points-card { padding: 0; overflow: hidden; }
.card-header {
  background: #4f46e5;
  color: white;
  padding: 18px 24px;
  display: flex;
  justify-content: space-between;
  align-items: center;
}
.card-header h3 { margin: 0; font-size: 1.25rem; font-weight: 600; }
.total { font-weight: 700; }

.card-body { padding: 20px 24px 8px; }
.row { display: flex; justify-content: space-between; padding: 10px 0; border-bottom: 1px solid #f3f4f6; font-size: 0.95rem; }
.row:last-child { border-bottom: none; }
.label { color: #4b5563; flex: 1; }
.points.positive { color: #059669; }
.points.zero { color: #9ca3af; }

.placeholder {
  background: white;
  padding: 60px 20px;
  border-radius: 20px;
  text-align: center;
  color: #6b7280;
  font-size: 1.1rem;
  box-shadow: 0 10px 40px rgba(0,0,0,0.08);
}

.fade-enter-active, .fade-leave-active { transition: opacity 0.3s ease; }
.fade-enter-from, .fade-leave-to { opacity: 0; }
</style>