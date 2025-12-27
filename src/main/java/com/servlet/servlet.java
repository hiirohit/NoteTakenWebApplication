package com.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import com.Entity.Note;
import com.Helper.FactoryProvider;

@WebServlet("/servlet")
public class servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public servlet() {
        super();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {
            String title = request.getParameter("title");
            String contant = request.getParameter("contant");
            String date = request.getParameter("Date");

            // Save Note using Hibernate
            Note note = new Note(title, contant, date);
            SessionFactory factory = FactoryProvider.getFactory();
            Session s = factory.openSession();
            Transaction tx = s.beginTransaction();

            s.save(note);
            tx.commit();
            s.close();

            // ✅ Tailwind Styled HTML
            out.println("<!DOCTYPE html>");
            out.println("<html lang='en'>");
            out.println("<head>");
            out.println("<meta charset='UTF-8'>");
            out.println("<meta name='viewport' content='width=device-width, initial-scale=1.0'>");
            out.println("<title>Note Saved</title>");
            out.println("<script src='https://cdn.tailwindcss.com'></script>");
            out.println("</head>");
            out.println("<body class='min-h-screen bg-gradient-to-r from-indigo-950 via-purple-900 to-indigo-900 flex items-center justify-center text-white font-sans'>");

            out.println("<div class='bg-white/10 backdrop-blur-md border border-white/20 rounded-2xl p-8 max-w-md text-center shadow-2xl'>");
            out.println("<h1 class='text-3xl font-bold mb-4 text-green-300'>✅ Note Saved Successfully!</h1>");
            out.println("<h3 class='text-gray-200 mb-6'>Your note <span class='text-purple-300 font-semibold'>" + title + "</span> has been added successfully.</h3>");

            out.println("<div class='space-y-4'>");
            out.println("<a href='Add_Notes.jsp' class='inline-block w-full py-2.5 bg-purple-600 hover:bg-purple-700 rounded-lg text-white font-semibold transition duration-300'>Add Another Note</a>");
            out.println("<a href='all_notes.jsp' class='inline-block w-full py-2.5 bg-green-600 hover:bg-green-700 rounded-lg text-white font-semibold transition duration-300'>View All Notes</a>");
            out.println("<a href='index.jsp' class='inline-block w-full py-2.5 bg-indigo-600 hover:bg-indigo-700 rounded-lg text-white font-semibold transition duration-300'>Go Home</a>");
            out.println("</div>");

            out.println("</div>");
            out.println("</body>");
            out.println("</html>");

        } catch (Exception e) {
            e.printStackTrace();
            out.println("<h1 style='color:red;'>Error saving note!</h1>");
        }
    }
}
