package com.morsemate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/decode")
public class DecodeServlet extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
    {
        String morse = request.getParameter("morse");
        request.setAttribute("morse",morse);

        String decodedResult = MorseService.decode(morse);

        if(decodedResult != null)
        {
            request.setAttribute("decodedResult",decodedResult);
        }

        else
        {
            request.setAttribute("decodeError","Invalid Morse code! Please enter valid Morse symbols.");
        }

        request.getRequestDispatcher("/WEB-INF/views/index.jsp").forward(request,response);
    }
}
