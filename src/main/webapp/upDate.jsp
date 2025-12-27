<%@page import="com.Entity.Note"%>
<%@page import="com.Helper.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Update Note</title>

  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- Optional fade animation -->
  <style>
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
    }
    .fade-in {
      animation: fadeInUp 1s ease-out;
    }
  </style>
</head>

<body class="relative min-h-screen flex items-center justify-center bg-gradient-to-br from-indigo-950 via-purple-900 to-indigo-800 overflow-hidden text-white">

  <!-- Optional Background Video -->
  <video autoplay muted loop playsinline class="absolute inset-0 w-full h-full object-cover opacity-40">
    <source src="videos/bg.mp4" type="video/mp4">
  </video>

  <!-- Dark overlay -->
  <div class="absolute inset-0 bg-black bg-opacity-80"></div>

  <!-- Navbar -->
  <div class="absolute top-0 left-0 w-full z-20">
    <%@include file="NavBar.jsp"%>
  </div>

  <!-- JSP Logic -->
  <%
    int noteId = Integer.parseInt(request.getParameter("note_id").trim());
    Session s = FactoryProvider.getFactory().openSession();
    Note note = s.get(Note.class, noteId);
  %>

  <!-- Update Form -->
  <div class="relative z-10 w-full max-w-lg bg-white/10 backdrop-blur-xl rounded-2xl shadow-2xl p-8 mt-10 fade-in border border-white/20">

    <h2 class="text-3xl font-bold mb-6 text-center text-purple-300">✏️ Update Your Note</h2>

    <form action="UpDateServlet" method="post" class="space-y-5">
      
      <!-- Hidden ID -->
      <input type="hidden" name="Id" value="<%=note.getId()%>">

      <!-- Date -->
      <div>
        <label for="Date" class="block text-sm font-medium mb-2">Date</label>
        <input name="Date" type="text" id="Date"
          value="<%= note.getAddedDate() %>"
          class="w-full px-4 py-2 rounded-lg bg-white/20 text-white border border-white/30 focus:outline-none focus:ring-2 focus:ring-purple-400 placeholder-gray-300">
      </div>

      <!-- Title -->
      <div>
        <label for="title" class="block text-sm font-medium mb-2">Title</label>
        <input name="title" type="text" id="title"
          value="<%=note.getTitle()%>"
          class="w-full px-4 py-2 rounded-lg bg-white/20 text-white border border-white/30 focus:outline-none focus:ring-2 focus:ring-purple-400 placeholder-gray-300">
      </div>

      <!-- Content -->
      <div>
        <label for="Contant" class="block text-sm font-medium mb-2">Content</label>
        <textarea name="Contant" id="Contant" rows="4"
          class="w-full px-4 py-3 rounded-lg bg-white/20 text-white border border-white/30 focus:outline-none focus:ring-2 focus:ring-purple-400 placeholder-gray-300"><%=note.getContent()%></textarea>
      </div>

      <!-- Submit Button -->
      <button type="submit"
        class="w-full py-3 mt-4 bg-purple-600 hover:bg-purple-700 text-white font-semibold rounded-lg shadow-lg transition-transform transform hover:scale-105 duration-300">
        💾 Update Note
      </button>
    </form>

  </div>

</body>
</html>
