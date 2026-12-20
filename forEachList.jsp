<%@page import="ch7_jstl.Person"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    
<%
ArrayList<Person> personList = new ArrayList<Person> ();
int i = 1;
Person person = new Person();
person.setId(i++);
person.setName("史蒂芬咖哩");
person.setAge(34);
person.setSex("男");
person.setAddress("美國加州舊金山市");
person.setBirthday("1992-04-11");
person.setMobile("0911303030");
person.setCity("舊金山");

personList.add(person);

Person person2 = new Person();
person2.setId(i++);
person2.setName("克萊湯普森");
person2.setAge(35);
person2.setSex("男");
person2.setAddress("美國加州舊金山市");
person2.setBirthday("1991-02-21");
person2.setMobile("0966111111");
person2.setCity("舊金山");

personList.add(person2);

Person person3 = new Person();
person3.setId(i++);
person3.setName("王建民");
person3.setAge(46);
person3.setSex("男");
person3.setAddress("台灣台南市北區");
person3.setBirthday("1980-03-30");
person3.setMobile("0955676767");
person3.setCity("台南市");

personList.add(person3);

Person person4 = new Person();
person4.setId(i++);
person4.setName("陳金鋒");
person4.setAge(50);
person4.setSex("男");
person4.setAddress("台灣高雄市發大財區");
person4.setBirthday("1975-12-03");
person4.setMobile("0910525252");
person4.setCity("高雄市");

personList.add(person4);

Person person5 = new Person();
person5.setId(i++);
person5.setName("張泰山");
person5.setAge(49);
person5.setSex("男");
person5.setAddress("台灣台中市北區");
person5.setBirthday("1976-10-31");
person5.setMobile("0966494949");
person5.setCity("台中市");

personList.add(person5);

Person person6 = new Person();
person6.setId(i++);
person6.setName("習維尼");
person6.setAge(78);
person6.setSex("男");
person6.setAddress("中共北京市紫禁城");
person6.setBirthday("1948-01-01");
person6.setMobile("09001010101");
person6.setCity("北京市");

Person person7 = new Person();
person7.setId(i++);
person7.setName("川普");
person7.setAge(80);
person7.setSex("男");
person7.setAddress("美國紐約市川普大樓");
person7.setBirthday("19468-01-01");
person7.setMobile("0955688865");
person7.setCity("紐約市");

personList.add(person7);
request.setAttribute("personList", personList);
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>for Each Go Through</title>
	<style>{
	border-collapse: collapse;
	border: 1px solid #000000;
	}
	td {
	border: 1px solid #000000;
	font-size: 12px;
	padding: 2px;
	}
	.title td {
	text-align: center;
	background: #cccccc;
	}
	
	</style>
</head>
<body>
		<table>
		<tr class = "title">
		<td>編號</td>
		<td>姓名</td>
		<td>地址</td>
		<td>年齡</td>
		<td>性別</td>
		<td>生日</td>
		<td>手機</td>
		<td>城市</td>
		</tr>
		
		<c:forEach items="${ personList }" var= "person">
		<tr>
		<td>${ person.id }</td>
		<td>${ person.name }</td>
		<td>${ person.address }</td>
		<td>${ person.age }</td>
		<td>${ person.sex }</td>
		<td>${ person.birthday }</td>
		<td>${ person.mobile }</td>
		<td>${ person.city }</td>
		</tr>
		</c:forEach>
		</table>
		<table>
		<tr class = "title">
		<td>編號</td>
		<td>姓名</td>
		<td>地址</td>
		<td>年齡</td>
		<td>性別</td>
		<td>生日</td>
		<td>手機</td>
		<td>城市</td>
		</tr>
		
		<c:forEach items="${ personList }" varStatus= "varStatus">
		<tr bgcolor="${varStatus.index % 2 == 1 ? 'DDFFBB' : 'FFFFFF'} ">
		<td>${ varStatus.current.id }</td>
		<td>${ varStatus.current.name }</td>
		<td>${ varStatus.current.address }</td>
		<td>${ varStatus.current.age }</td>
		<td>${ varStatus.current.sex }</td>
		<td>${ varStatus.current.birthday }</td>
		<td>${ varStatus.current.mobile }</td>
		<td>${ varStatus.current.city }</td>
		</tr>
		</c:forEach>
		</table>
</body>
</html>