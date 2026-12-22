
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Arrays" %>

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

    private boolean selected(String[] values, String target) {
        return values != null && Arrays.asList(values).contains(target);
    }
%>

<%
    String title = (String) request.getAttribute("title");
    String author = (String) request.getAttribute("author");
    String publisher = (String) request.getAttribute("publisher");
    String price = (String) request.getAttribute("price");
    String stock = (String) request.getAttribute("stock");
    String remarks = (String) request.getAttribute("remarks");
    String[] genres = (String[]) request.getAttribute("genres");

    List<String> errors =
        (List<String>) request.getAttribute("errors");
%>

<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <title>書籍登録画面</title>
</head>
<body>

<h1>書籍在庫管理システム</h1>
<h2>【書籍登録画面】</h2>

<% if (errors != null && !errors.isEmpty()) { %>
    <div style="color:red;">
        <% for (String error : errors) { %>
            <p>■<%= escapeHtml(error) %></p>
        <% } %>
    </div>
<% } %>

<form action="<%= request.getContextPath() %>/BookAddAction"
      method="post">

    <p>
        タイトル：
        <input type="text" name="title"
               value="<%= escapeHtml(title) %>">
    </p>

    <p>
        著者：
        <input type="text" name="author"
               value="<%= escapeHtml(author) %>">
    </p>

    <p>
        出版社：
        <input type="text" name="publisher"
               value="<%= escapeHtml(publisher) %>">
    </p>

    <p>
        価格：
        <input type="text" name="price"
               value="<%= escapeHtml(price) %>">
    </p>

    <p>
        ジャンル：

        <label>
            <input type="checkbox" name="genre" value="文芸"
                <%= selected(genres, "文芸") ? "checked" : "" %>>
            文芸
        </label>

        <label>
            <input type="checkbox" name="genre" value="実用"
                <%= selected(genres, "実用") ? "checked" : "" %>>
            実用
        </label>

        <label>
            <input type="checkbox" name="genre" value="ビジネス"
                <%= selected(genres, "ビジネス") ? "checked" : "" %>>
            ビジネス
        </label>

        <label>
            <input type="checkbox" name="genre" value="教養"
                <%= selected(genres, "教養") ? "checked" : "" %>>
            教養
        </label>

        <label>
            <input type="checkbox" name="genre" value="趣味"
                <%= selected(genres, "趣味") ? "checked" : "" %>>
            趣味
        </label>
    </p>

    <p>
        在庫：

        <label>
            <input type="radio" name="stock" value="あり"
                <%= "あり".equals(stock) ? "checked" : "" %>>
            あり
        </label>

        <label>
            <input type="radio" name="stock" value="なし"
                <%= "なし".equals(stock) ? "checked" : "" %>>
            なし
        </label>
    </p>

    <p>
        備考：
        <br>
        <textarea name="remarks" rows="4" cols="40"><%= escapeHtml(remarks) %></textarea>
    </p>

    <button type="submit">登録</button>

</form>

</body>
</html>
