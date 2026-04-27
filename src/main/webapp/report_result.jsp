<%@ page import="java.util.*, com.model.StudentMark" %>

<html>
<head>
<title>Report Result</title>

<style>
body {
    font-family:'Segoe UI';
    background:linear-gradient(to right,#4facfe,#00f2fe);
}
.container {
    width:80%;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:12px;
    box-shadow:0 6px 20px rgba(0,0,0,0.2);
}
table {
    width:100%;
    border-collapse:collapse;
}
th {
    background:#5b86e5;
    color:white;
    padding:10px;
}
td {
    border:1px solid #ddd;
    padding:10px;
    text-align:center;
}
h2 {
    text-align:center;
    color:#2c3e50;
}
.no-data {
    text-align:center;
    color:red;
    font-weight:bold;
}
</style>

</head>

<body>

<div class="container">

<h2>Report Result</h2>

<%
List<StudentMark> list = (List<StudentMark>) request.getAttribute("reportList");

if (list != null && !list.isEmpty()) {
%>

<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Subject</th>
<th>Marks</th>
<th>Date</th>
</tr>

<%
for (StudentMark s : list) {
%>

<tr>
<td><%= s.getStudentID() %></td>
<td><%= s.getStudentName() %></td>
<td><%= s.getSubject() %></td>
<td><%= s.getMarks() %></td>
<td><%= s.getExamDate() %></td>
</tr>

<%
}
%>

</table>

<%
} else {
%>

<p class="no-data">No records found</p>

<%
}
%>

</div>

</body>
</html>