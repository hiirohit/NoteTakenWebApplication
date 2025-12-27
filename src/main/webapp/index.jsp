<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Note Take : Home</title>

    <!-- Tailwind CDN -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Optional: Simple fade-in animation -->
    <style>
      @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
      }
      .fade-in { animation: fadeIn 1s ease-out; }
    </style>
  </head>

  <body class="relative min-h-screen flex flex-col items-center justify-center overflow-hidden bg-gradient-to-r from-indigo-950 via-purple-900 to-indigo-900 text-white">

    <!-- Optional background video -->
    <video autoplay muted loop playsinline class="absolute inset-0 w-full h-full object-cover opacity-40">
      <source src="videos/bg.mp4" type="video/mp4">
    </video>

    <!-- Dark overlay (to dim video) -->
    <div class="absolute inset-0 bg-black bg-opacity-80"></div>

    <!-- Navbar -->
    <div class="w-full relative z-10">
      <%@include file="NavBar.jsp"%>
    </div>

    <!-- Main content -->
    <main class="relative z-10 text-center px-6 fade-in">
      <h1 class="text-4xl md:text-5xl font-bold mb-4 text-purple-300">Welcome to Note Take ✨</h1>
      <p class="text-gray-300 mb-8 max-w-2xl mx-auto">
        Organize your thoughts, capture ideas, and keep your notes safe — all in one simple and stylish place.
      </p>

      <div class="flex flex-wrap justify-center gap-4">
        <a href="Add_Notes.jsp"
           class="px-6 py-3 bg-purple-600 hover:bg-purple-700 rounded-lg font-semibold text-white shadow-lg transition duration-300">
           ➕ Add a Note
        </a>
        <a href="all_notes.jsp"
           class="px-6 py-3 bg-green-600 hover:bg-green-700 rounded-lg font-semibold text-white shadow-lg transition duration-300">
           📚 View All Notes
        </a>
      </div>
    </main>

    <!-- Footer -->
    <footer class="relative z-10 text-gray-400 mt-12 text-sm text-center pb-6">
      <p>© 2025 Note Take — Made with ❤️ using Java, JSP & TailwindCSS</p>
    </footer>

  </body>
</html>
