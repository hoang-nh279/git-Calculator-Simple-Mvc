<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Calculator</title>
</head>
<body>
<h1>Calculator</h1>
<form action="calculate" method="post">
    <input type="text" name="num1" placeholder="Enter number 1" required>
    <input type="text" name="num2" placeholder="Enter number 2" required>
    <br><br>
    <button type="submit" name="operator" value="add">Addition(+)</button>
    <button type="submit" name="operator" value="sub">Subtraction(-)</button>
    <button type="submit" name="operator" value="mul">Multiplication(x)</button>
    <button type="submit" name="operator" value="div">Division(/)</button>
</form>
</body>
</html>
