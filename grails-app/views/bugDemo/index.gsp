<!doctype html>
<html>
<head>
    <title>GSP Declaration Block Bug</title>
    <meta name="layout" content="main"/>
</head>
<body>
<div class="container">
    <h1>GSP Declaration Block Bug Demo</h1>
    <p>This page uses a JSP-style declaration block (<code>&lt;%! ... %&gt;</code>).</p>
    <p>It should cause a 500 error because declaration blocks are not supported in GSP.</p>

    <%! int counter = 0; %>

    <p>Counter value: <%= counter %></p>
</div>
</body>
</html>
