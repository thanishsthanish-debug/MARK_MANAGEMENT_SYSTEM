<html>
<head>
<title>Report Input</title>

<style>
body {
    font-family:'Segoe UI';
    background:linear-gradient(to right,#4facfe,#00f2fe);
}
.container {
    width:50%;
    margin:60px auto;
    background:white;
    padding:30px;
    border-radius:12px;
    text-align:center;
    box-shadow:0 6px 20px rgba(0,0,0,0.2);
}
input {
    width:80%;
    padding:10px;
    margin:8px;
}
input[type=submit]{
    background:linear-gradient(to right,#36d1dc,#5b86e5);
    color:white;
    border:none;
}
</style>

</head>

<body>

<div class="container">

<h2>Enter Report Details</h2>

<form action="reportCriteria" method="post">

<!-- important -->
<input type="hidden" name="type" value="<%= request.getParameter("type") %>">

<label>Marks Above:</label><br>
<input type="text" name="marks" placeholder="Enter marks"><br>

<label>Subject:</label><br>
<input type="text" name="subject" placeholder="Enter subject"><br>

<label>Top N Students:</label><br>
<input type="text" name="limit" placeholder="Enter number"><br>

<input type="submit" value="Generate Report">

</form>

</div>

</body>
</html>