<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>JSTL執行首頁</title>
		<link rel="stylesheet" type="text/css" href="css/ch7_jstl_styles.css">
	</head>
	<body>
		<div>
			<fieldset style="width:50%;">
				<legend class="header">JSTL執行首頁</legend>
				
					<div>
						<a class="tips" href="/ch7_jstl/out.jsp?course=Java web&interest=Baseball" >&lt;c:out &gt;</a>
					</div>
					<div>
						<a class="tips" href="/ch7_jstl/out.jsp?action=add" > 註冊操作&lt;c:out &gt;</a>
					</div>
					<div>
						<a class="tips" href="/ch7_jstl/out.jsp?action=Jason" > 修改操作&lt;c:out &gt;</a>
					</div>
					
					<div>
						[true]<a class="tips" href="/ch7_jstl/out.jsp?action=true" > &lt;c:choose &gt;</a>
					</div>
					<div>
						[false]<a class="tips" href="/ch7_jstl/out.jsp?action=false" > &lt;c:choose &gt;</a>
					</div>
					<div>
						<a href="/ch7_jstl/forEach.jsp" > &lt;c:forEach &gt;</a>
					</div>
					
					<div>
						<a href="/ch7_jstl/forEachList.jsp" > &lt;c:forEach &gt; 檢查List</a>
					</div>
					<div>
						<a href="/ch7_jstl/set.jsp?name=Jason"> &lt;c:set &gt;</a>
					</div>
		</fieldset>
		</div>
	</body>
</html>