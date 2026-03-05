
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%request.setCharacterEncoding("utf-8");
    String contextPath = request.getContextPath();
    
    String id = (String)session.getAttribute("id");
    String pass = (String)session.getAttribute("pass");
    String role = (String)session.getAttribute("role");
    String name = (String)session.getAttribute("name");
    
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<form action="<%=contextPath%>/member/login.do" method="post">
		<div class="">
			<label for="username" class="" style="width: 80px;">아이디</label>
			<input type="text" class="" name="id"
				placeholder="아이디 입력">
		</div>
		<div class="">
			<label for="password" class="" style="width: 80px;">비밀번호</label>
			<input type="password" class="" name="pass"
				placeholder="비밀번호 입력">
		</div>
		<button type="submit" class="">로그인</button>
	</form>
</body>
</html>