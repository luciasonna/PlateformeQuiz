<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Résultat du Quiz</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h1>Résultats du Quiz</h1>

        <div class="emoji-bounce" id="js-emoji">${emoji}</div>

        <div class="result-circle">
            <span id="display-score">${scoreFinal}</span> / <span id="display-total">${total}</span>
        </div>

        <h3 style="color: #e73c7e;">
            Votre taux de Réussite est de: <span id="js-percentage">0</span>%
        </h3>

        <h2 id="js-appreciation" style="margin-top: 15px; color: #1e3c72;">
            ${appreciation}
        </h2>

        <input type="hidden" id="raw-score" value="${scoreFinal}">
        <input type="hidden" id="raw-total" value="${total}">

        <hr style="border: 0; border-top: 1px solid #e2e8f0; margin: 30px 0;">

        <div class="navigation">
            <a href="QuizServlet?action=jouer" class="btn">🚀 Rejouer</a>
            <a href="index.jsp" class="btn" style="background: #94a3b8;">🏠 Accueil</a>
        </div>
    </div>

    <script>
        window.onload = function() {
            // 1. Get the values from the hidden inputs
            const score = parseInt(document.getElementById('raw-score').value) || 0;
            const total = parseInt(document.getElementById('raw-total').value) || 0;

            // 2. Calculate percentage using JS (Floating point math is default here)
            let percentage = 0;
            if (total > 0) {
                percentage = Math.round((score / total) * 100);
            }

            // 3. Update the HTML display
            const percentElement = document.getElementById('js-percentage');
            percentElement.innerText = percentage;

            // 4. Bonus: Dynamic styling based on result
            if (percentage < 50) {
                percentElement.style.color = "red";
                document.getElementById('js-emoji').innerText = "📚";
                document.getElementById('js-appreciation').innerText = "Tu peux faire mieux !";
            } else {
                percentElement.style.color = "#e73c7e";
                document.getElementById('js-emoji').innerText = "🎉";
                document.getElementById('js-appreciation').innerText = "Excellent travail !";
            }
        };
    </script>
</body>
</html>