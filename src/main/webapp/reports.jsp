<html>
<head>
<title>Reports</title>

<style>
body {
    font-family:'Segoe UI';
    background:linear-gradient(to right,#4facfe,#00f2fe);
}
.container {
    width:60%;
    margin:50px auto;
    background:white;
    padding:25px;
    border-radius:12px;
    text-align:center;
}
input { padding:10px; margin:8px; }
</style>

</head>

<body>
<div class="container">

<h3>Select Report</h3>

<form action="reportCriteria" method="post">

<input type="radio" name="type" value="above"> Marks Above Value
<input type="text" name="marks"><br><br>

<input type="radio" name="type" value="subject"> By Subject
<input type="text" name="subject"><br><br>

<input type="radio" name="type" value="top"> Top N Students
<input type="text" name="limit"><br><br>

<input type="submit" value="Generate Report">

</form>

</div>
</body>
</html>