<html>
<head>
<title>Delete</title>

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
    text-align:center;
    border-radius:12px;
}
input {
    width:80%;
    padding:10px;
    margin:8px;
}
.delete-btn {
    background:#e74c3c;
    color:white;
    border:none;
}
</style>

</head>

<body>
<div class="container">
<h2>Delete Record</h2>

<form action="delete" method="post">
<input type="text" name="id" placeholder="Enter ID">
<input type="submit" value="Delete" class="delete-btn">
</form>

</div>
</body>
</html>