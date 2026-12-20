<%@ page language="java" contentType="text/html; charset=UTF-8"    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>forEach 範例</title>
		<style>
		.title-float {
		float:left;
		padding:3px;
		width:50px;
		text-align:center ;
		}
		
		#r1 {
		float:left;
		padding:6px;
		text-align:left;
		background: #FFFF00
		}
		#r2 {
		float:left;
		padding:6px;
		text-align:left;
		background: #2E7D32
		}
		</style>
</head>
<body>
	
		<h2>1到100的之間2的倍數</h2>
	<div id="r1">
		<c:forEach var="event" begin="2" end="100" step="2">
	${event}
	</c:forEach>
	</div>
	
		<h2>1到100的之間7的倍數</h2>
	<div id="r2">
		<c:forEach var="nums" begin="1" end="100" step="1">
			<c:choose>
				<c:when test="${ nums%7 == 0 }">
				${nums}
			</c:when>
			</c:choose>
		</c:forEach>
	</div>

</body>
</html>