<html>
<head>
<title>Add Marks</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(to right,#4facfe,#00f2fe);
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

<script>
function validateForm(){
    let m=document.forms["f"]["marks"].value;
    if(m=="" || m<0 || m>100){
        alert("Marks must be 0-100");
        return false;
    }
}
</script>

</head>

<body>
<div class="container">
<h2>Add Marks</h2>

<form name="f" action="add" method="post" onsubmit="return validateForm()">
<input type="text" name="id" placeholder="ID">
<input type="text" name="name" placeholder="Name">
<input type="text" name="subject" placeholder="Subject">
<input type="text" name="marks" placeholder="Marks">
<input type="date" name="date">
<input type="submit" value="Add">
</form>

</div>
</body>
</html>