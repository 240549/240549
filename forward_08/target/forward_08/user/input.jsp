
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
</head>
<body>

    <form action="<%= request.getContextPath() %>/TransferServlet" method="post">

        <p>result.jsp</p>
        <button type="submit" name="destination" value="jsp-forward">
            フォワード
        </button>

        <button type="submit" name="destination" value="jsp-redirect">
            リダイレクト
        </button>

        <p>UserAddServlet.java</p>
        <button type="submit" name="destination" value="servlet-forward">
            フォワード
        </button>

        <button type="submit" name="destination" value="servlet-redirect">
            リダイレクト
        </button>

    </form>
</body>
</html>
