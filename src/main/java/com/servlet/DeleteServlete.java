package com.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.Transaction;

import com.Entity.Note;
import com.Helper.FactoryProvider;

@WebServlet("/DeleteServlete")
public class DeleteServlete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

    public DeleteServlete() {
        super();
        
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			int noteId = Integer.parseInt(request.getParameter("note_id").trim());
			Session  s = FactoryProvider.getFactory().openSession();
			Transaction transaction = s.beginTransaction();
			Note note =	 s.get(Note.class,noteId);
			s.delete(note);
			transaction.commit();
			s.close();
			response.sendRedirect("all_notes.jsp");
		} catch (Exception e) {
			// TODO: handle exception
			
		}
		
	}



}
