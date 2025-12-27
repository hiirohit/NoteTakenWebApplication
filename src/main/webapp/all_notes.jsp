<%@page import="com.Entity.Note"%>
<%@page import="java.util.List"%>
<%@page import="org.hibernate.Query"%>
<%@page import="com.Helper.FactoryProvider"%>
<%@page import="org.hibernate.SessionFactory"%>
<%@page import="org.hibernate.Session"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Notes</title>

<!-- Tailwind CDN -->
<script src="https://cdn.tailwindcss.com"></script>

<!-- Simple fade animation -->
<style>
  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
  }
  .fade-in {
    animation: fadeIn 0.8s ease-out both;
  }
</style>
</head>
<body class="bg-gradient-to-r from-indigo-950 via-purple-900 to-indigo-950 min-h-screen text-white">

  <!-- Navbar -->
  <div class="w-full">
    <%@include file="NavBar.jsp"%>
  </div>

  <div class="max-w-7xl mx-auto px-6 py-10">
    <h1 class="text-4xl font-bold text-center text-purple-300 mb-10 fade-in">🗒️ All Notes</h1>

    <div class="grid gap-8 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
      <%
        Session s = FactoryProvider.getFactory().openSession();
        Query q = s.createQuery("from Note");
        List<Note> list = q.list();
        for(Note note : list) {
      %>
      <!-- Note Card -->
      <div class="bg-white/10 backdrop-blur-md shadow-lg rounded-2xl p-6 border border-white/20 hover:scale-105 transform transition duration-300 fade-in">
        <div class="flex justify-center mb-4">
          <img src="MyImages/notes.png" alt="Note" class="w-20 h-20 object-contain opacity-90">
        </div>
        <h2 class="text-2xl font-semibold text-purple-200 mb-3"><%= note.getTitle() %></h2>
        <p class="text-gray-200 text-sm mb-5 leading-relaxed"><%= note.getContent() %></p>
        <div class="flex justify-center space-x-4">
          <a href="DeleteServlete?note_id=<%=note.getId() %>" 
             class="px-5 py-2 bg-red-600 hover:bg-red-700 text-white font-semibold rounded-lg shadow transition duration-200">
             🗑 Delete
          </a>
          <a href="upDate.jsp?note_id=<%=note.getId() %>" 
             class="px-5 py-2 bg-blue-600 hover:bg-blue-700 text-white font-semibold rounded-lg shadow transition duration-200">
             ✏️ Update
          </a>
        </div>
      </div>
      <% } s.close(); %>
    </div>

    <% if(list.isEmpty()) { %>
      <div class="text-center mt-10 text-gray-300 fade-in">
        <p class="text-xl">No notes found. Try adding one! 📝</p>
        <a href="Add_Notes.jsp" class="inline-block mt-4 px-6 py-3 bg-purple-600 hover:bg-purple-700 rounded-lg font-semibold shadow-md transition">
          ➕ Add a Note
        </a>
      </div>
    <% } %>
  </div>

  <footer class="text-center text-gray-400 text-sm py-6">
    © 2025 Note Taken — Made with ❤️ using JSP, Hibernate, and TailwindCSS
  </footer>
</body>
</html>
