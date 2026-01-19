<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Plateforme Quiz - Accueil</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    
    <div class="container">
        <h1>Bienvenue sur QuizMaster</h1>
        <p class="promo-text">${messagePromo}Joue avec moi et tente de gagner un super lot🎁</p>
        <div class="card">
            <a href="ajouterQuestion.jsp" class="btn">Créer une Question</a>
            <a href="QuizServlet?action=liste" class="btn">Voir les Questions</a>
            <a href="QuizServlet?action=jouer" class="btn">Passer le Quiz</a>
        </div>
    </div>
</body>
</html>