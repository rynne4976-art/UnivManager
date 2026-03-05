<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<%
	request.setCharacterEncoding("utf-8");
	String contextPath = request.getContextPath();

	String selectedMenu = request.getParameter("selectedMenu");
	if (selectedMenu == null) {
		selectedMenu = "홈"; // 기본값을 '홈'으로 설정
	}
	if (selectedMenu != null) {
		session.setAttribute("selectedMenu", selectedMenu);
	}

	//Session내장객체 메모리 영역에 session값 얻기 (학생인지, 교수인지, 관리자인지)
	String userRole = (String) session.getAttribute("role");
	String userName = (String) session.getAttribute("name");

	String menuHtml = (String) session.getAttribute("menuHtml");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Insert title here</title>
</head>
<body>
	<header>

		<div class="logo-area">
			<div class="logo">
				<a class="logo" href="<%=contextPath%>/member/main.bo">학사 일정 관리</a>
			</div>
		</div>
		<div class="top-bar">
			<%
				if (userRole != null) {//로그인된 화면
			%>
			<span> 반갑습니다. &nbsp;&nbsp;<strong><%=userName%></strong>
				&nbsp;<%=userRole%>님!
			</span>
			<div class="auth">
				<a href='<%=contextPath%>/member/logout.me'">로그아웃</a>
			</div>
			<%
				} else {//미로그인된 화면
			%>
			<div class="auth">
				<a href="<%=contextPath%>/loginpro.jsp">로그인</a> <a href="#">회원가입</a>
			</div>
			<%
				}
			%>
			<nav>
				<ul>
					<%-- <%=menuHtml%> --%>
				</ul>
			</nav>
		</div>

		<!-- 전체 메가메뉴 -->
		<div class="mega-menu">
			<div class="mega-inner">
				<div>
					<ul>

					</ul>
				</div>
			</div>
		</div>

	</header>
</body>
</html>