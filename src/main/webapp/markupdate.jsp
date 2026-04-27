<html>
<head>
<title>Update</title>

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
.update-btn {
    background:#f39c12;
    color:white;
    border:none;
}
</style>

</head>

<body>
<div class="container">
<h2>Update Marks</h2>

<form action="update" method="post">
<input type="text" name="id" placeholder="ID">
<input type="text" name="name" placeholder="Name">
<input type="text" name="subject" placeholder="Subject">
<input type="text" name="marks" placeholder="Marks">
<input type="date" name="date">
<input type="submit" value="Update" class="update-btn">
</form>

</div>
</body>
</html>