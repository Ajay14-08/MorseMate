package com.morsemate;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/download")
public class DownloadServlet extends HttpServlet
{
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException
    {
        String mode = request.getParameter("mode");
        String message = request.getParameter("message");
        String morse = request.getParameter("morse");

        if ("encode".equalsIgnoreCase(mode))
        {
            String encodedResult = MorseService.encode(message);

            if (encodedResult != null)
            {
                response.setContentType("text/plain; charset=UTF-8");
                response.setHeader("Content-Disposition",
                        "attachment; filename=\"morsemate-encoded.txt\"");

                PrintWriter out = response.getWriter();
                out.println(encodedResult);
                out.flush();
            }
            else
            {
                request.setAttribute("message", message);
                request.setAttribute("encodeError",
                        "Invalid input! Special characters are not supported");

                request.getRequestDispatcher("/WEB-INF/views/index.jsp")
                        .forward(request, response);
            }
        }
        else if ("decode".equalsIgnoreCase(mode))
        {
            String decodedResult = MorseService.decode(morse);

            if (decodedResult != null)
            {
                response.setContentType("text/plain; charset=UTF-8");
                response.setHeader("Content-Disposition",
                        "attachment; filename=\"morsemate-decoded.txt\"");

                PrintWriter out = response.getWriter();
                out.println(decodedResult);
                out.flush();
            }
            else
            {
                request.setAttribute("morse", morse);
                request.setAttribute("decodeError",
                        "Invalid Morse code! Please enter valid Morse symbols.");

                request.getRequestDispatcher("/WEB-INF/views/index.jsp")
                        .forward(request, response);
            }
        }
        else
        {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid download mode.");
        }
    }
}