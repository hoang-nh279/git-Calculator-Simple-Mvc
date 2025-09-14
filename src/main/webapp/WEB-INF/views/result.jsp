<%--
  Created by IntelliJ IDEA.
  User: Admin
  Date: 9/14/2025
  Time: 9:51 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Result</title>
</head>
<body>
<h2>Result of ${operation}:</h2>
<c:if test="${not empty message}">
    <p style="color:red">${message}</p>
</c:if>
<c:if test="${empty message}">
    <p>${num1} ${operation} ${num2} = <strong>${result}</strong></p>
</c:if>
<a href="/">Back</a>
</body>
</html>

