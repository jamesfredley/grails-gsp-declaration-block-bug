<!doctype html>
<html>
<head>
    <title>GSP Scriptlet (Working)</title>
    <meta name="layout" content="main"/>
</head>
<body>
<div class="container">
    <h1>GSP Scriptlet — Working Alternative</h1>
    <p>This page uses a standard scriptlet block (<code>&lt;% ... %&gt;</code>) instead of a declaration block.</p>

    <% int counter = 0; %>

    <p>Counter value: <%= counter %></p>
    <p class="text-success">This page renders correctly.</p>
</div>
</body>
</html>
