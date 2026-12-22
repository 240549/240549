
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%!
    private String escapeHtml(Object value) {
        if (value == null) return "";
        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>

<%
    String title = (String) request.getAttribute("title");
    String author = (String) request.getAttribute("author");
    String publisher = (String) request.getAttribute("publisher");
    String price = (String) request.getAttribute("price");
    String[] genres = (String[]) request.getAttribute("genres");
    String stock = (String) request.getAttribute("stock");
    String remarks = (String) request.getAttribute("remarks");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>書籍登録確認画面</title>
</head>
<body>

<h1>書籍在庫管理システム</h1>
<h2>【書籍登録確認画面】</h2>

<p>
    タイトル：
    <input type="text" value="<%= escapeHtml(title) %>" readonly>
</p>

<p>
    著者：
    <input type="text" value="<%= escapeHtml(author) %>" readonly>
</p>

<p>
    出版社：
    <input type="text" value="<%= escapeHtml(publisher) %>" readonly>
</p>

<p>
    価格：
    <input type="text" value="<%= escapeHtml(price) %>" readonly>
</p>

<p>
    ジャンル：
    <input type="text"
           value="<%= escapeHtml(genres == null ? "" : String.join("、", genres)) %>"
           readonly>
</p>

<p>
    在庫：
    <input type="text" value="<%= escapeHtml(stock) %>" readonly>
</p>

<p>
    備考：
    <br>
    <textarea rows="4" cols="40" readonly><%= escapeHtml(remarks) %></textarea>
</p>

<a href="<%= request.getContextPath() %>/user/bookadd.jsp">
    キャンセル
</a>

</body>
</html>
