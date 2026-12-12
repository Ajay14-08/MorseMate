package com.morsemate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/encode")
public class EncodeServlet extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String text = request.getParameter("message");
        request.setAttribute("message",text);

        String encodedResult = MorseService.encode(text);


        if(encodedResult != null)
        {
            request.setAttribute("encodedResult",encodedResult);
        }

        else
        {
            request.setAttribute("encodeError","Invalid input! Special characters are not supported");
        }

        request.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(request, response);
    }
}
