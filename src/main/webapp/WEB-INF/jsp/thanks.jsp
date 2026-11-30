<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
// お問い合わせ種別は複数あるので、配列のまま受け取る
String[] cates = (String[]) request.getAttribute("cates");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>完了画面</title>
</head>
<body>
	<h1>送信完了</h1>

	<table border="1">
		<tr>
			<th>名前</th>
			<td>${onamae}</td>
		</tr>
		<tr>
			<th>メールアドレス</th>
			<td>${mail_address}</td>
		</tr>
		<tr>
			<th>性別</th>
			<td>${sex}</label>
			</td>
		</tr>
		<tr>
			<th>お問い合わせ種別</th>
			<td>
				<%
				if (cates != null) {
					for (String cate : cates) {
				%> <%=cate%><br> <%
 }
 }
 %>
			</td>
		</tr>
		<tr>
			<th>住まいエリア</th>
			<td>${pref}</td>
		</tr>
		<tr>
			<th>メッセージ（必須）</th>
			<td><p style="white-space: pre-wrap;">${message}</p></td>
		</tr>
	</table>
	<a href="${pageContext.request.contextPath}/contact/input">入力画面へ戻る</a>
</body>
</html>