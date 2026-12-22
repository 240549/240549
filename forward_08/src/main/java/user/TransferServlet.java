
package user;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String destination = request.getParameter("destination");
        String contextPath = request.getContextPath();

        if ("jsp-forward".equals(destination)) {

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("/user/result.jsp");

            dispatcher.forward(request, response);

        } else if ("jsp-redirect".equals(destination)) {

            response.sendRedirect(contextPath + "/user/result.jsp");

        } else if ("servlet-forward".equals(destination)) {

            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("/UserAddServlet");

            dispatcher.forward(request, response);

        } else if ("servlet-redirect".equals(destination)) {

            response.sendRedirect(contextPath + "/UserAddServlet");

        } else {

            response.sendError(400, "転送先が正しくありません。");
        }
    }
}
