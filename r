<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quiz Naruto</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, orange, black);
    color: white;
    text-align: center;
    padding: 20px;
}

.quiz-container {
    background: rgba(0,0,0,0.8);
    padding: 20px;
    border-radius: 15px;
    max-width: 600px;
    margin: auto;
    box-shadow: 0 0 15px orange;
}

h1 {
    color: orange;
}

.question {
    font-size: 20px;
    margin-bottom: 15px;
}

.answers button {
    display: block;
    width: 100%;
    margin: 8px 0;
    padding: 10px;
    border: none;
    border-radius: 8px;
    background-color: orange;
    color: black;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.answers button:hover {
    background-color: darkorange;
}

#next-btn {
    margin-top: 15px;
    padding: 10px 20px;
    background: white;
    color: black;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    display: none;
}

.result {
    font-size: 22px;
    margin-top: 15px;
}
</style>
</head>
<body>

<div class="quiz-container">
    <h1>Quiz Naruto 🍥</h1>
    <div id="quiz">
        <div class="question" id="question"></div>
        <div class="answers" id="answers"></div>
        <button id="next-btn">Próxima</button>
        <div class="result" id="result"></div>
    </div>
</div>

<script>
const questions = [
    {
        question: "Qual é o nome completo do protagonista?",
        answers: ["Naruto Uzumaki", "Sasuke Uchiha", "Kakashi Hatake", "Minato Namikaze"],
        correct: 0
    },
    {
        question: "Qual é o nome do time formado por Naruto, Sasuke e Sakura?",
        answers: ["Time 8", "Time 10", "Time 7", "Time Kakashi"],
        correct: 2
    },
    {
        question: "Qual besta com cauda está selada dentro de Naruto?",
        answers: ["Shukaku", "Kurama", "Gyuki", "Matatabi"],
        correct: 1
    },
    {
        question: "Qual é o sonho de Naruto?",
        answers: ["Ser Hokage", "Ser Anbu", "Ser Mizukage", "Ser Sensei"],
        correct: 0
    },
    {
        question: "Quem é o irmão de Sasuke?",
        answers: ["Madara", "Obito", "Itachi", "Shisui"],
        correct: 2
    }
];

let currentQuestion = 0;
let score = 0;

const questionElement = document.getElementById("question");
const answersElement = document.getElementById("answers");
const nextButton = document.getElementById("next-btn");
const resultElement = document.getElementById("result");

function showQuestion() {
    nextButton.style.display = "none";
    const q = questions[currentQuestion];
    questionElement.textContent = q.question;
    answersElement.innerHTML = "";

    q.answers.forEach((answer, index) => {
        const button = document.createElement("button");
        button.textContent = answer;
        button.onclick = () => selectAnswer(index);
        answersElement.appendChild(button);
    });
}

function selectAnswer(index) {
    const correct = questions[currentQuestion].correct;
    if (index === correct) {
        score++;
        alert("Resposta correta! 🎉");
    } else {
        alert("Resposta errada! 😢");
    }
    nextButton.style.display = "block";
}

nextButton.onclick = () => {
    currentQuestion++;
    if (currentQuestion < questions.length) {
        showQuestion();
    } else {
        showResult();
    }
};

function showResult() {
    questionElement.style.display = "none";
    answersElement.style.display = "none";
    nextButton.style.display = "none";
    resultElement.textContent = `Você acertou ${score} de ${questions.length} perguntas!`;
}

showQuestion();
</script>

</body>
</html>
