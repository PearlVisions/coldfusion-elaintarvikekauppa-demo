<!---tähän rakennetaan sivuston perusta ja pohja, jonka mukaan muut sivut toimivat.--->
<cfprocessingdirective pageencoding="UTF-8">
<!DOCTYPE html>
<html lang="fi">
<head>
    <meta charset="UTF-8">
    <title>Tervetuloa ColdFusion-opetus-sivulle</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background-color: #f5f5f5#;
        }

        .page-wrapper {
            background: rgba(255,255,255,0.95);
            min-height: 100vh;
        }

        header {
            position: relative;
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid #ccc;

            background-image: url('images/taustakuva.png');
            background-size: cover;
            background-position: center;
            color: white;
            height: 300px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        header h1 {
            margin: 0;
        }

        .layout {
            display: flex;
        }

        nav {
            width: 250px;
            padding: 15px;
            border-right: 1px solid #ccc;
        }

        nav a {
            display: block;
            text-decoration: none;
            color: #0066cc;
            margin-bottom: 8px;
        }

        nav a:hover {
            text-decoration: underline;
        }

        main {
            flex: 1;
            padding: 20px;
        }
    </style>
</head>
<body>
<div class="page-wrapper">
    <header>
        <h1>ColdFusion-opas – oma harjoitussivuni</h1>
        <p>Näytän tällä sivulla, että opin uutta ja tykkään opetella tekniikoita.</p>
    </header>

    <div class="layout">
        <nav>
            <strong>Valikko</strong>
            <a href="index.cfm">Etusivu</a>
            <a href="oppiminen.cfm">Mitä olen oppinut</a>
            <a href="elainruoka.cfm">Eläinten ruoka -demo</a>
        </nav>

        <main>
            <!--- Tänne muut-sivut tuovat sisältönsä --->
            <cfoutput>#content#</cfoutput>
        </main>
    </div>
</div>
</body>
</html>
