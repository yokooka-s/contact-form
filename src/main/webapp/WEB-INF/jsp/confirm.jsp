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
<title>確認画面</title>
</head>
<body>
	<form action="${pageContext.request.contextPath}/contact/thanks"
		method="post">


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
					%> <%=cate%><br>
					<%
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
		<p>
			<input type="submit" value="送信">
		</p>

		<input type="hidden" name="onamae" value="${onamae}"> <input
			type="hidden" name="mail_address" value="${mail_address}"> <input
			type="hidden" name="sex" value="${sex}">
		<%
		if (cates != null) {
			for (String cate : cates) {
		%>
		<input type="hidden" name="cates" value="<%=cate%>">
		<%
		}
		}
		%>
		<input type="hidden" name="pref" value="${pref}"> <input
			type="hidden" name="message" value="${message}">


	</form>
</body>
</html>